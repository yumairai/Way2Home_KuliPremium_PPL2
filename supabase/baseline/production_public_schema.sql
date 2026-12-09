--
-- PostgreSQL database dump
--

\restrict TdKfGNb2ls8LwL1Owx9mbaXGEEvaeb9JLAjIxeBBKV53FxwcnwZ8U7Tc0zLI9hV

-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.12

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA public;


--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON SCHEMA public IS 'standard public schema';


--
-- Name: contract_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.contract_status AS ENUM (
    'draft',
    'menunggu_ttd',
    'aktif',
    'selesai'
);


--
-- Name: kendala_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.kendala_status AS ENUM (
    'reported',
    'reviewed',
    'resolved'
);


--
-- Name: mandor_keahlian_utama; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.mandor_keahlian_utama AS ENUM (
    'Pembangunan rumah',
    'Struktur dan pondasi',
    'Finishing',
    'Instalasi listrik',
    'Plumbing',
    'Lainnya'
);


--
-- Name: payment_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.payment_status AS ENUM (
    'belum',
    'lunas'
);


--
-- Name: project_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.project_status AS ENUM (
    'draft',
    'verifikasi_dokumen',
    'revisi_dokumen',
    'alokasi_mandor_pengawas',
    'finalisasi_kontrak',
    'pembayaran_dp',
    'berjalan',
    'selesai',
    'batal'
);


--
-- Name: report_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.report_status AS ENUM (
    'pending',
    'verified',
    'rejected'
);


--
-- Name: user_role; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.user_role AS ENUM (
    'customer',
    'admin',
    'pengawas',
    'mandor'
);


--
-- Name: verifikasi_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.verifikasi_status AS ENUM (
    'pending',
    'approved',
    'rejected'
);


--
-- Name: apply_verified_progress(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.apply_verified_progress() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  stage_project_id uuid;
  next_progress int;
BEGIN
  IF NEW.status <> 'verified' THEN
    RETURN NEW;
  END IF;

  SELECT ps.project_id INTO stage_project_id
  FROM public.project_stages ps
  WHERE ps.id = NEW.project_stage_id;

  SELECT COALESCE(MAX(pr.persentase), 0)
    INTO next_progress
  FROM public.progress_reports pr
  WHERE pr.project_stage_id = NEW.project_stage_id
    AND pr.status = 'verified';

  UPDATE public.project_stages
  SET progress_percentage = next_progress,
      status = CASE
        WHEN next_progress = 0 THEN 'belum_mulai'
        WHEN next_progress = 100 THEN 'selesai'
        ELSE 'berjalan'
      END,
      keterangan = COALESCE(NEW.keterangan, keterangan),
      updated_by = NEW.verified_by,
      updated_at = now()
  WHERE id = NEW.project_stage_id;

  -- Kirim notifikasi ke customer
  INSERT INTO public.notifications (user_id, judul, isi)
  SELECT p.customer_id,
         'Progress proyek diperbarui',
         'Progress tahap proyek telah diverifikasi oleh pengawas.'
  FROM public.projects p
  WHERE p.id = stage_project_id;

  RETURN NEW;
END;
$$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: progress_reports; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.progress_reports (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_stage_id uuid NOT NULL,
    mandor_id uuid,
    persentase numeric(5,2) NOT NULL,
    keterangan text,
    foto_url text,
    status public.report_status DEFAULT 'pending'::public.report_status NOT NULL,
    verified_by uuid,
    verified_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    reviewer_note text,
    project_subtask_id uuid,
    keputusan text DEFAULT 'menunggu'::text NOT NULL,
    feedback text,
    revisi_ke integer DEFAULT 1 NOT NULL,
    CONSTRAINT progress_reports_persentase_check CHECK (((persentase >= (0)::numeric) AND (persentase <= (100)::numeric)))
);


--
-- Name: COLUMN progress_reports.persentase; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.progress_reports.persentase IS 'Bobot subtask (%) yang dilaporkan mandor, bukan progres kumulatif.';


--
-- Name: COLUMN progress_reports.keputusan; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.progress_reports.keputusan IS 'menunggu | disetujui | perlu_revisi. Kolom status tetap disinkronkan (verified <-> disetujui).';


--
-- Name: approve_progress_report(uuid, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.approve_progress_report(report_id uuid, review_note text DEFAULT NULL::text) RETURNS public.progress_reports
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  report_row public.progress_reports;
  stage_row public.project_stages;
  project_supervisor uuid;
BEGIN
  SELECT pr.*
    INTO report_row
  FROM public.progress_reports pr
  WHERE pr.id = report_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Laporan progress tidak ditemukan';
  END IF;

  IF report_row.status::text <> 'pending' THEN
    RAISE EXCEPTION 'Laporan hanya dapat disetujui saat berstatus pending';
  END IF;

  SELECT ps.*
    INTO stage_row
  FROM public.project_stages ps
  WHERE ps.id = report_row.project_stage_id
  FOR UPDATE OF ps;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Tahap proyek untuk laporan tidak ditemukan';
  END IF;

  SELECT p.pengawas_id
    INTO project_supervisor
  FROM public.projects p
  WHERE p.id = stage_row.project_id;

  IF public.get_my_role() <> 'admin'
     AND (public.get_my_role() <> 'pengawas'
          OR project_supervisor <> auth.uid()) THEN
    RAISE EXCEPTION 'Pengguna tidak berwenang memverifikasi laporan ini';
  END IF;

  IF report_row.persentase < stage_row.progress_percentage THEN
    RAISE EXCEPTION
      'Progress tidak boleh turun dari progress resmi saat ini (%).',
      stage_row.progress_percentage;
  END IF;

  UPDATE public.progress_reports
  SET status = 'verified',
      keputusan = 'disetujui',
      reviewer_note = COALESCE(review_note, reviewer_note),
      feedback = COALESCE(review_note, feedback),
      verified_by = auth.uid(),
      verified_at = now()
  WHERE id = report_id
  RETURNING * INTO report_row;

  UPDATE public.project_stages
  SET progress_percentage = report_row.persentase,
      status = CASE
        WHEN report_row.persentase = 0 THEN 'belum_mulai'
        WHEN report_row.persentase = 100 THEN 'selesai'
        ELSE 'berjalan'
      END,
      keterangan = COALESCE(report_row.keterangan, keterangan),
      updated_by = auth.uid(),
      updated_at = now(),
      tanggal_mulai = CASE
        WHEN report_row.persentase > 0 THEN COALESCE(tanggal_mulai, CURRENT_DATE)
        ELSE tanggal_mulai
      END,
      tanggal_selesai = CASE
        WHEN report_row.persentase = 100 THEN COALESCE(tanggal_selesai, CURRENT_DATE)
        ELSE tanggal_selesai
      END
  WHERE id = report_row.project_stage_id;

  RETURN report_row;
END;
$$;


--
-- Name: customer_sign_contract(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.customer_sign_contract(pid uuid) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  contract_row public.contracts%ROWTYPE;
BEGIN
  IF auth.uid() IS NULL THEN
    RAISE EXCEPTION 'Anda harus login terlebih dahulu.';
  END IF;

  IF NOT EXISTS (
    SELECT 1
    FROM public.projects AS p
    WHERE p.id = pid
      AND p.customer_id = auth.uid()
      AND p.status = 'finalisasi_kontrak'
  ) THEN
    RAISE EXCEPTION 'Proyek tidak ditemukan atau belum berada pada tahap finalisasi kontrak.';
  END IF;

  SELECT *
  INTO contract_row
  FROM public.contracts AS c
  WHERE c.project_id = pid
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Kontrak proyek tidak ditemukan.';
  END IF;

  IF contract_row.signed_customer_at IS NOT NULL
    OR contract_row.status IN ('aktif', 'selesai') THEN
    RAISE EXCEPTION 'Kontrak sudah disetujui sebelumnya.';
  END IF;

  IF contract_row.status NOT IN ('draft', 'menunggu_ttd') THEN
    RAISE EXCEPTION 'Kontrak belum dapat ditandatangani.';
  END IF;

  UPDATE public.contracts
  SET status = 'aktif',
      signed_customer_at = now()
  WHERE id = contract_row.id;

  UPDATE public.projects
  SET status = 'pembayaran_dp'
  WHERE id = pid
    AND customer_id = auth.uid()
    AND status = 'finalisasi_kontrak';
END;
$$;


--
-- Name: enforce_issue_resolution_update(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.enforce_issue_resolution_update() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
begin
  if tg_op = 'INSERT' then
    -- Baris baru selalu punya keadaan persetujuan yang jelas.
    if new.butuh_persetujuan then
      new.persetujuan_customer := coalesce(new.persetujuan_customer, 'menunggu');
    else
      new.persetujuan_customer := 'tidak_diminta';
      new.disetujui_oleh := null;
      new.disetujui_pada := null;
    end if;
    return new;
  end if;

  if get_my_role() = 'customer' then
    -- Penanganan yang sudah diputuskan final tidak bisa dibuka lagi.
    if old.keputusan_final then
      raise exception 'Kendala ini sudah diputuskan final oleh pengawas.';
    end if;

    -- Customer hanya boleh mengubah kolom keputusan.
    if new.id is distinct from old.id
       or new.project_id is distinct from old.project_id
       or new.kendala_id is distinct from old.kendala_id
       or new.solusi is distinct from old.solusi
       or new.sumber is distinct from old.sumber
       or new.analisis_ai is distinct from old.analisis_ai
       or new.butuh_persetujuan is distinct from old.butuh_persetujuan
       or new.alasan_persetujuan is distinct from old.alasan_persetujuan
       or new.bukti is distinct from old.bukti
       or new.keputusan_final is distinct from old.keputusan_final
       or new.created_by is distinct from old.created_by
       or new.created_at is distinct from old.created_at then
      raise exception 'Customer hanya boleh memberikan keputusan persetujuan.';
    end if;

    -- Keputusan customer dikirim lewat kolom `status` yang sudah dipakai
    -- oleh sisi klien, lalu dipetakan ke keadaan persetujuan yang tersistri.
    if new.status = 'Ditindaklanjuti' then
      new.persetujuan_customer := 'disetujui';
    elsif new.status = 'Diskusi dengan pengawas' then
      new.persetujuan_customer := 'ditolak';
    else
      raise exception 'Keputusan customer harus disetujui atau ditolak.';
    end if;

    if new.persetujuan_customer = 'disetujui' then
      new.disetujui_oleh := auth.uid();
      new.disetujui_pada := now();
    else
      new.disetujui_oleh := null;
      new.disetujui_pada := null;
    end if;
  else
    -- Pengawas boleh menulis kolom apa pun, tetapi tidak boleh
    -- menyetujui atas nama customer.
    if new.disetujui_oleh is distinct from old.disetujui_oleh
       or new.disetujui_pada is distinct from old.disetujui_pada then
      if get_my_role() <> 'admin' then
        raise exception 'Persetujuan hanya dapat diberikan customer.';
      end if;
    end if;

    if not new.butuh_persetujuan then
      new.persetujuan_customer := 'tidak_diminta';
    end if;
  end if;

  -- Flag persetujuan dan keadaannya tidak boleh saling bertentangan.
  -- Catatan: kolom ini selalu terisi (default 'tidak_diminta'), jadi
  -- cabang INSERT yang memakai coalesce saja tidak cukup -- nilai harus
  -- dinaikkan ke 'menunggu' di sini untuk INSERT maupun UPDATE.
  if new.butuh_persetujuan
     and (new.persetujuan_customer is null
          or new.persetujuan_customer = 'tidak_diminta') then
    new.persetujuan_customer := 'menunggu';
  end if;

  -- Status penanganan harus selalu mengikuti keadaan persetujuan.
  if new.butuh_persetujuan and new.persetujuan_customer = 'menunggu' then
    new.status := 'Menunggu approval customer';
  end if;

  -- Keputusan final mengunci penanganan: status tampil sebagai
  -- 'Ditindaklanjuti' dan MENIMPA status persetujuan apa pun, supaya
  -- penanganan yang sudah diputuskan final tidak lagi tertulis
  -- 'Menunggu approval customer'. Kendala ikut ditutup oleh trigger AFTER.
  -- Diletakkan paling akhir agar tidak tertimpa blok sync di atas.
  if new.keputusan_final then
    new.status := 'Ditindaklanjuti';
  end if;

  return new;
end;
$$;


--
-- Name: enforce_mandor_profile_update(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.enforce_mandor_profile_update() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
begin
  if get_my_role() = 'admin' then
    return new;
  end if;

  if new.id is distinct from old.id
     or new.keahlian is distinct from old.keahlian
     or new.pengalaman_tahun is distinct from old.pengalaman_tahun
     or new.area_kerja is distinct from old.area_kerja
     or new.portofolio_url is distinct from old.portofolio_url
     or new.catatan_verifikasi is distinct from old.catatan_verifikasi
     or new.created_at is distinct from old.created_at then
    raise exception 'Mandor hanya boleh mengajukan ulang verifikasi.';
  end if;

  if new.status is distinct from old.status and new.status <> 'pending' then
    raise exception 'Status verifikasi hanya dapat diubah oleh admin.';
  end if;

  new.catatan_verifikasi := null;
  return new;
end;
$$;


--
-- Name: generate_project_contract(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.generate_project_contract() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  project_design public.designs%ROWTYPE;
  project_customer public.profiles%ROWTYPE;
  project_supervisor public.profiles%ROWTYPE;
  project_value numeric;
  project_scope text;
  project_specification jsonb;
  project_mandors jsonb;
  dp_amount numeric;
  installment_one_amount numeric;
  installment_two_amount numeric;
BEGIN
  IF NEW.status::text <> 'finalisasi_kontrak' THEN
    RETURN NEW;
  END IF;

  IF NEW.pengawas_id IS NULL THEN
    RAISE EXCEPTION 'Pengawas harus dialokasikan sebelum kontrak diterbitkan';
  END IF;

  IF NOT EXISTS (
    SELECT 1
    FROM public.project_mandors
    WHERE project_id = NEW.id
  ) THEN
    RAISE EXCEPTION 'Minimal satu mandor harus dialokasikan sebelum kontrak diterbitkan';
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.contracts WHERE project_id = NEW.id
  ) THEN
    RETURN NEW;
  END IF;

  SELECT * INTO project_design
  FROM public.designs
  WHERE id = NEW.design_id;

  SELECT * INTO project_customer
  FROM public.profiles
  WHERE id = NEW.customer_id;

  SELECT * INTO project_supervisor
  FROM public.profiles
  WHERE id = NEW.pengawas_id;

  IF project_design.id IS NULL OR project_customer.id IS NULL
    OR project_supervisor.id IS NULL THEN
    RAISE EXCEPTION 'Data desain, customer, atau pengawas untuk kontrak tidak lengkap';
  END IF;

  -- Nilai kontrak dan termin pembayaran selalu mengikuti estimasi biaya desain.
  -- budget_proyek milik customer dipertahankan terpisah untuk analisis risiko.
  project_value := project_design.estimasi_biaya;

  IF project_value IS NULL OR project_value <= 0 THEN
    RAISE EXCEPTION 'Nilai proyek harus lebih dari nol sebelum kontrak diterbitkan';
  END IF;
  project_value := round(project_value);
  dp_amount := round(project_value * 0.30);
  installment_one_amount := round(project_value * 0.25);
  installment_two_amount := round(project_value * 0.25);

  project_scope := COALESCE(
    NULLIF(array_to_string(project_design.highlights, E'\n'), ''),
    NULLIF(project_design.deskripsi, ''),
    'Pekerjaan pembangunan rumah sesuai desain dan spesifikasi proyek yang disetujui.'
  );

  SELECT COALESCE(
    jsonb_agg(
      jsonb_build_object(
        'id', pm.mandor_id,
        'nama', mandor_profile.full_name,
        'telepon', mandor_profile.phone,
        'keahlian', mp.keahlian
      )
      ORDER BY pm.assigned_at
    ),
    '[]'::jsonb
  )
  INTO project_mandors
  FROM public.project_mandors AS pm
  JOIN public.mandor_profiles AS mp ON mp.id = pm.mandor_id
  JOIN public.profiles AS mandor_profile ON mandor_profile.id = mp.id
  WHERE pm.project_id = NEW.id;

  project_specification := jsonb_build_object(
    'desain', jsonb_build_object(
      'id', project_design.id,
      'nama', project_design.nama,
      'gaya_arsitektur', project_design.gaya_arsitektur,
      'luas_tanah', project_design.luas_tanah,
      'luas_bangunan', project_design.luas_bangunan,
      'jumlah_lantai', project_design.jumlah_lantai,
      'jumlah_kamar_tidur', project_design.jumlah_kamar_tidur,
      'jumlah_kamar_mandi', project_design.jumlah_kamar_mandi,
      'spesifikasi', project_design.spesifikasi
    ),
    'customer', jsonb_build_object(
      'id', project_customer.id,
      'nama', project_customer.full_name,
      'telepon', project_customer.phone
    ),
    'alamat_proyek', NEW.alamat_proyek,
    'tahapan_pembayaran', jsonb_build_array(
      jsonb_build_object(
        'urutan', 0,
        'nama', 'Down Payment (30%)',
        'nominal', dp_amount
      ),
      jsonb_build_object(
        'urutan', 1,
        'nama', 'Cicilan 1 (25%)',
        'nominal', installment_one_amount
      ),
      jsonb_build_object(
        'urutan', 2,
        'nama', 'Cicilan 2 (25%)',
        'nominal', installment_two_amount
      ),
      jsonb_build_object(
        'urutan', 3,
        'nama', 'Cicilan 3 (20%)',
        'nominal',
        project_value - dp_amount - installment_one_amount - installment_two_amount
      )
    ),
    'mandor', project_mandors,
    'pengawas', jsonb_build_object(
      'id', project_supervisor.id,
      'nama', project_supervisor.full_name,
      'telepon', project_supervisor.phone
    )
  );

  INSERT INTO public.contracts (
    project_id,
    ruang_lingkup,
    spesifikasi,
    nilai_kontrak,
    tanggal_selesai_estimasi,
    status
  )
  VALUES (
    NEW.id,
    project_scope,
    project_specification,
    project_value,
    CURRENT_DATE + project_design.estimasi_durasi_hari,
    'draft'
  )
  ON CONFLICT (project_id) DO NOTHING;

  RETURN NEW;
END;
$$;


--
-- Name: get_available_mandor_ids(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_available_mandor_ids() RETURNS SETOF uuid
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
  SELECT mp.id
  FROM public.mandor_profiles mp
  WHERE public.get_my_role() = 'pengawas'
    AND mp.status = 'approved'
    AND NOT EXISTS (
      SELECT 1
      FROM public.project_mandors pm
      JOIN public.projects p ON p.id = pm.project_id
      WHERE pm.mandor_id = mp.id
        AND p.status::text NOT IN ('selesai', 'batal')
    );
$$;


--
-- Name: get_my_projects(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_my_projects() RETURNS TABLE(id uuid, customer_id uuid, pengawas_id uuid, status text, created_at timestamp with time zone)
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
  SELECT p.id, p.customer_id, p.pengawas_id, p.status, p.created_at
  FROM public.projects p
  JOIN public.profiles owner ON owner.id = p.customer_id
  WHERE owner.is_test_user = public.is_test_user()
    AND (
      p.customer_id = auth.uid() 
      OR p.pengawas_id = auth.uid()
      OR EXISTS (SELECT 1 FROM public.project_mandors pm WHERE pm.project_id = p.id AND pm.mandor_id = auth.uid())
    );
$$;


--
-- Name: FUNCTION get_my_projects(); Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON FUNCTION public.get_my_projects() IS 'Test-aware: returns only same-mode projects for current user.';


--
-- Name: get_my_role(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_my_role() RETURNS public.user_role
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
  select role from profiles where id = auth.uid()
$$;


--
-- Name: get_project_members(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_project_members(p_project_id uuid) RETURNS TABLE(user_id uuid, role text, full_name text, phone text)
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
  SELECT 
    pr.id as user_id,
    pr.role,
    pr.full_name,
    pr.phone
  FROM public.profiles pr
  WHERE pr.id IN (
    SELECT p.customer_id FROM public.projects p
    JOIN public.profiles owner ON owner.id = p.customer_id
    WHERE p.id = p_project_id AND owner.is_test_user = public.is_test_user()
    UNION
    SELECT p.pengawas_id FROM public.projects p
    JOIN public.profiles owner ON owner.id = p.customer_id
    WHERE p.id = p_project_id AND p.pengawas_id IS NOT NULL AND owner.is_test_user = public.is_test_user()
    UNION
    SELECT pm.mandor_id FROM public.project_mandors pm
    JOIN public.projects p ON p.id = pm.project_id
    JOIN public.profiles owner ON owner.id = p.customer_id
    WHERE pm.project_id = p_project_id AND owner.is_test_user = public.is_test_user()
  );
$$;


--
-- Name: FUNCTION get_project_members(p_project_id uuid); Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON FUNCTION public.get_project_members(p_project_id uuid) IS 'Test-aware: returns project members only if same mode.';


--
-- Name: get_project_overall_progress(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_project_overall_progress(pid uuid) RETURNS numeric
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  stage_count integer;
  progress_total numeric;
BEGIN
  SELECT count(*), COALESCE(sum(progress_percentage), 0)
    INTO stage_count, progress_total
  FROM public.project_stages
  WHERE project_id = pid
    AND urutan BETWEEN 1 AND 6;

  IF stage_count <> 6 THEN
    RETURN NULL;
  END IF;

  RETURN ROUND(progress_total / 6, 2);
END;
$$;


--
-- Name: get_user_email(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_user_email(user_id uuid) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  user_email text;
BEGIN
  SELECT email INTO user_email
  FROM auth.users
  WHERE id = user_id;
  
  RETURN user_email;
END;
$$;


--
-- Name: handle_new_user(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.handle_new_user() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  assigned_role user_role;
BEGIN
  assigned_role := coalesce((new.raw_app_meta_data->>'role')::user_role, 'customer');

  INSERT INTO public.profiles (id, role, full_name, phone)
  VALUES (
    new.id,
    assigned_role,
    coalesce(new.raw_user_meta_data->>'full_name', ''),
    new.raw_user_meta_data->>'phone'
  );

  IF assigned_role = 'mandor' THEN
    INSERT INTO public.mandor_profiles (
      id,
      keahlian,
      pengalaman_tahun,
      area_kerja,
      ringkasan_pengalaman,
      proyek_sebelumnya
    )
    VALUES (
      new.id,
      ARRAY(
        SELECT jsonb_array_elements_text(
          coalesce(new.raw_user_meta_data->'keahlian', '[]'::jsonb)
        )
      ),
      nullif(new.raw_user_meta_data->>'pengalaman_tahun', '')::integer,
      new.raw_user_meta_data->>'area_kerja',
      new.raw_user_meta_data->>'ringkasan_pengalaman',
      new.raw_user_meta_data->>'proyek_sebelumnya'
    );
  ELSIF assigned_role = 'pengawas' THEN
    INSERT INTO public.pengawas_profiles (id) VALUES (new.id);
  END IF;

  RETURN new;
END;
$$;


--
-- Name: initialize_project_stages(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.initialize_project_stages(pid uuid) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
BEGIN
  INSERT INTO public.project_stages (project_id, nama_tahap, urutan)
  VALUES
    (pid, 'Persiapan', 1),
    (pid, 'Pondasi', 2),
    (pid, 'Struktur', 3),
    (pid, 'Dinding & Atap', 4),
    (pid, 'Finishing', 5),
    (pid, 'Serah Terima', 6)
  ON CONFLICT (project_id, urutan) DO NOTHING;
END;
$$;


--
-- Name: initialize_stages_on_project_start(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.initialize_stages_on_project_start() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
BEGIN
  IF NEW.status::text IN ('berjalan', 'kontrak', 'pembayaran_dp') THEN
    PERFORM public.initialize_project_stages(NEW.id);
  END IF;
  RETURN NEW;
END;
$$;


--
-- Name: is_project_mandor(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.is_project_mandor(pid uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.project_mandors pm
    JOIN public.projects p ON p.id = pm.project_id
    JOIN public.profiles owner ON owner.id = p.customer_id
    WHERE pm.project_id = pid
      AND owner.is_test_user = public.is_test_user()  -- Mode isolation
      AND pm.mandor_id = auth.uid()
  )
$$;


--
-- Name: FUNCTION is_project_mandor(pid uuid); Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON FUNCTION public.is_project_mandor(pid uuid) IS 'Test-aware: returns true only if caller is project mandor AND project mode matches caller mode.';


--
-- Name: is_project_member(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.is_project_member(pid uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.projects p
    JOIN public.profiles owner ON owner.id = p.customer_id
    WHERE p.id = pid
      AND owner.is_test_user = public.is_test_user()  -- Mode isolation
      AND (
        p.customer_id = auth.uid()
        OR p.pengawas_id = auth.uid()
        OR EXISTS (
          SELECT 1 FROM public.project_mandors pm 
          WHERE pm.project_id = p.id AND pm.mandor_id = auth.uid()
        )
        OR public.get_my_role() = 'admin'
      )
  )
$$;


--
-- Name: FUNCTION is_project_member(pid uuid); Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON FUNCTION public.is_project_member(pid uuid) IS 'Test-aware: returns true only if caller is project member AND project mode matches caller mode.';


--
-- Name: is_project_pengawas(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.is_project_pengawas(pid uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.projects p
    JOIN public.profiles owner ON owner.id = p.customer_id
    WHERE p.id = pid 
      AND owner.is_test_user = public.is_test_user()  -- Mode isolation
      AND p.pengawas_id = auth.uid()
  )
$$;


--
-- Name: FUNCTION is_project_pengawas(pid uuid); Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON FUNCTION public.is_project_pengawas(pid uuid) IS 'Test-aware: returns true only if caller is project pengawas AND project mode matches caller mode.';


--
-- Name: is_test_user(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.is_test_user() RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  SELECT COALESCE((SELECT p.is_test_user FROM public.profiles p WHERE p.id = auth.uid()), false)
$$;


--
-- Name: FUNCTION is_test_user(); Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON FUNCTION public.is_test_user() IS 'RLS helper: returns test mode of current user. Only callable by authenticated users.';


--
-- Name: profile_mode_matches(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.profile_mode_matches(uid uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.profiles target
    WHERE target.id = uid AND target.is_test_user = public.is_test_user()
  )
$$;


--
-- Name: FUNCTION profile_mode_matches(uid uuid); Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON FUNCTION public.profile_mode_matches(uid uuid) IS 'Returns true if target profile matches current user test mode.';


--
-- Name: project_member_same_mode(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.project_member_same_mode(pid uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$ SELECT EXISTS(SELECT 1 FROM public.projects p JOIN public.profiles owner_profile ON owner_profile.id=p.customer_id WHERE p.id=pid AND owner_profile.is_test_user=public.is_test_user() AND (p.customer_id=auth.uid() OR p.pengawas_id=auth.uid() OR EXISTS(SELECT 1 FROM public.project_mandors pm WHERE pm.project_id=p.id AND pm.mandor_id=auth.uid()))) $$;


--
-- Name: project_mode_matches(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.project_mode_matches(pid uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.projects p
    JOIN public.profiles owner_profile ON owner_profile.id = p.customer_id
    WHERE p.id = pid AND owner_profile.is_test_user = public.is_test_user()
  )
$$;


--
-- Name: FUNCTION project_mode_matches(pid uuid); Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON FUNCTION public.project_mode_matches(pid uuid) IS 'Returns true if project owner matches current user test mode.';


--
-- Name: protect_customer_resolution_impact(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.protect_customer_resolution_impact() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
begin
  if get_my_role() = 'customer'
     and (
       new.dampak_type is distinct from old.dampak_type
       or new.tambahan_biaya is distinct from old.tambahan_biaya
       or new.tambahan_hari is distinct from old.tambahan_hari
     ) then
    raise exception 'Customer tidak dapat mengubah dampak atau nominal usulan.';
  end if;

  return new;
end;
$$;


--
-- Name: reject_progress_report(uuid, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.reject_progress_report(report_id uuid, review_note text) RETURNS public.progress_reports
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
DECLARE
  report_row public.progress_reports;
  project_supervisor uuid;
BEGIN
  SELECT pr.*
    INTO report_row
  FROM public.progress_reports pr
  WHERE pr.id = report_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Laporan progress tidak ditemukan';
  END IF;

  SELECT p.pengawas_id
    INTO project_supervisor
  FROM public.projects p
  JOIN public.project_stages ps ON ps.project_id = p.id
  WHERE ps.id = report_row.project_stage_id;

  IF report_row.status::text <> 'pending' THEN
    RAISE EXCEPTION 'Laporan hanya dapat ditolak saat berstatus pending';
  END IF;

  IF public.get_my_role() <> 'admin'
     AND (public.get_my_role() <> 'pengawas'
          OR project_supervisor <> auth.uid()) THEN
    RAISE EXCEPTION 'Pengguna tidak berwenang menolak laporan ini';
  END IF;

  UPDATE public.progress_reports
  SET status = 'rejected',
      keputusan = 'ditolak',
      reviewer_note = review_note,
      feedback = review_note,
      verified_by = auth.uid(),
      verified_at = now()
  WHERE id = report_id
  RETURNING * INTO report_row;

  RETURN report_row;
END;
$$;


--
-- Name: sign_project_contract(uuid, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.sign_project_contract(pid uuid, signature_path text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'storage'
    AS $_$
declare
  authenticated_customer_id uuid := auth.uid();
  current_status public.project_status;
  current_contract_status text;
  supervisor_path text;
  contract_row public.contracts%rowtype;
  contract_total numeric;
  dp_due_date date;
  installment_start_date date;
  dp_amount numeric;
  installment_one_amount numeric;
  installment_two_amount numeric;
begin
  if authenticated_customer_id is null or public.get_my_role() <> 'customer' then
    raise exception 'Akses ditolak.' using errcode = '42501';
  end if;
  if signature_path is null or signature_path !~ ('^' || pid::text || '/' || authenticated_customer_id::text || '/customer-[a-f0-9-]+[.]png$') then
    raise exception 'Path tanda tangan tidak valid.' using errcode = '22023';
  end if;

  select p.status into current_status
  from public.projects p
  where p.id = pid and p.customer_id = authenticated_customer_id
  for update;
  if not found then raise exception 'Proyek tidak ditemukan.' using errcode = 'P0002'; end if;
  if current_status <> 'finalisasi_kontrak' then
    raise exception 'Proyek tidak sedang menunggu finalisasi kontrak.' using errcode = 'P0001';
  end if;

  select c.* into contract_row
  from public.contracts c
  where c.project_id = pid
  for update;
  if not found then raise exception 'Kontrak belum tersedia.' using errcode = 'P0001'; end if;
  current_contract_status := contract_row.status::text;
  supervisor_path := contract_row.signed_pengawas_signature_path;
  if current_contract_status <> 'menunggu_ttd' or supervisor_path is null then
    raise exception 'Kontrak belum ditandatangani pengawas.' using errcode = 'P0001';
  end if;
  if contract_row.signed_customer_at is not null or contract_row.signed_customer_signature_path is not null then
    raise exception 'Kontrak sudah disetujui sebelumnya.' using errcode = 'P0001';
  end if;

  update public.contracts
  set status = 'aktif', signed_customer_at = now(), signed_customer_consent_at = now(), signed_customer_signature_path = signature_path
  where id = contract_row.id;

  contract_total := round(contract_row.nilai_kontrak);
  if contract_total is null or contract_total <= 0 then
    raise exception 'Nilai kontrak tidak valid.' using errcode = 'P0001';
  end if;
  dp_amount := round(contract_total * 0.30);
  installment_one_amount := round(contract_total * 0.25);
  installment_two_amount := round(contract_total * 0.25);
  dp_due_date := (coalesce(contract_row.signed_customer_at, contract_row.created_at)::date + 7);
  installment_start_date := coalesce(contract_row.tanggal_mulai, current_date);

  insert into public.payment_stages (project_id, nama_tahap, urutan, nominal, status, tanggal_jatuh_tempo)
  values
    (pid, 'Down Payment (30%)', 0, dp_amount, 'belum', dp_due_date),
    (pid, 'Cicilan 1 (25%)', 1, installment_one_amount, 'belum', (installment_start_date + interval '1 month')::date),
    (pid, 'Cicilan 2 (25%)', 2, installment_two_amount, 'belum', (installment_start_date + interval '2 months')::date),
    (pid, 'Cicilan 3 (20%)', 3, contract_total - dp_amount - installment_one_amount - installment_two_amount, 'belum', (installment_start_date + interval '3 months')::date)
  on conflict (project_id, urutan) do nothing;

  update public.projects
  set status = 'pembayaran_dp'
  where id = pid and customer_id = authenticated_customer_id and status = 'finalisasi_kontrak';
end;
$_$;


--
-- Name: sign_supervisor_contract(uuid, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.sign_supervisor_contract(pid uuid, signature_path text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'storage'
    AS $_$
declare
  supervisor_id uuid := auth.uid();
  current_status public.project_status;
  current_contract_status text;
  existing_signature_path text;
begin
  if supervisor_id is null or public.get_my_role() <> 'pengawas' then
    raise exception 'Akses ditolak.' using errcode = '42501';
  end if;
  if signature_path is null or signature_path !~ ('^' || pid::text || '/' || supervisor_id::text || '/pengawas-[a-f0-9-]+[.]png$') then
    raise exception 'Path tanda tangan tidak valid.' using errcode = '22023';
  end if;
  select p.status into current_status from public.projects p where p.id = pid and p.pengawas_id = supervisor_id for update;
  if not found then raise exception 'Proyek tidak ditemukan.' using errcode = 'P0002'; end if;
  if current_status <> 'finalisasi_kontrak' then raise exception 'Proyek belum siap untuk tanda tangan pengawas.' using errcode = 'P0001'; end if;
  select c.status::text, c.signed_pengawas_signature_path into current_contract_status, existing_signature_path from public.contracts c where c.project_id = pid for update;
  if not found then raise exception 'Kontrak belum tersedia.' using errcode = 'P0001'; end if;
  if current_contract_status <> 'draft' or existing_signature_path is not null then
    raise exception 'Kontrak tidak tersedia untuk tanda tangan pengawas.' using errcode = 'P0001';
  end if;
  update public.contracts set status = 'menunggu_ttd', signed_pengawas_at = now(), signed_pengawas_signature_path = signature_path,
    company_signature_label = 'Placeholder tanda tangan PT Way2Home Konstruksi', document_version = greatest(document_version, 2)
  where project_id = pid;
end;
$_$;


--
-- Name: submit_project(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.submit_project(pid uuid) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM projects
    WHERE id = pid AND customer_id = auth.uid() AND status = 'draft'
  ) THEN
    RAISE EXCEPTION 'Proyek tidak ditemukan atau sudah diajukan';
  END IF;

  IF (
    SELECT COUNT(DISTINCT jenis_dokumen) FROM project_documents
    WHERE project_id = pid
      AND jenis_dokumen IN ('sertifikat_tanah', 'ktp_pemilik', 'imb_pbg')
  ) < 3 THEN
    RAISE EXCEPTION 'Dokumen wajib belum lengkap';
  END IF;

  UPDATE projects SET status = 'verifikasi_dokumen' WHERE id = pid;
END;
$$;


--
-- Name: sync_kendala_from_resolution(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.sync_kendala_from_resolution() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
declare
  target_status kendala_status;
begin
  if new.keputusan_final or new.persetujuan_customer = 'disetujui' then
    target_status := 'resolved';
  else
    target_status := 'reviewed';
  end if;

  -- 'resolved' bersifat terminal: status yang sudah selesai tidak pernah
  -- diturunkan kembali oleh tindak lanjut biasa maupun perubahan flag
  -- persetujuan. Tanpa klausa ini, pengawas yang mengubah
  -- butuh_persetujuan menjadi false setelah customer menyetujui akan
  -- membuka kembali kendala yang sudah ditutup.
  update public.kendala
     set status = target_status,
         updated_at = now()
   where id = new.kendala_id
     and status is distinct from target_status
     and not (status = 'resolved' and target_status <> 'resolved');

  return new;
end;
$$;


--
-- Name: test_automate_submission(uuid, uuid, text, uuid, uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.test_automate_submission(p_project_id uuid, p_customer_id uuid, p_signature_path text, p_supervisor_id uuid, p_mandor_id uuid) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $_$
DECLARE
  v_project public.projects%ROWTYPE;
  v_contract public.contracts%ROWTYPE;
BEGIN
  SELECT * INTO v_project
  FROM public.projects
  WHERE id = p_project_id AND customer_id = p_customer_id
  FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'Project not found' USING ERRCODE = 'P0002'; END IF;

  IF NOT EXISTS (
    SELECT 1 FROM public.profiles
    WHERE id = p_customer_id AND is_test_user = true AND role = 'customer'
  ) THEN RAISE EXCEPTION 'Test customer required' USING ERRCODE = '42501'; END IF;

  IF v_project.status::text NOT IN ('verifikasi_dokumen','alokasi_mandor_pengawas','finalisasi_kontrak') THEN
    RETURN jsonb_build_object('success', true, 'already_advanced', true);
  END IF;

  IF EXISTS (
    SELECT required.kind FROM (VALUES ('sertifikat_tanah'),('ktp_pemilik'),('imb_pbg')) required(kind)
    WHERE NOT EXISTS (
      SELECT 1 FROM public.project_documents d
      WHERE d.project_id = p_project_id AND d.jenis_dokumen = required.kind
    )
  ) THEN RAISE EXCEPTION 'Required documents missing' USING ERRCODE = '23514'; END IF;

  IF NOT EXISTS (
    SELECT 1 FROM public.profiles WHERE id = p_supervisor_id AND is_test_user = true AND role = 'pengawas'
  ) OR NOT EXISTS (
    SELECT 1 FROM public.mandor_profiles mp JOIN public.profiles p ON p.id = mp.id
    WHERE mp.id = p_mandor_id AND p.is_test_user = true AND p.role = 'mandor' AND mp.status::text = 'approved'
  ) THEN
    RAISE EXCEPTION 'Test staff not provisioned' USING ERRCODE = '23514';
  END IF;

  IF p_signature_path !~ ('^' || p_project_id::text || '/' || p_supervisor_id::text || '/pengawas-[a-f0-9-]+[.]png$') THEN
    RAISE EXCEPTION 'Invalid test signature path' USING ERRCODE = '22023';
  END IF;

  UPDATE public.project_documents
  SET review_status = 'approved', catatan = NULL
  WHERE project_id = p_project_id;

  INSERT INTO public.project_mandors(project_id, mandor_id, assigned_by)
  VALUES (p_project_id, p_mandor_id, p_supervisor_id)
  ON CONFLICT (project_id, mandor_id) DO NOTHING;

  IF v_project.status::text = 'verifikasi_dokumen' THEN
    UPDATE public.projects
    SET pengawas_id = p_supervisor_id, status = 'alokasi_mandor_pengawas'
    WHERE id = p_project_id;
  END IF;

  IF v_project.status::text IN ('verifikasi_dokumen','alokasi_mandor_pengawas') THEN
    UPDATE public.projects SET status = 'finalisasi_kontrak'
    WHERE id = p_project_id AND pengawas_id = p_supervisor_id;
  END IF;

  SELECT * INTO v_contract FROM public.contracts WHERE project_id = p_project_id FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'Contract trigger did not create a contract' USING ERRCODE = 'P0001'; END IF;

  IF v_contract.signed_pengawas_signature_path IS NULL THEN
    UPDATE public.contracts
    SET status = 'menunggu_ttd',
        signed_pengawas_at = now(),
        signed_pengawas_signature_path = p_signature_path,
        company_signature_label = 'Placeholder tanda tangan PT Way2Home Konstruksi',
        document_version = greatest(document_version, 2)
    WHERE id = v_contract.id AND status = 'draft';
  END IF;

  RETURN jsonb_build_object('success', true, 'project_id', p_project_id, 'contract_id', v_contract.id);
END;
$_$;


--
-- Name: ai_recommendations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ai_recommendations (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    requirement_id uuid NOT NULL,
    design_id uuid NOT NULL,
    alasan text NOT NULL,
    estimasi_biaya numeric NOT NULL,
    estimasi_durasi_hari integer NOT NULL,
    rank integer DEFAULT 1 NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: contracts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.contracts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    ruang_lingkup text NOT NULL,
    spesifikasi jsonb DEFAULT '{}'::jsonb NOT NULL,
    nilai_kontrak numeric NOT NULL,
    tanggal_mulai date,
    tanggal_selesai_estimasi date,
    tanggung_jawab jsonb DEFAULT '{}'::jsonb,
    ketentuan_perubahan text,
    status public.contract_status DEFAULT 'draft'::public.contract_status NOT NULL,
    signed_customer_at timestamp with time zone,
    signed_pengawas_at timestamp with time zone,
    signed_mandor_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    signed_customer_signature_path text,
    signed_pengawas_signature_path text,
    document_version integer DEFAULT 1 NOT NULL,
    signed_customer_consent_at timestamp with time zone,
    company_signature_label text DEFAULT 'Placeholder tanda tangan PT Way2Home Konstruksi'::text NOT NULL
);


--
-- Name: customer_requirements; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customer_requirements (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    customer_id uuid NOT NULL,
    luas_tanah numeric NOT NULL,
    jumlah_kamar_tidur integer NOT NULL,
    jumlah_kamar_mandi integer NOT NULL,
    gaya_arsitektur text,
    budget numeric NOT NULL,
    lokasi text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: design_images; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.design_images (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    design_id uuid NOT NULL,
    url text NOT NULL,
    urutan integer DEFAULT 0 NOT NULL
);


--
-- Name: design_location_scores; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.design_location_scores (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    slug text NOT NULL,
    nama text NOT NULL,
    lokasi text NOT NULL,
    skor_hujan numeric,
    skor_panas numeric,
    skor_kelembapan numeric,
    skor_kecocokan_iklim numeric,
    peringkat_lokasi_untuk_desain integer,
    cocok boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: designs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.designs (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    nama text NOT NULL,
    gaya_arsitektur text NOT NULL,
    luas_bangunan numeric,
    jumlah_kamar_tidur integer,
    jumlah_kamar_mandi integer,
    spesifikasi jsonb DEFAULT '{}'::jsonb NOT NULL,
    estimasi_biaya numeric NOT NULL,
    estimasi_durasi_hari integer NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    slug text,
    deskripsi text,
    luas_tanah numeric,
    jumlah_lantai integer,
    lokasi text,
    highlights text[] DEFAULT '{}'::text[] NOT NULL,
    durasi_bulan integer,
    dasar_pemetaan text[] DEFAULT '{}'::text[] NOT NULL
);


--
-- Name: foreman_notes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.foreman_notes (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    mandor_id uuid NOT NULL,
    catatan text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: issue_resolutions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.issue_resolutions (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    kendala_id uuid NOT NULL,
    solusi text NOT NULL,
    sumber text DEFAULT 'Pengawas'::text NOT NULL,
    analisis_ai jsonb,
    status text DEFAULT 'Ditindaklanjuti'::text NOT NULL,
    butuh_persetujuan boolean DEFAULT false NOT NULL,
    alasan_persetujuan text,
    bukti text,
    umpan_balik_customer text,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    persetujuan_customer text DEFAULT 'tidak_diminta'::text NOT NULL,
    disetujui_oleh uuid,
    disetujui_pada timestamp with time zone,
    keputusan_final boolean DEFAULT false NOT NULL,
    dampak_type text,
    tambahan_biaya bigint,
    tambahan_hari integer,
    CONSTRAINT issue_resolutions_impact_check CHECK (
CASE
    WHEN (dampak_type IS NULL) THEN ((tambahan_biaya IS NULL) AND (tambahan_hari IS NULL))
    WHEN (dampak_type = 'biaya'::text) THEN ((tambahan_biaya IS NOT NULL) AND (tambahan_biaya > 0) AND (tambahan_hari IS NULL))
    WHEN (dampak_type = 'waktu'::text) THEN ((tambahan_biaya IS NULL) AND (tambahan_hari IS NOT NULL) AND (tambahan_hari > 0))
    WHEN (dampak_type = 'biaya_dan_waktu'::text) THEN ((tambahan_biaya IS NOT NULL) AND (tambahan_biaya > 0) AND (tambahan_hari IS NOT NULL) AND (tambahan_hari > 0))
    ELSE false
END),
    CONSTRAINT issue_resolutions_persetujuan_customer_check CHECK ((persetujuan_customer = ANY (ARRAY['tidak_diminta'::text, 'menunggu'::text, 'disetujui'::text, 'ditolak'::text]))),
    CONSTRAINT issue_resolutions_status_check CHECK ((status = ANY (ARRAY['Ditindaklanjuti'::text, 'Menunggu approval customer'::text, 'Diskusi dengan pengawas'::text]))),
    CONSTRAINT issue_resolutions_sumber_check CHECK ((sumber = ANY (ARRAY['Pengawas'::text, 'Analisis AI'::text])))
);


--
-- Name: COLUMN issue_resolutions.sumber; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.issue_resolutions.sumber IS 'Pengawas (diisi manual) atau Analisis AI (diisi dari hasil analisis).';


--
-- Name: COLUMN issue_resolutions.analisis_ai; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.issue_resolutions.analisis_ai IS 'Hasil analisis AI, jsonb: { summary, options[], selectedOption }.';


--
-- Name: COLUMN issue_resolutions.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.issue_resolutions.status IS 'Status workflow: Ditindaklanjuti | Menunggu approval customer | Diskusi dengan pengawas.';


--
-- Name: COLUMN issue_resolutions.persetujuan_customer; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.issue_resolutions.persetujuan_customer IS 'Setara customer_approval_status lama: tidak_diminta | menunggu | disetujui | ditolak.';


--
-- Name: COLUMN issue_resolutions.keputusan_final; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.issue_resolutions.keputusan_final IS 'True bila pengawas menetapkan keputusan final; kendala langsung dianggap selesai.';


--
-- Name: kendala; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.kendala (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    project_stage_id uuid,
    reported_by uuid NOT NULL,
    deskripsi text NOT NULL,
    status public.kendala_status DEFAULT 'reported'::public.kendala_status NOT NULL,
    tindak_lanjut text,
    dampak_biaya numeric,
    dampak_waktu_hari integer,
    visible_to_customer boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    project_subtask_id uuid,
    kategori text,
    kondisi_pekerjaan text,
    informasi_tambahan text,
    lampiran text,
    lampiran_nama text,
    updated_at timestamp with time zone,
    CONSTRAINT kendala_kondisi_pekerjaan_check CHECK (((kondisi_pekerjaan IS NULL) OR (kondisi_pekerjaan = ANY (ARRAY['BERJALAN'::text, 'TERHAMBAT_SEBAGIAN'::text, 'BERHENTI'::text]))))
);


--
-- Name: mandor_profiles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mandor_profiles (
    id uuid NOT NULL,
    keahlian text[] DEFAULT '{}'::text[] NOT NULL,
    pengalaman_tahun integer,
    area_kerja text,
    portofolio_url text,
    status public.verifikasi_status DEFAULT 'pending'::public.verifikasi_status NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    catatan_verifikasi text,
    ringkasan_pengalaman text,
    proyek_sebelumnya text,
    cv_path text,
    verified_at timestamp with time zone,
    verified_by uuid
);


--
-- Name: notifications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notifications (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    judul text NOT NULL,
    isi text,
    is_read boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    project_id uuid,
    tipe text,
    metadata jsonb DEFAULT '{}'::jsonb
);


--
-- Name: payment_stages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.payment_stages (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    nama_tahap text NOT NULL,
    urutan integer NOT NULL,
    nominal numeric NOT NULL,
    status public.payment_status DEFAULT 'belum'::public.payment_status NOT NULL,
    tanggal_bayar timestamp with time zone,
    tanggal_jatuh_tempo date
);


--
-- Name: pengawas_profiles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pengawas_profiles (
    id uuid NOT NULL,
    spesialisasi text,
    aktif boolean DEFAULT true NOT NULL
);


--
-- Name: profiles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.profiles (
    id uuid NOT NULL,
    role public.user_role NOT NULL,
    full_name text NOT NULL,
    phone text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    address text,
    avatar_url text,
    nik text,
    is_test_user boolean DEFAULT false NOT NULL
);


--
-- Name: COLUMN profiles.is_test_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.profiles.is_test_user IS 'Manually provisioned test-mode marker. Must only be changed by trusted administrative tooling.';


--
-- Name: progress_documentation; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.progress_documentation (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_stage_id uuid,
    uploaded_by uuid NOT NULL,
    url text NOT NULL,
    catatan text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    project_id uuid
);


--
-- Name: project_documents; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.project_documents (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    jenis_dokumen text NOT NULL,
    nama_dokumen text NOT NULL,
    url text NOT NULL,
    uploaded_by uuid NOT NULL,
    catatan text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    ukuran_bytes integer,
    mime_type text,
    review_status text DEFAULT 'pending'::text NOT NULL,
    CONSTRAINT project_documents_review_status_check CHECK ((review_status = ANY (ARRAY['pending'::text, 'approved'::text, 'rejected'::text])))
);


--
-- Name: project_mandors; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.project_mandors (
    project_id uuid NOT NULL,
    mandor_id uuid NOT NULL,
    assigned_by uuid,
    assigned_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: project_stages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.project_stages (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    nama_tahap text NOT NULL,
    urutan integer NOT NULL,
    progress_percentage numeric(5,2) DEFAULT 0 NOT NULL,
    status text DEFAULT 'belum_mulai'::text NOT NULL,
    keterangan text,
    updated_by uuid,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    tanggal_mulai date,
    tanggal_selesai date,
    CONSTRAINT project_stages_progress_percentage_check CHECK (((progress_percentage >= (0)::numeric) AND (progress_percentage <= (100)::numeric)))
);


--
-- Name: COLUMN project_stages.keterangan; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.project_stages.keterangan IS 'Arahan pengawas untuk tahap ini; ditampilkan sebagai "Arahan pengawas" pada panel mandor.';


--
-- Name: project_subtasks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.project_subtasks (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_stage_id uuid NOT NULL,
    judul text NOT NULL,
    bobot numeric DEFAULT 0 NOT NULL,
    urutan integer DEFAULT 0 NOT NULL,
    target_selesai date,
    selesai boolean DEFAULT false NOT NULL,
    completed_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT project_subtasks_bobot_check CHECK ((bobot >= (0)::numeric))
);


--
-- Name: project_updates; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.project_updates (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    pengawas_id uuid NOT NULL,
    judul text NOT NULL,
    isi text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: projects; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.projects (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    customer_id uuid NOT NULL,
    design_id uuid NOT NULL,
    requirement_id uuid,
    pengawas_id uuid,
    nilai_proyek numeric,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    alamat_proyek text,
    budget_proyek numeric,
    status public.project_status DEFAULT 'draft'::public.project_status NOT NULL
);


--
-- Name: resolution_discussions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resolution_discussions (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    resolution_id uuid NOT NULL,
    penulis text NOT NULL,
    pesan text NOT NULL,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    dampak_type text,
    tambahan_biaya bigint,
    tambahan_hari integer,
    CONSTRAINT resolution_discussions_penulis_check CHECK ((penulis = ANY (ARRAY['Pengawas'::text, 'Customer'::text])))
);


--
-- Name: TABLE resolution_discussions; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.resolution_discussions IS 'Diskusi penanganan kendala per baris issue_resolutions (Pengawas <-> Customer).';


--
-- Name: COLUMN resolution_discussions.penulis; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.resolution_discussions.penulis IS 'Pengawas | Customer';


--
-- Name: ai_recommendations ai_recommendations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ai_recommendations
    ADD CONSTRAINT ai_recommendations_pkey PRIMARY KEY (id);


--
-- Name: contracts contracts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contracts
    ADD CONSTRAINT contracts_pkey PRIMARY KEY (id);


--
-- Name: contracts contracts_project_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contracts
    ADD CONSTRAINT contracts_project_id_key UNIQUE (project_id);


--
-- Name: customer_requirements customer_requirements_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_requirements
    ADD CONSTRAINT customer_requirements_pkey PRIMARY KEY (id);


--
-- Name: design_images design_images_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.design_images
    ADD CONSTRAINT design_images_pkey PRIMARY KEY (id);


--
-- Name: design_location_scores design_location_scores_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.design_location_scores
    ADD CONSTRAINT design_location_scores_pkey PRIMARY KEY (id);


--
-- Name: designs designs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.designs
    ADD CONSTRAINT designs_pkey PRIMARY KEY (id);


--
-- Name: foreman_notes foreman_notes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.foreman_notes
    ADD CONSTRAINT foreman_notes_pkey PRIMARY KEY (id);


--
-- Name: issue_resolutions issue_resolutions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.issue_resolutions
    ADD CONSTRAINT issue_resolutions_pkey PRIMARY KEY (id);


--
-- Name: kendala kendala_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kendala
    ADD CONSTRAINT kendala_pkey PRIMARY KEY (id);


--
-- Name: mandor_profiles mandor_profiles_keahlian_utama_check; Type: CHECK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE public.mandor_profiles
    ADD CONSTRAINT mandor_profiles_keahlian_utama_check CHECK (((cardinality(keahlian) = 0) OR ((keahlian[1] IS NOT NULL) AND ((keahlian[1])::public.mandor_keahlian_utama IS NOT NULL)))) NOT VALID;


--
-- Name: mandor_profiles mandor_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mandor_profiles
    ADD CONSTRAINT mandor_profiles_pkey PRIMARY KEY (id);


--
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- Name: payment_stages payment_stages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payment_stages
    ADD CONSTRAINT payment_stages_pkey PRIMARY KEY (id);


--
-- Name: pengawas_profiles pengawas_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengawas_profiles
    ADD CONSTRAINT pengawas_profiles_pkey PRIMARY KEY (id);


--
-- Name: profiles profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_pkey PRIMARY KEY (id);


--
-- Name: progress_documentation progress_documentation_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.progress_documentation
    ADD CONSTRAINT progress_documentation_pkey PRIMARY KEY (id);


--
-- Name: progress_reports progress_reports_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.progress_reports
    ADD CONSTRAINT progress_reports_pkey PRIMARY KEY (id);


--
-- Name: project_documents project_documents_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_documents
    ADD CONSTRAINT project_documents_pkey PRIMARY KEY (id);


--
-- Name: project_mandors project_mandors_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_mandors
    ADD CONSTRAINT project_mandors_pkey PRIMARY KEY (project_id, mandor_id);


--
-- Name: project_stages project_stages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_stages
    ADD CONSTRAINT project_stages_pkey PRIMARY KEY (id);


--
-- Name: project_subtasks project_subtasks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_subtasks
    ADD CONSTRAINT project_subtasks_pkey PRIMARY KEY (id);


--
-- Name: project_updates project_updates_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_updates
    ADD CONSTRAINT project_updates_pkey PRIMARY KEY (id);


--
-- Name: projects projects_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_pkey PRIMARY KEY (id);


--
-- Name: resolution_discussions resolution_discussions_impact_check; Type: CHECK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE public.resolution_discussions
    ADD CONSTRAINT resolution_discussions_impact_check CHECK (
CASE
    WHEN (penulis = 'Customer'::text) THEN ((dampak_type IS NULL) AND (tambahan_biaya IS NULL) AND (tambahan_hari IS NULL))
    WHEN (penulis = 'Pengawas'::text) THEN
    CASE
        WHEN (dampak_type = 'biaya'::text) THEN ((tambahan_biaya IS NOT NULL) AND (tambahan_biaya > 0) AND (tambahan_hari IS NULL))
        WHEN (dampak_type = 'waktu'::text) THEN ((tambahan_biaya IS NULL) AND (tambahan_hari IS NOT NULL) AND (tambahan_hari > 0))
        WHEN (dampak_type = 'biaya_dan_waktu'::text) THEN ((tambahan_biaya IS NOT NULL) AND (tambahan_biaya > 0) AND (tambahan_hari IS NOT NULL) AND (tambahan_hari > 0))
        ELSE false
    END
    ELSE false
END) NOT VALID;


--
-- Name: resolution_discussions resolution_discussions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resolution_discussions
    ADD CONSTRAINT resolution_discussions_pkey PRIMARY KEY (id);


--
-- Name: design_location_scores unique_design_location; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.design_location_scores
    ADD CONSTRAINT unique_design_location UNIQUE (slug, lokasi);


--
-- Name: designs_slug_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX designs_slug_key ON public.designs USING btree (slug);


--
-- Name: idx_contracts_project; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_contracts_project ON public.contracts USING btree (project_id);


--
-- Name: idx_design_location_scores_cocok; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_design_location_scores_cocok ON public.design_location_scores USING btree (cocok);


--
-- Name: idx_design_location_scores_lokasi; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_design_location_scores_lokasi ON public.design_location_scores USING btree (lokasi);


--
-- Name: idx_design_location_scores_lokasi_cocok; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_design_location_scores_lokasi_cocok ON public.design_location_scores USING btree (lokasi, cocok);


--
-- Name: idx_design_location_scores_peringkat; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_design_location_scores_peringkat ON public.design_location_scores USING btree (slug, peringkat_lokasi_untuk_desain);


--
-- Name: idx_discussions_resolution; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_discussions_resolution ON public.resolution_discussions USING btree (resolution_id);


--
-- Name: idx_foreman_notes_project; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_foreman_notes_project ON public.foreman_notes USING btree (project_id);


--
-- Name: idx_kendala_project; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_kendala_project ON public.kendala USING btree (project_id);


--
-- Name: idx_mandor_profiles_pending; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_mandor_profiles_pending ON public.mandor_profiles USING btree (created_at DESC) WHERE (status = 'pending'::public.verifikasi_status);


--
-- Name: idx_notifications_project_tipe; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notifications_project_tipe ON public.notifications USING btree (project_id, tipe);


--
-- Name: idx_notifications_user; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notifications_user ON public.notifications USING btree (user_id) WHERE (is_read = false);


--
-- Name: idx_notifications_user_unread; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notifications_user_unread ON public.notifications USING btree (user_id) WHERE (is_read = false);


--
-- Name: idx_payment_project; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_payment_project ON public.payment_stages USING btree (project_id);


--
-- Name: idx_payment_project_urutan_unique; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_payment_project_urutan_unique ON public.payment_stages USING btree (project_id, urutan);


--
-- Name: idx_progress_documentation_project; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_progress_documentation_project ON public.progress_documentation USING btree (project_id);


--
-- Name: idx_progress_mandor; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_progress_mandor ON public.progress_reports USING btree (mandor_id);


--
-- Name: idx_progress_reports_stage_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_progress_reports_stage_status ON public.progress_reports USING btree (project_stage_id, status);


--
-- Name: idx_progress_stage; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_progress_stage ON public.progress_reports USING btree (project_stage_id);


--
-- Name: idx_project_documents_project; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_project_documents_project ON public.project_documents USING btree (project_id);


--
-- Name: idx_project_documents_uploaded_by; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_project_documents_uploaded_by ON public.project_documents USING btree (uploaded_by);


--
-- Name: idx_project_mandors_mandor; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_project_mandors_mandor ON public.project_mandors USING btree (mandor_id);


--
-- Name: idx_project_updates_project; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_project_updates_project ON public.project_updates USING btree (project_id, created_at DESC);


--
-- Name: idx_projects_customer; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_projects_customer ON public.projects USING btree (customer_id);


--
-- Name: idx_projects_pengawas; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_projects_pengawas ON public.projects USING btree (pengawas_id);


--
-- Name: idx_recommendations_requirement; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_recommendations_requirement ON public.ai_recommendations USING btree (requirement_id);


--
-- Name: idx_requirements_customer; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_requirements_customer ON public.customer_requirements USING btree (customer_id);


--
-- Name: idx_resolutions_kendala; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_resolutions_kendala ON public.issue_resolutions USING btree (kendala_id);


--
-- Name: idx_resolutions_persetujuan; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_resolutions_persetujuan ON public.issue_resolutions USING btree (persetujuan_customer);


--
-- Name: idx_resolutions_project; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_resolutions_project ON public.issue_resolutions USING btree (project_id);


--
-- Name: idx_stages_project; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_stages_project ON public.project_stages USING btree (project_id);


--
-- Name: idx_subtasks_stage; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_subtasks_stage ON public.project_subtasks USING btree (project_stage_id);


--
-- Name: project_documents_proyek_jenis_uniq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX project_documents_proyek_jenis_uniq ON public.project_documents USING btree (project_id, jenis_dokumen) WHERE (jenis_dokumen = ANY (ARRAY['sertifikat_tanah'::text, 'ktp_pemilik'::text, 'imb_pbg'::text, 'surat_kuasa'::text]));


--
-- Name: project_stages_project_order_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX project_stages_project_order_key ON public.project_stages USING btree (project_id, urutan);


--
-- Name: projects generate_project_contract_on_finalization; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER generate_project_contract_on_finalization BEFORE UPDATE OF status ON public.projects FOR EACH ROW WHEN ((((old.status)::text = 'alokasi_mandor_pengawas'::text) AND ((new.status)::text = 'finalisasi_kontrak'::text))) EXECUTE FUNCTION public.generate_project_contract();


--
-- Name: projects initialize_project_stages_on_project_status; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER initialize_project_stages_on_project_status AFTER INSERT OR UPDATE OF status ON public.projects FOR EACH ROW EXECUTE FUNCTION public.initialize_stages_on_project_start();


--
-- Name: issue_resolutions trg_issue_resolution_enforce; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_issue_resolution_enforce BEFORE INSERT OR UPDATE ON public.issue_resolutions FOR EACH ROW EXECUTE FUNCTION public.enforce_issue_resolution_update();


--
-- Name: mandor_profiles trg_mandor_profile_update; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_mandor_profile_update BEFORE UPDATE ON public.mandor_profiles FOR EACH ROW EXECUTE FUNCTION public.enforce_mandor_profile_update();


--
-- Name: issue_resolutions trg_protect_customer_resolution_impact; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_protect_customer_resolution_impact BEFORE UPDATE ON public.issue_resolutions FOR EACH ROW EXECUTE FUNCTION public.protect_customer_resolution_impact();


--
-- Name: issue_resolutions trg_sync_kendala_from_resolution; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_sync_kendala_from_resolution AFTER INSERT OR UPDATE ON public.issue_resolutions FOR EACH ROW EXECUTE FUNCTION public.sync_kendala_from_resolution();


--
-- Name: ai_recommendations ai_recommendations_design_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ai_recommendations
    ADD CONSTRAINT ai_recommendations_design_id_fkey FOREIGN KEY (design_id) REFERENCES public.designs(id);


--
-- Name: ai_recommendations ai_recommendations_requirement_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ai_recommendations
    ADD CONSTRAINT ai_recommendations_requirement_id_fkey FOREIGN KEY (requirement_id) REFERENCES public.customer_requirements(id) ON DELETE CASCADE;


--
-- Name: contracts contracts_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contracts
    ADD CONSTRAINT contracts_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: customer_requirements customer_requirements_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_requirements
    ADD CONSTRAINT customer_requirements_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.profiles(id);


--
-- Name: design_images design_images_design_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.design_images
    ADD CONSTRAINT design_images_design_id_fkey FOREIGN KEY (design_id) REFERENCES public.designs(id) ON DELETE CASCADE;


--
-- Name: designs designs_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.designs
    ADD CONSTRAINT designs_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.profiles(id);


--
-- Name: design_location_scores fk_design_location_scores_design; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.design_location_scores
    ADD CONSTRAINT fk_design_location_scores_design FOREIGN KEY (slug) REFERENCES public.designs(slug) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: foreman_notes foreman_notes_mandor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.foreman_notes
    ADD CONSTRAINT foreman_notes_mandor_id_fkey FOREIGN KEY (mandor_id) REFERENCES public.mandor_profiles(id);


--
-- Name: foreman_notes foreman_notes_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.foreman_notes
    ADD CONSTRAINT foreman_notes_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: issue_resolutions issue_resolutions_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.issue_resolutions
    ADD CONSTRAINT issue_resolutions_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.profiles(id);


--
-- Name: issue_resolutions issue_resolutions_disetujui_oleh_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.issue_resolutions
    ADD CONSTRAINT issue_resolutions_disetujui_oleh_fkey FOREIGN KEY (disetujui_oleh) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: issue_resolutions issue_resolutions_kendala_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.issue_resolutions
    ADD CONSTRAINT issue_resolutions_kendala_id_fkey FOREIGN KEY (kendala_id) REFERENCES public.kendala(id) ON DELETE CASCADE;


--
-- Name: issue_resolutions issue_resolutions_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.issue_resolutions
    ADD CONSTRAINT issue_resolutions_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: kendala kendala_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kendala
    ADD CONSTRAINT kendala_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: kendala kendala_project_stage_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kendala
    ADD CONSTRAINT kendala_project_stage_id_fkey FOREIGN KEY (project_stage_id) REFERENCES public.project_stages(id);


--
-- Name: kendala kendala_project_subtask_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kendala
    ADD CONSTRAINT kendala_project_subtask_id_fkey FOREIGN KEY (project_subtask_id) REFERENCES public.project_subtasks(id) ON DELETE SET NULL;


--
-- Name: kendala kendala_reported_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kendala
    ADD CONSTRAINT kendala_reported_by_fkey FOREIGN KEY (reported_by) REFERENCES public.mandor_profiles(id);


--
-- Name: mandor_profiles mandor_profiles_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mandor_profiles
    ADD CONSTRAINT mandor_profiles_id_fkey FOREIGN KEY (id) REFERENCES public.profiles(id) ON DELETE CASCADE;


--
-- Name: mandor_profiles mandor_profiles_verified_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mandor_profiles
    ADD CONSTRAINT mandor_profiles_verified_by_fkey FOREIGN KEY (verified_by) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: notifications notifications_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: notifications notifications_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.profiles(id) ON DELETE CASCADE;


--
-- Name: payment_stages payment_stages_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payment_stages
    ADD CONSTRAINT payment_stages_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: pengawas_profiles pengawas_profiles_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengawas_profiles
    ADD CONSTRAINT pengawas_profiles_id_fkey FOREIGN KEY (id) REFERENCES public.profiles(id) ON DELETE CASCADE;


--
-- Name: profiles profiles_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_id_fkey FOREIGN KEY (id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: progress_documentation progress_documentation_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.progress_documentation
    ADD CONSTRAINT progress_documentation_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: progress_documentation progress_documentation_project_stage_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.progress_documentation
    ADD CONSTRAINT progress_documentation_project_stage_id_fkey FOREIGN KEY (project_stage_id) REFERENCES public.project_stages(id) ON DELETE CASCADE;


--
-- Name: progress_documentation progress_documentation_uploaded_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.progress_documentation
    ADD CONSTRAINT progress_documentation_uploaded_by_fkey FOREIGN KEY (uploaded_by) REFERENCES public.profiles(id);


--
-- Name: progress_reports progress_reports_mandor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.progress_reports
    ADD CONSTRAINT progress_reports_mandor_id_fkey FOREIGN KEY (mandor_id) REFERENCES public.mandor_profiles(id);


--
-- Name: progress_reports progress_reports_project_stage_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.progress_reports
    ADD CONSTRAINT progress_reports_project_stage_id_fkey FOREIGN KEY (project_stage_id) REFERENCES public.project_stages(id) ON DELETE CASCADE;


--
-- Name: progress_reports progress_reports_project_subtask_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.progress_reports
    ADD CONSTRAINT progress_reports_project_subtask_id_fkey FOREIGN KEY (project_subtask_id) REFERENCES public.project_subtasks(id) ON DELETE SET NULL;


--
-- Name: progress_reports progress_reports_verified_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.progress_reports
    ADD CONSTRAINT progress_reports_verified_by_fkey FOREIGN KEY (verified_by) REFERENCES public.pengawas_profiles(id);


--
-- Name: project_documents project_documents_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_documents
    ADD CONSTRAINT project_documents_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: project_documents project_documents_uploaded_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_documents
    ADD CONSTRAINT project_documents_uploaded_by_fkey FOREIGN KEY (uploaded_by) REFERENCES public.profiles(id);


--
-- Name: project_mandors project_mandors_assigned_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_mandors
    ADD CONSTRAINT project_mandors_assigned_by_fkey FOREIGN KEY (assigned_by) REFERENCES public.profiles(id);


--
-- Name: project_mandors project_mandors_mandor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_mandors
    ADD CONSTRAINT project_mandors_mandor_id_fkey FOREIGN KEY (mandor_id) REFERENCES public.mandor_profiles(id);


--
-- Name: project_mandors project_mandors_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_mandors
    ADD CONSTRAINT project_mandors_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: project_stages project_stages_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_stages
    ADD CONSTRAINT project_stages_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: project_stages project_stages_updated_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_stages
    ADD CONSTRAINT project_stages_updated_by_fkey FOREIGN KEY (updated_by) REFERENCES public.profiles(id);


--
-- Name: project_subtasks project_subtasks_project_stage_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_subtasks
    ADD CONSTRAINT project_subtasks_project_stage_id_fkey FOREIGN KEY (project_stage_id) REFERENCES public.project_stages(id) ON DELETE CASCADE;


--
-- Name: project_updates project_updates_pengawas_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_updates
    ADD CONSTRAINT project_updates_pengawas_id_fkey FOREIGN KEY (pengawas_id) REFERENCES public.pengawas_profiles(id);


--
-- Name: project_updates project_updates_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_updates
    ADD CONSTRAINT project_updates_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: projects projects_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.profiles(id);


--
-- Name: projects projects_design_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_design_id_fkey FOREIGN KEY (design_id) REFERENCES public.designs(id);


--
-- Name: projects projects_pengawas_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_pengawas_id_fkey FOREIGN KEY (pengawas_id) REFERENCES public.pengawas_profiles(id);


--
-- Name: projects projects_requirement_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_requirement_id_fkey FOREIGN KEY (requirement_id) REFERENCES public.customer_requirements(id);


--
-- Name: resolution_discussions resolution_discussions_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resolution_discussions
    ADD CONSTRAINT resolution_discussions_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.profiles(id);


--
-- Name: resolution_discussions resolution_discussions_resolution_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resolution_discussions
    ADD CONSTRAINT resolution_discussions_resolution_id_fkey FOREIGN KEY (resolution_id) REFERENCES public.issue_resolutions(id) ON DELETE CASCADE;


--
-- Name: design_location_scores Allow public read design location scores; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Allow public read design location scores" ON public.design_location_scores FOR SELECT TO authenticated, anon USING (true);


--
-- Name: ai_recommendations; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.ai_recommendations ENABLE ROW LEVEL SECURITY;

--
-- Name: contracts; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.contracts ENABLE ROW LEVEL SECURITY;

--
-- Name: contracts contracts_test_customer_sign; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY contracts_test_customer_sign ON public.contracts FOR UPDATE TO authenticated USING ((public.project_mode_matches(project_id) AND (EXISTS ( SELECT 1
   FROM public.projects p
  WHERE ((p.id = contracts.project_id) AND (p.customer_id = auth.uid())))))) WITH CHECK ((public.project_mode_matches(project_id) AND (EXISTS ( SELECT 1
   FROM public.projects p
  WHERE ((p.id = contracts.project_id) AND (p.customer_id = auth.uid()))))));


--
-- Name: contracts contracts_test_isolation_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY contracts_test_isolation_select ON public.contracts FOR SELECT TO authenticated USING ((public.project_mode_matches(project_id) AND public.is_project_member(project_id)));


--
-- Name: POLICY contracts_test_isolation_select ON contracts; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON POLICY contracts_test_isolation_select ON public.contracts IS 'Test isolation: contracts only visible to same-mode project members.';


--
-- Name: contracts contracts_test_staff_write; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY contracts_test_staff_write ON public.contracts TO authenticated USING ((public.project_mode_matches(project_id) AND public.is_project_pengawas(project_id))) WITH CHECK ((public.project_mode_matches(project_id) AND public.is_project_pengawas(project_id)));


--
-- Name: customer_requirements; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.customer_requirements ENABLE ROW LEVEL SECURITY;

--
-- Name: design_images; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.design_images ENABLE ROW LEVEL SECURITY;

--
-- Name: design_images design_images_admin_write; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY design_images_admin_write ON public.design_images USING ((public.get_my_role() = 'admin'::public.user_role)) WITH CHECK ((public.get_my_role() = 'admin'::public.user_role));


--
-- Name: design_images design_images_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY design_images_select ON public.design_images FOR SELECT USING ((EXISTS ( SELECT 1
   FROM public.designs d
  WHERE ((d.id = design_images.design_id) AND (d.is_active OR (public.get_my_role() = 'admin'::public.user_role))))));


--
-- Name: design_location_scores; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.design_location_scores ENABLE ROW LEVEL SECURITY;

--
-- Name: designs; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.designs ENABLE ROW LEVEL SECURITY;

--
-- Name: designs designs_admin_write; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY designs_admin_write ON public.designs USING ((public.get_my_role() = 'admin'::public.user_role)) WITH CHECK ((public.get_my_role() = 'admin'::public.user_role));


--
-- Name: designs designs_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY designs_select ON public.designs FOR SELECT USING (((is_active = true) OR (public.get_my_role() = 'admin'::public.user_role)));


--
-- Name: foreman_notes; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.foreman_notes ENABLE ROW LEVEL SECURITY;

--
-- Name: foreman_notes foreman_notes_test_insert; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY foreman_notes_test_insert ON public.foreman_notes FOR INSERT TO authenticated WITH CHECK ((public.project_mode_matches(project_id) AND (mandor_id = auth.uid()) AND public.is_project_mandor(project_id)));


--
-- Name: foreman_notes foreman_notes_test_isolation_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY foreman_notes_test_isolation_select ON public.foreman_notes FOR SELECT TO authenticated USING ((public.project_mode_matches(project_id) AND public.is_project_member(project_id)));


--
-- Name: issue_resolutions; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.issue_resolutions ENABLE ROW LEVEL SECURITY;

--
-- Name: issue_resolutions issue_resolutions_test_customer_decide; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY issue_resolutions_test_customer_decide ON public.issue_resolutions FOR UPDATE TO authenticated USING ((public.project_mode_matches(project_id) AND (EXISTS ( SELECT 1
   FROM public.projects p
  WHERE ((p.id = issue_resolutions.project_id) AND (p.customer_id = auth.uid())))))) WITH CHECK ((public.project_mode_matches(project_id) AND (EXISTS ( SELECT 1
   FROM public.projects p
  WHERE ((p.id = issue_resolutions.project_id) AND (p.customer_id = auth.uid()))))));


--
-- Name: issue_resolutions issue_resolutions_test_isolation_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY issue_resolutions_test_isolation_select ON public.issue_resolutions FOR SELECT TO authenticated USING ((public.project_mode_matches(project_id) AND public.is_project_member(project_id)));


--
-- Name: issue_resolutions issue_resolutions_test_staff_manage; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY issue_resolutions_test_staff_manage ON public.issue_resolutions TO authenticated USING ((public.project_mode_matches(project_id) AND public.is_project_pengawas(project_id))) WITH CHECK ((public.project_mode_matches(project_id) AND public.is_project_pengawas(project_id)));


--
-- Name: kendala; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.kendala ENABLE ROW LEVEL SECURITY;

--
-- Name: kendala kendala_test_insert; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY kendala_test_insert ON public.kendala FOR INSERT TO authenticated WITH CHECK ((public.project_mode_matches(project_id) AND (reported_by = auth.uid()) AND public.is_project_mandor(project_id)));


--
-- Name: kendala kendala_test_isolation_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY kendala_test_isolation_select ON public.kendala FOR SELECT TO authenticated USING ((public.project_mode_matches(project_id) AND public.is_project_member(project_id)));


--
-- Name: kendala kendala_test_update; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY kendala_test_update ON public.kendala FOR UPDATE TO authenticated USING ((public.project_mode_matches(project_id) AND public.is_project_pengawas(project_id))) WITH CHECK ((public.project_mode_matches(project_id) AND public.is_project_pengawas(project_id)));


--
-- Name: design_location_scores location_scores_select_authenticated; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY location_scores_select_authenticated ON public.design_location_scores FOR SELECT TO authenticated USING (true);


--
-- Name: mandor_profiles mandor_admin_verify; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY mandor_admin_verify ON public.mandor_profiles FOR UPDATE USING ((public.get_my_role() = 'admin'::public.user_role)) WITH CHECK ((public.get_my_role() = 'admin'::public.user_role));


--
-- Name: mandor_profiles mandor_insert_own; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY mandor_insert_own ON public.mandor_profiles FOR INSERT TO authenticated WITH CHECK (((id = auth.uid()) AND (public.get_my_role() = 'mandor'::public.user_role) AND (status = 'pending'::public.verifikasi_status)));


--
-- Name: mandor_profiles; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.mandor_profiles ENABLE ROW LEVEL SECURITY;

--
-- Name: mandor_profiles mandor_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY mandor_select ON public.mandor_profiles FOR SELECT USING (((id = auth.uid()) OR (status = 'approved'::public.verifikasi_status) OR (public.get_my_role() = ANY (ARRAY['admin'::public.user_role, 'pengawas'::public.user_role]))));


--
-- Name: mandor_profiles mandor_update_own; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY mandor_update_own ON public.mandor_profiles FOR UPDATE TO authenticated USING (((id = auth.uid()) AND (public.get_my_role() = 'mandor'::public.user_role) AND (status = 'pending'::public.verifikasi_status))) WITH CHECK (((id = auth.uid()) AND (public.get_my_role() = 'mandor'::public.user_role) AND (status = 'pending'::public.verifikasi_status) AND (catatan_verifikasi IS NULL) AND (verified_at IS NULL) AND (verified_by IS NULL)));


--
-- Name: notifications; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.notifications ENABLE ROW LEVEL SECURITY;

--
-- Name: notifications notifications_test_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY notifications_test_select ON public.notifications FOR SELECT TO authenticated USING (((user_id = auth.uid()) AND public.profile_mode_matches(user_id) AND ((project_id IS NULL) OR public.project_mode_matches(project_id))));


--
-- Name: notifications notifications_test_update; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY notifications_test_update ON public.notifications FOR UPDATE TO authenticated USING (((user_id = auth.uid()) AND public.profile_mode_matches(user_id) AND ((project_id IS NULL) OR public.project_mode_matches(project_id)))) WITH CHECK (((user_id = auth.uid()) AND public.profile_mode_matches(user_id) AND ((project_id IS NULL) OR public.project_mode_matches(project_id))));


--
-- Name: payment_stages; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.payment_stages ENABLE ROW LEVEL SECURITY;

--
-- Name: payment_stages payment_stages_test_isolation_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY payment_stages_test_isolation_select ON public.payment_stages FOR SELECT TO authenticated USING ((public.project_mode_matches(project_id) AND public.is_project_member(project_id)));


--
-- Name: payment_stages payment_stages_test_write; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY payment_stages_test_write ON public.payment_stages TO authenticated USING ((public.project_mode_matches(project_id) AND public.is_project_pengawas(project_id))) WITH CHECK ((public.project_mode_matches(project_id) AND public.is_project_pengawas(project_id)));


--
-- Name: pengawas_profiles pengawas_admin_write; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY pengawas_admin_write ON public.pengawas_profiles USING ((public.get_my_role() = 'admin'::public.user_role)) WITH CHECK ((public.get_my_role() = 'admin'::public.user_role));


--
-- Name: pengawas_profiles; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.pengawas_profiles ENABLE ROW LEVEL SECURITY;

--
-- Name: pengawas_profiles pengawas_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY pengawas_select ON public.pengawas_profiles FOR SELECT USING (true);


--
-- Name: profiles; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

--
-- Name: profiles profiles_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY profiles_select ON public.profiles FOR SELECT TO authenticated USING (((id = auth.uid()) OR public.profile_mode_matches(id)));


--
-- Name: POLICY profiles_select ON profiles; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON POLICY profiles_select ON public.profiles IS 'Test isolation: users can only see profiles in their mode (test/non-test).';


--
-- Name: profiles profiles_update_own; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY profiles_update_own ON public.profiles FOR UPDATE TO authenticated USING (((id = auth.uid()) AND public.profile_mode_matches(id))) WITH CHECK (((id = auth.uid()) AND public.profile_mode_matches(id) AND (role = public.get_my_role())));


--
-- Name: progress_documentation; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.progress_documentation ENABLE ROW LEVEL SECURITY;

--
-- Name: progress_documentation progress_documentation_test_insert; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY progress_documentation_test_insert ON public.progress_documentation FOR INSERT TO authenticated WITH CHECK (((uploaded_by = auth.uid()) AND (((project_id IS NOT NULL) AND public.project_mode_matches(project_id) AND (public.is_project_pengawas(project_id) OR public.is_project_mandor(project_id))) OR ((project_stage_id IS NOT NULL) AND (EXISTS ( SELECT 1
   FROM public.project_stages s
  WHERE ((s.id = progress_documentation.project_stage_id) AND public.project_mode_matches(s.project_id) AND (public.is_project_pengawas(s.project_id) OR public.is_project_mandor(s.project_id)))))))));


--
-- Name: progress_documentation progress_documentation_test_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY progress_documentation_test_select ON public.progress_documentation FOR SELECT TO authenticated USING ((((project_id IS NOT NULL) AND public.project_mode_matches(project_id) AND public.is_project_member(project_id)) OR ((project_stage_id IS NOT NULL) AND (EXISTS ( SELECT 1
   FROM public.project_stages s
  WHERE ((s.id = progress_documentation.project_stage_id) AND public.project_mode_matches(s.project_id) AND public.is_project_member(s.project_id)))))));


--
-- Name: progress_reports; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.progress_reports ENABLE ROW LEVEL SECURITY;

--
-- Name: progress_reports progress_reports_test_insert; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY progress_reports_test_insert ON public.progress_reports FOR INSERT TO authenticated WITH CHECK (((mandor_id = auth.uid()) AND (EXISTS ( SELECT 1
   FROM public.project_stages s
  WHERE ((s.id = progress_reports.project_stage_id) AND public.project_mode_matches(s.project_id) AND public.is_project_mandor(s.project_id))))));


--
-- Name: progress_reports progress_reports_test_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY progress_reports_test_select ON public.progress_reports FOR SELECT TO authenticated USING ((EXISTS ( SELECT 1
   FROM public.project_stages s
  WHERE ((s.id = progress_reports.project_stage_id) AND public.project_mode_matches(s.project_id) AND (((s.project_id IN ( SELECT p.id
           FROM public.projects p
          WHERE (p.customer_id = auth.uid()))) AND (s.status = 'verified'::text)) OR public.is_project_pengawas(s.project_id) OR public.is_project_mandor(s.project_id))))));


--
-- Name: progress_reports progress_reports_test_update; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY progress_reports_test_update ON public.progress_reports FOR UPDATE TO authenticated USING ((EXISTS ( SELECT 1
   FROM public.project_stages s
  WHERE ((s.id = progress_reports.project_stage_id) AND public.project_mode_matches(s.project_id) AND public.is_project_pengawas(s.project_id))))) WITH CHECK ((EXISTS ( SELECT 1
   FROM public.project_stages s
  WHERE ((s.id = progress_reports.project_stage_id) AND public.project_mode_matches(s.project_id) AND public.is_project_pengawas(s.project_id)))));


--
-- Name: project_documents; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.project_documents ENABLE ROW LEVEL SECURITY;

--
-- Name: project_documents project_documents_admin_review_update; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY project_documents_admin_review_update ON public.project_documents FOR UPDATE TO authenticated USING ((public.project_mode_matches(project_id) AND (public.get_my_role() = 'admin'::public.user_role))) WITH CHECK ((public.project_mode_matches(project_id) AND (public.get_my_role() = 'admin'::public.user_role)));


--
-- Name: project_documents project_documents_test_delete; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY project_documents_test_delete ON public.project_documents FOR DELETE TO authenticated USING ((public.project_mode_matches(project_id) AND ((uploaded_by = auth.uid()) OR public.is_project_pengawas(project_id))));


--
-- Name: project_documents project_documents_test_insert; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY project_documents_test_insert ON public.project_documents FOR INSERT TO authenticated WITH CHECK ((public.project_mode_matches(project_id) AND ((uploaded_by = auth.uid()) OR (public.get_my_role() = 'admin'::public.user_role))));


--
-- Name: project_documents project_documents_test_isolation_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY project_documents_test_isolation_select ON public.project_documents FOR SELECT TO authenticated USING ((public.project_mode_matches(project_id) AND public.is_project_member(project_id)));


--
-- Name: POLICY project_documents_test_isolation_select ON project_documents; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON POLICY project_documents_test_isolation_select ON public.project_documents IS 'Test isolation: documents only visible to same-mode project members.';


--
-- Name: project_documents project_documents_test_update; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY project_documents_test_update ON public.project_documents FOR UPDATE TO authenticated USING ((public.project_mode_matches(project_id) AND ((uploaded_by = auth.uid()) OR public.is_project_pengawas(project_id)))) WITH CHECK ((public.project_mode_matches(project_id) AND ((uploaded_by = auth.uid()) OR public.is_project_pengawas(project_id))));


--
-- Name: project_mandors; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.project_mandors ENABLE ROW LEVEL SECURITY;

--
-- Name: project_mandors project_mandors_test_isolation_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY project_mandors_test_isolation_select ON public.project_mandors FOR SELECT TO authenticated USING ((public.project_mode_matches(project_id) AND public.is_project_member(project_id)));


--
-- Name: project_mandors project_mandors_test_manage; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY project_mandors_test_manage ON public.project_mandors TO authenticated USING ((public.project_mode_matches(project_id) AND public.is_project_pengawas(project_id))) WITH CHECK ((public.project_mode_matches(project_id) AND public.is_project_pengawas(project_id) AND (EXISTS ( SELECT 1
   FROM public.profiles p
  WHERE ((p.id = project_mandors.mandor_id) AND (p.is_test_user = public.is_test_user()))))));


--
-- Name: project_stages; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.project_stages ENABLE ROW LEVEL SECURITY;

--
-- Name: project_stages project_stages_test_isolation_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY project_stages_test_isolation_select ON public.project_stages FOR SELECT TO authenticated USING ((public.project_mode_matches(project_id) AND public.is_project_member(project_id)));


--
-- Name: project_stages project_stages_test_staff_write; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY project_stages_test_staff_write ON public.project_stages TO authenticated USING ((public.project_mode_matches(project_id) AND public.is_project_pengawas(project_id))) WITH CHECK ((public.project_mode_matches(project_id) AND public.is_project_pengawas(project_id)));


--
-- Name: project_subtasks; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.project_subtasks ENABLE ROW LEVEL SECURITY;

--
-- Name: project_subtasks project_subtasks_test_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY project_subtasks_test_select ON public.project_subtasks FOR SELECT TO authenticated USING ((EXISTS ( SELECT 1
   FROM public.project_stages s
  WHERE ((s.id = project_subtasks.project_stage_id) AND public.project_mode_matches(s.project_id) AND public.is_project_member(s.project_id)))));


--
-- Name: project_subtasks project_subtasks_test_staff_manage; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY project_subtasks_test_staff_manage ON public.project_subtasks TO authenticated USING ((EXISTS ( SELECT 1
   FROM public.project_stages s
  WHERE ((s.id = project_subtasks.project_stage_id) AND public.project_mode_matches(s.project_id) AND public.is_project_pengawas(s.project_id))))) WITH CHECK ((EXISTS ( SELECT 1
   FROM public.project_stages s
  WHERE ((s.id = project_subtasks.project_stage_id) AND public.project_mode_matches(s.project_id) AND public.is_project_pengawas(s.project_id)))));


--
-- Name: project_updates; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.project_updates ENABLE ROW LEVEL SECURITY;

--
-- Name: project_updates project_updates_test_insert; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY project_updates_test_insert ON public.project_updates FOR INSERT TO authenticated WITH CHECK ((public.project_mode_matches(project_id) AND (pengawas_id = auth.uid()) AND public.is_project_pengawas(project_id)));


--
-- Name: project_updates project_updates_test_isolation_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY project_updates_test_isolation_select ON public.project_updates FOR SELECT TO authenticated USING ((public.project_mode_matches(project_id) AND public.is_project_member(project_id)));


--
-- Name: projects; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.projects ENABLE ROW LEVEL SECURITY;

--
-- Name: projects projects_admin_document_review_update; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY projects_admin_document_review_update ON public.projects FOR UPDATE TO authenticated USING ((public.project_mode_matches(id) AND (public.get_my_role() = 'admin'::public.user_role) AND (status = ANY (ARRAY['draft'::public.project_status, 'verifikasi_dokumen'::public.project_status, 'revisi_dokumen'::public.project_status])))) WITH CHECK ((public.project_mode_matches(id) AND (public.get_my_role() = 'admin'::public.user_role) AND (status = ANY (ARRAY['draft'::public.project_status, 'verifikasi_dokumen'::public.project_status, 'revisi_dokumen'::public.project_status, 'alokasi_mandor_pengawas'::public.project_status]))));


--
-- Name: projects projects_admin_supervisor_allocation_update; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY projects_admin_supervisor_allocation_update ON public.projects FOR UPDATE TO authenticated USING ((public.project_mode_matches(id) AND (public.get_my_role() = 'admin'::public.user_role) AND (status = 'alokasi_mandor_pengawas'::public.project_status) AND (pengawas_id IS NULL))) WITH CHECK ((public.project_mode_matches(id) AND (public.get_my_role() = 'admin'::public.user_role) AND (status = 'alokasi_mandor_pengawas'::public.project_status) AND (pengawas_id IS NOT NULL)));


--
-- Name: projects projects_customer_delete_draft; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY projects_customer_delete_draft ON public.projects FOR DELETE TO authenticated USING (((customer_id = auth.uid()) AND public.project_mode_matches(id) AND (status = ANY (ARRAY['draft'::public.project_status, 'verifikasi_dokumen'::public.project_status, 'revisi_dokumen'::public.project_status, 'alokasi_mandor_pengawas'::public.project_status, 'finalisasi_kontrak'::public.project_status])) AND (NOT (EXISTS ( SELECT 1
   FROM public.contracts c
  WHERE ((c.project_id = projects.id) AND ((c.signed_customer_at IS NOT NULL) OR (c.status = ANY (ARRAY['aktif'::public.contract_status, 'selesai'::public.contract_status])))))))));


--
-- Name: projects projects_customer_insert; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY projects_customer_insert ON public.projects FOR INSERT TO authenticated WITH CHECK ((customer_id = auth.uid()));


--
-- Name: POLICY projects_customer_insert ON projects; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON POLICY projects_customer_insert ON public.projects IS 'Allow customers to create projects. Mode isolation enforced on SELECT via project_mode_matches().';


--
-- Name: projects projects_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY projects_select ON public.projects FOR SELECT TO authenticated USING ((public.project_mode_matches(id) AND ((customer_id = auth.uid()) OR (pengawas_id = auth.uid()) OR public.is_project_mandor(id) OR (public.get_my_role() = 'admin'::public.user_role))));


--
-- Name: projects projects_select_own_immediate; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY projects_select_own_immediate ON public.projects FOR SELECT TO authenticated USING ((customer_id = auth.uid()));


--
-- Name: POLICY projects_select_own_immediate ON projects; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON POLICY projects_select_own_immediate ON public.projects IS 'Allow immediate SELECT of own projects after INSERT, before mode isolation applies.';


--
-- Name: projects projects_update; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY projects_update ON public.projects FOR UPDATE TO authenticated USING ((public.project_mode_matches(id) AND ((customer_id = auth.uid()) OR (pengawas_id = auth.uid())))) WITH CHECK ((public.project_mode_matches(id) AND ((customer_id = auth.uid()) OR (pengawas_id = auth.uid()))));


--
-- Name: ai_recommendations recommendations_test_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY recommendations_test_select ON public.ai_recommendations FOR SELECT TO authenticated USING ((EXISTS ( SELECT 1
   FROM (public.customer_requirements r
     JOIN public.profiles p ON ((p.id = r.customer_id)))
  WHERE ((r.id = ai_recommendations.requirement_id) AND (r.customer_id = auth.uid()) AND (p.is_test_user = public.is_test_user())))));


--
-- Name: customer_requirements requirements_test_owner; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY requirements_test_owner ON public.customer_requirements TO authenticated USING (((customer_id = auth.uid()) AND (EXISTS ( SELECT 1
   FROM public.profiles p
  WHERE ((p.id = customer_requirements.customer_id) AND (p.is_test_user = public.is_test_user())))))) WITH CHECK (((customer_id = auth.uid()) AND (EXISTS ( SELECT 1
   FROM public.profiles p
  WHERE ((p.id = customer_requirements.customer_id) AND (p.is_test_user = public.is_test_user()))))));


--
-- Name: resolution_discussions; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.resolution_discussions ENABLE ROW LEVEL SECURITY;

--
-- Name: resolution_discussions resolution_discussions_test_insert; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY resolution_discussions_test_insert ON public.resolution_discussions FOR INSERT TO authenticated WITH CHECK (((created_by = auth.uid()) AND (EXISTS ( SELECT 1
   FROM public.issue_resolutions r
  WHERE ((r.id = resolution_discussions.resolution_id) AND public.project_mode_matches(r.project_id) AND public.is_project_member(r.project_id))))));


--
-- Name: resolution_discussions resolution_discussions_test_select; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY resolution_discussions_test_select ON public.resolution_discussions FOR SELECT TO authenticated USING ((EXISTS ( SELECT 1
   FROM public.issue_resolutions r
  WHERE ((r.id = resolution_discussions.resolution_id) AND public.project_mode_matches(r.project_id) AND public.is_project_member(r.project_id)))));


--
-- PostgreSQL database dump complete
--

\unrestrict TdKfGNb2ls8LwL1Owx9mbaXGEEvaeb9JLAjIxeBBKV53FxwcnwZ8U7Tc0zLI9hV

