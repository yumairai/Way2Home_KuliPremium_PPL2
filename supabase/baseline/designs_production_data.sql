--
-- PostgreSQL database dump
--

\restrict Hi6lG0GbzXdLzDbbaguyB3O3OcS6mXYxk0rwBoPxlZoWiDGFVTQmhDe3tydZ23j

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
-- Data for Name: designs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.designs (id, nama, gaya_arsitektur, luas_bangunan, jumlah_kamar_tidur, jumlah_kamar_mandi, spesifikasi, estimasi_biaya, estimasi_durasi_hari, is_active, created_by, created_at, slug, deskripsi, luas_tanah, jumlah_lantai, lokasi, highlights, durasi_bulan, dasar_pemetaan) FROM stdin;
bcbe5ca9-33b9-4050-8e95-6eaf2f4e01da	Kediaman Bayu Kencana	Tropis Modern	74	2	\N	{}	340000000	150	t	\N	2026-11-09 17:42:40.281747+00	kediaman-bayu-kencana	Kediaman Bayu Kencana adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 175 m² dengan 2 kamar tidur. Menghadirkan hubungan erat antara ruang dalam dan taman dengan material alami.	175	1	\N	{"Overhang atap lebar","Talang dan drainase terencana","Taman resapan","Taman depan"}	5	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
26226aca-e5f4-42ae-8f84-362c4383d435	Griya Nordik Utama	Skandinavia	89	3	\N	{}	524000000	180	t	\N	2026-11-09 17:42:40.281747+00	griya-nordik-utama	Griya Nordik Utama adalah konsep rumah bergaya Skandinavia dua lantai di atas lahan 90 m² dengan 3 kamar tidur. Menonjolkan kenyamanan ala hygge, jendela lebar, dan perabot fungsional.	90	2	\N	{"Bukaan dengan pelindung matahari","Material tahan lembap","Talang dan drainase terencana","Ruang keluarga luas","Pencahayaan alami"}	6	{"Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
e5686ee3-daaa-4858-981a-5d77cce07390	Rumah Hening Permata	Japandi	243	6	\N	{}	2026000000	330	t	\N	2026-11-09 17:42:40.281747+00	rumah-hening-permata	Rumah Hening Permata adalah konsep rumah bergaya Japandi dua lantai di atas lahan 215 m² dengan 6 kamar tidur. Menekankan keseimbangan, ruang kosong yang disengaja, dan material jujur.	215	2	\N	{"Overhang atap lebar","Taman resapan","Taman depan","Penyimpanan terintegrasi","Pencahayaan alami","Ruang multifungsi"}	11	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
050ee750-e873-4ae0-8d1d-9f463310beac	Griya Embun Flamboyan	Skandinavia	98	3	\N	{}	608000000	150	t	\N	2026-11-09 17:42:40.281747+00	griya-embun-flamboyan	Griya Embun Flamboyan adalah konsep rumah bergaya Skandinavia satu lantai di atas lahan 180 m² dengan 3 kamar tidur. Ruang bersama yang lapang dengan pencahayaan alami sebagai unsur utama.	180	1	\N	{"Lantai terangkat","Talang dan drainase terencana","Dapur terbuka","Jendela sudut"}	5	{"Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
4949d0ac-7935-4661-9efe-8a6bec1a4229	Griya Lengkung Surya	Kontemporer	121	3	\N	{}	917000000	210	t	\N	2026-11-09 17:42:40.281747+00	griya-lengkung-surya	Griya Lengkung Surya adalah konsep rumah bergaya Kontemporer satu lantai di atas lahan 210 m² dengan 3 kamar tidur. Massa bangunan dinamis dengan kombinasi bidang dan fasad yang ekspresif.	210	1	\N	{"Material tahan lembap","Taman depan",Carport,"Area kerja"}	7	{"Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan."}
3565ae9e-2fdc-494f-a6f1-d3a347840062	Kediaman Sunda Telaga	Tradisional Modern	126	3	\N	{}	655000000	180	t	\N	2026-11-09 17:42:40.281747+00	kediaman-sunda-telaga	Kediaman Sunda Telaga adalah konsep rumah bergaya Tradisional Modern satu lantai di atas lahan 335 m² dengan 3 kamar tidur. Menghadirkan kesan rumah tradisional yang hangat dengan ruang keluarga yang lapang.	335	1	\N	{"Ventilasi silang","Teras beratap","Lantai terangkat","Talang dan drainase terencana","Ruang keluarga luas","Ruang multifungsi"}	6	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
08dc78dd-888f-4f6d-9021-9ec94ef82275	Kediaman Salju Pelangi	Skandinavia	168	4	\N	{}	1085000000	270	t	\N	2026-11-09 17:42:40.281747+00	kediaman-salju-pelangi	Kediaman Salju Pelangi adalah konsep rumah bergaya Skandinavia dua lantai di atas lahan 155 m² dengan 4 kamar tidur. Interior terang dengan palet putih dan kayu muda yang memberi kesan hangat dan sederhana.	155	2	\N	{"Bukaan dengan pelindung matahari","Taman resapan","Ruang keluarga luas","Jendela sudut","Pencahayaan alami"}	9	{"Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
dfff214a-3056-43f1-827f-defd8ff0e150	Griya Birch Harmoni	Skandinavia	179	4	\N	{}	1136000000	300	t	\N	2026-11-09 17:42:40.281747+00	griya-birch-harmoni	Griya Birch Harmoni adalah konsep rumah bergaya Skandinavia dua lantai di atas lahan 160 m² dengan 4 kamar tidur. Interior terang dengan palet putih dan kayu muda yang memberi kesan hangat dan sederhana.	160	2	\N	{"Plafon tinggi","Overhang atap lebar","Ruang keluarga luas","Penyimpanan terintegrasi","Pencahayaan alami"}	10	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan."}
1230a166-9c01-4a48-ae8b-5520026d71c9	Kediaman Ekspos Fajar	Industrial	162	5	\N	{}	1052000000	240	t	\N	2026-11-09 17:42:40.281747+00	kediaman-ekspos-fajar	Kediaman Ekspos Fajar adalah konsep rumah bergaya Industrial dua lantai di atas lahan 170 m² dengan 5 kamar tidur. Estetika mentah yang jujur terhadap struktur dan instalasi bangunan.	170	2	\N	{"Bukaan dengan pelindung matahari","Ruang keluarga luas","Dapur terbuka","Area kerja"}	8	{"Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
f199fbd5-6680-4cb0-a0e4-91baf10807c3	Griya Gudang Dahlia	Industrial	66	2	\N	{}	298000000	150	t	\N	2026-11-09 17:42:40.281747+00	griya-gudang-dahlia	Griya Gudang Dahlia adalah konsep rumah bergaya Industrial satu lantai di atas lahan 145 m² dengan 2 kamar tidur. Estetika mentah yang jujur terhadap struktur dan instalasi bangunan.	145	1	\N	{"Plafon tinggi","Taman resapan","Penyimpanan terintegrasi"}	5	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
5d26bc6c-c20d-4112-9de2-8b2ed416c2dc	Kediaman Senyap Kamboja	Minimalis Modern	117	3	\N	{}	704000000	210	t	\N	2026-11-09 17:42:40.281747+00	kediaman-senyap-kamboja	Kediaman Senyap Kamboja adalah konsep rumah bergaya Minimalis Modern dua lantai di atas lahan 155 m² dengan 3 kamar tidur. Komposisi massa bersih dengan bidang polos dan palet warna netral.	155	2	\N	{"Plafon tinggi","Overhang atap lebar","Taman depan","Ruang keluarga luas","Dapur terbuka"}	7	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan."}
764c799c-dbe9-46da-bad1-af61bfb0578c	Griya Seimbang Taman	Japandi	192	5	\N	{}	1360000000	300	t	\N	2026-11-09 17:42:40.281747+00	griya-seimbang-taman	Griya Seimbang Taman adalah konsep rumah bergaya Japandi dua lantai di atas lahan 180 m² dengan 5 kamar tidur. Menekankan keseimbangan, ruang kosong yang disengaja, dan material jujur.	180	2	\N	{"Ventilasi silang","Talang dan drainase terencana","Ruang servis berventilasi","Taman resapan","Ruang multifungsi"}	10	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
7480d513-6551-41a2-bdc8-9d346d5be14c	Griya Bayu Lavender	Tropis Modern	42	2	\N	{}	253000000	120	t	\N	2026-11-09 17:42:40.281747+00	griya-bayu-lavender	Griya Bayu Lavender adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 95 m² dengan 2 kamar tidur. Konsep rumah terbuka dengan atap teduh dan ruang transisi yang akrab dengan alam.	95	1	\N	{"Talang dan drainase terencana","Taman resapan","Taman depan","Ruang multifungsi"}	4	{"Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
c20c3c9e-43de-4fad-a25d-e964ad708013	Griya Embun Kirana	Skandinavia	81	2	\N	{}	556000000	180	t	\N	2026-11-09 17:42:40.281747+00	griya-embun-kirana	Griya Embun Kirana adalah konsep rumah bergaya Skandinavia dua lantai di atas lahan 90 m² dengan 2 kamar tidur. Interior terang dengan palet putih dan kayu muda yang memberi kesan hangat dan sederhana.	90	2	\N	{"Teras beratap","Lantai terangkat","Pencahayaan alami"}	6	{"Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
ea4df5df-93af-4acc-aa0c-21e2540340cf	Kediaman Saung Taman	Tradisional Modern	163	4	\N	{}	905000000	240	t	\N	2026-11-09 17:42:40.281747+00	kediaman-saung-taman	Kediaman Saung Taman adalah konsep rumah bergaya Tradisional Modern dua lantai di atas lahan 190 m² dengan 4 kamar tidur. Mengadaptasi unsur arsitektur Nusantara seperti atap bertingkat dan teras luas ke dalam denah modern.	190	2	\N	{"Teras beratap","Bukaan dengan pelindung matahari","Lantai terangkat",Carport}	8	{"Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
42e22538-02a2-4b27-9977-780f66d94c94	Griya Saung Harmoni	Tradisional Modern	132	4	\N	{}	953000000	210	t	\N	2026-11-09 17:42:40.281747+00	griya-saung-harmoni	Griya Saung Harmoni adalah konsep rumah bergaya Tradisional Modern satu lantai di atas lahan 240 m² dengan 4 kamar tidur. Menghadirkan kesan rumah tradisional yang hangat dengan ruang keluarga yang lapang.	240	1	\N	{"Plafon tinggi","Teras beratap","Ruang keluarga luas","Pencahayaan alami","Ruang multifungsi"}	7	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas."}
8d8949ad-c57c-4c85-a7cb-9b361495fd83	Hunian Mozaik Lavender	Kontemporer	62	2	\N	{}	343000000	150	t	\N	2026-11-09 17:42:40.281747+00	hunian-mozaik-lavender	Hunian Mozaik Lavender adalah konsep rumah bergaya Kontemporer satu lantai di atas lahan 140 m² dengan 2 kamar tidur. Komposisi volume bertingkat dengan bukaan besar dan aksen material kontras.	140	1	\N	{"Ventilasi silang","Plafon tinggi","Ruang keluarga luas","Penyimpanan terintegrasi"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal."}
7a258633-667a-4f87-a82c-2bf29bf2b29b	Kediaman Pinus Kirana	Skandinavia	73	2	\N	{}	485000000	180	t	\N	2026-11-09 17:42:40.281747+00	kediaman-pinus-kirana	Kediaman Pinus Kirana adalah konsep rumah bergaya Skandinavia satu lantai di atas lahan 130 m² dengan 2 kamar tidur. Interior terang dengan palet putih dan kayu muda yang memberi kesan hangat dan sederhana.	130	1	\N	{"Taman resapan","Taman depan","Ruang keluarga luas","Dapur terbuka","Area kerja","Pencahayaan alami"}	6	{"Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
2faa90b4-9cf7-41f3-b16a-a3888b2f74b8	Rumah Dinamis Telaga	Kontemporer	149	4	\N	{}	787000000	240	t	\N	2026-11-09 17:42:40.281747+00	rumah-dinamis-telaga	Rumah Dinamis Telaga adalah konsep rumah bergaya Kontemporer dua lantai di atas lahan 185 m² dengan 4 kamar tidur. Komposisi volume bertingkat dengan bukaan besar dan aksen material kontras.	185	2	\N	{"Overhang atap lebar","Bukaan dengan pelindung matahari","Ruang keluarga luas","Dapur terbuka","Jendela sudut","Pencahayaan alami"}	8	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
35d95ec4-a891-4a7c-85a9-4662a72f5427	Rumah Bayu Surya	Tropis Modern	99	2	\N	{}	616000000	150	t	\N	2026-11-09 17:42:40.281747+00	rumah-bayu-surya	Rumah Bayu Surya adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 165 m² dengan 2 kamar tidur. Memadukan bentuk modern dengan atap lebar dan bukaan luas khas arsitektur tropis.	165	1	\N	{"Ventilasi silang","Overhang atap lebar","Talang dan drainase terencana","Taman resapan"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
e5e0453c-fc54-4b52-9f2f-2a8d48c08a76	Rumah Ekspos Kamboja	Industrial	154	3	\N	{}	696000000	270	t	\N	2026-11-09 17:42:40.281747+00	rumah-ekspos-kamboja	Rumah Ekspos Kamboja adalah konsep rumah bergaya Industrial dua lantai di atas lahan 210 m² dengan 3 kamar tidur. Menampilkan material ekspos seperti bata, beton, dan rangka baja dengan ruang yang lapang.	210	2	\N	{"Ventilasi silang","Ruang servis berventilasi",Carport,"Penyimpanan terintegrasi","Ruang multifungsi"}	9	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
91a51cff-961b-4de1-8f4f-fc0109d7572f	Hunian Lengkung Pelangi	Kontemporer	170	5	\N	{}	1222000000	240	t	\N	2026-11-09 17:42:40.281747+00	hunian-lengkung-pelangi	Hunian Lengkung Pelangi adalah konsep rumah bergaya Kontemporer dua lantai di atas lahan 185 m² dengan 5 kamar tidur. Massa bangunan dinamis dengan kombinasi bidang dan fasad yang ekspresif.	185	2	\N	{"Ventilasi silang","Plafon tinggi","Bukaan dengan pelindung matahari","Taman depan",Carport}	8	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
af3d2e1b-e566-4765-aa5d-1be7bb82f90e	Griya Batik Bukit	Tradisional Modern	90	2	\N	{}	522000000	180	t	\N	2026-11-09 17:42:40.281747+00	griya-batik-bukit	Griya Batik Bukit adalah konsep rumah bergaya Tradisional Modern satu lantai di atas lahan 195 m² dengan 2 kamar tidur. Mengadaptasi unsur arsitektur Nusantara seperti atap bertingkat dan teras luas ke dalam denah modern.	195	1	\N	{"Overhang atap lebar","Teras beratap","Material tahan lembap","Taman resapan"}	6	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
8e16c4c2-e584-4224-af07-bdab05d80479	Rumah Teduh Lavender	Tropis Modern	183	5	\N	{}	1310000000	300	t	\N	2026-11-09 17:42:40.281747+00	rumah-teduh-lavender	Rumah Teduh Lavender adalah konsep rumah bergaya Tropis Modern dua lantai di atas lahan 220 m² dengan 5 kamar tidur. Konsep rumah terbuka dengan atap teduh dan ruang transisi yang akrab dengan alam.	220	2	\N	{"Ventilasi silang","Teras beratap","Ruang servis berventilasi","Taman depan"}	10	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
c4e7f90d-9f47-4797-99fe-96e720ab2389	Kediaman Lurus Kencana	Minimalis Modern	135	4	\N	{}	873000000	240	t	\N	2026-11-09 17:42:40.281747+00	kediaman-lurus-kencana	Kediaman Lurus Kencana adalah konsep rumah bergaya Minimalis Modern dua lantai di atas lahan 155 m² dengan 4 kamar tidur. Denah efisien dengan sirkulasi ringkas dan fasad bergaris tegas.	155	2	\N	{"Bukaan dengan pelindung matahari","Taman resapan","Ruang keluarga luas"}	8	{"Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
f34fcd9c-ef9e-4933-ad3a-4495daf9d2d7	Rumah Bayu Asri	Tropis Modern	104	3	\N	{}	723000000	180	t	\N	2026-11-09 17:42:40.281747+00	rumah-bayu-asri	Rumah Bayu Asri adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 275 m² dengan 3 kamar tidur. Memadukan bentuk modern dengan atap lebar dan bukaan luas khas arsitektur tropis.	275	1	\N	{"Plafon tinggi","Teras beratap","Talang dan drainase terencana","Taman resapan","Pencahayaan alami"}	6	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
f39e8ab4-9e56-403d-9431-4c408960c12c	Rumah Hening Kencana	Japandi	75	2	\N	{}	490000000	150	t	\N	2026-11-09 17:42:40.281747+00	rumah-hening-kencana	Rumah Hening Kencana adalah konsep rumah bergaya Japandi satu lantai di atas lahan 145 m² dengan 2 kamar tidur. Perpaduan kesederhanaan Jepang dan kehangatan Skandinavia dengan kayu dan tekstur alami.	145	1	\N	{"Plafon tinggi","Overhang atap lebar","Teras beratap","Ruang servis berventilasi","Taman resapan","Penyimpanan terintegrasi"}	5	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
511c9b59-ec32-4fe1-88a7-27cfb842d56d	Hunian Pesisir Lestari	Tropis Modern	219	5	\N	{}	1423000000	300	t	\N	2026-11-09 17:42:40.281747+00	hunian-pesisir-lestari	Hunian Pesisir Lestari adalah konsep rumah bergaya Tropis Modern dua lantai di atas lahan 265 m² dengan 5 kamar tidur. Konsep rumah terbuka dengan atap teduh dan ruang transisi yang akrab dengan alam.	265	2	\N	{"Ventilasi silang","Overhang atap lebar",Carport,"Ruang keluarga luas","Area kerja"}	10	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan."}
9c91679f-9954-4a7a-8543-6e6bb221c2a1	Hunian Presisi Cempaka	Minimalis Modern	80	2	\N	{}	342000000	150	t	\N	2026-11-09 17:42:40.281747+00	hunian-presisi-cempaka	Hunian Presisi Cempaka adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 165 m² dengan 2 kamar tidur. Denah efisien dengan sirkulasi ringkas dan fasad bergaris tegas.	165	1	\N	{"Ventilasi silang","Teras beratap","Talang dan drainase terencana","Penyimpanan terintegrasi"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
514b84ab-cfda-49af-8b13-158ea198028f	Hunian Washi Taman	Japandi	187	5	\N	{}	1313000000	270	t	\N	2026-11-09 17:42:40.281747+00	hunian-washi-taman	Hunian Washi Taman adalah konsep rumah bergaya Japandi dua lantai di atas lahan 165 m² dengan 5 kamar tidur. Menekankan keseimbangan, ruang kosong yang disengaja, dan material jujur.	165	2	\N	{"Bukaan dengan pelindung matahari","Talang dan drainase terencana","Taman depan","Ruang keluarga luas","Penyimpanan terintegrasi","Pencahayaan alami"}	9	{"Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
92ca6ae2-f9b8-4b3c-82f6-b032a05bf4a0	Griya Daun Pelangi	Tropis Modern	162	4	\N	{}	858000000	270	t	\N	2026-11-09 17:42:40.281747+00	griya-daun-pelangi	Griya Daun Pelangi adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 295 m² dengan 4 kamar tidur. Memadukan bentuk modern dengan atap lebar dan bukaan luas khas arsitektur tropis.	295	1	\N	{"Overhang atap lebar","Bukaan dengan pelindung matahari","Material tahan lembap","Ruang servis berventilasi","Pencahayaan alami"}	9	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
d630cc57-9660-4f94-bc12-a8cab9c2956e	Kediaman Daun Telaga	Tropis Modern	61	2	\N	{}	355000000	120	t	\N	2026-11-09 17:42:40.281747+00	kediaman-daun-telaga	Kediaman Daun Telaga adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 150 m² dengan 2 kamar tidur. Menghadirkan hubungan erat antara ruang dalam dan taman dengan material alami.	150	1	\N	{"Plafon tinggi","Overhang atap lebar","Teras beratap","Taman resapan","Pencahayaan alami"}	4	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
22c984fa-4b1e-4f8d-8cb9-0d661efd0ba4	Hunian Presisi Fajar	Minimalis Modern	106	4	\N	{}	601000000	150	t	\N	2026-11-09 17:42:40.281747+00	hunian-presisi-fajar	Hunian Presisi Fajar adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 200 m² dengan 4 kamar tidur. Denah efisien dengan sirkulasi ringkas dan fasad bergaris tegas.	200	1	\N	{"Ventilasi silang","Bukaan dengan pelindung matahari","Taman resapan","Dapur terbuka","Penyimpanan terintegrasi"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
6f7e873b-e22b-4126-96ff-38743c6231be	Griya Bidang Dahlia	Minimalis Modern	76	2	\N	{}	477000000	180	t	\N	2026-11-09 17:42:40.281747+00	griya-bidang-dahlia	Griya Bidang Dahlia adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 170 m² dengan 2 kamar tidur. Menekankan bentuk sederhana, detail rapi, dan ruang yang tidak berlebihan.	170	1	\N	{"Overhang atap lebar","Bukaan dengan pelindung matahari","Ruang keluarga luas","Penyimpanan terintegrasi"}	6	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
c43c0d89-75d8-436b-a570-0fb4e0b60c67	Kediaman Kawung Asri	Tradisional Modern	131	3	\N	{}	936000000	210	t	\N	2026-11-09 17:42:40.281747+00	kediaman-kawung-asri	Kediaman Kawung Asri adalah konsep rumah bergaya Tradisional Modern satu lantai di atas lahan 250 m² dengan 3 kamar tidur. Mengadaptasi unsur arsitektur Nusantara seperti atap bertingkat dan teras luas ke dalam denah modern.	250	1	\N	{"Ventilasi silang","Ruang servis berventilasi",Carport,"Ruang keluarga luas","Dapur terbuka"}	7	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
bc7c896e-dc17-4cab-a7b3-37e1bd19b6e4	Rumah Rapi Bukit	Minimalis Modern	60	2	\N	{}	309000000	150	t	\N	2026-11-09 17:42:40.281747+00	rumah-rapi-bukit	Rumah Rapi Bukit adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 120 m² dengan 2 kamar tidur. Menekankan bentuk sederhana, detail rapi, dan ruang yang tidak berlebihan.	120	1	\N	{"Plafon tinggi","Overhang atap lebar","Material tahan lembap","Ruang keluarga luas"}	5	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan."}
46bdb412-a16f-4e97-adf6-5c912983f8a6	Rumah Nusantara Surya	Tradisional Modern	158	4	\N	{}	1147000000	240	t	\N	2026-11-09 17:42:40.281747+00	rumah-nusantara-surya	Rumah Nusantara Surya adalah konsep rumah bergaya Tradisional Modern satu lantai di atas lahan 300 m² dengan 4 kamar tidur. Menghadirkan kesan rumah tradisional yang hangat dengan ruang keluarga yang lapang.	300	1	\N	{"Lantai terangkat","Taman depan","Ruang multifungsi"}	8	{"Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
5f70ce9e-843d-4c5e-b82f-aef699e88e4a	Griya Hygge Permata	Skandinavia	65	2	\N	{}	455000000	180	t	\N	2026-11-09 17:42:40.281747+00	griya-hygge-permata	Griya Hygge Permata adalah konsep rumah bergaya Skandinavia satu lantai di atas lahan 175 m² dengan 2 kamar tidur. Interior terang dengan palet putih dan kayu muda yang memberi kesan hangat dan sederhana.	175	1	\N	{"Overhang atap lebar","Taman depan","Penyimpanan terintegrasi"}	6	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan."}
b528504c-69fa-4208-a3bf-f3f0c26c67ed	Kediaman Sakura Utama	Japandi	84	2	\N	{}	655000000	180	t	\N	2026-11-09 17:42:40.281747+00	kediaman-sakura-utama	Kediaman Sakura Utama adalah konsep rumah bergaya Japandi dua lantai di atas lahan 85 m² dengan 2 kamar tidur. Perpaduan kesederhanaan Jepang dan kehangatan Skandinavia dengan kayu dan tekstur alami.	85	2	\N	{"Material tahan lembap","Dapur terbuka","Jendela sudut"}	6	{"Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan."}
dcb43d90-93a7-420b-af4e-aef57b9d0b86	Hunian Fasad Lestari	Kontemporer	138	4	\N	{}	947000000	210	t	\N	2026-11-09 17:42:40.281747+00	hunian-fasad-lestari	Hunian Fasad Lestari adalah konsep rumah bergaya Kontemporer satu lantai di atas lahan 265 m² dengan 4 kamar tidur. Komposisi volume bertingkat dengan bukaan besar dan aksen material kontras.	265	1	\N	{"Plafon tinggi",Carport,"Ruang keluarga luas","Jendela sudut"}	7	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal."}
f8085f47-35eb-4901-b1df-8226aa27294d	Griya Loteng Surya	Industrial	43	2	\N	{}	222000000	120	t	\N	2026-11-09 17:42:40.281747+00	griya-loteng-surya	Griya Loteng Surya adalah konsep rumah bergaya Industrial satu lantai di atas lahan 95 m² dengan 2 kamar tidur. Menampilkan material ekspos seperti bata, beton, dan rangka baja dengan ruang yang lapang.	95	1	\N	{"Plafon tinggi","Material tahan lembap","Taman depan","Ruang multifungsi"}	4	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan."}
781f39c1-4a44-4fc8-80b3-2b54286d332f	Rumah Nusa Melati	Tropis Modern	242	6	\N	{}	1224000000	330	t	\N	2026-11-09 17:42:40.281747+00	rumah-nusa-melati	Rumah Nusa Melati adalah konsep rumah bergaya Tropis Modern dua lantai di atas lahan 300 m² dengan 6 kamar tidur. Menghadirkan hubungan erat antara ruang dalam dan taman dengan material alami.	300	2	\N	{"Ventilasi silang","Overhang atap lebar","Teras beratap","Talang dan drainase terencana","Ruang servis berventilasi","Taman resapan"}	11	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
d2c21d81-ee8d-4e2a-bf46-2a4d3f2a7f8a	Griya Tatami Senja	Japandi	115	3	\N	{}	945000000	240	t	\N	2026-11-09 17:42:40.281747+00	griya-tatami-senja	Griya Tatami Senja adalah konsep rumah bergaya Japandi dua lantai di atas lahan 135 m² dengan 3 kamar tidur. Menekankan keseimbangan, ruang kosong yang disengaja, dan material jujur.	135	2	\N	{"Lantai terangkat",Carport,"Dapur terbuka","Pencahayaan alami","Ruang multifungsi"}	8	{"Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
70fe4e69-8010-4a37-b4cf-33192e404da0	Rumah Palem Utama	Tropis Modern	110	3	\N	{}	696000000	180	t	\N	2026-11-09 17:42:40.281747+00	rumah-palem-utama	Rumah Palem Utama adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 245 m² dengan 3 kamar tidur. Menghadirkan hubungan erat antara ruang dalam dan taman dengan material alami.	245	1	\N	{"Ventilasi silang","Overhang atap lebar","Ruang keluarga luas","Jendela sudut","Penyimpanan terintegrasi"}	6	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan."}
b5057c10-b6d0-4c53-a8ca-d16508df16e6	Hunian Matcha Flamboyan	Japandi	67	2	\N	{}	446000000	120	t	\N	2026-11-09 17:42:40.281747+00	hunian-matcha-flamboyan	Hunian Matcha Flamboyan adalah konsep rumah bergaya Japandi satu lantai di atas lahan 125 m² dengan 2 kamar tidur. Menekankan keseimbangan, ruang kosong yang disengaja, dan material jujur.	125	1	\N	{"Overhang atap lebar","Teras beratap",Carport,"Penyimpanan terintegrasi","Pencahayaan alami"}	4	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas."}
b2af61e5-e8a9-40e9-ad99-e0c69223ab3d	Griya Kayu Pelangi	Japandi	55	2	\N	{}	410000000	120	t	\N	2026-11-09 17:42:40.281747+00	griya-kayu-pelangi	Griya Kayu Pelangi adalah konsep rumah bergaya Japandi satu lantai di atas lahan 130 m² dengan 2 kamar tidur. Ruang tenang dengan perabot rendah, palet netral, dan hubungan ke taman.	130	1	\N	{"Ventilasi silang","Overhang atap lebar","Teras beratap","Taman depan",Carport,"Ruang multifungsi"}	4	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas."}
4144007d-05b0-4455-9203-1e2064b92ad0	Rumah Rindang Teratai	Tropis Modern	45	2	\N	{}	303000000	120	t	\N	2026-11-09 17:42:40.281747+00	rumah-rindang-teratai	Rumah Rindang Teratai adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 95 m² dengan 2 kamar tidur. Menghadirkan hubungan erat antara ruang dalam dan taman dengan material alami.	95	1	\N	{"Plafon tinggi","Overhang atap lebar","Dapur terbuka","Jendela sudut","Pencahayaan alami"}	4	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan."}
d42bf682-78d8-4401-b158-d5aa1cf84a0b	Griya Panorama Fajar	Kontemporer	63	2	\N	{}	330000000	150	t	\N	2026-11-09 17:42:40.281747+00	griya-panorama-fajar	Griya Panorama Fajar adalah konsep rumah bergaya Kontemporer satu lantai di atas lahan 140 m² dengan 2 kamar tidur. Menggabungkan garis modern, ruang sosial luas, dan detail fasad yang menonjol.	140	1	\N	{"Bukaan dengan pelindung matahari","Material tahan lembap","Dapur terbuka","Pencahayaan alami"}	5	{"Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan."}
4260d77b-cb49-48c3-ba17-ab695410b42a	Rumah Pinus Nirwana	Skandinavia	54	2	\N	{}	388000000	120	t	\N	2026-11-09 17:42:40.281747+00	rumah-pinus-nirwana	Rumah Pinus Nirwana adalah konsep rumah bergaya Skandinavia satu lantai di atas lahan 125 m² dengan 2 kamar tidur. Interior terang dengan palet putih dan kayu muda yang memberi kesan hangat dan sederhana.	125	1	\N	{"Overhang atap lebar","Material tahan lembap",Carport,"Jendela sudut","Pencahayaan alami"}	4	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan."}
4f7de6a2-6ece-4da0-9e1e-e7ef8fbab2e4	Griya Kubus Teratai	Minimalis Modern	155	4	\N	{}	733000000	240	t	\N	2026-11-09 17:42:40.281747+00	griya-kubus-teratai	Griya Kubus Teratai adalah konsep rumah bergaya Minimalis Modern dua lantai di atas lahan 140 m² dengan 4 kamar tidur. Menekankan bentuk sederhana, detail rapi, dan ruang yang tidak berlebihan.	140	2	\N	{"Bukaan dengan pelindung matahari",Carport,"Dapur terbuka","Pencahayaan alami"}	8	{"Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
816053b5-372e-4d55-889f-d31c2ed14565	Rumah Mesin Senja	Industrial	87	3	\N	{}	486000000	150	t	\N	2026-11-09 17:42:40.281747+00	rumah-mesin-senja	Rumah Mesin Senja adalah konsep rumah bergaya Industrial satu lantai di atas lahan 200 m² dengan 3 kamar tidur. Langit-langit tinggi dan denah semi terbuka bergaya loteng urban.	200	1	\N	{"Material tahan lembap","Talang dan drainase terencana","Ruang servis berventilasi",Carport,"Ruang keluarga luas","Dapur terbuka"}	5	{"Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
bc80c463-e6ce-4f5c-bdd8-807ed542d15c	Kediaman Batik Asri	Tradisional Modern	90	2	\N	{}	534000000	150	t	\N	2026-11-09 17:42:40.281747+00	kediaman-batik-asri	Kediaman Batik Asri adalah konsep rumah bergaya Tradisional Modern satu lantai di atas lahan 240 m² dengan 2 kamar tidur. Menghadirkan kesan rumah tradisional yang hangat dengan ruang keluarga yang lapang.	240	1	\N	{"Ventilasi silang","Teras beratap","Ruang servis berventilasi",Carport,"Pencahayaan alami"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
3e75e25a-99b4-48dd-8e94-2d49f9036ad4	Kediaman Daun Lavender	Tropis Modern	68	3	\N	{}	367000000	120	t	\N	2026-11-09 17:42:40.281747+00	kediaman-daun-lavender	Kediaman Daun Lavender adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 145 m² dengan 3 kamar tidur. Konsep rumah terbuka dengan atap teduh dan ruang transisi yang akrab dengan alam.	145	1	\N	{"Overhang atap lebar","Bukaan dengan pelindung matahari","Ruang servis berventilasi","Ruang keluarga luas"}	4	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
4e2280d4-0560-4626-934f-1c026072b313	Hunian Bayu Nirwana	Tropis Modern	119	4	\N	{}	688000000	210	t	\N	2026-11-09 17:42:40.281747+00	hunian-bayu-nirwana	Hunian Bayu Nirwana adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 255 m² dengan 4 kamar tidur. Memadukan bentuk modern dengan atap lebar dan bukaan luas khas arsitektur tropis.	255	1	\N	{"Teras beratap","Lantai terangkat","Talang dan drainase terencana","Ruang keluarga luas","Dapur terbuka","Pencahayaan alami"}	7	{"Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
4a35fc88-7780-4510-8ba1-345d8821df22	Griya Sakura Kencana	Japandi	60	2	\N	{}	374000000	150	t	\N	2026-11-09 17:42:40.281747+00	griya-sakura-kencana	Griya Sakura Kencana adalah konsep rumah bergaya Japandi satu lantai di atas lahan 110 m² dengan 2 kamar tidur. Perpaduan kesederhanaan Jepang dan kehangatan Skandinavia dengan kayu dan tekstur alami.	110	1	\N	{"Ventilasi silang","Lantai terangkat","Ruang multifungsi"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
806fb889-dec1-4b13-ad70-1ff64b951962	Griya Limasan Lestari	Tradisional Modern	111	3	\N	{}	832000000	180	t	\N	2026-11-09 17:42:40.281747+00	griya-limasan-lestari	Griya Limasan Lestari adalah konsep rumah bergaya Tradisional Modern satu lantai di atas lahan 255 m² dengan 3 kamar tidur. Mengadaptasi unsur arsitektur Nusantara seperti atap bertingkat dan teras luas ke dalam denah modern.	255	1	\N	{"Plafon tinggi","Teras beratap","Lantai terangkat","Penyimpanan terintegrasi","Pencahayaan alami","Ruang multifungsi"}	6	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
df797a46-c057-4303-8ef0-22e0f29aed04	Hunian Siluet Bukit	Kontemporer	101	3	\N	{}	831000000	210	t	\N	2026-11-09 17:42:40.281747+00	hunian-siluet-bukit	Hunian Siluet Bukit adalah konsep rumah bergaya Kontemporer dua lantai di atas lahan 100 m² dengan 3 kamar tidur. Menggabungkan garis modern, ruang sosial luas, dan detail fasad yang menonjol.	100	2	\N	{"Bukaan dengan pelindung matahari",Carport,"Jendela sudut","Area kerja",Balkon}	7	{"Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
6ec441ed-8b35-4762-a0a1-6e1dbe40cb4e	Hunian Khatulistiwa Harmoni	Tropis Modern	109	2	\N	{}	546000000	180	t	\N	2026-11-09 17:42:40.281747+00	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 280 m² dengan 2 kamar tidur. Menghadirkan hubungan erat antara ruang dalam dan taman dengan material alami.	280	1	\N	{"Teras beratap","Bukaan dengan pelindung matahari","Taman resapan","Pencahayaan alami"}	6	{"Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
95b9134f-73fd-4ec5-a99c-1ecb71743975	Kediaman Presisi Sejuk	Minimalis Modern	50	2	\N	{}	311000000	120	t	\N	2026-11-09 17:42:40.281747+00	kediaman-presisi-sejuk	Kediaman Presisi Sejuk adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 100 m² dengan 2 kamar tidur. Denah efisien dengan sirkulasi ringkas dan fasad bergaris tegas.	100	1	\N	{"Ventilasi silang","Plafon tinggi","Teras beratap","Dapur terbuka","Pencahayaan alami","Ruang multifungsi"}	4	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas."}
38194d8f-9646-4a55-b693-4b7f31d9c2a1	Rumah Wabi Asri	Japandi	66	2	\N	{}	501000000	180	t	\N	2026-11-09 17:42:40.281747+00	rumah-wabi-asri	Rumah Wabi Asri adalah konsep rumah bergaya Japandi satu lantai di atas lahan 145 m² dengan 2 kamar tidur. Perpaduan kesederhanaan Jepang dan kehangatan Skandinavia dengan kayu dan tekstur alami.	145	1	\N	{"Ruang keluarga luas","Penyimpanan terintegrasi","Pencahayaan alami","Ruang multifungsi"}	6	{}
0095d5a7-bfa7-48f9-9fbd-4562dcb2dfe4	Hunian Presisi Pelangi	Minimalis Modern	154	4	\N	{}	811000000	270	t	\N	2026-11-09 17:42:40.281747+00	hunian-presisi-pelangi	Hunian Presisi Pelangi adalah konsep rumah bergaya Minimalis Modern dua lantai di atas lahan 140 m² dengan 4 kamar tidur. Komposisi massa bersih dengan bidang polos dan palet warna netral.	140	2	\N	{"Ventilasi silang","Overhang atap lebar","Teras beratap",Carport,"Jendela sudut","Penyimpanan terintegrasi"}	9	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas."}
511987ba-5d42-4f1c-9343-9b5f9c7f1948	Kediaman Seimbang Lavender	Japandi	78	2	\N	{}	567000000	180	t	\N	2026-11-09 17:42:40.281747+00	kediaman-seimbang-lavender	Kediaman Seimbang Lavender adalah konsep rumah bergaya Japandi dua lantai di atas lahan 105 m² dengan 2 kamar tidur. Ruang tenang dengan perabot rendah, palet netral, dan hubungan ke taman.	105	2	\N	{"Teras beratap",Carport,"Ruang keluarga luas","Penyimpanan terintegrasi","Pencahayaan alami"}	6	{"Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas."}
b9e53144-326f-4486-8a18-310cb8933d89	Rumah Priangan Fajar	Tradisional Modern	118	3	\N	{}	736000000	180	t	\N	2026-11-09 17:42:40.281747+00	rumah-priangan-fajar	Rumah Priangan Fajar adalah konsep rumah bergaya Tradisional Modern satu lantai di atas lahan 285 m² dengan 3 kamar tidur. Memadukan ornamen lokal dengan material dan denah yang lebih kontemporer.	285	1	\N	{"Ventilasi silang","Plafon tinggi","Teras beratap","Lantai terangkat","Pencahayaan alami"}	6	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
87980e90-0b26-4c11-bf4f-497289102839	Kediaman Presisi Melati	Minimalis Modern	119	3	\N	{}	592000000	210	t	\N	2026-11-09 17:42:40.281747+00	kediaman-presisi-melati	Kediaman Presisi Melati adalah konsep rumah bergaya Minimalis Modern dua lantai di atas lahan 150 m² dengan 3 kamar tidur. Denah efisien dengan sirkulasi ringkas dan fasad bergaris tegas.	150	2	\N	{"Bukaan dengan pelindung matahari","Lantai terangkat","Talang dan drainase terencana","Jendela sudut"}	7	{"Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
275c62f0-2062-4f2c-a6ca-c876ff16d7d7	Rumah Gudang Surya	Industrial	85	2	\N	{}	387000000	180	t	\N	2026-11-09 17:42:40.281747+00	rumah-gudang-surya	Rumah Gudang Surya adalah konsep rumah bergaya Industrial dua lantai di atas lahan 105 m² dengan 2 kamar tidur. Langit-langit tinggi dan denah semi terbuka bergaya loteng urban.	105	2	\N	{"Ventilasi silang","Bukaan dengan pelindung matahari","Lantai terangkat","Dapur terbuka"}	6	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
addc4e07-545a-449d-bfc0-ed3df2451db4	Rumah Nordik Bintang	Skandinavia	46	2	\N	{}	300000000	120	t	\N	2026-11-09 17:42:40.281747+00	rumah-nordik-bintang	Rumah Nordik Bintang adalah konsep rumah bergaya Skandinavia satu lantai di atas lahan 125 m² dengan 2 kamar tidur. Ruang bersama yang lapang dengan pencahayaan alami sebagai unsur utama.	125	1	\N	{"Overhang atap lebar","Talang dan drainase terencana",Carport,"Dapur terbuka","Jendela sudut","Pencahayaan alami"}	4	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
006c1643-a0f9-4f8a-96a1-cdf034394b94	Griya Nusantara Surya	Tradisional Modern	114	3	\N	{}	568000000	210	t	\N	2026-11-09 17:42:40.281747+00	griya-nusantara-surya	Griya Nusantara Surya adalah konsep rumah bergaya Tradisional Modern satu lantai di atas lahan 215 m² dengan 3 kamar tidur. Menghadirkan kesan rumah tradisional yang hangat dengan ruang keluarga yang lapang.	215	1	\N	{"Plafon tinggi","Teras beratap","Taman resapan",Carport,"Ruang multifungsi"}	7	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
a759ec88-a007-4589-aaf0-fe26d8a2c198	Rumah Rapi Candra	Minimalis Modern	75	2	\N	{}	451000000	150	t	\N	2026-11-09 17:42:40.281747+00	rumah-rapi-candra	Rumah Rapi Candra adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 180 m² dengan 2 kamar tidur. Denah efisien dengan sirkulasi ringkas dan fasad bergaris tegas.	180	1	\N	{"Talang dan drainase terencana","Dapur terbuka","Penyimpanan terintegrasi","Pencahayaan alami"}	5	{"Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
19dc1dd4-72f9-47d6-99dd-43d6c51fb503	Kediaman Pesisir Pelangi	Tropis Modern	128	3	\N	{}	891000000	210	t	\N	2026-11-09 17:42:40.281747+00	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi adalah konsep rumah bergaya Tropis Modern dua lantai di atas lahan 130 m² dengan 3 kamar tidur. Memadukan bentuk modern dengan atap lebar dan bukaan luas khas arsitektur tropis.	130	2	\N	{"Ventilasi silang","Overhang atap lebar","Taman resapan","Taman depan","Pencahayaan alami"}	7	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
b59ebc4a-fe2f-492e-afea-11a22ce555a6	Kediaman Lurus Bukit	Minimalis Modern	36	2	\N	{}	165000000	120	t	\N	2026-11-09 17:42:40.281747+00	kediaman-lurus-bukit	Kediaman Lurus Bukit adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 80 m² dengan 2 kamar tidur. Denah efisien dengan sirkulasi ringkas dan fasad bergaris tegas.	80	1	\N	{"Ventilasi silang","Plafon tinggi","Bukaan dengan pelindung matahari"}	4	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
5d7dd561-0a5c-47e1-b171-fa9ea3507837	Hunian Gudang Anggrek	Industrial	135	3	\N	{}	659000000	210	t	\N	2026-11-09 17:42:40.281747+00	hunian-gudang-anggrek	Hunian Gudang Anggrek adalah konsep rumah bergaya Industrial dua lantai di atas lahan 175 m² dengan 3 kamar tidur. Menampilkan material ekspos seperti bata, beton, dan rangka baja dengan ruang yang lapang.	175	2	\N	{"Bukaan dengan pelindung matahari","Talang dan drainase terencana",Carport,"Ruang keluarga luas","Penyimpanan terintegrasi"}	7	{"Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
06777bfd-9be4-4a82-be09-648a43494a22	Griya Perspektif Kirana	Kontemporer	71	2	\N	{}	391000000	120	t	\N	2026-11-09 17:42:40.281747+00	griya-perspektif-kirana	Griya Perspektif Kirana adalah konsep rumah bergaya Kontemporer satu lantai di atas lahan 120 m² dengan 2 kamar tidur. Massa bangunan dinamis dengan kombinasi bidang dan fasad yang ekspresif.	120	1	\N	{"Plafon tinggi","Overhang atap lebar","Ruang multifungsi"}	4	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan."}
c728a740-597a-44ad-9fe7-42044dd6dd24	Hunian Sudut Embun	Kontemporer	75	2	\N	{}	597000000	150	t	\N	2026-11-09 17:42:40.281747+00	hunian-sudut-embun	Hunian Sudut Embun adalah konsep rumah bergaya Kontemporer satu lantai di atas lahan 140 m² dengan 2 kamar tidur. Menggabungkan garis modern, ruang sosial luas, dan detail fasad yang menonjol.	140	1	\N	{"Plafon tinggi","Talang dan drainase terencana","Dapur terbuka"}	5	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
96662d0d-a16b-485f-a185-de0fd6e420c1	Griya Ekspos Kamboja	Industrial	50	2	\N	{}	262000000	150	t	\N	2026-11-09 17:42:40.281747+00	griya-ekspos-kamboja	Griya Ekspos Kamboja adalah konsep rumah bergaya Industrial satu lantai di atas lahan 125 m² dengan 2 kamar tidur. Langit-langit tinggi dan denah semi terbuka bergaya loteng urban.	125	1	\N	{"Ventilasi silang","Plafon tinggi","Lantai terangkat","Dapur terbuka","Penyimpanan terintegrasi","Ruang multifungsi"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
825c3eb3-efbe-4b87-af1b-a2a506b02b3a	Griya Hening Senja	Japandi	170	5	\N	{}	1376000000	270	t	\N	2026-11-09 17:42:40.281747+00	griya-hening-senja	Griya Hening Senja adalah konsep rumah bergaya Japandi dua lantai di atas lahan 215 m² dengan 5 kamar tidur. Ruang tenang dengan perabot rendah, palet netral, dan hubungan ke taman.	215	2	\N	{"Overhang atap lebar","Bukaan dengan pelindung matahari","Material tahan lembap","Lantai terangkat","Taman resapan"}	9	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
44de2db1-b832-4357-be1f-006378fb474a	Rumah Saung Flamboyan	Tradisional Modern	97	3	\N	{}	483000000	180	t	\N	2026-11-09 17:42:40.281747+00	rumah-saung-flamboyan	Rumah Saung Flamboyan adalah konsep rumah bergaya Tradisional Modern satu lantai di atas lahan 250 m² dengan 3 kamar tidur. Mengadaptasi unsur arsitektur Nusantara seperti atap bertingkat dan teras luas ke dalam denah modern.	250	1	\N	{"Plafon tinggi","Taman depan","Area kerja","Pencahayaan alami"}	6	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal."}
1774c64f-76e8-4208-9add-a423ad896bad	Hunian Presisi Anggrek	Minimalis Modern	44	2	\N	{}	275000000	120	t	\N	2026-11-09 17:42:40.281747+00	hunian-presisi-anggrek	Hunian Presisi Anggrek adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 105 m² dengan 2 kamar tidur. Komposisi massa bersih dengan bidang polos dan palet warna netral.	105	1	\N	{"Plafon tinggi","Bukaan dengan pelindung matahari","Dapur terbuka","Jendela sudut","Penyimpanan terintegrasi"}	4	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
5fa28c16-2c05-4a72-a454-7a2a7efedd2a	Hunian Nusantara Senja	Tradisional Modern	135	4	\N	{}	828000000	210	t	\N	2026-11-09 17:42:40.281747+00	hunian-nusantara-senja	Hunian Nusantara Senja adalah konsep rumah bergaya Tradisional Modern satu lantai di atas lahan 250 m² dengan 4 kamar tidur. Memadukan ornamen lokal dengan material dan denah yang lebih kontemporer.	250	1	\N	{"Plafon tinggi",Carport,"Ruang keluarga luas","Pencahayaan alami"}	7	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal."}
6376348e-d585-4601-9bda-3fa234a3864e	Rumah Hygge Pelangi	Skandinavia	93	2	\N	{}	515000000	210	t	\N	2026-11-09 17:42:40.281747+00	rumah-hygge-pelangi	Rumah Hygge Pelangi adalah konsep rumah bergaya Skandinavia dua lantai di atas lahan 80 m² dengan 2 kamar tidur. Interior terang dengan palet putih dan kayu muda yang memberi kesan hangat dan sederhana.	80	2	\N	{"Penyimpanan terintegrasi",Balkon,"Pencahayaan alami","Ruang multifungsi"}	7	{}
115f422f-ca6c-4579-89f0-d9cd2f65c2cc	Kediaman Polos Flamboyan	Minimalis Modern	36	2	\N	{}	231000000	120	t	\N	2026-11-09 17:42:40.281747+00	kediaman-polos-flamboyan	Kediaman Polos Flamboyan adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 75 m² dengan 2 kamar tidur. Denah efisien dengan sirkulasi ringkas dan fasad bergaris tegas.	75	1	\N	{"Ventilasi silang","Bukaan dengan pelindung matahari",Carport,"Area kerja","Pencahayaan alami"}	4	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
47f6daec-700c-4a87-9a8f-d258a22e1543	Griya Polos Cempaka	Minimalis Modern	42	2	\N	{}	181000000	120	t	\N	2026-11-09 17:42:40.281747+00	griya-polos-cempaka	Griya Polos Cempaka adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 90 m² dengan 2 kamar tidur. Menekankan bentuk sederhana, detail rapi, dan ruang yang tidak berlebihan.	90	1	\N	{"Ventilasi silang","Teras beratap",Carport,"Area kerja","Penyimpanan terintegrasi","Pencahayaan alami"}	4	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas."}
ecfa19bd-45e6-47f1-8056-c313b254d173	Kediaman Fjord Mandiri	Skandinavia	187	5	\N	{}	1243000000	300	t	\N	2026-11-09 17:42:40.281747+00	kediaman-fjord-mandiri	Kediaman Fjord Mandiri adalah konsep rumah bergaya Skandinavia dua lantai di atas lahan 190 m² dengan 5 kamar tidur. Interior terang dengan palet putih dan kayu muda yang memberi kesan hangat dan sederhana.	190	2	\N	{"Teras beratap","Taman resapan","Ruang keluarga luas","Area kerja","Penyimpanan terintegrasi","Pencahayaan alami"}	10	{"Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
9d674570-bc56-4eb9-9663-7b5cfca28ba4	Hunian Perspektif Utama	Kontemporer	83	3	\N	{}	439000000	150	t	\N	2026-11-09 17:42:40.281747+00	hunian-perspektif-utama	Hunian Perspektif Utama adalah konsep rumah bergaya Kontemporer satu lantai di atas lahan 190 m² dengan 3 kamar tidur. Komposisi volume bertingkat dengan bukaan besar dan aksen material kontras.	190	1	\N	{"Ventilasi silang","Teras beratap","Ruang keluarga luas","Jendela sudut"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas."}
d7d99d78-45ff-4186-a982-000adfe0ed69	Kediaman Birch Teratai	Skandinavia	69	2	\N	{}	527000000	180	t	\N	2026-11-09 17:42:40.281747+00	kediaman-birch-teratai	Kediaman Birch Teratai adalah konsep rumah bergaya Skandinavia dua lantai di atas lahan 90 m² dengan 2 kamar tidur. Ruang bersama yang lapang dengan pencahayaan alami sebagai unsur utama.	90	2	\N	{"Lantai terangkat","Dapur terbuka","Jendela sudut","Area kerja","Pencahayaan alami"}	6	{"Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
d07d7719-7666-4517-8fba-d380e64a2f2d	Griya Khatulistiwa Samudra	Tropis Modern	90	3	\N	{}	512000000	210	t	\N	2026-11-09 17:42:40.281747+00	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 225 m² dengan 3 kamar tidur. Konsep rumah terbuka dengan atap teduh dan ruang transisi yang akrab dengan alam.	225	1	\N	{"Overhang atap lebar","Teras beratap","Bukaan dengan pelindung matahari"}	7	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
04bd127d-91aa-4e19-8cd6-0def5ce470b0	Griya Bidang Utama	Minimalis Modern	70	2	\N	{}	399000000	120	t	\N	2026-11-09 17:42:40.281747+00	griya-bidang-utama	Griya Bidang Utama adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 145 m² dengan 2 kamar tidur. Denah efisien dengan sirkulasi ringkas dan fasad bergaris tegas.	145	1	\N	{"Plafon tinggi","Bukaan dengan pelindung matahari","Jendela sudut","Penyimpanan terintegrasi"}	4	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
92eecc04-51ff-49c1-8979-cf94ccc5c66a	Griya Loteng Samudra	Industrial	120	3	\N	{}	708000000	240	t	\N	2026-11-09 17:42:40.281747+00	griya-loteng-samudra	Griya Loteng Samudra adalah konsep rumah bergaya Industrial dua lantai di atas lahan 170 m² dengan 3 kamar tidur. Langit-langit tinggi dan denah semi terbuka bergaya loteng urban.	170	2	\N	{"Ventilasi silang","Teras beratap","Taman resapan","Taman depan","Ruang keluarga luas","Ruang multifungsi"}	8	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
80e209c4-6568-4c19-b7f3-e30646fed5be	Griya Hygge Embun	Skandinavia	50	2	\N	{}	333000000	120	t	\N	2026-11-09 17:42:40.281747+00	griya-hygge-embun	Griya Hygge Embun adalah konsep rumah bergaya Skandinavia satu lantai di atas lahan 115 m² dengan 2 kamar tidur. Menonjolkan kenyamanan ala hygge, jendela lebar, dan perabot fungsional.	115	1	\N	{"Ventilasi silang","Bukaan dengan pelindung matahari","Talang dan drainase terencana","Penyimpanan terintegrasi","Pencahayaan alami"}	4	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
3bbbdc8d-cba8-40c3-b5d2-cf1614007680	Griya Rindang Harmoni	Tropis Modern	39	2	\N	{}	192000000	150	t	\N	2026-11-09 17:42:40.281747+00	griya-rindang-harmoni	Griya Rindang Harmoni adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 105 m² dengan 2 kamar tidur. Memadukan bentuk modern dengan atap lebar dan bukaan luas khas arsitektur tropis.	105	1	\N	{"Ventilasi silang","Plafon tinggi","Teras beratap","Dapur terbuka","Jendela sudut"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas."}
767f2e87-e7d5-4ef2-8d96-e692e1c784a1	Griya Loteng Flamboyan	Industrial	68	2	\N	{}	356000000	120	t	\N	2026-11-09 17:42:40.281747+00	griya-loteng-flamboyan	Griya Loteng Flamboyan adalah konsep rumah bergaya Industrial satu lantai di atas lahan 155 m² dengan 2 kamar tidur. Menampilkan material ekspos seperti bata, beton, dan rangka baja dengan ruang yang lapang.	155	1	\N	{"Plafon tinggi","Material tahan lembap","Talang dan drainase terencana","Ruang keluarga luas"}	4	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
7c7d5552-38e3-41c1-b6a0-e4e539565acf	Hunian Salju Fajar	Skandinavia	76	2	\N	{}	570000000	150	t	\N	2026-11-09 17:42:40.281747+00	hunian-salju-fajar	Hunian Salju Fajar adalah konsep rumah bergaya Skandinavia satu lantai di atas lahan 145 m² dengan 2 kamar tidur. Menonjolkan kenyamanan ala hygge, jendela lebar, dan perabot fungsional.	145	1	\N	{"Talang dan drainase terencana","Area kerja","Ruang multifungsi"}	5	{"Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
d1520782-0d29-4a7e-96a6-f2f13e4f345b	Kediaman Jernih Fajar	Minimalis Modern	91	3	\N	{}	544000000	150	t	\N	2026-11-09 17:42:40.281747+00	kediaman-jernih-fajar	Kediaman Jernih Fajar adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 165 m² dengan 3 kamar tidur. Menekankan bentuk sederhana, detail rapi, dan ruang yang tidak berlebihan.	165	1	\N	{"Plafon tinggi","Bukaan dengan pelindung matahari","Jendela sudut","Pencahayaan alami"}	5	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
944700c4-27f6-478a-b55c-6199dc065233	Rumah Perspektif Lavender	Kontemporer	217	6	\N	{}	1297000000	300	t	\N	2026-11-09 17:42:40.281747+00	rumah-perspektif-lavender	Rumah Perspektif Lavender adalah konsep rumah bergaya Kontemporer dua lantai di atas lahan 220 m² dengan 6 kamar tidur. Massa bangunan dinamis dengan kombinasi bidang dan fasad yang ekspresif.	220	2	\N	{"Bukaan dengan pelindung matahari","Lantai terangkat","Area kerja",Balkon,"Ruang multifungsi"}	10	{"Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
b317287e-cd7c-4a65-8050-ee79a13f38de	Rumah Bayu Lestari	Tropis Modern	42	2	\N	{}	283000000	150	t	\N	2026-11-09 17:42:40.281747+00	rumah-bayu-lestari	Rumah Bayu Lestari adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 90 m² dengan 2 kamar tidur. Konsep rumah terbuka dengan atap teduh dan ruang transisi yang akrab dengan alam.	90	1	\N	{"Teras beratap","Bukaan dengan pelindung matahari","Ruang servis berventilasi","Jendela sudut"}	5	{"Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
a44429ac-113a-4439-b659-0a01cdef8543	Rumah Gudang Samudra	Industrial	59	2	\N	{}	253000000	180	t	\N	2026-11-09 17:42:40.281747+00	rumah-gudang-samudra	Rumah Gudang Samudra adalah konsep rumah bergaya Industrial dua lantai di atas lahan 80 m² dengan 2 kamar tidur. Langit-langit tinggi dan denah semi terbuka bergaya loteng urban.	80	2	\N	{"Ventilasi silang","Plafon tinggi","Ruang servis berventilasi",Carport,"Area kerja","Penyimpanan terintegrasi"}	6	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
f821857a-310b-4c6c-a041-17ef389855e9	Rumah Putih Bintang	Minimalis Modern	77	2	\N	{}	351000000	150	t	\N	2026-11-09 17:42:40.281747+00	rumah-putih-bintang	Rumah Putih Bintang adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 185 m² dengan 2 kamar tidur. Denah efisien dengan sirkulasi ringkas dan fasad bergaris tegas.	185	1	\N	{"Talang dan drainase terencana","Ruang servis berventilasi",Carport,"Jendela sudut","Area kerja","Pencahayaan alami"}	5	{"Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
36b6b80d-1e11-4024-a49b-d2dfa10bd630	Kediaman Bidang Teratai	Minimalis Modern	84	2	\N	{}	510000000	150	t	\N	2026-11-09 17:42:40.281747+00	kediaman-bidang-teratai	Kediaman Bidang Teratai adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 155 m² dengan 2 kamar tidur. Komposisi massa bersih dengan bidang polos dan palet warna netral.	155	1	\N	{"Plafon tinggi","Taman resapan","Jendela sudut"}	5	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
03350510-304f-4820-9db0-f437a57f4267	Kediaman Jernih Surya	Minimalis Modern	127	4	\N	{}	807000000	210	t	\N	2026-11-09 17:42:40.281747+00	kediaman-jernih-surya	Kediaman Jernih Surya adalah konsep rumah bergaya Minimalis Modern dua lantai di atas lahan 125 m² dengan 4 kamar tidur. Menekankan bentuk sederhana, detail rapi, dan ruang yang tidak berlebihan.	125	2	\N	{"Teras beratap","Bukaan dengan pelindung matahari","Jendela sudut","Area kerja",Balkon}	7	{"Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
dbc88735-b8f4-4f8c-85c7-150180b5f23b	Griya Cemara Telaga	Skandinavia	104	3	\N	{}	602000000	210	t	\N	2026-11-09 17:42:40.281747+00	griya-cemara-telaga	Griya Cemara Telaga adalah konsep rumah bergaya Skandinavia dua lantai di atas lahan 110 m² dengan 3 kamar tidur. Ruang bersama yang lapang dengan pencahayaan alami sebagai unsur utama.	110	2	\N	{"Plafon tinggi","Lantai terangkat","Pencahayaan alami"}	7	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
27cc4f08-7374-43d3-82fe-dd3994490740	Kediaman Pabrik Bukit	Industrial	76	2	\N	{}	383000000	150	t	\N	2026-11-09 17:42:40.281747+00	kediaman-pabrik-bukit	Kediaman Pabrik Bukit adalah konsep rumah bergaya Industrial satu lantai di atas lahan 155 m² dengan 2 kamar tidur. Langit-langit tinggi dan denah semi terbuka bergaya loteng urban.	155	1	\N	{"Ventilasi silang","Bukaan dengan pelindung matahari","Material tahan lembap","Ruang keluarga luas","Penyimpanan terintegrasi"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan."}
4c8c775f-8a06-44b1-bbd4-97dbed840454	Hunian Palem Taman	Tropis Modern	68	2	\N	{}	464000000	120	t	\N	2026-11-09 17:42:40.281747+00	hunian-palem-taman	Hunian Palem Taman adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 140 m² dengan 2 kamar tidur. Memadukan bentuk modern dengan atap lebar dan bukaan luas khas arsitektur tropis.	140	1	\N	{"Ventilasi silang","Plafon tinggi","Taman depan","Pencahayaan alami"}	4	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal."}
d473b1f2-534a-4834-a1ec-dada295c9c15	Hunian Pendopo Fajar	Tradisional Modern	107	3	\N	{}	573000000	180	t	\N	2026-11-09 17:42:40.281747+00	hunian-pendopo-fajar	Hunian Pendopo Fajar adalah konsep rumah bergaya Tradisional Modern satu lantai di atas lahan 270 m² dengan 3 kamar tidur. Memadukan ornamen lokal dengan material dan denah yang lebih kontemporer.	270	1	\N	{"Overhang atap lebar","Teras beratap","Ruang servis berventilasi","Taman depan",Carport,"Ruang multifungsi"}	6	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
e96d29f4-27ea-4ee2-80d2-ece446322567	Griya Pendopo Anggrek	Tradisional Modern	162	3	\N	{}	967000000	270	t	\N	2026-11-09 17:42:40.281747+00	griya-pendopo-anggrek	Griya Pendopo Anggrek adalah konsep rumah bergaya Tradisional Modern dua lantai di atas lahan 185 m² dengan 3 kamar tidur. Mengadaptasi unsur arsitektur Nusantara seperti atap bertingkat dan teras luas ke dalam denah modern.	185	2	\N	{"Overhang atap lebar","Ruang keluarga luas","Ruang multifungsi"}	9	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan."}
80319583-c537-4b0b-9c89-0cf8301b8514	Rumah Wabi Candra	Japandi	224	5	\N	{}	1427000000	330	t	\N	2026-11-09 17:42:40.281747+00	rumah-wabi-candra	Rumah Wabi Candra adalah konsep rumah bergaya Japandi dua lantai di atas lahan 190 m² dengan 5 kamar tidur. Menekankan keseimbangan, ruang kosong yang disengaja, dan material jujur.	190	2	\N	{"Overhang atap lebar","Bukaan dengan pelindung matahari",Carport,"Ruang keluarga luas","Penyimpanan terintegrasi","Ruang multifungsi"}	11	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
7eabffb3-c0b1-4e17-9610-1bf7ed201b13	Griya Lembah Melati	Tropis Modern	190	5	\N	{}	1020000000	270	t	\N	2026-11-09 17:42:40.281747+00	griya-lembah-melati	Griya Lembah Melati adalah konsep rumah bergaya Tropis Modern dua lantai di atas lahan 180 m² dengan 5 kamar tidur. Menghadirkan hubungan erat antara ruang dalam dan taman dengan material alami.	180	2	\N	{"Ventilasi silang","Plafon tinggi","Teras beratap","Talang dan drainase terencana"}	9	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
61cc9e43-567e-437d-8770-e022f8564ad2	Hunian Teduh Anggrek	Tropis Modern	67	2	\N	{}	441000000	210	t	\N	2026-11-09 17:42:40.281747+00	hunian-teduh-anggrek	Hunian Teduh Anggrek adalah konsep rumah bergaya Tropis Modern dua lantai di atas lahan 95 m² dengan 2 kamar tidur. Memadukan bentuk modern dengan atap lebar dan bukaan luas khas arsitektur tropis.	95	2	\N	{"Plafon tinggi","Ruang servis berventilasi","Taman depan","Penyimpanan terintegrasi"}	7	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
8e24588c-c0ac-4de7-9978-1bfb688a5c87	Rumah Wabi Samudra	Japandi	171	4	\N	{}	1353000000	240	t	\N	2026-11-09 17:42:40.281747+00	rumah-wabi-samudra	Rumah Wabi Samudra adalah konsep rumah bergaya Japandi dua lantai di atas lahan 175 m² dengan 4 kamar tidur. Perpaduan kesederhanaan Jepang dan kehangatan Skandinavia dengan kayu dan tekstur alami.	175	2	\N	{"Overhang atap lebar","Teras beratap","Lantai terangkat","Talang dan drainase terencana","Taman resapan",Balkon}	8	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
af1c134d-4820-4e95-9722-1c819ccb3e23	Griya Panorama Dahlia	Kontemporer	163	4	\N	{}	1085000000	240	t	\N	2026-11-09 17:42:40.281747+00	griya-panorama-dahlia	Griya Panorama Dahlia adalah konsep rumah bergaya Kontemporer dua lantai di atas lahan 150 m² dengan 4 kamar tidur. Menggabungkan garis modern, ruang sosial luas, dan detail fasad yang menonjol.	150	2	\N	{"Ventilasi silang","Overhang atap lebar","Ruang keluarga luas","Jendela sudut",Balkon}	8	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan."}
187721df-7457-4c40-9b71-7fc6293d4501	Kediaman Zen Surya	Japandi	103	3	\N	{}	633000000	210	t	\N	2026-11-09 17:42:40.281747+00	kediaman-zen-surya	Kediaman Zen Surya adalah konsep rumah bergaya Japandi dua lantai di atas lahan 100 m² dengan 3 kamar tidur. Ruang tenang dengan perabot rendah, palet netral, dan hubungan ke taman.	100	2	\N	{"Teras beratap","Bukaan dengan pelindung matahari","Material tahan lembap","Talang dan drainase terencana","Penyimpanan terintegrasi","Ruang multifungsi"}	7	{"Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
e6f68bf5-66ce-419e-b1ec-3fdcfddcb562	Rumah Palem Samudra	Tropis Modern	118	3	\N	{}	867000000	210	t	\N	2026-11-09 17:42:40.281747+00	rumah-palem-samudra	Rumah Palem Samudra adalah konsep rumah bergaya Tropis Modern dua lantai di atas lahan 130 m² dengan 3 kamar tidur. Konsep rumah terbuka dengan atap teduh dan ruang transisi yang akrab dengan alam.	130	2	\N	{"Plafon tinggi","Ruang servis berventilasi","Taman depan","Ruang multifungsi"}	7	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
c5b350ec-e932-4b5a-a9dc-c189559d9dc5	Griya Nusa Lestari	Tropis Modern	86	3	\N	{}	518000000	180	t	\N	2026-11-09 17:42:40.281747+00	griya-nusa-lestari	Griya Nusa Lestari adalah konsep rumah bergaya Tropis Modern dua lantai di atas lahan 100 m² dengan 3 kamar tidur. Konsep rumah terbuka dengan atap teduh dan ruang transisi yang akrab dengan alam.	100	2	\N	{"Ventilasi silang","Taman resapan","Ruang keluarga luas","Jendela sudut"}	6	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
cc129645-3491-4014-8b7b-430cb5b7782c	Rumah Dinamis Cempaka	Kontemporer	156	3	\N	{}	1022000000	240	t	\N	2026-11-09 17:42:40.281747+00	rumah-dinamis-cempaka	Rumah Dinamis Cempaka adalah konsep rumah bergaya Kontemporer dua lantai di atas lahan 215 m² dengan 3 kamar tidur. Komposisi volume bertingkat dengan bukaan besar dan aksen material kontras.	215	2	\N	{"Ventilasi silang","Plafon tinggi","Bukaan dengan pelindung matahari","Area kerja",Balkon,"Pencahayaan alami"}	8	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
f69eee55-c2f1-4e09-864f-b2de646020f2	Rumah Perspektif Pelangi	Kontemporer	115	3	\N	{}	768000000	180	t	\N	2026-11-09 17:42:40.281747+00	rumah-perspektif-pelangi	Rumah Perspektif Pelangi adalah konsep rumah bergaya Kontemporer satu lantai di atas lahan 280 m² dengan 3 kamar tidur. Menggabungkan garis modern, ruang sosial luas, dan detail fasad yang menonjol.	280	1	\N	{"Overhang atap lebar","Bukaan dengan pelindung matahari","Lantai terangkat","Ruang servis berventilasi","Jendela sudut"}	6	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
73e10a0a-bb3c-46be-bf79-a1b296412e68	Rumah Limasan Taman	Tradisional Modern	148	4	\N	{}	1082000000	210	t	\N	2026-11-09 17:42:40.281747+00	rumah-limasan-taman	Rumah Limasan Taman adalah konsep rumah bergaya Tradisional Modern satu lantai di atas lahan 335 m² dengan 4 kamar tidur. Mengadaptasi unsur arsitektur Nusantara seperti atap bertingkat dan teras luas ke dalam denah modern.	335	1	\N	{"Teras beratap","Material tahan lembap","Lantai terangkat","Talang dan drainase terencana","Taman resapan","Dapur terbuka"}	7	{"Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
eb9c137e-2ad6-47d7-b5a0-de50dbeed735	Rumah Fasad Taman	Kontemporer	50	2	\N	{}	330000000	150	t	\N	2026-11-09 17:42:40.281747+00	rumah-fasad-taman	Rumah Fasad Taman adalah konsep rumah bergaya Kontemporer satu lantai di atas lahan 95 m² dengan 2 kamar tidur. Massa bangunan dinamis dengan kombinasi bidang dan fasad yang ekspresif.	95	1	\N	{"Teras beratap","Dapur terbuka","Area kerja","Penyimpanan terintegrasi"}	5	{"Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas."}
d5dd5dcb-de85-4976-93dc-9040aa735624	Rumah Wabi Dahlia	Japandi	73	2	\N	{}	533000000	150	t	\N	2026-11-09 17:42:40.281747+00	rumah-wabi-dahlia	Rumah Wabi Dahlia adalah konsep rumah bergaya Japandi satu lantai di atas lahan 170 m² dengan 2 kamar tidur. Ruang tenang dengan perabot rendah, palet netral, dan hubungan ke taman.	170	1	\N	{"Plafon tinggi","Material tahan lembap","Lantai terangkat","Taman resapan",Carport,"Ruang multifungsi"}	5	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
a1945ccc-fcc6-4ff1-a673-d4456bde98b8	Kediaman Rapi Utama	Minimalis Modern	93	2	\N	{}	517000000	180	t	\N	2026-11-09 17:42:40.281747+00	kediaman-rapi-utama	Kediaman Rapi Utama adalah konsep rumah bergaya Minimalis Modern dua lantai di atas lahan 105 m² dengan 2 kamar tidur. Menekankan bentuk sederhana, detail rapi, dan ruang yang tidak berlebihan.	105	2	\N	{"Material tahan lembap","Taman resapan","Jendela sudut","Area kerja","Penyimpanan terintegrasi"}	6	{"Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
960d0dc8-5981-4d6c-9236-310c1a7a5741	Rumah Urban Anggrek	Kontemporer	111	3	\N	{}	729000000	150	t	\N	2026-11-09 17:42:40.281747+00	rumah-urban-anggrek	Rumah Urban Anggrek adalah konsep rumah bergaya Kontemporer satu lantai di atas lahan 210 m² dengan 3 kamar tidur. Menggabungkan garis modern, ruang sosial luas, dan detail fasad yang menonjol.	210	1	\N	{"Overhang atap lebar","Talang dan drainase terencana",Carport,"Jendela sudut"}	5	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
bd2bde51-99d9-4067-ac5a-2f037f7ed964	Hunian Putih Embun	Minimalis Modern	65	2	\N	{}	392000000	180	t	\N	2026-11-09 17:42:40.281747+00	hunian-putih-embun	Hunian Putih Embun adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 140 m² dengan 2 kamar tidur. Komposisi massa bersih dengan bidang polos dan palet warna netral.	140	1	\N	{"Plafon tinggi","Talang dan drainase terencana","Dapur terbuka","Jendela sudut","Pencahayaan alami"}	6	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
7bd5b201-5975-4642-9c54-9f7d1ef7b430	Hunian Fjord Teratai	Skandinavia	96	3	\N	{}	702000000	150	t	\N	2026-11-09 17:42:40.281747+00	hunian-fjord-teratai	Hunian Fjord Teratai adalah konsep rumah bergaya Skandinavia satu lantai di atas lahan 175 m² dengan 3 kamar tidur. Menonjolkan kenyamanan ala hygge, jendela lebar, dan perabot fungsional.	175	1	\N	{"Ventilasi silang","Plafon tinggi","Talang dan drainase terencana",Carport,"Ruang multifungsi"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
33a70b84-532c-43e9-9a61-877fc8cc5387	Hunian Lengkung Permata	Kontemporer	103	3	\N	{}	729000000	180	t	\N	2026-11-09 17:42:40.281747+00	hunian-lengkung-permata	Hunian Lengkung Permata adalah konsep rumah bergaya Kontemporer satu lantai di atas lahan 205 m² dengan 3 kamar tidur. Menggabungkan garis modern, ruang sosial luas, dan detail fasad yang menonjol.	205	1	\N	{"Plafon tinggi","Bukaan dengan pelindung matahari","Ruang servis berventilasi","Taman depan","Ruang keluarga luas"}	6	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
5135f71f-5378-4a69-a11b-e1420c036887	Hunian Kawung Bukit	Tradisional Modern	103	2	\N	{}	534000000	180	t	\N	2026-11-09 17:42:40.281747+00	hunian-kawung-bukit	Hunian Kawung Bukit adalah konsep rumah bergaya Tradisional Modern satu lantai di atas lahan 180 m² dengan 2 kamar tidur. Memadukan ornamen lokal dengan material dan denah yang lebih kontemporer.	180	1	\N	{"Teras beratap","Ruang servis berventilasi","Ruang keluarga luas"}	6	{"Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
775020c4-c1fa-43c3-8dc9-94cbb8c3a3f0	Hunian Teduh Melati	Tropis Modern	100	3	\N	{}	450000000	180	t	\N	2026-11-09 17:42:40.281747+00	hunian-teduh-melati	Hunian Teduh Melati adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 235 m² dengan 3 kamar tidur. Memadukan bentuk modern dengan atap lebar dan bukaan luas khas arsitektur tropis.	235	1	\N	{"Ventilasi silang","Teras beratap","Material tahan lembap","Lantai terangkat","Ruang keluarga luas","Penyimpanan terintegrasi"}	6	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
1e342ed2-fa78-4059-8989-0c8834841e99	Rumah Gudang Flamboyan	Industrial	157	4	\N	{}	880000000	240	t	\N	2026-11-09 17:42:40.281747+00	rumah-gudang-flamboyan	Rumah Gudang Flamboyan adalah konsep rumah bergaya Industrial dua lantai di atas lahan 195 m² dengan 4 kamar tidur. Estetika mentah yang jujur terhadap struktur dan instalasi bangunan.	195	2	\N	{"Ventilasi silang","Material tahan lembap","Talang dan drainase terencana","Ruang servis berventilasi","Ruang multifungsi"}	8	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
552202b2-b0d3-407d-a574-be24748bc896	Kediaman Zen Permata	Japandi	115	3	\N	{}	854000000	150	t	\N	2026-11-09 17:42:40.281747+00	kediaman-zen-permata	Kediaman Zen Permata adalah konsep rumah bergaya Japandi satu lantai di atas lahan 190 m² dengan 3 kamar tidur. Perpaduan kesederhanaan Jepang dan kehangatan Skandinavia dengan kayu dan tekstur alami.	190	1	\N	{"Ventilasi silang","Teras beratap","Ruang keluarga luas","Area kerja","Pencahayaan alami"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas."}
163400b1-598d-4b47-9a09-237ede95a3bf	Rumah Perspektif Taman	Kontemporer	227	5	\N	{}	1490000000	330	t	\N	2026-11-09 17:42:40.281747+00	rumah-perspektif-taman	Rumah Perspektif Taman adalah konsep rumah bergaya Kontemporer dua lantai di atas lahan 205 m² dengan 5 kamar tidur. Menggabungkan garis modern, ruang sosial luas, dan detail fasad yang menonjol.	205	2	\N	{"Plafon tinggi","Jendela sudut","Area kerja"}	11	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal."}
8b89489a-d4b7-452c-b537-5590c63fe059	Kediaman Panorama Samudra	Kontemporer	146	4	\N	{}	1094000000	240	t	\N	2026-11-09 17:42:40.281747+00	kediaman-panorama-samudra	Kediaman Panorama Samudra adalah konsep rumah bergaya Kontemporer dua lantai di atas lahan 190 m² dengan 4 kamar tidur. Massa bangunan dinamis dengan kombinasi bidang dan fasad yang ekspresif.	190	2	\N	{"Dapur terbuka","Jendela sudut","Area kerja","Penyimpanan terintegrasi"}	8	{}
a87ba295-11dc-4c13-a1f0-0e653fc749a9	Rumah Rimba Teratai	Tropis Modern	90	3	\N	{}	565000000	180	t	\N	2026-11-09 17:42:40.281747+00	rumah-rimba-teratai	Rumah Rimba Teratai adalah konsep rumah bergaya Tropis Modern dua lantai di atas lahan 95 m² dengan 3 kamar tidur. Memadukan bentuk modern dengan atap lebar dan bukaan luas khas arsitektur tropis.	95	2	\N	{"Plafon tinggi","Ruang servis berventilasi","Jendela sudut"}	6	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
7e639980-021a-4516-908a-2559321ef31c	Rumah Lembah Fajar	Tropis Modern	101	2	\N	{}	651000000	180	t	\N	2026-11-09 17:42:40.281747+00	rumah-lembah-fajar	Rumah Lembah Fajar adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 245 m² dengan 2 kamar tidur. Memadukan bentuk modern dengan atap lebar dan bukaan luas khas arsitektur tropis.	245	1	\N	{"Ventilasi silang","Bukaan dengan pelindung matahari","Material tahan lembap","Talang dan drainase terencana","Ruang keluarga luas","Pencahayaan alami"}	6	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
b55dd8a8-6e50-42bc-927e-1b6a609c0d74	Rumah Mozaik Telaga	Kontemporer	230	6	\N	{}	1334000000	300	t	\N	2026-11-09 17:42:40.281747+00	rumah-mozaik-telaga	Rumah Mozaik Telaga adalah konsep rumah bergaya Kontemporer dua lantai di atas lahan 195 m² dengan 6 kamar tidur. Komposisi volume bertingkat dengan bukaan besar dan aksen material kontras.	195	2	\N	{"Bukaan dengan pelindung matahari","Area kerja",Balkon,"Pencahayaan alami"}	10	{"Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
4d57e47b-4929-47db-9bc4-d22f211287cc	Griya Hygge Pelangi	Skandinavia	52	2	\N	{}	323000000	150	t	\N	2026-11-09 17:42:40.281747+00	griya-hygge-pelangi	Griya Hygge Pelangi adalah konsep rumah bergaya Skandinavia satu lantai di atas lahan 140 m² dengan 2 kamar tidur. Menonjolkan kenyamanan ala hygge, jendela lebar, dan perabot fungsional.	140	1	\N	{"Bukaan dengan pelindung matahari","Material tahan lembap","Dapur terbuka"}	5	{"Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan."}
cc7ac9a0-118e-4313-a46b-ae4cd742b26a	Kediaman Bidang Asri	Minimalis Modern	145	3	\N	{}	748000000	240	t	\N	2026-11-09 17:42:40.281747+00	kediaman-bidang-asri	Kediaman Bidang Asri adalah konsep rumah bergaya Minimalis Modern dua lantai di atas lahan 175 m² dengan 3 kamar tidur. Komposisi massa bersih dengan bidang polos dan palet warna netral.	175	2	\N	{"Ventilasi silang","Overhang atap lebar","Teras beratap","Bukaan dengan pelindung matahari",Carport,"Dapur terbuka"}	8	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
c3964992-8073-459f-8ec4-ff2e9bc402a8	Hunian Polos Teratai	Minimalis Modern	72	2	\N	{}	427000000	150	t	\N	2026-11-09 17:42:40.281747+00	hunian-polos-teratai	Hunian Polos Teratai adalah konsep rumah bergaya Minimalis Modern dua lantai di atas lahan 80 m² dengan 2 kamar tidur. Denah efisien dengan sirkulasi ringkas dan fasad bergaris tegas.	80	2	\N	{"Plafon tinggi","Dapur terbuka","Pencahayaan alami"}	5	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal."}
f19c2757-8e7b-4d1b-9986-a5fa613c3ecf	Rumah Palem Harmoni	Tropis Modern	117	4	\N	{}	724000000	180	t	\N	2026-11-09 17:42:40.281747+00	rumah-palem-harmoni	Rumah Palem Harmoni adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 255 m² dengan 4 kamar tidur. Menghadirkan hubungan erat antara ruang dalam dan taman dengan material alami.	255	1	\N	{"Ventilasi silang","Talang dan drainase terencana","Taman resapan"}	6	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
da44b15c-fd48-4299-b671-33e80bc7066b	Griya Mesin Utama	Industrial	109	3	\N	{}	519000000	210	t	\N	2026-11-09 17:42:40.281747+00	griya-mesin-utama	Griya Mesin Utama adalah konsep rumah bergaya Industrial dua lantai di atas lahan 130 m² dengan 3 kamar tidur. Langit-langit tinggi dan denah semi terbuka bergaya loteng urban.	130	2	\N	{"Ventilasi silang","Bukaan dengan pelindung matahari","Dapur terbuka","Penyimpanan terintegrasi","Ruang multifungsi"}	7	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
f23adfe2-f3cd-4ddc-a087-807815f62fb7	Kediaman Hening Mandiri	Japandi	146	3	\N	{}	858000000	270	t	\N	2026-11-09 17:42:40.281747+00	kediaman-hening-mandiri	Kediaman Hening Mandiri adalah konsep rumah bergaya Japandi dua lantai di atas lahan 195 m² dengan 3 kamar tidur. Perpaduan kesederhanaan Jepang dan kehangatan Skandinavia dengan kayu dan tekstur alami.	195	2	\N	{"Plafon tinggi","Teras beratap","Lantai terangkat","Penyimpanan terintegrasi",Balkon}	9	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
5bd8317b-e3e8-4839-a0c1-ca5e1721eee0	Griya Polos Nirwana	Minimalis Modern	85	2	\N	{}	541000000	180	t	\N	2026-11-09 17:42:40.281747+00	griya-polos-nirwana	Griya Polos Nirwana adalah konsep rumah bergaya Minimalis Modern dua lantai di atas lahan 90 m² dengan 2 kamar tidur. Menekankan bentuk sederhana, detail rapi, dan ruang yang tidak berlebihan.	90	2	\N	{"Ventilasi silang","Overhang atap lebar","Bukaan dengan pelindung matahari",Carport,"Ruang keluarga luas","Pencahayaan alami"}	6	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Pelindung pada bukaan (mis. sirip/kisi) mengurangi radiasi matahari langsung ke dalam ruang."}
3810915a-1cdc-4ef1-8c2b-2d554108d60b	Kediaman Jernih Bukit	Minimalis Modern	52	2	\N	{}	334000000	150	t	\N	2026-11-09 17:42:40.281747+00	kediaman-jernih-bukit	Kediaman Jernih Bukit adalah konsep rumah bergaya Minimalis Modern satu lantai di atas lahan 140 m² dengan 2 kamar tidur. Komposisi massa bersih dengan bidang polos dan palet warna netral.	140	1	\N	{"Ventilasi silang","Plafon tinggi","Ruang servis berventilasi","Jendela sudut","Area kerja","Penyimpanan terintegrasi"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
44a325e0-3936-4370-a22f-601edcca0038	Griya Nusa Bintang	Tropis Modern	135	4	\N	{}	655000000	240	t	\N	2026-11-09 17:42:40.281747+00	griya-nusa-bintang	Griya Nusa Bintang adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 265 m² dengan 4 kamar tidur. Memadukan bentuk modern dengan atap lebar dan bukaan luas khas arsitektur tropis.	265	1	\N	{"Ventilasi silang","Overhang atap lebar","Material tahan lembap",Carport}	8	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan."}
903116f3-cb2d-479d-9530-408bed5a03ed	Kediaman Loteng Lavender	Industrial	95	2	\N	{}	506000000	210	t	\N	2026-11-09 17:42:40.281747+00	kediaman-loteng-lavender	Kediaman Loteng Lavender adalah konsep rumah bergaya Industrial dua lantai di atas lahan 85 m² dengan 2 kamar tidur. Langit-langit tinggi dan denah semi terbuka bergaya loteng urban.	85	2	\N	{"Ventilasi silang","Material tahan lembap","Jendela sudut","Penyimpanan terintegrasi","Ruang multifungsi"}	7	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan."}
de6404dc-45d0-4bb8-a69f-b0035275a0a2	Hunian Teduh Dahlia	Tropis Modern	78	3	\N	{}	449000000	150	t	\N	2026-11-09 17:42:40.281747+00	hunian-teduh-dahlia	Hunian Teduh Dahlia adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 160 m² dengan 3 kamar tidur. Menghadirkan hubungan erat antara ruang dalam dan taman dengan material alami.	160	1	\N	{"Ventilasi silang","Teras beratap","Lantai terangkat","Talang dan drainase terencana","Dapur terbuka"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan."}
dafb6b9b-8135-4ca4-b93e-635799d8ac6f	Kediaman Polos Permata	Minimalis Modern	127	3	\N	{}	708000000	240	t	\N	2026-11-09 17:42:40.281747+00	kediaman-polos-permata	Kediaman Polos Permata adalah konsep rumah bergaya Minimalis Modern dua lantai di atas lahan 140 m² dengan 3 kamar tidur. Menekankan bentuk sederhana, detail rapi, dan ruang yang tidak berlebihan.	140	2	\N	{Carport,"Ruang keluarga luas","Pencahayaan alami"}	8	{}
12036115-d15e-42c5-91ba-6be04fd92a63	Kediaman Nusantara Cempaka	Tradisional Modern	174	5	\N	{}	1071000000	240	t	\N	2026-11-09 17:42:40.281747+00	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka adalah konsep rumah bergaya Tradisional Modern satu lantai di atas lahan 320 m² dengan 5 kamar tidur. Menghadirkan kesan rumah tradisional yang hangat dengan ruang keluarga yang lapang.	320	1	\N	{"Plafon tinggi","Teras beratap","Talang dan drainase terencana","Ruang servis berventilasi"}	8	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan.","Area servis/basah (dapur, cuci, kamar mandi) menghasilkan uap; ventilasi membantu membuang udara lembap."}
3e224bf5-76e3-4ec6-83d0-2b1f5c64b167	Griya Sakura Melati	Japandi	84	2	\N	{}	490000000	150	t	\N	2026-11-09 17:42:40.281747+00	griya-sakura-melati	Griya Sakura Melati adalah konsep rumah bergaya Japandi satu lantai di atas lahan 205 m² dengan 2 kamar tidur. Perpaduan kesederhanaan Jepang dan kehangatan Skandinavia dengan kayu dan tekstur alami.	205	1	\N	{"Ventilasi silang","Teras beratap","Lantai terangkat","Pencahayaan alami"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
39221676-4a64-48c5-bff9-ef1295822d3f	Griya Zen Kamboja	Japandi	84	2	\N	{}	487000000	150	t	\N	2026-11-09 17:42:40.281747+00	griya-zen-kamboja	Griya Zen Kamboja adalah konsep rumah bergaya Japandi satu lantai di atas lahan 150 m² dengan 2 kamar tidur. Menekankan keseimbangan, ruang kosong yang disengaja, dan material jujur.	150	1	\N	{"Lantai terangkat","Taman resapan","Taman depan","Penyimpanan terintegrasi","Pencahayaan alami"}	5	{"Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
390ac174-09a8-4b27-8a1b-07dca79e97c6	Griya Lurus Asri	Minimalis Modern	135	4	\N	{}	628000000	240	t	\N	2026-11-09 17:42:40.281747+00	griya-lurus-asri	Griya Lurus Asri adalah konsep rumah bergaya Minimalis Modern dua lantai di atas lahan 135 m² dengan 4 kamar tidur. Denah efisien dengan sirkulasi ringkas dan fasad bergaris tegas.	135	2	\N	{"Overhang atap lebar","Taman depan","Dapur terbuka","Penyimpanan terintegrasi",Balkon,"Ruang multifungsi"}	8	{"Atap yang menjorok meneduhi dinding/bukaan dari radiasi matahari dan melindungi dari tampias hujan."}
bcf3bcfb-babe-4d95-893b-af260a1d1808	Griya Embun Permata	Skandinavia	48	2	\N	{}	248000000	120	t	\N	2026-11-09 17:42:40.281747+00	griya-embun-permata	Griya Embun Permata adalah konsep rumah bergaya Skandinavia satu lantai di atas lahan 90 m² dengan 2 kamar tidur. Interior terang dengan palet putih dan kayu muda yang memberi kesan hangat dan sederhana.	90	1	\N	{"Plafon tinggi","Lantai terangkat","Jendela sudut","Penyimpanan terintegrasi","Pencahayaan alami"}	4	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
07f8c41c-d273-4008-baae-12b969ff11ff	Hunian Bayu Bintang	Tropis Modern	123	2	\N	{}	850000000	180	t	\N	2026-11-09 17:42:40.281747+00	hunian-bayu-bintang	Hunian Bayu Bintang adalah konsep rumah bergaya Tropis Modern satu lantai di atas lahan 220 m² dengan 2 kamar tidur. Konsep rumah terbuka dengan atap teduh dan ruang transisi yang akrab dengan alam.	220	1	\N	{"Plafon tinggi","Material tahan lembap","Talang dan drainase terencana","Taman resapan","Taman depan","Pencahayaan alami"}	6	{"Volume udara lebih besar dan ruang bagi udara hangat naik; berkaitan dengan ventilasi dan kenyamanan termal.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan.","Talang dan saluran mengalirkan air hujan dari atap dan kavling; relevansi utama pada hujan, kecil pada kelembapan.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
ff33c672-74d1-4452-803d-d3d7a3584ffb	Kediaman Ekspos Mandiri	Industrial	72	3	\N	{}	389000000	150	t	\N	2026-11-09 17:42:40.281747+00	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri adalah konsep rumah bergaya Industrial satu lantai di atas lahan 210 m² dengan 3 kamar tidur. Estetika mentah yang jujur terhadap struktur dan instalasi bangunan.	210	1	\N	{"Ventilasi silang","Taman resapan","Taman depan","Area kerja","Penyimpanan terintegrasi"}	5	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area resapan menahan sebagian air hujan; vegetasi berpotensi sedikit menurunkan panas sekitar."}
c5545548-0048-42d9-ab19-53a48540f0c3	Griya Sunda Harmoni	Tradisional Modern	298	6	\N	{}	2226000000	360	t	\N	2026-11-09 17:42:40.281747+00	griya-sunda-harmoni	Griya Sunda Harmoni adalah konsep rumah bergaya Tradisional Modern dua lantai di atas lahan 270 m² dengan 6 kamar tidur. Mengadaptasi unsur arsitektur Nusantara seperti atap bertingkat dan teras luas ke dalam denah modern.	270	2	\N	{"Ventilasi silang","Teras beratap","Material tahan lembap","Lantai terangkat"}	12	{"Bukaan di sisi berlawanan memungkinkan aliran udara melintasi ruang; berkaitan dengan ventilasi dan pengurangan udara lembap yang terperangkap.","Area transisi beratap meneduhi pintu masuk dan melindungi dari hujan; efek terhadap panas lebih terbatas.","Material yang tahan terhadap lembap mengurangi kerentanan permukaan bangunan; berkaitan kuat dengan kelembapan dan sebagian dengan hujan.","Lantai yang ditinggikan memberi jarak dari genangan/limpasan dan uap lembap tanah."}
\.


--
-- Data for Name: design_location_scores; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.design_location_scores (id, slug, nama, lokasi, skor_hujan, skor_panas, skor_kelembapan, skor_kecocokan_iklim, peringkat_lokasi_untuk_desain, cocok, created_at) FROM stdin;
82aed5c1-03ee-4ec0-bbaf-9f6c2ad359dd	kediaman-bayu-kencana	Kediaman Bayu Kencana	Kota Sukabumi	0.5846	0.2649	0.0827	0.3107	22	f	2026-11-09 17:50:22.304383+00
c3ea2632-c222-4467-8cec-941ba378c00a	kediaman-bayu-kencana	Kediaman Bayu Kencana	Bandung	0.6308	0.2375	0.0846	0.3176	20	f	2026-11-09 17:50:22.304383+00
76427dc9-3ef4-460b-a0b0-7dca92e215af	kediaman-bayu-kencana	Kediaman Bayu Kencana	Bandung Barat	0.5385	0.2466	0.0808	0.2886	25	f	2026-11-09 17:50:22.304383+00
eef6353f-8e7c-432b-b546-c413ccd24c9c	kediaman-bayu-kencana	Kediaman Bayu Kencana	Bekasi	0.4308	0.4476	0.0596	0.3127	21	f	2026-11-09 17:50:22.304383+00
38798372-7a71-4ca2-ba87-af65190a48e9	kediaman-bayu-kencana	Kediaman Bayu Kencana	Bogor	0.7846	0.3562	0.0731	0.4046	1	t	2026-11-09 17:50:22.304383+00
743fbb4f-bdf2-47c0-a5b9-9df1773739b0	kediaman-bayu-kencana	Kediaman Bayu Kencana	Ciamis	0.7077	0.3471	0.0962	0.3837	6	t	2026-11-09 17:50:22.304383+00
b042628b-86ab-4d3e-8862-2b4a908575b2	kediaman-bayu-kencana	Kediaman Bayu Kencana	Cianjur	0.7231	0.274	0.0885	0.3619	10	f	2026-11-09 17:50:22.304383+00
c641e4fc-fec6-4349-aa98-a70403fd4246	kediaman-bayu-kencana	Kediaman Bayu Kencana	Cirebon	0.4923	0.4293	0.0538	0.3252	18	f	2026-11-09 17:50:22.304383+00
99790c1d-2c9b-4ac2-a3db-72ba0d540103	kediaman-bayu-kencana	Kediaman Bayu Kencana	Garut	0.6615	0.2558	0.0923	0.3365	14	f	2026-11-09 17:50:22.304383+00
837a16f9-4e35-405b-978f-91247f57a805	kediaman-bayu-kencana	Kediaman Bayu Kencana	Indramayu	0.4	0.475	0.05	0.3083	24	f	2026-11-09 17:50:22.304383+00
bfe486c0-3741-4f95-a692-e08602e3f8c0	kediaman-bayu-kencana	Kediaman Bayu Kencana	Karawang	0.4154	0.4567	0.0577	0.3099	23	f	2026-11-09 17:50:22.304383+00
172b605c-d176-495b-9abc-b02b872cd16b	kediaman-bayu-kencana	Kediaman Bayu Kencana	Kota Bandung	0.4462	0.3014	0.075	0.2742	26	f	2026-11-09 17:50:22.304383+00
3cbe6923-f18a-484f-a113-2d23c7a0c190	kediaman-bayu-kencana	Kediaman Bayu Kencana	Kota Tasikmalaya	0.7692	0.3106	0.1	0.3933	4	t	2026-11-09 17:50:22.304383+00
565214a7-d559-4fc9-9a31-ab1f571b9acd	kediaman-bayu-kencana	Kediaman Bayu Kencana	Kota Banjar	0.6	0.4019	0.0942	0.3654	9	f	2026-11-09 17:50:22.304383+00
9495915a-349f-43d0-b3a8-c70420bad409	kediaman-bayu-kencana	Kediaman Bayu Kencana	Kota Bekasi	0.4769	0.4659	0.0615	0.3348	15	f	2026-11-09 17:50:22.304383+00
f2341e3d-35bf-4256-9f88-793e2b78aabd	kediaman-bayu-kencana	Kediaman Bayu Kencana	Kota Bogor	0.8	0.338	0.0712	0.403	2	t	2026-11-09 17:50:22.304383+00
9bfbf660-983e-416d-b9f2-55c29346810e	kediaman-bayu-kencana	Kediaman Bayu Kencana	Kota Cimahi	0.4615	0.2832	0.0769	0.2739	27	f	2026-11-09 17:50:22.304383+00
16d71a3d-1a19-447c-b7a5-c1cafa4bed38	kediaman-bayu-kencana	Kediaman Bayu Kencana	Kota Cirebon	0.5231	0.4202	0.0519	0.3317	16	f	2026-11-09 17:50:22.304383+00
1a7a2051-06ed-4e45-b715-452edfafb154	kediaman-bayu-kencana	Kediaman Bayu Kencana	Kota Depok	0.6769	0.4385	0.0673	0.3942	3	t	2026-11-09 17:50:22.304383+00
c84fac8a-f0bc-4089-b3bd-fcfa702b6196	kediaman-bayu-kencana	Kediaman Bayu Kencana	Kuningan	0.6154	0.3745	0.0788	0.3562	12	f	2026-11-09 17:50:22.304383+00
a1f1392a-0d4f-4386-bce2-fb27e06cac7a	kediaman-bayu-kencana	Kediaman Bayu Kencana	Sukabumi	0.7385	0.3197	0.0904	0.3829	7	t	2026-11-09 17:50:22.304383+00
9dde802a-7550-4104-9194-e922972f52b3	kediaman-bayu-kencana	Kediaman Bayu Kencana	Sumedang	0.5538	0.3654	0.0654	0.3282	17	f	2026-11-09 17:50:22.304383+00
8910432a-1fd3-484e-b7e5-55335536fc8f	kediaman-bayu-kencana	Kediaman Bayu Kencana	Tasikmalaya	0.6923	0.2923	0.0981	0.3609	11	f	2026-11-09 17:50:22.304383+00
8078c2a7-e30e-4845-bbac-2629c912ce3d	kediaman-bayu-kencana	Kediaman Bayu Kencana	Majalengka	0.5692	0.3928	0.0635	0.3418	13	f	2026-11-09 17:50:22.304383+00
fe1be501-65a9-41a1-a282-2f8b71be8662	kediaman-bayu-kencana	Kediaman Bayu Kencana	Pangandaran	0.7538	0.3288	0.0865	0.3897	5	t	2026-11-09 17:50:22.304383+00
ca944bfb-1885-4632-aa70-b7f72b646bf9	kediaman-bayu-kencana	Kediaman Bayu Kencana	Purwakarta	0.6462	0.3837	0.0692	0.3663	8	f	2026-11-09 17:50:22.304383+00
6500f31a-a0be-4bb8-a02b-367fffb8ab76	kediaman-bayu-kencana	Kediaman Bayu Kencana	Subang	0.5077	0.4111	0.0558	0.3248	19	f	2026-11-09 17:50:22.304383+00
70d1cc20-7092-4dd6-91a7-d4c322a2b929	griya-nordik-utama	Griya Nordik Utama	Kota Sukabumi	0.5115	0.474	0.4135	0.4663	24	f	2026-11-09 17:50:22.304383+00
1599fe51-fc42-478b-b780-94984854971a	griya-nordik-utama	Griya Nordik Utama	Bandung	0.5519	0.425	0.4231	0.4667	23	f	2026-11-09 17:50:22.304383+00
c1dd151f-e99f-4a51-8d9e-9b421e9bcb9b	griya-nordik-utama	Griya Nordik Utama	Bandung Barat	0.4712	0.4413	0.4038	0.4388	25	f	2026-11-09 17:50:22.304383+00
63d66e0c-9863-41e1-9387-8d9265155b35	griya-nordik-utama	Griya Nordik Utama	Bekasi	0.3769	0.801	0.2981	0.492	16	f	2026-11-09 17:50:22.304383+00
895bb736-3ead-4ea4-9fb5-dfcbed30e70a	griya-nordik-utama	Griya Nordik Utama	Bogor	0.6865	0.6375	0.3654	0.5631	5	t	2026-11-09 17:50:22.304383+00
e7a1d17d-74e1-48b7-9a9f-876ece9cdbc2	griya-nordik-utama	Griya Nordik Utama	Ciamis	0.6192	0.6212	0.4808	0.5737	2	t	2026-11-09 17:50:22.304383+00
99e4b20a-073a-4087-ad60-9ba079896d51	griya-nordik-utama	Griya Nordik Utama	Cianjur	0.6327	0.4904	0.4423	0.5218	12	f	2026-11-09 17:50:22.304383+00
382525ec-19d4-40c9-a192-e0dc14714a58	griya-nordik-utama	Griya Nordik Utama	Cirebon	0.4308	0.7683	0.2692	0.4894	19	f	2026-11-09 17:50:22.304383+00
bc3470b7-8009-4121-a7f3-03b4a4a97aa5	griya-nordik-utama	Griya Nordik Utama	Garut	0.5788	0.4577	0.4615	0.4994	15	f	2026-11-09 17:50:22.304383+00
56403d68-637d-4734-be98-5f019c2b3090	griya-nordik-utama	Griya Nordik Utama	Indramayu	0.35	0.85	0.25	0.4833	22	f	2026-11-09 17:50:22.304383+00
52490a7b-2b09-4af1-a758-aa4614031bbe	griya-nordik-utama	Griya Nordik Utama	Karawang	0.3635	0.8173	0.2885	0.4897	17	f	2026-11-09 17:50:22.304383+00
155f89d4-bd7a-46dd-9e25-afec6914327c	griya-nordik-utama	Griya Nordik Utama	Kota Bandung	0.3904	0.5394	0.375	0.4349	26	f	2026-11-09 17:50:22.304383+00
876f0a63-dbb8-4558-b4fe-d7c768738e1b	griya-nordik-utama	Griya Nordik Utama	Kota Tasikmalaya	0.6731	0.5558	0.5	0.5763	1	t	2026-11-09 17:50:22.304383+00
fe1e744e-80df-4be2-ad6a-17f65f94c5c5	griya-nordik-utama	Griya Nordik Utama	Kota Banjar	0.525	0.7192	0.4712	0.5718	3	t	2026-11-09 17:50:22.304383+00
b2e755da-89d1-465b-ac7f-76e06f46cf9e	griya-nordik-utama	Griya Nordik Utama	Kota Bekasi	0.4173	0.8337	0.3077	0.5196	13	f	2026-11-09 17:50:22.304383+00
ef949e31-035d-45ea-8086-ba064885b961	griya-nordik-utama	Griya Nordik Utama	Kota Bogor	0.7	0.6048	0.3558	0.5535	8	f	2026-11-09 17:50:22.304383+00
b02103d2-dc57-44ed-8327-337ab85b899a	griya-nordik-utama	Griya Nordik Utama	Kota Cimahi	0.4038	0.5067	0.3846	0.4317	27	f	2026-11-09 17:50:22.304383+00
1948c872-b345-4a8e-8c2e-bf1e2fa76cf8	griya-nordik-utama	Griya Nordik Utama	Kota Cirebon	0.4577	0.7519	0.2596	0.4897	17	f	2026-11-09 17:50:22.304383+00
c43c6fa5-54f0-4800-82f9-6bc39a305737	griya-nordik-utama	Griya Nordik Utama	Kota Depok	0.5923	0.7846	0.3365	0.5712	4	t	2026-11-09 17:50:22.304383+00
9601fa97-b920-499a-916b-b03677e07a31	griya-nordik-utama	Griya Nordik Utama	Kuningan	0.5385	0.6702	0.3942	0.5343	10	f	2026-11-09 17:50:22.304383+00
2458bd86-c856-4622-afd1-12d11ba9ddbf	griya-nordik-utama	Griya Nordik Utama	Sukabumi	0.6462	0.5721	0.4519	0.5567	7	t	2026-11-09 17:50:22.304383+00
fc93b77e-16c7-4364-807b-87292db9aca0	griya-nordik-utama	Griya Nordik Utama	Sumedang	0.4846	0.6538	0.3269	0.4885	20	f	2026-11-09 17:50:22.304383+00
f935b4d7-8ab8-4726-87c0-8a81ae84b322	griya-nordik-utama	Griya Nordik Utama	Tasikmalaya	0.6058	0.5231	0.4904	0.5397	9	f	2026-11-09 17:50:22.304383+00
fd93f937-fc62-4fa3-9743-7bd6876d9aeb	griya-nordik-utama	Griya Nordik Utama	Majalengka	0.4981	0.7029	0.3173	0.5061	14	f	2026-11-09 17:50:22.304383+00
7008bd2b-b7ed-4ddc-ba0f-fda1a064cf75	griya-nordik-utama	Griya Nordik Utama	Pangandaran	0.6596	0.5885	0.4327	0.5603	6	t	2026-11-09 17:50:22.304383+00
8be0ab5b-2353-4313-a7b0-6c0daf1586c4	griya-nordik-utama	Griya Nordik Utama	Purwakarta	0.5654	0.6865	0.3462	0.5327	11	f	2026-11-09 17:50:22.304383+00
ca431eb5-efa2-4ca3-a970-417094288318	griya-nordik-utama	Griya Nordik Utama	Subang	0.4442	0.7356	0.2788	0.4862	21	f	2026-11-09 17:50:22.304383+00
c4bc3e0d-f025-4f7a-a69f-b0b3383dbb9a	rumah-hening-permata	Rumah Hening Permata	Kota Sukabumi	0.5298	0.2649	\N	0.3974	24	f	2026-11-09 17:50:22.304383+00
58fcbc62-adee-4247-bbb9-2b23408c56cd	rumah-hening-permata	Rumah Hening Permata	Bandung	0.5716	0.2375	\N	0.4046	23	f	2026-11-09 17:50:22.304383+00
08f87523-8eab-4102-8cd6-9576fa97f4c2	rumah-hening-permata	Rumah Hening Permata	Bandung Barat	0.488	0.2466	\N	0.3673	25	f	2026-11-09 17:50:22.304383+00
7e191d34-0539-48e6-a4da-98f4e0de0bb9	rumah-hening-permata	Rumah Hening Permata	Bekasi	0.3904	0.4476	\N	0.419	20	f	2026-11-09 17:50:22.304383+00
f3ca2cdd-9aaf-4bba-ab3f-57dd4ce144de	rumah-hening-permata	Rumah Hening Permata	Bogor	0.7111	0.3562	\N	0.5337	1	t	2026-11-09 17:50:22.304383+00
ac115a69-d622-48bc-b956-b9434c6f15c3	rumah-hening-permata	Rumah Hening Permata	Ciamis	0.6413	0.3471	\N	0.4942	7	t	2026-11-09 17:50:22.304383+00
82b56f0e-09ae-4763-9904-9c365dfe0be4	rumah-hening-permata	Rumah Hening Permata	Cianjur	0.6553	0.274	\N	0.4647	11	f	2026-11-09 17:50:22.304383+00
ff1ee7c8-0b21-4afd-b5d0-bb2cf5cf642c	rumah-hening-permata	Rumah Hening Permata	Cirebon	0.4462	0.4293	\N	0.4377	16	f	2026-11-09 17:50:22.304383+00
94d18e06-c836-4700-9d91-1b91d05be3c8	rumah-hening-permata	Rumah Hening Permata	Garut	0.5995	0.2558	\N	0.4276	19	f	2026-11-09 17:50:22.304383+00
9307c581-a771-43af-ad29-68367213019c	rumah-hening-permata	Rumah Hening Permata	Indramayu	0.3625	0.475	\N	0.4188	21	f	2026-11-09 17:50:22.304383+00
9fee4612-afb8-4560-be05-356df1888ed9	rumah-hening-permata	Rumah Hening Permata	Karawang	0.3764	0.4567	\N	0.4166	22	f	2026-11-09 17:50:22.304383+00
2d4c06cc-f8fc-4957-99ad-29818fcaae43	rumah-hening-permata	Rumah Hening Permata	Kota Bandung	0.4043	0.3014	\N	0.3529	26	f	2026-11-09 17:50:22.304383+00
ede31624-4a43-4fb4-ba28-65585052cdab	rumah-hening-permata	Rumah Hening Permata	Kota Tasikmalaya	0.6971	0.3106	\N	0.5038	5	t	2026-11-09 17:50:22.304383+00
a6c0dce9-6009-4ab7-86af-2973d4140d12	rumah-hening-permata	Rumah Hening Permata	Kota Banjar	0.5438	0.4019	\N	0.4728	9	f	2026-11-09 17:50:22.304383+00
5f714b27-0ef8-4f05-9cca-e10d057d192e	rumah-hening-permata	Rumah Hening Permata	Kota Bekasi	0.4322	0.4659	\N	0.449	14	f	2026-11-09 17:50:22.304383+00
40388d58-da2a-4681-a443-1c399222065e	rumah-hening-permata	Rumah Hening Permata	Kota Bogor	0.725	0.338	\N	0.5315	2	t	2026-11-09 17:50:22.304383+00
4f45e0b7-74a8-4179-92a1-99688d58f1df	rumah-hening-permata	Rumah Hening Permata	Kota Cimahi	0.4183	0.2832	\N	0.3507	27	f	2026-11-09 17:50:22.304383+00
6d9aa1aa-9dec-4e9f-8c4b-c731d1767236	rumah-hening-permata	Rumah Hening Permata	Kota Cirebon	0.474	0.4202	\N	0.4471	15	f	2026-11-09 17:50:22.304383+00
541add12-3ceb-4076-804d-7ead90cf0dab	rumah-hening-permata	Rumah Hening Permata	Kota Depok	0.6135	0.4385	\N	0.526	3	t	2026-11-09 17:50:22.304383+00
f6f03348-2846-4af1-b44c-c829aa860595	rumah-hening-permata	Rumah Hening Permata	Kuningan	0.5577	0.3745	\N	0.4661	10	f	2026-11-09 17:50:22.304383+00
24530eb9-7629-4e00-b04d-842a0e5b09d5	rumah-hening-permata	Rumah Hening Permata	Sukabumi	0.6692	0.3197	\N	0.4945	6	t	2026-11-09 17:50:22.304383+00
2947decb-55ff-4bb5-9562-3ef97f603608	rumah-hening-permata	Rumah Hening Permata	Sumedang	0.5019	0.3654	\N	0.4337	18	f	2026-11-09 17:50:22.304383+00
46a37189-1f22-4554-9d31-28ea890cf176	rumah-hening-permata	Rumah Hening Permata	Tasikmalaya	0.6274	0.2923	\N	0.4599	12	f	2026-11-09 17:50:22.304383+00
9f611800-97c1-49d7-adbc-7b223cc85a22	rumah-hening-permata	Rumah Hening Permata	Majalengka	0.5159	0.3928	\N	0.4543	13	f	2026-11-09 17:50:22.304383+00
64e724d6-d061-4f26-aee8-eb2073422ad9	rumah-hening-permata	Rumah Hening Permata	Pangandaran	0.6832	0.3288	\N	0.506	4	t	2026-11-09 17:50:22.304383+00
607a0235-1dc4-4947-b4b8-83f6e791259d	rumah-hening-permata	Rumah Hening Permata	Purwakarta	0.5856	0.3837	\N	0.4846	8	f	2026-11-09 17:50:22.304383+00
bb995fcb-018c-46b7-9803-1b721fb2ea63	rumah-hening-permata	Rumah Hening Permata	Subang	0.4601	0.4111	\N	0.4356	17	f	2026-11-09 17:50:22.304383+00
3a2f9c64-8e28-4505-8b40-38007a5cfe19	griya-embun-flamboyan	Griya Embun Flamboyan	Kota Sukabumi	0.6212	\N	0.2688	0.445	15	f	2026-11-09 17:50:22.304383+00
81f12221-d6da-4a02-b6a1-40ff363356c8	griya-embun-flamboyan	Griya Embun Flamboyan	Bandung	0.6702	\N	0.275	0.4726	10	f	2026-11-09 17:50:22.304383+00
7e403df3-559f-4bdc-95a5-7d9c943a49c1	griya-embun-flamboyan	Griya Embun Flamboyan	Bandung Barat	0.5721	\N	0.2625	0.4173	16	f	2026-11-09 17:50:22.304383+00
4d33eab6-a017-4e5c-907a-3084e295aa66	griya-embun-flamboyan	Griya Embun Flamboyan	Bekasi	0.4577	\N	0.1938	0.3257	25	f	2026-11-09 17:50:22.304383+00
f39ff4f7-edd4-4b6d-81e5-e92d3421a57d	griya-embun-flamboyan	Griya Embun Flamboyan	Bogor	0.8337	\N	0.2375	0.5356	5	t	2026-11-09 17:50:22.304383+00
4d7dbf73-8d77-4115-a87a-932db6b040e5	griya-embun-flamboyan	Griya Embun Flamboyan	Ciamis	0.7519	\N	0.3125	0.5322	6	t	2026-11-09 17:50:22.304383+00
b617690b-0fee-4c8b-909f-e5ccc2086e03	griya-embun-flamboyan	Griya Embun Flamboyan	Cianjur	0.7683	\N	0.2875	0.5279	7	t	2026-11-09 17:50:22.304383+00
f4d23ec3-9617-4b2e-967c-9d46f3e51b00	griya-embun-flamboyan	Griya Embun Flamboyan	Cirebon	0.5231	\N	0.175	0.349	24	f	2026-11-09 17:50:22.304383+00
ccf9c455-56a8-4c49-a53a-e6e6d5a7d359	griya-embun-flamboyan	Griya Embun Flamboyan	Garut	0.7029	\N	0.3	0.5014	9	f	2026-11-09 17:50:22.304383+00
229c9d3d-1d08-4439-8588-6aab0996284c	griya-embun-flamboyan	Griya Embun Flamboyan	Indramayu	0.425	\N	0.1625	0.2938	27	f	2026-11-09 17:50:22.304383+00
9a5c8554-bf59-4710-a713-92d26b1c5653	griya-embun-flamboyan	Griya Embun Flamboyan	Karawang	0.4413	\N	0.1875	0.3144	26	f	2026-11-09 17:50:22.304383+00
7509c29f-03c9-4044-aabd-68edcabfe754	griya-embun-flamboyan	Griya Embun Flamboyan	Kota Bandung	0.474	\N	0.2438	0.3589	22	f	2026-11-09 17:50:22.304383+00
93a62eff-0c9c-408c-b823-bedd2f23dbaa	griya-embun-flamboyan	Griya Embun Flamboyan	Kota Tasikmalaya	0.8173	\N	0.325	0.5712	1	t	2026-11-09 17:50:22.304383+00
03fc7286-5793-4fdf-a69a-41f5153d6108	griya-embun-flamboyan	Griya Embun Flamboyan	Kota Banjar	0.6375	\N	0.3062	0.4719	11	f	2026-11-09 17:50:22.304383+00
f52e8da5-e81c-44e3-a3de-7feee5148300	griya-embun-flamboyan	Griya Embun Flamboyan	Kota Bekasi	0.5067	\N	0.2	0.3534	23	f	2026-11-09 17:50:22.304383+00
3aa56eb9-9344-4a4c-86fa-b7cb3879d524	griya-embun-flamboyan	Griya Embun Flamboyan	Kota Bogor	0.85	\N	0.2312	0.5406	3	t	2026-11-09 17:50:22.304383+00
7ab86888-a121-44e0-be5c-a36e159d88c1	griya-embun-flamboyan	Griya Embun Flamboyan	Kota Cimahi	0.4904	\N	0.25	0.3702	19	f	2026-11-09 17:50:22.304383+00
38f88eea-c34e-49e5-b8d5-aca65c0989ef	griya-embun-flamboyan	Griya Embun Flamboyan	Kota Cirebon	0.5558	\N	0.1688	0.3623	20	f	2026-11-09 17:50:22.304383+00
9329e850-ab15-4bda-a5b8-08693b3084eb	griya-embun-flamboyan	Griya Embun Flamboyan	Kota Depok	0.7192	\N	0.2188	0.469	12	f	2026-11-09 17:50:22.304383+00
52085b4f-1eb4-4d4c-b10d-7d004067746a	griya-embun-flamboyan	Griya Embun Flamboyan	Kuningan	0.6538	\N	0.2562	0.455	14	f	2026-11-09 17:50:22.304383+00
2b123b5b-c69c-4ac6-8d16-bee180027436	griya-embun-flamboyan	Griya Embun Flamboyan	Sukabumi	0.7846	\N	0.2938	0.5392	4	t	2026-11-09 17:50:22.304383+00
90805164-4d2d-4626-b25d-13279c8c7348	griya-embun-flamboyan	Griya Embun Flamboyan	Sumedang	0.5885	\N	0.2125	0.4005	18	f	2026-11-09 17:50:22.304383+00
b246dcee-b436-4a4a-bf72-77e79ff22635	griya-embun-flamboyan	Griya Embun Flamboyan	Tasikmalaya	0.7356	\N	0.3188	0.5272	8	f	2026-11-09 17:50:22.304383+00
a60f0cae-9b7b-4902-81c1-d406c5eead20	griya-embun-flamboyan	Griya Embun Flamboyan	Majalengka	0.6048	\N	0.2062	0.4055	17	f	2026-11-09 17:50:22.304383+00
db21a522-562f-4cca-8115-e512a57774bb	griya-embun-flamboyan	Griya Embun Flamboyan	Pangandaran	0.801	\N	0.2812	0.5411	2	t	2026-11-09 17:50:22.304383+00
8ceccd03-4387-480c-8deb-ac2412fce01d	griya-embun-flamboyan	Griya Embun Flamboyan	Purwakarta	0.6865	\N	0.225	0.4558	13	f	2026-11-09 17:50:22.304383+00
dbcaee10-6696-4be7-90dc-409b9291eec3	griya-embun-flamboyan	Griya Embun Flamboyan	Subang	0.5394	\N	0.1813	0.3603	21	f	2026-11-09 17:50:22.304383+00
3db8415b-c8ad-4b01-a0a4-a575233bb52f	kediaman-sunda-telaga	Kediaman Sunda Telaga	Kota Sukabumi	0.5846	0.251	0.3032	0.3796	18	f	2026-11-09 17:50:22.304383+00
3ac0f305-1602-40eb-9ba4-bc2a4799d8ef	kediaman-sunda-telaga	Kediaman Sunda Telaga	Bandung	0.6308	0.225	0.3103	0.3887	15	f	2026-11-09 17:50:22.304383+00
8f6dbc4d-0ea6-4ca0-a79f-8b5f07261c88	kediaman-sunda-telaga	Kediaman Sunda Telaga	Bandung Barat	0.5385	0.2337	0.2962	0.3561	23	f	2026-11-09 17:50:22.304383+00
9193cb61-f09c-4aaf-a39f-a554ecb29a01	kediaman-sunda-telaga	Kediaman Sunda Telaga	Bekasi	0.4308	0.424	0.2186	0.3578	22	f	2026-11-09 17:50:22.304383+00
888b8ca4-6b45-41e4-9a1a-5b8619f5af8d	kediaman-sunda-telaga	Kediaman Sunda Telaga	Bogor	0.7846	0.3375	0.268	0.4634	2	t	2026-11-09 17:50:22.304383+00
73ac0984-9026-47cd-aa15-dce60f47b23a	kediaman-sunda-telaga	Kediaman Sunda Telaga	Ciamis	0.7077	0.3288	0.3526	0.463	3	t	2026-11-09 17:50:22.304383+00
52c882af-3b0e-42fe-8ae6-590a024dab73	kediaman-sunda-telaga	Kediaman Sunda Telaga	Cianjur	0.7231	0.2596	0.3244	0.4357	10	f	2026-11-09 17:50:22.304383+00
0089705b-789e-4c86-a173-0dfeb6561f90	kediaman-sunda-telaga	Kediaman Sunda Telaga	Cirebon	0.4923	0.4067	0.1975	0.3655	21	f	2026-11-09 17:50:22.304383+00
6c81f8f8-fc63-47aa-957d-1a3659e3b286	kediaman-sunda-telaga	Kediaman Sunda Telaga	Garut	0.6615	0.2423	0.3385	0.4141	13	f	2026-11-09 17:50:22.304383+00
06dfcb29-7254-49f7-84c3-5c28db06992d	kediaman-sunda-telaga	Kediaman Sunda Telaga	Indramayu	0.4	0.45	0.1834	0.3444	25	f	2026-11-09 17:50:22.304383+00
2671f740-d841-40bb-9c86-cee6fb16c8b4	kediaman-sunda-telaga	Kediaman Sunda Telaga	Karawang	0.4154	0.4327	0.2116	0.3532	24	f	2026-11-09 17:50:22.304383+00
6a7c937c-8c75-480a-aa09-668328a075dd	kediaman-sunda-telaga	Kediaman Sunda Telaga	Kota Bandung	0.4462	0.2856	0.275	0.3356	27	f	2026-11-09 17:50:22.304383+00
856792f4-c8c8-4385-889e-a5adacba41b6	kediaman-sunda-telaga	Kediaman Sunda Telaga	Kota Tasikmalaya	0.7692	0.2942	0.3667	0.4767	1	t	2026-11-09 17:50:22.304383+00
f029c1b7-0197-478c-bf94-230db05cee87	kediaman-sunda-telaga	Kediaman Sunda Telaga	Kota Banjar	0.6	0.3808	0.3455	0.4421	9	f	2026-11-09 17:50:22.304383+00
c8d2019d-a111-47bf-8d81-269f472a24d3	kediaman-sunda-telaga	Kediaman Sunda Telaga	Kota Bekasi	0.4769	0.4413	0.2257	0.3813	16	f	2026-11-09 17:50:22.304383+00
c9432d73-399c-46c8-b4c3-619111128529	kediaman-sunda-telaga	Kediaman Sunda Telaga	Kota Bogor	0.8	0.3202	0.2609	0.4604	5	t	2026-11-09 17:50:22.304383+00
937b3292-515a-4dae-9a86-5bab48e2e5ae	kediaman-sunda-telaga	Kediaman Sunda Telaga	Kota Cimahi	0.4615	0.2683	0.2821	0.3373	26	f	2026-11-09 17:50:22.304383+00
e6073544-8459-4ea6-bb25-4b2d6a1d6a56	kediaman-sunda-telaga	Kediaman Sunda Telaga	Kota Cirebon	0.5231	0.3981	0.1904	0.3705	19	f	2026-11-09 17:50:22.304383+00
e342e994-e263-4d98-acdc-de75632c72f7	kediaman-sunda-telaga	Kediaman Sunda Telaga	Kota Depok	0.6769	0.4154	0.2468	0.4464	7	t	2026-11-09 17:50:22.304383+00
eefca71f-43da-416a-bc50-2929c66accf6	kediaman-sunda-telaga	Kediaman Sunda Telaga	Kuningan	0.6154	0.3548	0.2891	0.4198	12	f	2026-11-09 17:50:22.304383+00
b59baeea-2a96-4321-ba80-0a63af78f3d4	kediaman-sunda-telaga	Kediaman Sunda Telaga	Sukabumi	0.7385	0.3029	0.3314	0.4576	6	t	2026-11-09 17:50:22.304383+00
b5b8351a-6b0b-449d-b423-b459767486f6	kediaman-sunda-telaga	Kediaman Sunda Telaga	Sumedang	0.5538	0.3462	0.2398	0.3799	17	f	2026-11-09 17:50:22.304383+00
be96d31d-35ae-444d-a838-283ddf0f2e18	kediaman-sunda-telaga	Kediaman Sunda Telaga	Tasikmalaya	0.6923	0.2769	0.3596	0.443	8	f	2026-11-09 17:50:22.304383+00
5f15a003-938d-481c-9b06-ecc6db592d88	kediaman-sunda-telaga	Kediaman Sunda Telaga	Majalengka	0.5692	0.3721	0.2327	0.3914	14	f	2026-11-09 17:50:22.304383+00
e60a42b9-049c-4874-bb8b-53614f5ff284	kediaman-sunda-telaga	Kediaman Sunda Telaga	Pangandaran	0.7538	0.3115	0.3173	0.4609	4	t	2026-11-09 17:50:22.304383+00
23dfe340-8f05-46ea-9222-35acb34732ee	kediaman-sunda-telaga	Kediaman Sunda Telaga	Purwakarta	0.6462	0.3635	0.2539	0.4212	11	f	2026-11-09 17:50:22.304383+00
15161aea-8d1e-417d-a8e8-2cf201e09718	kediaman-sunda-telaga	Kediaman Sunda Telaga	Subang	0.5077	0.3894	0.2045	0.3672	20	f	2026-11-09 17:50:22.304383+00
3c915ea4-aede-4257-b56b-d2fe3041273f	kediaman-salju-pelangi	Kediaman Salju Pelangi	Kota Sukabumi	0.4385	0.3067	\N	0.3726	24	f	2026-11-09 17:50:22.304383+00
61a18af7-ac87-4bde-974c-82b745ffa536	kediaman-salju-pelangi	Kediaman Salju Pelangi	Bandung	0.4731	0.275	\N	0.374	23	f	2026-11-09 17:50:22.304383+00
7402f009-a3f4-4ef3-8cd8-3c723f7b15b7	kediaman-salju-pelangi	Kediaman Salju Pelangi	Bandung Barat	0.4038	0.2856	\N	0.3447	25	f	2026-11-09 17:50:22.304383+00
3ba4dc99-e8a5-4e3e-9274-fb57d9ff8232	kediaman-salju-pelangi	Kediaman Salju Pelangi	Bekasi	0.3231	0.5183	\N	0.4207	19	f	2026-11-09 17:50:22.304383+00
a9b77807-9858-463b-9305-942c550814a4	kediaman-salju-pelangi	Kediaman Salju Pelangi	Bogor	0.5885	0.4125	\N	0.5005	2	t	2026-11-09 17:50:22.304383+00
af4000e1-6d7e-4d27-af9e-d74ba229836f	kediaman-salju-pelangi	Kediaman Salju Pelangi	Ciamis	0.5308	0.4019	\N	0.4663	6	t	2026-11-09 17:50:22.304383+00
803d105e-c48a-455c-9dde-87912454021d	kediaman-salju-pelangi	Kediaman Salju Pelangi	Cianjur	0.5423	0.3173	\N	0.4298	15	f	2026-11-09 17:50:22.304383+00
18be5a41-cf23-4659-b64c-9807701c6c84	kediaman-salju-pelangi	Kediaman Salju Pelangi	Cirebon	0.3692	0.4971	\N	0.4332	14	f	2026-11-09 17:50:22.304383+00
5401e8e3-80fb-4780-9f98-3ebdc6cb0731	kediaman-salju-pelangi	Kediaman Salju Pelangi	Garut	0.4962	0.2962	\N	0.3962	22	f	2026-11-09 17:50:22.304383+00
fc0c426c-cfff-4dda-8637-ed6b08eb4fd4	kediaman-salju-pelangi	Kediaman Salju Pelangi	Indramayu	0.3	0.55	\N	0.425	18	f	2026-11-09 17:50:22.304383+00
33a70782-b5a6-4852-9b2f-6d046472bd9d	kediaman-salju-pelangi	Kediaman Salju Pelangi	Karawang	0.3115	0.5288	\N	0.4202	20	f	2026-11-09 17:50:22.304383+00
83561344-9494-47bd-ab5b-def2725c85c4	kediaman-salju-pelangi	Kediaman Salju Pelangi	Kota Bandung	0.3346	0.349	\N	0.3418	26	f	2026-11-09 17:50:22.304383+00
edf9f06e-9b2f-4034-9c7b-3c676b589c0d	kediaman-salju-pelangi	Kediaman Salju Pelangi	Kota Tasikmalaya	0.5769	0.3596	\N	0.4683	5	t	2026-11-09 17:50:22.304383+00
f4ae72d5-16f4-470a-89cc-644d55ebee0e	kediaman-salju-pelangi	Kediaman Salju Pelangi	Kota Banjar	0.45	0.4654	\N	0.4577	9	f	2026-11-09 17:50:22.304383+00
eac26760-6075-475e-94f4-ee6ccbe9dda8	kediaman-salju-pelangi	Kediaman Salju Pelangi	Kota Bekasi	0.3577	0.5394	\N	0.4486	10	f	2026-11-09 17:50:22.304383+00
180b4a92-d0da-4556-af03-ded7fbf1611c	kediaman-salju-pelangi	Kediaman Salju Pelangi	Kota Bogor	0.6	0.3913	\N	0.4957	3	t	2026-11-09 17:50:22.304383+00
a69a0650-d4a0-4154-a420-1bc8b05b652e	kediaman-salju-pelangi	Kediaman Salju Pelangi	Kota Cimahi	0.3462	0.3279	\N	0.337	27	f	2026-11-09 17:50:22.304383+00
935fb69a-58a3-4eb5-adfd-644df730af73	kediaman-salju-pelangi	Kediaman Salju Pelangi	Kota Cirebon	0.3923	0.4865	\N	0.4394	13	f	2026-11-09 17:50:22.304383+00
0ca1b1e1-f2d1-48a3-8f27-da36091f47c0	kediaman-salju-pelangi	Kediaman Salju Pelangi	Kota Depok	0.5077	0.5077	\N	0.5077	1	t	2026-11-09 17:50:22.304383+00
7f9b57cf-0632-41af-9b2a-e05f3aa3fd8f	kediaman-salju-pelangi	Kediaman Salju Pelangi	Kuningan	0.4615	0.4337	\N	0.4476	11	f	2026-11-09 17:50:22.304383+00
4f733b72-d139-49b4-9957-903aff3317a6	kediaman-salju-pelangi	Kediaman Salju Pelangi	Sukabumi	0.5538	0.3702	\N	0.462	8	f	2026-11-09 17:50:22.304383+00
802601e8-348c-4d6e-bb43-d7dc101dc565	kediaman-salju-pelangi	Kediaman Salju Pelangi	Sumedang	0.4154	0.4231	\N	0.4192	21	f	2026-11-09 17:50:22.304383+00
37154c16-d8c2-4f8e-aa9b-bffdaf012e4c	kediaman-salju-pelangi	Kediaman Salju Pelangi	Tasikmalaya	0.5192	0.3385	\N	0.4288	16	f	2026-11-09 17:50:22.304383+00
2fff6e1a-3563-4e08-b28a-d4205fe6b1b8	kediaman-salju-pelangi	Kediaman Salju Pelangi	Majalengka	0.4269	0.4548	\N	0.4409	12	f	2026-11-09 17:50:22.304383+00
83d4a5c0-73d3-4def-af30-0a8cc894d317	kediaman-salju-pelangi	Kediaman Salju Pelangi	Pangandaran	0.5654	0.3808	\N	0.4731	4	t	2026-11-09 17:50:22.304383+00
1abd59a2-7d8b-4fdf-a129-5fb5f893ff2e	kediaman-salju-pelangi	Kediaman Salju Pelangi	Purwakarta	0.4846	0.4442	\N	0.4644	7	t	2026-11-09 17:50:22.304383+00
91d61f53-4bea-4f1c-9fb7-0cbea3c8036f	kediaman-salju-pelangi	Kediaman Salju Pelangi	Subang	0.3808	0.476	\N	0.4284	17	f	2026-11-09 17:50:22.304383+00
9ec5e579-cbdf-43e1-92bf-2cd5752f97d2	griya-birch-harmoni	Griya Birch Harmoni	Kota Sukabumi	0.6212	0.3486	\N	0.4849	24	f	2026-11-09 17:50:22.304383+00
484b4244-ecb8-4d96-a66b-596da6819146	griya-birch-harmoni	Griya Birch Harmoni	Bandung	0.6702	0.3125	\N	0.4913	23	f	2026-11-09 17:50:22.304383+00
5cd7c1f1-506b-47f4-83c5-846f80bd81b8	griya-birch-harmoni	Griya Birch Harmoni	Bandung Barat	0.5721	0.3245	\N	0.4483	25	f	2026-11-09 17:50:22.304383+00
4d681c90-e0eb-47f8-ac38-2b023c7f5f9e	griya-birch-harmoni	Griya Birch Harmoni	Bekasi	0.4577	0.5889	\N	0.5233	20	f	2026-11-09 17:50:22.304383+00
0da903c4-0626-45fb-8894-a8e39faca19c	griya-birch-harmoni	Griya Birch Harmoni	Bogor	0.8337	0.4688	\N	0.6512	1	t	2026-11-09 17:50:22.304383+00
9ce07a38-5d8b-4385-93e6-db7b7dcc5746	griya-birch-harmoni	Griya Birch Harmoni	Ciamis	0.7519	0.4567	\N	0.6043	6	t	2026-11-09 17:50:22.304383+00
1383baec-abdd-49ac-a366-8c627946dfc8	griya-birch-harmoni	Griya Birch Harmoni	Cianjur	0.7683	0.3606	\N	0.5644	11	f	2026-11-09 17:50:22.304383+00
2211fbc7-6dac-4662-b59b-a6e5e88b34a3	griya-birch-harmoni	Griya Birch Harmoni	Cirebon	0.5231	0.5649	\N	0.544	16	f	2026-11-09 17:50:22.304383+00
d62eb1a2-22de-4749-8e45-ab48fe870425	griya-birch-harmoni	Griya Birch Harmoni	Garut	0.7029	0.3365	\N	0.5197	22	f	2026-11-09 17:50:22.304383+00
118458df-bb51-45fe-b988-f24f88ca63da	griya-birch-harmoni	Griya Birch Harmoni	Indramayu	0.425	0.625	\N	0.525	19	f	2026-11-09 17:50:22.304383+00
bc28fe18-c3c7-4d29-bff3-a83543b73543	griya-birch-harmoni	Griya Birch Harmoni	Karawang	0.4413	0.601	\N	0.5212	21	f	2026-11-09 17:50:22.304383+00
fe31eb90-4cb8-4d9a-b353-a2d446612d9b	griya-birch-harmoni	Griya Birch Harmoni	Kota Bandung	0.474	0.3966	\N	0.4353	26	f	2026-11-09 17:50:22.304383+00
9792ad11-59d4-43e8-97ed-9daa0bee9a03	griya-birch-harmoni	Griya Birch Harmoni	Kota Tasikmalaya	0.8173	0.4087	\N	0.613	5	t	2026-11-09 17:50:22.304383+00
a3094d2a-4e21-4390-8c2c-5ab9ff71368b	griya-birch-harmoni	Griya Birch Harmoni	Kota Banjar	0.6375	0.5288	\N	0.5832	9	f	2026-11-09 17:50:22.304383+00
f210ec09-513d-4da9-9d9b-acdd1ee47c84	griya-birch-harmoni	Griya Birch Harmoni	Kota Bekasi	0.5067	0.613	\N	0.5599	14	f	2026-11-09 17:50:22.304383+00
e3bb0ef4-fd88-4fa4-a6fc-2ce83d7f4a39	griya-birch-harmoni	Griya Birch Harmoni	Kota Bogor	0.85	0.4447	\N	0.6474	3	t	2026-11-09 17:50:22.304383+00
1c30daaa-54e5-4442-9091-31340347c763	griya-birch-harmoni	Griya Birch Harmoni	Kota Cimahi	0.4904	0.3726	\N	0.4315	27	f	2026-11-09 17:50:22.304383+00
06a9c1c4-4df0-45b3-b525-ba2958026318	griya-birch-harmoni	Griya Birch Harmoni	Kota Cirebon	0.5558	0.5529	\N	0.5543	15	f	2026-11-09 17:50:22.304383+00
a0a2a67d-cfcc-4ea5-b9e2-a86a5267ffab	griya-birch-harmoni	Griya Birch Harmoni	Kota Depok	0.7192	0.5769	\N	0.6481	2	t	2026-11-09 17:50:22.304383+00
c0450fc6-9ff2-4133-8510-d9a7c697b0d2	griya-birch-harmoni	Griya Birch Harmoni	Kuningan	0.6538	0.4928	\N	0.5733	10	f	2026-11-09 17:50:22.304383+00
be2b7730-2390-40c1-bc55-788c1ed652fe	griya-birch-harmoni	Griya Birch Harmoni	Sukabumi	0.7846	0.4207	\N	0.6026	7	t	2026-11-09 17:50:22.304383+00
30d89b46-f15b-4213-a385-1e5165460244	griya-birch-harmoni	Griya Birch Harmoni	Sumedang	0.5885	0.4808	\N	0.5346	18	f	2026-11-09 17:50:22.304383+00
4f8cd931-eb5c-41ee-9b78-55d4e3c85814	griya-birch-harmoni	Griya Birch Harmoni	Tasikmalaya	0.7356	0.3846	\N	0.5601	13	f	2026-11-09 17:50:22.304383+00
5db5a695-e700-45c4-809f-7d7d93cd8ed6	griya-birch-harmoni	Griya Birch Harmoni	Majalengka	0.6048	0.5168	\N	0.5608	12	f	2026-11-09 17:50:22.304383+00
cf96d9d5-cdef-4aa5-a643-311ed7dbeee0	griya-birch-harmoni	Griya Birch Harmoni	Pangandaran	0.801	0.4327	\N	0.6168	4	t	2026-11-09 17:50:22.304383+00
b093a64a-8f3e-43c8-9a22-7c339b6e0e39	griya-birch-harmoni	Griya Birch Harmoni	Purwakarta	0.6865	0.5048	\N	0.5957	8	f	2026-11-09 17:50:22.304383+00
df3d45d3-d34f-423d-a26d-b55024acf73d	griya-birch-harmoni	Griya Birch Harmoni	Subang	0.5394	0.5409	\N	0.5401	17	f	2026-11-09 17:50:22.304383+00
24a440b7-815b-4a4a-be62-531cb8169452	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Kota Sukabumi	\N	0.474	\N	0.474	24	f	2026-11-09 17:50:22.304383+00
1ca3e3a7-de48-4e8b-b868-af2682570a1b	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Bandung	\N	0.425	\N	0.425	27	f	2026-11-09 17:50:22.304383+00
514b9098-5b10-4c23-8169-897da14e21d0	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Bandung Barat	\N	0.4413	\N	0.4413	26	f	2026-11-09 17:50:22.304383+00
897ad99c-266d-45ff-9a91-9a70faa4d7ee	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Bekasi	\N	0.801	\N	0.801	4	t	2026-11-09 17:50:22.304383+00
d4d3f35a-0af9-4cf9-b81a-c174cff9d830	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Bogor	\N	0.6375	\N	0.6375	14	f	2026-11-09 17:50:22.304383+00
e1ed62c0-f90f-4e20-a287-7f79161d7d21	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Ciamis	\N	0.6212	\N	0.6212	15	f	2026-11-09 17:50:22.304383+00
d945314e-c43f-429f-b81d-19e5193c1863	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Cianjur	\N	0.4904	\N	0.4904	23	f	2026-11-09 17:50:22.304383+00
0f00991c-8187-431c-834a-1898582873a9	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Cirebon	\N	0.7683	\N	0.7683	6	t	2026-11-09 17:50:22.304383+00
b758835c-21ea-42be-9f98-a97d05b2c250	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Garut	\N	0.4577	\N	0.4577	25	f	2026-11-09 17:50:22.304383+00
f189f4e8-8a77-4efa-ac08-864d6443f330	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Indramayu	\N	0.85	\N	0.85	1	t	2026-11-09 17:50:22.304383+00
fe429456-2bfe-494c-944d-3a6f68d97c76	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Karawang	\N	0.8173	\N	0.8173	3	t	2026-11-09 17:50:22.304383+00
d61f906c-fb2e-46ba-9fe4-427cc802769f	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Kota Bandung	\N	0.5394	\N	0.5394	20	t	2026-11-09 17:50:22.304383+00
b7de9490-9d54-471b-b7af-c5d7ffa53e45	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Kota Tasikmalaya	\N	0.5558	\N	0.5558	19	f	2026-11-09 17:50:22.304383+00
6ecd746d-206b-4b53-8436-df8320f44f77	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Kota Banjar	\N	0.7192	\N	0.7192	9	f	2026-11-09 17:50:22.304383+00
969366f8-55cb-4ab0-b9bf-d031f2f9515e	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Kota Bekasi	\N	0.8337	\N	0.8337	2	t	2026-11-09 17:50:22.304383+00
592287c5-715c-4c2b-8a03-4cec28fa6cce	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Kota Bogor	\N	0.6048	\N	0.6048	16	f	2026-11-09 17:50:22.304383+00
7877dddf-fc25-42cb-872d-20cf27640691	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Kota Cimahi	\N	0.5067	\N	0.5067	22	t	2026-11-09 17:50:22.304383+00
dadc3cf9-f334-4f10-af46-ec7a6d723068	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Kota Cirebon	\N	0.7519	\N	0.7519	7	t	2026-11-09 17:50:22.304383+00
0efcd4bc-32b3-4278-af01-e762218779b7	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Kota Depok	\N	0.7846	\N	0.7846	5	t	2026-11-09 17:50:22.304383+00
7ea44348-4276-44ca-b623-1e832798ff6b	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Kuningan	\N	0.6702	\N	0.6702	12	f	2026-11-09 17:50:22.304383+00
37c8c229-5bc6-4d3f-9a70-6fbb08fd9496	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Sukabumi	\N	0.5721	\N	0.5721	18	f	2026-11-09 17:50:22.304383+00
1bdbad92-a70b-4462-8816-8dd0c56663fc	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Sumedang	\N	0.6538	\N	0.6538	13	t	2026-11-09 17:50:22.304383+00
c4be4749-7362-47b5-b583-31dd8c20d883	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Tasikmalaya	\N	0.5231	\N	0.5231	21	f	2026-11-09 17:50:22.304383+00
35b84fd7-77b2-4085-a1c4-afcaed081889	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Majalengka	\N	0.7029	\N	0.7029	10	t	2026-11-09 17:50:22.304383+00
935f5210-7bae-4142-afee-3d2482df8161	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Pangandaran	\N	0.5885	\N	0.5885	17	f	2026-11-09 17:50:22.304383+00
43635501-dd23-49ed-b102-a3c66ae974b8	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Purwakarta	\N	0.6865	\N	0.6865	11	f	2026-11-09 17:50:22.304383+00
1dc77487-fd0a-4ddb-b9c4-b354e985f5b6	kediaman-ekspos-fajar	Kediaman Ekspos Fajar	Subang	\N	0.7356	\N	0.7356	8	t	2026-11-09 17:50:22.304383+00
971cc66d-a054-4008-a129-58d28f235d09	griya-gudang-dahlia	Griya Gudang Dahlia	Kota Sukabumi	0.4385	0.2231	\N	0.3308	24	f	2026-11-09 17:50:22.304383+00
94babddd-c541-4196-b03f-2179abdce435	griya-gudang-dahlia	Griya Gudang Dahlia	Bandung	0.4731	0.2	\N	0.3365	23	f	2026-11-09 17:50:22.304383+00
beee6634-9c52-4459-b7a5-7ed69b926b4a	griya-gudang-dahlia	Griya Gudang Dahlia	Bandung Barat	0.4038	0.2077	\N	0.3058	25	f	2026-11-09 17:50:22.304383+00
71c87e94-7ec6-4c23-b15c-cd47c1c58636	griya-gudang-dahlia	Griya Gudang Dahlia	Bekasi	0.3231	0.3769	\N	0.35	20	f	2026-11-09 17:50:22.304383+00
81b391c8-3041-42e5-a224-f8c21c66b522	griya-gudang-dahlia	Griya Gudang Dahlia	Bogor	0.5885	0.3	\N	0.4442	1	t	2026-11-09 17:50:22.304383+00
5a873824-5c99-4300-9ddc-589f12d6d49d	griya-gudang-dahlia	Griya Gudang Dahlia	Ciamis	0.5308	0.2923	\N	0.4115	6	t	2026-11-09 17:50:22.304383+00
756e45d8-a03c-4ae5-b5c5-e5f0d684db0b	griya-gudang-dahlia	Griya Gudang Dahlia	Cianjur	0.5423	0.2308	\N	0.3865	11	f	2026-11-09 17:50:22.304383+00
db2e60cd-871b-4a44-8914-d494722bf9b1	griya-gudang-dahlia	Griya Gudang Dahlia	Cirebon	0.3692	0.3615	\N	0.3654	16	f	2026-11-09 17:50:22.304383+00
16e26d89-d678-4c9e-9551-f9e88a7d6f2b	griya-gudang-dahlia	Griya Gudang Dahlia	Garut	0.4962	0.2154	\N	0.3558	19	f	2026-11-09 17:50:22.304383+00
6bd67449-7aef-4cbf-9d74-cc74e301d49b	griya-gudang-dahlia	Griya Gudang Dahlia	Indramayu	0.3	0.4	\N	0.35	20	f	2026-11-09 17:50:22.304383+00
5d3a345b-183b-4419-95c6-d0c7c58317fd	griya-gudang-dahlia	Griya Gudang Dahlia	Karawang	0.3115	0.3846	\N	0.3481	22	f	2026-11-09 17:50:22.304383+00
6c8b7f05-b45c-4ae9-a5b1-5f093ccaacee	griya-gudang-dahlia	Griya Gudang Dahlia	Kota Bandung	0.3346	0.2538	\N	0.2942	26	f	2026-11-09 17:50:22.304383+00
6755fc3f-97d5-4de4-a78c-a7e8fd34d67a	griya-gudang-dahlia	Griya Gudang Dahlia	Kota Tasikmalaya	0.5769	0.2615	\N	0.4192	5	t	2026-11-09 17:50:22.304383+00
a21da2d2-a4e1-45be-80a4-40b14f4aa23f	griya-gudang-dahlia	Griya Gudang Dahlia	Kota Banjar	0.45	0.3385	\N	0.3942	9	f	2026-11-09 17:50:22.304383+00
4b946f5f-fc7a-4dc7-a910-b63be519cf77	griya-gudang-dahlia	Griya Gudang Dahlia	Kota Bekasi	0.3577	0.3923	\N	0.375	14	f	2026-11-09 17:50:22.304383+00
29485f17-23c1-4fe9-bfaf-58795500fd6f	griya-gudang-dahlia	Griya Gudang Dahlia	Kota Bogor	0.6	0.2846	\N	0.4423	2	t	2026-11-09 17:50:22.304383+00
b00ac4f7-7ce6-427f-a404-1f782ec77c94	griya-gudang-dahlia	Griya Gudang Dahlia	Kota Cimahi	0.3462	0.2385	\N	0.2923	27	f	2026-11-09 17:50:22.304383+00
c1ca8741-4ebf-4d8a-9702-69902dc4e4c9	griya-gudang-dahlia	Griya Gudang Dahlia	Kota Cirebon	0.3923	0.3538	\N	0.3731	15	f	2026-11-09 17:50:22.304383+00
e3a1d882-0775-4873-90ec-27ed9357dbb1	griya-gudang-dahlia	Griya Gudang Dahlia	Kota Depok	0.5077	0.3692	\N	0.4385	3	t	2026-11-09 17:50:22.304383+00
879d7633-7123-4a6f-8580-8e939a41d2fd	griya-gudang-dahlia	Griya Gudang Dahlia	Kuningan	0.4615	0.3154	\N	0.3885	10	f	2026-11-09 17:50:22.304383+00
765bd27c-e768-41e7-a6e9-b165498ec361	griya-gudang-dahlia	Griya Gudang Dahlia	Sukabumi	0.5538	0.2692	\N	0.4115	6	t	2026-11-09 17:50:22.304383+00
1df686df-66dc-4fea-ad50-248d626b489f	griya-gudang-dahlia	Griya Gudang Dahlia	Sumedang	0.4154	0.3077	\N	0.3615	18	f	2026-11-09 17:50:22.304383+00
8e946d9f-5fc9-4105-9bf8-3b9c1cfbfb08	griya-gudang-dahlia	Griya Gudang Dahlia	Tasikmalaya	0.5192	0.2462	\N	0.3827	12	f	2026-11-09 17:50:22.304383+00
c90333a2-9f6c-4d9b-9bfb-9518f3d63614	griya-gudang-dahlia	Griya Gudang Dahlia	Majalengka	0.4269	0.3308	\N	0.3788	13	f	2026-11-09 17:50:22.304383+00
397afea4-9abb-4431-9936-534090d452a4	griya-gudang-dahlia	Griya Gudang Dahlia	Pangandaran	0.5654	0.2769	\N	0.4212	4	t	2026-11-09 17:50:22.304383+00
15b58c10-1604-41c5-8a85-cb7faedd60ba	griya-gudang-dahlia	Griya Gudang Dahlia	Purwakarta	0.4846	0.3231	\N	0.4038	8	f	2026-11-09 17:50:22.304383+00
7a5e4d2a-e0a1-4185-9558-4c15b76a0dca	griya-gudang-dahlia	Griya Gudang Dahlia	Subang	0.3808	0.3462	\N	0.3635	17	f	2026-11-09 17:50:22.304383+00
2f56b5d1-4b3a-4fa1-82d6-6e540f5f43fc	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Kota Sukabumi	0.6212	0.3486	\N	0.4849	24	f	2026-11-09 17:50:22.304383+00
d05214a9-787c-45a6-81ae-2856e49906cb	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Bandung	0.6702	0.3125	\N	0.4913	23	f	2026-11-09 17:50:22.304383+00
d92170c8-facf-40b5-962f-13fc5e8bffca	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Bandung Barat	0.5721	0.3245	\N	0.4483	25	f	2026-11-09 17:50:22.304383+00
a9c81cfa-8fbc-47c8-b985-0c6e5dc19a5b	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Bekasi	0.4577	0.5889	\N	0.5233	20	f	2026-11-09 17:50:22.304383+00
c6a8c5bc-c4a8-4e9e-9915-1ad6a25e6790	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Bogor	0.8337	0.4688	\N	0.6512	1	t	2026-11-09 17:50:22.304383+00
16c0852f-fc25-4d76-a5c8-4c7b44c619b3	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Ciamis	0.7519	0.4567	\N	0.6043	6	t	2026-11-09 17:50:22.304383+00
780419b8-db8e-49e5-8419-6ba220f3fcb1	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Cianjur	0.7683	0.3606	\N	0.5644	11	f	2026-11-09 17:50:22.304383+00
bec859e7-2058-433c-a3cf-3a5e37efbf5e	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Cirebon	0.5231	0.5649	\N	0.544	16	f	2026-11-09 17:50:22.304383+00
70d26d5a-7f09-42ae-b55a-015e2edbf56b	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Garut	0.7029	0.3365	\N	0.5197	22	f	2026-11-09 17:50:22.304383+00
7b99e119-1a46-49ea-87e2-1bae177423ec	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Indramayu	0.425	0.625	\N	0.525	19	f	2026-11-09 17:50:22.304383+00
0c67c6a5-b0eb-4b9f-ad09-dffcb9eb6569	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Karawang	0.4413	0.601	\N	0.5212	21	f	2026-11-09 17:50:22.304383+00
568b4390-ddf0-4dc0-89f7-a56516c42cd0	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Kota Bandung	0.474	0.3966	\N	0.4353	26	f	2026-11-09 17:50:22.304383+00
9e6aaa87-bcc6-4a32-ba43-f6ca01bcf477	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Kota Tasikmalaya	0.8173	0.4087	\N	0.613	5	t	2026-11-09 17:50:22.304383+00
4f89f806-c342-4719-8d60-d974c9c57eb0	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Kota Banjar	0.6375	0.5288	\N	0.5832	9	f	2026-11-09 17:50:22.304383+00
b38ac641-c66b-4a21-b0fb-7cbf3ee246c2	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Kota Bekasi	0.5067	0.613	\N	0.5599	14	f	2026-11-09 17:50:22.304383+00
b6062ea4-b6cf-4f9a-adce-c087ad3a0743	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Kota Bogor	0.85	0.4447	\N	0.6474	3	t	2026-11-09 17:50:22.304383+00
1d713641-e59a-4189-b492-b65d84bc583b	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Kota Cimahi	0.4904	0.3726	\N	0.4315	27	f	2026-11-09 17:50:22.304383+00
d6dbba60-70a2-4d06-9d99-93ccfa11ef6a	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Kota Cirebon	0.5558	0.5529	\N	0.5543	15	f	2026-11-09 17:50:22.304383+00
b1c6a961-c73a-4b5e-85c2-ca58ccf0fcae	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Kota Depok	0.7192	0.5769	\N	0.6481	2	t	2026-11-09 17:50:22.304383+00
6fb7c4c1-c498-4346-9b48-8c34f2ab263a	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Kuningan	0.6538	0.4928	\N	0.5733	10	f	2026-11-09 17:50:22.304383+00
4e5e4dfa-1ce9-4155-b74b-6e806111f4d2	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Sukabumi	0.7846	0.4207	\N	0.6026	7	t	2026-11-09 17:50:22.304383+00
5321711b-4b64-4b68-9b65-5f6b39f02e03	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Sumedang	0.5885	0.4808	\N	0.5346	18	f	2026-11-09 17:50:22.304383+00
fc706675-61e1-44f7-ae3b-c0a210d69373	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Tasikmalaya	0.7356	0.3846	\N	0.5601	13	f	2026-11-09 17:50:22.304383+00
8a747571-a143-4d7f-8017-381f80cbf61f	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Majalengka	0.6048	0.5168	\N	0.5608	12	f	2026-11-09 17:50:22.304383+00
a61314e9-9225-4d4d-ba48-42c9a9386020	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Pangandaran	0.801	0.4327	\N	0.6168	4	t	2026-11-09 17:50:22.304383+00
a3b55588-2c5b-4a0e-9e5d-e9cfc463db83	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Purwakarta	0.6865	0.5048	\N	0.5957	8	f	2026-11-09 17:50:22.304383+00
de181e28-c147-4c0e-8f85-cb34dff995ca	kediaman-senyap-kamboja	Kediaman Senyap Kamboja	Subang	0.5394	0.5409	\N	0.5401	17	f	2026-11-09 17:50:22.304383+00
c40a3d0d-3b97-4eee-b16a-42e1f00303f2	griya-seimbang-taman	Griya Seimbang Taman	Kota Sukabumi	0.5663	0.1394	0.2894	0.3317	15	f	2026-11-09 17:50:22.304383+00
fbde4802-0490-48de-a363-0adc1cd98f07	griya-seimbang-taman	Griya Seimbang Taman	Bandung	0.6111	0.125	0.2962	0.3441	14	f	2026-11-09 17:50:22.304383+00
3d44c7cb-c736-4107-8f9e-694f6a055048	griya-seimbang-taman	Griya Seimbang Taman	Bandung Barat	0.5216	0.1298	0.2827	0.3114	18	f	2026-11-09 17:50:22.304383+00
91f19b35-d5cf-479d-8f2e-1596cd511f2a	griya-seimbang-taman	Griya Seimbang Taman	Bekasi	0.4173	0.2356	0.2087	0.2872	24	f	2026-11-09 17:50:22.304383+00
b6363eb1-1f80-49c6-a8aa-2d4d29c23bf1	griya-seimbang-taman	Griya Seimbang Taman	Bogor	0.7601	0.1875	0.2558	0.4011	4	t	2026-11-09 17:50:22.304383+00
05fc6989-b131-4fa1-b331-ffa3af1f5e79	griya-seimbang-taman	Griya Seimbang Taman	Ciamis	0.6856	0.1827	0.3365	0.4016	3	t	2026-11-09 17:50:22.304383+00
70944c8d-5411-403d-b2a8-2f7b1c1058fc	griya-seimbang-taman	Griya Seimbang Taman	Cianjur	0.7005	0.1442	0.3096	0.3848	8	f	2026-11-09 17:50:22.304383+00
d214b13a-8c75-456c-8b6d-98bf7ab6d4e6	griya-seimbang-taman	Griya Seimbang Taman	Cirebon	0.4769	0.226	0.1885	0.2971	22	f	2026-11-09 17:50:22.304383+00
d348bb54-fe8b-45a3-8672-3f6bcf8bd97d	griya-seimbang-taman	Griya Seimbang Taman	Garut	0.6409	0.1346	0.3231	0.3662	11	f	2026-11-09 17:50:22.304383+00
73e76e9f-2dde-47bd-aa82-2005218736ae	griya-seimbang-taman	Griya Seimbang Taman	Indramayu	0.3875	0.25	0.175	0.2708	27	f	2026-11-09 17:50:22.304383+00
285d2c51-1ee9-4ecb-8fbd-f2aea236442f	griya-seimbang-taman	Griya Seimbang Taman	Karawang	0.4024	0.2404	0.2019	0.2816	26	f	2026-11-09 17:50:22.304383+00
d4db0a59-99e6-4b63-9496-eaf87273c4c0	griya-seimbang-taman	Griya Seimbang Taman	Kota Bandung	0.4322	0.1587	0.2625	0.2845	25	f	2026-11-09 17:50:22.304383+00
0afb3b52-4247-4d23-ab0a-68b5f27275aa	griya-seimbang-taman	Griya Seimbang Taman	Kota Tasikmalaya	0.7452	0.1635	0.35	0.4196	1	t	2026-11-09 17:50:22.304383+00
a9e57dc3-a3c5-435f-beab-5186993ccb53	griya-seimbang-taman	Griya Seimbang Taman	Kota Banjar	0.5812	0.2115	0.3298	0.3742	9	f	2026-11-09 17:50:22.304383+00
8f92858b-c053-401f-9b95-506b630e5544	griya-seimbang-taman	Griya Seimbang Taman	Kota Bekasi	0.462	0.2452	0.2154	0.3075	19	f	2026-11-09 17:50:22.304383+00
a2adac7b-3c28-4959-99cf-b0887d429b06	griya-seimbang-taman	Griya Seimbang Taman	Kota Bogor	0.775	0.1779	0.249	0.4006	5	t	2026-11-09 17:50:22.304383+00
5d9711e5-e7d6-4542-b0cd-79de8a5fa036	griya-seimbang-taman	Griya Seimbang Taman	Kota Cimahi	0.4471	0.149	0.2692	0.2885	23	f	2026-11-09 17:50:22.304383+00
3a20b007-8701-42e2-b36e-82d0fe4f2250	griya-seimbang-taman	Griya Seimbang Taman	Kota Cirebon	0.5067	0.2212	0.1817	0.3032	20	f	2026-11-09 17:50:22.304383+00
96de4e73-4fc5-4e54-a96b-cfff2cc7bb73	griya-seimbang-taman	Griya Seimbang Taman	Kota Depok	0.6558	0.2308	0.2356	0.374	10	f	2026-11-09 17:50:22.304383+00
7a055185-f6fb-49e7-a370-e37787f2ab74	griya-seimbang-taman	Griya Seimbang Taman	Kuningan	0.5962	0.1971	0.276	0.3564	13	f	2026-11-09 17:50:22.304383+00
e16c1ed8-6973-4436-9764-9758bed1ad66	griya-seimbang-taman	Griya Seimbang Taman	Sukabumi	0.7154	0.1683	0.3163	0.4	6	t	2026-11-09 17:50:22.304383+00
36aa4682-c97b-4b01-a2ee-8d9c0a9202ed	griya-seimbang-taman	Griya Seimbang Taman	Sumedang	0.5365	0.1923	0.2288	0.3192	17	f	2026-11-09 17:50:22.304383+00
331897ae-ee93-4df9-9c05-160bb0785669	griya-seimbang-taman	Griya Seimbang Taman	Tasikmalaya	0.6707	0.1538	0.3433	0.3893	7	t	2026-11-09 17:50:22.304383+00
0c4f9eff-c7dc-42a3-b475-15d9c54ecbee	griya-seimbang-taman	Griya Seimbang Taman	Majalengka	0.5514	0.2067	0.2221	0.3268	16	f	2026-11-09 17:50:22.304383+00
1d3e8176-6d09-4d20-b552-d24c513b2be3	griya-seimbang-taman	Griya Seimbang Taman	Pangandaran	0.7303	0.1731	0.3029	0.4021	2	t	2026-11-09 17:50:22.304383+00
8d5d425e-26d6-4fef-bfa0-0fcf80683eaf	griya-seimbang-taman	Griya Seimbang Taman	Purwakarta	0.626	0.2019	0.2423	0.3567	12	f	2026-11-09 17:50:22.304383+00
765fb09f-cee4-4061-bff7-779b446c570f	griya-seimbang-taman	Griya Seimbang Taman	Subang	0.4918	0.2163	0.1952	0.3011	21	f	2026-11-09 17:50:22.304383+00
6d00e58f-51bf-4a70-8fb6-b9d3e018dde7	griya-bayu-lavender	Griya Bayu Lavender	Kota Sukabumi	0.5663	0.1394	0.0827	0.2628	17	f	2026-11-09 17:50:22.304383+00
59df9455-d049-4005-9194-7ce12ab908a3	griya-bayu-lavender	Griya Bayu Lavender	Bandung	0.6111	0.125	0.0846	0.2736	15	f	2026-11-09 17:50:22.304383+00
377801b8-0b2e-4d1c-a181-4370178a9695	griya-bayu-lavender	Griya Bayu Lavender	Bandung Barat	0.5216	0.1298	0.0808	0.2441	22	f	2026-11-09 17:50:22.304383+00
0c9516a8-41ec-4f5e-af0e-b2242050c69b	griya-bayu-lavender	Griya Bayu Lavender	Bekasi	0.4173	0.2356	0.0596	0.2375	23	f	2026-11-09 17:50:22.304383+00
2c6eb1b7-9601-42c7-a448-2af225052379	griya-bayu-lavender	Griya Bayu Lavender	Bogor	0.7601	0.1875	0.0731	0.3402	2	t	2026-11-09 17:50:22.304383+00
a930a8e6-9db5-49e2-ab35-e9577400df3c	griya-bayu-lavender	Griya Bayu Lavender	Ciamis	0.6856	0.1827	0.0962	0.3215	6	t	2026-11-09 17:50:22.304383+00
b43b30f5-350b-4cd8-95dd-8bb905cc19f7	griya-bayu-lavender	Griya Bayu Lavender	Cianjur	0.7005	0.1442	0.0885	0.3111	8	f	2026-11-09 17:50:22.304383+00
179d0a6f-ea63-4a7f-a469-5c05028c176a	griya-bayu-lavender	Griya Bayu Lavender	Cirebon	0.4769	0.226	0.0538	0.2522	21	f	2026-11-09 17:50:22.304383+00
9e6a30d5-e2c9-452a-b610-76951b5f4a0d	griya-bayu-lavender	Griya Bayu Lavender	Garut	0.6409	0.1346	0.0923	0.2893	13	f	2026-11-09 17:50:22.304383+00
4ac55818-089c-4a77-92f7-0c764e0f18ef	griya-bayu-lavender	Griya Bayu Lavender	Indramayu	0.3875	0.25	0.05	0.2292	25	f	2026-11-09 17:50:22.304383+00
9defe455-d554-4e50-8b0b-1b52217c49cf	griya-bayu-lavender	Griya Bayu Lavender	Karawang	0.4024	0.2404	0.0577	0.2335	24	f	2026-11-09 17:50:22.304383+00
a0402b34-eff2-4b76-aa0e-83c18e3b28ac	griya-bayu-lavender	Griya Bayu Lavender	Kota Bandung	0.4322	0.1587	0.075	0.222	27	f	2026-11-09 17:50:22.304383+00
9a8196d7-339c-4940-92be-3c89ed39b1f1	griya-bayu-lavender	Griya Bayu Lavender	Kota Tasikmalaya	0.7452	0.1635	0.1	0.3362	3	t	2026-11-09 17:50:22.304383+00
39360531-0d7a-42dd-81fb-768da4aaa5c2	griya-bayu-lavender	Griya Bayu Lavender	Kota Banjar	0.5812	0.2115	0.0942	0.2957	11	f	2026-11-09 17:50:22.304383+00
76c357c6-9792-4bd2-bb30-f4acd17e1cab	griya-bayu-lavender	Griya Bayu Lavender	Kota Bekasi	0.462	0.2452	0.0615	0.2563	19	f	2026-11-09 17:50:22.304383+00
0435d84b-fe28-4758-9fe7-f5b99014a3ba	griya-bayu-lavender	Griya Bayu Lavender	Kota Bogor	0.775	0.1779	0.0712	0.3413	1	t	2026-11-09 17:50:22.304383+00
e4b20fa5-a181-448e-af27-4f8729a17faf	griya-bayu-lavender	Griya Bayu Lavender	Kota Cimahi	0.4471	0.149	0.0769	0.2244	26	f	2026-11-09 17:50:22.304383+00
86efd4ef-4b27-409f-a2b0-1f212fe8c321	griya-bayu-lavender	Griya Bayu Lavender	Kota Cirebon	0.5067	0.2212	0.0519	0.2599	18	f	2026-11-09 17:50:22.304383+00
ff524e71-5134-403a-8bd4-e2175b68a345	griya-bayu-lavender	Griya Bayu Lavender	Kota Depok	0.6558	0.2308	0.0673	0.3179	7	t	2026-11-09 17:50:22.304383+00
18ed7640-0983-4be2-80b0-1f84d55ccda6	griya-bayu-lavender	Griya Bayu Lavender	Kuningan	0.5962	0.1971	0.0788	0.2907	12	f	2026-11-09 17:50:22.304383+00
e0c3fe45-f2e3-49b8-8679-d94b2cd7e7f2	griya-bayu-lavender	Griya Bayu Lavender	Sukabumi	0.7154	0.1683	0.0904	0.3247	5	t	2026-11-09 17:50:22.304383+00
185b7339-cbd0-401b-b347-fe08842efebb	griya-bayu-lavender	Griya Bayu Lavender	Sumedang	0.5365	0.1923	0.0654	0.2647	16	f	2026-11-09 17:50:22.304383+00
94e7ccab-48ff-4f15-9b63-a031645ec649	griya-bayu-lavender	Griya Bayu Lavender	Tasikmalaya	0.6707	0.1538	0.0981	0.3075	9	f	2026-11-09 17:50:22.304383+00
9636d078-7188-4e98-9ee9-6e791f03fb56	griya-bayu-lavender	Griya Bayu Lavender	Majalengka	0.5514	0.2067	0.0635	0.2739	14	f	2026-11-09 17:50:22.304383+00
eca3635d-bf6f-489a-9efa-0e304de7483b	griya-bayu-lavender	Griya Bayu Lavender	Pangandaran	0.7303	0.1731	0.0865	0.33	4	t	2026-11-09 17:50:22.304383+00
c88b63f3-a84d-40af-9b7b-28e296855bf7	griya-bayu-lavender	Griya Bayu Lavender	Purwakarta	0.626	0.2019	0.0692	0.299	10	f	2026-11-09 17:50:22.304383+00
a5951a1c-5669-409d-bb70-cac061ef27e2	griya-bayu-lavender	Griya Bayu Lavender	Subang	0.4918	0.2163	0.0558	0.2546	20	f	2026-11-09 17:50:22.304383+00
38f76d68-645d-468f-9609-817d53cbe1d5	griya-embun-kirana	Griya Embun Kirana	Kota Sukabumi	0.5298	0.251	0.4548	0.4119	16	f	2026-11-09 17:50:22.304383+00
999ab222-b5d3-49c8-a4c6-9855b7d0c856	griya-embun-kirana	Griya Embun Kirana	Bandung	0.5716	0.225	0.4654	0.4207	14	f	2026-11-09 17:50:22.304383+00
d32295b4-3075-4419-8730-7d88c6cae7ae	griya-embun-kirana	Griya Embun Kirana	Bandung Barat	0.488	0.2337	0.4442	0.3886	19	f	2026-11-09 17:50:22.304383+00
40ad160e-ec6c-4f6f-b69a-0407eb7ca0e0	griya-embun-kirana	Griya Embun Kirana	Bekasi	0.3904	0.424	0.3279	0.3808	23	f	2026-11-09 17:50:22.304383+00
e090cfd6-9def-4d67-8689-394fa82390a6	griya-embun-kirana	Griya Embun Kirana	Bogor	0.7111	0.3375	0.4019	0.4835	5	t	2026-11-09 17:50:22.304383+00
838e66d8-9ac5-453d-bea0-204666a01789	griya-embun-kirana	Griya Embun Kirana	Ciamis	0.6413	0.3288	0.5288	0.4997	2	t	2026-11-09 17:50:22.304383+00
c01453d7-972e-4dcb-b386-6e1ebac08948	griya-embun-kirana	Griya Embun Kirana	Cianjur	0.6553	0.2596	0.4865	0.4671	9	f	2026-11-09 17:50:22.304383+00
54e61f78-707e-4239-810d-b1369e65da9d	griya-embun-kirana	Griya Embun Kirana	Cirebon	0.4462	0.4067	0.2962	0.383	22	f	2026-11-09 17:50:22.304383+00
04622e2d-f617-49c4-a88e-f08841d951be	griya-embun-kirana	Griya Embun Kirana	Garut	0.5995	0.2423	0.5077	0.4498	11	f	2026-11-09 17:50:22.304383+00
f494e288-1e8d-417c-80dc-66b7d12f5951	griya-embun-kirana	Griya Embun Kirana	Indramayu	0.3625	0.45	0.275	0.3625	27	f	2026-11-09 17:50:22.304383+00
e3782fd6-a69d-4686-9723-d6e57b385988	griya-embun-kirana	Griya Embun Kirana	Karawang	0.3764	0.4327	0.3173	0.3755	24	f	2026-11-09 17:50:22.304383+00
2c702486-4823-42b8-85a5-ec49e2cea3b4	griya-embun-kirana	Griya Embun Kirana	Kota Bandung	0.4043	0.2856	0.4125	0.3675	26	f	2026-11-09 17:50:22.304383+00
57eb6ef0-7d99-4bf2-90a0-a794d4b3aae3	griya-embun-kirana	Griya Embun Kirana	Kota Tasikmalaya	0.6971	0.2942	0.55	0.5138	1	t	2026-11-09 17:50:22.304383+00
58b110a6-116c-479c-bffb-0ab233c5fc4c	griya-embun-kirana	Griya Embun Kirana	Kota Banjar	0.5438	0.3808	0.5183	0.4809	7	t	2026-11-09 17:50:22.304383+00
0a8328a0-4078-4c22-85cd-2f6aae04df0f	griya-embun-kirana	Griya Embun Kirana	Kota Bekasi	0.4322	0.4413	0.3385	0.404	17	f	2026-11-09 17:50:22.304383+00
93968bc9-d0bd-49ba-9849-2312b0efb29c	griya-embun-kirana	Griya Embun Kirana	Kota Bogor	0.725	0.3202	0.3913	0.4788	8	f	2026-11-09 17:50:22.304383+00
a249789c-c71b-4208-9675-f33ffb4fa6be	griya-embun-kirana	Griya Embun Kirana	Kota Cimahi	0.4183	0.2683	0.4231	0.3699	25	f	2026-11-09 17:50:22.304383+00
206e913d-eb81-471f-a2a3-f20a949a6f3e	griya-embun-kirana	Griya Embun Kirana	Kota Cirebon	0.474	0.3981	0.2856	0.3859	20	f	2026-11-09 17:50:22.304383+00
8793c661-cfcd-4b5f-af58-3f622806a50c	griya-embun-kirana	Griya Embun Kirana	Kota Depok	0.6135	0.4154	0.3702	0.4663	10	f	2026-11-09 17:50:22.304383+00
c7cad385-d8c8-44a2-9815-130e01c42b82	griya-embun-kirana	Griya Embun Kirana	Kuningan	0.5577	0.3548	0.4337	0.4487	12	f	2026-11-09 17:50:22.304383+00
2d92ac74-df1d-4d2b-841d-81c1aa2f4ad8	griya-embun-kirana	Griya Embun Kirana	Sukabumi	0.6692	0.3029	0.4971	0.4897	4	t	2026-11-09 17:50:22.304383+00
2bb53458-4cb8-4e79-a58c-086758d5ab62	griya-embun-kirana	Griya Embun Kirana	Sumedang	0.5019	0.3462	0.3596	0.4026	18	f	2026-11-09 17:50:22.304383+00
fc168614-9a20-422d-98bc-ad616cc62e9f	griya-embun-kirana	Griya Embun Kirana	Tasikmalaya	0.6274	0.2769	0.5394	0.4812	6	t	2026-11-09 17:50:22.304383+00
fdd02897-2cec-4196-a0d9-fbe308cbdfd8	griya-embun-kirana	Griya Embun Kirana	Majalengka	0.5159	0.3721	0.349	0.4123	15	f	2026-11-09 17:50:22.304383+00
99e1f761-7a5f-44cd-9784-d7816528015f	griya-embun-kirana	Griya Embun Kirana	Pangandaran	0.6832	0.3115	0.476	0.4902	3	t	2026-11-09 17:50:22.304383+00
26cfa467-d970-4fad-9f27-ec82fe870b94	griya-embun-kirana	Griya Embun Kirana	Purwakarta	0.5856	0.3635	0.3808	0.4433	13	f	2026-11-09 17:50:22.304383+00
357d191d-4c65-44aa-b697-8ac859a5bf3e	griya-embun-kirana	Griya Embun Kirana	Subang	0.4601	0.3894	0.3067	0.3854	21	f	2026-11-09 17:50:22.304383+00
33b8f027-1b3a-4d5c-bcd1-aea9a6a54c10	kediaman-saung-taman	Kediaman Saung Taman	Kota Sukabumi	0.5298	0.3625	0.4548	0.449	18	f	2026-11-09 17:50:22.304383+00
743e3d60-dd0d-4d8e-88de-d63da6983562	kediaman-saung-taman	Kediaman Saung Taman	Bandung	0.5716	0.325	0.4654	0.454	16	f	2026-11-09 17:50:22.304383+00
3e714aac-f893-4b29-b5f8-15526249789b	kediaman-saung-taman	Kediaman Saung Taman	Bandung Barat	0.488	0.3375	0.4442	0.4232	25	f	2026-11-09 17:50:22.304383+00
e843688a-a851-491b-925a-cab57298e215	kediaman-saung-taman	Kediaman Saung Taman	Bekasi	0.3904	0.6125	0.3279	0.4436	20	f	2026-11-09 17:50:22.304383+00
465d9ca6-8e20-4175-878e-1f8afe9fd990	kediaman-saung-taman	Kediaman Saung Taman	Bogor	0.7111	0.4875	0.4019	0.5335	6	t	2026-11-09 17:50:22.304383+00
ad0ca711-c1cb-44cd-9194-9febf312f016	kediaman-saung-taman	Kediaman Saung Taman	Ciamis	0.6413	0.475	0.5288	0.5484	2	t	2026-11-09 17:50:22.304383+00
019009b3-8820-43ad-82c2-4651cadc2a55	kediaman-saung-taman	Kediaman Saung Taman	Cianjur	0.6553	0.375	0.4865	0.5056	10	f	2026-11-09 17:50:22.304383+00
2fed6f9b-43f2-4b62-a9ce-a5e8a3a19f3c	kediaman-saung-taman	Kediaman Saung Taman	Cirebon	0.4462	0.5875	0.2962	0.4433	21	f	2026-11-09 17:50:22.304383+00
41ac6707-9d35-4c42-addf-62ccb8f458ff	kediaman-saung-taman	Kediaman Saung Taman	Garut	0.5995	0.35	0.5077	0.4857	13	f	2026-11-09 17:50:22.304383+00
8774181e-e672-4904-b672-0ba3c55bdde4	kediaman-saung-taman	Kediaman Saung Taman	Indramayu	0.3625	0.65	0.275	0.4292	24	f	2026-11-09 17:50:22.304383+00
4a3bdbb8-a884-4dbb-bb4a-b58f388cd612	kediaman-saung-taman	Kediaman Saung Taman	Karawang	0.3764	0.625	0.3173	0.4396	23	f	2026-11-09 17:50:22.304383+00
d9f703be-6ec3-4198-bf89-bbd7d864b764	kediaman-saung-taman	Kediaman Saung Taman	Kota Bandung	0.4043	0.4125	0.4125	0.4098	26	f	2026-11-09 17:50:22.304383+00
9e2fef7c-6322-4878-bfaa-f1fede4854b5	kediaman-saung-taman	Kediaman Saung Taman	Kota Tasikmalaya	0.6971	0.425	0.55	0.5574	1	t	2026-11-09 17:50:22.304383+00
154f35ba-be58-467b-ab90-3f6e607ea68a	kediaman-saung-taman	Kediaman Saung Taman	Kota Banjar	0.5438	0.55	0.5183	0.5373	3	t	2026-11-09 17:50:22.304383+00
897ebedc-de98-4dbd-836c-ec5ff14a5337	kediaman-saung-taman	Kediaman Saung Taman	Kota Bekasi	0.4322	0.6375	0.3385	0.4694	14	f	2026-11-09 17:50:22.304383+00
5436cf3c-aee9-4cba-8bc0-4c65d71bcf13	kediaman-saung-taman	Kediaman Saung Taman	Kota Bogor	0.725	0.4625	0.3913	0.5263	8	f	2026-11-09 17:50:22.304383+00
2cfc7aec-7fb5-4656-bc0a-b656b7d2b63f	kediaman-saung-taman	Kediaman Saung Taman	Kota Cimahi	0.4183	0.3875	0.4231	0.4096	27	f	2026-11-09 17:50:22.304383+00
de826afb-e99f-41fe-9ebd-68b8850ef9ba	kediaman-saung-taman	Kediaman Saung Taman	Kota Cirebon	0.474	0.575	0.2856	0.4449	19	f	2026-11-09 17:50:22.304383+00
0786147f-13cd-4d7f-9384-6dfbfc6918d2	kediaman-saung-taman	Kediaman Saung Taman	Kota Depok	0.6135	0.6	0.3702	0.5279	7	t	2026-11-09 17:50:22.304383+00
15d9d13d-0663-4ab8-b78a-eaf4bca60ae6	kediaman-saung-taman	Kediaman Saung Taman	Kuningan	0.5577	0.5125	0.4337	0.5013	11	f	2026-11-09 17:50:22.304383+00
b682c28c-1388-41a7-9736-857191740bf2	kediaman-saung-taman	Kediaman Saung Taman	Sukabumi	0.6692	0.4375	0.4971	0.5346	5	t	2026-11-09 17:50:22.304383+00
6fd4f38c-bf2d-4a88-bc6f-814613f8b7d9	kediaman-saung-taman	Kediaman Saung Taman	Sumedang	0.5019	0.5	0.3596	0.4538	17	f	2026-11-09 17:50:22.304383+00
3cf6d555-c5e1-45fb-bfaf-650b8b1b6b32	kediaman-saung-taman	Kediaman Saung Taman	Tasikmalaya	0.6274	0.4	0.5394	0.5223	9	f	2026-11-09 17:50:22.304383+00
ad976d47-b073-482a-a4d2-09363754026c	kediaman-saung-taman	Kediaman Saung Taman	Majalengka	0.5159	0.5375	0.349	0.4675	15	f	2026-11-09 17:50:22.304383+00
0da97723-b4c9-4eb2-aae1-32c906770911	kediaman-saung-taman	Kediaman Saung Taman	Pangandaran	0.6832	0.45	0.476	0.5364	4	t	2026-11-09 17:50:22.304383+00
7df83c1d-553f-4752-8089-6e06924bbc8a	kediaman-saung-taman	Kediaman Saung Taman	Purwakarta	0.5856	0.525	0.3808	0.4971	12	f	2026-11-09 17:50:22.304383+00
665a9772-a33a-4e9a-b10c-2221050af71c	kediaman-saung-taman	Kediaman Saung Taman	Subang	0.4601	0.5625	0.3067	0.4431	22	f	2026-11-09 17:50:22.304383+00
64d8fcba-be92-4ac9-a949-ff7c7ccf9dad	griya-saung-harmoni	Griya Saung Harmoni	Kota Sukabumi	0.5115	0.2788	\N	0.3952	24	f	2026-11-09 17:50:22.304383+00
be7298ab-3328-4cd0-b6cf-fa897991dbfa	griya-saung-harmoni	Griya Saung Harmoni	Bandung	0.5519	0.25	\N	0.401	23	f	2026-11-09 17:50:22.304383+00
a00855d6-b2f9-444f-9ee4-06a049263960	griya-saung-harmoni	Griya Saung Harmoni	Bandung Barat	0.4712	0.2596	\N	0.3654	25	f	2026-11-09 17:50:22.304383+00
43eab8ce-9cbe-437d-81b6-5be8f4af75ff	griya-saung-harmoni	Griya Saung Harmoni	Bekasi	0.3769	0.4712	\N	0.424	20	f	2026-11-09 17:50:22.304383+00
34d20ce0-1332-462f-a65f-1d3aacf63f85	griya-saung-harmoni	Griya Saung Harmoni	Bogor	0.6865	0.375	\N	0.5308	1	t	2026-11-09 17:50:22.304383+00
44dea1c5-d1c3-4f89-9f55-1c0df0a033e6	griya-saung-harmoni	Griya Saung Harmoni	Ciamis	0.6192	0.3654	\N	0.4923	6	t	2026-11-09 17:50:22.304383+00
d57fac40-2fdf-4be1-87c1-fd9078b4e945	griya-saung-harmoni	Griya Saung Harmoni	Cianjur	0.6327	0.2885	\N	0.4606	11	f	2026-11-09 17:50:22.304383+00
66c78149-280c-4d1f-811e-df9a1f3ce86b	griya-saung-harmoni	Griya Saung Harmoni	Cirebon	0.4308	0.4519	\N	0.4413	16	f	2026-11-09 17:50:22.304383+00
da441fe0-e876-4dfc-a4f9-aa10e891ade0	griya-saung-harmoni	Griya Saung Harmoni	Garut	0.5788	0.2692	\N	0.424	20	f	2026-11-09 17:50:22.304383+00
a5c8baa6-b4c3-4a54-a86e-a44ea17eb246	griya-saung-harmoni	Griya Saung Harmoni	Indramayu	0.35	0.5	\N	0.425	19	f	2026-11-09 17:50:22.304383+00
5c74f521-2bfd-432e-8e9b-59b2f3c2f5e8	griya-saung-harmoni	Griya Saung Harmoni	Karawang	0.3635	0.4808	\N	0.4221	22	f	2026-11-09 17:50:22.304383+00
90794691-7220-4702-8340-f4429bb32f39	griya-saung-harmoni	Griya Saung Harmoni	Kota Bandung	0.3904	0.3173	\N	0.3538	26	f	2026-11-09 17:50:22.304383+00
b00ccdfb-14c6-4b06-9b69-e2aa67ec3881	griya-saung-harmoni	Griya Saung Harmoni	Kota Tasikmalaya	0.6731	0.3269	\N	0.5	5	t	2026-11-09 17:50:22.304383+00
cf07b124-348c-4895-8be5-97f03a8c573f	griya-saung-harmoni	Griya Saung Harmoni	Kota Banjar	0.525	0.4231	\N	0.474	9	f	2026-11-09 17:50:22.304383+00
221bbfdc-14f7-4fe1-8bae-582d1803ff09	griya-saung-harmoni	Griya Saung Harmoni	Kota Bekasi	0.4173	0.4904	\N	0.4538	14	f	2026-11-09 17:50:22.304383+00
e57adb90-8cf9-4905-935b-a221fb1a963c	griya-saung-harmoni	Griya Saung Harmoni	Kota Bogor	0.7	0.3558	\N	0.5279	2	t	2026-11-09 17:50:22.304383+00
813cdcb8-0b19-4252-9972-f13b0e140934	griya-saung-harmoni	Griya Saung Harmoni	Kota Cimahi	0.4038	0.2981	\N	0.351	27	f	2026-11-09 17:50:22.304383+00
be8342d4-4fad-438c-8314-5f6af135f222	griya-saung-harmoni	Griya Saung Harmoni	Kota Cirebon	0.4577	0.4423	\N	0.45	15	f	2026-11-09 17:50:22.304383+00
8917426c-73de-40e7-a8d1-98734f7779e3	griya-saung-harmoni	Griya Saung Harmoni	Kota Depok	0.5923	0.4615	\N	0.5269	3	t	2026-11-09 17:50:22.304383+00
d32fa986-18fb-4974-8202-c6331288bdb1	griya-saung-harmoni	Griya Saung Harmoni	Kuningan	0.5385	0.3942	\N	0.4663	10	f	2026-11-09 17:50:22.304383+00
ad2d4dfd-1aef-4cdd-8354-a503e6de7421	griya-saung-harmoni	Griya Saung Harmoni	Sukabumi	0.6462	0.3365	\N	0.4913	7	t	2026-11-09 17:50:22.304383+00
9fe148cf-9bea-4ab0-808c-2994d734a225	griya-saung-harmoni	Griya Saung Harmoni	Sumedang	0.4846	0.3846	\N	0.4346	18	f	2026-11-09 17:50:22.304383+00
1eac8573-2cc7-4a60-b77b-b64bef628053	griya-saung-harmoni	Griya Saung Harmoni	Tasikmalaya	0.6058	0.3077	\N	0.4567	12	f	2026-11-09 17:50:22.304383+00
85916a79-e23b-4970-ba54-ed63d27891fc	griya-saung-harmoni	Griya Saung Harmoni	Majalengka	0.4981	0.4135	\N	0.4558	13	f	2026-11-09 17:50:22.304383+00
ae77a532-04e9-4413-aaa8-0bf7888699a2	griya-saung-harmoni	Griya Saung Harmoni	Pangandaran	0.6596	0.3462	\N	0.5029	4	t	2026-11-09 17:50:22.304383+00
c56daa3c-f45c-4405-aa96-16fb6a49bc36	griya-saung-harmoni	Griya Saung Harmoni	Purwakarta	0.5654	0.4038	\N	0.4846	8	f	2026-11-09 17:50:22.304383+00
db3ad2c1-0577-4a1c-bf06-b3fe671046ad	griya-saung-harmoni	Griya Saung Harmoni	Subang	0.4442	0.4327	\N	0.4385	17	f	2026-11-09 17:50:22.304383+00
942921f1-205b-4182-b29d-647c9941eb69	hunian-mozaik-lavender	Hunian Mozaik Lavender	Kota Sukabumi	\N	0.3067	0.3721	0.3394	24	f	2026-11-09 17:50:22.304383+00
5bcb78d5-4158-459e-a139-8affc352e83e	hunian-mozaik-lavender	Hunian Mozaik Lavender	Bandung	\N	0.275	0.3808	0.3279	26	f	2026-11-09 17:50:22.304383+00
6116321a-8b09-4b37-9835-9f51ad2e5bb5	hunian-mozaik-lavender	Hunian Mozaik Lavender	Bandung Barat	\N	0.2856	0.3635	0.3245	27	f	2026-11-09 17:50:22.304383+00
c90a19bf-ce93-425f-9ca6-3c9163fd0c96	hunian-mozaik-lavender	Hunian Mozaik Lavender	Bekasi	\N	0.5183	0.2683	0.3933	8	f	2026-11-09 17:50:22.304383+00
8fb7d7b1-b223-4922-8c73-69ba18c6a8fb	hunian-mozaik-lavender	Hunian Mozaik Lavender	Bogor	\N	0.4125	0.3288	0.3707	14	f	2026-11-09 17:50:22.304383+00
b78d07cd-3ac2-4473-ae49-6332cdf8a217	hunian-mozaik-lavender	Hunian Mozaik Lavender	Ciamis	\N	0.4019	0.4327	0.4173	2	t	2026-11-09 17:50:22.304383+00
bff00d5a-a89c-4d70-a94f-2095932d4e61	hunian-mozaik-lavender	Hunian Mozaik Lavender	Cianjur	\N	0.3173	0.3981	0.3577	20	f	2026-11-09 17:50:22.304383+00
9b3960cd-21da-4407-b9f6-db7c3fb4cec3	hunian-mozaik-lavender	Hunian Mozaik Lavender	Cirebon	\N	0.4971	0.2423	0.3697	16	f	2026-11-09 17:50:22.304383+00
61826ee5-0833-4373-a18b-bcf4f71a3b11	hunian-mozaik-lavender	Hunian Mozaik Lavender	Garut	\N	0.2962	0.4154	0.3558	21	f	2026-11-09 17:50:22.304383+00
94cbe0f4-d16f-485d-91d2-22bc1e4849aa	hunian-mozaik-lavender	Hunian Mozaik Lavender	Indramayu	\N	0.55	0.225	0.3875	11	f	2026-11-09 17:50:22.304383+00
b3203151-79c5-47a8-82e8-65292d372710	hunian-mozaik-lavender	Hunian Mozaik Lavender	Karawang	\N	0.5288	0.2596	0.3942	6	t	2026-11-09 17:50:22.304383+00
1573a987-e01b-4b05-b7c6-65b712600997	hunian-mozaik-lavender	Hunian Mozaik Lavender	Kota Bandung	\N	0.349	0.3375	0.3433	23	f	2026-11-09 17:50:22.304383+00
823fe672-e0b6-4c4a-9874-e8125d367e47	hunian-mozaik-lavender	Hunian Mozaik Lavender	Kota Tasikmalaya	\N	0.3596	0.45	0.4048	5	t	2026-11-09 17:50:22.304383+00
2f714608-a2fa-4caa-a12a-6fb629be2f5f	hunian-mozaik-lavender	Hunian Mozaik Lavender	Kota Banjar	\N	0.4654	0.424	0.4447	1	t	2026-11-09 17:50:22.304383+00
9df120a6-549a-4530-b6bf-767fe4dc643c	hunian-mozaik-lavender	Hunian Mozaik Lavender	Kota Bekasi	\N	0.5394	0.2769	0.4082	3	t	2026-11-09 17:50:22.304383+00
da37acb5-0b66-435c-b201-51f54fa3f79d	hunian-mozaik-lavender	Hunian Mozaik Lavender	Kota Bogor	\N	0.3913	0.3202	0.3558	21	f	2026-11-09 17:50:22.304383+00
4cd13d4f-afca-42c2-93ac-202dba4a658c	hunian-mozaik-lavender	Hunian Mozaik Lavender	Kota Cimahi	\N	0.3279	0.3462	0.337	25	f	2026-11-09 17:50:22.304383+00
93dea644-931a-436c-96aa-f64cabf143d6	hunian-mozaik-lavender	Hunian Mozaik Lavender	Kota Cirebon	\N	0.4865	0.2337	0.3601	18	f	2026-11-09 17:50:22.304383+00
e51464e9-c1ff-4c3e-bc42-101cb840c400	hunian-mozaik-lavender	Hunian Mozaik Lavender	Kota Depok	\N	0.5077	0.3029	0.4053	4	t	2026-11-09 17:50:22.304383+00
17fd745c-9ff5-4c64-bde4-ca08a7fda823	hunian-mozaik-lavender	Hunian Mozaik Lavender	Kuningan	\N	0.4337	0.3548	0.3942	6	t	2026-11-09 17:50:22.304383+00
2200680f-70cd-4529-9bda-2360a294ff64	hunian-mozaik-lavender	Hunian Mozaik Lavender	Sukabumi	\N	0.3702	0.4067	0.3885	10	f	2026-11-09 17:50:22.304383+00
382f359b-c4cf-4eaa-a7c7-d441198ed50f	hunian-mozaik-lavender	Hunian Mozaik Lavender	Sumedang	\N	0.4231	0.2942	0.3587	19	f	2026-11-09 17:50:22.304383+00
d89ca856-08c1-4f51-b8ee-37e5737f8acb	hunian-mozaik-lavender	Hunian Mozaik Lavender	Tasikmalaya	\N	0.3385	0.4413	0.3899	9	f	2026-11-09 17:50:22.304383+00
53b8a5ee-c2cd-421d-a566-7d5ada88cdb6	hunian-mozaik-lavender	Hunian Mozaik Lavender	Majalengka	\N	0.4548	0.2856	0.3702	15	f	2026-11-09 17:50:22.304383+00
8b4ad65c-6979-4ca8-891e-addda4313828	hunian-mozaik-lavender	Hunian Mozaik Lavender	Pangandaran	\N	0.3808	0.3894	0.3851	12	f	2026-11-09 17:50:22.304383+00
4545e41c-45f2-4d16-af29-207d556a8875	hunian-mozaik-lavender	Hunian Mozaik Lavender	Purwakarta	\N	0.4442	0.3115	0.3779	13	f	2026-11-09 17:50:22.304383+00
ae2a1f4a-b4ef-46c5-9393-69ee59b6e973	hunian-mozaik-lavender	Hunian Mozaik Lavender	Subang	\N	0.476	0.251	0.3635	17	f	2026-11-09 17:50:22.304383+00
b68ffe53-4ed6-4d13-9d9b-60f6c77c15e4	kediaman-pinus-kirana	Kediaman Pinus Kirana	Kota Sukabumi	0.4385	0.1394	\N	0.2889	21	f	2026-11-09 17:50:22.304383+00
40cce3f5-8286-4307-9f22-0ca7d20c7ea7	kediaman-pinus-kirana	Kediaman Pinus Kirana	Bandung	0.4731	0.125	\N	0.299	18	f	2026-11-09 17:50:22.304383+00
5b344bba-836f-42a1-9d51-aa97fc231c45	kediaman-pinus-kirana	Kediaman Pinus Kirana	Bandung Barat	0.4038	0.1298	\N	0.2668	25	f	2026-11-09 17:50:22.304383+00
3d2a5797-4cdb-45e5-8fae-7e4c57404bef	kediaman-pinus-kirana	Kediaman Pinus Kirana	Bekasi	0.3231	0.2356	\N	0.2793	22	f	2026-11-09 17:50:22.304383+00
47388ffd-c25c-4379-8e88-bd1c631c4e22	kediaman-pinus-kirana	Kediaman Pinus Kirana	Bogor	0.5885	0.1875	\N	0.388	2	t	2026-11-09 17:50:22.304383+00
716d9763-be98-4d0a-9c94-26711b5bb519	kediaman-pinus-kirana	Kediaman Pinus Kirana	Ciamis	0.5308	0.1827	\N	0.3567	7	t	2026-11-09 17:50:22.304383+00
d9c6e0cc-08cf-41e2-b486-ed9d18b78dad	kediaman-pinus-kirana	Kediaman Pinus Kirana	Cianjur	0.5423	0.1442	\N	0.3433	8	f	2026-11-09 17:50:22.304383+00
566d5daa-819e-41cc-9aa9-a26a6369cd18	kediaman-pinus-kirana	Kediaman Pinus Kirana	Cirebon	0.3692	0.226	\N	0.2976	20	f	2026-11-09 17:50:22.304383+00
a6b7ea5a-fc94-4ef2-8eeb-5086fab2edd9	kediaman-pinus-kirana	Kediaman Pinus Kirana	Garut	0.4962	0.1346	\N	0.3154	14	f	2026-11-09 17:50:22.304383+00
ba49527b-cf7e-4998-80bd-fa1902776ffb	kediaman-pinus-kirana	Kediaman Pinus Kirana	Indramayu	0.3	0.25	\N	0.275	24	f	2026-11-09 17:50:22.304383+00
f594bb55-0ebf-42b5-81df-188d44545980	kediaman-pinus-kirana	Kediaman Pinus Kirana	Karawang	0.3115	0.2404	\N	0.276	23	f	2026-11-09 17:50:22.304383+00
95355841-a376-4479-bc79-be2074cc57d6	kediaman-pinus-kirana	Kediaman Pinus Kirana	Kota Bandung	0.3346	0.1587	\N	0.2466	27	f	2026-11-09 17:50:22.304383+00
e88638eb-819a-40e1-97ba-846e59254cb8	kediaman-pinus-kirana	Kediaman Pinus Kirana	Kota Tasikmalaya	0.5769	0.1635	\N	0.3702	3	t	2026-11-09 17:50:22.304383+00
c3955449-cad5-4ddf-a279-a3ce99e6250b	kediaman-pinus-kirana	Kediaman Pinus Kirana	Kota Banjar	0.45	0.2115	\N	0.3308	11	f	2026-11-09 17:50:22.304383+00
93912a0e-b4ca-4fa0-864d-17bd86910614	kediaman-pinus-kirana	Kediaman Pinus Kirana	Kota Bekasi	0.3577	0.2452	\N	0.3014	17	f	2026-11-09 17:50:22.304383+00
ff5d691f-cdf1-4680-914f-98bea97bc50c	kediaman-pinus-kirana	Kediaman Pinus Kirana	Kota Bogor	0.6	0.1779	\N	0.3889	1	t	2026-11-09 17:50:22.304383+00
f6602485-be89-4e26-88e2-7b77608bd2ee	kediaman-pinus-kirana	Kediaman Pinus Kirana	Kota Cimahi	0.3462	0.149	\N	0.2476	26	f	2026-11-09 17:50:22.304383+00
2030e1f0-84ad-483a-bab9-f97e13b3257b	kediaman-pinus-kirana	Kediaman Pinus Kirana	Kota Cirebon	0.3923	0.2212	\N	0.3067	15	f	2026-11-09 17:50:22.304383+00
f412bcc1-2b6d-4a69-9ab5-f3328ea3acd6	kediaman-pinus-kirana	Kediaman Pinus Kirana	Kota Depok	0.5077	0.2308	\N	0.3692	4	t	2026-11-09 17:50:22.304383+00
2a4efb26-6871-44fe-a651-297211305694	kediaman-pinus-kirana	Kediaman Pinus Kirana	Kuningan	0.4615	0.1971	\N	0.3293	12	f	2026-11-09 17:50:22.304383+00
879f9cd9-41e6-4255-b156-713b4124a92d	kediaman-pinus-kirana	Kediaman Pinus Kirana	Sukabumi	0.5538	0.1683	\N	0.3611	6	t	2026-11-09 17:50:22.304383+00
dba965f5-c18c-44c7-ae42-4806747fb75c	kediaman-pinus-kirana	Kediaman Pinus Kirana	Sumedang	0.4154	0.1923	\N	0.3038	16	f	2026-11-09 17:50:22.304383+00
215dccc8-1c8a-443c-933f-7d2bc620b5ea	kediaman-pinus-kirana	Kediaman Pinus Kirana	Tasikmalaya	0.5192	0.1538	\N	0.3365	10	f	2026-11-09 17:50:22.304383+00
9373506f-2996-4999-8c5b-5c0b4871b88f	kediaman-pinus-kirana	Kediaman Pinus Kirana	Majalengka	0.4269	0.2067	\N	0.3168	13	f	2026-11-09 17:50:22.304383+00
b5a52cb1-4b26-46b8-8519-a64ac6717fd5	kediaman-pinus-kirana	Kediaman Pinus Kirana	Pangandaran	0.5654	0.1731	\N	0.3692	4	t	2026-11-09 17:50:22.304383+00
00c23e20-40df-49be-9d77-c6240e8cfad6	kediaman-pinus-kirana	Kediaman Pinus Kirana	Purwakarta	0.4846	0.2019	\N	0.3433	8	f	2026-11-09 17:50:22.304383+00
238647fe-d73a-4f34-8ca7-acaafff540a9	kediaman-pinus-kirana	Kediaman Pinus Kirana	Subang	0.3808	0.2163	\N	0.2986	19	f	2026-11-09 17:50:22.304383+00
596a1dc0-333c-48a7-9317-525e8fc54563	rumah-dinamis-telaga	Rumah Dinamis Telaga	Kota Sukabumi	0.6212	0.4322	\N	0.5267	24	f	2026-11-09 17:50:22.304383+00
bc682a4e-e767-495f-b753-3ae8110da359	rumah-dinamis-telaga	Rumah Dinamis Telaga	Bandung	0.6702	0.3875	\N	0.5288	23	f	2026-11-09 17:50:22.304383+00
e2c21929-8748-47f6-8f23-f3e7130df11a	rumah-dinamis-telaga	Rumah Dinamis Telaga	Bandung Barat	0.5721	0.4024	\N	0.4873	25	f	2026-11-09 17:50:22.304383+00
13830bba-ce0e-4bda-821c-0320a33124e1	rumah-dinamis-telaga	Rumah Dinamis Telaga	Bekasi	0.4577	0.7303	\N	0.594	19	f	2026-11-09 17:50:22.304383+00
ef0a7ad3-d262-466f-9a88-23632470571c	rumah-dinamis-telaga	Rumah Dinamis Telaga	Bogor	0.8337	0.5812	\N	0.7075	2	t	2026-11-09 17:50:22.304383+00
8bf3f704-c7c1-49dd-b16c-bad3c71d15a2	rumah-dinamis-telaga	Rumah Dinamis Telaga	Ciamis	0.7519	0.5663	\N	0.6591	6	t	2026-11-09 17:50:22.304383+00
eb69283f-2048-49a1-a417-40b12b6e222d	rumah-dinamis-telaga	Rumah Dinamis Telaga	Cianjur	0.7683	0.4471	\N	0.6077	15	f	2026-11-09 17:50:22.304383+00
9c0cb829-a25b-417b-acc6-6332ce6785a4	rumah-dinamis-telaga	Rumah Dinamis Telaga	Cirebon	0.5231	0.7005	\N	0.6118	14	f	2026-11-09 17:50:22.304383+00
c30ccd58-fd85-4f6b-a13c-d50ce657fb5a	rumah-dinamis-telaga	Rumah Dinamis Telaga	Garut	0.7029	0.4173	\N	0.5601	22	f	2026-11-09 17:50:22.304383+00
985c58a1-b187-4c8b-860b-751d8eabf3d7	rumah-dinamis-telaga	Rumah Dinamis Telaga	Indramayu	0.425	0.775	\N	0.6	18	f	2026-11-09 17:50:22.304383+00
01516257-26dd-4211-9ac3-5287d68777e3	rumah-dinamis-telaga	Rumah Dinamis Telaga	Karawang	0.4413	0.7452	\N	0.5933	20	f	2026-11-09 17:50:22.304383+00
8de51211-6c66-4d7e-ad90-977a6cc23c1f	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Kota Depok	\N	\N	0.3197	0.3197	18	f	2026-11-09 17:50:22.304383+00
96d9b8e1-16ee-473c-8301-54dfe5a0ac1e	rumah-dinamis-telaga	Rumah Dinamis Telaga	Kota Bandung	0.474	0.4918	\N	0.4829	26	f	2026-11-09 17:50:22.304383+00
71a3091c-b829-4cd3-9418-a070cd886f9f	rumah-dinamis-telaga	Rumah Dinamis Telaga	Kota Tasikmalaya	0.8173	0.5067	\N	0.662	5	t	2026-11-09 17:50:22.304383+00
453d77a0-3110-420d-971e-48063256054e	rumah-dinamis-telaga	Rumah Dinamis Telaga	Kota Banjar	0.6375	0.6558	\N	0.6466	9	f	2026-11-09 17:50:22.304383+00
57b0cd84-1cbd-4cb4-97a2-5a43a9c381f7	rumah-dinamis-telaga	Rumah Dinamis Telaga	Kota Bekasi	0.5067	0.7601	\N	0.6334	10	f	2026-11-09 17:50:22.304383+00
c8eaecbb-5544-4f83-991c-7526a91526d2	rumah-dinamis-telaga	Rumah Dinamis Telaga	Kota Bogor	0.85	0.5514	\N	0.7007	3	t	2026-11-09 17:50:22.304383+00
22c5b3e5-b261-4c50-9f79-d9cc78b24385	rumah-dinamis-telaga	Rumah Dinamis Telaga	Kota Cimahi	0.4904	0.462	\N	0.4762	27	f	2026-11-09 17:50:22.304383+00
754d76ba-ae56-45a5-8f33-a9ad4ef5e656	rumah-dinamis-telaga	Rumah Dinamis Telaga	Kota Cirebon	0.5558	0.6856	\N	0.6207	13	f	2026-11-09 17:50:22.304383+00
9392bc4c-f064-4a8a-a983-ac136b5ba3d5	rumah-dinamis-telaga	Rumah Dinamis Telaga	Kota Depok	0.7192	0.7154	\N	0.7173	1	t	2026-11-09 17:50:22.304383+00
6d8f8580-630c-4521-aa3b-ee760aff9902	rumah-dinamis-telaga	Rumah Dinamis Telaga	Kuningan	0.6538	0.6111	\N	0.6325	11	f	2026-11-09 17:50:22.304383+00
5a21ad24-d60f-4891-a89e-b4258564344c	rumah-dinamis-telaga	Rumah Dinamis Telaga	Sukabumi	0.7846	0.5216	\N	0.6531	8	f	2026-11-09 17:50:22.304383+00
fb08afea-0548-4dee-a03c-8ffa00c654a3	rumah-dinamis-telaga	Rumah Dinamis Telaga	Sumedang	0.5885	0.5962	\N	0.5923	21	f	2026-11-09 17:50:22.304383+00
2afac140-0f13-4139-8662-866c01c6202e	rumah-dinamis-telaga	Rumah Dinamis Telaga	Tasikmalaya	0.7356	0.4769	\N	0.6063	16	f	2026-11-09 17:50:22.304383+00
544272a8-838d-4bba-a4ba-831160df334f	rumah-dinamis-telaga	Rumah Dinamis Telaga	Majalengka	0.6048	0.6409	\N	0.6228	12	f	2026-11-09 17:50:22.304383+00
c8f09f2d-126e-41cf-b5c1-ff941384a282	rumah-dinamis-telaga	Rumah Dinamis Telaga	Pangandaran	0.801	0.5365	\N	0.6688	4	t	2026-11-09 17:50:22.304383+00
3e2455b5-bc7d-4b9f-bf57-165c06feedd9	rumah-dinamis-telaga	Rumah Dinamis Telaga	Purwakarta	0.6865	0.626	\N	0.6562	7	t	2026-11-09 17:50:22.304383+00
5e09a27b-13fd-4fec-8c7d-8aed6bfd521b	rumah-dinamis-telaga	Rumah Dinamis Telaga	Subang	0.5394	0.6707	\N	0.605	17	f	2026-11-09 17:50:22.304383+00
c3d608a5-d46d-4b3e-8426-d6cefa4dc611	rumah-bayu-surya	Rumah Bayu Surya	Kota Sukabumi	0.5846	0.2649	0.2274	0.359	19	f	2026-11-09 17:50:22.304383+00
ec44cff1-6235-4feb-a5b6-cf32f8ea894a	rumah-bayu-surya	Rumah Bayu Surya	Bandung	0.6308	0.2375	0.2327	0.367	16	f	2026-11-09 17:50:22.304383+00
1c26ee47-e370-4fd0-97fe-86b1d0f2d2e7	rumah-bayu-surya	Rumah Bayu Surya	Bandung Barat	0.5385	0.2466	0.2221	0.3357	25	f	2026-11-09 17:50:22.304383+00
4d1f0b23-b1f4-4326-8a75-76df7bd90552	rumah-bayu-surya	Rumah Bayu Surya	Bekasi	0.4308	0.4476	0.1639	0.3474	22	f	2026-11-09 17:50:22.304383+00
c696d371-81d8-483b-aa27-b468c1ec1001	rumah-bayu-surya	Rumah Bayu Surya	Bogor	0.7846	0.3562	0.201	0.4473	2	t	2026-11-09 17:50:22.304383+00
18f67e74-e73f-40f8-8b12-31d2487b1434	rumah-bayu-surya	Rumah Bayu Surya	Ciamis	0.7077	0.3471	0.2644	0.4397	5	t	2026-11-09 17:50:22.304383+00
7a3a5cfa-9443-4930-8670-0f8fc32a0761	rumah-bayu-surya	Rumah Bayu Surya	Cianjur	0.7231	0.274	0.2433	0.4135	10	f	2026-11-09 17:50:22.304383+00
6c403ea8-79e7-4ebe-8f1b-02cec49c6ddc	rumah-bayu-surya	Rumah Bayu Surya	Cirebon	0.4923	0.4293	0.1481	0.3566	21	f	2026-11-09 17:50:22.304383+00
ec38f511-1a8d-4ae8-b317-8fa9fead4daa	rumah-bayu-surya	Rumah Bayu Surya	Garut	0.6615	0.2558	0.2538	0.3904	13	f	2026-11-09 17:50:22.304383+00
ba89cfd7-f9a4-474f-97c2-9a7918838821	rumah-bayu-surya	Rumah Bayu Surya	Indramayu	0.4	0.475	0.1375	0.3375	24	f	2026-11-09 17:50:22.304383+00
d97fafa5-d8fc-49c6-ac3d-0348666a2eed	rumah-bayu-surya	Rumah Bayu Surya	Karawang	0.4154	0.4567	0.1587	0.3436	23	f	2026-11-09 17:50:22.304383+00
78022654-3ce4-4a4f-a296-7fce6f44f06d	rumah-bayu-surya	Rumah Bayu Surya	Kota Bandung	0.4462	0.3014	0.2062	0.3179	27	f	2026-11-09 17:50:22.304383+00
1771af34-632b-40c6-9677-b94e9a267f8d	rumah-bayu-surya	Rumah Bayu Surya	Kota Tasikmalaya	0.7692	0.3106	0.275	0.4516	1	t	2026-11-09 17:50:22.304383+00
bae22ba0-e662-4675-be0e-d527de67c8b1	rumah-bayu-surya	Rumah Bayu Surya	Kota Banjar	0.6	0.4019	0.2591	0.4204	8	f	2026-11-09 17:50:22.304383+00
6b2ab44f-1f4f-43a3-8974-1d21993a610a	rumah-bayu-surya	Rumah Bayu Surya	Kota Bekasi	0.4769	0.4659	0.1692	0.3707	15	f	2026-11-09 17:50:22.304383+00
0919c3ee-2176-4b9c-aade-b702f344a58b	rumah-bayu-surya	Rumah Bayu Surya	Kota Bogor	0.8	0.338	0.1957	0.4446	3	t	2026-11-09 17:50:22.304383+00
471fb5cc-39f1-415d-aadb-8e7861f97d23	rumah-bayu-surya	Rumah Bayu Surya	Kota Cimahi	0.4615	0.2832	0.2115	0.3188	26	f	2026-11-09 17:50:22.304383+00
196a5f2a-3913-4983-9e00-24982eb98aa4	rumah-bayu-surya	Rumah Bayu Surya	Kota Cirebon	0.5231	0.4202	0.1428	0.362	18	f	2026-11-09 17:50:22.304383+00
3a4cfc55-5ab7-4e9a-9424-11bbd57d64df	rumah-bayu-surya	Rumah Bayu Surya	Kota Depok	0.6769	0.4385	0.1851	0.4335	7	t	2026-11-09 17:50:22.304383+00
0b3d51b1-da98-4989-bec1-c01149e5372e	rumah-bayu-surya	Rumah Bayu Surya	Kuningan	0.6154	0.3745	0.2168	0.4022	12	f	2026-11-09 17:50:22.304383+00
c9163ad6-5cd7-4a19-a51a-6fbbbab2a309	rumah-bayu-surya	Rumah Bayu Surya	Sukabumi	0.7385	0.3197	0.2486	0.4356	6	t	2026-11-09 17:50:22.304383+00
09577ea0-9fa2-42b7-a4af-b429702f3dad	rumah-bayu-surya	Rumah Bayu Surya	Sumedang	0.5538	0.3654	0.1798	0.3663	17	f	2026-11-09 17:50:22.304383+00
8b122828-e4ea-4289-ae6a-c7947de0b0be	rumah-bayu-surya	Rumah Bayu Surya	Tasikmalaya	0.6923	0.2923	0.2697	0.4181	9	f	2026-11-09 17:50:22.304383+00
7c161e3b-0644-4b3d-9774-75e05784a2e9	rumah-bayu-surya	Rumah Bayu Surya	Majalengka	0.5692	0.3928	0.1745	0.3788	14	f	2026-11-09 17:50:22.304383+00
6a1624b8-11bf-44f5-a046-f8cb6e117b3c	rumah-bayu-surya	Rumah Bayu Surya	Pangandaran	0.7538	0.3288	0.238	0.4402	4	t	2026-11-09 17:50:22.304383+00
6e0c5f44-d8df-4e9e-9295-c3113f8dc1ef	rumah-bayu-surya	Rumah Bayu Surya	Purwakarta	0.6462	0.3837	0.1904	0.4067	11	f	2026-11-09 17:50:22.304383+00
a23fb47f-e514-495d-a883-ef55783bdc3c	rumah-bayu-surya	Rumah Bayu Surya	Subang	0.5077	0.4111	0.1534	0.3574	20	f	2026-11-09 17:50:22.304383+00
ab18ee5a-8694-4363-9a25-d766c0d866f0	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Kota Sukabumi	\N	\N	0.3928	0.3928	10	f	2026-11-09 17:50:22.304383+00
6f8ec959-8404-4534-a313-f8309c7de065	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Bandung	\N	\N	0.4019	0.4019	9	f	2026-11-09 17:50:22.304383+00
3c709a95-8ea8-45f5-92ac-1f92d9147249	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Bandung Barat	\N	\N	0.3837	0.3837	11	f	2026-11-09 17:50:22.304383+00
65483e92-97a2-4212-83af-1ae8c7456055	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Bekasi	\N	\N	0.2832	0.2832	22	f	2026-11-09 17:50:22.304383+00
063785e8-879b-48c9-bf31-45ae424a01b9	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Bogor	\N	\N	0.3471	0.3471	15	f	2026-11-09 17:50:22.304383+00
d3ab530c-a2e9-45fd-88f4-cc4afa71d453	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Ciamis	\N	\N	0.4567	0.4567	3	t	2026-11-09 17:50:22.304383+00
cd3313cb-af53-40c4-8010-710e83bd40cd	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Cianjur	\N	\N	0.4202	0.4202	7	t	2026-11-09 17:50:22.304383+00
a99760c8-e641-4e73-bfee-767000427c9f	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Cirebon	\N	\N	0.2558	0.2558	25	f	2026-11-09 17:50:22.304383+00
e54b70a1-fc71-4444-b8ec-bec03ed98d47	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Garut	\N	\N	0.4385	0.4385	5	t	2026-11-09 17:50:22.304383+00
e4f49458-4d10-45d5-916b-a4ea65d74c7a	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Indramayu	\N	\N	0.2375	0.2375	27	f	2026-11-09 17:50:22.304383+00
6c745f54-5cbe-4b75-8b95-f49ef8e22708	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Karawang	\N	\N	0.274	0.274	23	f	2026-11-09 17:50:22.304383+00
a4f1d2f6-ecce-4d80-881e-36e2440eab94	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Kota Bandung	\N	\N	0.3562	0.3562	14	f	2026-11-09 17:50:22.304383+00
b777784c-3ae9-4b83-92d8-35e0634b6e6a	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Kota Tasikmalaya	\N	\N	0.475	0.475	1	t	2026-11-09 17:50:22.304383+00
650a9bd5-4e40-4028-b3d8-5568c82c7a82	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Kota Banjar	\N	\N	0.4476	0.4476	4	t	2026-11-09 17:50:22.304383+00
a07e1fca-7bdd-4577-ac9c-08f825fba74a	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Kota Bekasi	\N	\N	0.2923	0.2923	21	f	2026-11-09 17:50:22.304383+00
cdb8038e-6eca-499e-a38b-cca08e56112f	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Kota Bogor	\N	\N	0.338	0.338	16	f	2026-11-09 17:50:22.304383+00
1e2f6caa-9183-4c91-be48-5609f81bd686	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Kota Cimahi	\N	\N	0.3654	0.3654	13	f	2026-11-09 17:50:22.304383+00
9244f7c2-1a7d-4ca3-83df-5d952d606bac	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Kota Cirebon	\N	\N	0.2466	0.2466	26	f	2026-11-09 17:50:22.304383+00
cfd01805-7769-4e63-8794-400d9976b0cd	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Kuningan	\N	\N	0.3745	0.3745	12	f	2026-11-09 17:50:22.304383+00
eee91321-5d45-4301-ae58-d795db718196	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Sukabumi	\N	\N	0.4293	0.4293	6	t	2026-11-09 17:50:22.304383+00
fa5ddbc9-4bbf-4c30-af06-a3b19a3f552f	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Sumedang	\N	\N	0.3106	0.3106	19	f	2026-11-09 17:50:22.304383+00
8eb4666e-1964-4b85-95f5-9344ad4c475e	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Tasikmalaya	\N	\N	0.4659	0.4659	2	t	2026-11-09 17:50:22.304383+00
ff59625b-2acb-40a0-84da-f73f197ba837	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Majalengka	\N	\N	0.3014	0.3014	20	f	2026-11-09 17:50:22.304383+00
4a6b8b81-84c4-4ade-a7a1-6de8bc3e6db3	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Pangandaran	\N	\N	0.4111	0.4111	8	f	2026-11-09 17:50:22.304383+00
5bb9fc1f-f47a-412c-8350-1ff12791a166	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Purwakarta	\N	\N	0.3288	0.3288	17	f	2026-11-09 17:50:22.304383+00
c5f95b84-5a65-48a5-b117-2380a8720287	rumah-ekspos-kamboja	Rumah Ekspos Kamboja	Subang	\N	\N	0.2649	0.2649	24	f	2026-11-09 17:50:22.304383+00
8110fc4a-6649-4c8a-8f5d-c9c6fb67cb4d	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Kota Sukabumi	\N	0.3904	0.3721	0.3812	25	f	2026-11-09 17:50:22.304383+00
dccd9ddc-9603-43bb-ab49-b0c13b13704e	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Bandung	\N	0.35	0.3808	0.3654	26	f	2026-11-09 17:50:22.304383+00
8ce471af-76db-40a6-988e-63d3a63aa64b	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Bandung Barat	\N	0.3635	0.3635	0.3635	27	f	2026-11-09 17:50:22.304383+00
d20a1522-120a-467a-a6d2-ca66c0f2116f	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Bekasi	\N	0.6596	0.2683	0.4639	6	t	2026-11-09 17:50:22.304383+00
f22f7e1e-59e8-4339-846e-1d69a75d3442	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Bogor	\N	0.525	0.3288	0.4269	17	f	2026-11-09 17:50:22.304383+00
e2c77c09-de58-4932-ad25-1378f3501eb1	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Ciamis	\N	0.5115	0.4327	0.4721	4	t	2026-11-09 17:50:22.304383+00
7f620ec4-05ea-4c7f-b20d-ec211f8e61e0	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Cianjur	\N	0.4038	0.3981	0.401	21	f	2026-11-09 17:50:22.304383+00
79484138-e201-4834-9670-94ce8856fd58	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Cirebon	\N	0.6327	0.2423	0.4375	12	f	2026-11-09 17:50:22.304383+00
9d2f1908-408f-4309-9c16-2300178b8d41	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Garut	\N	0.3769	0.4154	0.3962	22	f	2026-11-09 17:50:22.304383+00
1bb0a344-d084-4617-adf9-a10d5a8db057	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Indramayu	\N	0.7	0.225	0.4625	7	t	2026-11-09 17:50:22.304383+00
f07c35cf-3492-4223-813d-fd58fb635780	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Karawang	\N	0.6731	0.2596	0.4663	5	t	2026-11-09 17:50:22.304383+00
ebc831ac-1f11-418e-8645-63ece40c9c32	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Kota Bandung	\N	0.4442	0.3375	0.3909	23	f	2026-11-09 17:50:22.304383+00
897151f2-87ae-422b-87be-d9639b5a2ecb	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Kota Tasikmalaya	\N	0.4577	0.45	0.4538	8	f	2026-11-09 17:50:22.304383+00
8de110fc-f269-4f90-9219-38e30880a227	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Kota Banjar	\N	0.5923	0.424	0.5082	1	t	2026-11-09 17:50:22.304383+00
8e949659-93da-406e-92f5-c5d744ed949f	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Kota Bekasi	\N	0.6865	0.2769	0.4817	2	t	2026-11-09 17:50:22.304383+00
d841be28-fbd3-45e5-b4be-330728df3e12	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Kota Bogor	\N	0.4981	0.3202	0.4091	20	f	2026-11-09 17:50:22.304383+00
e3da90f0-82cd-4cbf-8a84-dbee8fcb1a3b	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Kota Cimahi	\N	0.4173	0.3462	0.3817	24	f	2026-11-09 17:50:22.304383+00
8a4036c4-15d1-4b45-b15f-0ec0a2c7f98b	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Kota Cirebon	\N	0.6192	0.2337	0.4264	18	f	2026-11-09 17:50:22.304383+00
82796de5-cc52-4f35-b98c-caab223f5e36	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Kota Depok	\N	0.6462	0.3029	0.4745	3	t	2026-11-09 17:50:22.304383+00
b73e5bd4-7a61-4c27-a43a-3527f0d1851a	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Kuningan	\N	0.5519	0.3548	0.4534	9	f	2026-11-09 17:50:22.304383+00
20d5b008-d53c-460d-ab77-78601bd69c43	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Sukabumi	\N	0.4712	0.4067	0.4389	10	f	2026-11-09 17:50:22.304383+00
960fe544-5655-45ba-9681-4242c0a01488	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Sumedang	\N	0.5385	0.2942	0.4163	19	f	2026-11-09 17:50:22.304383+00
0aa32887-9ac8-4ebf-bbf4-53b630ca3222	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Tasikmalaya	\N	0.4308	0.4413	0.4361	14	f	2026-11-09 17:50:22.304383+00
3cbefb9a-0a7b-49a3-9536-ce59eaa24ba6	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Majalengka	\N	0.5788	0.2856	0.4322	15	f	2026-11-09 17:50:22.304383+00
18ab536a-f472-4ab4-8e06-bec0be026edd	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Pangandaran	\N	0.4846	0.3894	0.437	13	f	2026-11-09 17:50:22.304383+00
4996ab25-5de8-46a8-b5a4-1f83f2d53be4	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Purwakarta	\N	0.5654	0.3115	0.4385	11	f	2026-11-09 17:50:22.304383+00
ec9c21c3-c751-4683-9c90-1bfdba878bdd	hunian-lengkung-pelangi	Hunian Lengkung Pelangi	Subang	\N	0.6058	0.251	0.4284	16	f	2026-11-09 17:50:22.304383+00
8c55b40f-59fd-417e-912d-7fe37f9a9b45	griya-batik-bukit	Griya Batik Bukit	Kota Sukabumi	0.475	0.2603	0.7442	0.4932	15	f	2026-11-09 17:50:22.304383+00
0efa6d7a-d1ab-45bd-92c7-aeef4c71a7ac	griya-batik-bukit	Griya Batik Bukit	Bandung	0.5125	0.2334	0.7615	0.5025	14	f	2026-11-09 17:50:22.304383+00
3a1cadf2-9862-4f75-9a02-9d8241540c5c	griya-batik-bukit	Griya Batik Bukit	Bandung Barat	0.4375	0.2423	0.7269	0.4689	17	f	2026-11-09 17:50:22.304383+00
20d22969-8138-48e2-9bc3-5d432823716c	griya-batik-bukit	Griya Batik Bukit	Bekasi	0.35	0.4398	0.5365	0.4421	22	f	2026-11-09 17:50:22.304383+00
a2935be5-e4b5-4ebb-97e8-863eac08a1fa	griya-batik-bukit	Griya Batik Bukit	Bogor	0.6375	0.35	0.6577	0.5484	8	f	2026-11-09 17:50:22.304383+00
8de3c5d5-aed4-49f7-9a1f-8a1b14ac96d6	griya-batik-bukit	Griya Batik Bukit	Ciamis	0.575	0.341	0.8654	0.5938	2	t	2026-11-09 17:50:22.304383+00
4028fd65-3f46-4487-8da8-23341b685f93	griya-batik-bukit	Griya Batik Bukit	Cianjur	0.5875	0.2692	0.7962	0.551	7	t	2026-11-09 17:50:22.304383+00
b0b9fd18-164c-466a-9a29-4f959f6f1f1b	griya-batik-bukit	Griya Batik Bukit	Cirebon	0.4	0.4218	0.4846	0.4355	24	f	2026-11-09 17:50:22.304383+00
7cdd47a4-003b-4f74-b4de-fec4b7b408b1	griya-batik-bukit	Griya Batik Bukit	Garut	0.5375	0.2513	0.8308	0.5399	10	f	2026-11-09 17:50:22.304383+00
857171b6-2ea4-4a4e-9b55-d66e38f2b679	griya-batik-bukit	Griya Batik Bukit	Indramayu	0.325	0.4667	0.45	0.4139	27	f	2026-11-09 17:50:22.304383+00
6d405c28-2b9a-4903-af63-8095d851f88b	griya-batik-bukit	Griya Batik Bukit	Karawang	0.3375	0.4488	0.5192	0.4352	25	f	2026-11-09 17:50:22.304383+00
fb5fcaef-1f07-4be7-b5cf-ea74cd0d8aa5	griya-batik-bukit	Griya Batik Bukit	Kota Bandung	0.3625	0.2962	0.675	0.4446	21	f	2026-11-09 17:50:22.304383+00
52967449-00c2-4392-992f-0bc6b16163bf	griya-batik-bukit	Griya Batik Bukit	Kota Tasikmalaya	0.625	0.3052	0.9	0.6101	1	t	2026-11-09 17:50:22.304383+00
4d42879c-a351-4126-a02e-63191fc542e8	griya-batik-bukit	Griya Batik Bukit	Kota Banjar	0.4875	0.3949	0.8481	0.5768	4	t	2026-11-09 17:50:22.304383+00
ef94ac92-3513-4017-9069-97f3c031664c	griya-batik-bukit	Griya Batik Bukit	Kota Bekasi	0.3875	0.4577	0.5538	0.4664	18	f	2026-11-09 17:50:22.304383+00
a7773755-c53e-4d0e-bc3a-e661d87e4504	griya-batik-bukit	Griya Batik Bukit	Kota Bogor	0.65	0.3321	0.6404	0.5408	9	f	2026-11-09 17:50:22.304383+00
deb8c5ca-5dc9-417a-9a39-d8e6968112fe	griya-batik-bukit	Griya Batik Bukit	Kota Cimahi	0.375	0.2782	0.6923	0.4485	20	f	2026-11-09 17:50:22.304383+00
2f59fedc-ffec-49ac-a0e4-d2686f6048b4	griya-batik-bukit	Griya Batik Bukit	Kota Cirebon	0.425	0.4128	0.4673	0.4351	26	f	2026-11-09 17:50:22.304383+00
96e51eb4-9bef-4fd2-8a2b-37eedd8b49fa	griya-batik-bukit	Griya Batik Bukit	Kota Depok	0.55	0.4308	0.6058	0.5289	11	f	2026-11-09 17:50:22.304383+00
0d7ddd85-9820-40db-9883-01653531a58b	griya-batik-bukit	Griya Batik Bukit	Kuningan	0.5	0.368	0.7096	0.5259	12	f	2026-11-09 17:50:22.304383+00
b2b7bc10-d810-49f1-a7f9-8d5b86c1a3ff	griya-batik-bukit	Griya Batik Bukit	Sukabumi	0.6	0.3141	0.8135	0.5759	5	t	2026-11-09 17:50:22.304383+00
60ff4226-99aa-4898-a084-a1409d63c43f	griya-batik-bukit	Griya Batik Bukit	Sumedang	0.45	0.359	0.5885	0.4658	19	f	2026-11-09 17:50:22.304383+00
a28399c4-5297-46bf-b89c-b26bba3360b0	griya-batik-bukit	Griya Batik Bukit	Tasikmalaya	0.5625	0.2872	0.8827	0.5775	3	t	2026-11-09 17:50:22.304383+00
e5c52032-fdaa-4150-9d90-bb6ed5e0be4e	griya-batik-bukit	Griya Batik Bukit	Majalengka	0.4625	0.3859	0.5712	0.4732	16	f	2026-11-09 17:50:22.304383+00
4a97f358-7497-4ab5-9c7c-66c988749a36	griya-batik-bukit	Griya Batik Bukit	Pangandaran	0.6125	0.3231	0.7788	0.5715	6	t	2026-11-09 17:50:22.304383+00
dcb7ddc1-0b7e-4724-a5b9-a4252af89f36	griya-batik-bukit	Griya Batik Bukit	Purwakarta	0.525	0.377	0.6231	0.5083	13	f	2026-11-09 17:50:22.304383+00
3de1a510-5933-49c3-93d7-f4f52eca0403	griya-batik-bukit	Griya Batik Bukit	Subang	0.4125	0.4039	0.5019	0.4394	23	f	2026-11-09 17:50:22.304383+00
34132bc8-ed4a-45e2-8d29-48ce4210c5ab	rumah-teduh-lavender	Rumah Teduh Lavender	Kota Sukabumi	0.5115	0.251	0.3928	0.3851	16	f	2026-11-09 17:50:22.304383+00
62c0af68-8e4b-43c4-b2a5-16cda90075d9	rumah-teduh-lavender	Rumah Teduh Lavender	Bandung	0.5519	0.225	0.4019	0.3929	14	f	2026-11-09 17:50:22.304383+00
7a85fec0-f9b3-4aa9-84f8-ea6ec7d26554	rumah-teduh-lavender	Rumah Teduh Lavender	Bandung Barat	0.4712	0.2337	0.3837	0.3628	22	f	2026-11-09 17:50:22.304383+00
64d2eb8d-4b6b-446c-ab25-34befc1d7b20	rumah-teduh-lavender	Rumah Teduh Lavender	Bekasi	0.3769	0.424	0.2832	0.3614	23	f	2026-11-09 17:50:22.304383+00
2298eb25-5749-44a1-a34e-578cff11701d	rumah-teduh-lavender	Rumah Teduh Lavender	Bogor	0.6865	0.3375	0.3471	0.4571	5	t	2026-11-09 17:50:22.304383+00
7474943c-3d5f-40d3-addc-ffc2257557b3	rumah-teduh-lavender	Rumah Teduh Lavender	Ciamis	0.6192	0.3288	0.4567	0.4683	2	t	2026-11-09 17:50:22.304383+00
800e4bb4-53ef-4c22-a22c-1787cfbe4011	rumah-teduh-lavender	Rumah Teduh Lavender	Cianjur	0.6327	0.2596	0.4202	0.4375	10	f	2026-11-09 17:50:22.304383+00
e880f06d-1538-4555-85dc-733155a28add	rumah-teduh-lavender	Rumah Teduh Lavender	Cirebon	0.4308	0.4067	0.2558	0.3644	21	f	2026-11-09 17:50:22.304383+00
f148b97e-cdc2-4dee-8304-401843204935	rumah-teduh-lavender	Rumah Teduh Lavender	Garut	0.5788	0.2423	0.4385	0.4199	12	f	2026-11-09 17:50:22.304383+00
a58251b2-204d-456e-ad87-9febfa3c9457	rumah-teduh-lavender	Rumah Teduh Lavender	Indramayu	0.35	0.45	0.2375	0.3458	25	f	2026-11-09 17:50:22.304383+00
c0f07e25-c63d-4246-9a09-5b29cf60d337	rumah-teduh-lavender	Rumah Teduh Lavender	Karawang	0.3635	0.4327	0.274	0.3567	24	f	2026-11-09 17:50:22.304383+00
8c5b2f2d-f34d-4ae4-9303-23fb47c22e34	rumah-teduh-lavender	Rumah Teduh Lavender	Kota Bandung	0.3904	0.2856	0.3562	0.3441	27	f	2026-11-09 17:50:22.304383+00
090e6e4c-c358-4d39-b25d-00113fec24c8	rumah-teduh-lavender	Rumah Teduh Lavender	Kota Tasikmalaya	0.6731	0.2942	0.475	0.4808	1	t	2026-11-09 17:50:22.304383+00
645a2530-4149-4038-839f-fe0601dd0672	rumah-teduh-lavender	Rumah Teduh Lavender	Kota Banjar	0.525	0.3808	0.4476	0.4511	7	t	2026-11-09 17:50:22.304383+00
6c4f87a1-3186-455f-b6d5-9108e7fc30d5	rumah-teduh-lavender	Rumah Teduh Lavender	Kota Bekasi	0.4173	0.4413	0.2923	0.3837	17	f	2026-11-09 17:50:22.304383+00
bbec56c5-a9ab-41a9-8e47-5653f95c7587	rumah-teduh-lavender	Rumah Teduh Lavender	Kota Bogor	0.7	0.3202	0.338	0.4527	6	t	2026-11-09 17:50:22.304383+00
06ea6f84-2dab-49f6-b010-c5d7e29c4df3	rumah-teduh-lavender	Rumah Teduh Lavender	Kota Cimahi	0.4038	0.2683	0.3654	0.3458	25	f	2026-11-09 17:50:22.304383+00
fb65184c-747b-40b0-84f1-6f47cec2d6c4	rumah-teduh-lavender	Rumah Teduh Lavender	Kota Cirebon	0.4577	0.3981	0.2466	0.3675	19	f	2026-11-09 17:50:22.304383+00
73614118-501a-410a-b37c-cfcc8c9d322e	rumah-teduh-lavender	Rumah Teduh Lavender	Kota Depok	0.5923	0.4154	0.3197	0.4425	9	f	2026-11-09 17:50:22.304383+00
1d0996c9-28e7-43c6-83a9-8002469fad0a	rumah-teduh-lavender	Rumah Teduh Lavender	Kuningan	0.5385	0.3548	0.3745	0.4226	11	f	2026-11-09 17:50:22.304383+00
18cf18b2-c72f-477f-9366-a0bab05645c9	rumah-teduh-lavender	Rumah Teduh Lavender	Sukabumi	0.6462	0.3029	0.4293	0.4595	4	t	2026-11-09 17:50:22.304383+00
acb06744-ad2e-49fb-8a44-afa3549cb88a	rumah-teduh-lavender	Rumah Teduh Lavender	Sumedang	0.4846	0.3462	0.3106	0.3804	18	f	2026-11-09 17:50:22.304383+00
55bd4b7e-0727-4738-bd1c-3620bf4a3e23	rumah-teduh-lavender	Rumah Teduh Lavender	Tasikmalaya	0.6058	0.2769	0.4659	0.4495	8	f	2026-11-09 17:50:22.304383+00
e0533225-ee14-4756-b477-5f0ccacb7379	rumah-teduh-lavender	Rumah Teduh Lavender	Majalengka	0.4981	0.3721	0.3014	0.3905	15	f	2026-11-09 17:50:22.304383+00
3dd08982-b497-4183-897c-06deb92fe9ee	rumah-teduh-lavender	Rumah Teduh Lavender	Pangandaran	0.6596	0.3115	0.4111	0.4607	3	t	2026-11-09 17:50:22.304383+00
78029bdd-8197-4ac1-b0e8-83961d4fb2ed	rumah-teduh-lavender	Rumah Teduh Lavender	Purwakarta	0.5654	0.3635	0.3288	0.4192	13	f	2026-11-09 17:50:22.304383+00
b49342c7-1991-48e1-b5b3-c8a125539a7a	rumah-teduh-lavender	Rumah Teduh Lavender	Subang	0.4442	0.3894	0.2649	0.3662	20	f	2026-11-09 17:50:22.304383+00
3ce9dc21-3013-431d-a0d6-52ab0b2b8da1	rumah-bayu-asri	Rumah Bayu Asri	Kota Sukabumi	0.5481	0.2324	0.0827	0.2877	21	f	2026-11-09 17:50:22.304383+00
5375db12-1005-4d75-aa6e-bd4d08c17b54	rumah-bayu-asri	Rumah Bayu Asri	Bandung	0.5913	0.2084	0.0846	0.2948	20	f	2026-11-09 17:50:22.304383+00
555249ab-6cfd-44c4-bf69-ffaad100309b	rumah-bayu-asri	Rumah Bayu Asri	Bandung Barat	0.5048	0.2164	0.0808	0.2673	25	f	2026-11-09 17:50:22.304383+00
216c4c2d-2182-46a8-b512-3d23052112a4	rumah-bayu-asri	Rumah Bayu Asri	Bekasi	0.4038	0.3927	0.0596	0.2854	22	f	2026-11-09 17:50:22.304383+00
d4099e57-16b7-4527-98e4-d009ae4e2d24	rumah-bayu-asri	Rumah Bayu Asri	Bogor	0.7356	0.3125	0.0731	0.3737	1	t	2026-11-09 17:50:22.304383+00
86c4596c-26bf-4c66-aa49-1ecea5548061	rumah-bayu-asri	Rumah Bayu Asri	Ciamis	0.6635	0.3045	0.0962	0.3547	6	t	2026-11-09 17:50:22.304383+00
31a8e0e8-800e-41ae-976a-2819f0375064	rumah-bayu-asri	Rumah Bayu Asri	Cianjur	0.6779	0.2404	0.0885	0.3356	10	f	2026-11-09 17:50:22.304383+00
d91be62c-34b5-4dca-abbe-d74450541278	rumah-bayu-asri	Rumah Bayu Asri	Cirebon	0.4615	0.3766	0.0538	0.2973	19	f	2026-11-09 17:50:22.304383+00
47effedc-e194-43bf-83f7-e7ef1db1de12	rumah-bayu-asri	Rumah Bayu Asri	Garut	0.6202	0.2244	0.0923	0.3123	14	f	2026-11-09 17:50:22.304383+00
0b80dd4e-9a45-4ced-8bdb-f4e8ea6d9f14	rumah-bayu-asri	Rumah Bayu Asri	Indramayu	0.375	0.4167	0.05	0.2806	24	f	2026-11-09 17:50:22.304383+00
5b5025cb-00c9-4650-bc69-041e004c1e2b	rumah-bayu-asri	Rumah Bayu Asri	Karawang	0.3894	0.4007	0.0577	0.2826	23	f	2026-11-09 17:50:22.304383+00
ebca77e6-3c6a-435c-8630-fab849c0f8fb	rumah-bayu-asri	Rumah Bayu Asri	Kota Bandung	0.4183	0.2644	0.075	0.2526	27	f	2026-11-09 17:50:22.304383+00
7ff4ada1-00f7-42fb-ad30-9804648d4be6	rumah-bayu-asri	Rumah Bayu Asri	Kota Tasikmalaya	0.7212	0.2725	0.1	0.3645	3	t	2026-11-09 17:50:22.304383+00
176b828e-c940-452e-b023-883e61efabd6	rumah-bayu-asri	Rumah Bayu Asri	Kota Banjar	0.5625	0.3526	0.0942	0.3364	9	f	2026-11-09 17:50:22.304383+00
da896969-48c8-438e-9de0-93dd8eb21c0c	rumah-bayu-asri	Rumah Bayu Asri	Kota Bekasi	0.4471	0.4087	0.0615	0.3058	15	f	2026-11-09 17:50:22.304383+00
9df2465e-f838-4c72-ab4f-d67677c073ec	rumah-bayu-asri	Rumah Bayu Asri	Kota Bogor	0.75	0.2965	0.0712	0.3726	2	t	2026-11-09 17:50:22.304383+00
da9505ea-2615-4eae-b89e-d2f99aee90fe	rumah-bayu-asri	Rumah Bayu Asri	Kota Cimahi	0.4327	0.2484	0.0769	0.2527	26	f	2026-11-09 17:50:22.304383+00
f867a757-fe73-46b1-8114-c649bd2c4a02	rumah-bayu-asri	Rumah Bayu Asri	Kota Cirebon	0.4904	0.3686	0.0519	0.3036	16	f	2026-11-09 17:50:22.304383+00
571d78e3-5c2f-45f8-9a9b-bfcbcc5993a7	rumah-bayu-asri	Rumah Bayu Asri	Kota Depok	0.6346	0.3846	0.0673	0.3622	4	t	2026-11-09 17:50:22.304383+00
fff9122e-ac9d-4256-acc6-bd1e444288cb	rumah-bayu-asri	Rumah Bayu Asri	Kuningan	0.5769	0.3286	0.0788	0.3281	12	f	2026-11-09 17:50:22.304383+00
8efce8ca-43b8-42bc-9a78-44860d8c9555	rumah-bayu-asri	Rumah Bayu Asri	Sukabumi	0.6923	0.2805	0.0904	0.3544	7	t	2026-11-09 17:50:22.304383+00
b341578a-3c4a-4ef5-8e6b-fc9e2aab1fc7	rumah-bayu-asri	Rumah Bayu Asri	Sumedang	0.5192	0.3205	0.0654	0.3017	17	f	2026-11-09 17:50:22.304383+00
2c0eb7ae-a3b4-49a2-9983-9b0e7292acd4	rumah-bayu-asri	Rumah Bayu Asri	Tasikmalaya	0.649	0.2564	0.0981	0.3345	11	f	2026-11-09 17:50:22.304383+00
3a53588e-ea9b-47ec-9fa3-fd728f91c36d	rumah-bayu-asri	Rumah Bayu Asri	Majalengka	0.5337	0.3446	0.0635	0.3139	13	f	2026-11-09 17:50:22.304383+00
8c8c7530-245e-4824-bda7-54f86b4d5aa9	rumah-bayu-asri	Rumah Bayu Asri	Pangandaran	0.7067	0.2885	0.0865	0.3606	5	t	2026-11-09 17:50:22.304383+00
98216662-8543-486b-8db8-3ff0ab1f372b	rumah-bayu-asri	Rumah Bayu Asri	Purwakarta	0.6058	0.3366	0.0692	0.3372	8	f	2026-11-09 17:50:22.304383+00
34ec826a-e0eb-4b38-a8b9-ec8ca20dbe07	rumah-bayu-asri	Rumah Bayu Asri	Subang	0.476	0.3606	0.0558	0.2974	18	f	2026-11-09 17:50:22.304383+00
db32ae0c-24b6-488b-b19d-a9266dfa3617	rumah-hening-kencana	Rumah Hening Kencana	Kota Sukabumi	0.5237	0.2719	0.4135	0.403	17	f	2026-11-09 17:50:22.304383+00
af15ba84-1f9c-4a35-bd70-cd2b7a6f2417	rumah-hening-kencana	Rumah Hening Kencana	Bandung	0.5651	0.2438	0.4231	0.4106	14	f	2026-11-09 17:50:22.304383+00
669ad038-e81d-456d-a4ef-5f3125f1b610	rumah-hening-kencana	Rumah Hening Kencana	Bandung Barat	0.4824	0.2531	0.4038	0.3798	23	f	2026-11-09 17:50:22.304383+00
8db57b8c-2841-4675-93fd-8769d6a0800b	rumah-hening-kencana	Rumah Hening Kencana	Bekasi	0.3859	0.4594	0.2981	0.3811	22	f	2026-11-09 17:50:22.304383+00
e3cb0734-725a-45cd-bb77-08cab2009185	rumah-hening-kencana	Rumah Hening Kencana	Bogor	0.7029	0.3656	0.3654	0.478	5	t	2026-11-09 17:50:22.304383+00
efc73965-8e4e-47c3-98a5-b22f99bd03ec	rumah-hening-kencana	Rumah Hening Kencana	Ciamis	0.634	0.3562	0.4808	0.4903	2	t	2026-11-09 17:50:22.304383+00
b4af7804-916b-4bec-a7c2-70576348c404	rumah-hening-kencana	Rumah Hening Kencana	Cianjur	0.6478	0.2812	0.4423	0.4571	10	f	2026-11-09 17:50:22.304383+00
bf436c00-656c-4aee-acd5-da928c4b303a	rumah-hening-kencana	Rumah Hening Kencana	Cirebon	0.441	0.4406	0.2692	0.3836	21	f	2026-11-09 17:50:22.304383+00
e97a33e4-ec57-43c7-a1c9-432e2fdd875d	rumah-hening-kencana	Rumah Hening Kencana	Garut	0.5927	0.2625	0.4615	0.4389	13	f	2026-11-09 17:50:22.304383+00
01c4c2aa-9628-448c-a901-5331382c65cf	rumah-hening-kencana	Rumah Hening Kencana	Indramayu	0.3584	0.4875	0.25	0.3653	25	f	2026-11-09 17:50:22.304383+00
eb0be3b0-c96a-4ffa-abc4-948cc345d5d5	rumah-hening-kencana	Rumah Hening Kencana	Karawang	0.3721	0.4688	0.2885	0.3764	24	f	2026-11-09 17:50:22.304383+00
f8219b1d-3b81-48b7-bb51-d9e4ec90d8ad	rumah-hening-kencana	Rumah Hening Kencana	Kota Bandung	0.3997	0.3094	0.375	0.3614	27	f	2026-11-09 17:50:22.304383+00
f1bcbddc-8e65-4da1-89c5-5de439079744	rumah-hening-kencana	Rumah Hening Kencana	Kota Tasikmalaya	0.6891	0.3188	0.5	0.5026	1	t	2026-11-09 17:50:22.304383+00
7c8ee97f-c207-4ef5-aa49-5558cc951581	rumah-hening-kencana	Rumah Hening Kencana	Kota Banjar	0.5375	0.4125	0.4712	0.4737	6	t	2026-11-09 17:50:22.304383+00
93fdfe05-3ca3-469d-839d-e4fc8b434eb0	rumah-hening-kencana	Rumah Hening Kencana	Kota Bekasi	0.4273	0.4781	0.3077	0.4044	16	f	2026-11-09 17:50:22.304383+00
d2ceb80b-eb69-482a-b6ea-3516baa862e4	rumah-hening-kencana	Rumah Hening Kencana	Kota Bogor	0.7167	0.3469	0.3558	0.4731	7	t	2026-11-09 17:50:22.304383+00
432aaf99-02b9-4a2f-8e19-934b48104d29	rumah-hening-kencana	Rumah Hening Kencana	Kota Cimahi	0.4135	0.2906	0.3846	0.3629	26	f	2026-11-09 17:50:22.304383+00
e9e0725d-7ab7-4c37-b183-d94b69318b31	rumah-hening-kencana	Rumah Hening Kencana	Kota Cirebon	0.4686	0.4312	0.2596	0.3865	19	f	2026-11-09 17:50:22.304383+00
82f25f42-d7a6-46e0-863e-f4f14953068c	rumah-hening-kencana	Rumah Hening Kencana	Kota Depok	0.6064	0.45	0.3365	0.4643	9	f	2026-11-09 17:50:22.304383+00
634ece16-ccde-4270-b84c-7e8848f5b7bc	rumah-hening-kencana	Rumah Hening Kencana	Kuningan	0.5513	0.3844	0.3942	0.4433	11	f	2026-11-09 17:50:22.304383+00
3c187478-200f-4da5-bdb7-2d249487e13c	rumah-hening-kencana	Rumah Hening Kencana	Sukabumi	0.6616	0.3281	0.4519	0.4805	4	t	2026-11-09 17:50:22.304383+00
1802fbe8-6e61-4b99-8494-b551c3d250ed	rumah-hening-kencana	Rumah Hening Kencana	Sumedang	0.4962	0.375	0.3269	0.3994	18	f	2026-11-09 17:50:22.304383+00
9aacc129-1bcd-41c3-805b-2af830244467	rumah-hening-kencana	Rumah Hening Kencana	Tasikmalaya	0.6202	0.3	0.4904	0.4702	8	f	2026-11-09 17:50:22.304383+00
dfa40cce-e6e5-48f2-8c2f-c4083b690066	rumah-hening-kencana	Rumah Hening Kencana	Majalengka	0.51	0.4031	0.3173	0.4101	15	f	2026-11-09 17:50:22.304383+00
986a0f06-7900-49d1-bbb5-9c77e1af5422	rumah-hening-kencana	Rumah Hening Kencana	Pangandaran	0.6754	0.3375	0.4327	0.4818	3	t	2026-11-09 17:50:22.304383+00
efce2922-c414-480a-ac78-ee75be3041a5	rumah-hening-kencana	Rumah Hening Kencana	Purwakarta	0.5789	0.3938	0.3462	0.4396	12	f	2026-11-09 17:50:22.304383+00
63295802-3cd8-4ac1-a251-845286765293	rumah-hening-kencana	Rumah Hening Kencana	Subang	0.4548	0.4219	0.2788	0.3852	20	f	2026-11-09 17:50:22.304383+00
45ec5fc3-527d-450f-a282-339bfbd66fb5	hunian-pesisir-lestari	Hunian Pesisir Lestari	Kota Sukabumi	0.6212	0.3904	0.3721	0.4612	22	f	2026-11-09 17:50:22.304383+00
71015eed-ff18-4be2-9186-b5a81b273a47	hunian-pesisir-lestari	Hunian Pesisir Lestari	Bandung	0.6702	0.35	0.3808	0.467	18	f	2026-11-09 17:50:22.304383+00
218becb2-e56f-4e6b-82fe-c6fb2279dc37	hunian-pesisir-lestari	Hunian Pesisir Lestari	Bandung Barat	0.5721	0.3635	0.3635	0.433	25	f	2026-11-09 17:50:22.304383+00
6e46e517-ae3d-4114-a2aa-58c2b6906cff	hunian-pesisir-lestari	Hunian Pesisir Lestari	Bekasi	0.4577	0.6596	0.2683	0.4619	21	f	2026-11-09 17:50:22.304383+00
6ec0b895-06e0-4599-8bc8-64a6a0092d25	hunian-pesisir-lestari	Hunian Pesisir Lestari	Bogor	0.8337	0.525	0.3288	0.5625	3	t	2026-11-09 17:50:22.304383+00
d58b8d0a-7794-478a-8bc2-955b717a3670	hunian-pesisir-lestari	Hunian Pesisir Lestari	Ciamis	0.7519	0.5115	0.4327	0.5654	2	t	2026-11-09 17:50:22.304383+00
d452c551-f02d-432a-93e8-2982966e3f6d	hunian-pesisir-lestari	Hunian Pesisir Lestari	Cianjur	0.7683	0.4038	0.3981	0.5234	10	f	2026-11-09 17:50:22.304383+00
f94c7b12-58c8-479e-8daf-f780a36d909b	hunian-pesisir-lestari	Hunian Pesisir Lestari	Cirebon	0.5231	0.6327	0.2423	0.466	19	f	2026-11-09 17:50:22.304383+00
6b8bd293-21a8-4e6a-a61f-99e66c058898	hunian-pesisir-lestari	Hunian Pesisir Lestari	Garut	0.7029	0.3769	0.4154	0.4984	13	f	2026-11-09 17:50:22.304383+00
1d674b1b-a8d4-4a66-b88f-384ab18107f4	hunian-pesisir-lestari	Hunian Pesisir Lestari	Indramayu	0.425	0.7	0.225	0.45	24	f	2026-11-09 17:50:22.304383+00
e5394253-01d3-4a0f-8129-7bf4fb2b67e7	hunian-pesisir-lestari	Hunian Pesisir Lestari	Karawang	0.4413	0.6731	0.2596	0.458	23	f	2026-11-09 17:50:22.304383+00
629f9cc7-f33f-4c1b-9fb8-88a12e193472	hunian-pesisir-lestari	Hunian Pesisir Lestari	Kota Bandung	0.474	0.4442	0.3375	0.4186	26	f	2026-11-09 17:50:22.304383+00
ea84d791-9891-487f-a4ca-d6eaf969327e	hunian-pesisir-lestari	Hunian Pesisir Lestari	Kota Tasikmalaya	0.8173	0.4577	0.45	0.575	1	t	2026-11-09 17:50:22.304383+00
c28ef539-d977-45b5-88ee-8ca2084939e1	hunian-pesisir-lestari	Hunian Pesisir Lestari	Kota Banjar	0.6375	0.5923	0.424	0.5513	8	f	2026-11-09 17:50:22.304383+00
f77613d9-3551-40ad-a74a-cd8d76bbc9e7	hunian-pesisir-lestari	Hunian Pesisir Lestari	Kota Bekasi	0.5067	0.6865	0.2769	0.4901	14	f	2026-11-09 17:50:22.304383+00
cff59b74-2fe2-4890-bbc6-7a04f6ed91df	hunian-pesisir-lestari	Hunian Pesisir Lestari	Kota Bogor	0.85	0.4981	0.3202	0.5561	5	t	2026-11-09 17:50:22.304383+00
0c0fc22f-f7de-48f1-bcfd-64b611316f70	hunian-pesisir-lestari	Hunian Pesisir Lestari	Kota Cimahi	0.4904	0.4173	0.3462	0.4179	27	f	2026-11-09 17:50:22.304383+00
49305b4d-17ea-4883-95b4-4ea29cfda35a	hunian-pesisir-lestari	Hunian Pesisir Lestari	Kota Cirebon	0.5558	0.6192	0.2337	0.4696	17	f	2026-11-09 17:50:22.304383+00
6b6676c1-64f1-4959-83ab-4021247da72f	hunian-pesisir-lestari	Hunian Pesisir Lestari	Kota Depok	0.7192	0.6462	0.3029	0.5561	5	t	2026-11-09 17:50:22.304383+00
28b2b70a-77be-4d7e-a16d-5671a05af72c	hunian-pesisir-lestari	Hunian Pesisir Lestari	Kuningan	0.6538	0.5519	0.3548	0.5202	12	f	2026-11-09 17:50:22.304383+00
872966c3-29d7-4e52-8633-9f416aa120af	hunian-pesisir-lestari	Hunian Pesisir Lestari	Sukabumi	0.7846	0.4712	0.4067	0.5542	7	t	2026-11-09 17:50:22.304383+00
321f1e94-f19d-4133-85e3-784b0a462f22	hunian-pesisir-lestari	Hunian Pesisir Lestari	Sumedang	0.5885	0.5385	0.2942	0.4737	16	f	2026-11-09 17:50:22.304383+00
eafe3675-0281-4460-a938-9e7897e6f038	hunian-pesisir-lestari	Hunian Pesisir Lestari	Tasikmalaya	0.7356	0.4308	0.4413	0.5359	9	f	2026-11-09 17:50:22.304383+00
556f069f-f89b-41e3-a1de-1fd7e5a7c700	hunian-pesisir-lestari	Hunian Pesisir Lestari	Majalengka	0.6048	0.5788	0.2856	0.4897	15	f	2026-11-09 17:50:22.304383+00
b5b911c9-f106-4d05-98ae-851a16e6e797	hunian-pesisir-lestari	Hunian Pesisir Lestari	Pangandaran	0.801	0.4846	0.3894	0.5583	4	t	2026-11-09 17:50:22.304383+00
75e684a6-bae4-41c6-8167-bb7daf83cfc6	hunian-pesisir-lestari	Hunian Pesisir Lestari	Purwakarta	0.6865	0.5654	0.3115	0.5212	11	f	2026-11-09 17:50:22.304383+00
b744b35e-99e7-45f6-976e-beb6930c59ae	hunian-pesisir-lestari	Hunian Pesisir Lestari	Subang	0.5394	0.6058	0.251	0.4654	20	f	2026-11-09 17:50:22.304383+00
f1383055-26ff-49f6-b0ff-f296a5aa25a9	hunian-presisi-cempaka	Hunian Presisi Cempaka	Kota Sukabumi	0.6029	0.251	0.2274	0.3604	18	f	2026-11-09 17:50:22.304383+00
8362303d-152b-46b6-8422-4778aa24e31d	hunian-presisi-cempaka	Hunian Presisi Cempaka	Bandung	0.6505	0.225	0.2327	0.3694	15	f	2026-11-09 17:50:22.304383+00
32fcc1f4-03e8-4cf7-881f-210ef3dd07a4	hunian-presisi-cempaka	Hunian Presisi Cempaka	Bandung Barat	0.5553	0.2337	0.2221	0.337	24	f	2026-11-09 17:50:22.304383+00
42a41f80-464e-44f1-9686-8afe6666e65d	hunian-presisi-cempaka	Hunian Presisi Cempaka	Bekasi	0.4442	0.424	0.1639	0.3441	22	f	2026-11-09 17:50:22.304383+00
18dfced6-3dee-447b-b682-25488b2ee54e	hunian-presisi-cempaka	Hunian Presisi Cempaka	Bogor	0.8091	0.3375	0.201	0.4492	2	t	2026-11-09 17:50:22.304383+00
c9536e21-0e53-4ed7-8a8a-d5b1a09ac1e3	hunian-presisi-cempaka	Hunian Presisi Cempaka	Ciamis	0.7298	0.3288	0.2644	0.441	5	t	2026-11-09 17:50:22.304383+00
cd599437-45bd-4b24-89bf-7c33aa382a04	hunian-presisi-cempaka	Hunian Presisi Cempaka	Cianjur	0.7457	0.2596	0.2433	0.4162	10	f	2026-11-09 17:50:22.304383+00
908ebdd2-b9af-4f19-9148-5490cba561e3	hunian-presisi-cempaka	Hunian Presisi Cempaka	Cirebon	0.5077	0.4067	0.1481	0.3542	21	f	2026-11-09 17:50:22.304383+00
7a6c2f22-ad5b-4b0e-8b8f-92106f8f7cee	hunian-presisi-cempaka	Hunian Presisi Cempaka	Garut	0.6822	0.2423	0.2538	0.3928	13	f	2026-11-09 17:50:22.304383+00
acacc4be-bb3a-4c56-b1a8-dfd9ffc140ef	hunian-presisi-cempaka	Hunian Presisi Cempaka	Indramayu	0.4125	0.45	0.1375	0.3333	25	f	2026-11-09 17:50:22.304383+00
e6e359f5-71c5-4826-85c1-d8782aa7854a	hunian-presisi-cempaka	Hunian Presisi Cempaka	Karawang	0.4284	0.4327	0.1587	0.3399	23	f	2026-11-09 17:50:22.304383+00
ea5aca51-44e3-463d-ad62-59c69841e914	hunian-presisi-cempaka	Hunian Presisi Cempaka	Kota Bandung	0.4601	0.2856	0.2062	0.3173	27	f	2026-11-09 17:50:22.304383+00
9f95f30e-22b2-4088-a3ac-7fd0a9e39ac8	hunian-presisi-cempaka	Hunian Presisi Cempaka	Kota Tasikmalaya	0.7933	0.2942	0.275	0.4542	1	t	2026-11-09 17:50:22.304383+00
170c6db0-dc29-486a-a212-6fa33b417947	hunian-presisi-cempaka	Hunian Presisi Cempaka	Kota Banjar	0.6187	0.3808	0.2591	0.4196	9	f	2026-11-09 17:50:22.304383+00
15af5fe9-599c-4372-9e09-7dcb581be5d0	hunian-presisi-cempaka	Hunian Presisi Cempaka	Kota Bekasi	0.4918	0.4413	0.1692	0.3675	16	f	2026-11-09 17:50:22.304383+00
913471a0-6560-4953-b605-86b60cb9417b	hunian-presisi-cempaka	Hunian Presisi Cempaka	Kota Bogor	0.825	0.3202	0.1957	0.447	3	t	2026-11-09 17:50:22.304383+00
b0850eb4-3c86-4e0f-851f-95cc78ba054a	hunian-presisi-cempaka	Hunian Presisi Cempaka	Kota Cimahi	0.476	0.2683	0.2115	0.3186	26	f	2026-11-09 17:50:22.304383+00
771c769f-bedc-4e43-ae37-0c85521ac160	hunian-presisi-cempaka	Hunian Presisi Cempaka	Kota Cirebon	0.5394	0.3981	0.1428	0.3601	19	f	2026-11-09 17:50:22.304383+00
71b63ddd-726e-40a7-8510-c157f0726bbf	hunian-presisi-cempaka	Hunian Presisi Cempaka	Kota Depok	0.6981	0.4154	0.1851	0.4329	7	t	2026-11-09 17:50:22.304383+00
c2e1a296-ad95-4656-8c15-c550ddde8a2a	hunian-presisi-cempaka	Hunian Presisi Cempaka	Kuningan	0.6346	0.3548	0.2168	0.4021	12	f	2026-11-09 17:50:22.304383+00
f4d058e1-11fd-42d0-9ebb-b20d980020a2	hunian-presisi-cempaka	Hunian Presisi Cempaka	Sukabumi	0.7615	0.3029	0.2486	0.4377	6	t	2026-11-09 17:50:22.304383+00
bc2b15a8-d1ae-4b32-b188-d73a0472b2c7	hunian-presisi-cempaka	Hunian Presisi Cempaka	Sumedang	0.5712	0.3462	0.1798	0.3657	17	f	2026-11-09 17:50:22.304383+00
d18aeba8-dc0a-4a49-8685-51393266e837	hunian-presisi-cempaka	Hunian Presisi Cempaka	Tasikmalaya	0.7139	0.2769	0.2697	0.4202	8	f	2026-11-09 17:50:22.304383+00
b85fa9ce-f95a-4d9a-8f66-bae84208147d	hunian-presisi-cempaka	Hunian Presisi Cempaka	Majalengka	0.587	0.3721	0.1745	0.3779	14	f	2026-11-09 17:50:22.304383+00
3e3dcee6-7a65-4849-8da8-52e2af8a09e6	hunian-presisi-cempaka	Hunian Presisi Cempaka	Pangandaran	0.7774	0.3115	0.238	0.4423	4	t	2026-11-09 17:50:22.304383+00
7529fdcd-72eb-48d6-a316-9964c19ec7cd	hunian-presisi-cempaka	Hunian Presisi Cempaka	Purwakarta	0.6663	0.3635	0.1904	0.4067	11	f	2026-11-09 17:50:22.304383+00
4b8167d7-38a2-45aa-a65f-c76a548a978d	hunian-presisi-cempaka	Hunian Presisi Cempaka	Subang	0.5236	0.3894	0.1534	0.3554	20	f	2026-11-09 17:50:22.304383+00
bfc05fc0-c959-4e7e-982e-2621a4a261f8	hunian-washi-taman	Hunian Washi Taman	Kota Sukabumi	0.6942	0.474	0.0827	0.417	24	f	2026-11-09 17:50:22.304383+00
aeaacfce-1272-469f-b861-613403f6d036	hunian-washi-taman	Hunian Washi Taman	Bandung	0.749	0.425	0.0846	0.4196	23	f	2026-11-09 17:50:22.304383+00
7adaca78-6a3c-4b99-b3bd-b664e40b15ae	hunian-washi-taman	Hunian Washi Taman	Bandung Barat	0.6394	0.4413	0.0808	0.3872	25	f	2026-11-09 17:50:22.304383+00
3e3436d1-4739-4e10-bcd7-0b98fdb93d1e	hunian-washi-taman	Hunian Washi Taman	Bekasi	0.5115	0.801	0.0596	0.4574	20	f	2026-11-09 17:50:22.304383+00
cb5ca8ac-1c7c-458a-9d43-8ef64b40b195	hunian-washi-taman	Hunian Washi Taman	Bogor	0.9317	0.6375	0.0731	0.5474	2	t	2026-11-09 17:50:22.304383+00
cf2b7dc9-b706-4656-8d36-db9a6efc5864	hunian-washi-taman	Hunian Washi Taman	Ciamis	0.8404	0.6212	0.0962	0.5192	6	t	2026-11-09 17:50:22.304383+00
4e84e79e-b601-4df0-a7a2-d1a88ffd4bae	hunian-washi-taman	Hunian Washi Taman	Cianjur	0.8587	0.4904	0.0885	0.4792	14	f	2026-11-09 17:50:22.304383+00
bbc842fd-e48f-4549-9550-4d94892ff2a7	hunian-washi-taman	Hunian Washi Taman	Cirebon	0.5846	0.7683	0.0538	0.4689	16	f	2026-11-09 17:50:22.304383+00
65b9b602-58c7-48b8-9b45-276f9f977bcb	hunian-washi-taman	Hunian Washi Taman	Garut	0.7856	0.4577	0.0923	0.4452	22	f	2026-11-09 17:50:22.304383+00
6000535b-0eac-4db4-92e1-4aae9bc7b5ea	hunian-washi-taman	Hunian Washi Taman	Indramayu	0.475	0.85	0.05	0.4583	19	f	2026-11-09 17:50:22.304383+00
528018a9-c9c3-4e35-9ab6-064ef45167a0	hunian-washi-taman	Hunian Washi Taman	Karawang	0.4933	0.8173	0.0577	0.4561	21	f	2026-11-09 17:50:22.304383+00
6bbb16f3-834d-426f-a990-8d61554258d0	hunian-washi-taman	Hunian Washi Taman	Kota Bandung	0.5298	0.5394	0.075	0.3814	26	f	2026-11-09 17:50:22.304383+00
ae321a4e-a6e6-4d38-bcb4-ef8d12961fad	hunian-washi-taman	Hunian Washi Taman	Kota Tasikmalaya	0.9135	0.5558	0.1	0.5231	5	t	2026-11-09 17:50:22.304383+00
1a6aefff-b714-41cb-9cb4-9b6cb671c265	hunian-washi-taman	Hunian Washi Taman	Kota Banjar	0.7125	0.7192	0.0942	0.5087	8	f	2026-11-09 17:50:22.304383+00
9cc40beb-9fb8-4084-9289-36dccde3ebf5	hunian-washi-taman	Hunian Washi Taman	Kota Bekasi	0.5663	0.8337	0.0615	0.4872	11	f	2026-11-09 17:50:22.304383+00
07dc3545-421c-4b29-828e-8064bae0ecbb	hunian-washi-taman	Hunian Washi Taman	Kota Bogor	0.95	0.6048	0.0712	0.542	3	t	2026-11-09 17:50:22.304383+00
9104308d-beb1-4e7b-9d6b-60dbf6a64d3f	hunian-washi-taman	Hunian Washi Taman	Kota Cimahi	0.5481	0.5067	0.0769	0.3772	27	f	2026-11-09 17:50:22.304383+00
cf64afbb-5436-49ca-a955-37e282c10dfa	hunian-washi-taman	Hunian Washi Taman	Kota Cirebon	0.6212	0.7519	0.0519	0.475	15	f	2026-11-09 17:50:22.304383+00
0f18ca84-fd9a-4ff9-b0dc-c638f21405a6	hunian-washi-taman	Hunian Washi Taman	Kota Depok	0.8038	0.7846	0.0673	0.5519	1	t	2026-11-09 17:50:22.304383+00
bcf551cc-c94f-4b00-80df-419a47b26eb5	hunian-washi-taman	Hunian Washi Taman	Kuningan	0.7308	0.6702	0.0788	0.4933	10	f	2026-11-09 17:50:22.304383+00
dc140d5b-8ce3-4e51-926f-680225a7c448	hunian-washi-taman	Hunian Washi Taman	Sukabumi	0.8769	0.5721	0.0904	0.5131	7	t	2026-11-09 17:50:22.304383+00
18e36972-892f-4ff8-8e8a-94758d97b227	hunian-washi-taman	Hunian Washi Taman	Sumedang	0.6577	0.6538	0.0654	0.459	18	f	2026-11-09 17:50:22.304383+00
772bbe66-3c91-42fc-9c9a-d91a78fc5926	hunian-washi-taman	Hunian Washi Taman	Tasikmalaya	0.8221	0.5231	0.0981	0.4811	12	f	2026-11-09 17:50:22.304383+00
81acb39c-23a8-4929-a211-f8bdaf997cc7	hunian-washi-taman	Hunian Washi Taman	Majalengka	0.676	0.7029	0.0635	0.4808	13	f	2026-11-09 17:50:22.304383+00
55751fe6-c95a-4cfd-b82b-e95c9f9fdb02	hunian-washi-taman	Hunian Washi Taman	Pangandaran	0.8952	0.5885	0.0865	0.5234	4	t	2026-11-09 17:50:22.304383+00
6baf79f1-4cfd-44dc-b3be-cf38bb17d47b	hunian-washi-taman	Hunian Washi Taman	Purwakarta	0.7673	0.6865	0.0692	0.5077	9	f	2026-11-09 17:50:22.304383+00
d056b5bd-cf96-48b2-92cd-47fce99cf56b	hunian-washi-taman	Hunian Washi Taman	Subang	0.6029	0.7356	0.0558	0.4647	17	f	2026-11-09 17:50:22.304383+00
e39c391c-7828-4305-a7a0-761b462979cd	griya-daun-pelangi	Griya Daun Pelangi	Kota Sukabumi	0.475	0.4322	0.5788	0.4954	20	f	2026-11-09 17:50:22.304383+00
7aad9d4f-005e-4c39-9104-72bd03c88423	griya-daun-pelangi	Griya Daun Pelangi	Bandung	0.5125	0.3875	0.5923	0.4974	18	f	2026-11-09 17:50:22.304383+00
017ce060-4557-4753-ae74-2644732f9c85	griya-daun-pelangi	Griya Daun Pelangi	Bandung Barat	0.4375	0.4024	0.5654	0.4684	25	f	2026-11-09 17:50:22.304383+00
8b37c315-4145-42fd-b608-795e5a7ab0f5	griya-daun-pelangi	Griya Daun Pelangi	Bekasi	0.35	0.7303	0.4173	0.4992	17	f	2026-11-09 17:50:22.304383+00
3884c79f-1cc5-425d-b7be-bc7252d270b7	griya-daun-pelangi	Griya Daun Pelangi	Bogor	0.6375	0.5812	0.5115	0.5768	7	t	2026-11-09 17:50:22.304383+00
226fcc40-202d-4875-9bd6-61de6bc72fd9	griya-daun-pelangi	Griya Daun Pelangi	Ciamis	0.575	0.5663	0.6731	0.6048	2	t	2026-11-09 17:50:22.304383+00
0bfc71f3-06cd-434b-ae7b-972b17c39cc6	griya-daun-pelangi	Griya Daun Pelangi	Cianjur	0.5875	0.4471	0.6192	0.5513	11	f	2026-11-09 17:50:22.304383+00
b740368d-b065-428a-ad9d-d9f5b3374349	griya-daun-pelangi	Griya Daun Pelangi	Cirebon	0.4	0.7005	0.3769	0.4925	21	f	2026-11-09 17:50:22.304383+00
530707f8-39aa-4fb6-8d1f-f415b29db659	griya-daun-pelangi	Griya Daun Pelangi	Garut	0.5375	0.4173	0.6462	0.5337	13	f	2026-11-09 17:50:22.304383+00
4db76f2a-deff-4e1d-a592-06809e144bc7	griya-daun-pelangi	Griya Daun Pelangi	Indramayu	0.325	0.775	0.35	0.4833	24	f	2026-11-09 17:50:22.304383+00
ef0b4e71-9018-4921-a609-68946360d715	griya-daun-pelangi	Griya Daun Pelangi	Karawang	0.3375	0.7452	0.4038	0.4955	19	f	2026-11-09 17:50:22.304383+00
1aee55f8-cd79-4d87-b430-dfcf4eee6ff3	griya-daun-pelangi	Griya Daun Pelangi	Kota Bandung	0.3625	0.4918	0.525	0.4598	26	f	2026-11-09 17:50:22.304383+00
4332d26e-4140-4f1b-9668-f3b7a636ca5c	griya-daun-pelangi	Griya Daun Pelangi	Kota Tasikmalaya	0.625	0.5067	0.7	0.6106	1	t	2026-11-09 17:50:22.304383+00
b760a43f-8088-4dfc-8aba-8490c2572de3	griya-daun-pelangi	Griya Daun Pelangi	Kota Banjar	0.4875	0.6558	0.6596	0.601	3	t	2026-11-09 17:50:22.304383+00
368fc2f2-5860-4dce-a90e-6beca0851827	griya-daun-pelangi	Griya Daun Pelangi	Kota Bekasi	0.3875	0.7601	0.4308	0.5261	14	f	2026-11-09 17:50:22.304383+00
7f360536-b820-4f91-b8e2-edecb98b78bb	griya-daun-pelangi	Griya Daun Pelangi	Kota Bogor	0.65	0.5514	0.4981	0.5665	9	f	2026-11-09 17:50:22.304383+00
3b9751bf-5f9a-4345-a3df-50e7056be384	griya-daun-pelangi	Griya Daun Pelangi	Kota Cimahi	0.375	0.462	0.5385	0.4585	27	f	2026-11-09 17:50:22.304383+00
61a2fcf2-a4af-40ca-87c1-6337b6463484	griya-daun-pelangi	Griya Daun Pelangi	Kota Cirebon	0.425	0.6856	0.3635	0.4913	22	f	2026-11-09 17:50:22.304383+00
606cab33-55ae-4b87-9c64-01be93592693	griya-daun-pelangi	Griya Daun Pelangi	Kota Depok	0.55	0.7154	0.4712	0.5788	6	t	2026-11-09 17:50:22.304383+00
5f123f40-e386-42b2-b47b-e4bbb3fd94c7	griya-daun-pelangi	Griya Daun Pelangi	Kuningan	0.5	0.6111	0.5519	0.5543	10	f	2026-11-09 17:50:22.304383+00
e92debc0-544d-42c7-b5a6-b896e37b486b	griya-daun-pelangi	Griya Daun Pelangi	Sukabumi	0.6	0.5216	0.6327	0.5848	5	t	2026-11-09 17:50:22.304383+00
27b775be-25bc-4487-8f8e-767304c4746d	griya-daun-pelangi	Griya Daun Pelangi	Sumedang	0.45	0.5962	0.4577	0.5013	16	f	2026-11-09 17:50:22.304383+00
9458ec4a-da8a-4e30-8602-12bb342292dc	griya-daun-pelangi	Griya Daun Pelangi	Tasikmalaya	0.5625	0.4769	0.6865	0.5753	8	f	2026-11-09 17:50:22.304383+00
724d379a-825c-4a81-a862-6289e372f78a	griya-daun-pelangi	Griya Daun Pelangi	Majalengka	0.4625	0.6409	0.4442	0.5159	15	f	2026-11-09 17:50:22.304383+00
ccc62acb-986f-4160-a951-0e03e8e9afd5	griya-daun-pelangi	Griya Daun Pelangi	Pangandaran	0.6125	0.5365	0.6058	0.5849	4	t	2026-11-09 17:50:22.304383+00
1ae9613c-8b9f-472a-9eb2-70fd0a5deffa	griya-daun-pelangi	Griya Daun Pelangi	Purwakarta	0.525	0.626	0.4846	0.5452	12	f	2026-11-09 17:50:22.304383+00
8af7202a-d623-417b-a809-0af9a7f60797	griya-daun-pelangi	Griya Daun Pelangi	Subang	0.4125	0.6707	0.3904	0.4912	23	f	2026-11-09 17:50:22.304383+00
9dba9b03-a326-448c-b79f-9ff44da6c52f	kediaman-daun-telaga	Kediaman Daun Telaga	Kota Sukabumi	0.5237	0.2719	\N	0.3978	24	f	2026-11-09 17:50:22.304383+00
17fc59f4-a2ce-40eb-b639-86b6dae7a63d	kediaman-daun-telaga	Kediaman Daun Telaga	Bandung	0.5651	0.2438	\N	0.4044	23	f	2026-11-09 17:50:22.304383+00
e144e29e-b779-423a-9ced-c279f8287122	kediaman-daun-telaga	Kediaman Daun Telaga	Bandung Barat	0.4824	0.2531	\N	0.3678	25	f	2026-11-09 17:50:22.304383+00
d6a6c5e6-bf46-45ea-a21b-d7979813b634	kediaman-daun-telaga	Kediaman Daun Telaga	Bekasi	0.3859	0.4594	\N	0.4226	21	f	2026-11-09 17:50:22.304383+00
3611815e-66ef-4c90-95d7-7aa19a52694d	kediaman-daun-telaga	Kediaman Daun Telaga	Bogor	0.7029	0.3656	\N	0.5343	1	t	2026-11-09 17:50:22.304383+00
d374e8b0-a5e2-4657-9c19-cdc30be1240d	kediaman-daun-telaga	Kediaman Daun Telaga	Ciamis	0.634	0.3562	\N	0.4951	6	t	2026-11-09 17:50:22.304383+00
bf8d0379-9a52-4bda-8911-e505f75e438f	kediaman-daun-telaga	Kediaman Daun Telaga	Cianjur	0.6478	0.2812	\N	0.4645	11	f	2026-11-09 17:50:22.304383+00
ecaa4fe1-1008-4b35-90b2-883f0d4213dc	kediaman-daun-telaga	Kediaman Daun Telaga	Cirebon	0.441	0.4406	\N	0.4408	16	f	2026-11-09 17:50:22.304383+00
f22abc5c-0d01-4a0a-9803-b18fe853b1d3	kediaman-daun-telaga	Kediaman Daun Telaga	Garut	0.5927	0.2625	\N	0.4276	19	f	2026-11-09 17:50:22.304383+00
d45a2a9d-633f-493d-ac77-1d7adcada441	kediaman-daun-telaga	Kediaman Daun Telaga	Indramayu	0.3584	0.4875	\N	0.4229	20	f	2026-11-09 17:50:22.304383+00
e443d2c8-c816-4ba9-a34a-07c52af5e7d1	kediaman-daun-telaga	Kediaman Daun Telaga	Karawang	0.3721	0.4688	\N	0.4204	22	f	2026-11-09 17:50:22.304383+00
44e077ec-649a-4a1d-8d2d-9bf7620c2f4d	kediaman-daun-telaga	Kediaman Daun Telaga	Kota Bandung	0.3997	0.3094	\N	0.3545	26	f	2026-11-09 17:50:22.304383+00
2159cdf0-1464-4720-830d-681449e2000d	kediaman-daun-telaga	Kediaman Daun Telaga	Kota Tasikmalaya	0.6891	0.3188	\N	0.5039	5	t	2026-11-09 17:50:22.304383+00
1b9f45fd-e38f-4db7-b85a-dc882fa3d00c	kediaman-daun-telaga	Kediaman Daun Telaga	Kota Banjar	0.5375	0.4125	\N	0.475	9	f	2026-11-09 17:50:22.304383+00
64521df3-b009-4cb7-a3a2-3ea74adee3dc	kediaman-daun-telaga	Kediaman Daun Telaga	Kota Bekasi	0.4273	0.4781	\N	0.4527	14	f	2026-11-09 17:50:22.304383+00
9ba1d2fe-1a2b-47ed-b32f-e89f86dc5fd1	kediaman-daun-telaga	Kediaman Daun Telaga	Kota Bogor	0.7167	0.3469	\N	0.5318	2	t	2026-11-09 17:50:22.304383+00
eb4ce56d-54f0-4739-b7fb-410fcb8793fd	kediaman-daun-telaga	Kediaman Daun Telaga	Kota Cimahi	0.4135	0.2906	\N	0.3521	27	f	2026-11-09 17:50:22.304383+00
0ec0d03d-ef61-46f1-8df5-8d4cb89b4e63	kediaman-daun-telaga	Kediaman Daun Telaga	Kota Cirebon	0.4686	0.4312	\N	0.4499	15	f	2026-11-09 17:50:22.304383+00
1272c6d3-3bb5-463d-b8ab-b560a7172093	kediaman-daun-telaga	Kediaman Daun Telaga	Kota Depok	0.6064	0.45	\N	0.5282	3	t	2026-11-09 17:50:22.304383+00
f8129b20-da6f-4e46-a8a0-f96c58621d2c	kediaman-daun-telaga	Kediaman Daun Telaga	Kuningan	0.5513	0.3844	\N	0.4678	10	f	2026-11-09 17:50:22.304383+00
a8e3b584-bb67-4919-973a-711ace325be3	kediaman-daun-telaga	Kediaman Daun Telaga	Sukabumi	0.6616	0.3281	\N	0.4948	7	t	2026-11-09 17:50:22.304383+00
621eda5a-6412-4441-8d45-bc132884c604	kediaman-daun-telaga	Kediaman Daun Telaga	Sumedang	0.4962	0.375	\N	0.4356	18	f	2026-11-09 17:50:22.304383+00
3cfeb953-f093-4dc7-8a18-ae1d8b2d99b1	kediaman-daun-telaga	Kediaman Daun Telaga	Tasikmalaya	0.6202	0.3	\N	0.4601	12	f	2026-11-09 17:50:22.304383+00
65b4563b-2053-4017-a6a9-1c9a2d489a9c	kediaman-daun-telaga	Kediaman Daun Telaga	Majalengka	0.51	0.4031	\N	0.4565	13	f	2026-11-09 17:50:22.304383+00
3db8e81a-a39d-41b6-91a1-b40fef55eaf7	kediaman-daun-telaga	Kediaman Daun Telaga	Pangandaran	0.6754	0.3375	\N	0.5064	4	t	2026-11-09 17:50:22.304383+00
cf3135bb-9b34-4bcd-8768-db347d032d11	kediaman-daun-telaga	Kediaman Daun Telaga	Purwakarta	0.5789	0.3938	\N	0.4863	8	f	2026-11-09 17:50:22.304383+00
4d2a88b8-9130-4bd7-93aa-158ce53affb5	kediaman-daun-telaga	Kediaman Daun Telaga	Subang	0.4548	0.4219	\N	0.4384	17	f	2026-11-09 17:50:22.304383+00
0c9e6956-ad0a-4050-94d8-7be35d60d5a6	hunian-presisi-fajar	Hunian Presisi Fajar	Kota Sukabumi	0.4385	0.3067	0.3721	0.3724	18	f	2026-11-09 17:50:22.304383+00
3ef7f8da-ebee-49f6-9e82-8235fa896fe0	hunian-presisi-fajar	Hunian Presisi Fajar	Bandung	0.4731	0.275	0.3808	0.3763	17	f	2026-11-09 17:50:22.304383+00
9ebabff0-1cfc-4609-bba9-bfa09d89d200	hunian-presisi-fajar	Hunian Presisi Fajar	Bandung Barat	0.4038	0.2856	0.3635	0.351	25	f	2026-11-09 17:50:22.304383+00
4561a7a7-5d52-4ca7-97a7-8dd96c1b5924	hunian-presisi-fajar	Hunian Presisi Fajar	Bekasi	0.3231	0.5183	0.2683	0.3699	20	f	2026-11-09 17:50:22.304383+00
4e2c01c4-3fc1-487f-a13d-0b1e34b4fb02	hunian-presisi-fajar	Hunian Presisi Fajar	Bogor	0.5885	0.4125	0.3288	0.4433	6	t	2026-11-09 17:50:22.304383+00
0ecb0307-6030-4f65-a432-2e2fd6983686	hunian-presisi-fajar	Hunian Presisi Fajar	Ciamis	0.5308	0.4019	0.4327	0.4551	2	t	2026-11-09 17:50:22.304383+00
510e082c-e876-40ff-9be7-a21397cc0c2c	hunian-presisi-fajar	Hunian Presisi Fajar	Cianjur	0.5423	0.3173	0.3981	0.4192	10	f	2026-11-09 17:50:22.304383+00
be1b7dc0-0580-4933-b2f7-80220ac81ebe	hunian-presisi-fajar	Hunian Presisi Fajar	Cirebon	0.3692	0.4971	0.2423	0.3696	21	f	2026-11-09 17:50:22.304383+00
f5c5cf3d-adf1-4245-aa32-a046a3c1573c	hunian-presisi-fajar	Hunian Presisi Fajar	Garut	0.4962	0.2962	0.4154	0.4026	13	f	2026-11-09 17:50:22.304383+00
823db815-6416-4577-b45e-84d09da41eed	hunian-presisi-fajar	Hunian Presisi Fajar	Indramayu	0.3	0.55	0.225	0.3583	24	f	2026-11-09 17:50:22.304383+00
a206567c-2e40-4e1b-b913-f96002784af9	hunian-presisi-fajar	Hunian Presisi Fajar	Karawang	0.3115	0.5288	0.2596	0.3667	23	f	2026-11-09 17:50:22.304383+00
c84fb0a6-fdc2-4632-b6aa-23bb31e935bd	hunian-presisi-fajar	Hunian Presisi Fajar	Kota Bandung	0.3346	0.349	0.3375	0.3404	26	f	2026-11-09 17:50:22.304383+00
ebc84f23-5528-475b-a5a1-1d30045345ea	hunian-presisi-fajar	Hunian Presisi Fajar	Kota Tasikmalaya	0.5769	0.3596	0.45	0.4622	1	t	2026-11-09 17:50:22.304383+00
6932aa38-7f09-4c22-b495-f1525912dd9f	hunian-presisi-fajar	Hunian Presisi Fajar	Kota Banjar	0.45	0.4654	0.424	0.4465	3	t	2026-11-09 17:50:22.304383+00
99982962-1fc2-4c53-b334-1e28d3fe5bba	hunian-presisi-fajar	Hunian Presisi Fajar	Kota Bekasi	0.3577	0.5394	0.2769	0.3913	14	f	2026-11-09 17:50:22.304383+00
ec9fdec2-a488-47db-ac81-ab96ef229df5	hunian-presisi-fajar	Hunian Presisi Fajar	Kota Bogor	0.6	0.3913	0.3202	0.4372	8	f	2026-11-09 17:50:22.304383+00
76af5c50-35e5-4911-8856-ef97664f6fee	hunian-presisi-fajar	Hunian Presisi Fajar	Kota Cimahi	0.3462	0.3279	0.3462	0.3401	27	f	2026-11-09 17:50:22.304383+00
4650afad-3bf3-4774-a2a1-94a906b0ed49	hunian-presisi-fajar	Hunian Presisi Fajar	Kota Cirebon	0.3923	0.4865	0.2337	0.3708	19	f	2026-11-09 17:50:22.304383+00
45e4909f-44f3-46b8-bbbe-8f071b6c10d8	hunian-presisi-fajar	Hunian Presisi Fajar	Kota Depok	0.5077	0.5077	0.3029	0.4394	7	t	2026-11-09 17:50:22.304383+00
1c3b212f-6a22-4625-89b6-f0408be2d77b	hunian-presisi-fajar	Hunian Presisi Fajar	Kuningan	0.4615	0.4337	0.3548	0.4167	11	f	2026-11-09 17:50:22.304383+00
44379601-b242-47a3-9da5-ac205ca0e03b	hunian-presisi-fajar	Hunian Presisi Fajar	Sukabumi	0.5538	0.3702	0.4067	0.4436	5	t	2026-11-09 17:50:22.304383+00
a23c915b-73e9-4392-bdb9-0c8d2c10a300	hunian-presisi-fajar	Hunian Presisi Fajar	Sumedang	0.4154	0.4231	0.2942	0.3776	16	f	2026-11-09 17:50:22.304383+00
08bb2f36-03bd-4b3b-85a4-a24613a7688f	hunian-presisi-fajar	Hunian Presisi Fajar	Tasikmalaya	0.5192	0.3385	0.4413	0.433	9	f	2026-11-09 17:50:22.304383+00
8762ad9a-bbbd-413d-8a67-7f13eee4fb83	hunian-presisi-fajar	Hunian Presisi Fajar	Majalengka	0.4269	0.4548	0.2856	0.3891	15	f	2026-11-09 17:50:22.304383+00
4fc613fa-3860-4128-b991-8a25a20d9117	hunian-presisi-fajar	Hunian Presisi Fajar	Pangandaran	0.5654	0.3808	0.3894	0.4452	4	t	2026-11-09 17:50:22.304383+00
628a15cf-c01d-4d4f-9436-13cb7c1bddaa	hunian-presisi-fajar	Hunian Presisi Fajar	Purwakarta	0.4846	0.4442	0.3115	0.4135	12	f	2026-11-09 17:50:22.304383+00
d667200e-18c0-42f6-ada0-110058463c41	hunian-presisi-fajar	Hunian Presisi Fajar	Subang	0.3808	0.476	0.251	0.3692	22	f	2026-11-09 17:50:22.304383+00
ad0948d1-664a-4ad0-9f2a-18aa22a7c8d1	griya-bidang-dahlia	Griya Bidang Dahlia	Kota Sukabumi	0.6212	0.4322	\N	0.5267	24	f	2026-11-09 17:50:22.304383+00
06861e8f-94b2-4962-8205-fae578d2b0d2	griya-bidang-dahlia	Griya Bidang Dahlia	Bandung	0.6702	0.3875	\N	0.5288	23	f	2026-11-09 17:50:22.304383+00
f83e014e-1ba3-4c8b-b365-8c3bbc863eed	griya-bidang-dahlia	Griya Bidang Dahlia	Bandung Barat	0.5721	0.4024	\N	0.4873	25	f	2026-11-09 17:50:22.304383+00
948698e7-bf48-4f48-a50d-4addf37d2350	griya-bidang-dahlia	Griya Bidang Dahlia	Bekasi	0.4577	0.7303	\N	0.594	19	f	2026-11-09 17:50:22.304383+00
edfc4d62-bf59-4ed5-9e16-bfa1e82dfa80	griya-bidang-dahlia	Griya Bidang Dahlia	Bogor	0.8337	0.5812	\N	0.7075	2	t	2026-11-09 17:50:22.304383+00
79db8db0-48fe-45cd-8658-885a55e95489	griya-bidang-dahlia	Griya Bidang Dahlia	Ciamis	0.7519	0.5663	\N	0.6591	6	t	2026-11-09 17:50:22.304383+00
0f221e2b-e231-425d-aa6f-64a1be409d96	griya-bidang-dahlia	Griya Bidang Dahlia	Cianjur	0.7683	0.4471	\N	0.6077	15	f	2026-11-09 17:50:22.304383+00
24c30a4e-981e-428b-90f5-ba8e545285a1	griya-bidang-dahlia	Griya Bidang Dahlia	Cirebon	0.5231	0.7005	\N	0.6118	14	f	2026-11-09 17:50:22.304383+00
b90fd6d9-ffe9-4fd2-bcda-89cd9964d405	griya-bidang-dahlia	Griya Bidang Dahlia	Garut	0.7029	0.4173	\N	0.5601	22	f	2026-11-09 17:50:22.304383+00
d9b5bf7e-d6ba-407e-b020-d03fb2582963	griya-bidang-dahlia	Griya Bidang Dahlia	Indramayu	0.425	0.775	\N	0.6	18	f	2026-11-09 17:50:22.304383+00
1ae3444f-d9aa-475e-a553-1278c1525839	griya-bidang-dahlia	Griya Bidang Dahlia	Karawang	0.4413	0.7452	\N	0.5933	20	f	2026-11-09 17:50:22.304383+00
9de97ecf-d2f0-46fb-88e7-5bfce6c71aaf	griya-bidang-dahlia	Griya Bidang Dahlia	Kota Bandung	0.474	0.4918	\N	0.4829	26	f	2026-11-09 17:50:22.304383+00
f870070e-3966-43be-baf3-52e6647069e9	griya-bidang-dahlia	Griya Bidang Dahlia	Kota Tasikmalaya	0.8173	0.5067	\N	0.662	5	t	2026-11-09 17:50:22.304383+00
885e6dce-3478-475f-8080-0f6503c97f12	griya-bidang-dahlia	Griya Bidang Dahlia	Kota Banjar	0.6375	0.6558	\N	0.6466	9	f	2026-11-09 17:50:22.304383+00
32c174de-d864-4f62-ad19-73d19735c5bb	griya-bidang-dahlia	Griya Bidang Dahlia	Kota Bekasi	0.5067	0.7601	\N	0.6334	10	f	2026-11-09 17:50:22.304383+00
5c46410f-b3e3-46c7-acb4-a57eb44a4de7	griya-bidang-dahlia	Griya Bidang Dahlia	Kota Bogor	0.85	0.5514	\N	0.7007	3	t	2026-11-09 17:50:22.304383+00
8fc28268-943c-4edd-b20b-f7d738d1b2ee	griya-bidang-dahlia	Griya Bidang Dahlia	Kota Cimahi	0.4904	0.462	\N	0.4762	27	f	2026-11-09 17:50:22.304383+00
ac45eb2d-00f2-4a2e-bc58-206a8206e2e3	griya-bidang-dahlia	Griya Bidang Dahlia	Kota Cirebon	0.5558	0.6856	\N	0.6207	13	f	2026-11-09 17:50:22.304383+00
b95e5910-a9dc-4cfd-8e23-a2abd48a811c	griya-bidang-dahlia	Griya Bidang Dahlia	Kota Depok	0.7192	0.7154	\N	0.7173	1	t	2026-11-09 17:50:22.304383+00
c9f61642-ad35-4607-ac15-721a8e636006	griya-bidang-dahlia	Griya Bidang Dahlia	Kuningan	0.6538	0.6111	\N	0.6325	11	f	2026-11-09 17:50:22.304383+00
2bd67198-c0cc-4ad7-b039-c55cba8fc7d6	griya-bidang-dahlia	Griya Bidang Dahlia	Sukabumi	0.7846	0.5216	\N	0.6531	8	f	2026-11-09 17:50:22.304383+00
19b8a14c-cd2a-4fe1-87dc-12f0ed56af7c	griya-bidang-dahlia	Griya Bidang Dahlia	Sumedang	0.5885	0.5962	\N	0.5923	21	f	2026-11-09 17:50:22.304383+00
d71ac7ba-4874-4e7d-b0a4-d1866258c849	griya-bidang-dahlia	Griya Bidang Dahlia	Tasikmalaya	0.7356	0.4769	\N	0.6063	16	f	2026-11-09 17:50:22.304383+00
1eb0005b-a478-40aa-aa45-78048910140d	griya-bidang-dahlia	Griya Bidang Dahlia	Majalengka	0.6048	0.6409	\N	0.6228	12	f	2026-11-09 17:50:22.304383+00
7bfab0ca-3b2b-43ae-b677-372e6aba05a8	griya-bidang-dahlia	Griya Bidang Dahlia	Pangandaran	0.801	0.5365	\N	0.6688	4	t	2026-11-09 17:50:22.304383+00
154b0f97-1f1f-4461-9be9-5676901951a2	griya-bidang-dahlia	Griya Bidang Dahlia	Purwakarta	0.6865	0.626	\N	0.6562	7	t	2026-11-09 17:50:22.304383+00
a082797c-9e49-42b5-9af5-3fbfac4b8b43	griya-bidang-dahlia	Griya Bidang Dahlia	Subang	0.5394	0.6707	\N	0.605	17	f	2026-11-09 17:50:22.304383+00
4e94bb02-583b-4b38-bc0c-7f1783fe6b35	kediaman-kawung-asri	Kediaman Kawung Asri	Kota Sukabumi	\N	\N	0.3928	0.3928	10	f	2026-11-09 17:50:22.304383+00
103d9b9d-0d82-4475-9f14-489ad365f875	kediaman-kawung-asri	Kediaman Kawung Asri	Bandung	\N	\N	0.4019	0.4019	9	f	2026-11-09 17:50:22.304383+00
0c8bbae2-8a03-4587-85fd-ca4646678c3d	kediaman-kawung-asri	Kediaman Kawung Asri	Bandung Barat	\N	\N	0.3837	0.3837	11	f	2026-11-09 17:50:22.304383+00
17f006c9-bbce-4d48-bd15-5dd66e61c46e	kediaman-kawung-asri	Kediaman Kawung Asri	Bekasi	\N	\N	0.2832	0.2832	22	f	2026-11-09 17:50:22.304383+00
6e70b38a-8a00-42ca-aeae-2f3633f42c15	kediaman-kawung-asri	Kediaman Kawung Asri	Bogor	\N	\N	0.3471	0.3471	15	f	2026-11-09 17:50:22.304383+00
acf57fd8-a4ec-4881-9580-201d974ef681	kediaman-kawung-asri	Kediaman Kawung Asri	Ciamis	\N	\N	0.4567	0.4567	3	t	2026-11-09 17:50:22.304383+00
1af74f7f-a179-4eec-a741-06296a259fb1	kediaman-kawung-asri	Kediaman Kawung Asri	Cianjur	\N	\N	0.4202	0.4202	7	t	2026-11-09 17:50:22.304383+00
fe92c210-f4c0-43de-ae38-9d690b4493f0	kediaman-kawung-asri	Kediaman Kawung Asri	Cirebon	\N	\N	0.2558	0.2558	25	f	2026-11-09 17:50:22.304383+00
0a792734-29be-40b1-8ef5-f15032d48e5d	kediaman-kawung-asri	Kediaman Kawung Asri	Garut	\N	\N	0.4385	0.4385	5	t	2026-11-09 17:50:22.304383+00
e7311e6c-835a-4cf4-b3d1-b32f124170a5	kediaman-kawung-asri	Kediaman Kawung Asri	Indramayu	\N	\N	0.2375	0.2375	27	f	2026-11-09 17:50:22.304383+00
f947462f-a5d8-4330-adc8-51c6a54c0250	kediaman-kawung-asri	Kediaman Kawung Asri	Karawang	\N	\N	0.274	0.274	23	f	2026-11-09 17:50:22.304383+00
eaaf4cc6-3bf1-4b31-98fa-ad2f571bcb57	kediaman-kawung-asri	Kediaman Kawung Asri	Kota Bandung	\N	\N	0.3562	0.3562	14	f	2026-11-09 17:50:22.304383+00
d1f4e32a-a16a-4c45-b869-3cf7b7cf06de	kediaman-kawung-asri	Kediaman Kawung Asri	Kota Tasikmalaya	\N	\N	0.475	0.475	1	t	2026-11-09 17:50:22.304383+00
3f68251d-4638-4fde-90c5-63bf3e14ff9d	kediaman-kawung-asri	Kediaman Kawung Asri	Kota Banjar	\N	\N	0.4476	0.4476	4	t	2026-11-09 17:50:22.304383+00
78f00262-9e5b-4a41-a534-7ed213435e00	kediaman-kawung-asri	Kediaman Kawung Asri	Kota Bekasi	\N	\N	0.2923	0.2923	21	f	2026-11-09 17:50:22.304383+00
de5b8c90-3537-4952-90f8-af0415d1ac1f	kediaman-kawung-asri	Kediaman Kawung Asri	Kota Bogor	\N	\N	0.338	0.338	16	f	2026-11-09 17:50:22.304383+00
fd9f9386-a607-40a0-ba16-e612ee84799c	kediaman-kawung-asri	Kediaman Kawung Asri	Kota Cimahi	\N	\N	0.3654	0.3654	13	f	2026-11-09 17:50:22.304383+00
7494a13e-c424-4a1a-860d-23221fd2fed0	kediaman-kawung-asri	Kediaman Kawung Asri	Kota Cirebon	\N	\N	0.2466	0.2466	26	f	2026-11-09 17:50:22.304383+00
0457b12f-37c3-4a14-bc14-e94c0627cab8	kediaman-kawung-asri	Kediaman Kawung Asri	Kota Depok	\N	\N	0.3197	0.3197	18	f	2026-11-09 17:50:22.304383+00
a1ed0da9-6b0d-4b16-934e-283fe9a506da	kediaman-kawung-asri	Kediaman Kawung Asri	Kuningan	\N	\N	0.3745	0.3745	12	f	2026-11-09 17:50:22.304383+00
e4beefc0-aa9d-459e-976e-20973dd713ad	kediaman-kawung-asri	Kediaman Kawung Asri	Sukabumi	\N	\N	0.4293	0.4293	6	t	2026-11-09 17:50:22.304383+00
3cac50b6-e4d5-45c4-902a-c2b3a157ea06	kediaman-kawung-asri	Kediaman Kawung Asri	Sumedang	\N	\N	0.3106	0.3106	19	f	2026-11-09 17:50:22.304383+00
53364863-c593-47a2-a3ad-4c6fe8df3c10	kediaman-kawung-asri	Kediaman Kawung Asri	Tasikmalaya	\N	\N	0.4659	0.4659	2	t	2026-11-09 17:50:22.304383+00
9eecbfb6-0338-42c9-bb13-c2f8bc8d8324	kediaman-kawung-asri	Kediaman Kawung Asri	Majalengka	\N	\N	0.3014	0.3014	20	f	2026-11-09 17:50:22.304383+00
ca714372-da1b-4b5d-9394-322069279d81	kediaman-kawung-asri	Kediaman Kawung Asri	Pangandaran	\N	\N	0.4111	0.4111	8	f	2026-11-09 17:50:22.304383+00
0d67b021-2f82-4d1a-87ce-943d1b3f69a4	kediaman-kawung-asri	Kediaman Kawung Asri	Purwakarta	\N	\N	0.3288	0.3288	17	f	2026-11-09 17:50:22.304383+00
234b1924-772e-4b72-a07f-507ce3eea745	kediaman-kawung-asri	Kediaman Kawung Asri	Subang	\N	\N	0.2649	0.2649	24	f	2026-11-09 17:50:22.304383+00
071d1f98-96d3-43af-9738-275be74d51c2	rumah-rapi-bukit	Rumah Rapi Bukit	Kota Sukabumi	0.475	0.3486	0.7442	0.5226	15	f	2026-11-09 17:50:22.304383+00
be435134-2071-440e-aa4e-be962b512378	rumah-rapi-bukit	Rumah Rapi Bukit	Bandung	0.5125	0.3125	0.7615	0.5288	14	f	2026-11-09 17:50:22.304383+00
045047a0-a502-456d-bb50-4f92f260ea61	rumah-rapi-bukit	Rumah Rapi Bukit	Bandung Barat	0.4375	0.3245	0.7269	0.4963	19	f	2026-11-09 17:50:22.304383+00
ce0f7c13-4794-48da-9703-4d8615a5b5c2	rumah-rapi-bukit	Rumah Rapi Bukit	Bekasi	0.35	0.5889	0.5365	0.4918	20	f	2026-11-09 17:50:22.304383+00
eb4634d2-6a59-49ea-8cf5-633a176504db	rumah-rapi-bukit	Rumah Rapi Bukit	Bogor	0.6375	0.4688	0.6577	0.588	7	t	2026-11-09 17:50:22.304383+00
9bf7b653-7f26-43e4-adb9-c2b7d9291c87	rumah-rapi-bukit	Rumah Rapi Bukit	Ciamis	0.575	0.4567	0.8654	0.6324	2	t	2026-11-09 17:50:22.304383+00
b39ed8ee-3ef5-44ec-acd7-ffcd4304d130	rumah-rapi-bukit	Rumah Rapi Bukit	Cianjur	0.5875	0.3606	0.7962	0.5814	8	f	2026-11-09 17:50:22.304383+00
a687ca17-cac1-4d22-a9e8-5e2952e2aa12	rumah-rapi-bukit	Rumah Rapi Bukit	Cirebon	0.4	0.5649	0.4846	0.4832	23	f	2026-11-09 17:50:22.304383+00
dc2b10d0-440e-43c1-a846-4df2f09b23fa	rumah-rapi-bukit	Rumah Rapi Bukit	Garut	0.5375	0.3365	0.8308	0.5683	11	f	2026-11-09 17:50:22.304383+00
662cf1dc-d14f-4c85-85f2-8fad9d12372c	rumah-rapi-bukit	Rumah Rapi Bukit	Indramayu	0.325	0.625	0.45	0.4667	27	f	2026-11-09 17:50:22.304383+00
87a732bd-442d-4bdb-a1d8-ffe085d3f7d2	rumah-rapi-bukit	Rumah Rapi Bukit	Karawang	0.3375	0.601	0.5192	0.4859	21	f	2026-11-09 17:50:22.304383+00
22dabe92-8963-4644-8f50-a083008908d4	rumah-rapi-bukit	Rumah Rapi Bukit	Kota Bandung	0.3625	0.3966	0.675	0.478	26	f	2026-11-09 17:50:22.304383+00
2450aeac-6e06-4b3f-b965-385f9e3a2bde	rumah-rapi-bukit	Rumah Rapi Bukit	Kota Tasikmalaya	0.625	0.4087	0.9	0.6446	1	t	2026-11-09 17:50:22.304383+00
579e6b3f-ea2e-48be-8a20-8a3384525195	rumah-rapi-bukit	Rumah Rapi Bukit	Kota Banjar	0.4875	0.5288	0.8481	0.6215	3	t	2026-11-09 17:50:22.304383+00
aa1217f6-f455-4337-9c4a-70531ea9ae07	rumah-rapi-bukit	Rumah Rapi Bukit	Kota Bekasi	0.3875	0.613	0.5538	0.5181	16	f	2026-11-09 17:50:22.304383+00
e293bbdc-1ec9-40d3-8a6a-ea0e91739e4c	rumah-rapi-bukit	Rumah Rapi Bukit	Kota Bogor	0.65	0.4447	0.6404	0.5784	9	f	2026-11-09 17:50:22.304383+00
dcb7f854-fe47-4418-9b8e-5dff61cabfd1	rumah-rapi-bukit	Rumah Rapi Bukit	Kota Cimahi	0.375	0.3726	0.6923	0.48	25	f	2026-11-09 17:50:22.304383+00
1f5e62f9-4ad3-4205-9a50-93ccbdd14304	rumah-rapi-bukit	Rumah Rapi Bukit	Kota Cirebon	0.425	0.5529	0.4673	0.4817	24	f	2026-11-09 17:50:22.304383+00
c47247bb-419f-4726-8444-521e2d692943	rumah-rapi-bukit	Rumah Rapi Bukit	Kota Depok	0.55	0.5769	0.6058	0.5776	10	f	2026-11-09 17:50:22.304383+00
a428c04d-99a0-4c20-b21a-7ec185188924	rumah-rapi-bukit	Rumah Rapi Bukit	Kuningan	0.5	0.4928	0.7096	0.5675	12	f	2026-11-09 17:50:22.304383+00
9b350900-044c-482b-84a8-35edd10e70f9	rumah-rapi-bukit	Rumah Rapi Bukit	Sukabumi	0.6	0.4207	0.8135	0.6114	4	t	2026-11-09 17:50:22.304383+00
a845c8a4-e031-4232-8e25-0cf4c40a59d9	rumah-rapi-bukit	Rumah Rapi Bukit	Sumedang	0.45	0.4808	0.5885	0.5064	18	f	2026-11-09 17:50:22.304383+00
54870048-3fcc-4c0f-aa64-3099b0855580	rumah-rapi-bukit	Rumah Rapi Bukit	Tasikmalaya	0.5625	0.3846	0.8827	0.6099	5	t	2026-11-09 17:50:22.304383+00
f8cf9daa-f56e-4156-9b9e-aa096181c12d	rumah-rapi-bukit	Rumah Rapi Bukit	Majalengka	0.4625	0.5168	0.5712	0.5168	17	f	2026-11-09 17:50:22.304383+00
2adbfa8f-fc58-45e8-aa48-c5f77ff0986f	rumah-rapi-bukit	Rumah Rapi Bukit	Pangandaran	0.6125	0.4327	0.7788	0.608	6	t	2026-11-09 17:50:22.304383+00
953f4896-c621-4739-b212-85743a9b0f13	rumah-rapi-bukit	Rumah Rapi Bukit	Purwakarta	0.525	0.5048	0.6231	0.551	13	f	2026-11-09 17:50:22.304383+00
02a7afbf-2a40-4e8a-a884-5585dade95d5	rumah-rapi-bukit	Rumah Rapi Bukit	Subang	0.4125	0.5409	0.5019	0.4851	22	f	2026-11-09 17:50:22.304383+00
eaded217-d8d3-4ce0-83a1-846cabe2031f	rumah-nusantara-surya	Rumah Nusantara Surya	Kota Sukabumi	0.5481	\N	0.4548	0.5014	14	f	2026-11-09 17:50:22.304383+00
796c14d7-b695-4561-af88-86bbdff6bbdf	rumah-nusantara-surya	Rumah Nusantara Surya	Bandung	0.5913	\N	0.4654	0.5284	11	f	2026-11-09 17:50:22.304383+00
8cc9ebe6-4f64-4176-8dae-aa4405141191	rumah-nusantara-surya	Rumah Nusantara Surya	Bandung Barat	0.5048	\N	0.4442	0.4745	16	f	2026-11-09 17:50:22.304383+00
9295b8f0-1eb8-4bdf-8c3b-ecd504671e1d	rumah-nusantara-surya	Rumah Nusantara Surya	Bekasi	0.4038	\N	0.3279	0.3659	25	f	2026-11-09 17:50:22.304383+00
8774a6dd-6960-4e68-886d-eca0ab69cf46	rumah-nusantara-surya	Rumah Nusantara Surya	Bogor	0.7356	\N	0.4019	0.5688	8	f	2026-11-09 17:50:22.304383+00
89cdde84-3943-4567-947c-fd6721ebcc2e	rumah-nusantara-surya	Rumah Nusantara Surya	Ciamis	0.6635	\N	0.5288	0.5962	2	t	2026-11-09 17:50:22.304383+00
d2a20f66-4884-4859-9ed7-339a089debe0	rumah-nusantara-surya	Rumah Nusantara Surya	Cianjur	0.6779	\N	0.4865	0.5822	6	t	2026-11-09 17:50:22.304383+00
47323fe8-e150-4e98-9f0b-97e8d46fb8a5	rumah-nusantara-surya	Rumah Nusantara Surya	Cirebon	0.4615	\N	0.2962	0.3788	24	f	2026-11-09 17:50:22.304383+00
603007a2-c677-4649-89dd-cb8e0ad39894	rumah-nusantara-surya	Rumah Nusantara Surya	Garut	0.6202	\N	0.5077	0.5639	9	f	2026-11-09 17:50:22.304383+00
d0208b69-60d7-4069-ad41-ec5541583beb	rumah-nusantara-surya	Rumah Nusantara Surya	Indramayu	0.375	\N	0.275	0.325	27	f	2026-11-09 17:50:22.304383+00
5d11f1df-8e50-4e6a-b5ca-4ffe586b68a5	rumah-nusantara-surya	Rumah Nusantara Surya	Karawang	0.3894	\N	0.3173	0.3534	26	f	2026-11-09 17:50:22.304383+00
029eb0e0-a65b-49b0-9597-ef013a479f67	rumah-nusantara-surya	Rumah Nusantara Surya	Kota Bandung	0.4183	\N	0.4125	0.4154	20	f	2026-11-09 17:50:22.304383+00
ed20d24c-8187-47f5-be5d-fb5c65b3e575	rumah-nusantara-surya	Rumah Nusantara Surya	Kota Tasikmalaya	0.7212	\N	0.55	0.6356	1	t	2026-11-09 17:50:22.304383+00
1fe773b0-441c-48a8-9b38-f70a7c5d8127	rumah-nusantara-surya	Rumah Nusantara Surya	Kota Banjar	0.5625	\N	0.5183	0.5404	10	f	2026-11-09 17:50:22.304383+00
bba75293-c189-4ea8-b487-2e374a45841c	rumah-nusantara-surya	Rumah Nusantara Surya	Kota Bekasi	0.4471	\N	0.3385	0.3928	21	f	2026-11-09 17:50:22.304383+00
fe2dce6e-4f56-4ec8-b973-813c706aae0d	rumah-nusantara-surya	Rumah Nusantara Surya	Kota Bogor	0.75	\N	0.3913	0.5707	7	t	2026-11-09 17:50:22.304383+00
70ffd779-bd75-4200-919f-4df0589ca9ba	rumah-nusantara-surya	Rumah Nusantara Surya	Kota Cimahi	0.4327	\N	0.4231	0.4279	19	f	2026-11-09 17:50:22.304383+00
106197ce-7361-4d5a-9387-77f13d59a469	rumah-nusantara-surya	Rumah Nusantara Surya	Kota Cirebon	0.4904	\N	0.2856	0.388	23	f	2026-11-09 17:50:22.304383+00
463fa002-557d-45ba-b486-ec0000b81270	rumah-nusantara-surya	Rumah Nusantara Surya	Kota Depok	0.6346	\N	0.3702	0.5024	13	f	2026-11-09 17:50:22.304383+00
07b32a03-a4a5-45b0-979d-c4cdc72ec451	rumah-nusantara-surya	Rumah Nusantara Surya	Kuningan	0.5769	\N	0.4337	0.5053	12	f	2026-11-09 17:50:22.304383+00
02ed3cae-e250-4548-8a8b-e0a623cdd00d	rumah-nusantara-surya	Rumah Nusantara Surya	Sukabumi	0.6923	\N	0.4971	0.5947	3	t	2026-11-09 17:50:22.304383+00
9ee1f987-fe9a-4d11-ac40-4163ee90f57c	rumah-nusantara-surya	Rumah Nusantara Surya	Sumedang	0.5192	\N	0.3596	0.4394	18	f	2026-11-09 17:50:22.304383+00
32985d5e-3262-42b5-a3f9-f7d25922dac5	rumah-nusantara-surya	Rumah Nusantara Surya	Tasikmalaya	0.649	\N	0.5394	0.5942	4	t	2026-11-09 17:50:22.304383+00
29b11814-05ac-4eb0-91a8-64c6ff66f964	rumah-nusantara-surya	Rumah Nusantara Surya	Majalengka	0.5337	\N	0.349	0.4413	17	f	2026-11-09 17:50:22.304383+00
0344799b-871c-4244-9b3f-4f8ce126c145	rumah-nusantara-surya	Rumah Nusantara Surya	Pangandaran	0.7067	\N	0.476	0.5913	5	t	2026-11-09 17:50:22.304383+00
3454b4d4-cb08-47e5-b435-fdea5e753871	rumah-nusantara-surya	Rumah Nusantara Surya	Purwakarta	0.6058	\N	0.3808	0.4933	15	f	2026-11-09 17:50:22.304383+00
776012af-c7b3-46b0-8a5d-7d45910a8d58	rumah-nusantara-surya	Rumah Nusantara Surya	Subang	0.476	\N	0.3067	0.3913	22	f	2026-11-09 17:50:22.304383+00
29123bcf-9673-48de-93d4-3ca234fa5bb9	griya-hygge-permata	Griya Hygge Permata	Kota Sukabumi	0.6212	0.3904	\N	0.5058	24	f	2026-11-09 17:50:22.304383+00
5c9e73cc-2ab4-40fb-8ae5-83af92dee05a	griya-hygge-permata	Griya Hygge Permata	Bandung	0.6702	0.35	\N	0.5101	23	f	2026-11-09 17:50:22.304383+00
014a04b9-5c3c-4c90-babf-2629fa1e967e	griya-hygge-permata	Griya Hygge Permata	Bandung Barat	0.5721	0.3635	\N	0.4678	25	f	2026-11-09 17:50:22.304383+00
369f928b-d4c0-4cbc-9b3c-25e660714269	griya-hygge-permata	Griya Hygge Permata	Bekasi	0.4577	0.6596	\N	0.5587	20	f	2026-11-09 17:50:22.304383+00
ed3531b6-fdf5-4104-adfb-cca309fbd1be	griya-hygge-permata	Griya Hygge Permata	Bogor	0.8337	0.525	\N	0.6793	2	t	2026-11-09 17:50:22.304383+00
3d748bfa-da05-40d8-b2a0-f5f4d0ae7a5a	griya-hygge-permata	Griya Hygge Permata	Ciamis	0.7519	0.5115	\N	0.6317	6	t	2026-11-09 17:50:22.304383+00
04c17350-e5aa-4818-be24-b44c736110e6	griya-hygge-permata	Griya Hygge Permata	Cianjur	0.7683	0.4038	\N	0.5861	14	f	2026-11-09 17:50:22.304383+00
6515fd85-177e-4261-af63-ae32e2682684	griya-hygge-permata	Griya Hygge Permata	Cirebon	0.5231	0.6327	\N	0.5779	16	f	2026-11-09 17:50:22.304383+00
4f5c66cf-b918-4459-af5f-8f1e399c31be	griya-hygge-permata	Griya Hygge Permata	Garut	0.7029	0.3769	\N	0.5399	22	f	2026-11-09 17:50:22.304383+00
452eb81c-7764-4b94-b7c5-b7acdc86d43b	griya-hygge-permata	Griya Hygge Permata	Indramayu	0.425	0.7	\N	0.5625	19	f	2026-11-09 17:50:22.304383+00
8f9f0219-ecdc-49f7-9d4c-9c164cb2e891	griya-hygge-permata	Griya Hygge Permata	Karawang	0.4413	0.6731	\N	0.5572	21	f	2026-11-09 17:50:22.304383+00
7172bc42-e505-45e2-88fb-312731a3174b	griya-hygge-permata	Griya Hygge Permata	Kota Bandung	0.474	0.4442	\N	0.4591	26	f	2026-11-09 17:50:22.304383+00
c9b45cd9-02b1-44bd-9ca6-cb22ea4a7d05	griya-hygge-permata	Griya Hygge Permata	Kota Tasikmalaya	0.8173	0.4577	\N	0.6375	5	t	2026-11-09 17:50:22.304383+00
ab995d99-34ad-41f9-ab59-64e2b94d0582	griya-hygge-permata	Griya Hygge Permata	Kota Banjar	0.6375	0.5923	\N	0.6149	9	f	2026-11-09 17:50:22.304383+00
a885f2ac-61e5-4e14-98db-3e8c80a23626	griya-hygge-permata	Griya Hygge Permata	Kota Bekasi	0.5067	0.6865	\N	0.5966	11	f	2026-11-09 17:50:22.304383+00
bfa00657-4c18-4c62-a2ad-eaa92f3b9348	griya-hygge-permata	Griya Hygge Permata	Kota Bogor	0.85	0.4981	\N	0.674	3	t	2026-11-09 17:50:22.304383+00
ff40043d-9641-44e4-a776-203a200c8bfc	griya-hygge-permata	Griya Hygge Permata	Kota Cimahi	0.4904	0.4173	\N	0.4538	27	f	2026-11-09 17:50:22.304383+00
e7a7b781-23ba-4528-b183-c0dc5075c78d	griya-hygge-permata	Griya Hygge Permata	Kota Cirebon	0.5558	0.6192	\N	0.5875	13	f	2026-11-09 17:50:22.304383+00
34eedadd-31fc-4861-ab9c-809e75482662	griya-hygge-permata	Griya Hygge Permata	Kota Depok	0.7192	0.6462	\N	0.6827	1	t	2026-11-09 17:50:22.304383+00
daa8dbf4-c9ab-4f44-a38a-4a5c392aab73	griya-hygge-permata	Griya Hygge Permata	Kuningan	0.6538	0.5519	\N	0.6029	10	f	2026-11-09 17:50:22.304383+00
994c6bd7-034d-4eca-8d6b-fc93dd05b7d1	griya-hygge-permata	Griya Hygge Permata	Sukabumi	0.7846	0.4712	\N	0.6279	7	t	2026-11-09 17:50:22.304383+00
d8876692-c21f-4ce2-91f1-a64bb3f429a9	griya-hygge-permata	Griya Hygge Permata	Sumedang	0.5885	0.5385	\N	0.5635	18	f	2026-11-09 17:50:22.304383+00
3af94b99-9a3f-4ccc-842d-2afbc5908f43	griya-hygge-permata	Griya Hygge Permata	Tasikmalaya	0.7356	0.4308	\N	0.5832	15	f	2026-11-09 17:50:22.304383+00
919a6a6e-e4f6-4b0d-8e23-11881a5db1c1	griya-hygge-permata	Griya Hygge Permata	Majalengka	0.6048	0.5788	\N	0.5918	12	f	2026-11-09 17:50:22.304383+00
e7a55e85-9916-4a69-af89-614c66562c05	griya-hygge-permata	Griya Hygge Permata	Pangandaran	0.801	0.4846	\N	0.6428	4	t	2026-11-09 17:50:22.304383+00
351da56e-a87b-4604-9ac1-e9f43e310643	griya-hygge-permata	Griya Hygge Permata	Purwakarta	0.6865	0.5654	\N	0.626	8	f	2026-11-09 17:50:22.304383+00
3e55b9af-ae1b-4f86-be6e-c11e6ff9c9ad	griya-hygge-permata	Griya Hygge Permata	Subang	0.5394	0.6058	\N	0.5726	17	f	2026-11-09 17:50:22.304383+00
370b698d-040e-4e92-8bf2-ae37a175f511	kediaman-sakura-utama	Kediaman Sakura Utama	Kota Sukabumi	0.3288	\N	0.7442	0.5365	12	t	2026-11-09 17:50:22.304383+00
a25d7368-bc05-4680-a883-783d8df2300c	kediaman-sakura-utama	Kediaman Sakura Utama	Bandung	0.3548	\N	0.7615	0.5582	9	t	2026-11-09 17:50:22.304383+00
1e188da4-2663-4621-9bf9-6ee087ede7be	kediaman-sakura-utama	Kediaman Sakura Utama	Bandung Barat	0.3029	\N	0.7269	0.5149	14	t	2026-11-09 17:50:22.304383+00
3569bd56-6686-4d8c-b440-ce632d9c3a57	kediaman-sakura-utama	Kediaman Sakura Utama	Bekasi	0.2423	\N	0.5365	0.3894	23	f	2026-11-09 17:50:22.304383+00
84a5e003-f941-4730-a8e2-3ed668acac50	kediaman-sakura-utama	Kediaman Sakura Utama	Bogor	0.4413	\N	0.6577	0.5495	10	f	2026-11-09 17:50:22.304383+00
8e00b97d-6340-4f80-b337-2065b7a0c91f	kediaman-sakura-utama	Kediaman Sakura Utama	Ciamis	0.3981	\N	0.8654	0.6317	3	t	2026-11-09 17:50:22.304383+00
512e8ed1-aef5-4f2c-b4e5-18b3736c5427	kediaman-sakura-utama	Kediaman Sakura Utama	Cianjur	0.4067	\N	0.7962	0.6014	5	t	2026-11-09 17:50:22.304383+00
3b6b71aa-8393-423f-88ce-a62f9cfb471b	kediaman-sakura-utama	Kediaman Sakura Utama	Cirebon	0.2769	\N	0.4846	0.3808	24	f	2026-11-09 17:50:22.304383+00
0c0107b1-0e4d-4992-8992-2d3c2f824096	kediaman-sakura-utama	Kediaman Sakura Utama	Garut	0.3721	\N	0.8308	0.6014	5	t	2026-11-09 17:50:22.304383+00
e92e446c-3db1-4d9d-b7f4-a89010e55560	kediaman-sakura-utama	Kediaman Sakura Utama	Indramayu	0.225	\N	0.45	0.3375	27	f	2026-11-09 17:50:22.304383+00
2f41e258-e4ab-443d-8af5-91718b8df563	kediaman-sakura-utama	Kediaman Sakura Utama	Karawang	0.2337	\N	0.5192	0.3764	26	f	2026-11-09 17:50:22.304383+00
f20dabe1-5b72-4b4d-b036-4e1209d34fa6	kediaman-sakura-utama	Kediaman Sakura Utama	Kota Bandung	0.251	\N	0.675	0.463	18	f	2026-11-09 17:50:22.304383+00
b54e5462-d4f8-4e8e-a5cb-756f55dc591e	kediaman-sakura-utama	Kediaman Sakura Utama	Kota Tasikmalaya	0.4327	\N	0.9	0.6663	1	t	2026-11-09 17:50:22.304383+00
d3d0bf19-c457-4dca-bd83-996e8ba1629e	kediaman-sakura-utama	Kediaman Sakura Utama	Kota Banjar	0.3375	\N	0.8481	0.5928	8	f	2026-11-09 17:50:22.304383+00
7863b97e-b9e8-4442-8c92-1cfead4a823c	kediaman-sakura-utama	Kediaman Sakura Utama	Kota Bekasi	0.2683	\N	0.5538	0.4111	21	f	2026-11-09 17:50:22.304383+00
9970bda0-7ed9-4aba-a96f-a6bad8341e88	kediaman-sakura-utama	Kediaman Sakura Utama	Kota Bogor	0.45	\N	0.6404	0.5452	11	f	2026-11-09 17:50:22.304383+00
bc84922f-2e51-4cb9-9f4b-d65924db097c	kediaman-sakura-utama	Kediaman Sakura Utama	Kota Cimahi	0.2596	\N	0.6923	0.476	17	f	2026-11-09 17:50:22.304383+00
0162acf1-ffcb-4988-9a14-cf9a2350063e	kediaman-sakura-utama	Kediaman Sakura Utama	Kota Cirebon	0.2942	\N	0.4673	0.3808	24	f	2026-11-09 17:50:22.304383+00
be28c857-ef6c-4357-b464-1217714d92ae	kediaman-sakura-utama	Kediaman Sakura Utama	Kota Depok	0.3808	\N	0.6058	0.4933	15	f	2026-11-09 17:50:22.304383+00
24633687-5364-4bbf-8d89-b6b4363eef6e	kediaman-sakura-utama	Kediaman Sakura Utama	Kuningan	0.3462	\N	0.7096	0.5279	13	f	2026-11-09 17:50:22.304383+00
b69ec654-5cf1-40e0-a672-692327e8d423	kediaman-sakura-utama	Kediaman Sakura Utama	Sukabumi	0.4154	\N	0.8135	0.6144	4	t	2026-11-09 17:50:22.304383+00
2fe1540b-a92a-4b28-8ee4-0c9da246b14a	kediaman-sakura-utama	Kediaman Sakura Utama	Sumedang	0.3115	\N	0.5885	0.45	19	f	2026-11-09 17:50:22.304383+00
6b90a1d4-e8e6-4440-ada4-95bfc7c04028	kediaman-sakura-utama	Kediaman Sakura Utama	Tasikmalaya	0.3894	\N	0.8827	0.6361	2	t	2026-11-09 17:50:22.304383+00
68b003aa-92ab-49ff-a939-8d3d1c474cf8	kediaman-sakura-utama	Kediaman Sakura Utama	Majalengka	0.3202	\N	0.5712	0.4457	20	f	2026-11-09 17:50:22.304383+00
181b725a-d066-4623-a0e9-e9dd2acec2d0	kediaman-sakura-utama	Kediaman Sakura Utama	Pangandaran	0.424	\N	0.7788	0.6014	5	t	2026-11-09 17:50:22.304383+00
4434542c-d080-4320-99c3-6f464730062e	kediaman-sakura-utama	Kediaman Sakura Utama	Purwakarta	0.3635	\N	0.6231	0.4933	15	f	2026-11-09 17:50:22.304383+00
c96a368e-0634-42f9-a156-333b320ed2b0	kediaman-sakura-utama	Kediaman Sakura Utama	Subang	0.2856	\N	0.5019	0.3938	22	f	2026-11-09 17:50:22.304383+00
b83b1b42-8c4c-485d-881c-773f3d9ed543	hunian-fasad-lestari	Hunian Fasad Lestari	Kota Sukabumi	\N	0.3067	\N	0.3067	24	f	2026-11-09 17:50:22.304383+00
d99577b5-7961-458f-9eb2-decc2c12ad1a	hunian-fasad-lestari	Hunian Fasad Lestari	Bandung	\N	0.275	\N	0.275	27	f	2026-11-09 17:50:22.304383+00
64553879-6355-47ba-9a93-462a9baef408	hunian-fasad-lestari	Hunian Fasad Lestari	Bandung Barat	\N	0.2856	\N	0.2856	26	f	2026-11-09 17:50:22.304383+00
3c7a58c0-b836-4af8-a870-6c7000e40e49	hunian-fasad-lestari	Hunian Fasad Lestari	Bekasi	\N	0.5183	\N	0.5183	4	t	2026-11-09 17:50:22.304383+00
86fa95dd-64db-4c24-949c-afb778c8ad95	hunian-fasad-lestari	Hunian Fasad Lestari	Bogor	\N	0.4125	\N	0.4125	14	f	2026-11-09 17:50:22.304383+00
ffc0e4c6-4749-4581-ae53-eebded136590	hunian-fasad-lestari	Hunian Fasad Lestari	Ciamis	\N	0.4019	\N	0.4019	15	f	2026-11-09 17:50:22.304383+00
dc55d99f-a8f4-4b20-b559-55b26212af0a	hunian-fasad-lestari	Hunian Fasad Lestari	Cianjur	\N	0.3173	\N	0.3173	23	f	2026-11-09 17:50:22.304383+00
c70160b1-f7a0-499f-9d23-8d1575702133	hunian-fasad-lestari	Hunian Fasad Lestari	Cirebon	\N	0.4971	\N	0.4971	6	t	2026-11-09 17:50:22.304383+00
8d3824e0-78ad-4a84-98ab-b3313b4ce7b5	hunian-fasad-lestari	Hunian Fasad Lestari	Garut	\N	0.2962	\N	0.2962	25	f	2026-11-09 17:50:22.304383+00
5d6886dd-f602-4a7d-bfae-07cae2024f78	hunian-fasad-lestari	Hunian Fasad Lestari	Indramayu	\N	0.55	\N	0.55	1	t	2026-11-09 17:50:22.304383+00
a52e8b9d-ea15-4592-b9f9-5db310b6e726	hunian-fasad-lestari	Hunian Fasad Lestari	Karawang	\N	0.5288	\N	0.5288	3	t	2026-11-09 17:50:22.304383+00
59478f80-e001-4f09-934e-129cad294867	hunian-fasad-lestari	Hunian Fasad Lestari	Kota Bandung	\N	0.349	\N	0.349	20	f	2026-11-09 17:50:22.304383+00
c413d3dd-ec7a-4c98-8adf-0e5e65c233ea	hunian-fasad-lestari	Hunian Fasad Lestari	Kota Tasikmalaya	\N	0.3596	\N	0.3596	19	f	2026-11-09 17:50:22.304383+00
fbe86828-abd3-4b6b-af2c-b52a6d19f884	hunian-fasad-lestari	Hunian Fasad Lestari	Kota Banjar	\N	0.4654	\N	0.4654	9	f	2026-11-09 17:50:22.304383+00
15b48144-762e-44ba-bb9c-9890fc71cbb9	hunian-fasad-lestari	Hunian Fasad Lestari	Kota Bekasi	\N	0.5394	\N	0.5394	2	t	2026-11-09 17:50:22.304383+00
ba4ccccc-42a1-456a-a93b-f7890aee1e56	hunian-fasad-lestari	Hunian Fasad Lestari	Kota Bogor	\N	0.3913	\N	0.3913	16	f	2026-11-09 17:50:22.304383+00
baee5697-fa90-4f0d-a6f5-2845eb1cd38b	hunian-fasad-lestari	Hunian Fasad Lestari	Kota Cimahi	\N	0.3279	\N	0.3279	22	f	2026-11-09 17:50:22.304383+00
e92bd3df-d21d-4361-8b3d-ccb4db6dd200	hunian-fasad-lestari	Hunian Fasad Lestari	Kota Cirebon	\N	0.4865	\N	0.4865	7	t	2026-11-09 17:50:22.304383+00
8de68cf0-665d-4f4d-9879-e2105f58f2a7	hunian-fasad-lestari	Hunian Fasad Lestari	Kota Depok	\N	0.5077	\N	0.5077	5	t	2026-11-09 17:50:22.304383+00
4cb81883-cc3e-4b65-89ee-206fe6071481	hunian-fasad-lestari	Hunian Fasad Lestari	Kuningan	\N	0.4337	\N	0.4337	12	f	2026-11-09 17:50:22.304383+00
40362351-d138-433d-9cdc-7fe12066e94b	hunian-fasad-lestari	Hunian Fasad Lestari	Sukabumi	\N	0.3702	\N	0.3702	18	f	2026-11-09 17:50:22.304383+00
63c3f880-6fe9-4ce5-8890-01ae19236a45	hunian-fasad-lestari	Hunian Fasad Lestari	Sumedang	\N	0.4231	\N	0.4231	13	f	2026-11-09 17:50:22.304383+00
d764ac05-e384-4166-aecd-bcca3e12c133	hunian-fasad-lestari	Hunian Fasad Lestari	Tasikmalaya	\N	0.3385	\N	0.3385	21	f	2026-11-09 17:50:22.304383+00
41941e8d-3493-4401-8068-a7714019a34f	hunian-fasad-lestari	Hunian Fasad Lestari	Majalengka	\N	0.4548	\N	0.4548	10	f	2026-11-09 17:50:22.304383+00
608fa184-6109-484a-b8f3-2ce957550230	hunian-fasad-lestari	Hunian Fasad Lestari	Pangandaran	\N	0.3808	\N	0.3808	17	f	2026-11-09 17:50:22.304383+00
defd5925-c773-438c-a33f-1463dc3f5a22	hunian-fasad-lestari	Hunian Fasad Lestari	Purwakarta	\N	0.4442	\N	0.4442	11	f	2026-11-09 17:50:22.304383+00
1c544811-7721-4195-85e8-d6f6f45ab2b8	hunian-fasad-lestari	Hunian Fasad Lestari	Subang	\N	0.476	\N	0.476	8	f	2026-11-09 17:50:22.304383+00
3d231c48-0941-4c2d-96a0-5836ac8eecfb	griya-loteng-surya	Griya Loteng Surya	Kota Sukabumi	0.3288	0.3067	0.7442	0.4599	15	f	2026-11-09 17:50:22.304383+00
8b6fa74e-2139-40da-9df8-ce01a7044c29	griya-loteng-surya	Griya Loteng Surya	Bandung	0.3548	0.275	0.7615	0.4638	14	f	2026-11-09 17:50:22.304383+00
53668296-035f-4977-abaf-c257ec062b85	griya-loteng-surya	Griya Loteng Surya	Bandung Barat	0.3029	0.2856	0.7269	0.4385	19	f	2026-11-09 17:50:22.304383+00
1e80d365-fb4b-4ffe-974d-1ce46a8f3c0d	griya-loteng-surya	Griya Loteng Surya	Bekasi	0.2423	0.5183	0.5365	0.4324	20	f	2026-11-09 17:50:22.304383+00
465ce2fc-a5c7-4434-9b2e-a9ccf6bbbfd1	griya-loteng-surya	Griya Loteng Surya	Bogor	0.4413	0.4125	0.6577	0.5038	8	f	2026-11-09 17:50:22.304383+00
59026eca-ed66-422f-8373-48e020176bce	griya-loteng-surya	Griya Loteng Surya	Ciamis	0.3981	0.4019	0.8654	0.5551	2	t	2026-11-09 17:50:22.304383+00
62c1ca74-878d-42d0-9e0c-c23fced5ec23	griya-loteng-surya	Griya Loteng Surya	Cianjur	0.4067	0.3173	0.7962	0.5067	7	t	2026-11-09 17:50:22.304383+00
52b1a792-a130-4612-9ae6-1070c39c1246	griya-loteng-surya	Griya Loteng Surya	Cirebon	0.2769	0.4971	0.4846	0.4196	25	f	2026-11-09 17:50:22.304383+00
fb72877c-ebdb-4343-81cc-88db01cd73c8	griya-loteng-surya	Griya Loteng Surya	Garut	0.3721	0.2962	0.8308	0.4997	9	f	2026-11-09 17:50:22.304383+00
d2b7aabf-3d83-4b85-98ea-10fbfe6aee36	griya-loteng-surya	Griya Loteng Surya	Indramayu	0.225	0.55	0.45	0.4083	27	f	2026-11-09 17:50:22.304383+00
bd8e5b8f-38c4-480d-8348-6ddff7a2fe37	griya-loteng-surya	Griya Loteng Surya	Karawang	0.2337	0.5288	0.5192	0.4272	21	f	2026-11-09 17:50:22.304383+00
0bd03772-1ffd-485f-ab3b-74af912cee6e	griya-loteng-surya	Griya Loteng Surya	Kota Bandung	0.251	0.349	0.675	0.425	23	f	2026-11-09 17:50:22.304383+00
56e40f93-0bb9-448b-accf-f114f4629cdf	griya-loteng-surya	Griya Loteng Surya	Kota Tasikmalaya	0.4327	0.3596	0.9	0.5641	1	t	2026-11-09 17:50:22.304383+00
0685d546-4e77-480a-9000-92b7ef2700eb	griya-loteng-surya	Griya Loteng Surya	Kota Banjar	0.3375	0.4654	0.8481	0.5503	3	t	2026-11-09 17:50:22.304383+00
fa7abe6f-96c2-4a9b-920f-3ddaa1e6ee6a	griya-loteng-surya	Griya Loteng Surya	Kota Bekasi	0.2683	0.5394	0.5538	0.4538	16	f	2026-11-09 17:50:22.304383+00
a21ee4df-715b-40e7-b243-23d7070f7e8f	griya-loteng-surya	Griya Loteng Surya	Kota Bogor	0.45	0.3913	0.6404	0.4939	12	f	2026-11-09 17:50:22.304383+00
35b17800-8280-49ec-ab87-c56097c7cdec	griya-loteng-surya	Griya Loteng Surya	Kota Cimahi	0.2596	0.3279	0.6923	0.4266	22	f	2026-11-09 17:50:22.304383+00
e7913b92-72d9-440b-b157-87db4520190f	griya-loteng-surya	Griya Loteng Surya	Kota Cirebon	0.2942	0.4865	0.4673	0.416	26	f	2026-11-09 17:50:22.304383+00
cc118e27-c3b5-462f-9778-137a2f8cf273	griya-loteng-surya	Griya Loteng Surya	Kota Depok	0.3808	0.5077	0.6058	0.4981	10	f	2026-11-09 17:50:22.304383+00
cd87821a-7b1a-42d0-841d-33fe2da8ce97	griya-loteng-surya	Griya Loteng Surya	Kuningan	0.3462	0.4337	0.7096	0.4965	11	f	2026-11-09 17:50:22.304383+00
c776904f-16aa-4f7a-9a39-697286c73590	griya-loteng-surya	Griya Loteng Surya	Sukabumi	0.4154	0.3702	0.8135	0.533	5	t	2026-11-09 17:50:22.304383+00
42373db3-aa4a-4f69-ad53-9bf7502b8b2e	griya-loteng-surya	Griya Loteng Surya	Sumedang	0.3115	0.4231	0.5885	0.441	18	f	2026-11-09 17:50:22.304383+00
bc55a3f9-5d67-428c-aa40-19c1c38c040d	griya-loteng-surya	Griya Loteng Surya	Tasikmalaya	0.3894	0.3385	0.8827	0.5369	4	t	2026-11-09 17:50:22.304383+00
2b1734ff-7425-4707-87e0-31e2d4d8864c	griya-loteng-surya	Griya Loteng Surya	Majalengka	0.3202	0.4548	0.5712	0.4487	17	f	2026-11-09 17:50:22.304383+00
331b192f-fb79-474d-914e-210a338dfd99	griya-loteng-surya	Griya Loteng Surya	Pangandaran	0.424	0.3808	0.7788	0.5279	6	t	2026-11-09 17:50:22.304383+00
1dfc41b6-b903-4d1b-8764-55b005428a4c	griya-loteng-surya	Griya Loteng Surya	Purwakarta	0.3635	0.4442	0.6231	0.4769	13	f	2026-11-09 17:50:22.304383+00
73ce7b16-320c-40d7-8f9c-fff181c9aaab	griya-loteng-surya	Griya Loteng Surya	Subang	0.2856	0.476	0.5019	0.4212	24	f	2026-11-09 17:50:22.304383+00
85a042f8-4a88-4ed8-b640-cf1763c38c0d	rumah-nusa-melati	Rumah Nusa Melati	Kota Sukabumi	0.5663	0.2603	0.2894	0.372	18	f	2026-11-09 17:50:22.304383+00
50055da6-51bf-4bdd-b499-f18dda1eda24	rumah-nusa-melati	Rumah Nusa Melati	Bandung	0.6111	0.2334	0.2962	0.3802	15	f	2026-11-09 17:50:22.304383+00
6ff2d490-a38f-43e8-bd04-a2339fa48730	rumah-nusa-melati	Rumah Nusa Melati	Bandung Barat	0.5216	0.2423	0.2827	0.3489	24	f	2026-11-09 17:50:22.304383+00
368c7a4f-f2f0-4754-ab3c-2f5f745af033	rumah-nusa-melati	Rumah Nusa Melati	Bekasi	0.4173	0.4398	0.2087	0.3552	22	f	2026-11-09 17:50:22.304383+00
051cc8ff-9575-4af7-961d-62ceb29173e6	rumah-nusa-melati	Rumah Nusa Melati	Bogor	0.7601	0.35	0.2558	0.4553	2	t	2026-11-09 17:50:22.304383+00
da2357d6-6d13-4b7f-8285-943ee41f4812	rumah-nusa-melati	Rumah Nusa Melati	Ciamis	0.6856	0.341	0.3365	0.4544	3	t	2026-11-09 17:50:22.304383+00
1140da6b-a4cd-4b39-8322-7abe2baa1d17	rumah-nusa-melati	Rumah Nusa Melati	Cianjur	0.7005	0.2692	0.3096	0.4264	10	f	2026-11-09 17:50:22.304383+00
fb511c4a-3f21-4d9e-8465-fa95e2984b30	rumah-nusa-melati	Rumah Nusa Melati	Cirebon	0.4769	0.4218	0.1885	0.3624	21	f	2026-11-09 17:50:22.304383+00
7219b520-3135-4dcb-9172-7bd6e5f32184	rumah-nusa-melati	Rumah Nusa Melati	Garut	0.6409	0.2513	0.3231	0.4051	13	f	2026-11-09 17:50:22.304383+00
6814a788-1b84-4981-bebc-6c12bc6073f7	rumah-nusa-melati	Rumah Nusa Melati	Indramayu	0.3875	0.4667	0.175	0.3431	25	f	2026-11-09 17:50:22.304383+00
e0b4cd38-9f38-451f-ae65-ea516a3e7b8a	rumah-nusa-melati	Rumah Nusa Melati	Karawang	0.4024	0.4488	0.2019	0.351	23	f	2026-11-09 17:50:22.304383+00
d1e064b1-1534-4455-9292-d0cb03f30363	rumah-nusa-melati	Rumah Nusa Melati	Kota Bandung	0.4322	0.2962	0.2625	0.3303	27	f	2026-11-09 17:50:22.304383+00
e827b09c-219a-4e6d-bff4-0cde111e0df3	rumah-nusa-melati	Rumah Nusa Melati	Kota Tasikmalaya	0.7452	0.3052	0.35	0.4668	1	t	2026-11-09 17:50:22.304383+00
27459c5c-882e-4520-bd16-7eef82f9db44	rumah-nusa-melati	Rumah Nusa Melati	Kota Banjar	0.5812	0.3949	0.3298	0.4353	8	f	2026-11-09 17:50:22.304383+00
98fd69a4-e1b3-4d48-9bb5-a9e8a3af0379	rumah-nusa-melati	Rumah Nusa Melati	Kota Bekasi	0.462	0.4577	0.2154	0.3784	16	f	2026-11-09 17:50:22.304383+00
703996bd-a45a-4f51-be59-96a2ece45d1b	rumah-nusa-melati	Rumah Nusa Melati	Kota Bogor	0.775	0.3321	0.249	0.452	5	t	2026-11-09 17:50:22.304383+00
0c1e89a6-b441-4bd6-b523-8b61b9074e70	rumah-nusa-melati	Rumah Nusa Melati	Kota Cimahi	0.4471	0.2782	0.2692	0.3315	26	f	2026-11-09 17:50:22.304383+00
7df838f5-a7d3-4004-b297-58f37e8631ed	rumah-nusa-melati	Rumah Nusa Melati	Kota Cirebon	0.5067	0.4128	0.1817	0.3671	19	f	2026-11-09 17:50:22.304383+00
14e947f9-ca5c-452a-902a-040c1fad43a2	rumah-nusa-melati	Rumah Nusa Melati	Kota Depok	0.6558	0.4308	0.2356	0.4407	7	t	2026-11-09 17:50:22.304383+00
0014c96f-2cc3-49e0-89b8-6be8ce245241	rumah-nusa-melati	Rumah Nusa Melati	Kuningan	0.5962	0.368	0.276	0.4134	12	f	2026-11-09 17:50:22.304383+00
a1fb3e1a-0645-4c4d-bb00-d6c530502533	rumah-nusa-melati	Rumah Nusa Melati	Sukabumi	0.7154	0.3141	0.3163	0.4486	6	t	2026-11-09 17:50:22.304383+00
cabbe990-36d7-4bc4-ac25-73e912e30a54	rumah-nusa-melati	Rumah Nusa Melati	Sumedang	0.5365	0.359	0.2288	0.3748	17	f	2026-11-09 17:50:22.304383+00
905a2668-951c-4140-876a-7043158499b7	rumah-nusa-melati	Rumah Nusa Melati	Tasikmalaya	0.6707	0.2872	0.3433	0.4337	9	f	2026-11-09 17:50:22.304383+00
ce8e019e-0f4f-4a03-bce1-3e1805433c62	rumah-nusa-melati	Rumah Nusa Melati	Majalengka	0.5514	0.3859	0.2221	0.3865	14	f	2026-11-09 17:50:22.304383+00
099d0572-deac-461a-9598-bc830028e298	rumah-nusa-melati	Rumah Nusa Melati	Pangandaran	0.7303	0.3231	0.3029	0.4521	4	t	2026-11-09 17:50:22.304383+00
405e5798-d8ad-4bf9-806e-e48551bf9fb2	rumah-nusa-melati	Rumah Nusa Melati	Purwakarta	0.626	0.377	0.2423	0.4151	11	f	2026-11-09 17:50:22.304383+00
b16d6179-64c6-4168-a3a1-2604dba38d35	rumah-nusa-melati	Rumah Nusa Melati	Subang	0.4918	0.4039	0.1952	0.3636	20	f	2026-11-09 17:50:22.304383+00
e8c2f014-de85-42dd-9c7d-b9be84456969	griya-tatami-senja	Griya Tatami Senja	Kota Sukabumi	0.5481	\N	0.4548	0.5014	14	f	2026-11-09 17:50:22.304383+00
edb0288c-1db5-43c0-aed8-6f40a5f80b34	griya-tatami-senja	Griya Tatami Senja	Bandung	0.5913	\N	0.4654	0.5284	11	f	2026-11-09 17:50:22.304383+00
eac0fd89-96f8-4a62-bbbd-34a4e23a492a	griya-tatami-senja	Griya Tatami Senja	Bandung Barat	0.5048	\N	0.4442	0.4745	16	f	2026-11-09 17:50:22.304383+00
533a2142-f97e-41bb-b8c9-f6a0ce4a1c5f	griya-tatami-senja	Griya Tatami Senja	Bekasi	0.4038	\N	0.3279	0.3659	25	f	2026-11-09 17:50:22.304383+00
c1c9ac67-3ede-43d5-bfbb-8e3c7b97b46e	griya-tatami-senja	Griya Tatami Senja	Bogor	0.7356	\N	0.4019	0.5688	8	f	2026-11-09 17:50:22.304383+00
cb55c3ef-e517-41bd-a0c8-b0e2ef48ded5	griya-tatami-senja	Griya Tatami Senja	Ciamis	0.6635	\N	0.5288	0.5962	2	t	2026-11-09 17:50:22.304383+00
f3decae2-5b62-4b78-8c47-b03a41dacb80	griya-tatami-senja	Griya Tatami Senja	Cianjur	0.6779	\N	0.4865	0.5822	6	t	2026-11-09 17:50:22.304383+00
8d80e81c-8766-4325-9d5d-3880f66cab77	griya-tatami-senja	Griya Tatami Senja	Cirebon	0.4615	\N	0.2962	0.3788	24	f	2026-11-09 17:50:22.304383+00
46840f58-fce3-4ce4-8e0a-5487d1fdaa99	griya-tatami-senja	Griya Tatami Senja	Garut	0.6202	\N	0.5077	0.5639	9	f	2026-11-09 17:50:22.304383+00
cdf5b711-51c8-4318-af92-c3725e83c7d4	griya-tatami-senja	Griya Tatami Senja	Indramayu	0.375	\N	0.275	0.325	27	f	2026-11-09 17:50:22.304383+00
5e895e79-7fd9-4754-add4-5c216176e39b	griya-tatami-senja	Griya Tatami Senja	Karawang	0.3894	\N	0.3173	0.3534	26	f	2026-11-09 17:50:22.304383+00
7b4486bd-f0c0-4b54-a749-451f36b6b240	griya-tatami-senja	Griya Tatami Senja	Kota Bandung	0.4183	\N	0.4125	0.4154	20	f	2026-11-09 17:50:22.304383+00
0658e144-300e-4b56-99e1-e0502d1a69cf	griya-tatami-senja	Griya Tatami Senja	Kota Tasikmalaya	0.7212	\N	0.55	0.6356	1	t	2026-11-09 17:50:22.304383+00
e83204ef-03c1-4a9f-b54f-e8f2652c5012	griya-tatami-senja	Griya Tatami Senja	Kota Banjar	0.5625	\N	0.5183	0.5404	10	f	2026-11-09 17:50:22.304383+00
c28c5b81-8d6f-4495-ad4c-7ed944c94d00	griya-tatami-senja	Griya Tatami Senja	Kota Bekasi	0.4471	\N	0.3385	0.3928	21	f	2026-11-09 17:50:22.304383+00
d0617e46-2ed3-403b-b7e8-bd3332405620	griya-tatami-senja	Griya Tatami Senja	Kota Bogor	0.75	\N	0.3913	0.5707	7	t	2026-11-09 17:50:22.304383+00
4c07f84a-acf0-44b0-9cb0-37edcfcfc07e	griya-tatami-senja	Griya Tatami Senja	Kota Cimahi	0.4327	\N	0.4231	0.4279	19	f	2026-11-09 17:50:22.304383+00
5bc2b3a6-4bb7-4d81-b6bb-4b2f26432a83	griya-tatami-senja	Griya Tatami Senja	Kota Cirebon	0.4904	\N	0.2856	0.388	23	f	2026-11-09 17:50:22.304383+00
f9017515-7215-40df-8710-f607ad99f015	griya-tatami-senja	Griya Tatami Senja	Kota Depok	0.6346	\N	0.3702	0.5024	13	f	2026-11-09 17:50:22.304383+00
2b7e525d-35b9-450b-ba80-5641c613687e	griya-tatami-senja	Griya Tatami Senja	Kuningan	0.5769	\N	0.4337	0.5053	12	f	2026-11-09 17:50:22.304383+00
bd365f62-879a-4099-aede-83b1854b5b5d	griya-tatami-senja	Griya Tatami Senja	Sukabumi	0.6923	\N	0.4971	0.5947	3	t	2026-11-09 17:50:22.304383+00
a17db37b-c2ac-40cc-9c16-826560e06619	griya-tatami-senja	Griya Tatami Senja	Sumedang	0.5192	\N	0.3596	0.4394	18	f	2026-11-09 17:50:22.304383+00
9642384d-a7cd-4807-8541-258824ea4ec1	griya-tatami-senja	Griya Tatami Senja	Tasikmalaya	0.649	\N	0.5394	0.5942	4	t	2026-11-09 17:50:22.304383+00
cf6995c1-88fb-4d34-8bb0-4cec33788db2	griya-tatami-senja	Griya Tatami Senja	Majalengka	0.5337	\N	0.349	0.4413	17	f	2026-11-09 17:50:22.304383+00
67c7792d-cdae-4c7f-9273-b9303e1d19b3	griya-tatami-senja	Griya Tatami Senja	Pangandaran	0.7067	\N	0.476	0.5913	5	t	2026-11-09 17:50:22.304383+00
643e1731-59f9-4dfa-a320-1cc2c0f28c03	griya-tatami-senja	Griya Tatami Senja	Purwakarta	0.6058	\N	0.3808	0.4933	15	f	2026-11-09 17:50:22.304383+00
55904dda-c9e7-49b8-9c75-b7d856396224	griya-tatami-senja	Griya Tatami Senja	Subang	0.476	\N	0.3067	0.3913	22	f	2026-11-09 17:50:22.304383+00
ff2f6175-4aab-4dc1-bbd5-df55958b5a68	rumah-palem-utama	Rumah Palem Utama	Kota Sukabumi	0.6212	0.3904	0.3721	0.4612	22	f	2026-11-09 17:50:22.304383+00
4175fee6-bd82-48f7-80b6-f4b89fff505f	rumah-palem-utama	Rumah Palem Utama	Bandung	0.6702	0.35	0.3808	0.467	18	f	2026-11-09 17:50:22.304383+00
b257621c-45d2-45c0-a7d7-18184567812a	rumah-palem-utama	Rumah Palem Utama	Bandung Barat	0.5721	0.3635	0.3635	0.433	25	f	2026-11-09 17:50:22.304383+00
499d9fdd-a632-4b20-9e30-2b7ec89036a9	rumah-palem-utama	Rumah Palem Utama	Bekasi	0.4577	0.6596	0.2683	0.4619	21	f	2026-11-09 17:50:22.304383+00
6d46c4ce-0053-4e6e-94ca-105e994372b1	rumah-palem-utama	Rumah Palem Utama	Bogor	0.8337	0.525	0.3288	0.5625	3	t	2026-11-09 17:50:22.304383+00
06605ab2-dcbf-4278-bcfb-0d5b00b417cb	rumah-palem-utama	Rumah Palem Utama	Ciamis	0.7519	0.5115	0.4327	0.5654	2	t	2026-11-09 17:50:22.304383+00
ea3b5a00-d522-450d-8283-445921992d51	rumah-palem-utama	Rumah Palem Utama	Cianjur	0.7683	0.4038	0.3981	0.5234	10	f	2026-11-09 17:50:22.304383+00
c189229c-d08c-4d18-b1dc-cd250921af92	rumah-palem-utama	Rumah Palem Utama	Cirebon	0.5231	0.6327	0.2423	0.466	19	f	2026-11-09 17:50:22.304383+00
a0a185f8-cd8e-4301-843d-de17f28e5110	rumah-palem-utama	Rumah Palem Utama	Garut	0.7029	0.3769	0.4154	0.4984	13	f	2026-11-09 17:50:22.304383+00
3d3bc551-d78d-4c71-8249-d268a6876921	rumah-palem-utama	Rumah Palem Utama	Indramayu	0.425	0.7	0.225	0.45	24	f	2026-11-09 17:50:22.304383+00
a730bf06-f067-488e-a578-a42e12a23155	rumah-palem-utama	Rumah Palem Utama	Karawang	0.4413	0.6731	0.2596	0.458	23	f	2026-11-09 17:50:22.304383+00
653194aa-32b0-409d-b891-381953e77417	rumah-palem-utama	Rumah Palem Utama	Kota Bandung	0.474	0.4442	0.3375	0.4186	26	f	2026-11-09 17:50:22.304383+00
8f95fd82-2e0a-4bde-ab7d-f3e610e3328f	rumah-palem-utama	Rumah Palem Utama	Kota Tasikmalaya	0.8173	0.4577	0.45	0.575	1	t	2026-11-09 17:50:22.304383+00
0ea6388f-6242-4417-94cf-9ce7827319cf	rumah-palem-utama	Rumah Palem Utama	Kota Banjar	0.6375	0.5923	0.424	0.5513	8	f	2026-11-09 17:50:22.304383+00
aaa9bf5d-ec01-4c93-ae67-b3e088234068	rumah-palem-utama	Rumah Palem Utama	Kota Bekasi	0.5067	0.6865	0.2769	0.4901	14	f	2026-11-09 17:50:22.304383+00
db00727e-7cb9-4d31-bd60-204a60802b03	rumah-palem-utama	Rumah Palem Utama	Kota Bogor	0.85	0.4981	0.3202	0.5561	5	t	2026-11-09 17:50:22.304383+00
5e88c36a-aea5-4f23-9733-8c31d9631704	rumah-palem-utama	Rumah Palem Utama	Kota Cimahi	0.4904	0.4173	0.3462	0.4179	27	f	2026-11-09 17:50:22.304383+00
d5f0b33a-1039-45a6-aed1-805a36f5e073	rumah-palem-utama	Rumah Palem Utama	Kota Cirebon	0.5558	0.6192	0.2337	0.4696	17	f	2026-11-09 17:50:22.304383+00
138b3e47-fa5f-4d7b-bbd8-631e246c0fda	rumah-palem-utama	Rumah Palem Utama	Kota Depok	0.7192	0.6462	0.3029	0.5561	5	t	2026-11-09 17:50:22.304383+00
b880f41e-ebd0-43d7-bc5e-54001a04c587	rumah-palem-utama	Rumah Palem Utama	Kuningan	0.6538	0.5519	0.3548	0.5202	12	f	2026-11-09 17:50:22.304383+00
d8cfe50e-4b5b-4d23-b60f-16ddddebd26c	rumah-palem-utama	Rumah Palem Utama	Sukabumi	0.7846	0.4712	0.4067	0.5542	7	t	2026-11-09 17:50:22.304383+00
b87a6fa2-2880-4760-b881-9b697c52176b	rumah-palem-utama	Rumah Palem Utama	Sumedang	0.5885	0.5385	0.2942	0.4737	16	f	2026-11-09 17:50:22.304383+00
62f094ce-3afc-4105-9c93-a404a1f16745	rumah-palem-utama	Rumah Palem Utama	Tasikmalaya	0.7356	0.4308	0.4413	0.5359	9	f	2026-11-09 17:50:22.304383+00
db9a429d-e12d-4fc9-8f9b-a329bd248b3f	rumah-palem-utama	Rumah Palem Utama	Majalengka	0.6048	0.5788	0.2856	0.4897	15	f	2026-11-09 17:50:22.304383+00
0a4f50e7-c29d-4685-8442-988395e892b6	rumah-palem-utama	Rumah Palem Utama	Pangandaran	0.801	0.4846	0.3894	0.5583	4	t	2026-11-09 17:50:22.304383+00
518df3ed-fa5f-4f22-bf13-10653d2d3c1f	rumah-palem-utama	Rumah Palem Utama	Purwakarta	0.6865	0.5654	0.3115	0.5212	11	f	2026-11-09 17:50:22.304383+00
a9e20054-0c9f-424e-86ea-b99f71fae83f	rumah-palem-utama	Rumah Palem Utama	Subang	0.5394	0.6058	0.251	0.4654	20	f	2026-11-09 17:50:22.304383+00
03ffbe93-536f-429d-b691-6db84c743901	griya-kayu-pelangi	Griya Kayu Pelangi	Kota Sukabumi	0.5663	0.3207	0.3721	0.4197	18	f	2026-11-09 17:50:22.304383+00
0e4f2e29-04b6-489c-a93f-a7b00e6becd1	griya-kayu-pelangi	Griya Kayu Pelangi	Bandung	0.6111	0.2875	0.3808	0.4264	16	f	2026-11-09 17:50:22.304383+00
0cebe853-1785-4e92-903a-f02e9b2ca799	griya-kayu-pelangi	Griya Kayu Pelangi	Bandung Barat	0.5216	0.2986	0.3635	0.3946	25	f	2026-11-09 17:50:22.304383+00
11aa9985-c917-4228-881d-b0a8168ba81b	griya-kayu-pelangi	Griya Kayu Pelangi	Bekasi	0.4173	0.5418	0.2683	0.4091	22	f	2026-11-09 17:50:22.304383+00
15529d1f-2d5f-494a-a9ba-748a41d623bd	griya-kayu-pelangi	Griya Kayu Pelangi	Bogor	0.7601	0.4312	0.3288	0.5067	3	t	2026-11-09 17:50:22.304383+00
5b459a61-8ffd-4267-ad27-da7fa176282f	griya-kayu-pelangi	Griya Kayu Pelangi	Ciamis	0.6856	0.4202	0.4327	0.5128	2	t	2026-11-09 17:50:22.304383+00
8a3f2519-e11f-4379-aea4-35b3a8a63a16	griya-kayu-pelangi	Griya Kayu Pelangi	Cianjur	0.7005	0.3317	0.3981	0.4768	10	f	2026-11-09 17:50:22.304383+00
a75ffc9f-392b-43ee-a893-41f6a1a13e19	griya-kayu-pelangi	Griya Kayu Pelangi	Cirebon	0.4769	0.5197	0.2423	0.413	21	f	2026-11-09 17:50:22.304383+00
83d89738-ed58-4ec0-9855-d85b0c423912	griya-kayu-pelangi	Griya Kayu Pelangi	Garut	0.6409	0.3096	0.4154	0.4553	13	f	2026-11-09 17:50:22.304383+00
f4766397-7658-458d-9460-f325dd80991e	griya-kayu-pelangi	Griya Kayu Pelangi	Indramayu	0.3875	0.575	0.225	0.3958	24	f	2026-11-09 17:50:22.304383+00
5a142cbe-a7c1-4125-b02d-d120574c782c	griya-kayu-pelangi	Griya Kayu Pelangi	Karawang	0.4024	0.5529	0.2596	0.405	23	f	2026-11-09 17:50:22.304383+00
aaa8e20f-80f2-4f19-a99d-d397810cb0e5	griya-kayu-pelangi	Griya Kayu Pelangi	Kota Bandung	0.4322	0.3649	0.3375	0.3782	27	f	2026-11-09 17:50:22.304383+00
220a4283-2a23-4d60-a875-5703efec17ec	griya-kayu-pelangi	Griya Kayu Pelangi	Kota Tasikmalaya	0.7452	0.376	0.45	0.5237	1	t	2026-11-09 17:50:22.304383+00
439c5f70-3466-4442-9e21-f8ad649853ce	griya-kayu-pelangi	Griya Kayu Pelangi	Kota Banjar	0.5812	0.4865	0.424	0.4973	7	t	2026-11-09 17:50:22.304383+00
b2ee226c-b7c2-4d32-a9f2-60426f86e85a	griya-kayu-pelangi	Griya Kayu Pelangi	Kota Bekasi	0.462	0.5639	0.2769	0.4343	15	f	2026-11-09 17:50:22.304383+00
27334cc2-eefc-4b5d-9337-6547cd32d7c5	griya-kayu-pelangi	Griya Kayu Pelangi	Kota Bogor	0.775	0.4091	0.3202	0.5014	6	t	2026-11-09 17:50:22.304383+00
9ca1b88c-5a9a-4e39-b13b-34156cf53e1e	griya-kayu-pelangi	Griya Kayu Pelangi	Kota Cimahi	0.4471	0.3428	0.3462	0.3787	26	f	2026-11-09 17:50:22.304383+00
fae45a66-0877-4e6c-92b8-136051eb8c49	griya-kayu-pelangi	Griya Kayu Pelangi	Kota Cirebon	0.5067	0.5087	0.2337	0.4163	19	f	2026-11-09 17:50:22.304383+00
dc87bf23-547b-47f5-8d30-1e7ca2b70f29	griya-kayu-pelangi	Griya Kayu Pelangi	Kota Depok	0.6558	0.5308	0.3029	0.4965	8	f	2026-11-09 17:50:22.304383+00
77d22751-1ac9-4a5b-9ed3-f1c67e0648dd	griya-kayu-pelangi	Griya Kayu Pelangi	Kuningan	0.5962	0.4534	0.3548	0.4681	11	f	2026-11-09 17:50:22.304383+00
9835e117-7d5d-44fc-bd2c-76ea4099335f	griya-kayu-pelangi	Griya Kayu Pelangi	Sukabumi	0.7154	0.387	0.4067	0.503	5	t	2026-11-09 17:50:22.304383+00
46de41af-bdf1-4dab-978f-53b44df93b3d	griya-kayu-pelangi	Griya Kayu Pelangi	Sumedang	0.5365	0.4423	0.2942	0.4244	17	f	2026-11-09 17:50:22.304383+00
3b87812e-f6ba-482c-b91b-5b0ddadefd39	griya-kayu-pelangi	Griya Kayu Pelangi	Tasikmalaya	0.6707	0.3538	0.4413	0.4886	9	f	2026-11-09 17:50:22.304383+00
2a4bb5e7-a4df-49d5-acf7-4d586eae01a6	griya-kayu-pelangi	Griya Kayu Pelangi	Majalengka	0.5514	0.4755	0.2856	0.4375	14	f	2026-11-09 17:50:22.304383+00
7503559f-4167-49fc-85b8-00e1e93116c7	griya-kayu-pelangi	Griya Kayu Pelangi	Pangandaran	0.7303	0.3981	0.3894	0.5059	4	t	2026-11-09 17:50:22.304383+00
4e4e1eab-048a-48e7-aa87-6f304f9a1288	griya-kayu-pelangi	Griya Kayu Pelangi	Purwakarta	0.626	0.4644	0.3115	0.4673	12	f	2026-11-09 17:50:22.304383+00
440c963e-f192-4a76-8714-b01a76de3f75	griya-kayu-pelangi	Griya Kayu Pelangi	Subang	0.4918	0.4976	0.251	0.4135	20	f	2026-11-09 17:50:22.304383+00
e8ed77da-8d78-4d68-925c-44bd78be8250	rumah-rindang-teratai	Rumah Rindang Teratai	Kota Sukabumi	0.6212	0.3486	\N	0.4849	24	f	2026-11-09 17:50:22.304383+00
e0204ccc-3ea3-4343-adc3-3b25bdead75c	rumah-rindang-teratai	Rumah Rindang Teratai	Bandung	0.6702	0.3125	\N	0.4913	23	f	2026-11-09 17:50:22.304383+00
507a1334-df93-4672-9b2a-3303f74fb190	rumah-rindang-teratai	Rumah Rindang Teratai	Bandung Barat	0.5721	0.3245	\N	0.4483	25	f	2026-11-09 17:50:22.304383+00
d4d092fe-1723-4b08-a82f-455a68024cd6	rumah-rindang-teratai	Rumah Rindang Teratai	Bekasi	0.4577	0.5889	\N	0.5233	20	f	2026-11-09 17:50:22.304383+00
3f302e55-9035-4b17-971e-1e999e3b37ee	rumah-rindang-teratai	Rumah Rindang Teratai	Bogor	0.8337	0.4688	\N	0.6512	1	t	2026-11-09 17:50:22.304383+00
a8de5cd2-f25e-4cad-863f-9c200b2c6125	rumah-rindang-teratai	Rumah Rindang Teratai	Ciamis	0.7519	0.4567	\N	0.6043	6	t	2026-11-09 17:50:22.304383+00
461db02a-3184-4029-b382-bfbafd903fcf	rumah-rindang-teratai	Rumah Rindang Teratai	Cianjur	0.7683	0.3606	\N	0.5644	11	f	2026-11-09 17:50:22.304383+00
1df1c759-4a19-4cdc-b9d3-921606553ccd	rumah-rindang-teratai	Rumah Rindang Teratai	Cirebon	0.5231	0.5649	\N	0.544	16	f	2026-11-09 17:50:22.304383+00
d3f718de-f076-488d-b244-cdc1aead35bd	rumah-rindang-teratai	Rumah Rindang Teratai	Garut	0.7029	0.3365	\N	0.5197	22	f	2026-11-09 17:50:22.304383+00
3a2e1642-8663-4a93-85f3-4d84e509f195	rumah-rindang-teratai	Rumah Rindang Teratai	Indramayu	0.425	0.625	\N	0.525	19	f	2026-11-09 17:50:22.304383+00
746212b4-b8ab-49cc-a7c0-05a0f38b31da	rumah-rindang-teratai	Rumah Rindang Teratai	Karawang	0.4413	0.601	\N	0.5212	21	f	2026-11-09 17:50:22.304383+00
643814e6-f38e-4125-a7e2-e523803d7652	rumah-rindang-teratai	Rumah Rindang Teratai	Kota Bandung	0.474	0.3966	\N	0.4353	26	f	2026-11-09 17:50:22.304383+00
9e9dd188-c352-4e6c-9f94-9c70c4212947	rumah-rindang-teratai	Rumah Rindang Teratai	Kota Tasikmalaya	0.8173	0.4087	\N	0.613	5	t	2026-11-09 17:50:22.304383+00
2f0e5cf6-c89e-4468-86ff-c3602f889633	rumah-rindang-teratai	Rumah Rindang Teratai	Kota Banjar	0.6375	0.5288	\N	0.5832	9	f	2026-11-09 17:50:22.304383+00
11e14cb9-0d74-4fe2-aebb-b2f2d9f15d98	rumah-rindang-teratai	Rumah Rindang Teratai	Kota Bekasi	0.5067	0.613	\N	0.5599	14	f	2026-11-09 17:50:22.304383+00
2477ed56-e6df-43ab-aad0-aab29701e4e4	rumah-rindang-teratai	Rumah Rindang Teratai	Kota Bogor	0.85	0.4447	\N	0.6474	3	t	2026-11-09 17:50:22.304383+00
87671b94-c3e9-4194-9afd-8e14c3f54037	rumah-rindang-teratai	Rumah Rindang Teratai	Kota Cimahi	0.4904	0.3726	\N	0.4315	27	f	2026-11-09 17:50:22.304383+00
283da88d-e0ad-4bcc-bc60-152e7aab8e79	rumah-rindang-teratai	Rumah Rindang Teratai	Kota Cirebon	0.5558	0.5529	\N	0.5543	15	f	2026-11-09 17:50:22.304383+00
fdce96fc-2213-40e4-9ec1-9e592eaebc65	rumah-rindang-teratai	Rumah Rindang Teratai	Kota Depok	0.7192	0.5769	\N	0.6481	2	t	2026-11-09 17:50:22.304383+00
73a9cbe9-0c84-44f8-9f69-59c858975133	rumah-rindang-teratai	Rumah Rindang Teratai	Kuningan	0.6538	0.4928	\N	0.5733	10	f	2026-11-09 17:50:22.304383+00
7834b83f-4f58-46f1-b695-8bba8d9ef507	rumah-rindang-teratai	Rumah Rindang Teratai	Sukabumi	0.7846	0.4207	\N	0.6026	7	t	2026-11-09 17:50:22.304383+00
2b2186fd-0e2d-4190-a072-cb80c57ff4c3	rumah-rindang-teratai	Rumah Rindang Teratai	Sumedang	0.5885	0.4808	\N	0.5346	18	f	2026-11-09 17:50:22.304383+00
6db0d81c-9831-48a4-a8e9-25aef77193bf	rumah-rindang-teratai	Rumah Rindang Teratai	Tasikmalaya	0.7356	0.3846	\N	0.5601	13	f	2026-11-09 17:50:22.304383+00
caed4c0b-aa17-4125-8a7d-341562943fd1	rumah-rindang-teratai	Rumah Rindang Teratai	Majalengka	0.6048	0.5168	\N	0.5608	12	f	2026-11-09 17:50:22.304383+00
e3ae94bc-bffb-42bd-8032-af57c5e1782b	rumah-rindang-teratai	Rumah Rindang Teratai	Pangandaran	0.801	0.4327	\N	0.6168	4	t	2026-11-09 17:50:22.304383+00
40cb1c48-f035-4b94-a181-52914ca84348	rumah-rindang-teratai	Rumah Rindang Teratai	Purwakarta	0.6865	0.5048	\N	0.5957	8	f	2026-11-09 17:50:22.304383+00
6ba72054-d181-451c-b3e1-148f768d5913	rumah-rindang-teratai	Rumah Rindang Teratai	Subang	0.5394	0.5409	\N	0.5401	17	f	2026-11-09 17:50:22.304383+00
8d9929ac-de76-4d95-992d-eb34588e3c39	griya-panorama-fajar	Griya Panorama Fajar	Kota Sukabumi	0.3288	0.474	0.7442	0.5157	19	f	2026-11-09 17:50:22.304383+00
e0c76d97-23bc-4530-9dea-e40a1ae739dd	griya-panorama-fajar	Griya Panorama Fajar	Bandung	0.3548	0.425	0.7615	0.5138	20	f	2026-11-09 17:50:22.304383+00
28807e4e-a42b-419d-88fc-ea10ea5ddfc6	griya-panorama-fajar	Griya Panorama Fajar	Bandung Barat	0.3029	0.4413	0.7269	0.4904	25	f	2026-11-09 17:50:22.304383+00
0ad31524-46d6-46d5-8ec2-ce30a444e88d	griya-panorama-fajar	Griya Panorama Fajar	Bekasi	0.2423	0.801	0.5365	0.5266	16	f	2026-11-09 17:50:22.304383+00
57b124b9-e63a-4262-b89f-6d8d7b2b4625	griya-panorama-fajar	Griya Panorama Fajar	Bogor	0.4413	0.6375	0.6577	0.5788	8	f	2026-11-09 17:50:22.304383+00
57ce6e24-0911-4b2c-9702-1d9a096044ce	griya-panorama-fajar	Griya Panorama Fajar	Ciamis	0.3981	0.6212	0.8654	0.6282	3	t	2026-11-09 17:50:22.304383+00
c9949baf-5037-4cd3-9347-56eb629bb897	griya-panorama-fajar	Griya Panorama Fajar	Cianjur	0.4067	0.4904	0.7962	0.5644	11	f	2026-11-09 17:50:22.304383+00
8c6e018c-4de1-4a25-b4ab-0c0d5c7395b8	griya-panorama-fajar	Griya Panorama Fajar	Cirebon	0.2769	0.7683	0.4846	0.5099	21	f	2026-11-09 17:50:22.304383+00
82bd6dbb-e3a7-45c8-acb8-441e9a3566cf	griya-panorama-fajar	Griya Panorama Fajar	Garut	0.3721	0.4577	0.8308	0.5535	13	f	2026-11-09 17:50:22.304383+00
66b4b9ce-20ec-4afe-baa7-dd82d00aa536	griya-panorama-fajar	Griya Panorama Fajar	Indramayu	0.225	0.85	0.45	0.5083	22	f	2026-11-09 17:50:22.304383+00
983a1550-79bc-431d-81df-b8c44021842c	griya-panorama-fajar	Griya Panorama Fajar	Karawang	0.2337	0.8173	0.5192	0.5234	17	f	2026-11-09 17:50:22.304383+00
4ffa6444-fdd3-4408-98de-e26c2d94bce6	griya-panorama-fajar	Griya Panorama Fajar	Kota Bandung	0.251	0.5394	0.675	0.4885	26	f	2026-11-09 17:50:22.304383+00
105fedd8-a479-412f-9455-551605de326e	griya-panorama-fajar	Griya Panorama Fajar	Kota Tasikmalaya	0.4327	0.5558	0.9	0.6295	2	t	2026-11-09 17:50:22.304383+00
7d525fbf-d729-443e-a990-c160842e7fba	griya-panorama-fajar	Griya Panorama Fajar	Kota Banjar	0.3375	0.7192	0.8481	0.6349	1	t	2026-11-09 17:50:22.304383+00
3f1be3f2-e903-4672-957f-b7a904c1c80a	griya-panorama-fajar	Griya Panorama Fajar	Kota Bekasi	0.2683	0.8337	0.5538	0.5519	14	f	2026-11-09 17:50:22.304383+00
59ff4456-72b9-4dad-9c1e-cf714542a970	griya-panorama-fajar	Griya Panorama Fajar	Kota Bogor	0.45	0.6048	0.6404	0.5651	10	f	2026-11-09 17:50:22.304383+00
e79bca94-0060-4fc1-b3c7-4eb7bb8d372f	griya-panorama-fajar	Griya Panorama Fajar	Kota Cimahi	0.2596	0.5067	0.6923	0.4862	27	f	2026-11-09 17:50:22.304383+00
2ad38370-be85-4009-acbf-65d2721709e5	griya-panorama-fajar	Griya Panorama Fajar	Kota Cirebon	0.2942	0.7519	0.4673	0.5045	24	f	2026-11-09 17:50:22.304383+00
381a9272-3c53-4dbb-9924-04b5a968cecb	griya-panorama-fajar	Griya Panorama Fajar	Kota Depok	0.3808	0.7846	0.6058	0.5904	7	t	2026-11-09 17:50:22.304383+00
aac24953-5162-4e88-8f81-0c6e2532e517	griya-panorama-fajar	Griya Panorama Fajar	Kuningan	0.3462	0.6702	0.7096	0.5753	9	f	2026-11-09 17:50:22.304383+00
f4ab2016-3bc2-498b-ba1c-4e98bcf128dc	griya-panorama-fajar	Griya Panorama Fajar	Sukabumi	0.4154	0.5721	0.8135	0.6003	4	t	2026-11-09 17:50:22.304383+00
971010c7-b3e1-4d21-94af-787ecf9ad6df	griya-panorama-fajar	Griya Panorama Fajar	Sumedang	0.3115	0.6538	0.5885	0.5179	18	f	2026-11-09 17:50:22.304383+00
a9c6dd5c-938f-47d1-acbe-f8b8778db618	griya-panorama-fajar	Griya Panorama Fajar	Tasikmalaya	0.3894	0.5231	0.8827	0.5984	5	t	2026-11-09 17:50:22.304383+00
bd0a0685-eff1-4500-aae0-3800449f4d9b	griya-panorama-fajar	Griya Panorama Fajar	Majalengka	0.3202	0.7029	0.5712	0.5314	15	f	2026-11-09 17:50:22.304383+00
3d6794b1-01d0-4b57-99ec-515306b707ae	griya-panorama-fajar	Griya Panorama Fajar	Pangandaran	0.424	0.5885	0.7788	0.5971	6	t	2026-11-09 17:50:22.304383+00
a1d0c037-55d1-4729-b2b1-bac5ddba5583	griya-panorama-fajar	Griya Panorama Fajar	Purwakarta	0.3635	0.6865	0.6231	0.5577	12	f	2026-11-09 17:50:22.304383+00
9a17fa79-2582-41da-b69c-2390fdc54e8c	griya-panorama-fajar	Griya Panorama Fajar	Subang	0.2856	0.7356	0.5019	0.5077	23	f	2026-11-09 17:50:22.304383+00
8de34db7-ff2f-4228-8527-92531ec2137a	rumah-pinus-nirwana	Rumah Pinus Nirwana	Kota Sukabumi	0.475	0.3904	0.7442	0.5365	17	t	2026-11-09 17:50:22.304383+00
f461fddf-9197-4c39-9d23-ee45a7796ef8	rumah-pinus-nirwana	Rumah Pinus Nirwana	Bandung	0.5125	0.35	0.7615	0.5413	15	t	2026-11-09 17:50:22.304383+00
a95e3ede-620b-443d-b21f-dcc1c83efeb0	rumah-pinus-nirwana	Rumah Pinus Nirwana	Bandung Barat	0.4375	0.3635	0.7269	0.5093	21	t	2026-11-09 17:50:22.304383+00
7f3f77ba-5dab-43c4-8a85-aa57c4f8e580	rumah-pinus-nirwana	Rumah Pinus Nirwana	Bekasi	0.35	0.6596	0.5365	0.5154	19	f	2026-11-09 17:50:22.304383+00
14ebf8af-b7a6-4e5c-a0be-930feadb7022	rumah-pinus-nirwana	Rumah Pinus Nirwana	Bogor	0.6375	0.525	0.6577	0.6067	7	t	2026-11-09 17:50:22.304383+00
f436f298-0963-42b7-a1a6-edac6c108a1d	rumah-pinus-nirwana	Rumah Pinus Nirwana	Ciamis	0.575	0.5115	0.8654	0.6506	2	t	2026-11-09 17:50:22.304383+00
f6d9e785-de4c-49b0-9429-fc6473410644	rumah-pinus-nirwana	Rumah Pinus Nirwana	Cianjur	0.5875	0.4038	0.7962	0.5958	10	f	2026-11-09 17:50:22.304383+00
3c1a3d6e-5c95-4aa9-ae5e-d09dc8ffea7f	rumah-pinus-nirwana	Rumah Pinus Nirwana	Cirebon	0.4	0.6327	0.4846	0.5058	23	f	2026-11-09 17:50:22.304383+00
f6038f24-4937-4cdb-950a-e2c880fcfcfc	rumah-pinus-nirwana	Rumah Pinus Nirwana	Garut	0.5375	0.3769	0.8308	0.5817	12	f	2026-11-09 17:50:22.304383+00
f7a7b260-49d5-4ccb-b4db-42ffc30e7ddb	rumah-pinus-nirwana	Rumah Pinus Nirwana	Indramayu	0.325	0.7	0.45	0.4917	27	f	2026-11-09 17:50:22.304383+00
e8ad507f-38bf-4e51-8b5d-0405a280aacd	rumah-pinus-nirwana	Rumah Pinus Nirwana	Karawang	0.3375	0.6731	0.5192	0.5099	20	f	2026-11-09 17:50:22.304383+00
06ffc8c4-9a08-4cb3-964d-7e5edd8add6f	rumah-pinus-nirwana	Rumah Pinus Nirwana	Kota Bandung	0.3625	0.4442	0.675	0.4939	26	f	2026-11-09 17:50:22.304383+00
36688f1e-fd9b-4aae-b75b-68b547e1045a	rumah-pinus-nirwana	Rumah Pinus Nirwana	Kota Tasikmalaya	0.625	0.4577	0.9	0.6609	1	t	2026-11-09 17:50:22.304383+00
0c80d532-5023-4632-a5dd-db60cdf180eb	rumah-pinus-nirwana	Rumah Pinus Nirwana	Kota Banjar	0.4875	0.5923	0.8481	0.6426	3	t	2026-11-09 17:50:22.304383+00
2ac27b7b-c9b4-4593-9e7f-b47ba0cb30d2	rumah-pinus-nirwana	Rumah Pinus Nirwana	Kota Bekasi	0.3875	0.6865	0.5538	0.5426	14	f	2026-11-09 17:50:22.304383+00
7b69d01c-7e1a-4192-9f8d-c6ce02ece0b6	rumah-pinus-nirwana	Rumah Pinus Nirwana	Kota Bogor	0.65	0.4981	0.6404	0.5962	9	f	2026-11-09 17:50:22.304383+00
c09dc77c-aa80-4548-8e3e-dc6b5069476a	rumah-pinus-nirwana	Rumah Pinus Nirwana	Kota Cimahi	0.375	0.4173	0.6923	0.4949	25	f	2026-11-09 17:50:22.304383+00
2d833dda-9d9e-4463-9f47-6518d3209c64	rumah-pinus-nirwana	Rumah Pinus Nirwana	Kota Cirebon	0.425	0.6192	0.4673	0.5038	24	f	2026-11-09 17:50:22.304383+00
4bd0682e-0207-4686-9c14-27336a4ffa43	rumah-pinus-nirwana	Rumah Pinus Nirwana	Kota Depok	0.55	0.6462	0.6058	0.6006	8	f	2026-11-09 17:50:22.304383+00
91905fc2-cdd9-4ed2-ac78-aac16b1dea7a	rumah-pinus-nirwana	Rumah Pinus Nirwana	Kuningan	0.5	0.5519	0.7096	0.5872	11	f	2026-11-09 17:50:22.304383+00
6b623660-f55b-4c37-b84a-876d85cc070d	rumah-pinus-nirwana	Rumah Pinus Nirwana	Sukabumi	0.6	0.4712	0.8135	0.6282	4	t	2026-11-09 17:50:22.304383+00
bdae2f58-f6b8-452d-91f1-f94dd9f091b5	rumah-pinus-nirwana	Rumah Pinus Nirwana	Sumedang	0.45	0.5385	0.5885	0.5256	18	f	2026-11-09 17:50:22.767734+00
69de5f79-f52f-4715-ae60-d1b90bbe774c	rumah-pinus-nirwana	Rumah Pinus Nirwana	Tasikmalaya	0.5625	0.4308	0.8827	0.6253	5	t	2026-11-09 17:50:22.767734+00
0e06c0a7-2c6b-4136-adb9-d8fe749816e7	rumah-pinus-nirwana	Rumah Pinus Nirwana	Majalengka	0.4625	0.5788	0.5712	0.5375	16	f	2026-11-09 17:50:22.767734+00
df3d15fa-a3d5-40aa-be6c-38f88d3c3602	rumah-pinus-nirwana	Rumah Pinus Nirwana	Pangandaran	0.6125	0.4846	0.7788	0.6253	5	t	2026-11-09 17:50:22.767734+00
0c3043ea-4135-4dc0-89ca-3d35f92d315d	rumah-pinus-nirwana	Rumah Pinus Nirwana	Purwakarta	0.525	0.5654	0.6231	0.5712	13	f	2026-11-09 17:50:22.767734+00
7085517c-02d3-4a88-82d1-c41f41769be8	rumah-pinus-nirwana	Rumah Pinus Nirwana	Subang	0.4125	0.6058	0.5019	0.5067	22	f	2026-11-09 17:50:22.767734+00
9046e7c7-8da8-4454-8275-72f7b5eb7120	griya-kubus-teratai	Griya Kubus Teratai	Kota Sukabumi	\N	0.474	\N	0.474	24	f	2026-11-09 17:50:22.767734+00
f7c2c593-07a1-4bd2-b0bb-309b28f38dc6	griya-kubus-teratai	Griya Kubus Teratai	Bandung	\N	0.425	\N	0.425	27	f	2026-11-09 17:50:22.767734+00
3656e3a8-911c-4db4-b7f9-337081a53ef7	griya-kubus-teratai	Griya Kubus Teratai	Bandung Barat	\N	0.4413	\N	0.4413	26	f	2026-11-09 17:50:22.767734+00
5372ff0d-4c75-47e6-9e5e-99a1046d8960	griya-kubus-teratai	Griya Kubus Teratai	Bekasi	\N	0.801	\N	0.801	4	t	2026-11-09 17:50:22.767734+00
e7f154cb-a218-4de2-a8a6-a8bf5ac1b772	griya-kubus-teratai	Griya Kubus Teratai	Bogor	\N	0.6375	\N	0.6375	14	f	2026-11-09 17:50:22.767734+00
1f45a5e0-52bf-4bca-9796-57de44a596ed	griya-kubus-teratai	Griya Kubus Teratai	Ciamis	\N	0.6212	\N	0.6212	15	f	2026-11-09 17:50:22.767734+00
559deca9-bea2-40b3-a3e3-943a17741359	griya-kubus-teratai	Griya Kubus Teratai	Cianjur	\N	0.4904	\N	0.4904	23	f	2026-11-09 17:50:22.767734+00
00c86fb6-2dee-4fdd-8ec9-2ed21c30aa88	griya-kubus-teratai	Griya Kubus Teratai	Cirebon	\N	0.7683	\N	0.7683	6	t	2026-11-09 17:50:22.767734+00
d3d23f1a-303b-4748-b452-2b2532af6986	griya-kubus-teratai	Griya Kubus Teratai	Garut	\N	0.4577	\N	0.4577	25	f	2026-11-09 17:50:22.767734+00
ac188330-78f6-4bed-b843-2a36134551e5	griya-kubus-teratai	Griya Kubus Teratai	Indramayu	\N	0.85	\N	0.85	1	t	2026-11-09 17:50:22.767734+00
64989118-d196-4765-914c-9241ccc3cb91	griya-kubus-teratai	Griya Kubus Teratai	Karawang	\N	0.8173	\N	0.8173	3	t	2026-11-09 17:50:22.767734+00
18e15c79-6137-41ed-b21f-3c2881efd1fc	griya-kubus-teratai	Griya Kubus Teratai	Kota Bandung	\N	0.5394	\N	0.5394	20	t	2026-11-09 17:50:22.767734+00
c0af9a25-d63d-484b-bf7b-e1ba3530b203	griya-kubus-teratai	Griya Kubus Teratai	Kota Tasikmalaya	\N	0.5558	\N	0.5558	19	f	2026-11-09 17:50:22.767734+00
7c8bb2ce-28d7-4689-b95b-700a6c4a8a07	griya-kubus-teratai	Griya Kubus Teratai	Kota Banjar	\N	0.7192	\N	0.7192	9	f	2026-11-09 17:50:22.767734+00
34ca063d-3514-4798-a921-3ea71d455dd7	griya-kubus-teratai	Griya Kubus Teratai	Kota Bekasi	\N	0.8337	\N	0.8337	2	t	2026-11-09 17:50:22.767734+00
5e590a90-52eb-479d-a372-a2d04ec96f9d	griya-kubus-teratai	Griya Kubus Teratai	Kota Bogor	\N	0.6048	\N	0.6048	16	f	2026-11-09 17:50:22.767734+00
9c598367-82f0-4332-aa3a-476612305f88	griya-kubus-teratai	Griya Kubus Teratai	Kota Cimahi	\N	0.5067	\N	0.5067	22	t	2026-11-09 17:50:22.767734+00
6472c7c0-9663-4848-a361-c50ee4324b7f	griya-kubus-teratai	Griya Kubus Teratai	Kota Cirebon	\N	0.7519	\N	0.7519	7	t	2026-11-09 17:50:22.767734+00
b718e4de-bc3b-4071-bd41-e2d694097a6f	griya-kubus-teratai	Griya Kubus Teratai	Kota Depok	\N	0.7846	\N	0.7846	5	t	2026-11-09 17:50:22.767734+00
df8b2306-8c0f-4995-8e0c-22a25598bfd0	griya-kubus-teratai	Griya Kubus Teratai	Kuningan	\N	0.6702	\N	0.6702	12	f	2026-11-09 17:50:22.767734+00
d5b6b406-84a7-4b34-bf02-c7df6b110b78	griya-kubus-teratai	Griya Kubus Teratai	Sukabumi	\N	0.5721	\N	0.5721	18	f	2026-11-09 17:50:22.767734+00
5e877050-d6f6-4c03-af07-f293d3ed4e0f	griya-kubus-teratai	Griya Kubus Teratai	Sumedang	\N	0.6538	\N	0.6538	13	t	2026-11-09 17:50:22.767734+00
4cbfecd4-175c-4427-95e2-1e42f48656fa	griya-kubus-teratai	Griya Kubus Teratai	Tasikmalaya	\N	0.5231	\N	0.5231	21	f	2026-11-09 17:50:22.767734+00
d9e13624-c1fc-42bb-8c49-f716eb3c0ad1	griya-kubus-teratai	Griya Kubus Teratai	Majalengka	\N	0.7029	\N	0.7029	10	t	2026-11-09 17:50:22.767734+00
311e5a4e-9956-4d56-bc06-67a08031fe09	griya-kubus-teratai	Griya Kubus Teratai	Pangandaran	\N	0.5885	\N	0.5885	17	f	2026-11-09 17:50:22.767734+00
1f375c52-8b79-4b15-a628-59cbf902c4f3	griya-kubus-teratai	Griya Kubus Teratai	Purwakarta	\N	0.6865	\N	0.6865	11	f	2026-11-09 17:50:22.767734+00
943e393b-8611-4ddd-a4c2-81e2882158ed	griya-kubus-teratai	Griya Kubus Teratai	Subang	\N	0.7356	\N	0.7356	8	t	2026-11-09 17:50:22.767734+00
4003c1a1-d2f6-4793-8a20-4d4bf761dcde	rumah-mesin-senja	Rumah Mesin Senja	Kota Sukabumi	0.5115	\N	0.4135	0.4625	14	f	2026-11-09 17:50:22.767734+00
5154f7c8-3d01-49dc-8d6b-504c24bec6fd	rumah-mesin-senja	Rumah Mesin Senja	Bandung	0.5519	\N	0.4231	0.4875	11	f	2026-11-09 17:50:22.767734+00
a63a870d-3ab7-4faa-81b2-6ac13f112a88	rumah-mesin-senja	Rumah Mesin Senja	Bandung Barat	0.4712	\N	0.4038	0.4375	16	f	2026-11-09 17:50:22.767734+00
6c653fdf-3bab-4582-bd14-bc13880d3b73	rumah-mesin-senja	Rumah Mesin Senja	Bekasi	0.3769	\N	0.2981	0.3375	25	f	2026-11-09 17:50:22.767734+00
6af68846-f015-4819-94a1-c9b9ae213d20	rumah-mesin-senja	Rumah Mesin Senja	Bogor	0.6865	\N	0.3654	0.526	8	f	2026-11-09 17:50:22.767734+00
d05f3384-fea4-4e77-94e1-78c16ce19719	rumah-mesin-senja	Rumah Mesin Senja	Ciamis	0.6192	\N	0.4808	0.55	2	t	2026-11-09 17:50:22.767734+00
5f2eed63-7c67-4830-ac14-043ad5bcb13c	rumah-mesin-senja	Rumah Mesin Senja	Cianjur	0.6327	\N	0.4423	0.5375	6	t	2026-11-09 17:50:22.767734+00
112d97f5-cef3-4dc9-9ae8-9ce345e1c5be	rumah-mesin-senja	Rumah Mesin Senja	Cirebon	0.4308	\N	0.2692	0.35	24	f	2026-11-09 17:50:22.767734+00
70f1e349-9dc9-4033-bc07-15bf5130d324	rumah-mesin-senja	Rumah Mesin Senja	Garut	0.5788	\N	0.4615	0.5202	9	f	2026-11-09 17:50:22.767734+00
cb9ba2a5-74f7-4b67-ae24-7e32788aecee	rumah-mesin-senja	Rumah Mesin Senja	Indramayu	0.35	\N	0.25	0.3	27	f	2026-11-09 17:50:22.767734+00
01077c2a-c515-46f6-89bd-ea33303a6a4b	rumah-mesin-senja	Rumah Mesin Senja	Karawang	0.3635	\N	0.2885	0.326	26	f	2026-11-09 17:50:22.767734+00
d9fa80cb-affb-4b63-acb7-2e8d6b6be133	rumah-mesin-senja	Rumah Mesin Senja	Kota Bandung	0.3904	\N	0.375	0.3827	20	f	2026-11-09 17:50:22.767734+00
74ceeb8c-dede-475c-9298-62e8f40c761c	rumah-mesin-senja	Rumah Mesin Senja	Kota Tasikmalaya	0.6731	\N	0.5	0.5865	1	t	2026-11-09 17:50:22.767734+00
390f09cc-9b73-40b1-9205-134f2442e66c	rumah-mesin-senja	Rumah Mesin Senja	Kota Banjar	0.525	\N	0.4712	0.4981	10	f	2026-11-09 17:50:22.767734+00
de516247-6287-4f92-b138-0744d79642a3	rumah-mesin-senja	Rumah Mesin Senja	Kota Bekasi	0.4173	\N	0.3077	0.3625	21	f	2026-11-09 17:50:22.767734+00
affb6dc3-8c85-4b4f-8801-535014ba0360	rumah-mesin-senja	Rumah Mesin Senja	Kota Bogor	0.7	\N	0.3558	0.5279	7	t	2026-11-09 17:50:22.767734+00
563bc20f-b5ec-46dd-a3f5-150e61999887	rumah-mesin-senja	Rumah Mesin Senja	Kota Cimahi	0.4038	\N	0.3846	0.3942	19	f	2026-11-09 17:50:22.767734+00
15889ad1-5a6b-4946-9184-addbea6f5ea0	rumah-mesin-senja	Rumah Mesin Senja	Kota Cirebon	0.4577	\N	0.2596	0.3587	23	f	2026-11-09 17:50:22.767734+00
e05d04cc-c719-42fa-89a9-34a6657c2f12	rumah-mesin-senja	Rumah Mesin Senja	Kota Depok	0.5923	\N	0.3365	0.4644	13	f	2026-11-09 17:50:22.767734+00
b1073942-59b2-4964-ae2b-9079d423765d	rumah-mesin-senja	Rumah Mesin Senja	Kuningan	0.5385	\N	0.3942	0.4663	12	f	2026-11-09 17:50:22.767734+00
035075c5-a143-41cc-bc2f-f91725892e3d	rumah-mesin-senja	Rumah Mesin Senja	Sukabumi	0.6462	\N	0.4519	0.549	3	t	2026-11-09 17:50:22.767734+00
6955fde5-0c09-43d0-805d-fffa2ccc4d49	rumah-mesin-senja	Rumah Mesin Senja	Sumedang	0.4846	\N	0.3269	0.4058	18	f	2026-11-09 17:50:22.767734+00
c02656a6-05f1-466d-ade6-cc2f9798c05e	rumah-mesin-senja	Rumah Mesin Senja	Tasikmalaya	0.6058	\N	0.4904	0.5481	4	t	2026-11-09 17:50:22.767734+00
8cfc1d46-52e8-4605-ad9e-b7ae764fbfdf	rumah-mesin-senja	Rumah Mesin Senja	Majalengka	0.4981	\N	0.3173	0.4077	17	f	2026-11-09 17:50:22.767734+00
d9d76169-544b-4b3b-a7d9-f59f3f27048b	rumah-mesin-senja	Rumah Mesin Senja	Pangandaran	0.6596	\N	0.4327	0.5462	5	t	2026-11-09 17:50:22.767734+00
c308e6ea-fa6e-488b-a3c5-005d4fd754c3	rumah-mesin-senja	Rumah Mesin Senja	Purwakarta	0.5654	\N	0.3462	0.4558	15	f	2026-11-09 17:50:22.767734+00
645a938c-16c2-4992-87a9-df68e1a6c9c9	rumah-mesin-senja	Rumah Mesin Senja	Subang	0.4442	\N	0.2788	0.3615	22	f	2026-11-09 17:50:22.767734+00
df6f4ff0-2f0a-4ddc-ba3f-b7dc8b779186	kediaman-batik-asri	Kediaman Batik Asri	Kota Sukabumi	0.5115	0.251	0.3928	0.3851	16	f	2026-11-09 17:50:22.767734+00
dda7ced2-2547-406b-8fbb-8ca7e81f28b7	kediaman-batik-asri	Kediaman Batik Asri	Bandung	0.5519	0.225	0.4019	0.3929	14	f	2026-11-09 17:50:22.767734+00
53f40ddb-84ab-4b3d-a835-0cb4fa706006	kediaman-batik-asri	Kediaman Batik Asri	Bandung Barat	0.4712	0.2337	0.3837	0.3628	22	f	2026-11-09 17:50:22.767734+00
4ae76d07-ffd4-4104-bcef-9628ceedca24	kediaman-batik-asri	Kediaman Batik Asri	Bekasi	0.3769	0.424	0.2832	0.3614	23	f	2026-11-09 17:50:22.767734+00
138c9017-c585-4dc5-ac72-0e102f85875d	kediaman-batik-asri	Kediaman Batik Asri	Bogor	0.6865	0.3375	0.3471	0.4571	5	t	2026-11-09 17:50:22.767734+00
15e39e38-fb5a-47fa-98fc-abef523adf67	kediaman-batik-asri	Kediaman Batik Asri	Ciamis	0.6192	0.3288	0.4567	0.4683	2	t	2026-11-09 17:50:22.767734+00
082b0ee3-189c-4ad9-9512-4e9e793d5a12	kediaman-batik-asri	Kediaman Batik Asri	Cianjur	0.6327	0.2596	0.4202	0.4375	10	f	2026-11-09 17:50:22.767734+00
b70fca5a-4d48-4837-95ae-39e0baa825c5	kediaman-batik-asri	Kediaman Batik Asri	Cirebon	0.4308	0.4067	0.2558	0.3644	21	f	2026-11-09 17:50:22.767734+00
3581156e-d2b5-42c1-b581-06aaed186eb6	kediaman-batik-asri	Kediaman Batik Asri	Garut	0.5788	0.2423	0.4385	0.4199	12	f	2026-11-09 17:50:22.767734+00
b77f8181-dbda-4eba-9543-cc24f4b96564	kediaman-batik-asri	Kediaman Batik Asri	Indramayu	0.35	0.45	0.2375	0.3458	25	f	2026-11-09 17:50:22.767734+00
c3bd89bb-60c1-4392-8623-bca017322b07	kediaman-batik-asri	Kediaman Batik Asri	Karawang	0.3635	0.4327	0.274	0.3567	24	f	2026-11-09 17:50:22.767734+00
f5c301ea-8e6f-4a54-bc84-2bc58ebdb1c8	kediaman-batik-asri	Kediaman Batik Asri	Kota Bandung	0.3904	0.2856	0.3562	0.3441	27	f	2026-11-09 17:50:22.767734+00
65760c5e-59ff-41f2-b818-493c96fb7b32	kediaman-batik-asri	Kediaman Batik Asri	Kota Tasikmalaya	0.6731	0.2942	0.475	0.4808	1	t	2026-11-09 17:50:22.767734+00
bca3ecc6-51e5-4b47-af05-47f91443c311	kediaman-batik-asri	Kediaman Batik Asri	Kota Banjar	0.525	0.3808	0.4476	0.4511	7	t	2026-11-09 17:50:22.767734+00
69c3427d-6d8c-4486-a95b-192fb741cd9c	kediaman-batik-asri	Kediaman Batik Asri	Kota Bekasi	0.4173	0.4413	0.2923	0.3837	17	f	2026-11-09 17:50:22.767734+00
62635441-1840-4a67-b9bb-745343e8496e	kediaman-batik-asri	Kediaman Batik Asri	Kota Bogor	0.7	0.3202	0.338	0.4527	6	t	2026-11-09 17:50:22.767734+00
b0b38b8a-2048-48c6-bcfd-e5679eb58e32	kediaman-batik-asri	Kediaman Batik Asri	Kota Cimahi	0.4038	0.2683	0.3654	0.3458	25	f	2026-11-09 17:50:22.767734+00
54bf8599-871f-445e-9620-a9e0cc5ae522	kediaman-batik-asri	Kediaman Batik Asri	Kota Cirebon	0.4577	0.3981	0.2466	0.3675	19	f	2026-11-09 17:50:22.767734+00
57d5ac92-8352-48fd-ab79-a9422e5aa95e	kediaman-batik-asri	Kediaman Batik Asri	Kota Depok	0.5923	0.4154	0.3197	0.4425	9	f	2026-11-09 17:50:22.767734+00
97f8776e-dcab-4269-b904-9bf62e98a25e	kediaman-batik-asri	Kediaman Batik Asri	Kuningan	0.5385	0.3548	0.3745	0.4226	11	f	2026-11-09 17:50:22.767734+00
99ce9e93-df3d-4fe1-a6be-7d35b7b0d1dd	kediaman-batik-asri	Kediaman Batik Asri	Sukabumi	0.6462	0.3029	0.4293	0.4595	4	t	2026-11-09 17:50:22.767734+00
602ada2e-1a43-4d04-90d9-ad98d46c5518	kediaman-batik-asri	Kediaman Batik Asri	Sumedang	0.4846	0.3462	0.3106	0.3804	18	f	2026-11-09 17:50:22.767734+00
8c5c4966-4136-4402-8849-207d075644a2	kediaman-batik-asri	Kediaman Batik Asri	Tasikmalaya	0.6058	0.2769	0.4659	0.4495	8	f	2026-11-09 17:50:22.767734+00
9ffdb341-282a-4a1b-8cf3-61bf5f63a67e	kediaman-batik-asri	Kediaman Batik Asri	Majalengka	0.4981	0.3721	0.3014	0.3905	15	f	2026-11-09 17:50:22.767734+00
edcf90b4-0e4f-4242-911b-cb0311b465f7	kediaman-batik-asri	Kediaman Batik Asri	Pangandaran	0.6596	0.3115	0.4111	0.4607	3	t	2026-11-09 17:50:22.767734+00
7a98e54c-3fda-4cb3-acd3-e275900f924b	kediaman-batik-asri	Kediaman Batik Asri	Purwakarta	0.5654	0.3635	0.3288	0.4192	13	f	2026-11-09 17:50:22.767734+00
de1308ab-f38d-4646-a194-8c8c083c3a15	kediaman-batik-asri	Kediaman Batik Asri	Subang	0.4442	0.3894	0.2649	0.3662	20	f	2026-11-09 17:50:22.767734+00
f497dc6e-35e3-48a0-abc2-a2a945f5a864	kediaman-daun-lavender	Kediaman Daun Lavender	Kota Sukabumi	0.6212	0.4322	0.4135	0.4889	23	f	2026-11-09 17:50:22.767734+00
22d43056-2025-4e0a-9469-092f3f22dd67	kediaman-daun-lavender	Kediaman Daun Lavender	Bandung	0.6702	0.3875	0.4231	0.4936	21	f	2026-11-09 17:50:22.767734+00
9722554e-c537-40b1-b5a9-22c289a090bd	kediaman-daun-lavender	Kediaman Daun Lavender	Bandung Barat	0.5721	0.4024	0.4038	0.4595	25	f	2026-11-09 17:50:22.767734+00
b035b122-d019-4e1a-bc67-95f52a80b829	kediaman-daun-lavender	Kediaman Daun Lavender	Bekasi	0.4577	0.7303	0.2981	0.4954	20	f	2026-11-09 17:50:22.767734+00
74c02983-e83d-429d-b774-a6db74437259	kediaman-daun-lavender	Kediaman Daun Lavender	Bogor	0.8337	0.5812	0.3654	0.5934	3	t	2026-11-09 17:50:22.767734+00
cc5b7d77-198f-4035-baaa-951780ddc495	kediaman-daun-lavender	Kediaman Daun Lavender	Ciamis	0.7519	0.5663	0.4808	0.5997	2	t	2026-11-09 17:50:22.767734+00
649d3cd0-9b50-4c56-a847-a27104b97811	kediaman-daun-lavender	Kediaman Daun Lavender	Cianjur	0.7683	0.4471	0.4423	0.5526	12	f	2026-11-09 17:50:22.767734+00
bcb23a73-a7f2-43ae-a761-c1b5050c9d84	kediaman-daun-lavender	Kediaman Daun Lavender	Cirebon	0.5231	0.7005	0.2692	0.4976	18	f	2026-11-09 17:50:22.767734+00
6f784f70-a85a-43bc-b080-c5a5bb0cc909	kediaman-daun-lavender	Kediaman Daun Lavender	Garut	0.7029	0.4173	0.4615	0.5272	13	f	2026-11-09 17:50:22.767734+00
5ffc8fab-3b24-4241-a0a7-da9aaaf4d1bb	kediaman-daun-lavender	Kediaman Daun Lavender	Indramayu	0.425	0.775	0.25	0.4833	24	f	2026-11-09 17:50:22.767734+00
d7f681b8-1827-4643-a1df-fbdcc667fff8	kediaman-daun-lavender	Kediaman Daun Lavender	Karawang	0.4413	0.7452	0.2885	0.4917	22	f	2026-11-09 17:50:22.767734+00
aedd04fb-7ee5-4052-8aa7-e2c944ddfc22	kediaman-daun-lavender	Kediaman Daun Lavender	Kota Bandung	0.474	0.4918	0.375	0.447	26	f	2026-11-09 17:50:22.767734+00
25022afe-2f74-402d-9778-f3cdca6395c4	kediaman-daun-lavender	Kediaman Daun Lavender	Kota Tasikmalaya	0.8173	0.5067	0.5	0.608	1	t	2026-11-09 17:50:22.767734+00
9e51bac2-b6d3-402b-b758-6b87464e1646	kediaman-daun-lavender	Kediaman Daun Lavender	Kota Banjar	0.6375	0.6558	0.4712	0.5881	6	t	2026-11-09 17:50:22.767734+00
0515b4f1-8f76-422f-a1e2-a9d033a04416	kediaman-daun-lavender	Kediaman Daun Lavender	Kota Bekasi	0.5067	0.7601	0.3077	0.5248	14	f	2026-11-09 17:50:22.767734+00
895ee179-6a40-4c6e-992a-c9df0d978804	kediaman-daun-lavender	Kediaman Daun Lavender	Kota Bogor	0.85	0.5514	0.3558	0.5857	8	f	2026-11-09 17:50:22.767734+00
8c5310d0-0e5d-4c9c-8d62-1d7cd7faa4fb	kediaman-daun-lavender	Kediaman Daun Lavender	Kota Cimahi	0.4904	0.462	0.3846	0.4457	27	f	2026-11-09 17:50:22.767734+00
5e5859c1-f858-4d88-935e-82eabce1d407	kediaman-daun-lavender	Kediaman Daun Lavender	Kota Cirebon	0.5558	0.6856	0.2596	0.5003	17	f	2026-11-09 17:50:22.767734+00
54ddc2bd-ba2a-45cf-847b-e5c041c9f16e	kediaman-daun-lavender	Kediaman Daun Lavender	Kota Depok	0.7192	0.7154	0.3365	0.5904	4	t	2026-11-09 17:50:22.767734+00
b330aa96-e52c-4383-858b-49f38dc0e77a	kediaman-daun-lavender	Kediaman Daun Lavender	Kuningan	0.6538	0.6111	0.3942	0.553	10	f	2026-11-09 17:50:22.767734+00
f3fcf21d-deba-4571-b709-ebdad5db7b7c	kediaman-daun-lavender	Kediaman Daun Lavender	Sukabumi	0.7846	0.5216	0.4519	0.5861	7	t	2026-11-09 17:50:22.767734+00
24bdf36e-9068-4fdc-9d43-0f728cda8f1a	kediaman-daun-lavender	Kediaman Daun Lavender	Sumedang	0.5885	0.5962	0.3269	0.5038	16	f	2026-11-09 17:50:22.767734+00
21af4460-f00e-47e9-9cd8-19c6bba0eabf	kediaman-daun-lavender	Kediaman Daun Lavender	Tasikmalaya	0.7356	0.4769	0.4904	0.5676	9	f	2026-11-09 17:50:22.767734+00
2f733e4e-0d0a-483e-8c7d-9e8c04ff5148	kediaman-daun-lavender	Kediaman Daun Lavender	Majalengka	0.6048	0.6409	0.3173	0.521	15	f	2026-11-09 17:50:22.767734+00
3c0f3f64-2d6b-4931-8ef2-6b52e8adfb05	kediaman-daun-lavender	Kediaman Daun Lavender	Pangandaran	0.801	0.5365	0.4327	0.5901	5	t	2026-11-09 17:50:22.767734+00
3f87ac07-db60-448d-8758-861c18b812c1	kediaman-daun-lavender	Kediaman Daun Lavender	Purwakarta	0.6865	0.626	0.3462	0.5529	11	f	2026-11-09 17:50:22.767734+00
d2c0688c-c342-4d0c-baf1-0d76a88511fd	kediaman-daun-lavender	Kediaman Daun Lavender	Subang	0.5394	0.6707	0.2788	0.4963	19	f	2026-11-09 17:50:22.767734+00
5f5eb361-a6c8-4c63-8c90-bbb3a2da8d9e	hunian-bayu-nirwana	Hunian Bayu Nirwana	Kota Sukabumi	0.5846	0.251	0.2688	0.3681	18	f	2026-11-09 17:50:22.767734+00
88577837-9bde-4bb6-b434-f73ee1ea5334	hunian-bayu-nirwana	Hunian Bayu Nirwana	Bandung	0.6308	0.225	0.275	0.3769	15	f	2026-11-09 17:50:22.767734+00
80b1eec7-5471-4647-8056-70157d938ddb	hunian-bayu-nirwana	Hunian Bayu Nirwana	Bandung Barat	0.5385	0.2337	0.2625	0.3449	24	f	2026-11-09 17:50:22.767734+00
70277047-e737-48d6-9600-42e82b2c1395	hunian-bayu-nirwana	Hunian Bayu Nirwana	Bekasi	0.4308	0.424	0.1938	0.3495	22	f	2026-11-09 17:50:22.767734+00
9263fe0c-e072-4b94-8e75-b728dd2677d1	hunian-bayu-nirwana	Hunian Bayu Nirwana	Bogor	0.7846	0.3375	0.2375	0.4532	2	t	2026-11-09 17:50:22.767734+00
1089ead1-b571-42e9-a977-04658706023b	hunian-bayu-nirwana	Hunian Bayu Nirwana	Ciamis	0.7077	0.3288	0.3125	0.4497	4	t	2026-11-09 17:50:22.767734+00
7a4b3c8d-dd22-4ef1-8de5-c4b1d38dddfb	hunian-bayu-nirwana	Hunian Bayu Nirwana	Cianjur	0.7231	0.2596	0.2875	0.4234	10	f	2026-11-09 17:50:22.767734+00
e6b089e1-5d92-4e2b-87f0-b3a391f63f9b	hunian-bayu-nirwana	Hunian Bayu Nirwana	Cirebon	0.4923	0.4067	0.175	0.358	21	f	2026-11-09 17:50:22.767734+00
d0c0c803-2ac6-42b6-9eb5-5aa1521939fc	hunian-bayu-nirwana	Hunian Bayu Nirwana	Garut	0.6615	0.2423	0.3	0.4013	13	f	2026-11-09 17:50:22.767734+00
853e59c7-a880-4e55-a581-91344c46be7f	hunian-bayu-nirwana	Hunian Bayu Nirwana	Indramayu	0.4	0.45	0.1625	0.3375	25	f	2026-11-09 17:50:22.767734+00
c0e8117d-eae1-4778-bae2-2d8ad38b94c8	hunian-bayu-nirwana	Hunian Bayu Nirwana	Karawang	0.4154	0.4327	0.1875	0.3452	23	f	2026-11-09 17:50:22.767734+00
01e19ce8-2ec7-4d1b-8e9c-e65d8a7d0c3b	hunian-bayu-nirwana	Hunian Bayu Nirwana	Kota Bandung	0.4462	0.2856	0.2438	0.3252	27	f	2026-11-09 17:50:22.767734+00
6a0da587-c104-4fd5-9525-e5e8123d7c4f	hunian-bayu-nirwana	Hunian Bayu Nirwana	Kota Tasikmalaya	0.7692	0.2942	0.325	0.4628	1	t	2026-11-09 17:50:22.767734+00
d80daecd-f02d-4ff0-8fe6-34232669e927	hunian-bayu-nirwana	Hunian Bayu Nirwana	Kota Banjar	0.6	0.3808	0.3062	0.429	9	f	2026-11-09 17:50:22.767734+00
61849a4b-49f9-46bb-946d-8683f230b8fb	hunian-bayu-nirwana	Hunian Bayu Nirwana	Kota Bekasi	0.4769	0.4413	0.2	0.3728	16	f	2026-11-09 17:50:22.767734+00
e5f8ae00-81c9-4f83-b861-ffd7319f8b0e	hunian-bayu-nirwana	Hunian Bayu Nirwana	Kota Bogor	0.8	0.3202	0.2312	0.4505	3	t	2026-11-09 17:50:22.767734+00
38834dd3-9773-4054-a98c-58491b45c3dc	hunian-bayu-nirwana	Hunian Bayu Nirwana	Kota Cimahi	0.4615	0.2683	0.25	0.3266	26	f	2026-11-09 17:50:22.767734+00
f2f7383d-bc35-403b-adfb-35d582c69ee0	hunian-bayu-nirwana	Hunian Bayu Nirwana	Kota Cirebon	0.5231	0.3981	0.1688	0.3633	19	f	2026-11-09 17:50:22.767734+00
7ff4a84e-275f-42d7-bb71-b25b37639299	hunian-bayu-nirwana	Hunian Bayu Nirwana	Kota Depok	0.6769	0.4154	0.2188	0.437	7	t	2026-11-09 17:50:22.767734+00
88ed04f3-cfea-4b54-9680-fc777f8e3325	hunian-bayu-nirwana	Hunian Bayu Nirwana	Kuningan	0.6154	0.3548	0.2562	0.4088	12	f	2026-11-09 17:50:22.767734+00
da2e26b9-6c5b-4a7a-9c77-88afd97304f4	hunian-bayu-nirwana	Hunian Bayu Nirwana	Sukabumi	0.7385	0.3029	0.2938	0.445	6	t	2026-11-09 17:50:22.767734+00
e5424bec-60c1-451d-b8de-8e1cb37c1cef	hunian-bayu-nirwana	Hunian Bayu Nirwana	Sumedang	0.5538	0.3462	0.2125	0.3708	17	f	2026-11-09 17:50:22.767734+00
4239513e-db68-483b-a484-d3f59fc74bb2	hunian-bayu-nirwana	Hunian Bayu Nirwana	Tasikmalaya	0.6923	0.2769	0.3188	0.4293	8	f	2026-11-09 17:50:22.767734+00
c76401dc-5fce-4193-a75d-3140c8f80b63	hunian-bayu-nirwana	Hunian Bayu Nirwana	Majalengka	0.5692	0.3721	0.2062	0.3825	14	f	2026-11-09 17:50:22.767734+00
932ef775-9310-43a4-8563-affd088aef25	hunian-bayu-nirwana	Hunian Bayu Nirwana	Pangandaran	0.7538	0.3115	0.2812	0.4489	5	t	2026-11-09 17:50:22.767734+00
d3e3aa0b-d9cd-4228-897d-66989de647ba	hunian-bayu-nirwana	Hunian Bayu Nirwana	Purwakarta	0.6462	0.3635	0.225	0.4115	11	f	2026-11-09 17:50:22.767734+00
bbf99664-4e7d-4bbd-8a14-b2228da04a4a	hunian-bayu-nirwana	Hunian Bayu Nirwana	Subang	0.5077	0.3894	0.1813	0.3595	20	f	2026-11-09 17:50:22.767734+00
14f1e52d-d466-4f85-8ea6-a0a514d65c30	griya-sakura-kencana	Griya Sakura Kencana	Kota Sukabumi	0.5481	\N	0.4135	0.4808	14	f	2026-11-09 17:50:22.767734+00
8e7d76de-7912-4b7f-8b4f-8b5d6912b55a	griya-sakura-kencana	Griya Sakura Kencana	Bandung	0.5913	\N	0.4231	0.5072	11	f	2026-11-09 17:50:22.767734+00
275a2668-1a69-4d16-b69a-1595492068b3	griya-sakura-kencana	Griya Sakura Kencana	Bandung Barat	0.5048	\N	0.4038	0.4543	16	f	2026-11-09 17:50:22.767734+00
78432539-5658-4367-a26e-52840ca91075	griya-sakura-kencana	Griya Sakura Kencana	Bekasi	0.4038	\N	0.2981	0.351	25	f	2026-11-09 17:50:22.767734+00
530b7516-e4d8-4799-8681-7042ed359bfe	griya-sakura-kencana	Griya Sakura Kencana	Bogor	0.7356	\N	0.3654	0.5505	8	f	2026-11-09 17:50:22.767734+00
4dbdab61-92f3-4d29-9700-9c9a01e35999	griya-sakura-kencana	Griya Sakura Kencana	Ciamis	0.6635	\N	0.4808	0.5721	2	t	2026-11-09 17:50:22.767734+00
9aa75354-cd56-4204-bfd1-849025e8644d	griya-sakura-kencana	Griya Sakura Kencana	Cianjur	0.6779	\N	0.4423	0.5601	6	t	2026-11-09 17:50:22.767734+00
dec6d840-1f00-461d-84e7-f39cef857c71	griya-sakura-kencana	Griya Sakura Kencana	Cirebon	0.4615	\N	0.2692	0.3654	24	f	2026-11-09 17:50:22.767734+00
7ae7577e-34a7-4dac-9ba3-b9c95837dbd3	griya-sakura-kencana	Griya Sakura Kencana	Garut	0.6202	\N	0.4615	0.5409	9	f	2026-11-09 17:50:22.767734+00
0bb099c7-821e-41fc-9c81-215f220dae25	griya-sakura-kencana	Griya Sakura Kencana	Indramayu	0.375	\N	0.25	0.3125	27	f	2026-11-09 17:50:22.767734+00
6e995133-a1ac-4822-8647-f7bc90ce4f79	griya-sakura-kencana	Griya Sakura Kencana	Karawang	0.3894	\N	0.2885	0.3389	26	f	2026-11-09 17:50:22.767734+00
c7826ba6-c0b7-4928-a0fd-468c7fb377b9	griya-sakura-kencana	Griya Sakura Kencana	Kota Bandung	0.4183	\N	0.375	0.3966	20	f	2026-11-09 17:50:22.767734+00
bced7f90-a5c0-4fca-8fe3-6609a8ab5035	griya-sakura-kencana	Griya Sakura Kencana	Kota Tasikmalaya	0.7212	\N	0.5	0.6106	1	t	2026-11-09 17:50:22.767734+00
9644a5d7-14bf-4987-ac77-37402fc8c9a7	griya-sakura-kencana	Griya Sakura Kencana	Kota Banjar	0.5625	\N	0.4712	0.5168	10	f	2026-11-09 17:50:22.767734+00
e3612d7a-4a56-4fda-af99-f5638b59422f	griya-sakura-kencana	Griya Sakura Kencana	Kota Bekasi	0.4471	\N	0.3077	0.3774	21	f	2026-11-09 17:50:22.767734+00
95808c80-6e1d-4d41-94e9-c551e85836eb	griya-sakura-kencana	Griya Sakura Kencana	Kota Bogor	0.75	\N	0.3558	0.5529	7	t	2026-11-09 17:50:22.767734+00
57ceccfa-b80b-450d-bb92-3e34c2bc5adf	griya-sakura-kencana	Griya Sakura Kencana	Kota Cimahi	0.4327	\N	0.3846	0.4087	19	f	2026-11-09 17:50:22.767734+00
ca4d8155-b512-4c34-a7f7-534250f6174b	griya-sakura-kencana	Griya Sakura Kencana	Kota Cirebon	0.4904	\N	0.2596	0.375	23	f	2026-11-09 17:50:22.767734+00
21ecfd3e-45b6-447f-a429-da2e3ecb9278	griya-sakura-kencana	Griya Sakura Kencana	Kota Depok	0.6346	\N	0.3365	0.4856	12	f	2026-11-09 17:50:22.767734+00
b1ef1c42-1f6a-4c3b-932d-6866335c9767	griya-sakura-kencana	Griya Sakura Kencana	Kuningan	0.5769	\N	0.3942	0.4856	12	f	2026-11-09 17:50:22.767734+00
2ee20b27-7b19-43b1-a106-fe6d7e6f624d	griya-sakura-kencana	Griya Sakura Kencana	Sukabumi	0.6923	\N	0.4519	0.5721	2	t	2026-11-09 17:50:22.767734+00
b8315fbf-38f1-422b-a71c-29017551908a	griya-sakura-kencana	Griya Sakura Kencana	Sumedang	0.5192	\N	0.3269	0.4231	18	f	2026-11-09 17:50:22.767734+00
b94ca5a5-400a-4074-b283-3169b60a4dfd	griya-sakura-kencana	Griya Sakura Kencana	Tasikmalaya	0.649	\N	0.4904	0.5697	4	t	2026-11-09 17:50:22.767734+00
ee14e855-204e-42fd-b5c5-f0f9f5596a32	griya-sakura-kencana	Griya Sakura Kencana	Majalengka	0.5337	\N	0.3173	0.4255	17	f	2026-11-09 17:50:22.767734+00
fee47aa0-e11c-48ef-a054-8cac5f5ac219	griya-sakura-kencana	Griya Sakura Kencana	Pangandaran	0.7067	\N	0.4327	0.5697	4	t	2026-11-09 17:50:22.767734+00
b9c7ab9e-a8f9-4220-92b4-55e2846b4f46	griya-sakura-kencana	Griya Sakura Kencana	Purwakarta	0.6058	\N	0.3462	0.476	15	f	2026-11-09 17:50:22.767734+00
cb2fc9fb-0832-497b-ab6b-da01b07e37f6	griya-sakura-kencana	Griya Sakura Kencana	Subang	0.476	\N	0.2788	0.3774	21	f	2026-11-09 17:50:22.767734+00
6725db91-299c-4b7e-918d-e353accf81fa	griya-lengkung-surya	Griya Lengkung Surya	Kota Sukabumi	0.3288	\N	0.7442	0.5365	12	t	2026-11-09 17:50:22.767734+00
f1e787c3-5db1-4d69-a8c7-0310018b5482	griya-lengkung-surya	Griya Lengkung Surya	Bandung	0.3548	\N	0.7615	0.5582	9	t	2026-11-09 17:50:22.767734+00
5882d5bf-f3a4-457b-8e4a-c3958c3e77e3	griya-lengkung-surya	Griya Lengkung Surya	Bandung Barat	0.3029	\N	0.7269	0.5149	14	t	2026-11-09 17:50:22.767734+00
14a2fb6b-0a3d-4f37-9c65-d223864ab88a	griya-lengkung-surya	Griya Lengkung Surya	Bekasi	0.2423	\N	0.5365	0.3894	23	f	2026-11-09 17:50:22.767734+00
d006955e-9bf7-4282-8ea6-0d36f85835d0	griya-lengkung-surya	Griya Lengkung Surya	Bogor	0.4413	\N	0.6577	0.5495	10	f	2026-11-09 17:50:22.767734+00
1f24a7b1-66b7-46c7-9eee-ccc47fc457ae	griya-lengkung-surya	Griya Lengkung Surya	Ciamis	0.3981	\N	0.8654	0.6317	3	t	2026-11-09 17:50:22.767734+00
114db227-bd17-44ea-bd65-6848a7409b28	griya-lengkung-surya	Griya Lengkung Surya	Cianjur	0.4067	\N	0.7962	0.6014	5	t	2026-11-09 17:50:22.767734+00
7ff8003b-5e9e-495f-9ef4-161109d635a4	griya-lengkung-surya	Griya Lengkung Surya	Cirebon	0.2769	\N	0.4846	0.3808	24	f	2026-11-09 17:50:22.767734+00
b40d9fb7-3c0b-48cf-9c4a-d855bb5b12d7	griya-lengkung-surya	Griya Lengkung Surya	Garut	0.3721	\N	0.8308	0.6014	5	t	2026-11-09 17:50:22.767734+00
1d5d677a-7fa5-44f0-a7a6-b679028c586e	griya-lengkung-surya	Griya Lengkung Surya	Indramayu	0.225	\N	0.45	0.3375	27	f	2026-11-09 17:50:22.767734+00
403498cc-cfd6-42c4-bf4e-0933e96fe7e0	griya-lengkung-surya	Griya Lengkung Surya	Karawang	0.2337	\N	0.5192	0.3764	26	f	2026-11-09 17:50:22.767734+00
a7249d3f-26a9-4198-a5f4-39ae2bc11502	griya-lengkung-surya	Griya Lengkung Surya	Kota Bandung	0.251	\N	0.675	0.463	18	f	2026-11-09 17:50:22.767734+00
dba628da-c40c-498d-8d2f-476ab398bb4a	griya-lengkung-surya	Griya Lengkung Surya	Kota Tasikmalaya	0.4327	\N	0.9	0.6663	1	t	2026-11-09 17:50:22.767734+00
9e8261b1-77b1-4091-9f5d-d316f59cd9d3	griya-lengkung-surya	Griya Lengkung Surya	Kota Banjar	0.3375	\N	0.8481	0.5928	8	f	2026-11-09 17:50:22.767734+00
0635749c-dd03-407d-a340-c09e5f4f330d	griya-lengkung-surya	Griya Lengkung Surya	Kota Bekasi	0.2683	\N	0.5538	0.4111	21	f	2026-11-09 17:50:22.767734+00
31fd9c80-4a12-4d2e-b879-d561421b095d	griya-lengkung-surya	Griya Lengkung Surya	Kota Bogor	0.45	\N	0.6404	0.5452	11	f	2026-11-09 17:50:22.767734+00
0ceaa25f-74c7-419f-9a8a-dfc69e3d6f7d	griya-lengkung-surya	Griya Lengkung Surya	Kota Cimahi	0.2596	\N	0.6923	0.476	17	f	2026-11-09 17:50:22.767734+00
f82a91a2-3010-4eb0-a038-5a5309ae0f69	griya-lengkung-surya	Griya Lengkung Surya	Kota Cirebon	0.2942	\N	0.4673	0.3808	24	f	2026-11-09 17:50:22.767734+00
46417703-923c-4274-aab6-919d76cee409	griya-lengkung-surya	Griya Lengkung Surya	Kota Depok	0.3808	\N	0.6058	0.4933	15	f	2026-11-09 17:50:22.767734+00
bfe704d8-41da-4a18-a38e-a2b5e83d3ca2	griya-lengkung-surya	Griya Lengkung Surya	Kuningan	0.3462	\N	0.7096	0.5279	13	f	2026-11-09 17:50:22.767734+00
0cb8f78e-7179-469d-b520-8b2423f7361b	griya-lengkung-surya	Griya Lengkung Surya	Sukabumi	0.4154	\N	0.8135	0.6144	4	t	2026-11-09 17:50:22.767734+00
9cc6fc3e-951b-45ed-a7a9-ec916f136ac5	griya-lengkung-surya	Griya Lengkung Surya	Sumedang	0.3115	\N	0.5885	0.45	19	f	2026-11-09 17:50:22.767734+00
0e2324e7-2efb-41b1-ae84-2709c0284d8a	griya-lengkung-surya	Griya Lengkung Surya	Tasikmalaya	0.3894	\N	0.8827	0.6361	2	t	2026-11-09 17:50:22.767734+00
95ac4757-6028-4e21-b0a4-b2b5fa1d07c1	griya-lengkung-surya	Griya Lengkung Surya	Majalengka	0.3202	\N	0.5712	0.4457	20	f	2026-11-09 17:50:22.767734+00
0e2faf20-a0a8-4106-bd79-9d9038ac7ff1	griya-lengkung-surya	Griya Lengkung Surya	Pangandaran	0.424	\N	0.7788	0.6014	5	t	2026-11-09 17:50:22.767734+00
d8982274-daed-45e4-ad7e-90ccb1fc3e31	griya-lengkung-surya	Griya Lengkung Surya	Purwakarta	0.3635	\N	0.6231	0.4933	15	f	2026-11-09 17:50:22.767734+00
20876cbc-cb11-44a2-939f-4a054ab7578f	griya-lengkung-surya	Griya Lengkung Surya	Subang	0.2856	\N	0.5019	0.3938	22	f	2026-11-09 17:50:22.767734+00
86738547-3c67-4d5a-bf51-3c8a2c760de9	griya-limasan-lestari	Griya Limasan Lestari	Kota Sukabumi	0.5298	0.2788	0.4548	0.4212	16	f	2026-11-09 17:50:22.767734+00
9ffb12a8-d1dc-40e2-ab23-d614e0993988	griya-limasan-lestari	Griya Limasan Lestari	Bandung	0.5716	0.25	0.4654	0.429	14	f	2026-11-09 17:50:22.767734+00
83b84f76-1ab2-4179-8717-9989541eb681	griya-limasan-lestari	Griya Limasan Lestari	Bandung Barat	0.488	0.2596	0.4442	0.3973	22	f	2026-11-09 17:50:22.767734+00
e67c20d2-3e07-4ce7-9feb-7778528fa052	griya-limasan-lestari	Griya Limasan Lestari	Bekasi	0.3904	0.4712	0.3279	0.3965	23	f	2026-11-09 17:50:22.767734+00
84653cb9-0b32-4e85-920a-2656882cbf03	griya-limasan-lestari	Griya Limasan Lestari	Bogor	0.7111	0.375	0.4019	0.496	5	t	2026-11-09 17:50:22.767734+00
b0751b9b-b539-49f8-94d2-0c4134578032	griya-limasan-lestari	Griya Limasan Lestari	Ciamis	0.6413	0.3654	0.5288	0.5119	2	t	2026-11-09 17:50:22.767734+00
77a2bb1d-7454-4eda-be18-b8dcaf61e772	griya-limasan-lestari	Griya Limasan Lestari	Cianjur	0.6553	0.2885	0.4865	0.4768	10	f	2026-11-09 17:50:22.767734+00
fe56cd54-b44e-451d-8424-8bd0b4588456	griya-limasan-lestari	Griya Limasan Lestari	Cirebon	0.4462	0.4519	0.2962	0.3981	21	f	2026-11-09 17:50:22.767734+00
afb6c4c4-3532-4357-adcc-7ef147deed29	griya-limasan-lestari	Griya Limasan Lestari	Garut	0.5995	0.2692	0.5077	0.4588	12	f	2026-11-09 17:50:22.767734+00
ed417c59-cecd-4b05-b707-a1f9caaf5c70	griya-limasan-lestari	Griya Limasan Lestari	Indramayu	0.3625	0.5	0.275	0.3792	26	f	2026-11-09 17:50:22.767734+00
246781c5-a9c2-4d1d-af9e-9f68cfca895c	griya-limasan-lestari	Griya Limasan Lestari	Karawang	0.3764	0.4808	0.3173	0.3915	24	f	2026-11-09 17:50:22.767734+00
1f6713cd-067c-4a60-9b7f-bcfef10201b8	griya-limasan-lestari	Griya Limasan Lestari	Kota Bandung	0.4043	0.3173	0.4125	0.378	27	f	2026-11-09 17:50:22.767734+00
85706f9d-81f7-4597-8422-059d8b3e32ec	griya-limasan-lestari	Griya Limasan Lestari	Kota Tasikmalaya	0.6971	0.3269	0.55	0.5247	1	t	2026-11-09 17:50:22.767734+00
b836c868-12a4-44ac-bb4f-2ccaef0a0f7e	griya-limasan-lestari	Griya Limasan Lestari	Kota Banjar	0.5438	0.4231	0.5183	0.495	6	t	2026-11-09 17:50:22.767734+00
31969eee-1245-4626-bc11-6f1e4772a284	griya-limasan-lestari	Griya Limasan Lestari	Kota Bekasi	0.4322	0.4904	0.3385	0.4204	17	f	2026-11-09 17:50:22.767734+00
20806e50-603e-4951-914f-1185905aa86b	griya-limasan-lestari	Griya Limasan Lestari	Kota Bogor	0.725	0.3558	0.3913	0.4907	8	f	2026-11-09 17:50:22.767734+00
4c3d52af-5587-4d60-a78b-972057dd6768	griya-limasan-lestari	Griya Limasan Lestari	Kota Cimahi	0.4183	0.2981	0.4231	0.3798	25	f	2026-11-09 17:50:22.767734+00
3d36f0da-2454-47f3-9247-7771fd6c799f	griya-limasan-lestari	Griya Limasan Lestari	Kota Cirebon	0.474	0.4423	0.2856	0.4006	19	f	2026-11-09 17:50:22.767734+00
54f732ca-0da2-4ccb-880b-1081ea321f2f	griya-limasan-lestari	Griya Limasan Lestari	Kota Depok	0.6135	0.4615	0.3702	0.4817	9	f	2026-11-09 17:50:22.767734+00
ddaa9ef6-f679-4e66-890b-feb8141b76ab	griya-limasan-lestari	Griya Limasan Lestari	Kuningan	0.5577	0.3942	0.4337	0.4619	11	f	2026-11-09 17:50:22.767734+00
edae12ad-d944-4d84-b50c-75b020ba3d0f	griya-limasan-lestari	Griya Limasan Lestari	Sukabumi	0.6692	0.3365	0.4971	0.501	4	t	2026-11-09 17:50:22.767734+00
3312841a-6838-45b3-b178-9bf621edddfb	griya-limasan-lestari	Griya Limasan Lestari	Sumedang	0.5019	0.3846	0.3596	0.4154	18	f	2026-11-09 17:50:22.767734+00
ad57177a-ea13-47d4-8519-a7603aaef397	griya-limasan-lestari	Griya Limasan Lestari	Tasikmalaya	0.6274	0.3077	0.5394	0.4915	7	t	2026-11-09 17:50:22.767734+00
d1dfbd80-8ed2-4ced-be3d-9c2b682f8ea1	griya-limasan-lestari	Griya Limasan Lestari	Majalengka	0.5159	0.4135	0.349	0.4261	15	f	2026-11-09 17:50:22.767734+00
5c87d668-8ff0-4cf0-8368-8695f29282c5	griya-limasan-lestari	Griya Limasan Lestari	Pangandaran	0.6832	0.3462	0.476	0.5018	3	t	2026-11-09 17:50:22.767734+00
f39bf9c4-3309-470f-8add-5570885a76c4	griya-limasan-lestari	Griya Limasan Lestari	Purwakarta	0.5856	0.4038	0.3808	0.4567	13	f	2026-11-09 17:50:22.767734+00
528a4fba-4b01-4b4e-9bfc-3ca082ea2c8f	griya-limasan-lestari	Griya Limasan Lestari	Subang	0.4601	0.4327	0.3067	0.3998	20	f	2026-11-09 17:50:22.767734+00
268e8b83-9b95-408f-ae7f-d259e6a481be	hunian-siluet-bukit	Hunian Siluet Bukit	Kota Sukabumi	\N	0.474	\N	0.474	24	f	2026-11-09 17:50:22.767734+00
39bc89c4-f30a-4763-a376-acbca78fecec	hunian-siluet-bukit	Hunian Siluet Bukit	Bandung	\N	0.425	\N	0.425	27	f	2026-11-09 17:50:22.767734+00
432b0bd3-dad2-483d-a4e7-f065316f77e4	hunian-siluet-bukit	Hunian Siluet Bukit	Bandung Barat	\N	0.4413	\N	0.4413	26	f	2026-11-09 17:50:22.767734+00
c3633adc-301c-4cca-a539-c13fbeb790d7	hunian-siluet-bukit	Hunian Siluet Bukit	Bekasi	\N	0.801	\N	0.801	4	t	2026-11-09 17:50:22.767734+00
8aa023c0-ba32-499a-9f89-0355bd174e05	hunian-siluet-bukit	Hunian Siluet Bukit	Bogor	\N	0.6375	\N	0.6375	14	f	2026-11-09 17:50:22.767734+00
f27a2b93-c3f0-4ed4-8223-cbbdd5857954	hunian-siluet-bukit	Hunian Siluet Bukit	Ciamis	\N	0.6212	\N	0.6212	15	f	2026-11-09 17:50:22.767734+00
2921ca37-bc16-4ac2-8e13-ff2261ef7f6b	hunian-siluet-bukit	Hunian Siluet Bukit	Cianjur	\N	0.4904	\N	0.4904	23	f	2026-11-09 17:50:22.767734+00
273d61a8-3da3-4a11-aa07-101611d954fd	hunian-siluet-bukit	Hunian Siluet Bukit	Cirebon	\N	0.7683	\N	0.7683	6	t	2026-11-09 17:50:22.767734+00
00ddc6f6-6c40-4116-8621-4615406b7853	hunian-siluet-bukit	Hunian Siluet Bukit	Garut	\N	0.4577	\N	0.4577	25	f	2026-11-09 17:50:22.767734+00
c0034d4c-bf23-46be-bbc5-4479ff2ed4a6	hunian-siluet-bukit	Hunian Siluet Bukit	Indramayu	\N	0.85	\N	0.85	1	t	2026-11-09 17:50:22.767734+00
e24b8c79-7b90-4788-b338-140cd490ac05	hunian-siluet-bukit	Hunian Siluet Bukit	Karawang	\N	0.8173	\N	0.8173	3	t	2026-11-09 17:50:22.767734+00
fc457d19-06e4-4737-8d29-72b3172194d6	hunian-siluet-bukit	Hunian Siluet Bukit	Kota Bandung	\N	0.5394	\N	0.5394	20	t	2026-11-09 17:50:22.767734+00
838bf063-72aa-48f5-a156-e41a5809ac78	hunian-siluet-bukit	Hunian Siluet Bukit	Kota Tasikmalaya	\N	0.5558	\N	0.5558	19	f	2026-11-09 17:50:22.767734+00
80b2ce72-b200-4ec6-a5ea-0909d08a060c	hunian-siluet-bukit	Hunian Siluet Bukit	Kota Banjar	\N	0.7192	\N	0.7192	9	f	2026-11-09 17:50:22.767734+00
0a8169c9-b32b-4917-896b-6509c5e1aa8b	hunian-siluet-bukit	Hunian Siluet Bukit	Kota Bekasi	\N	0.8337	\N	0.8337	2	t	2026-11-09 17:50:22.767734+00
0398017a-f4fb-447d-be18-4bc4160f7668	hunian-siluet-bukit	Hunian Siluet Bukit	Kota Bogor	\N	0.6048	\N	0.6048	16	f	2026-11-09 17:50:22.767734+00
7f26c125-18f5-4701-9b1f-ab6739b32fdc	hunian-siluet-bukit	Hunian Siluet Bukit	Kota Cimahi	\N	0.5067	\N	0.5067	22	t	2026-11-09 17:50:22.767734+00
2a97fbc1-bdf5-4723-a2cc-3ab10e043aea	hunian-siluet-bukit	Hunian Siluet Bukit	Kota Cirebon	\N	0.7519	\N	0.7519	7	t	2026-11-09 17:50:22.767734+00
9cc908a1-e8e0-48d0-a397-99a4ed8e218c	hunian-siluet-bukit	Hunian Siluet Bukit	Kota Depok	\N	0.7846	\N	0.7846	5	t	2026-11-09 17:50:22.767734+00
2ef774b3-3f3d-474d-9a59-85bc60d5b345	hunian-siluet-bukit	Hunian Siluet Bukit	Kuningan	\N	0.6702	\N	0.6702	12	f	2026-11-09 17:50:22.767734+00
580e5181-61d1-4007-ac04-0a308227388d	hunian-siluet-bukit	Hunian Siluet Bukit	Sukabumi	\N	0.5721	\N	0.5721	18	f	2026-11-09 17:50:22.767734+00
2d93743f-41b1-463c-bd7a-967d7f7e7a8e	hunian-siluet-bukit	Hunian Siluet Bukit	Sumedang	\N	0.6538	\N	0.6538	13	t	2026-11-09 17:50:22.767734+00
16e3e96f-6c74-4845-be5f-ccac77c63def	hunian-siluet-bukit	Hunian Siluet Bukit	Tasikmalaya	\N	0.5231	\N	0.5231	21	f	2026-11-09 17:50:22.767734+00
4c8e2649-be9d-4637-9c42-b21082439cd3	hunian-siluet-bukit	Hunian Siluet Bukit	Majalengka	\N	0.7029	\N	0.7029	10	t	2026-11-09 17:50:22.767734+00
4dc4044c-bf7f-4bec-a9b5-f40ff16ff507	hunian-siluet-bukit	Hunian Siluet Bukit	Pangandaran	\N	0.5885	\N	0.5885	17	f	2026-11-09 17:50:22.767734+00
7e9864f5-8fb4-4c68-84a1-9fd5af9c1b22	hunian-siluet-bukit	Hunian Siluet Bukit	Purwakarta	\N	0.6865	\N	0.6865	11	f	2026-11-09 17:50:22.767734+00
9b67b14d-847c-4d6a-a56d-97cd1d4b6a0e	hunian-siluet-bukit	Hunian Siluet Bukit	Subang	\N	0.7356	\N	0.7356	8	t	2026-11-09 17:50:22.767734+00
5ad6a8ae-3e07-4227-8ed4-a09af6c9c5ac	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Kota Sukabumi	0.475	0.2882	\N	0.3816	24	f	2026-11-09 17:50:22.767734+00
e7b230aa-29de-47fc-a04e-9a40138d3d75	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Bandung	0.5125	0.2584	\N	0.3854	23	f	2026-11-09 17:50:22.767734+00
ab0a630d-aa2a-4621-a307-a4bcd3bddc4b	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Bandung Barat	0.4375	0.2683	\N	0.3529	25	f	2026-11-09 17:50:22.767734+00
6933fdb3-6f30-4b02-9e87-b14f21fd03ba	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Bekasi	0.35	0.4869	\N	0.4184	20	f	2026-11-09 17:50:22.767734+00
3765e3e7-22b7-4555-a326-5cccc1891394	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Bogor	0.6375	0.3875	\N	0.5125	2	t	2026-11-09 17:50:22.767734+00
27a2b3e8-1cbf-44cc-bfcf-6e7e15c6c474	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Ciamis	0.575	0.3776	\N	0.4763	6	t	2026-11-09 17:50:22.767734+00
e6d024f4-cdcf-4ee9-9da4-2a79fcf4d822	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Cianjur	0.5875	0.2981	\N	0.4428	13	f	2026-11-09 17:50:22.767734+00
5cf0f3a2-acc5-47c4-b909-6c4ba8e44982	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Cirebon	0.4	0.467	\N	0.4335	16	f	2026-11-09 17:50:22.767734+00
cab8b525-15d8-46ed-9dc6-1fe612f16ffc	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Garut	0.5375	0.2782	\N	0.4079	22	f	2026-11-09 17:50:22.767734+00
314cb487-ac34-4de7-a5a6-d3e00b299bb5	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Indramayu	0.325	0.5167	\N	0.4209	19	f	2026-11-09 17:50:22.767734+00
386e35b2-6676-482a-bb82-3ac60dbd7ae1	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Karawang	0.3375	0.4968	\N	0.4172	21	f	2026-11-09 17:50:22.767734+00
ca3fd6c0-ea3d-44f5-ad3a-d4321ec2fe6a	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Kota Bandung	0.3625	0.3279	\N	0.3452	26	f	2026-11-09 17:50:22.767734+00
51ec8633-c37a-4c3c-830d-0fb8b2fa40db	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Kota Tasikmalaya	0.625	0.3378	\N	0.4814	5	t	2026-11-09 17:50:22.767734+00
a2e85854-cd55-4335-8875-35aa36eea637	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Kota Banjar	0.4875	0.4372	\N	0.4624	9	f	2026-11-09 17:50:22.767734+00
3f8bf405-3579-4df1-9e31-488629e92c3b	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Kota Bekasi	0.3875	0.5068	\N	0.4471	11	f	2026-11-09 17:50:22.767734+00
095994e8-ec3c-4238-a774-8aea748af148	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Kota Bogor	0.65	0.3677	\N	0.5088	3	t	2026-11-09 17:50:22.767734+00
1ac29add-83bb-4948-b4ea-36952baf0efc	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Kota Cimahi	0.375	0.308	\N	0.3415	27	f	2026-11-09 17:50:22.767734+00
0c48362d-bcec-4a34-9cbe-be126fbbc9ea	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Kota Cirebon	0.425	0.4571	\N	0.441	14	f	2026-11-09 17:50:22.767734+00
9b14838d-1f50-42fb-8eb7-1b11dd32257d	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Kota Depok	0.55	0.477	\N	0.5135	1	t	2026-11-09 17:50:22.767734+00
a7cc5b60-031e-45b4-8476-dfea07a86a04	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Kuningan	0.5	0.4074	\N	0.4537	10	f	2026-11-09 17:50:22.767734+00
5958f3f8-a981-4949-a99b-078c068839cd	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Sukabumi	0.6	0.3478	\N	0.4739	7	t	2026-11-09 17:50:22.767734+00
12c55286-4444-42a2-860b-01caab500d98	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Sumedang	0.45	0.3975	\N	0.4237	18	f	2026-11-09 17:50:22.767734+00
563dff1b-6133-4056-9984-9320d77c9629	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Tasikmalaya	0.5625	0.318	\N	0.4402	15	f	2026-11-09 17:50:22.767734+00
63370742-a308-4bff-bcfa-ca45b0dd2e3d	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Majalengka	0.4625	0.4273	\N	0.4449	12	f	2026-11-09 17:50:22.767734+00
533f1008-a0ca-41e3-96a8-3110699b8bcc	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Pangandaran	0.6125	0.3577	\N	0.4851	4	t	2026-11-09 17:50:22.767734+00
8bdedf0a-f395-4a4a-853f-e4e0b4ed7974	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Purwakarta	0.525	0.4173	\N	0.4712	8	f	2026-11-09 17:50:22.767734+00
825a966c-d00c-4884-b4cd-0358d2ec850a	hunian-khatulistiwa-harmoni	Hunian Khatulistiwa Harmoni	Subang	0.4125	0.4471	\N	0.4298	17	f	2026-11-09 17:50:22.767734+00
41f8d92f-ec07-4c57-92d6-e14ccd1881cf	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Kota Sukabumi	0.5115	0.2788	0.3721	0.3875	18	f	2026-11-09 17:50:22.767734+00
3890ab61-80e1-4868-9496-153208da31ad	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Bandung	0.5519	0.25	0.3808	0.3942	16	f	2026-11-09 17:50:22.767734+00
81480b20-ce32-42b0-b78c-84756b8a681d	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Bandung Barat	0.4712	0.2596	0.3635	0.3647	24	f	2026-11-09 17:50:22.767734+00
54dbb365-207f-4e08-aecf-19b4316de56b	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Bekasi	0.3769	0.4712	0.2683	0.3721	22	f	2026-11-09 17:50:22.767734+00
4be47a82-7f4e-465a-8c25-5b7b7df36b56	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Bogor	0.6865	0.375	0.3288	0.4635	4	t	2026-11-09 17:50:22.767734+00
3da242b6-e8fa-401d-ab57-27f4c0f6fee9	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Ciamis	0.6192	0.3654	0.4327	0.4724	2	t	2026-11-09 17:50:22.767734+00
531530ff-7278-425b-a829-caee3462c454	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Cianjur	0.6327	0.2885	0.3981	0.4397	10	f	2026-11-09 17:50:22.767734+00
41c6d6f2-002d-4d64-8829-fe7ab206d091	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Cirebon	0.4308	0.4519	0.2423	0.375	21	f	2026-11-09 17:50:22.767734+00
2ec3997b-3edc-4bb7-8b95-ae5365141ba5	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Garut	0.5788	0.2692	0.4154	0.4212	13	f	2026-11-09 17:50:22.767734+00
1ac75232-868f-41b2-a25c-68181df9e35f	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Indramayu	0.35	0.5	0.225	0.3583	25	f	2026-11-09 17:50:22.767734+00
7c1caef4-8ae0-4f9f-84bf-91bd63224b38	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Karawang	0.3635	0.4808	0.2596	0.3679	23	f	2026-11-09 17:50:22.767734+00
9a9bf07e-0783-4c91-a098-c539dc8ee5e0	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Kota Bandung	0.3904	0.3173	0.3375	0.3484	27	f	2026-11-09 17:50:22.767734+00
18143e36-7e08-4bad-bcfe-55c3db60a0d1	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Kota Tasikmalaya	0.6731	0.3269	0.45	0.4833	1	t	2026-11-09 17:50:22.767734+00
48607065-b514-4d91-946b-f6e313f62b61	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Kota Banjar	0.525	0.4231	0.424	0.4574	7	t	2026-11-09 17:50:22.767734+00
6d5b7dcd-25de-4643-a2a2-e296d2d0b29c	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Kota Bekasi	0.4173	0.4904	0.2769	0.3949	15	f	2026-11-09 17:50:22.767734+00
251699b6-e490-4a88-bfce-102bc57acc3d	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Kota Bogor	0.7	0.3558	0.3202	0.4587	6	t	2026-11-09 17:50:22.767734+00
88787024-ac0e-487c-b546-d1c36931537d	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Kota Cimahi	0.4038	0.2981	0.3462	0.3494	26	f	2026-11-09 17:50:22.767734+00
108993c2-7e69-4572-81d8-28c41e06f167	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Kota Cirebon	0.4577	0.4423	0.2337	0.3779	19	f	2026-11-09 17:50:22.767734+00
a747f4e6-ae72-4683-b3d4-2339b7a0c62a	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Kota Depok	0.5923	0.4615	0.3029	0.4522	8	f	2026-11-09 17:50:22.767734+00
f5ec95e2-b64a-4cda-aa85-af407b22eb71	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Kuningan	0.5385	0.3942	0.3548	0.4292	11	f	2026-11-09 17:50:22.767734+00
0d68f051-efa1-4787-b5b7-56d95b918556	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Sukabumi	0.6462	0.3365	0.4067	0.4631	5	t	2026-11-09 17:50:22.767734+00
64c420d0-b873-4d29-adb6-519e6c70f389	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Sumedang	0.4846	0.3846	0.2942	0.3878	17	f	2026-11-09 17:50:22.767734+00
b38e7b2b-5228-4a55-ae37-5a87812990ca	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Tasikmalaya	0.6058	0.3077	0.4413	0.4516	9	f	2026-11-09 17:50:22.767734+00
5eb51db0-3217-44d1-9db4-a2a069c2ab58	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Majalengka	0.4981	0.4135	0.2856	0.399	14	f	2026-11-09 17:50:22.767734+00
274feead-79f2-4f32-b405-3279c22bbc9e	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Pangandaran	0.6596	0.3462	0.3894	0.4651	3	t	2026-11-09 17:50:22.767734+00
0cc28dae-027b-41d9-9294-1f91c3409a43	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Purwakarta	0.5654	0.4038	0.3115	0.4269	12	f	2026-11-09 17:50:22.767734+00
91e1d9eb-2645-4f97-a808-d86fcae58b93	kediaman-presisi-sejuk	Kediaman Presisi Sejuk	Subang	0.4442	0.4327	0.251	0.376	20	f	2026-11-09 17:50:22.767734+00
1597761e-47e3-4b89-abe5-df2012d43d0d	rumah-wabi-asri	Rumah Wabi Asri	Kota Sukabumi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
0d515684-b2e2-45e2-bb6f-bffc828c29de	rumah-wabi-asri	Rumah Wabi Asri	Bandung	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
27cc4af6-37e5-423f-872a-7d233862bb20	rumah-wabi-asri	Rumah Wabi Asri	Bandung Barat	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
05cd97ea-294b-4e42-a76c-d5a177ab1cc2	rumah-wabi-asri	Rumah Wabi Asri	Bekasi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
b2693cf9-4f68-47b0-ae99-6a7c7ae3ea4d	rumah-wabi-asri	Rumah Wabi Asri	Bogor	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
1202be39-9c8d-4486-9d0e-a9927a998236	rumah-wabi-asri	Rumah Wabi Asri	Ciamis	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
d76e980f-d03b-4234-936a-e5b6ee8f3d51	rumah-wabi-asri	Rumah Wabi Asri	Cianjur	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
435b8c55-ef39-47bb-affe-340cbfe69a7b	rumah-wabi-asri	Rumah Wabi Asri	Cirebon	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
ca98fad8-1b41-4a7f-a731-9120eff7c33a	rumah-wabi-asri	Rumah Wabi Asri	Garut	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
db4c1da3-53c1-40ae-b753-72a079d01cbe	rumah-wabi-asri	Rumah Wabi Asri	Indramayu	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
99086607-7c58-4a30-acff-b7f3c9dace99	rumah-wabi-asri	Rumah Wabi Asri	Karawang	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
f2f619c5-5fa7-4770-815f-966edb8351d8	rumah-wabi-asri	Rumah Wabi Asri	Kota Bandung	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
1c5928d6-b7c0-437b-9e42-816fc47a2fd6	rumah-wabi-asri	Rumah Wabi Asri	Kota Tasikmalaya	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
eedfdf73-5b73-4fff-aeb4-6181c1d47c8c	rumah-wabi-asri	Rumah Wabi Asri	Kota Banjar	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
6ef85f46-5af6-4f06-a03e-3b244987601a	rumah-wabi-asri	Rumah Wabi Asri	Kota Bekasi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
a3e18bdb-f627-4cc8-ac4a-57a58818ded0	rumah-wabi-asri	Rumah Wabi Asri	Kota Bogor	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
03e2808a-e75b-4120-8378-3e89536a3597	rumah-wabi-asri	Rumah Wabi Asri	Kota Cimahi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
91e8a647-7d9f-4f77-9684-d958660cafe3	rumah-wabi-asri	Rumah Wabi Asri	Kota Cirebon	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
9a6fb683-aebd-4e07-b3f6-f8b739954e9e	rumah-wabi-asri	Rumah Wabi Asri	Kota Depok	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
b9a615ac-d527-4548-8494-7351f3766bd1	rumah-wabi-asri	Rumah Wabi Asri	Kuningan	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
5c092795-b376-4d8a-bf59-9c94c416f6cb	rumah-wabi-asri	Rumah Wabi Asri	Sukabumi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
fd21aef4-b8c2-4abf-bdcf-281194b8792d	rumah-wabi-asri	Rumah Wabi Asri	Sumedang	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
2576fa63-78fc-4c20-a2aa-7740e2e22c14	rumah-wabi-asri	Rumah Wabi Asri	Tasikmalaya	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
dc7a8d6f-4a62-4ad9-ad9d-ecff68d22c58	rumah-wabi-asri	Rumah Wabi Asri	Majalengka	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
dc9fc918-a77f-4c80-aa9b-fdced2714265	rumah-wabi-asri	Rumah Wabi Asri	Pangandaran	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
4407a913-878f-49a5-90d1-19f3440be467	rumah-wabi-asri	Rumah Wabi Asri	Purwakarta	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
199621fc-2a58-4f7d-9588-3e0d62530c99	rumah-wabi-asri	Rumah Wabi Asri	Subang	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
5ca8b635-4a9d-4466-b7a2-6e8742c851a1	hunian-presisi-pelangi	Hunian Presisi Pelangi	Kota Sukabumi	0.5663	0.3207	0.3721	0.4197	18	f	2026-11-09 17:50:22.767734+00
6d28cc0f-7b2f-4c9d-9c83-23d82c18b330	hunian-presisi-pelangi	Hunian Presisi Pelangi	Bandung	0.6111	0.2875	0.3808	0.4264	16	f	2026-11-09 17:50:22.767734+00
b1909115-9e94-4aa8-8238-710095fac025	hunian-presisi-pelangi	Hunian Presisi Pelangi	Bandung Barat	0.5216	0.2986	0.3635	0.3946	25	f	2026-11-09 17:50:22.767734+00
e401e264-dc2e-43d9-9dff-1687f3986ba4	hunian-presisi-pelangi	Hunian Presisi Pelangi	Bekasi	0.4173	0.5418	0.2683	0.4091	22	f	2026-11-09 17:50:22.767734+00
def6a81c-34c5-40a0-9fd5-e1bbf4ce0626	hunian-presisi-pelangi	Hunian Presisi Pelangi	Bogor	0.7601	0.4312	0.3288	0.5067	3	t	2026-11-09 17:50:22.767734+00
018ec33b-c5cf-4b08-b376-158e4002a7d3	hunian-presisi-pelangi	Hunian Presisi Pelangi	Ciamis	0.6856	0.4202	0.4327	0.5128	2	t	2026-11-09 17:50:22.767734+00
bc887da0-1ded-427f-8379-014c3f9d5991	hunian-presisi-pelangi	Hunian Presisi Pelangi	Cianjur	0.7005	0.3317	0.3981	0.4768	10	f	2026-11-09 17:50:22.767734+00
3fa9225b-f697-45e8-bf6c-d0b7cf4631e4	hunian-presisi-pelangi	Hunian Presisi Pelangi	Cirebon	0.4769	0.5197	0.2423	0.413	21	f	2026-11-09 17:50:22.767734+00
0ee547b6-1448-447c-969f-3cb7a4f1ccbd	hunian-presisi-pelangi	Hunian Presisi Pelangi	Garut	0.6409	0.3096	0.4154	0.4553	13	f	2026-11-09 17:50:22.767734+00
39afb9c9-ed80-4979-a8a5-9f388241e095	hunian-presisi-pelangi	Hunian Presisi Pelangi	Indramayu	0.3875	0.575	0.225	0.3958	24	f	2026-11-09 17:50:22.767734+00
cc344df2-b5a8-4f9f-b088-bb88b399e05a	hunian-presisi-pelangi	Hunian Presisi Pelangi	Karawang	0.4024	0.5529	0.2596	0.405	23	f	2026-11-09 17:50:22.767734+00
009d79e1-d47b-4d73-a1b1-93f0e066974b	hunian-presisi-pelangi	Hunian Presisi Pelangi	Kota Bandung	0.4322	0.3649	0.3375	0.3782	27	f	2026-11-09 17:50:22.767734+00
1ebed3c8-f832-4f1d-9ae5-c01fd9ff20b1	hunian-presisi-pelangi	Hunian Presisi Pelangi	Kota Tasikmalaya	0.7452	0.376	0.45	0.5237	1	t	2026-11-09 17:50:22.767734+00
cf9a0fc5-27d6-4947-90e1-9462e9ed0c5a	hunian-presisi-pelangi	Hunian Presisi Pelangi	Kota Banjar	0.5812	0.4865	0.424	0.4973	7	t	2026-11-09 17:50:22.767734+00
8e993058-3f04-49ba-8dd4-b101a482e01a	hunian-presisi-pelangi	Hunian Presisi Pelangi	Kota Bekasi	0.462	0.5639	0.2769	0.4343	15	f	2026-11-09 17:50:22.767734+00
5593e718-c453-4a25-88bb-d2b070a68f75	hunian-presisi-pelangi	Hunian Presisi Pelangi	Kota Bogor	0.775	0.4091	0.3202	0.5014	6	t	2026-11-09 17:50:22.767734+00
ba5170fd-dfda-4316-b981-487b4a67133e	hunian-presisi-pelangi	Hunian Presisi Pelangi	Kota Cimahi	0.4471	0.3428	0.3462	0.3787	26	f	2026-11-09 17:50:22.767734+00
4d130317-38db-4ef2-89aa-fe24475b5154	hunian-presisi-pelangi	Hunian Presisi Pelangi	Kota Cirebon	0.5067	0.5087	0.2337	0.4163	19	f	2026-11-09 17:50:22.767734+00
5b8d3464-a781-4c5a-82d7-9c4d65bdae57	hunian-presisi-pelangi	Hunian Presisi Pelangi	Kota Depok	0.6558	0.5308	0.3029	0.4965	8	f	2026-11-09 17:50:22.767734+00
9444b9fb-3682-49f5-8d2b-f7183f40c614	hunian-presisi-pelangi	Hunian Presisi Pelangi	Kuningan	0.5962	0.4534	0.3548	0.4681	11	f	2026-11-09 17:50:22.767734+00
9f4fc459-7462-4061-8d36-9b0479efe410	hunian-presisi-pelangi	Hunian Presisi Pelangi	Sukabumi	0.7154	0.387	0.4067	0.503	5	t	2026-11-09 17:50:22.767734+00
7323100d-8f80-4062-838f-baca76d8eb4d	hunian-presisi-pelangi	Hunian Presisi Pelangi	Sumedang	0.5365	0.4423	0.2942	0.4244	17	f	2026-11-09 17:50:22.767734+00
a039e908-0227-495e-81fb-9519cc08a681	hunian-presisi-pelangi	Hunian Presisi Pelangi	Tasikmalaya	0.6707	0.3538	0.4413	0.4886	9	f	2026-11-09 17:50:22.767734+00
3599c6ed-ab12-438c-87f5-5fc37da5bfaf	hunian-presisi-pelangi	Hunian Presisi Pelangi	Majalengka	0.5514	0.4755	0.2856	0.4375	14	f	2026-11-09 17:50:22.767734+00
8334734d-5a07-42d4-bc54-8d2727a200e1	hunian-presisi-pelangi	Hunian Presisi Pelangi	Pangandaran	0.7303	0.3981	0.3894	0.5059	4	t	2026-11-09 17:50:22.767734+00
1366c890-1a10-48cf-93f0-926f86649d79	hunian-presisi-pelangi	Hunian Presisi Pelangi	Purwakarta	0.626	0.4644	0.3115	0.4673	12	f	2026-11-09 17:50:22.767734+00
3ebfd1ab-b5a7-46cb-b4e8-d9dbe9e4f05d	hunian-presisi-pelangi	Hunian Presisi Pelangi	Subang	0.4918	0.4976	0.251	0.4135	20	f	2026-11-09 17:50:22.767734+00
b18246f3-d446-46b2-aae1-77bca75ecf41	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Kota Sukabumi	0.5115	0.251	\N	0.3813	24	f	2026-11-09 17:50:22.767734+00
260d5dc9-1469-4e24-9946-bddb317a3882	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Bandung	0.5519	0.225	\N	0.3885	23	f	2026-11-09 17:50:22.767734+00
3c52363d-2db6-48b8-bc31-6715397bcf9c	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Bandung Barat	0.4712	0.2337	\N	0.3524	25	f	2026-11-09 17:50:22.767734+00
4e3f5df2-8a71-4075-81cb-6be7a03ab0a5	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Bekasi	0.3769	0.424	\N	0.4005	20	f	2026-11-09 17:50:22.767734+00
c90a88ed-e698-47cc-9e27-47e3ef1b9e9c	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Bogor	0.6865	0.3375	\N	0.512	1	t	2026-11-09 17:50:22.767734+00
78e37487-ce02-4f46-b6ee-1eab4fb1f23f	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Ciamis	0.6192	0.3288	\N	0.474	7	t	2026-11-09 17:50:22.767734+00
4a289da7-1930-4f0a-8db3-25a3a49b54ff	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Cianjur	0.6327	0.2596	\N	0.4462	11	f	2026-11-09 17:50:22.767734+00
64804c3a-38e2-4e48-9a1a-4654f3bcd1c5	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Cirebon	0.4308	0.4067	\N	0.4188	16	f	2026-11-09 17:50:22.767734+00
bcbbfc3e-215c-4f84-9b72-f24e0c9ac59e	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Garut	0.5788	0.2423	\N	0.4106	19	f	2026-11-09 17:50:22.767734+00
c8077e79-03b8-4f3a-929d-1428c0c94ddf	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Indramayu	0.35	0.45	\N	0.4	21	f	2026-11-09 17:50:22.767734+00
268c0cde-90d7-4128-8f75-ca412d542c0c	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Karawang	0.3635	0.4327	\N	0.3981	22	f	2026-11-09 17:50:22.767734+00
f7bc224a-06fd-4e83-a605-d35402e498fb	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Kota Bandung	0.3904	0.2856	\N	0.338	26	f	2026-11-09 17:50:22.767734+00
01e9c791-173d-4f16-a74f-5ece1b7815e6	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Kota Tasikmalaya	0.6731	0.2942	\N	0.4837	5	t	2026-11-09 17:50:22.767734+00
415bb3a7-7f28-4d54-8db1-5e6c0c11d5a7	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Kota Banjar	0.525	0.3808	\N	0.4529	9	f	2026-11-09 17:50:22.767734+00
4a8550d0-8924-45c6-bf8f-ff08c95625ba	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Kota Bekasi	0.4173	0.4413	\N	0.4293	14	f	2026-11-09 17:50:22.767734+00
78ab8174-e8fb-4313-8b06-35fc3917668b	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Kota Bogor	0.7	0.3202	\N	0.5101	2	t	2026-11-09 17:50:22.767734+00
a751ba90-abfe-4dfc-8d0e-35c54088a7dd	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Kota Cimahi	0.4038	0.2683	\N	0.3361	27	f	2026-11-09 17:50:22.767734+00
0b6753f5-8ecf-4a74-b3b6-2a6479ea8083	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Kota Cirebon	0.4577	0.3981	\N	0.4279	15	f	2026-11-09 17:50:22.767734+00
72b6f3d6-99d5-419c-a5be-87dfce34c4b4	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Kota Depok	0.5923	0.4154	\N	0.5038	3	t	2026-11-09 17:50:22.767734+00
06f57d3e-0d76-4792-b050-364f08a0bd45	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Kuningan	0.5385	0.3548	\N	0.4466	10	f	2026-11-09 17:50:22.767734+00
fc805f95-cdb4-494c-bba7-bd965c83d3c6	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Sukabumi	0.6462	0.3029	\N	0.4745	6	t	2026-11-09 17:50:22.767734+00
bbf92174-06ec-4116-9c0c-fae98c5a4beb	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Sumedang	0.4846	0.3462	\N	0.4154	18	f	2026-11-09 17:50:22.767734+00
f93b4dba-a964-43fd-8c1d-584f7608a107	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Tasikmalaya	0.6058	0.2769	\N	0.4413	12	f	2026-11-09 17:50:22.767734+00
b214dc03-8c87-462d-b2aa-da19cea69926	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Majalengka	0.4981	0.3721	\N	0.4351	13	f	2026-11-09 17:50:22.767734+00
f1c91f5f-3409-4aaa-a4cb-d76106adf610	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Pangandaran	0.6596	0.3115	\N	0.4856	4	t	2026-11-09 17:50:22.767734+00
cb6ff69c-66ec-480f-a25a-bebb7ec90ca1	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Purwakarta	0.5654	0.3635	\N	0.4644	8	f	2026-11-09 17:50:22.767734+00
5efe1b79-1ecb-41f6-9bbe-740d8cb57231	kediaman-seimbang-lavender	Kediaman Seimbang Lavender	Subang	0.4442	0.3894	\N	0.4168	17	f	2026-11-09 17:50:22.767734+00
456c3e75-0ee7-412f-b7d6-d77bb73a65c5	rumah-priangan-fajar	Rumah Priangan Fajar	Kota Sukabumi	0.5298	0.2788	0.4135	0.4074	17	f	2026-11-09 17:50:22.767734+00
d288915f-4e43-44e3-a8f9-78a3c9ea9c2a	rumah-priangan-fajar	Rumah Priangan Fajar	Bandung	0.5716	0.25	0.4231	0.4149	15	f	2026-11-09 17:50:22.767734+00
88349421-f2a2-45fc-90ac-9befdaf4f39d	rumah-priangan-fajar	Rumah Priangan Fajar	Bandung Barat	0.488	0.2596	0.4038	0.3838	23	f	2026-11-09 17:50:22.767734+00
6e82b24b-bb64-4862-bc27-313417420830	rumah-priangan-fajar	Rumah Priangan Fajar	Bekasi	0.3904	0.4712	0.2981	0.3865	22	f	2026-11-09 17:50:22.767734+00
101f38c9-8077-48f2-b3cc-ea70277f20f1	rumah-priangan-fajar	Rumah Priangan Fajar	Bogor	0.7111	0.375	0.3654	0.4838	5	t	2026-11-09 17:50:22.767734+00
e388accc-fee9-4f8d-bdf1-9af142d33d71	rumah-priangan-fajar	Rumah Priangan Fajar	Ciamis	0.6413	0.3654	0.4808	0.4958	2	t	2026-11-09 17:50:22.767734+00
e5560d3f-d625-4a17-a433-78c6a5417dc7	rumah-priangan-fajar	Rumah Priangan Fajar	Cianjur	0.6553	0.2885	0.4423	0.462	10	f	2026-11-09 17:50:22.767734+00
7275e65d-4a4a-49c7-a84e-12ab218e0f2a	rumah-priangan-fajar	Rumah Priangan Fajar	Cirebon	0.4462	0.4519	0.2692	0.3891	21	f	2026-11-09 17:50:22.767734+00
9a4804c0-bd14-48e5-819f-6e6657c1cf80	rumah-priangan-fajar	Rumah Priangan Fajar	Garut	0.5995	0.2692	0.4615	0.4434	13	f	2026-11-09 17:50:22.767734+00
7cdb8d18-12fa-413b-9754-3c5501901ef2	rumah-priangan-fajar	Rumah Priangan Fajar	Indramayu	0.3625	0.5	0.25	0.3708	25	f	2026-11-09 17:50:22.767734+00
159e02f9-3cd8-4514-811e-048bb71f1a00	rumah-priangan-fajar	Rumah Priangan Fajar	Karawang	0.3764	0.4808	0.2885	0.3819	24	f	2026-11-09 17:50:22.767734+00
10a7f855-f591-4a46-8e9d-5386fd957b2a	rumah-priangan-fajar	Rumah Priangan Fajar	Kota Bandung	0.4043	0.3173	0.375	0.3655	27	f	2026-11-09 17:50:22.767734+00
5f99456e-81a4-4045-bdcc-5a798273888e	rumah-priangan-fajar	Rumah Priangan Fajar	Kota Tasikmalaya	0.6971	0.3269	0.5	0.508	1	t	2026-11-09 17:50:22.767734+00
4e7bb286-725d-485c-8567-24af52ddac25	rumah-priangan-fajar	Rumah Priangan Fajar	Kota Banjar	0.5438	0.4231	0.4712	0.4793	6	t	2026-11-09 17:50:22.767734+00
38631fce-5d3c-46ae-b694-b40bbd4c6939	rumah-priangan-fajar	Rumah Priangan Fajar	Kota Bekasi	0.4322	0.4904	0.3077	0.4101	16	f	2026-11-09 17:50:22.767734+00
cfe336dd-bfd4-4437-a344-82126c89a1af	rumah-priangan-fajar	Rumah Priangan Fajar	Kota Bogor	0.725	0.3558	0.3558	0.4788	7	t	2026-11-09 17:50:22.767734+00
74b1c32a-8611-4937-83ce-f62fcce84091	rumah-priangan-fajar	Rumah Priangan Fajar	Kota Cimahi	0.4183	0.2981	0.3846	0.367	26	f	2026-11-09 17:50:22.767734+00
86d75a52-c5f2-4031-af2f-8f329232b6c8	rumah-priangan-fajar	Rumah Priangan Fajar	Kota Cirebon	0.474	0.4423	0.2596	0.392	19	f	2026-11-09 17:50:22.767734+00
cfe0b80f-8c64-4e7d-a174-a55f7154830e	rumah-priangan-fajar	Rumah Priangan Fajar	Kota Depok	0.6135	0.4615	0.3365	0.4705	9	f	2026-11-09 17:50:22.767734+00
7c28efff-68b1-4a90-9efe-3547e22e0a39	rumah-priangan-fajar	Rumah Priangan Fajar	Kuningan	0.5577	0.3942	0.3942	0.4487	11	f	2026-11-09 17:50:22.767734+00
cac63a3e-51fb-4891-9a4c-7f7ab4568e69	rumah-priangan-fajar	Rumah Priangan Fajar	Sukabumi	0.6692	0.3365	0.4519	0.4859	4	t	2026-11-09 17:50:22.767734+00
21020a1b-6c44-481c-bcf1-fdbe4233f8ae	rumah-priangan-fajar	Rumah Priangan Fajar	Sumedang	0.5019	0.3846	0.3269	0.4045	18	f	2026-11-09 17:50:22.767734+00
0b49daf6-ca98-4646-9d8d-2aa35bb2f5b5	rumah-priangan-fajar	Rumah Priangan Fajar	Tasikmalaya	0.6274	0.3077	0.4904	0.4752	8	f	2026-11-09 17:50:22.767734+00
e9f29b4e-300b-4938-b6d8-d3472a44bfa6	rumah-priangan-fajar	Rumah Priangan Fajar	Majalengka	0.5159	0.4135	0.3173	0.4155	14	f	2026-11-09 17:50:22.767734+00
0dcdbfbb-36ce-472d-bfcc-31b3bdada25f	rumah-priangan-fajar	Rumah Priangan Fajar	Pangandaran	0.6832	0.3462	0.4327	0.4873	3	t	2026-11-09 17:50:22.767734+00
d5811ce8-40af-47e5-b5f9-567c14b22cfd	rumah-priangan-fajar	Rumah Priangan Fajar	Purwakarta	0.5856	0.4038	0.3462	0.4452	12	f	2026-11-09 17:50:22.767734+00
c8eb7281-15ee-4af7-9987-18d0ea14871a	rumah-priangan-fajar	Rumah Priangan Fajar	Subang	0.4601	0.4327	0.2788	0.3905	20	f	2026-11-09 17:50:22.767734+00
8776d440-8acc-499a-b7d7-b961f7e83f28	kediaman-presisi-melati	Kediaman Presisi Melati	Kota Sukabumi	0.6212	0.474	0.2688	0.4546	24	f	2026-11-09 17:50:22.767734+00
44c912b9-0f8a-46ed-bd6c-6a9a37385e04	kediaman-presisi-melati	Kediaman Presisi Melati	Bandung	0.6702	0.425	0.275	0.4567	23	f	2026-11-09 17:50:22.767734+00
953c8d0b-0489-479a-84aa-1a0778a482b4	kediaman-presisi-melati	Kediaman Presisi Melati	Bandung Barat	0.5721	0.4413	0.2625	0.4253	25	f	2026-11-09 17:50:22.767734+00
111fa22e-3004-42cf-8f99-858af52f9762	kediaman-presisi-melati	Kediaman Presisi Melati	Bekasi	0.4577	0.801	0.1938	0.4841	20	f	2026-11-09 17:50:22.767734+00
8a397d73-8950-496f-ba0e-dbaa33c5c38a	kediaman-presisi-melati	Kediaman Presisi Melati	Bogor	0.8337	0.6375	0.2375	0.5696	2	t	2026-11-09 17:50:22.767734+00
d066189a-cf90-47fc-bb97-5154cf815eac	kediaman-presisi-melati	Kediaman Presisi Melati	Ciamis	0.7519	0.6212	0.3125	0.5619	5	t	2026-11-09 17:50:22.767734+00
af482fd1-a62c-4f40-8510-f416aaea76a1	kediaman-presisi-melati	Kediaman Presisi Melati	Cianjur	0.7683	0.4904	0.2875	0.5154	12	f	2026-11-09 17:50:22.767734+00
80d3bba5-9251-4647-b81d-128796845a1d	kediaman-presisi-melati	Kediaman Presisi Melati	Cirebon	0.5231	0.7683	0.175	0.4888	16	f	2026-11-09 17:50:22.767734+00
2f7f387c-ffcf-4994-8969-e941f5e7f725	kediaman-presisi-melati	Kediaman Presisi Melati	Garut	0.7029	0.4577	0.3	0.4869	17	f	2026-11-09 17:50:22.767734+00
692a7e87-8015-4101-8b1b-976ddfa54a28	kediaman-presisi-melati	Kediaman Presisi Melati	Indramayu	0.425	0.85	0.1625	0.4792	22	f	2026-11-09 17:50:22.767734+00
f355b1ef-2c9d-4659-9a2d-3cbbf36304ae	kediaman-presisi-melati	Kediaman Presisi Melati	Karawang	0.4413	0.8173	0.1875	0.4821	21	f	2026-11-09 17:50:22.767734+00
a43ad79d-a619-4bb7-b046-79c331636946	kediaman-presisi-melati	Kediaman Presisi Melati	Kota Bandung	0.474	0.5394	0.2438	0.4191	26	f	2026-11-09 17:50:22.767734+00
a7a5037f-bff5-4334-a050-ebdaede01bd3	kediaman-presisi-melati	Kediaman Presisi Melati	Kota Tasikmalaya	0.8173	0.5558	0.325	0.566	3	t	2026-11-09 17:50:22.767734+00
42ca3f3c-0b56-4003-975a-2e5d0a20b1a9	kediaman-presisi-melati	Kediaman Presisi Melati	Kota Banjar	0.6375	0.7192	0.3062	0.5543	7	t	2026-11-09 17:50:22.767734+00
43c50a7d-cf7b-4d52-8223-1e58a64898a4	kediaman-presisi-melati	Kediaman Presisi Melati	Kota Bekasi	0.5067	0.8337	0.2	0.5135	13	f	2026-11-09 17:50:22.767734+00
875eec60-bd00-4fb9-8657-462e34f0e573	kediaman-presisi-melati	Kediaman Presisi Melati	Kota Bogor	0.85	0.6048	0.2312	0.562	4	t	2026-11-09 17:50:22.767734+00
116ead7d-0b19-4308-9cd0-fa497bf0ebb4	kediaman-presisi-melati	Kediaman Presisi Melati	Kota Cimahi	0.4904	0.5067	0.25	0.4157	27	f	2026-11-09 17:50:22.767734+00
ae08e72e-9a0d-49a7-b9ce-5a2b92d9ada3	kediaman-presisi-melati	Kediaman Presisi Melati	Kota Cirebon	0.5558	0.7519	0.1688	0.4921	15	f	2026-11-09 17:50:22.767734+00
4a2654b4-4f44-4ff2-a344-a52ca687260c	kediaman-presisi-melati	Kediaman Presisi Melati	Kota Depok	0.7192	0.7846	0.2188	0.5742	1	t	2026-11-09 17:50:22.767734+00
535d2688-cba4-4748-bdc0-967e17a6e0ad	kediaman-presisi-melati	Kediaman Presisi Melati	Kuningan	0.6538	0.6702	0.2562	0.5268	10	f	2026-11-09 17:50:22.767734+00
e16e7f82-d895-4558-b259-1b71db573d63	kediaman-presisi-melati	Kediaman Presisi Melati	Sukabumi	0.7846	0.5721	0.2938	0.5502	8	f	2026-11-09 17:50:22.767734+00
d6fab8fa-c755-443b-be39-59d7c2c3bf15	kediaman-presisi-melati	Kediaman Presisi Melati	Sumedang	0.5885	0.6538	0.2125	0.4849	19	f	2026-11-09 17:50:22.767734+00
9ccc17d6-b118-4195-9e4e-ceb98a95065f	kediaman-presisi-melati	Kediaman Presisi Melati	Tasikmalaya	0.7356	0.5231	0.3188	0.5258	11	f	2026-11-09 17:50:22.767734+00
2c9045a4-4e32-494a-8a6a-09f7bc383e87	kediaman-presisi-melati	Kediaman Presisi Melati	Majalengka	0.6048	0.7029	0.2062	0.5046	14	f	2026-11-09 17:50:22.767734+00
d12c1b17-9149-4e1f-ba89-2df100d9805c	kediaman-presisi-melati	Kediaman Presisi Melati	Pangandaran	0.801	0.5885	0.2812	0.5569	6	t	2026-11-09 17:50:22.767734+00
c3e8ebfd-667e-469d-a37f-d1c39a2b2adf	kediaman-presisi-melati	Kediaman Presisi Melati	Purwakarta	0.6865	0.6865	0.225	0.5327	9	f	2026-11-09 17:50:22.767734+00
464e1975-9250-435e-89be-e303add23727	kediaman-presisi-melati	Kediaman Presisi Melati	Subang	0.5394	0.7356	0.1813	0.4854	18	f	2026-11-09 17:50:22.767734+00
1a6524ea-1c87-4c22-89aa-639c7bb0f3e6	rumah-gudang-surya	Rumah Gudang Surya	Kota Sukabumi	0.5481	0.474	0.4135	0.4785	24	f	2026-11-09 17:50:22.767734+00
354743f7-d020-4122-8983-4e0411848dfa	rumah-gudang-surya	Rumah Gudang Surya	Bandung	0.5913	0.425	0.4231	0.4798	23	f	2026-11-09 17:50:22.767734+00
766447c4-3a89-4ca9-b47f-89bd0d2b8620	rumah-gudang-surya	Rumah Gudang Surya	Bandung Barat	0.5048	0.4413	0.4038	0.45	25	f	2026-11-09 17:50:22.767734+00
9bde3829-90b4-45c3-840a-3582bb2e8fd6	rumah-gudang-surya	Rumah Gudang Surya	Bekasi	0.4038	0.801	0.2981	0.501	16	f	2026-11-09 17:50:22.767734+00
7398d871-3030-4c7f-a600-7fc61a2d18ce	rumah-gudang-surya	Rumah Gudang Surya	Bogor	0.7356	0.6375	0.3654	0.5795	5	t	2026-11-09 17:50:22.767734+00
4f90cd4e-49c2-4146-9866-eeaeac4bf8c2	rumah-gudang-surya	Rumah Gudang Surya	Ciamis	0.6635	0.6212	0.4808	0.5885	2	t	2026-11-09 17:50:22.767734+00
ae921b51-c861-42ed-a20e-e12f045547f3	rumah-gudang-surya	Rumah Gudang Surya	Cianjur	0.6779	0.4904	0.4423	0.5369	12	f	2026-11-09 17:50:22.767734+00
c1bbfaf9-caa9-4394-b544-13d5333de907	rumah-gudang-surya	Rumah Gudang Surya	Cirebon	0.4615	0.7683	0.2692	0.4997	19	f	2026-11-09 17:50:22.767734+00
0857712b-82fd-4b75-bea5-557ccc254817	rumah-gudang-surya	Rumah Gudang Surya	Garut	0.6202	0.4577	0.4615	0.5131	15	f	2026-11-09 17:50:22.767734+00
4f7d7b46-5f26-4c21-b41e-faded8a73c23	rumah-gudang-surya	Rumah Gudang Surya	Indramayu	0.375	0.85	0.25	0.4917	22	f	2026-11-09 17:50:22.767734+00
b0f627af-5b24-4fc9-bf6b-82af4e1feafb	rumah-gudang-surya	Rumah Gudang Surya	Karawang	0.3894	0.8173	0.2885	0.4984	20	f	2026-11-09 17:50:22.767734+00
38559fed-f7a2-4b9a-9fe4-79af78e78016	rumah-gudang-surya	Rumah Gudang Surya	Kota Bandung	0.4183	0.5394	0.375	0.4442	26	f	2026-11-09 17:50:22.767734+00
313ba00a-884c-4b89-bb0f-5b521de40823	rumah-gudang-surya	Rumah Gudang Surya	Kota Tasikmalaya	0.7212	0.5558	0.5	0.5923	1	t	2026-11-09 17:50:22.767734+00
98d5d9c3-b95b-42c5-b9e0-1fc8e67c32ee	rumah-gudang-surya	Rumah Gudang Surya	Kota Banjar	0.5625	0.7192	0.4712	0.5843	4	t	2026-11-09 17:50:22.767734+00
a7114470-461b-4778-b217-274725be0493	rumah-gudang-surya	Rumah Gudang Surya	Kota Bekasi	0.4471	0.8337	0.3077	0.5295	13	f	2026-11-09 17:50:22.767734+00
7b9e8c8a-90e3-4515-be54-c664d9f484bb	rumah-gudang-surya	Rumah Gudang Surya	Kota Bogor	0.75	0.6048	0.3558	0.5702	8	f	2026-11-09 17:50:22.767734+00
d407c470-8e40-4516-a0a9-e4f2bf935ef6	rumah-gudang-surya	Rumah Gudang Surya	Kota Cimahi	0.4327	0.5067	0.3846	0.4413	27	f	2026-11-09 17:50:22.767734+00
635609d7-6e94-4b83-ae2b-6a7991a7748d	rumah-gudang-surya	Rumah Gudang Surya	Kota Cirebon	0.4904	0.7519	0.2596	0.5006	17	f	2026-11-09 17:50:22.767734+00
555a881b-ab08-4541-9036-f548052fdd48	rumah-gudang-surya	Rumah Gudang Surya	Kota Depok	0.6346	0.7846	0.3365	0.5853	3	t	2026-11-09 17:50:22.767734+00
e157e21d-c1fa-494a-9b12-a747ab1ea676	rumah-gudang-surya	Rumah Gudang Surya	Kuningan	0.5769	0.6702	0.3942	0.5471	10	f	2026-11-09 17:50:22.767734+00
6fbef5c7-0051-4cf4-9463-1778e6fa30c8	rumah-gudang-surya	Rumah Gudang Surya	Sukabumi	0.6923	0.5721	0.4519	0.5721	7	t	2026-11-09 17:50:22.767734+00
2465f158-941e-47d8-92c5-31aefef6af2a	rumah-gudang-surya	Rumah Gudang Surya	Sumedang	0.5192	0.6538	0.3269	0.5	18	f	2026-11-09 17:50:22.767734+00
f36b9bcc-0687-44c2-b227-c8fe95713c5f	rumah-gudang-surya	Rumah Gudang Surya	Tasikmalaya	0.649	0.5231	0.4904	0.5542	9	f	2026-11-09 17:50:22.767734+00
3a27a2b5-6c74-4599-a05f-3bd6c0892b4e	rumah-gudang-surya	Rumah Gudang Surya	Majalengka	0.5337	0.7029	0.3173	0.5179	14	f	2026-11-09 17:50:22.767734+00
3f082600-f015-4976-a764-a0d4d710c5be	rumah-gudang-surya	Rumah Gudang Surya	Pangandaran	0.7067	0.5885	0.4327	0.576	6	t	2026-11-09 17:50:22.767734+00
cab88ab1-4696-4e6b-8e19-0830d73d2909	rumah-gudang-surya	Rumah Gudang Surya	Purwakarta	0.6058	0.6865	0.3462	0.5462	11	f	2026-11-09 17:50:22.767734+00
7aa92226-66f4-4adb-a245-4523fd80297f	rumah-gudang-surya	Rumah Gudang Surya	Subang	0.476	0.7356	0.2788	0.4968	21	f	2026-11-09 17:50:22.767734+00
69d3353f-9ea1-4fb7-a8a5-1dce8555532a	rumah-nordik-bintang	Rumah Nordik Bintang	Kota Sukabumi	0.6577	0.3904	0.0827	0.3769	24	f	2026-11-09 17:50:22.767734+00
ad69af9c-c0f0-4210-9e24-cadfa5815163	rumah-nordik-bintang	Rumah Nordik Bintang	Bandung	0.7096	0.35	0.0846	0.3814	23	f	2026-11-09 17:50:22.767734+00
edf9af03-4824-43b9-baeb-9b7be98f7fa0	rumah-nordik-bintang	Rumah Nordik Bintang	Bandung Barat	0.6058	0.3635	0.0808	0.35	25	f	2026-11-09 17:50:22.767734+00
16ffc34e-42d5-4198-bf1b-fb33b7568cf1	rumah-nordik-bintang	Rumah Nordik Bintang	Bekasi	0.4846	0.6596	0.0596	0.4013	20	f	2026-11-09 17:50:22.767734+00
6135dde3-3d0b-462c-8abc-9d0015a3380b	rumah-nordik-bintang	Rumah Nordik Bintang	Bogor	0.8827	0.525	0.0731	0.4936	1	t	2026-11-09 17:50:22.767734+00
ddb98a89-1653-4281-97a2-8a96fb3f048a	rumah-nordik-bintang	Rumah Nordik Bintang	Ciamis	0.7962	0.5115	0.0962	0.4679	6	t	2026-11-09 17:50:22.767734+00
007fb0fd-6c86-44eb-a333-e8c87a308650	rumah-nordik-bintang	Rumah Nordik Bintang	Cianjur	0.8135	0.4038	0.0885	0.4353	12	f	2026-11-09 17:50:22.767734+00
7ae89a83-57d4-4770-8cc0-b11dc6785b10	rumah-nordik-bintang	Rumah Nordik Bintang	Cirebon	0.5538	0.6327	0.0538	0.4135	16	f	2026-11-09 17:50:22.767734+00
ba09899c-e8be-438b-ac79-b402da27cd02	rumah-nordik-bintang	Rumah Nordik Bintang	Garut	0.7442	0.3769	0.0923	0.4045	19	f	2026-11-09 17:50:22.767734+00
7c2fe4fe-e5e1-4728-8177-6cadf515e7a3	rumah-nordik-bintang	Rumah Nordik Bintang	Indramayu	0.45	0.7	0.05	0.4	21	f	2026-11-09 17:50:22.767734+00
efce2029-cd5a-495a-9b29-6de6f6f62389	rumah-nordik-bintang	Rumah Nordik Bintang	Karawang	0.4673	0.6731	0.0577	0.3994	22	f	2026-11-09 17:50:22.767734+00
1b9ddf7e-dac7-4ca0-a8b9-30a3f73c7f79	rumah-nordik-bintang	Rumah Nordik Bintang	Kota Bandung	0.5019	0.4442	0.075	0.3404	26	f	2026-11-09 17:50:22.767734+00
833e0c9b-e268-4404-b23e-402e80fa675e	rumah-nordik-bintang	Rumah Nordik Bintang	Kota Tasikmalaya	0.8654	0.4577	0.1	0.4744	4	t	2026-11-09 17:50:22.767734+00
03a6bef6-2aaa-427d-9a10-836a32f909c2	rumah-nordik-bintang	Rumah Nordik Bintang	Kota Banjar	0.675	0.5923	0.0942	0.4538	8	f	2026-11-09 17:50:22.767734+00
7dbb4a63-9376-4193-8144-14a677cd3e78	rumah-nordik-bintang	Rumah Nordik Bintang	Kota Bekasi	0.5365	0.6865	0.0615	0.4282	13	f	2026-11-09 17:50:22.767734+00
f4e419aa-c80e-4263-a1aa-57bdbd35808f	rumah-nordik-bintang	Rumah Nordik Bintang	Kota Bogor	0.9	0.4981	0.0712	0.4897	3	t	2026-11-09 17:50:22.767734+00
04414a81-6280-4412-981c-16bc6f0e84c9	rumah-nordik-bintang	Rumah Nordik Bintang	Kota Cimahi	0.5192	0.4173	0.0769	0.3378	27	f	2026-11-09 17:50:22.767734+00
abcfdf94-42d0-4762-8eb7-615e2a3ee598	rumah-nordik-bintang	Rumah Nordik Bintang	Kota Cirebon	0.5885	0.6192	0.0519	0.4199	15	f	2026-11-09 17:50:22.767734+00
e44fdeb6-d31c-490f-9f0f-f4115743cf87	rumah-nordik-bintang	Rumah Nordik Bintang	Kota Depok	0.7615	0.6462	0.0673	0.4917	2	t	2026-11-09 17:50:22.767734+00
fbdd91c7-1096-450c-9e2c-6f93cbb3ddeb	rumah-nordik-bintang	Rumah Nordik Bintang	Kuningan	0.6923	0.5519	0.0788	0.441	10	f	2026-11-09 17:50:22.767734+00
5f16f418-0870-4307-b4a3-3d484561c771	rumah-nordik-bintang	Rumah Nordik Bintang	Sukabumi	0.8308	0.4712	0.0904	0.4641	7	t	2026-11-09 17:50:22.767734+00
6e226e4a-8f0c-4156-a78d-0ec1027a5ae8	rumah-nordik-bintang	Rumah Nordik Bintang	Sumedang	0.6231	0.5385	0.0654	0.409	18	f	2026-11-09 17:50:22.767734+00
d259d266-1989-40a4-8313-0bf388526d75	rumah-nordik-bintang	Rumah Nordik Bintang	Tasikmalaya	0.7788	0.4308	0.0981	0.4359	11	f	2026-11-09 17:50:22.767734+00
1fbb046f-1820-4847-8dc5-0eb0bbc27741	rumah-nordik-bintang	Rumah Nordik Bintang	Majalengka	0.6404	0.5788	0.0635	0.4276	14	f	2026-11-09 17:50:22.767734+00
196e8659-d623-4442-ba4e-22c603c6adac	rumah-nordik-bintang	Rumah Nordik Bintang	Pangandaran	0.8481	0.4846	0.0865	0.4731	5	t	2026-11-09 17:50:22.767734+00
38b5f31d-396b-49e0-b22f-079a7792b9f3	rumah-nordik-bintang	Rumah Nordik Bintang	Purwakarta	0.7269	0.5654	0.0692	0.4538	8	f	2026-11-09 17:50:22.767734+00
6f5910f7-7bc8-47de-b39e-7297e11ae4eb	rumah-nordik-bintang	Rumah Nordik Bintang	Subang	0.5712	0.6058	0.0558	0.4109	17	f	2026-11-09 17:50:22.767734+00
a65ae7b1-8bf1-4deb-a4cd-3229bac7c683	griya-nusantara-surya	Griya Nusantara Surya	Kota Sukabumi	0.475	0.2324	\N	0.3537	24	f	2026-11-09 17:50:22.767734+00
0cd490e8-f3d4-4dca-9b56-675c42e9be75	griya-nusantara-surya	Griya Nusantara Surya	Bandung	0.5125	0.2084	\N	0.3604	23	f	2026-11-09 17:50:22.767734+00
d6d2944c-e7fc-4f8c-b04f-d538feddf08d	griya-nusantara-surya	Griya Nusantara Surya	Bandung Barat	0.4375	0.2164	\N	0.3269	25	f	2026-11-09 17:50:22.767734+00
39a56174-e63d-4b04-a990-e18cd857ba43	griya-nusantara-surya	Griya Nusantara Surya	Bekasi	0.35	0.3927	\N	0.3713	20	f	2026-11-09 17:50:22.767734+00
0b16f2f9-d445-4336-9cf9-e3f03cde24e2	griya-nusantara-surya	Griya Nusantara Surya	Bogor	0.6375	0.3125	\N	0.475	1	t	2026-11-09 17:50:22.767734+00
d03afd29-d8ac-4fbe-8265-50fce584c9ce	griya-nusantara-surya	Griya Nusantara Surya	Ciamis	0.575	0.3045	\N	0.4398	7	t	2026-11-09 17:50:22.767734+00
9531cb6c-62d3-45f7-ab45-633167245cc7	griya-nusantara-surya	Griya Nusantara Surya	Cianjur	0.5875	0.2404	\N	0.414	11	f	2026-11-09 17:50:22.767734+00
00c3f430-d216-4060-b176-d8ce342c5c18	griya-nusantara-surya	Griya Nusantara Surya	Cirebon	0.4	0.3766	\N	0.3883	16	f	2026-11-09 17:50:22.767734+00
b27f055d-ad0b-4eba-8037-c5259192f848	griya-nusantara-surya	Griya Nusantara Surya	Garut	0.5375	0.2244	\N	0.3809	19	f	2026-11-09 17:50:22.767734+00
e0b88337-9377-4789-8b99-9571654315fa	griya-nusantara-surya	Griya Nusantara Surya	Indramayu	0.325	0.4167	\N	0.3708	21	f	2026-11-09 17:50:22.767734+00
2c9c7ebc-362e-4bdf-b73e-17ffceced2b7	griya-nusantara-surya	Griya Nusantara Surya	Karawang	0.3375	0.4007	\N	0.3691	22	f	2026-11-09 17:50:22.767734+00
58681a57-11cd-42f5-a81a-c69706af7974	griya-nusantara-surya	Griya Nusantara Surya	Kota Bandung	0.3625	0.2644	\N	0.3135	26	f	2026-11-09 17:50:22.767734+00
4d62a3f9-642b-4df6-a164-f24b43b77733	griya-nusantara-surya	Griya Nusantara Surya	Kota Tasikmalaya	0.625	0.2725	\N	0.4487	5	t	2026-11-09 17:50:22.767734+00
3a95b9b1-999e-43b9-8db6-3c2e0be97252	griya-nusantara-surya	Griya Nusantara Surya	Kota Banjar	0.4875	0.3526	\N	0.42	9	f	2026-11-09 17:50:22.767734+00
d2914612-0018-460f-9c27-f98bf0748d90	griya-nusantara-surya	Griya Nusantara Surya	Kota Bekasi	0.3875	0.4087	\N	0.3981	14	f	2026-11-09 17:50:22.767734+00
4f26f8a8-e29d-4e7e-9e7f-ecb8959716a7	griya-nusantara-surya	Griya Nusantara Surya	Kota Bogor	0.65	0.2965	\N	0.4732	2	t	2026-11-09 17:50:22.767734+00
db537134-831c-46a1-a097-5599908ecd64	griya-nusantara-surya	Griya Nusantara Surya	Kota Cimahi	0.375	0.2484	\N	0.3117	27	f	2026-11-09 17:50:22.767734+00
bccec5fc-c4de-4da3-b68b-b7dd78594bea	griya-nusantara-surya	Griya Nusantara Surya	Kota Cirebon	0.425	0.3686	\N	0.3968	15	f	2026-11-09 17:50:22.767734+00
43ec7977-fb50-46ac-aed8-d3d7d149158c	griya-nusantara-surya	Griya Nusantara Surya	Kota Depok	0.55	0.3846	\N	0.4673	3	t	2026-11-09 17:50:22.767734+00
160e6880-c796-4635-b0d0-50c39773982d	griya-nusantara-surya	Griya Nusantara Surya	Kuningan	0.5	0.3286	\N	0.4143	10	f	2026-11-09 17:50:22.767734+00
6d82e241-02b9-458a-9a1f-ab4b687c9528	griya-nusantara-surya	Griya Nusantara Surya	Sukabumi	0.6	0.2805	\N	0.4402	6	t	2026-11-09 17:50:22.767734+00
b3b9de5e-0134-4ba3-9147-a525b2faa804	griya-nusantara-surya	Griya Nusantara Surya	Sumedang	0.45	0.3205	\N	0.3853	18	f	2026-11-09 17:50:22.767734+00
ea26878c-c96a-4521-b9dd-94ffcbbb6873	griya-nusantara-surya	Griya Nusantara Surya	Tasikmalaya	0.5625	0.2564	\N	0.4095	12	f	2026-11-09 17:50:22.767734+00
8cdb0f08-3c6a-47f2-bd1e-8fe3b57f9664	griya-nusantara-surya	Griya Nusantara Surya	Majalengka	0.4625	0.3446	\N	0.4035	13	f	2026-11-09 17:50:22.767734+00
3e27ac2d-97e5-4986-ad13-616484547c6a	griya-nusantara-surya	Griya Nusantara Surya	Pangandaran	0.6125	0.2885	\N	0.4505	4	t	2026-11-09 17:50:22.767734+00
d03eef12-75ce-4fd8-b344-604beadf1438	griya-nusantara-surya	Griya Nusantara Surya	Purwakarta	0.525	0.3366	\N	0.4308	8	f	2026-11-09 17:50:22.767734+00
7fa9d20d-3730-4700-81fd-6a76b6897c40	griya-nusantara-surya	Griya Nusantara Surya	Subang	0.4125	0.3606	\N	0.3866	17	f	2026-11-09 17:50:22.767734+00
8cf2edd0-62b6-4c28-b4f5-0d3474f727b9	rumah-rapi-candra	Rumah Rapi Candra	Kota Sukabumi	0.6942	\N	0.0827	0.3885	15	f	2026-11-09 17:50:22.767734+00
058bba86-92f7-405d-8f6e-c8cb88beff76	rumah-rapi-candra	Rumah Rapi Candra	Bandung	0.749	\N	0.0846	0.4168	12	f	2026-11-09 17:50:22.767734+00
04f8110f-bd82-4bb4-9243-e3df507f778b	rumah-rapi-candra	Rumah Rapi Candra	Bandung Barat	0.6394	\N	0.0808	0.3601	18	f	2026-11-09 17:50:22.767734+00
2623d7c6-10fd-4469-a59a-3f2710dff097	rumah-rapi-candra	Rumah Rapi Candra	Bekasi	0.5115	\N	0.0596	0.2856	25	f	2026-11-09 17:50:22.767734+00
a8d64077-3bd9-42a4-bd12-720cf13e01c3	rumah-rapi-candra	Rumah Rapi Candra	Bogor	0.9317	\N	0.0731	0.5024	3	t	2026-11-09 17:50:22.767734+00
031e1975-92c7-4b7c-8951-53a0210fdead	rumah-rapi-candra	Rumah Rapi Candra	Ciamis	0.8404	\N	0.0962	0.4683	7	t	2026-11-09 17:50:22.767734+00
f0c50e8b-59f7-422c-a57e-75745da4d151	rumah-rapi-candra	Rumah Rapi Candra	Cianjur	0.8587	\N	0.0885	0.4736	6	t	2026-11-09 17:50:22.767734+00
1777586c-1469-4856-9552-42fa61e5dacf	rumah-rapi-candra	Rumah Rapi Candra	Cirebon	0.5846	\N	0.0538	0.3192	21	f	2026-11-09 17:50:22.767734+00
b512b170-c683-4546-b967-f48a89b9ca7f	rumah-rapi-candra	Rumah Rapi Candra	Garut	0.7856	\N	0.0923	0.4389	9	f	2026-11-09 17:50:22.767734+00
6ed3b9ac-526f-452c-8f5f-45da2837416e	rumah-rapi-candra	Rumah Rapi Candra	Indramayu	0.475	\N	0.05	0.2625	27	f	2026-11-09 17:50:22.767734+00
a45a346a-f0a5-4a47-a5b1-63cefe5512c0	rumah-rapi-candra	Rumah Rapi Candra	Karawang	0.4933	\N	0.0577	0.2755	26	f	2026-11-09 17:50:22.767734+00
fb0d3733-0a47-4783-9b5d-b592ebc90db9	rumah-rapi-candra	Rumah Rapi Candra	Kota Bandung	0.5298	\N	0.075	0.3024	24	f	2026-11-09 17:50:22.767734+00
2f4932bc-fd47-4a51-bd17-4c4dcae8d4b3	rumah-rapi-candra	Rumah Rapi Candra	Kota Tasikmalaya	0.9135	\N	0.1	0.5067	2	t	2026-11-09 17:50:22.767734+00
f5eada69-b9b2-4957-9ed8-fa4b14810378	rumah-rapi-candra	Rumah Rapi Candra	Kota Banjar	0.7125	\N	0.0942	0.4034	14	f	2026-11-09 17:50:22.767734+00
cdfb51d4-7bdc-4a5f-a780-3c387dcabac0	rumah-rapi-candra	Rumah Rapi Candra	Kota Bekasi	0.5663	\N	0.0615	0.3139	22	f	2026-11-09 17:50:22.767734+00
a7ab4f5f-a19e-4613-9f3e-7a72e63699dc	rumah-rapi-candra	Rumah Rapi Candra	Kota Bogor	0.95	\N	0.0712	0.5106	1	t	2026-11-09 17:50:22.767734+00
bbbe0c70-c714-49a6-af69-8e846d29ceab	rumah-rapi-candra	Rumah Rapi Candra	Kota Cimahi	0.5481	\N	0.0769	0.3125	23	f	2026-11-09 17:50:22.767734+00
d3c7643d-5605-4703-8bc8-53e2de2dfbe8	rumah-rapi-candra	Rumah Rapi Candra	Kota Cirebon	0.6212	\N	0.0519	0.3365	19	f	2026-11-09 17:50:22.767734+00
cb5a297f-4b7a-4915-9820-fc1b2e63ca27	rumah-rapi-candra	Rumah Rapi Candra	Kota Depok	0.8038	\N	0.0673	0.4356	10	f	2026-11-09 17:50:22.767734+00
bc7436a6-c710-4826-b512-00362bccf2ec	rumah-rapi-candra	Rumah Rapi Candra	Kuningan	0.7308	\N	0.0788	0.4048	13	f	2026-11-09 17:50:22.767734+00
22091a3b-b602-4579-9566-89539442c882	rumah-rapi-candra	Rumah Rapi Candra	Sukabumi	0.8769	\N	0.0904	0.4837	5	t	2026-11-09 17:50:22.767734+00
2bb2ab12-0ea4-4295-8c61-d085628c5827	rumah-rapi-candra	Rumah Rapi Candra	Sumedang	0.6577	\N	0.0654	0.3615	17	f	2026-11-09 17:50:22.767734+00
1d1107a3-b7af-4b3e-8185-662b84c70010	rumah-rapi-candra	Rumah Rapi Candra	Tasikmalaya	0.8221	\N	0.0981	0.4601	8	f	2026-11-09 17:50:22.767734+00
7126fa1a-65a7-4f76-9d43-9fd4b95fb7b4	rumah-rapi-candra	Rumah Rapi Candra	Majalengka	0.676	\N	0.0635	0.3697	16	f	2026-11-09 17:50:22.767734+00
b35bd1fc-9a8f-4b09-ae9f-74d7c07f4c82	rumah-rapi-candra	Rumah Rapi Candra	Pangandaran	0.8952	\N	0.0865	0.4909	4	t	2026-11-09 17:50:22.767734+00
b9109fe5-c393-4cc6-bf8a-d59ce30a9c29	rumah-rapi-candra	Rumah Rapi Candra	Purwakarta	0.7673	\N	0.0692	0.4183	11	f	2026-11-09 17:50:22.767734+00
c41b1ae7-75dd-4653-b161-ab908f9a8a32	rumah-rapi-candra	Rumah Rapi Candra	Subang	0.6029	\N	0.0558	0.3293	20	f	2026-11-09 17:50:22.767734+00
2d29f769-6027-4f3b-a9f1-bf5a532903a8	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Kota Sukabumi	0.5298	0.2649	0.3721	0.3889	17	f	2026-11-09 17:50:22.767734+00
38f8a849-e7c1-40ef-bc29-85276d951892	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Bandung	0.5716	0.2375	0.3808	0.3966	15	f	2026-11-09 17:50:22.767734+00
4e23ccd7-31cf-4da8-98f8-c96a6fd88dfc	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Bandung Barat	0.488	0.2466	0.3635	0.366	23	f	2026-11-09 17:50:22.767734+00
6fd5a29b-9b86-4f07-ac57-dde41d19652a	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Bekasi	0.3904	0.4476	0.2683	0.3687	22	f	2026-11-09 17:50:22.767734+00
b3cb5108-8ea8-4caf-beea-7ec23e90f38c	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Bogor	0.7111	0.3562	0.3288	0.4654	4	t	2026-11-09 17:50:22.767734+00
4bd53fd8-51fb-41c0-a7ee-0e7ef2500368	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Ciamis	0.6413	0.3471	0.4327	0.4737	2	t	2026-11-09 17:50:22.767734+00
36642807-0624-4f40-b859-2d2972e30eb2	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Cianjur	0.6553	0.274	0.3981	0.4425	10	f	2026-11-09 17:50:22.767734+00
be2bce91-3adc-41b2-8981-49c54e37471d	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Cirebon	0.4462	0.4293	0.2423	0.3726	21	f	2026-11-09 17:50:22.767734+00
4a297d13-607a-458b-95de-5827cf4d7bbc	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Garut	0.5995	0.2558	0.4154	0.4236	13	f	2026-11-09 17:50:22.767734+00
0c3b67d9-16af-4e11-b7ff-26c8bb8c0d0c	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Indramayu	0.3625	0.475	0.225	0.3542	25	f	2026-11-09 17:50:22.767734+00
99a45d83-c09f-494a-9d62-bf1323c9a39e	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Karawang	0.3764	0.4567	0.2596	0.3643	24	f	2026-11-09 17:50:22.767734+00
592771cb-dd36-45ad-85b2-8cd991e3cc73	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Kota Bandung	0.4043	0.3014	0.3375	0.3478	27	f	2026-11-09 17:50:22.767734+00
1c1e9064-a5c2-4219-b067-459f5205db69	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Kota Tasikmalaya	0.6971	0.3106	0.45	0.4859	1	t	2026-11-09 17:50:22.767734+00
4ef5e12b-d798-40cf-9dec-dd104d5947e6	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Kota Banjar	0.5438	0.4019	0.424	0.4566	7	t	2026-11-09 17:50:22.767734+00
9f1212a7-93aa-4eff-aecd-e821dddd302c	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Kota Bekasi	0.4322	0.4659	0.2769	0.3917	16	f	2026-11-09 17:50:22.767734+00
42ffc48c-3db3-4eb9-929b-fe2540c119a5	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Kota Bogor	0.725	0.338	0.3202	0.4611	6	t	2026-11-09 17:50:22.767734+00
23f7a118-669c-4bb4-8378-e02ce7aeafab	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Kota Cimahi	0.4183	0.2832	0.3462	0.3492	26	f	2026-11-09 17:50:22.767734+00
294de5f9-d2c7-40b9-91fa-e05b84af2c53	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Kota Cirebon	0.474	0.4202	0.2337	0.376	19	f	2026-11-09 17:50:22.767734+00
66333c74-9f05-4db9-af8c-c6c39cda5f81	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Kota Depok	0.6135	0.4385	0.3029	0.4516	9	f	2026-11-09 17:50:22.767734+00
2528c897-c27c-446c-999a-aecc474cdba4	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Kuningan	0.5577	0.3745	0.3548	0.429	11	f	2026-11-09 17:50:22.767734+00
1480b3bd-35e2-4894-b449-e0d43639f232	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Sukabumi	0.6692	0.3197	0.4067	0.4652	5	t	2026-11-09 17:50:22.767734+00
9906d725-b3d7-4d43-bd55-8a75f3b5840a	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Sumedang	0.5019	0.3654	0.2942	0.3872	18	f	2026-11-09 17:50:22.767734+00
aa2a993e-14de-4001-a338-31f7845029bc	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Tasikmalaya	0.6274	0.2923	0.4413	0.4537	8	f	2026-11-09 17:50:22.767734+00
0ad278e3-9db0-4e84-b56f-37776f983c43	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Majalengka	0.5159	0.3928	0.2856	0.3981	14	f	2026-11-09 17:50:22.767734+00
e5dad696-39d4-430c-80fc-eac92dbb02fe	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Pangandaran	0.6832	0.3288	0.3894	0.4671	3	t	2026-11-09 17:50:22.767734+00
a335e988-f9f8-48e5-82b5-89081678a488	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Purwakarta	0.5856	0.3837	0.3115	0.4269	12	f	2026-11-09 17:50:22.767734+00
78381a89-ee9d-4d7e-9ad0-8f08e085ecde	kediaman-pesisir-pelangi	Kediaman Pesisir Pelangi	Subang	0.4601	0.4111	0.251	0.374	20	f	2026-11-09 17:50:22.767734+00
fede401c-cafd-461f-9ab5-208e66b11320	kediaman-lurus-bukit	Kediaman Lurus Bukit	Kota Sukabumi	\N	0.3904	0.3721	0.3812	25	f	2026-11-09 17:50:22.767734+00
10df5071-0884-4a5f-9777-72b876269f89	kediaman-lurus-bukit	Kediaman Lurus Bukit	Bandung	\N	0.35	0.3808	0.3654	26	f	2026-11-09 17:50:22.767734+00
f21fa3f0-9f83-4d46-937e-55027d943ce2	kediaman-lurus-bukit	Kediaman Lurus Bukit	Bandung Barat	\N	0.3635	0.3635	0.3635	27	f	2026-11-09 17:50:22.767734+00
80dd0828-9f23-4fa1-9761-f79dcba62cc8	kediaman-lurus-bukit	Kediaman Lurus Bukit	Bekasi	\N	0.6596	0.2683	0.4639	6	t	2026-11-09 17:50:22.767734+00
bca9830b-bd86-4364-8a87-5d35c5fe50b7	kediaman-lurus-bukit	Kediaman Lurus Bukit	Bogor	\N	0.525	0.3288	0.4269	17	f	2026-11-09 17:50:22.767734+00
54c54858-29cb-43e1-9471-b54b58887918	kediaman-lurus-bukit	Kediaman Lurus Bukit	Ciamis	\N	0.5115	0.4327	0.4721	4	t	2026-11-09 17:50:22.767734+00
56a5251b-2248-4667-9422-3b6f0e36bf22	kediaman-lurus-bukit	Kediaman Lurus Bukit	Cianjur	\N	0.4038	0.3981	0.401	21	f	2026-11-09 17:50:22.767734+00
a6e11fb9-5ade-4173-9f9b-4684a66ec87e	kediaman-lurus-bukit	Kediaman Lurus Bukit	Cirebon	\N	0.6327	0.2423	0.4375	12	f	2026-11-09 17:50:22.767734+00
78249a01-69c6-403c-b235-06b4a1bac33c	kediaman-lurus-bukit	Kediaman Lurus Bukit	Garut	\N	0.3769	0.4154	0.3962	22	f	2026-11-09 17:50:22.767734+00
13243e9b-2fc3-4740-bdb7-930a4304e923	kediaman-lurus-bukit	Kediaman Lurus Bukit	Indramayu	\N	0.7	0.225	0.4625	7	t	2026-11-09 17:50:22.767734+00
23efee82-af83-43a6-810e-8008e21db29c	kediaman-lurus-bukit	Kediaman Lurus Bukit	Karawang	\N	0.6731	0.2596	0.4663	5	t	2026-11-09 17:50:22.767734+00
57bdb7d6-999b-4958-9e21-27bc5091bf79	kediaman-lurus-bukit	Kediaman Lurus Bukit	Kota Bandung	\N	0.4442	0.3375	0.3909	23	f	2026-11-09 17:50:22.767734+00
a3be9d14-2d5b-435e-9f75-319c3510902c	kediaman-lurus-bukit	Kediaman Lurus Bukit	Kota Tasikmalaya	\N	0.4577	0.45	0.4538	8	f	2026-11-09 17:50:22.767734+00
d17ea5a2-f2b6-4f34-9b6f-67b2c12c43e3	kediaman-lurus-bukit	Kediaman Lurus Bukit	Kota Banjar	\N	0.5923	0.424	0.5082	1	t	2026-11-09 17:50:22.767734+00
84ceef40-3d4e-4521-ac33-31a360344111	kediaman-lurus-bukit	Kediaman Lurus Bukit	Kota Bekasi	\N	0.6865	0.2769	0.4817	2	t	2026-11-09 17:50:22.767734+00
95969339-b015-451e-a9b3-e0c215f32391	kediaman-lurus-bukit	Kediaman Lurus Bukit	Kota Bogor	\N	0.4981	0.3202	0.4091	20	f	2026-11-09 17:50:22.767734+00
19b3f6db-0e4f-4c8c-828a-be3509310c28	kediaman-lurus-bukit	Kediaman Lurus Bukit	Kota Cimahi	\N	0.4173	0.3462	0.3817	24	f	2026-11-09 17:50:22.767734+00
d430587d-9301-4d52-be51-2c3ff108d623	kediaman-lurus-bukit	Kediaman Lurus Bukit	Kota Cirebon	\N	0.6192	0.2337	0.4264	18	f	2026-11-09 17:50:22.767734+00
84eb02ca-faa1-4560-a63b-6baffd569c1a	kediaman-lurus-bukit	Kediaman Lurus Bukit	Kota Depok	\N	0.6462	0.3029	0.4745	3	t	2026-11-09 17:50:22.767734+00
53c151a3-bc48-4347-9767-d7d31d335227	kediaman-lurus-bukit	Kediaman Lurus Bukit	Kuningan	\N	0.5519	0.3548	0.4534	9	f	2026-11-09 17:50:22.767734+00
68eb2b6e-3755-4563-8540-3ad2fab6e1c3	kediaman-lurus-bukit	Kediaman Lurus Bukit	Sukabumi	\N	0.4712	0.4067	0.4389	10	f	2026-11-09 17:50:22.767734+00
46ea0887-9cb9-4659-9733-7b80c1afe154	kediaman-lurus-bukit	Kediaman Lurus Bukit	Sumedang	\N	0.5385	0.2942	0.4163	19	f	2026-11-09 17:50:22.767734+00
c5bb250a-e0fc-477e-a979-131f9edd162c	kediaman-lurus-bukit	Kediaman Lurus Bukit	Tasikmalaya	\N	0.4308	0.4413	0.4361	14	f	2026-11-09 17:50:22.767734+00
3a41ddd0-0501-4fca-a2b1-cdb9f03a10e6	kediaman-lurus-bukit	Kediaman Lurus Bukit	Majalengka	\N	0.5788	0.2856	0.4322	15	f	2026-11-09 17:50:22.767734+00
f3afc825-1678-4212-9d88-6e0cdafa7847	kediaman-lurus-bukit	Kediaman Lurus Bukit	Pangandaran	\N	0.4846	0.3894	0.437	13	f	2026-11-09 17:50:22.767734+00
017df8e2-17f4-4b98-bfe4-d51fd87d16b4	kediaman-lurus-bukit	Kediaman Lurus Bukit	Purwakarta	\N	0.5654	0.3115	0.4385	11	f	2026-11-09 17:50:22.767734+00
790601d3-7415-49ca-9be0-f3622f419e67	kediaman-lurus-bukit	Kediaman Lurus Bukit	Subang	\N	0.6058	0.251	0.4284	16	f	2026-11-09 17:50:22.767734+00
afd30a8d-a2de-425a-b47c-1d3ea3bc2619	hunian-gudang-anggrek	Hunian Gudang Anggrek	Kota Sukabumi	0.6942	0.474	0.0827	0.417	24	f	2026-11-09 17:50:22.767734+00
deafa4f6-544b-4a3a-a874-6a71adbbcde4	hunian-gudang-anggrek	Hunian Gudang Anggrek	Bandung	0.749	0.425	0.0846	0.4196	23	f	2026-11-09 17:50:22.767734+00
3eb30f48-5e30-4d6d-b007-e930e48e9655	hunian-gudang-anggrek	Hunian Gudang Anggrek	Bandung Barat	0.6394	0.4413	0.0808	0.3872	25	f	2026-11-09 17:50:22.767734+00
3900d84f-9925-4670-8b9d-b4328bb5183b	hunian-gudang-anggrek	Hunian Gudang Anggrek	Bekasi	0.5115	0.801	0.0596	0.4574	20	f	2026-11-09 17:50:22.767734+00
8694c819-c47f-4627-8afb-093a76822cbe	hunian-gudang-anggrek	Hunian Gudang Anggrek	Bogor	0.9317	0.6375	0.0731	0.5474	2	t	2026-11-09 17:50:22.767734+00
8970e7b0-e643-4689-8090-cfe63b25107a	hunian-gudang-anggrek	Hunian Gudang Anggrek	Ciamis	0.8404	0.6212	0.0962	0.5192	6	t	2026-11-09 17:50:22.767734+00
a9bd3d24-92b4-4573-8d31-3aa49ca24b51	hunian-gudang-anggrek	Hunian Gudang Anggrek	Cianjur	0.8587	0.4904	0.0885	0.4792	14	f	2026-11-09 17:50:22.767734+00
d625f621-478c-4e83-8f50-c75e6f735748	hunian-gudang-anggrek	Hunian Gudang Anggrek	Cirebon	0.5846	0.7683	0.0538	0.4689	16	f	2026-11-09 17:50:22.767734+00
367f0e3d-f538-4d0f-8771-d3987ad33a46	hunian-gudang-anggrek	Hunian Gudang Anggrek	Garut	0.7856	0.4577	0.0923	0.4452	22	f	2026-11-09 17:50:22.767734+00
f5ad4edf-66e0-4d38-a980-d33b2f0d311b	hunian-gudang-anggrek	Hunian Gudang Anggrek	Indramayu	0.475	0.85	0.05	0.4583	19	f	2026-11-09 17:50:22.767734+00
9a37d2c3-d2fc-43e2-a636-a3be33ef61a4	hunian-gudang-anggrek	Hunian Gudang Anggrek	Karawang	0.4933	0.8173	0.0577	0.4561	21	f	2026-11-09 17:50:22.767734+00
b4fee357-19a5-4716-88cb-27fe7b03185b	hunian-gudang-anggrek	Hunian Gudang Anggrek	Kota Bandung	0.5298	0.5394	0.075	0.3814	26	f	2026-11-09 17:50:22.767734+00
4066dedd-490a-4658-890c-747d1534dc3c	hunian-gudang-anggrek	Hunian Gudang Anggrek	Kota Tasikmalaya	0.9135	0.5558	0.1	0.5231	5	t	2026-11-09 17:50:22.767734+00
96a953d1-56a2-41d7-9743-6ce7d83773ef	hunian-gudang-anggrek	Hunian Gudang Anggrek	Kota Banjar	0.7125	0.7192	0.0942	0.5087	8	f	2026-11-09 17:50:22.767734+00
9f919e2a-59b7-425a-8538-5725e677a8da	hunian-gudang-anggrek	Hunian Gudang Anggrek	Kota Bekasi	0.5663	0.8337	0.0615	0.4872	11	f	2026-11-09 17:50:22.767734+00
87329d50-7ba8-4d57-b0c4-b4d6c825fb6c	hunian-gudang-anggrek	Hunian Gudang Anggrek	Kota Bogor	0.95	0.6048	0.0712	0.542	3	t	2026-11-09 17:50:22.767734+00
ac19255f-d0ad-48a2-8f26-196f1b77f515	hunian-gudang-anggrek	Hunian Gudang Anggrek	Kota Cimahi	0.5481	0.5067	0.0769	0.3772	27	f	2026-11-09 17:50:22.767734+00
805115ea-72fd-4a7b-8f9a-8c001e8113a6	hunian-gudang-anggrek	Hunian Gudang Anggrek	Kota Cirebon	0.6212	0.7519	0.0519	0.475	15	f	2026-11-09 17:50:22.767734+00
f5e00d0c-cb4d-41b2-afa8-5ed58b58ed70	hunian-gudang-anggrek	Hunian Gudang Anggrek	Kota Depok	0.8038	0.7846	0.0673	0.5519	1	t	2026-11-09 17:50:22.767734+00
3691d58c-d04b-4c25-9692-0ea35fa8e8e8	hunian-gudang-anggrek	Hunian Gudang Anggrek	Kuningan	0.7308	0.6702	0.0788	0.4933	10	f	2026-11-09 17:50:22.767734+00
cef61f58-f4b2-4f81-a423-970453b3ec1b	hunian-gudang-anggrek	Hunian Gudang Anggrek	Sukabumi	0.8769	0.5721	0.0904	0.5131	7	t	2026-11-09 17:50:22.767734+00
7f73144d-6fb0-4baa-9681-fff93241fbbc	hunian-gudang-anggrek	Hunian Gudang Anggrek	Sumedang	0.6577	0.6538	0.0654	0.459	18	f	2026-11-09 17:50:22.767734+00
4c8a83f5-d33c-40eb-b2bc-6df13f100582	hunian-gudang-anggrek	Hunian Gudang Anggrek	Tasikmalaya	0.8221	0.5231	0.0981	0.4811	12	f	2026-11-09 17:50:22.767734+00
06688a0c-9fe0-4f46-b7fe-0d5ce202c8d3	hunian-gudang-anggrek	Hunian Gudang Anggrek	Majalengka	0.676	0.7029	0.0635	0.4808	13	f	2026-11-09 17:50:22.767734+00
12c97ec3-59ca-450c-92a1-7cde0da098f2	hunian-gudang-anggrek	Hunian Gudang Anggrek	Pangandaran	0.8952	0.5885	0.0865	0.5234	4	t	2026-11-09 17:50:22.767734+00
b102e6cf-36ed-49fe-8493-351df3c810be	hunian-gudang-anggrek	Hunian Gudang Anggrek	Purwakarta	0.7673	0.6865	0.0692	0.5077	9	f	2026-11-09 17:50:22.767734+00
791acaa5-2d26-4389-a230-a06e1b5fe06a	hunian-gudang-anggrek	Hunian Gudang Anggrek	Subang	0.6029	0.7356	0.0558	0.4647	17	f	2026-11-09 17:50:22.767734+00
41e61c1e-a921-4e2b-bf26-315023b8691a	griya-perspektif-kirana	Griya Perspektif Kirana	Kota Sukabumi	0.6212	0.3486	\N	0.4849	24	f	2026-11-09 17:50:22.767734+00
2404e639-6de4-4d02-bc2f-487d3d1c1115	griya-perspektif-kirana	Griya Perspektif Kirana	Bandung	0.6702	0.3125	\N	0.4913	23	f	2026-11-09 17:50:22.767734+00
1585ad95-f699-4946-bdf7-0a9196a7618f	griya-perspektif-kirana	Griya Perspektif Kirana	Bandung Barat	0.5721	0.3245	\N	0.4483	25	f	2026-11-09 17:50:22.767734+00
8e5b6966-a369-4a3b-99cd-b9069f47e0b0	griya-perspektif-kirana	Griya Perspektif Kirana	Bekasi	0.4577	0.5889	\N	0.5233	20	f	2026-11-09 17:50:22.767734+00
51f5e148-d97f-4c57-b186-61320504680c	griya-perspektif-kirana	Griya Perspektif Kirana	Bogor	0.8337	0.4688	\N	0.6512	1	t	2026-11-09 17:50:22.767734+00
a9b5fae3-97a8-4838-9c6d-80c5cd67162e	griya-perspektif-kirana	Griya Perspektif Kirana	Ciamis	0.7519	0.4567	\N	0.6043	6	t	2026-11-09 17:50:22.767734+00
d3687326-9013-432e-973c-3c46f88b1de7	griya-perspektif-kirana	Griya Perspektif Kirana	Cianjur	0.7683	0.3606	\N	0.5644	11	f	2026-11-09 17:50:22.767734+00
35b9449e-325d-4ce2-b3aa-d8ae897371e5	griya-perspektif-kirana	Griya Perspektif Kirana	Cirebon	0.5231	0.5649	\N	0.544	16	f	2026-11-09 17:50:22.767734+00
55b82f06-47d2-419d-b511-202b6894e91f	griya-perspektif-kirana	Griya Perspektif Kirana	Garut	0.7029	0.3365	\N	0.5197	22	f	2026-11-09 17:50:22.767734+00
11a6b92a-7790-4b40-b673-f3204b55200a	griya-perspektif-kirana	Griya Perspektif Kirana	Indramayu	0.425	0.625	\N	0.525	19	f	2026-11-09 17:50:22.767734+00
2da2b2c3-ab2b-41b3-9f7a-e2af9d82128e	griya-perspektif-kirana	Griya Perspektif Kirana	Karawang	0.4413	0.601	\N	0.5212	21	f	2026-11-09 17:50:22.767734+00
9a536c56-098f-46be-afec-8000d87a569c	griya-perspektif-kirana	Griya Perspektif Kirana	Kota Bandung	0.474	0.3966	\N	0.4353	26	f	2026-11-09 17:50:22.767734+00
a99115bd-b666-4ed8-bf75-debee8f64f2d	griya-perspektif-kirana	Griya Perspektif Kirana	Kota Tasikmalaya	0.8173	0.4087	\N	0.613	5	t	2026-11-09 17:50:22.767734+00
8262e955-dbaa-4f9a-bfa7-84eb3b9109ee	griya-perspektif-kirana	Griya Perspektif Kirana	Kota Banjar	0.6375	0.5288	\N	0.5832	9	f	2026-11-09 17:50:22.767734+00
c42749ae-0182-4eec-b5cd-bd81f11c7956	griya-perspektif-kirana	Griya Perspektif Kirana	Kota Bekasi	0.5067	0.613	\N	0.5599	14	f	2026-11-09 17:50:22.767734+00
53d1e415-c72e-46af-9901-bcadb5ae1ce4	griya-perspektif-kirana	Griya Perspektif Kirana	Kota Bogor	0.85	0.4447	\N	0.6474	3	t	2026-11-09 17:50:22.767734+00
87921c56-6ac2-4616-92b0-71cad63d1ce0	griya-perspektif-kirana	Griya Perspektif Kirana	Kota Cimahi	0.4904	0.3726	\N	0.4315	27	f	2026-11-09 17:50:22.767734+00
deab766b-310e-4d5d-bf8b-2c31a9a59650	griya-perspektif-kirana	Griya Perspektif Kirana	Kota Cirebon	0.5558	0.5529	\N	0.5543	15	f	2026-11-09 17:50:22.767734+00
3409d71e-f739-486e-bf8e-2b9881650897	griya-perspektif-kirana	Griya Perspektif Kirana	Kota Depok	0.7192	0.5769	\N	0.6481	2	t	2026-11-09 17:50:22.767734+00
794954ad-44bc-408a-8da7-b1da1667fadb	griya-perspektif-kirana	Griya Perspektif Kirana	Kuningan	0.6538	0.4928	\N	0.5733	10	f	2026-11-09 17:50:22.767734+00
54b8b107-aab4-4cb3-b919-4fc08dcc3dda	griya-perspektif-kirana	Griya Perspektif Kirana	Sukabumi	0.7846	0.4207	\N	0.6026	7	t	2026-11-09 17:50:22.767734+00
9fdd7568-5bc3-4f5f-b54f-deb709c28f7a	griya-perspektif-kirana	Griya Perspektif Kirana	Sumedang	0.5885	0.4808	\N	0.5346	18	f	2026-11-09 17:50:22.767734+00
4402d031-87fa-4982-8e66-106c38de8ece	griya-perspektif-kirana	Griya Perspektif Kirana	Tasikmalaya	0.7356	0.3846	\N	0.5601	13	f	2026-11-09 17:50:22.767734+00
4d66197d-9c33-4862-93bd-99256f1dcc86	griya-perspektif-kirana	Griya Perspektif Kirana	Majalengka	0.6048	0.5168	\N	0.5608	12	f	2026-11-09 17:50:22.767734+00
1dcb6034-bb66-4f74-a8e7-1a8b58dadbf3	griya-perspektif-kirana	Griya Perspektif Kirana	Pangandaran	0.801	0.4327	\N	0.6168	4	t	2026-11-09 17:50:22.767734+00
6b53ee69-fa05-4104-a644-ffc5852ca6b2	griya-perspektif-kirana	Griya Perspektif Kirana	Purwakarta	0.6865	0.5048	\N	0.5957	8	f	2026-11-09 17:50:22.767734+00
ead084b1-ad2e-4866-8239-0f0832f08442	griya-perspektif-kirana	Griya Perspektif Kirana	Subang	0.5394	0.5409	\N	0.5401	17	f	2026-11-09 17:50:22.767734+00
be115c24-64c5-43a1-8bba-89ac847e3395	hunian-sudut-embun	Hunian Sudut Embun	Kota Sukabumi	0.6942	0.3067	0.0827	0.3612	22	f	2026-11-09 17:50:22.767734+00
61a83fb3-c330-48b4-9df6-24763a99c0b1	hunian-sudut-embun	Hunian Sudut Embun	Bandung	0.749	0.275	0.0846	0.3696	20	f	2026-11-09 17:50:22.767734+00
c0cad349-84b7-4253-a856-85cd4ec3ce25	hunian-sudut-embun	Hunian Sudut Embun	Bandung Barat	0.6394	0.2856	0.0808	0.3353	25	f	2026-11-09 17:50:22.767734+00
e3c47d4e-512d-4b30-956c-0407cc4fde80	hunian-sudut-embun	Hunian Sudut Embun	Bekasi	0.5115	0.5183	0.0596	0.3631	21	f	2026-11-09 17:50:22.767734+00
f9e0e1f6-a605-4bf9-b82b-f1301ee13cd5	hunian-sudut-embun	Hunian Sudut Embun	Bogor	0.9317	0.4125	0.0731	0.4724	1	t	2026-11-09 17:50:22.767734+00
d830a05f-b917-414f-991e-1f144e4c65b3	hunian-sudut-embun	Hunian Sudut Embun	Ciamis	0.8404	0.4019	0.0962	0.4462	6	t	2026-11-09 17:50:22.767734+00
e3a2ef3a-c73a-446b-8822-b8163d3a6ee2	hunian-sudut-embun	Hunian Sudut Embun	Cianjur	0.8587	0.3173	0.0885	0.4215	10	f	2026-11-09 17:50:22.767734+00
0dcf2935-6b5a-492e-881e-14d24d31e8ca	hunian-sudut-embun	Hunian Sudut Embun	Cirebon	0.5846	0.4971	0.0538	0.3785	18	f	2026-11-09 17:50:22.767734+00
8fdfbac8-777a-441f-9271-2637b6057990	hunian-sudut-embun	Hunian Sudut Embun	Garut	0.7856	0.2962	0.0923	0.3913	14	f	2026-11-09 17:50:22.767734+00
6af6a57a-a7a0-40df-af9e-35dd9a07eee4	hunian-sudut-embun	Hunian Sudut Embun	Indramayu	0.475	0.55	0.05	0.3583	24	f	2026-11-09 17:50:22.767734+00
59346fab-f85d-43b1-b6a7-4f6553704854	hunian-sudut-embun	Hunian Sudut Embun	Karawang	0.4933	0.5288	0.0577	0.3599	23	f	2026-11-09 17:50:22.767734+00
206c4092-bd8f-4741-813b-52451a6ddfc4	hunian-sudut-embun	Hunian Sudut Embun	Kota Bandung	0.5298	0.349	0.075	0.3179	26	f	2026-11-09 17:50:22.767734+00
f7c0aee9-3f8a-4d0c-8079-240a84186514	hunian-sudut-embun	Hunian Sudut Embun	Kota Tasikmalaya	0.9135	0.3596	0.1	0.4577	4	t	2026-11-09 17:50:22.767734+00
8288bc9b-7585-4ab9-94e4-be675a972033	hunian-sudut-embun	Hunian Sudut Embun	Kota Banjar	0.7125	0.4654	0.0942	0.424	9	f	2026-11-09 17:50:22.767734+00
df7619e6-b86c-4045-b6cf-1c567c4f11ee	hunian-sudut-embun	Hunian Sudut Embun	Kota Bekasi	0.5663	0.5394	0.0615	0.3891	15	f	2026-11-09 17:50:22.767734+00
46e89d01-1452-4675-8e41-dae153b6498f	hunian-sudut-embun	Hunian Sudut Embun	Kota Bogor	0.95	0.3913	0.0712	0.4708	2	t	2026-11-09 17:50:22.767734+00
1537a17b-73e1-47b5-a1c3-4ac44214e45e	hunian-sudut-embun	Hunian Sudut Embun	Kota Cimahi	0.5481	0.3279	0.0769	0.3176	27	f	2026-11-09 17:50:22.767734+00
1fc61603-177d-4cb1-8ca1-84d438ed73d3	hunian-sudut-embun	Hunian Sudut Embun	Kota Cirebon	0.6212	0.4865	0.0519	0.3865	16	f	2026-11-09 17:50:22.767734+00
10faec0a-0605-49a5-b47c-944a7ac46ca8	hunian-sudut-embun	Hunian Sudut Embun	Kota Depok	0.8038	0.5077	0.0673	0.4596	3	t	2026-11-09 17:50:22.767734+00
8371dc91-81e1-407d-9a1c-55417cdaf8bd	hunian-sudut-embun	Hunian Sudut Embun	Kuningan	0.7308	0.4337	0.0788	0.4144	12	f	2026-11-09 17:50:22.767734+00
d6520918-1305-45f1-b6a8-6d22fb6ccb7e	hunian-sudut-embun	Hunian Sudut Embun	Sukabumi	0.8769	0.3702	0.0904	0.4458	7	t	2026-11-09 17:50:22.767734+00
b5770ce0-6a9b-402d-8e71-401d672b67d7	hunian-sudut-embun	Hunian Sudut Embun	Sumedang	0.6577	0.4231	0.0654	0.3821	17	f	2026-11-09 17:50:22.767734+00
316068c0-adc1-41d1-b3e7-6f1302b12bca	hunian-sudut-embun	Hunian Sudut Embun	Tasikmalaya	0.8221	0.3385	0.0981	0.4196	11	f	2026-11-09 17:50:22.767734+00
dc5696a5-0187-49e0-90d7-4e319de24511	hunian-sudut-embun	Hunian Sudut Embun	Majalengka	0.676	0.4548	0.0635	0.3981	13	f	2026-11-09 17:50:22.767734+00
71183a4e-bf22-4b59-91dc-064a8a6ccc56	hunian-sudut-embun	Hunian Sudut Embun	Pangandaran	0.8952	0.3808	0.0865	0.4542	5	t	2026-11-09 17:50:22.767734+00
ef84bed4-0870-4c4b-b90d-7cec61c2e028	hunian-sudut-embun	Hunian Sudut Embun	Purwakarta	0.7673	0.4442	0.0692	0.4269	8	f	2026-11-09 17:50:22.767734+00
a6eed9a6-5add-4fa0-aa18-2d01a51182eb	hunian-sudut-embun	Hunian Sudut Embun	Subang	0.6029	0.476	0.0558	0.3782	19	f	2026-11-09 17:50:22.767734+00
51eca474-0ed6-4cd9-98b9-b612eea0a035	griya-ekspos-kamboja	Griya Ekspos Kamboja	Kota Sukabumi	0.5481	0.3067	0.4135	0.4228	18	f	2026-11-09 17:50:22.767734+00
5849c2d6-93d2-4def-8a50-41ac0f331f29	griya-ekspos-kamboja	Griya Ekspos Kamboja	Bandung	0.5913	0.275	0.4231	0.4298	16	f	2026-11-09 17:50:22.767734+00
1e48a0a3-527c-4814-acaf-fd2c0ddd6c41	griya-ekspos-kamboja	Griya Ekspos Kamboja	Bandung Barat	0.5048	0.2856	0.4038	0.3981	24	f	2026-11-09 17:50:22.767734+00
a078f368-8001-47a6-bd73-d1b7ff755f57	griya-ekspos-kamboja	Griya Ekspos Kamboja	Bekasi	0.4038	0.5183	0.2981	0.4067	22	f	2026-11-09 17:50:22.767734+00
804c0ca4-9bf5-46c2-91f6-b75cb33d38dc	griya-ekspos-kamboja	Griya Ekspos Kamboja	Bogor	0.7356	0.4125	0.3654	0.5045	5	t	2026-11-09 17:50:22.767734+00
50978901-7f77-4a9a-a833-8d5ef0bd1031	griya-ekspos-kamboja	Griya Ekspos Kamboja	Ciamis	0.6635	0.4019	0.4808	0.5154	2	t	2026-11-09 17:50:22.767734+00
a05a4238-dfd1-40ad-adee-9c39b29a1c9b	griya-ekspos-kamboja	Griya Ekspos Kamboja	Cianjur	0.6779	0.3173	0.4423	0.4792	10	f	2026-11-09 17:50:22.767734+00
7354e9cf-c6a7-46fd-b2ac-d7f7b9c71c64	griya-ekspos-kamboja	Griya Ekspos Kamboja	Cirebon	0.4615	0.4971	0.2692	0.4093	21	f	2026-11-09 17:50:22.767734+00
ba486f2c-0620-4561-8f44-5c8938f88d0b	griya-ekspos-kamboja	Griya Ekspos Kamboja	Garut	0.6202	0.2962	0.4615	0.4593	13	f	2026-11-09 17:50:22.767734+00
2971a2cc-43d0-4fc4-a43d-1da99362b494	griya-ekspos-kamboja	Griya Ekspos Kamboja	Indramayu	0.375	0.55	0.25	0.3917	25	f	2026-11-09 17:50:22.767734+00
8b5560e3-275e-4304-b85a-f29c9c9096af	griya-ekspos-kamboja	Griya Ekspos Kamboja	Karawang	0.3894	0.5288	0.2885	0.4022	23	f	2026-11-09 17:50:22.767734+00
2fa8cc15-0d79-4262-a437-75a6e1a87d81	griya-ekspos-kamboja	Griya Ekspos Kamboja	Kota Bandung	0.4183	0.349	0.375	0.3808	27	f	2026-11-09 17:50:22.767734+00
5e760f36-78cc-4033-a495-d9f1ce125af4	griya-ekspos-kamboja	Griya Ekspos Kamboja	Kota Tasikmalaya	0.7212	0.3596	0.5	0.5269	1	t	2026-11-09 17:50:22.767734+00
15db5944-be41-466f-bb9a-949434f527b6	griya-ekspos-kamboja	Griya Ekspos Kamboja	Kota Banjar	0.5625	0.4654	0.4712	0.4997	6	t	2026-11-09 17:50:22.767734+00
740145d0-0081-424c-bfed-bfec5c61799f	griya-ekspos-kamboja	Griya Ekspos Kamboja	Kota Bekasi	0.4471	0.5394	0.3077	0.4314	15	f	2026-11-09 17:50:22.767734+00
e36de406-3562-4aee-9fb9-00c0e03e96c7	griya-ekspos-kamboja	Griya Ekspos Kamboja	Kota Bogor	0.75	0.3913	0.3558	0.499	7	t	2026-11-09 17:50:22.767734+00
1fb4a38c-b2b2-44e3-b275-e6cc60d4d952	griya-ekspos-kamboja	Griya Ekspos Kamboja	Kota Cimahi	0.4327	0.3279	0.3846	0.3817	26	f	2026-11-09 17:50:22.767734+00
c2b1c3af-e217-4bb5-af32-be03963ec9ac	griya-ekspos-kamboja	Griya Ekspos Kamboja	Kota Cirebon	0.4904	0.4865	0.2596	0.4122	19	f	2026-11-09 17:50:22.767734+00
c2170e46-f6d2-4524-9dd0-dd87ac0f3fbd	griya-ekspos-kamboja	Griya Ekspos Kamboja	Kota Depok	0.6346	0.5077	0.3365	0.4929	8	f	2026-11-09 17:50:22.767734+00
b3f06073-7145-4732-8290-b4aca8c76078	griya-ekspos-kamboja	Griya Ekspos Kamboja	Kuningan	0.5769	0.4337	0.3942	0.4683	11	f	2026-11-09 17:50:22.767734+00
7ce2996e-e5f7-48ad-aaca-65d3d2d2bfd1	griya-ekspos-kamboja	Griya Ekspos Kamboja	Sukabumi	0.6923	0.3702	0.4519	0.5048	4	t	2026-11-09 17:50:22.767734+00
97c3b8c8-872d-4729-b5d6-86c94e0a5568	griya-ekspos-kamboja	Griya Ekspos Kamboja	Sumedang	0.5192	0.4231	0.3269	0.4231	17	f	2026-11-09 17:50:22.767734+00
15543a0e-2dcb-479f-b59d-e52ba4bf138f	griya-ekspos-kamboja	Griya Ekspos Kamboja	Tasikmalaya	0.649	0.3385	0.4904	0.4926	9	f	2026-11-09 17:50:22.767734+00
369a291c-3dc2-435d-a10f-3643bc78bc3b	griya-ekspos-kamboja	Griya Ekspos Kamboja	Majalengka	0.5337	0.4548	0.3173	0.4353	14	f	2026-11-09 17:50:22.767734+00
ac6a1d8b-3aa1-4ab7-809b-11771b0c52d8	griya-ekspos-kamboja	Griya Ekspos Kamboja	Pangandaran	0.7067	0.3808	0.4327	0.5067	3	t	2026-11-09 17:50:22.767734+00
78af8466-b629-42fb-8c0d-f427aeadae8c	griya-ekspos-kamboja	Griya Ekspos Kamboja	Purwakarta	0.6058	0.4442	0.3462	0.4654	12	f	2026-11-09 17:50:22.767734+00
10073e7e-39c3-4edf-b289-877090991e70	griya-ekspos-kamboja	Griya Ekspos Kamboja	Subang	0.476	0.476	0.2788	0.4103	20	f	2026-11-09 17:50:22.767734+00
ec651b22-e535-4b63-81a6-4c200fb04503	griya-hening-senja	Griya Hening Senja	Kota Sukabumi	0.4841	0.3346	0.5995	0.4728	17	f	2026-11-09 17:50:22.767734+00
4864a7ab-1d1c-4088-bd05-3ab93f99a16d	griya-hening-senja	Griya Hening Senja	Bandung	0.5224	0.3	0.6135	0.4786	14	f	2026-11-09 17:50:22.767734+00
c0176fb9-18b7-4035-8b05-075f58b7c630	griya-hening-senja	Griya Hening Senja	Bandung Barat	0.4459	0.3115	0.5856	0.4477	21	f	2026-11-09 17:50:22.767734+00
9d400697-f7f4-431c-9e57-a657871cd511	griya-hening-senja	Griya Hening Senja	Bekasi	0.3567	0.5654	0.4322	0.4514	19	f	2026-11-09 17:50:22.767734+00
60a0f082-46ee-41ba-b79a-79d5328e2ea9	griya-hening-senja	Griya Hening Senja	Bogor	0.6498	0.45	0.5298	0.5432	7	t	2026-11-09 17:50:22.767734+00
c56bbacd-e638-4ef3-aea0-42d83001c927	griya-hening-senja	Griya Hening Senja	Ciamis	0.5861	0.4385	0.6971	0.5739	2	t	2026-11-09 17:50:22.767734+00
971fd051-cfe8-4cbe-accc-6c5a104a4933	griya-hening-senja	Griya Hening Senja	Cianjur	0.5988	0.3462	0.6413	0.5288	10	f	2026-11-09 17:50:22.767734+00
ebe617b5-91f0-4cc0-b999-d9a66943823d	griya-hening-senja	Griya Hening Senja	Cirebon	0.4077	0.5423	0.3904	0.4468	22	f	2026-11-09 17:50:22.767734+00
c05ad681-2125-407f-b80a-e31814693ee4	griya-hening-senja	Griya Hening Senja	Garut	0.5478	0.3231	0.6692	0.5134	12	f	2026-11-09 17:50:22.767734+00
95d60258-779d-4b47-802c-183e1f07ab4d	griya-hening-senja	Griya Hening Senja	Indramayu	0.3312	0.6	0.3625	0.4312	27	f	2026-11-09 17:50:22.767734+00
818f3b75-fdc7-40df-9b0e-321e860f9591	griya-hening-senja	Griya Hening Senja	Karawang	0.344	0.5769	0.4183	0.4464	24	f	2026-11-09 17:50:22.767734+00
e48090df-397e-4b9f-b9e1-7c7e3a98f9da	griya-hening-senja	Griya Hening Senja	Kota Bandung	0.3695	0.3808	0.5438	0.4313	26	f	2026-11-09 17:50:22.767734+00
60f618e4-f9c9-4b49-aa1a-e72bc304dc2b	griya-hening-senja	Griya Hening Senja	Kota Tasikmalaya	0.637	0.3923	0.725	0.5848	1	t	2026-11-09 17:50:22.767734+00
2ae1fab1-efa2-4226-b896-8296c730c288	griya-hening-senja	Griya Hening Senja	Kota Banjar	0.4969	0.5077	0.6832	0.5626	3	t	2026-11-09 17:50:22.767734+00
13dc0b3e-5663-4976-912c-bc7d47b4cf78	griya-hening-senja	Griya Hening Senja	Kota Bekasi	0.395	0.5885	0.4462	0.4765	15	f	2026-11-09 17:50:22.767734+00
566ffe00-c955-4a5b-9839-c78cee5b500b	griya-hening-senja	Griya Hening Senja	Kota Bogor	0.6625	0.4269	0.5159	0.5351	8	f	2026-11-09 17:50:22.767734+00
084b7bb4-da2b-48be-8153-8b39bcde0cb1	griya-hening-senja	Griya Hening Senja	Kota Cimahi	0.3822	0.3577	0.5577	0.4325	25	f	2026-11-09 17:50:22.767734+00
b1d496b3-9d36-485a-8cd3-551dd2c899f2	griya-hening-senja	Griya Hening Senja	Kota Cirebon	0.4332	0.5308	0.3764	0.4468	22	f	2026-11-09 17:50:22.767734+00
f36b4cb7-80f8-46d3-b142-3af481247a2b	griya-hening-senja	Griya Hening Senja	Kota Depok	0.5606	0.5538	0.488	0.5341	9	f	2026-11-09 17:50:22.767734+00
138ee3e3-ad84-4ddb-9753-5e0760d702e9	griya-hening-senja	Griya Hening Senja	Kuningan	0.5096	0.4731	0.5716	0.5181	11	f	2026-11-09 17:50:22.767734+00
7118e789-730b-4942-b189-eec80d425eed	griya-hening-senja	Griya Hening Senja	Sukabumi	0.6115	0.4038	0.6553	0.5569	4	t	2026-11-09 17:50:22.767734+00
60b7ed28-c4af-42ed-9d4b-86260c043d86	griya-hening-senja	Griya Hening Senja	Sumedang	0.4587	0.4615	0.474	0.4647	18	f	2026-11-09 17:50:22.767734+00
4cf3c4d1-dabb-441f-b35e-7ea567500f31	griya-hening-senja	Griya Hening Senja	Tasikmalaya	0.5733	0.3692	0.7111	0.5512	6	t	2026-11-09 17:50:22.767734+00
43de757b-0973-4ea0-8ad6-b4d461e4e541	griya-hening-senja	Griya Hening Senja	Majalengka	0.4714	0.4962	0.4601	0.4759	16	f	2026-11-09 17:50:22.767734+00
855992ab-6f27-43a4-a133-d7d79eed1786	griya-hening-senja	Griya Hening Senja	Pangandaran	0.6243	0.4154	0.6274	0.5557	5	t	2026-11-09 17:50:22.767734+00
f82ebec0-dfdc-4a0e-ab6d-3c67c810546a	griya-hening-senja	Griya Hening Senja	Purwakarta	0.5351	0.4846	0.5019	0.5072	13	f	2026-11-09 17:50:22.767734+00
cc0897db-4278-46fb-ba5c-0d4efe7bfd22	griya-hening-senja	Griya Hening Senja	Subang	0.4204	0.5192	0.4043	0.448	20	f	2026-11-09 17:50:22.767734+00
f9f82df5-9155-48bd-b388-15415ddc360b	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Kota Sukabumi	0.5663	0.3207	\N	0.4435	24	f	2026-11-09 17:50:22.767734+00
5bdc936d-f53e-45ea-8590-03735ea8008f	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Bandung	0.6111	0.2875	\N	0.4493	23	f	2026-11-09 17:50:22.767734+00
b3d661b1-5841-4a1b-b35a-f03add3ffdb0	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Bandung Barat	0.5216	0.2986	\N	0.4101	25	f	2026-11-09 17:50:22.767734+00
140cf0fb-1617-45d9-a981-57b0113867e8	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Bekasi	0.4173	0.5418	\N	0.4796	20	f	2026-11-09 17:50:22.767734+00
b28528c2-c499-4de4-b401-1ac651d77c99	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Bogor	0.7601	0.4312	\N	0.5957	1	t	2026-11-09 17:50:22.767734+00
d1b55a62-32af-4cb3-9d9d-7b15fb9aa9ce	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Ciamis	0.6856	0.4202	\N	0.5529	6	t	2026-11-09 17:50:22.767734+00
e665365a-cc8d-439b-89e1-f31418dd94e0	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Cianjur	0.7005	0.3317	\N	0.5161	11	f	2026-11-09 17:50:22.767734+00
745603b7-c7dd-4618-b36e-1d236bd269fe	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Cirebon	0.4769	0.5197	\N	0.4983	16	f	2026-11-09 17:50:22.767734+00
6fdbd335-61fe-4924-b2fb-59f407b1b6c1	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Garut	0.6409	0.3096	\N	0.4752	22	f	2026-11-09 17:50:22.767734+00
a7d48a33-2c60-4e74-b66d-641f956b5fc9	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Indramayu	0.3875	0.575	\N	0.4812	19	f	2026-11-09 17:50:22.767734+00
a27a7ea1-e5c5-49c3-9104-c9c6560a9298	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Karawang	0.4024	0.5529	\N	0.4776	21	f	2026-11-09 17:50:22.767734+00
964b2dee-a907-4685-9791-7f493be8cd86	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Kota Bandung	0.4322	0.3649	\N	0.3986	26	f	2026-11-09 17:50:22.767734+00
2646eab4-45c1-473d-bd2e-5e6da16112cf	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Kota Tasikmalaya	0.7452	0.376	\N	0.5606	5	t	2026-11-09 17:50:22.767734+00
94545e6a-6b15-4dfd-b435-0b78bbd4558f	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Kota Banjar	0.5812	0.4865	\N	0.5339	9	f	2026-11-09 17:50:22.767734+00
f5fc2c8b-0cf0-4f63-adb8-87c914c9e299	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Kota Bekasi	0.462	0.5639	\N	0.513	13	f	2026-11-09 17:50:22.767734+00
a71777c7-1f00-4e24-bbaf-868c392fcb63	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Kota Bogor	0.775	0.4091	\N	0.5921	3	t	2026-11-09 17:50:22.767734+00
0938b367-6ce2-4537-b576-3c0315f49567	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Kota Cimahi	0.4471	0.3428	\N	0.395	27	f	2026-11-09 17:50:22.767734+00
4dfebfba-1810-48dd-8022-17c2cc881ffe	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Kota Cirebon	0.5067	0.5087	\N	0.5077	15	f	2026-11-09 17:50:22.767734+00
13270d1f-3672-446d-b074-41667c28ea2f	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Kota Depok	0.6558	0.5308	\N	0.5933	2	t	2026-11-09 17:50:22.767734+00
49a23b24-f195-4614-86c5-1f9df945073d	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Kuningan	0.5962	0.4534	\N	0.5248	10	f	2026-11-09 17:50:22.767734+00
83319e51-c5ea-42f0-b79e-0a66ddbfd802	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Sukabumi	0.7154	0.387	\N	0.5512	7	t	2026-11-09 17:50:22.767734+00
ea048d89-a776-4115-a388-ac1b644047cf	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Sumedang	0.5365	0.4423	\N	0.4894	18	f	2026-11-09 17:50:22.767734+00
5682cb6d-a32a-4f1a-a3f6-d57981af417b	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Tasikmalaya	0.6707	0.3538	\N	0.5123	14	f	2026-11-09 17:50:22.767734+00
f7b8ad32-7d68-45e8-8bd0-05122ddadff3	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Majalengka	0.5514	0.4755	\N	0.5135	12	f	2026-11-09 17:50:22.767734+00
6476a904-b367-446b-85bc-029bb0504b10	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Pangandaran	0.7303	0.3981	\N	0.5642	4	t	2026-11-09 17:50:22.767734+00
46913270-658c-4d87-b867-56c38b0da2c9	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Purwakarta	0.626	0.4644	\N	0.5452	8	f	2026-11-09 17:50:22.767734+00
83a488c4-d2da-411c-8fa4-bf0c135a69e9	hunian-matcha-flamboyan	Hunian Matcha Flamboyan	Subang	0.4918	0.4976	\N	0.4947	17	f	2026-11-09 17:50:22.767734+00
68465235-c631-45ca-86b4-063ad6fdf4a6	kediaman-lurus-kencana	Kediaman Lurus Kencana	Kota Sukabumi	0.4385	0.3067	\N	0.3726	24	f	2026-11-09 17:50:22.767734+00
4458c66f-84ff-4f2e-a3d7-f6d9f47a56f0	kediaman-lurus-kencana	Kediaman Lurus Kencana	Bandung	0.4731	0.275	\N	0.374	23	f	2026-11-09 17:50:22.767734+00
7e0fe201-f115-40a3-9121-daec968e6462	kediaman-lurus-kencana	Kediaman Lurus Kencana	Bandung Barat	0.4038	0.2856	\N	0.3447	25	f	2026-11-09 17:50:22.767734+00
3368df98-6674-495b-8dcb-2fac946d0d3a	kediaman-lurus-kencana	Kediaman Lurus Kencana	Bekasi	0.3231	0.5183	\N	0.4207	19	f	2026-11-09 17:50:22.767734+00
b15aba7a-43cf-42e0-ab7e-63e0371f87c2	kediaman-lurus-kencana	Kediaman Lurus Kencana	Bogor	0.5885	0.4125	\N	0.5005	2	t	2026-11-09 17:50:22.767734+00
2ba698b0-0d0d-4dcf-87c5-5c479937a0f0	kediaman-lurus-kencana	Kediaman Lurus Kencana	Ciamis	0.5308	0.4019	\N	0.4663	6	t	2026-11-09 17:50:22.767734+00
c6069806-1ba2-4c0e-b6be-269aa2dfaff1	kediaman-lurus-kencana	Kediaman Lurus Kencana	Cianjur	0.5423	0.3173	\N	0.4298	15	f	2026-11-09 17:50:22.767734+00
0f4406cc-a970-4884-a9f7-6ba86c129d95	kediaman-lurus-kencana	Kediaman Lurus Kencana	Cirebon	0.3692	0.4971	\N	0.4332	14	f	2026-11-09 17:50:22.767734+00
47ace435-7ecc-4f34-996c-548d2a608d32	kediaman-lurus-kencana	Kediaman Lurus Kencana	Garut	0.4962	0.2962	\N	0.3962	22	f	2026-11-09 17:50:22.767734+00
6e41ef10-ff42-4774-aca8-a0bfcd55e1d5	kediaman-lurus-kencana	Kediaman Lurus Kencana	Indramayu	0.3	0.55	\N	0.425	18	f	2026-11-09 17:50:22.767734+00
573d0706-4465-48af-a577-dcdf525743a6	kediaman-lurus-kencana	Kediaman Lurus Kencana	Karawang	0.3115	0.5288	\N	0.4202	20	f	2026-11-09 17:50:22.767734+00
da7399f6-6057-4162-aa7d-6e0b8b4cd794	kediaman-lurus-kencana	Kediaman Lurus Kencana	Kota Bandung	0.3346	0.349	\N	0.3418	26	f	2026-11-09 17:50:22.767734+00
27a6bf1e-01ce-4e5c-8a59-ed9e1d14bc25	kediaman-lurus-kencana	Kediaman Lurus Kencana	Kota Tasikmalaya	0.5769	0.3596	\N	0.4683	5	t	2026-11-09 17:50:22.767734+00
66605cd4-ea01-468d-bf60-fb74d98764b8	kediaman-lurus-kencana	Kediaman Lurus Kencana	Kota Banjar	0.45	0.4654	\N	0.4577	9	f	2026-11-09 17:50:22.767734+00
dd763f87-90f0-47dc-9622-27a59adda424	kediaman-lurus-kencana	Kediaman Lurus Kencana	Kota Bekasi	0.3577	0.5394	\N	0.4486	10	f	2026-11-09 17:50:22.767734+00
fc0a0244-49bc-4f29-8975-caa7cc5faf3d	kediaman-lurus-kencana	Kediaman Lurus Kencana	Kota Bogor	0.6	0.3913	\N	0.4957	3	t	2026-11-09 17:50:22.767734+00
f85e46d6-f9ee-4d11-9e0a-d5db1aab126e	kediaman-lurus-kencana	Kediaman Lurus Kencana	Kota Cimahi	0.3462	0.3279	\N	0.337	27	f	2026-11-09 17:50:22.767734+00
4bfc5c5b-d2a9-48a3-b9e9-4adb8c774c67	kediaman-lurus-kencana	Kediaman Lurus Kencana	Kota Cirebon	0.3923	0.4865	\N	0.4394	13	f	2026-11-09 17:50:22.767734+00
70c82057-efb9-4ceb-9362-8b6f5f9ba4de	kediaman-lurus-kencana	Kediaman Lurus Kencana	Kota Depok	0.5077	0.5077	\N	0.5077	1	t	2026-11-09 17:50:22.767734+00
1736a7ce-f81c-4e87-8926-aa685fd59d5c	kediaman-lurus-kencana	Kediaman Lurus Kencana	Kuningan	0.4615	0.4337	\N	0.4476	11	f	2026-11-09 17:50:22.767734+00
26c50271-d023-41ec-ab67-3bce9c9475e8	kediaman-lurus-kencana	Kediaman Lurus Kencana	Sukabumi	0.5538	0.3702	\N	0.462	8	f	2026-11-09 17:50:22.767734+00
028bf83d-b4da-4edc-823d-d20ab88fa36a	kediaman-lurus-kencana	Kediaman Lurus Kencana	Sumedang	0.4154	0.4231	\N	0.4192	21	f	2026-11-09 17:50:22.767734+00
a900f0e7-a801-40ff-add4-538da426f445	kediaman-lurus-kencana	Kediaman Lurus Kencana	Tasikmalaya	0.5192	0.3385	\N	0.4288	16	f	2026-11-09 17:50:22.767734+00
dd783805-e5f0-4dd8-9a0e-45b78fa5458e	kediaman-lurus-kencana	Kediaman Lurus Kencana	Majalengka	0.4269	0.4548	\N	0.4409	12	f	2026-11-09 17:50:22.767734+00
f3cbf663-a1f0-446d-bc8f-2d1e2a94e285	kediaman-lurus-kencana	Kediaman Lurus Kencana	Pangandaran	0.5654	0.3808	\N	0.4731	4	t	2026-11-09 17:50:22.767734+00
df515845-eb4c-4199-bec6-cfc79d171957	kediaman-lurus-kencana	Kediaman Lurus Kencana	Purwakarta	0.4846	0.4442	\N	0.4644	7	t	2026-11-09 17:50:22.767734+00
cdd3fef3-ecaa-4f34-bfd8-38ebe2ed2b0b	kediaman-lurus-kencana	Kediaman Lurus Kencana	Subang	0.3808	0.476	\N	0.4284	17	f	2026-11-09 17:50:22.767734+00
c557264c-bce7-4dad-98a3-b378ae491dfe	rumah-saung-flamboyan	Rumah Saung Flamboyan	Kota Sukabumi	\N	0.3067	\N	0.3067	24	f	2026-11-09 17:50:22.767734+00
d41cd81d-ea15-4ada-959e-c616d86e42bf	rumah-saung-flamboyan	Rumah Saung Flamboyan	Bandung	\N	0.275	\N	0.275	27	f	2026-11-09 17:50:22.767734+00
cce745d0-ebf7-4739-a924-23764c045681	rumah-saung-flamboyan	Rumah Saung Flamboyan	Bandung Barat	\N	0.2856	\N	0.2856	26	f	2026-11-09 17:50:22.767734+00
02c5e0f1-4406-48bd-8dd8-89ae20c438b5	rumah-saung-flamboyan	Rumah Saung Flamboyan	Bekasi	\N	0.5183	\N	0.5183	4	t	2026-11-09 17:50:22.767734+00
23a21c6c-5716-43c4-b97c-113063b8084f	rumah-saung-flamboyan	Rumah Saung Flamboyan	Bogor	\N	0.4125	\N	0.4125	14	f	2026-11-09 17:50:22.767734+00
e57d062c-893e-44d0-9561-69a44103b7bb	rumah-saung-flamboyan	Rumah Saung Flamboyan	Ciamis	\N	0.4019	\N	0.4019	15	f	2026-11-09 17:50:22.767734+00
ad7c61f3-e2d5-452e-8dcb-365db9bcca20	rumah-saung-flamboyan	Rumah Saung Flamboyan	Cianjur	\N	0.3173	\N	0.3173	23	f	2026-11-09 17:50:22.767734+00
8b17b3aa-f752-4b0f-842b-5343cba414d2	rumah-saung-flamboyan	Rumah Saung Flamboyan	Cirebon	\N	0.4971	\N	0.4971	6	t	2026-11-09 17:50:22.767734+00
006e6476-7ab3-46db-ab23-3ea06b35ddbb	rumah-saung-flamboyan	Rumah Saung Flamboyan	Garut	\N	0.2962	\N	0.2962	25	f	2026-11-09 17:50:22.767734+00
2cbd3e14-f1d3-4adf-a838-f6fb1c9a1db4	rumah-saung-flamboyan	Rumah Saung Flamboyan	Indramayu	\N	0.55	\N	0.55	1	t	2026-11-09 17:50:22.767734+00
d06156f0-26b2-422c-9be7-9c9d21d127b0	rumah-saung-flamboyan	Rumah Saung Flamboyan	Karawang	\N	0.5288	\N	0.5288	3	t	2026-11-09 17:50:22.767734+00
5bd9060e-b4d8-49a2-8e31-b3e3754471a5	rumah-saung-flamboyan	Rumah Saung Flamboyan	Kota Bandung	\N	0.349	\N	0.349	20	f	2026-11-09 17:50:22.767734+00
228fd3e3-1635-42b0-bb16-d3e2cdd40850	rumah-saung-flamboyan	Rumah Saung Flamboyan	Kota Tasikmalaya	\N	0.3596	\N	0.3596	19	f	2026-11-09 17:50:22.767734+00
97887540-d900-4c1e-815d-1b85804b1356	rumah-saung-flamboyan	Rumah Saung Flamboyan	Kota Banjar	\N	0.4654	\N	0.4654	9	f	2026-11-09 17:50:22.767734+00
5d7a2438-b375-4deb-ab24-54852fd85a0f	rumah-saung-flamboyan	Rumah Saung Flamboyan	Kota Bekasi	\N	0.5394	\N	0.5394	2	t	2026-11-09 17:50:22.767734+00
a8f89676-624b-4786-b436-cbebe3cb3fc0	rumah-saung-flamboyan	Rumah Saung Flamboyan	Kota Bogor	\N	0.3913	\N	0.3913	16	f	2026-11-09 17:50:22.767734+00
409f6f1d-e509-45f5-8f23-e8033b712505	rumah-saung-flamboyan	Rumah Saung Flamboyan	Kota Cimahi	\N	0.3279	\N	0.3279	22	f	2026-11-09 17:50:22.767734+00
229a2481-aa8a-4916-b805-4b64e4309ebd	rumah-saung-flamboyan	Rumah Saung Flamboyan	Kota Cirebon	\N	0.4865	\N	0.4865	7	t	2026-11-09 17:50:22.767734+00
6ef1a09e-a497-4b0d-9dad-9e634f4fdd64	rumah-saung-flamboyan	Rumah Saung Flamboyan	Kota Depok	\N	0.5077	\N	0.5077	5	t	2026-11-09 17:50:22.767734+00
f90baf92-50c2-4a70-a52c-05f9a730a738	rumah-saung-flamboyan	Rumah Saung Flamboyan	Kuningan	\N	0.4337	\N	0.4337	12	f	2026-11-09 17:50:22.767734+00
8898bf2e-1240-4f87-86e5-21641ad05cd3	rumah-saung-flamboyan	Rumah Saung Flamboyan	Sukabumi	\N	0.3702	\N	0.3702	18	f	2026-11-09 17:50:22.767734+00
1ede8f15-c52b-4fac-a1ac-efb0a756d758	rumah-saung-flamboyan	Rumah Saung Flamboyan	Sumedang	\N	0.4231	\N	0.4231	13	f	2026-11-09 17:50:22.767734+00
84eb08fe-d4b4-4ce6-8ad4-638b02f843a5	rumah-saung-flamboyan	Rumah Saung Flamboyan	Tasikmalaya	\N	0.3385	\N	0.3385	21	f	2026-11-09 17:50:22.767734+00
29351625-cde5-44c2-a864-9043668aae73	rumah-saung-flamboyan	Rumah Saung Flamboyan	Majalengka	\N	0.4548	\N	0.4548	10	f	2026-11-09 17:50:22.767734+00
6ab31c8f-5d28-4168-8326-a26ea3096989	rumah-saung-flamboyan	Rumah Saung Flamboyan	Pangandaran	\N	0.3808	\N	0.3808	17	f	2026-11-09 17:50:22.767734+00
c754f2e8-b930-4a98-93bd-1d9401ac2a89	rumah-saung-flamboyan	Rumah Saung Flamboyan	Purwakarta	\N	0.4442	\N	0.4442	11	f	2026-11-09 17:50:22.767734+00
4a4c6d92-fb4f-48ff-a467-337f5bfb4908	rumah-saung-flamboyan	Rumah Saung Flamboyan	Subang	\N	0.476	\N	0.476	8	f	2026-11-09 17:50:22.767734+00
bb2ddceb-8e58-4252-8c4e-a9e86dc6df6f	hunian-presisi-anggrek	Hunian Presisi Anggrek	Kota Sukabumi	\N	0.3904	\N	0.3904	24	f	2026-11-09 17:50:22.767734+00
1bdb1b33-35c3-4733-82d1-a1b06a640784	hunian-presisi-anggrek	Hunian Presisi Anggrek	Bandung	\N	0.35	\N	0.35	27	f	2026-11-09 17:50:22.767734+00
a864c027-4f87-4b58-91e2-8a8174d3db90	hunian-presisi-anggrek	Hunian Presisi Anggrek	Bandung Barat	\N	0.3635	\N	0.3635	26	f	2026-11-09 17:50:22.767734+00
668b0974-7d75-4158-9ee1-4a3d3b9b96c6	hunian-presisi-anggrek	Hunian Presisi Anggrek	Bekasi	\N	0.6596	\N	0.6596	4	t	2026-11-09 17:50:22.767734+00
8cbd6ee2-a34c-4ee1-a035-157af3de5aa1	hunian-presisi-anggrek	Hunian Presisi Anggrek	Bogor	\N	0.525	\N	0.525	14	f	2026-11-09 17:50:22.767734+00
93e6c520-b9f0-4d8a-9886-27b00284d9dc	hunian-presisi-anggrek	Hunian Presisi Anggrek	Ciamis	\N	0.5115	\N	0.5115	15	f	2026-11-09 17:50:22.767734+00
ef93f78d-d95c-4de1-93ac-fe84284796ff	hunian-presisi-anggrek	Hunian Presisi Anggrek	Cianjur	\N	0.4038	\N	0.4038	23	f	2026-11-09 17:50:22.767734+00
ce732cab-b906-4b2f-a19a-ac9008940a9b	hunian-presisi-anggrek	Hunian Presisi Anggrek	Cirebon	\N	0.6327	\N	0.6327	6	t	2026-11-09 17:50:22.767734+00
47c4696d-8c8c-43a7-bcd3-804162019576	hunian-presisi-anggrek	Hunian Presisi Anggrek	Garut	\N	0.3769	\N	0.3769	25	f	2026-11-09 17:50:22.767734+00
810647c2-9315-4010-a85c-8c175d16dfa0	hunian-presisi-anggrek	Hunian Presisi Anggrek	Indramayu	\N	0.7	\N	0.7	1	t	2026-11-09 17:50:22.767734+00
21fedcba-b2b3-4eaa-b95e-3d08eddfb2b0	hunian-presisi-anggrek	Hunian Presisi Anggrek	Karawang	\N	0.6731	\N	0.6731	3	t	2026-11-09 17:50:22.767734+00
3a19b6eb-a72a-40a2-801e-36802d337441	hunian-presisi-anggrek	Hunian Presisi Anggrek	Kota Bandung	\N	0.4442	\N	0.4442	20	f	2026-11-09 17:50:22.767734+00
ec280ae1-ae40-4388-bf07-a456ca98c8e4	hunian-presisi-anggrek	Hunian Presisi Anggrek	Kota Tasikmalaya	\N	0.4577	\N	0.4577	19	f	2026-11-09 17:50:22.767734+00
0a15f993-a09c-4b05-8ae9-91c5f03c1c78	hunian-presisi-anggrek	Hunian Presisi Anggrek	Kota Banjar	\N	0.5923	\N	0.5923	9	f	2026-11-09 17:50:22.767734+00
ae39bc64-46a7-4bf7-9299-3ffb0784330b	hunian-presisi-anggrek	Hunian Presisi Anggrek	Kota Bekasi	\N	0.6865	\N	0.6865	2	t	2026-11-09 17:50:22.767734+00
35e3af2b-d1b9-4918-8070-8e59cf6fcbce	hunian-presisi-anggrek	Hunian Presisi Anggrek	Kota Bogor	\N	0.4981	\N	0.4981	16	f	2026-11-09 17:50:22.767734+00
e1fa0bd5-3f49-4b44-abc3-f94346887b09	hunian-presisi-anggrek	Hunian Presisi Anggrek	Kota Cimahi	\N	0.4173	\N	0.4173	22	f	2026-11-09 17:50:22.767734+00
a580d380-4210-425c-929a-fd8b859b0e94	hunian-presisi-anggrek	Hunian Presisi Anggrek	Kota Cirebon	\N	0.6192	\N	0.6192	7	t	2026-11-09 17:50:22.767734+00
4d6f13e8-d0d7-4d07-bccb-fae1675eaed6	hunian-presisi-anggrek	Hunian Presisi Anggrek	Kota Depok	\N	0.6462	\N	0.6462	5	t	2026-11-09 17:50:22.767734+00
f794f15b-a5bb-4cca-be6b-6be28e87ef13	hunian-presisi-anggrek	Hunian Presisi Anggrek	Kuningan	\N	0.5519	\N	0.5519	12	f	2026-11-09 17:50:22.767734+00
b077ec74-7d22-4326-b9dc-edefb3cbfef5	hunian-presisi-anggrek	Hunian Presisi Anggrek	Sukabumi	\N	0.4712	\N	0.4712	18	f	2026-11-09 17:50:22.767734+00
383565b0-83e9-4453-af2b-f749103badb3	hunian-presisi-anggrek	Hunian Presisi Anggrek	Sumedang	\N	0.5385	\N	0.5385	13	f	2026-11-09 17:50:22.767734+00
05f4359f-ade1-42e8-8dab-4280e01aa95b	hunian-presisi-anggrek	Hunian Presisi Anggrek	Tasikmalaya	\N	0.4308	\N	0.4308	21	f	2026-11-09 17:50:22.767734+00
b29ea8b3-aa8d-4d1a-a63f-95c1efc151e8	hunian-presisi-anggrek	Hunian Presisi Anggrek	Majalengka	\N	0.5788	\N	0.5788	10	f	2026-11-09 17:50:22.767734+00
5588e2ac-fb24-4f74-acd2-a7739da7f9d9	hunian-presisi-anggrek	Hunian Presisi Anggrek	Pangandaran	\N	0.4846	\N	0.4846	17	f	2026-11-09 17:50:22.767734+00
901f9e94-1f68-418b-927c-878e385230ec	hunian-presisi-anggrek	Hunian Presisi Anggrek	Purwakarta	\N	0.5654	\N	0.5654	11	f	2026-11-09 17:50:22.767734+00
06220e34-7342-498a-b9a2-e62777dfa0df	hunian-presisi-anggrek	Hunian Presisi Anggrek	Subang	\N	0.6058	\N	0.6058	8	f	2026-11-09 17:50:22.767734+00
89366f37-5d11-4888-b8da-d5e80c038e62	hunian-nusantara-senja	Hunian Nusantara Senja	Kota Sukabumi	\N	0.3067	\N	0.3067	24	f	2026-11-09 17:50:22.767734+00
36782d2a-52fa-483d-98f9-0d43be4ba006	hunian-nusantara-senja	Hunian Nusantara Senja	Bandung	\N	0.275	\N	0.275	27	f	2026-11-09 17:50:22.767734+00
7d028443-ce9b-4393-854f-445ce90a93ed	hunian-nusantara-senja	Hunian Nusantara Senja	Bandung Barat	\N	0.2856	\N	0.2856	26	f	2026-11-09 17:50:22.767734+00
2b71a407-2525-43f9-a93a-c83b76882e2b	hunian-nusantara-senja	Hunian Nusantara Senja	Bekasi	\N	0.5183	\N	0.5183	4	t	2026-11-09 17:50:22.767734+00
621b50f2-05b1-4111-b8fb-2837431b45f4	hunian-nusantara-senja	Hunian Nusantara Senja	Bogor	\N	0.4125	\N	0.4125	14	f	2026-11-09 17:50:22.767734+00
a0e3bed2-0596-4ae6-9736-47a2ff18b447	hunian-nusantara-senja	Hunian Nusantara Senja	Ciamis	\N	0.4019	\N	0.4019	15	f	2026-11-09 17:50:22.767734+00
39358afd-fddc-4500-9cd4-94b7787143bc	hunian-nusantara-senja	Hunian Nusantara Senja	Cianjur	\N	0.3173	\N	0.3173	23	f	2026-11-09 17:50:22.767734+00
f6ff751e-abad-4193-b31e-92e828ef4d5c	hunian-nusantara-senja	Hunian Nusantara Senja	Cirebon	\N	0.4971	\N	0.4971	6	t	2026-11-09 17:50:22.767734+00
abefc613-29e9-4817-a109-ca4222c44552	hunian-nusantara-senja	Hunian Nusantara Senja	Garut	\N	0.2962	\N	0.2962	25	f	2026-11-09 17:50:22.767734+00
64a4c9b1-9545-4cb2-8825-9ad5cd9ac7ea	hunian-nusantara-senja	Hunian Nusantara Senja	Indramayu	\N	0.55	\N	0.55	1	t	2026-11-09 17:50:22.767734+00
2d87f089-2c67-4d9b-a39c-92d8fe5770e9	hunian-nusantara-senja	Hunian Nusantara Senja	Karawang	\N	0.5288	\N	0.5288	3	t	2026-11-09 17:50:22.767734+00
8139e168-894d-46b9-95b7-7a6176a85c37	hunian-nusantara-senja	Hunian Nusantara Senja	Kota Bandung	\N	0.349	\N	0.349	20	f	2026-11-09 17:50:22.767734+00
b3ac36bb-9484-488d-b938-64d98a3303ea	hunian-nusantara-senja	Hunian Nusantara Senja	Kota Tasikmalaya	\N	0.3596	\N	0.3596	19	f	2026-11-09 17:50:22.767734+00
722df9fc-d754-4443-ba3a-c5ba75fe2da5	hunian-nusantara-senja	Hunian Nusantara Senja	Kota Banjar	\N	0.4654	\N	0.4654	9	f	2026-11-09 17:50:22.767734+00
36f26ffa-646f-4341-bd53-1366d3322e17	hunian-nusantara-senja	Hunian Nusantara Senja	Kota Bekasi	\N	0.5394	\N	0.5394	2	t	2026-11-09 17:50:22.767734+00
444bb2dd-2e31-49cb-b119-98a45772f39f	hunian-nusantara-senja	Hunian Nusantara Senja	Kota Bogor	\N	0.3913	\N	0.3913	16	f	2026-11-09 17:50:22.767734+00
5ed00ff9-978e-41b3-8978-05a35a75a050	hunian-nusantara-senja	Hunian Nusantara Senja	Kota Cimahi	\N	0.3279	\N	0.3279	22	f	2026-11-09 17:50:22.767734+00
a1dd4af5-35f6-4f8f-bd7b-e69f50cc7dcd	hunian-nusantara-senja	Hunian Nusantara Senja	Kota Cirebon	\N	0.4865	\N	0.4865	7	t	2026-11-09 17:50:22.767734+00
af8e8d66-4f65-4c35-9394-6e467b96b243	hunian-nusantara-senja	Hunian Nusantara Senja	Kota Depok	\N	0.5077	\N	0.5077	5	t	2026-11-09 17:50:22.767734+00
13c1b49f-b5ba-4ff1-883b-3e0959afa085	hunian-nusantara-senja	Hunian Nusantara Senja	Kuningan	\N	0.4337	\N	0.4337	12	f	2026-11-09 17:50:22.767734+00
2f5da0f3-e543-446f-8dd9-a36640f743ae	hunian-nusantara-senja	Hunian Nusantara Senja	Sukabumi	\N	0.3702	\N	0.3702	18	f	2026-11-09 17:50:22.767734+00
f4576033-627e-455a-a354-f388bf07faf7	hunian-nusantara-senja	Hunian Nusantara Senja	Sumedang	\N	0.4231	\N	0.4231	13	f	2026-11-09 17:50:22.767734+00
6612cd67-45f9-4091-bca8-495595f1847a	hunian-nusantara-senja	Hunian Nusantara Senja	Tasikmalaya	\N	0.3385	\N	0.3385	21	f	2026-11-09 17:50:22.767734+00
bffd3cc0-49ca-4516-8b9c-d0bc82f4dd55	hunian-nusantara-senja	Hunian Nusantara Senja	Majalengka	\N	0.4548	\N	0.4548	10	f	2026-11-09 17:50:22.767734+00
d4692848-ef24-4f34-bcff-f42027959db0	hunian-nusantara-senja	Hunian Nusantara Senja	Pangandaran	\N	0.3808	\N	0.3808	17	f	2026-11-09 17:50:22.767734+00
601a87e6-315b-4ca4-a17f-14a8edbd33e2	hunian-nusantara-senja	Hunian Nusantara Senja	Purwakarta	\N	0.4442	\N	0.4442	11	f	2026-11-09 17:50:22.767734+00
010e5e83-2fad-4e8f-997a-51a97043b82e	hunian-nusantara-senja	Hunian Nusantara Senja	Subang	\N	0.476	\N	0.476	8	f	2026-11-09 17:50:22.767734+00
57dd2215-45e1-474f-b129-1698f6f9355f	rumah-hygge-pelangi	Rumah Hygge Pelangi	Kota Sukabumi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
14a10ce7-248a-44c1-8b15-75650225a015	rumah-hygge-pelangi	Rumah Hygge Pelangi	Bandung	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
c27890e1-2798-4292-b233-c3a0939c1c92	rumah-hygge-pelangi	Rumah Hygge Pelangi	Bandung Barat	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
271977cc-cdc7-4ad5-a390-022e68a00df1	rumah-hygge-pelangi	Rumah Hygge Pelangi	Bekasi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
6d1ba6fa-da25-4d07-b270-fb78b0c81925	rumah-hygge-pelangi	Rumah Hygge Pelangi	Bogor	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
3691cdfa-09ae-4780-b0c3-7ec191680d9d	rumah-hygge-pelangi	Rumah Hygge Pelangi	Ciamis	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
92ecec4c-0c1e-45cc-834b-79a071ac9c0c	rumah-hygge-pelangi	Rumah Hygge Pelangi	Cianjur	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
f0676f95-c991-4adf-a766-0785e3d7df61	rumah-hygge-pelangi	Rumah Hygge Pelangi	Cirebon	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
9e02f342-8a9f-4c14-adc3-14ff11c4bc69	rumah-hygge-pelangi	Rumah Hygge Pelangi	Garut	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
a452f367-4030-4b54-8e6d-ab79372f7d9b	rumah-hygge-pelangi	Rumah Hygge Pelangi	Indramayu	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
a58e3bf9-aa01-4e43-bd5e-c24d87664552	rumah-hygge-pelangi	Rumah Hygge Pelangi	Karawang	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
dbc1bac9-a395-4b11-a22b-9cbd672b90b2	rumah-hygge-pelangi	Rumah Hygge Pelangi	Kota Bandung	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
2275086c-2227-4d41-96bf-017f9f1f3785	rumah-hygge-pelangi	Rumah Hygge Pelangi	Kota Tasikmalaya	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
7dac812f-760a-4e8b-b8b2-e22c8bdeb16f	rumah-hygge-pelangi	Rumah Hygge Pelangi	Kota Banjar	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
5c8565c7-f91a-43ab-8416-30184af16cad	rumah-hygge-pelangi	Rumah Hygge Pelangi	Kota Bekasi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
e4128640-ea76-4afa-b3d6-e46a4ff793c1	rumah-hygge-pelangi	Rumah Hygge Pelangi	Kota Bogor	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
601864f7-3442-420d-9dac-007e7725db67	rumah-hygge-pelangi	Rumah Hygge Pelangi	Kota Cimahi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
f6c31b38-81d0-4a95-873b-49a4ed6c32f6	rumah-hygge-pelangi	Rumah Hygge Pelangi	Kota Cirebon	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
b2ffc073-52f2-4ca0-b842-ed5a8d4e1409	rumah-hygge-pelangi	Rumah Hygge Pelangi	Kota Depok	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
34ae60a2-76be-4c74-8cc7-a4eb957ae83d	rumah-hygge-pelangi	Rumah Hygge Pelangi	Kuningan	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
8fdbb10e-ba74-4eb8-9e39-916bd81d85b7	rumah-hygge-pelangi	Rumah Hygge Pelangi	Sukabumi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
fd4186d6-391a-4242-b7b9-b7f7e1b7ffb4	rumah-hygge-pelangi	Rumah Hygge Pelangi	Sumedang	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
f2bd4523-d80c-471c-abf7-7438bbdcc850	rumah-hygge-pelangi	Rumah Hygge Pelangi	Tasikmalaya	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
c38f2ca0-2084-4ce1-af49-828cd9e5cca0	rumah-hygge-pelangi	Rumah Hygge Pelangi	Majalengka	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
2dd0744a-c28b-4c61-8fa8-e2e219f42936	rumah-hygge-pelangi	Rumah Hygge Pelangi	Pangandaran	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
d1bf15af-231d-4b77-ac9f-91a627df9278	rumah-hygge-pelangi	Rumah Hygge Pelangi	Purwakarta	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
45d8b4e8-f3bc-4190-88f1-3a1e7b8e4e66	rumah-hygge-pelangi	Rumah Hygge Pelangi	Subang	\N	\N	\N	\N	\N	f	2026-11-09 17:50:22.767734+00
0916b292-6978-4246-a55d-6448b24147f0	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Kota Sukabumi	\N	0.474	0.3721	0.4231	25	f	2026-11-09 17:50:22.767734+00
902d6ab5-593f-419e-9c0e-9d3ea159ea22	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Bandung	\N	0.425	0.3808	0.4029	26	f	2026-11-09 17:50:22.767734+00
0aaf841a-95d3-45c8-9174-e6cc05344d4b	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Bandung Barat	\N	0.4413	0.3635	0.4024	27	f	2026-11-09 17:50:22.767734+00
a58fa41f-a90a-4160-9580-d7a279f11a49	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Bekasi	\N	0.801	0.2683	0.5346	6	t	2026-11-09 17:50:22.767734+00
a027861d-062c-4954-87a7-a3bb27afaf65	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Bogor	\N	0.6375	0.3288	0.4832	17	f	2026-11-09 17:50:22.767734+00
aae4652f-1fda-4b20-8a09-d9ff8f75ad5b	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Ciamis	\N	0.6212	0.4327	0.5269	7	t	2026-11-09 17:50:22.767734+00
340ab6bf-d585-4d06-9858-9e266cb9253e	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Cianjur	\N	0.4904	0.3981	0.4442	21	f	2026-11-09 17:50:22.767734+00
46207262-c127-4f06-b60b-2ccaf9671c8c	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Cirebon	\N	0.7683	0.2423	0.5053	9	f	2026-11-09 17:50:22.767734+00
d9bf7eb8-60c2-445c-bfea-8a26aa5bd3a7	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Garut	\N	0.4577	0.4154	0.4365	23	f	2026-11-09 17:50:22.767734+00
2e5867ff-b553-4db8-a09a-87a4242b7402	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Indramayu	\N	0.85	0.225	0.5375	5	t	2026-11-09 17:50:22.767734+00
bc674e3b-0ce8-4283-9d09-c7d89d3b26f3	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Karawang	\N	0.8173	0.2596	0.5385	4	t	2026-11-09 17:50:22.767734+00
00cddfa2-8982-4a44-9cb4-8923d01b70b4	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Kota Bandung	\N	0.5394	0.3375	0.4385	22	f	2026-11-09 17:50:22.767734+00
f62cb0c0-6e42-495a-b42d-7de23cb8bf3e	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Kota Tasikmalaya	\N	0.5558	0.45	0.5029	10	f	2026-11-09 17:50:22.767734+00
f783012c-ae7f-4e6c-b72a-0a2bff67b086	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Kota Banjar	\N	0.7192	0.424	0.5716	1	t	2026-11-09 17:50:22.767734+00
93e17bec-ced2-4cb6-af45-844654d72ec5	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Kota Bekasi	\N	0.8337	0.2769	0.5553	2	t	2026-11-09 17:50:22.767734+00
c2c4ef46-d658-4b4c-baa8-dfa176c5b5a2	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Kota Bogor	\N	0.6048	0.3202	0.4625	20	f	2026-11-09 17:50:22.767734+00
31de26bd-77d4-4071-a322-69a85557f984	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Kota Cimahi	\N	0.5067	0.3462	0.4264	24	f	2026-11-09 17:50:22.767734+00
c8489c00-206a-4d77-80f5-7574ef00eb29	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Kota Cirebon	\N	0.7519	0.2337	0.4928	14	f	2026-11-09 17:50:22.767734+00
7af2dbaf-6005-4713-8be7-5bbd6b2026a6	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Kota Depok	\N	0.7846	0.3029	0.5438	3	t	2026-11-09 17:50:22.767734+00
c5fe61c6-c081-40a2-a302-fb509510b5f9	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Kuningan	\N	0.6702	0.3548	0.5125	8	f	2026-11-09 17:50:22.767734+00
75999c29-def4-4b52-a5e3-51b50834768b	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Sukabumi	\N	0.5721	0.4067	0.4894	15	f	2026-11-09 17:50:22.767734+00
8f45f4a1-8979-45d8-8444-5f9627e184da	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Sumedang	\N	0.6538	0.2942	0.474	19	f	2026-11-09 17:50:22.767734+00
0c653dc0-415a-4f85-9f12-b32125ffb77a	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Tasikmalaya	\N	0.5231	0.4413	0.4822	18	f	2026-11-09 17:50:22.767734+00
11a50a9c-f997-4e57-a580-f214dc82c9c1	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Majalengka	\N	0.7029	0.2856	0.4942	12	f	2026-11-09 17:50:22.767734+00
b6fee12a-f719-4929-be37-52f554277aa4	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Pangandaran	\N	0.5885	0.3894	0.4889	16	f	2026-11-09 17:50:22.767734+00
22c10671-43df-42c1-88df-5c1df2ebbc6e	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Purwakarta	\N	0.6865	0.3115	0.499	11	f	2026-11-09 17:50:22.767734+00
05e4331e-ffe5-4472-81fa-07d68173efa0	kediaman-polos-flamboyan	Kediaman Polos Flamboyan	Subang	\N	0.7356	0.251	0.4933	13	f	2026-11-09 17:50:22.767734+00
60af1450-bc96-4241-bf27-2ec7b5f93e39	griya-polos-cempaka	Griya Polos Cempaka	Kota Sukabumi	0.5115	0.251	0.3721	0.3782	17	f	2026-11-09 17:50:22.767734+00
54aa359a-7ce9-4c63-8d07-9d64f9e790db	griya-polos-cempaka	Griya Polos Cempaka	Bandung	0.5519	0.225	0.3808	0.3859	14	f	2026-11-09 17:50:22.767734+00
4bd3f207-4f5f-4c5a-b450-edfd58434232	griya-polos-cempaka	Griya Polos Cempaka	Bandung Barat	0.4712	0.2337	0.3635	0.3561	23	f	2026-11-09 17:50:22.767734+00
17767156-e1f7-4a9c-8d94-fc88b66f6faf	griya-polos-cempaka	Griya Polos Cempaka	Bekasi	0.3769	0.424	0.2683	0.3564	22	f	2026-11-09 17:50:22.767734+00
0fddcce4-2422-4053-bad5-567ec661213f	griya-polos-cempaka	Griya Polos Cempaka	Bogor	0.6865	0.3375	0.3288	0.451	5	t	2026-11-09 17:50:22.767734+00
8300e8e8-d6f2-4208-a63b-aced452403a4	griya-polos-cempaka	Griya Polos Cempaka	Ciamis	0.6192	0.3288	0.4327	0.4603	2	t	2026-11-09 17:50:22.767734+00
32671871-6a5c-414a-9ee9-561d7285cb07	griya-polos-cempaka	Griya Polos Cempaka	Cianjur	0.6327	0.2596	0.3981	0.4301	10	f	2026-11-09 17:50:22.767734+00
43927807-7301-4209-9b26-45a92094fee1	griya-polos-cempaka	Griya Polos Cempaka	Cirebon	0.4308	0.4067	0.2423	0.3599	21	f	2026-11-09 17:50:22.767734+00
f39d40d9-f07f-4b35-b1dd-03925596ddbd	griya-polos-cempaka	Griya Polos Cempaka	Garut	0.5788	0.2423	0.4154	0.4122	13	f	2026-11-09 17:50:22.767734+00
b4cfc3c1-2299-4873-b361-a13a552aeb5e	griya-polos-cempaka	Griya Polos Cempaka	Indramayu	0.35	0.45	0.225	0.3417	25	f	2026-11-09 17:50:22.767734+00
95d4666d-dfb8-4e9f-b1a0-c50aedc13429	griya-polos-cempaka	Griya Polos Cempaka	Karawang	0.3635	0.4327	0.2596	0.3519	24	f	2026-11-09 17:50:22.767734+00
0bb8ee8f-85c8-4ec8-a429-c8e8d63e4e88	griya-polos-cempaka	Griya Polos Cempaka	Kota Bandung	0.3904	0.2856	0.3375	0.3378	27	f	2026-11-09 17:50:22.767734+00
8fe098d2-cdfe-41c8-a10a-4bf18f0f7f74	griya-polos-cempaka	Griya Polos Cempaka	Kota Tasikmalaya	0.6731	0.2942	0.45	0.4724	1	t	2026-11-09 17:50:22.767734+00
fd67bd60-380e-4fb8-a065-6c28a280ec6e	griya-polos-cempaka	Griya Polos Cempaka	Kota Banjar	0.525	0.3808	0.424	0.4433	7	t	2026-11-09 17:50:22.767734+00
f51c40c6-5187-4bc2-b48e-9db34c600aa2	griya-polos-cempaka	Griya Polos Cempaka	Kota Bekasi	0.4173	0.4413	0.2769	0.3785	16	f	2026-11-09 17:50:22.767734+00
3ee363cd-9264-4efb-b2e8-38cee579a3b8	griya-polos-cempaka	Griya Polos Cempaka	Kota Bogor	0.7	0.3202	0.3202	0.4468	6	t	2026-11-09 17:50:22.767734+00
012d3d5f-7ae2-4c39-a742-f47923e11abf	griya-polos-cempaka	Griya Polos Cempaka	Kota Cimahi	0.4038	0.2683	0.3462	0.3394	26	f	2026-11-09 17:50:22.767734+00
c5a48050-b6fc-4747-9e00-5be5ad03d4d2	griya-polos-cempaka	Griya Polos Cempaka	Kota Cirebon	0.4577	0.3981	0.2337	0.3631	19	f	2026-11-09 17:50:22.767734+00
33dfa9b1-1c1a-49fc-a189-c0154c910e9b	griya-polos-cempaka	Griya Polos Cempaka	Kota Depok	0.5923	0.4154	0.3029	0.4369	9	f	2026-11-09 17:50:22.767734+00
d4871c2d-c723-4053-a662-ab76f2b9c37d	griya-polos-cempaka	Griya Polos Cempaka	Kuningan	0.5385	0.3548	0.3548	0.416	11	f	2026-11-09 17:50:22.767734+00
6b5766a6-f3c3-41df-a2e9-6affb43ab628	griya-polos-cempaka	Griya Polos Cempaka	Sukabumi	0.6462	0.3029	0.4067	0.4519	4	t	2026-11-09 17:50:22.767734+00
c9ce492d-bba1-4925-8817-1c51fca00893	griya-polos-cempaka	Griya Polos Cempaka	Sumedang	0.4846	0.3462	0.2942	0.375	18	f	2026-11-09 17:50:22.767734+00
016b6058-5035-4430-a5f0-e7c113d0f161	griya-polos-cempaka	Griya Polos Cempaka	Tasikmalaya	0.6058	0.2769	0.4413	0.4413	8	f	2026-11-09 17:50:22.767734+00
1670a677-98fe-4936-9934-92769b51a0d2	griya-polos-cempaka	Griya Polos Cempaka	Majalengka	0.4981	0.3721	0.2856	0.3853	15	f	2026-11-09 17:50:22.767734+00
1dfb5cb5-1832-446b-adfd-2748334920c2	griya-polos-cempaka	Griya Polos Cempaka	Pangandaran	0.6596	0.3115	0.3894	0.4535	3	t	2026-11-09 17:50:22.767734+00
b490f154-bf66-4397-acb4-8a171f7d5bc5	griya-polos-cempaka	Griya Polos Cempaka	Purwakarta	0.5654	0.3635	0.3115	0.4135	12	f	2026-11-09 17:50:22.767734+00
882c9424-401b-41b1-9bf9-1d2673045d84	griya-polos-cempaka	Griya Polos Cempaka	Subang	0.4442	0.3894	0.251	0.3615	20	f	2026-11-09 17:50:22.767734+00
4ae8d3c1-01d8-4aa3-8c5b-ef4bf884a0c6	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Kota Sukabumi	0.475	0.1952	\N	0.3351	24	f	2026-11-09 17:50:22.767734+00
8618c62f-40fe-4a3c-97f6-3d1b0ccce2f2	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Bandung	0.5125	0.175	\N	0.3438	20	f	2026-11-09 17:50:22.767734+00
e2327a46-9c68-4b10-86cf-f276942b02b4	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Bandung Barat	0.4375	0.1817	\N	0.3096	25	f	2026-11-09 17:50:22.767734+00
842f1589-fa50-477b-88ff-59fa463c008d	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Bekasi	0.35	0.3298	\N	0.3399	21	f	2026-11-09 17:50:22.767734+00
b3101321-e0b9-4bf5-a2bf-b654a487a50c	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Bogor	0.6375	0.2625	\N	0.45	1	t	2026-11-09 17:50:22.767734+00
c15e35ac-ef0d-413b-bba3-7901ca88e0c8	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Ciamis	0.575	0.2558	\N	0.4154	7	t	2026-11-09 17:50:22.767734+00
32217c8b-e99d-474e-9f74-3c6dcd607f25	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Cianjur	0.5875	0.2019	\N	0.3947	9	f	2026-11-09 17:50:22.767734+00
2ff7a3ff-e07c-481f-aee6-090a89e1b645	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Cirebon	0.4	0.3163	\N	0.3582	18	f	2026-11-09 17:50:22.767734+00
0db9d805-34b8-4f1c-a922-2d2edec6c6c8	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Garut	0.5375	0.1885	\N	0.363	16	f	2026-11-09 17:50:22.767734+00
da20f0b0-1c11-4e4a-8ec9-31bdb22cd001	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Indramayu	0.325	0.35	\N	0.3375	22	f	2026-11-09 17:50:22.767734+00
1612cc18-d204-4310-af81-4f7147112f53	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Karawang	0.3375	0.3365	\N	0.337	23	f	2026-11-09 17:50:22.767734+00
c403b3b9-1e70-4170-bec4-2de509fa5e01	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Kota Bandung	0.3625	0.2221	\N	0.2923	26	f	2026-11-09 17:50:22.767734+00
f173e92c-d780-4560-878e-4cad20413b34	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Kota Tasikmalaya	0.625	0.2288	\N	0.4269	5	t	2026-11-09 17:50:22.767734+00
3dd22ff5-2e58-4d03-b830-538e23079e98	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Kota Banjar	0.4875	0.2962	\N	0.3918	10	f	2026-11-09 17:50:22.767734+00
a13e6192-d6e1-451a-be05-828cfd056910	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Kota Bekasi	0.3875	0.3433	\N	0.3654	15	f	2026-11-09 17:50:22.767734+00
a3910569-15f0-4028-bf58-ecddcc07127d	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Kota Bogor	0.65	0.249	\N	0.4495	2	t	2026-11-09 17:50:22.767734+00
a118fc5b-a340-4e71-a7b5-6d5d76ccf2ae	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Kota Cimahi	0.375	0.2087	\N	0.2918	27	f	2026-11-09 17:50:22.767734+00
05d395a4-227b-4c00-b4df-fa15c032b555	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Kota Cirebon	0.425	0.3096	\N	0.3673	14	f	2026-11-09 17:50:22.767734+00
e31425a6-0bc2-4401-ae01-5467964a40ad	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Kota Depok	0.55	0.3231	\N	0.4365	3	t	2026-11-09 17:50:22.767734+00
daeb06a4-87ea-4a44-adcf-947de8390c1f	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Kuningan	0.5	0.276	\N	0.388	12	f	2026-11-09 17:50:22.767734+00
065c8503-69c9-40ba-9ad6-80c8d11d429d	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Sukabumi	0.6	0.2356	\N	0.4178	6	t	2026-11-09 17:50:22.767734+00
9615d662-b967-4816-9e96-ff59da80d26e	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Sumedang	0.45	0.2692	\N	0.3596	17	f	2026-11-09 17:50:22.767734+00
2af8e4f7-cbd9-4044-8246-be573a28d904	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Tasikmalaya	0.5625	0.2154	\N	0.3889	11	f	2026-11-09 17:50:22.767734+00
8aab4945-811e-489c-a7bb-dc8ce2caaebc	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Majalengka	0.4625	0.2894	\N	0.376	13	f	2026-11-09 17:50:22.767734+00
19d328f2-3858-43a8-b770-5ee98695a9ce	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Pangandaran	0.6125	0.2423	\N	0.4274	4	t	2026-11-09 17:50:22.767734+00
de96bff4-8f1a-498b-b906-ff15400ab1db	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Purwakarta	0.525	0.2827	\N	0.4038	8	f	2026-11-09 17:50:22.767734+00
83a71ff5-fffa-4b68-b92c-26baa1d6361b	kediaman-fjord-mandiri	Kediaman Fjord Mandiri	Subang	0.4125	0.3029	\N	0.3577	19	f	2026-11-09 17:50:22.767734+00
48fee4c1-06da-43dd-b13a-513cf8b6f2ba	hunian-perspektif-utama	Hunian Perspektif Utama	Kota Sukabumi	0.5115	0.251	0.3721	0.3782	17	f	2026-11-09 17:50:22.767734+00
990cfa13-906d-4225-ab5a-7f9cc2b0ff85	hunian-perspektif-utama	Hunian Perspektif Utama	Bandung	0.5519	0.225	0.3808	0.3859	14	f	2026-11-09 17:50:22.767734+00
a537f70f-5957-43b3-bf3d-c54a78a74ec1	hunian-perspektif-utama	Hunian Perspektif Utama	Bandung Barat	0.4712	0.2337	0.3635	0.3561	23	f	2026-11-09 17:50:22.767734+00
1cc503a9-d2db-469b-ba6c-0a309099b7cf	hunian-perspektif-utama	Hunian Perspektif Utama	Bekasi	0.3769	0.424	0.2683	0.3564	22	f	2026-11-09 17:50:22.767734+00
04ccc793-7670-4aea-bcf7-2ed407dcfcc1	hunian-perspektif-utama	Hunian Perspektif Utama	Bogor	0.6865	0.3375	0.3288	0.451	5	t	2026-11-09 17:50:22.767734+00
4ea54007-aeba-4912-a0b4-9ffdae25e614	hunian-perspektif-utama	Hunian Perspektif Utama	Ciamis	0.6192	0.3288	0.4327	0.4603	2	t	2026-11-09 17:50:22.767734+00
3a3587bc-12b4-42c1-846b-6d15346d80f7	hunian-perspektif-utama	Hunian Perspektif Utama	Cianjur	0.6327	0.2596	0.3981	0.4301	10	f	2026-11-09 17:50:22.767734+00
09b18f3b-a77e-40e9-a16f-3d4040b613f0	hunian-perspektif-utama	Hunian Perspektif Utama	Cirebon	0.4308	0.4067	0.2423	0.3599	21	f	2026-11-09 17:50:22.767734+00
3f32ad7b-af99-4847-bddf-8f9e4853262c	hunian-perspektif-utama	Hunian Perspektif Utama	Garut	0.5788	0.2423	0.4154	0.4122	13	f	2026-11-09 17:50:22.767734+00
a32a3cbb-d1e1-4b3a-b625-ddc8f65ac96e	hunian-perspektif-utama	Hunian Perspektif Utama	Indramayu	0.35	0.45	0.225	0.3417	25	f	2026-11-09 17:50:22.767734+00
b137749e-f228-4de4-b571-43c538d5ca1e	hunian-perspektif-utama	Hunian Perspektif Utama	Karawang	0.3635	0.4327	0.2596	0.3519	24	f	2026-11-09 17:50:22.767734+00
3d173be1-422e-4408-8644-be749544e5fc	hunian-perspektif-utama	Hunian Perspektif Utama	Kota Bandung	0.3904	0.2856	0.3375	0.3378	27	f	2026-11-09 17:50:22.767734+00
6045bd71-e772-4bf4-9c35-62cf33cc83d1	hunian-perspektif-utama	Hunian Perspektif Utama	Kota Tasikmalaya	0.6731	0.2942	0.45	0.4724	1	t	2026-11-09 17:50:22.767734+00
304cb3ea-efdc-4118-95a0-43b53ae765ec	hunian-perspektif-utama	Hunian Perspektif Utama	Kota Banjar	0.525	0.3808	0.424	0.4433	7	t	2026-11-09 17:50:22.767734+00
57b629ba-05e2-4387-bd17-34ad04b40529	hunian-perspektif-utama	Hunian Perspektif Utama	Kota Bekasi	0.4173	0.4413	0.2769	0.3785	16	f	2026-11-09 17:50:22.767734+00
ced164ae-596c-493d-9917-257d207eab27	hunian-perspektif-utama	Hunian Perspektif Utama	Kota Bogor	0.7	0.3202	0.3202	0.4468	6	t	2026-11-09 17:50:22.767734+00
e43d2ed7-a1ed-4023-b90d-d178cbe6fe5d	hunian-perspektif-utama	Hunian Perspektif Utama	Kota Cimahi	0.4038	0.2683	0.3462	0.3394	26	f	2026-11-09 17:50:22.767734+00
0babb571-1789-4ce8-8992-56fc1d578c06	hunian-perspektif-utama	Hunian Perspektif Utama	Kota Cirebon	0.4577	0.3981	0.2337	0.3631	19	f	2026-11-09 17:50:22.767734+00
b4e74e4c-9380-4cfa-ab1a-41aae1c8c1d5	hunian-perspektif-utama	Hunian Perspektif Utama	Kota Depok	0.5923	0.4154	0.3029	0.4369	9	f	2026-11-09 17:50:22.767734+00
72fd58ef-6f85-49a8-9e6e-176368fe1d14	hunian-perspektif-utama	Hunian Perspektif Utama	Kuningan	0.5385	0.3548	0.3548	0.416	11	f	2026-11-09 17:50:22.767734+00
6bf5d630-9fcc-4063-acf4-f90e09b75f1b	hunian-perspektif-utama	Hunian Perspektif Utama	Sukabumi	0.6462	0.3029	0.4067	0.4519	4	t	2026-11-09 17:50:22.767734+00
8ac6d844-2685-417c-a61a-a165a1e592fb	hunian-perspektif-utama	Hunian Perspektif Utama	Sumedang	0.4846	0.3462	0.2942	0.375	18	f	2026-11-09 17:50:22.767734+00
f85c2d7f-8a5b-42b2-9e72-f3ff606659e6	hunian-perspektif-utama	Hunian Perspektif Utama	Tasikmalaya	0.6058	0.2769	0.4413	0.4413	8	f	2026-11-09 17:50:22.767734+00
0a95e250-0f74-4b53-8d14-091c36ecef55	hunian-perspektif-utama	Hunian Perspektif Utama	Majalengka	0.4981	0.3721	0.2856	0.3853	15	f	2026-11-09 17:50:22.767734+00
265407c4-6456-46f4-85fb-6924e4ee6ed4	hunian-perspektif-utama	Hunian Perspektif Utama	Pangandaran	0.6596	0.3115	0.3894	0.4535	3	t	2026-11-09 17:50:22.767734+00
3323d7cf-1474-4f79-9049-abe056bff084	hunian-perspektif-utama	Hunian Perspektif Utama	Purwakarta	0.5654	0.3635	0.3115	0.4135	12	f	2026-11-09 17:50:22.767734+00
277b449a-36d0-4606-b41a-72e9e93daae9	hunian-perspektif-utama	Hunian Perspektif Utama	Subang	0.4442	0.3894	0.251	0.3615	20	f	2026-11-09 17:50:22.767734+00
2d6201ac-267d-41e4-9a61-070fef12bba3	kediaman-birch-teratai	Kediaman Birch Teratai	Kota Sukabumi	0.5481	\N	0.4548	0.5014	14	f	2026-11-09 17:50:22.767734+00
52755ea8-7c24-4aa6-8015-a91efce3c046	kediaman-birch-teratai	Kediaman Birch Teratai	Bandung	0.5913	\N	0.4654	0.5284	11	f	2026-11-09 17:50:22.767734+00
6d2e5a59-f061-42cb-8f5c-c7f9c7f6be8f	kediaman-birch-teratai	Kediaman Birch Teratai	Bandung Barat	0.5048	\N	0.4442	0.4745	16	f	2026-11-09 17:50:22.767734+00
8479ad2a-0add-4263-befa-d0a64d255c54	kediaman-birch-teratai	Kediaman Birch Teratai	Bekasi	0.4038	\N	0.3279	0.3659	25	f	2026-11-09 17:50:22.767734+00
ec82e158-efd0-48c3-af32-044ea883301d	kediaman-birch-teratai	Kediaman Birch Teratai	Bogor	0.7356	\N	0.4019	0.5688	8	f	2026-11-09 17:50:22.767734+00
1e58d772-a6ed-4257-b6c8-2f5e66539506	kediaman-birch-teratai	Kediaman Birch Teratai	Ciamis	0.6635	\N	0.5288	0.5962	2	t	2026-11-09 17:50:22.767734+00
a8a8b09a-b22f-4a27-93d0-e173ada9610b	kediaman-birch-teratai	Kediaman Birch Teratai	Cianjur	0.6779	\N	0.4865	0.5822	6	t	2026-11-09 17:50:22.767734+00
cf6748c8-33f3-428b-9c8c-34db06494d54	kediaman-birch-teratai	Kediaman Birch Teratai	Cirebon	0.4615	\N	0.2962	0.3788	24	f	2026-11-09 17:50:22.767734+00
e4dc1d42-9854-4505-8029-33bb2c2d677e	kediaman-birch-teratai	Kediaman Birch Teratai	Garut	0.6202	\N	0.5077	0.5639	9	f	2026-11-09 17:50:22.767734+00
f134e399-c688-4b83-a437-eb48cb1f3da6	kediaman-birch-teratai	Kediaman Birch Teratai	Indramayu	0.375	\N	0.275	0.325	27	f	2026-11-09 17:50:22.767734+00
146fdc01-ab6f-4fea-97d4-66975af700d3	kediaman-birch-teratai	Kediaman Birch Teratai	Karawang	0.3894	\N	0.3173	0.3534	26	f	2026-11-09 17:50:22.767734+00
b3085a39-0bc5-47de-871a-97ad4ac6dc1c	kediaman-birch-teratai	Kediaman Birch Teratai	Kota Bandung	0.4183	\N	0.4125	0.4154	20	f	2026-11-09 17:50:22.767734+00
f1b4504b-2c51-4861-804e-3262bf9ea5cf	kediaman-birch-teratai	Kediaman Birch Teratai	Kota Tasikmalaya	0.7212	\N	0.55	0.6356	1	t	2026-11-09 17:50:22.767734+00
9f83fa64-6b29-4138-8f20-0efa146096af	kediaman-birch-teratai	Kediaman Birch Teratai	Kota Banjar	0.5625	\N	0.5183	0.5404	10	f	2026-11-09 17:50:22.767734+00
417f5a8d-076f-4599-8b86-36f532b7dfbb	kediaman-birch-teratai	Kediaman Birch Teratai	Kota Bekasi	0.4471	\N	0.3385	0.3928	21	f	2026-11-09 17:50:22.767734+00
aeacd40c-2e62-4ebe-a6ea-3aac0e8e2545	kediaman-birch-teratai	Kediaman Birch Teratai	Kota Bogor	0.75	\N	0.3913	0.5707	7	t	2026-11-09 17:50:22.767734+00
c68dfec0-9801-450b-924d-f861a94400cb	kediaman-birch-teratai	Kediaman Birch Teratai	Kota Cimahi	0.4327	\N	0.4231	0.4279	19	f	2026-11-09 17:50:22.767734+00
09b6570c-0cdb-4a83-aa2e-89af1bd9e339	kediaman-birch-teratai	Kediaman Birch Teratai	Kota Cirebon	0.4904	\N	0.2856	0.388	23	f	2026-11-09 17:50:22.767734+00
e1cb73d3-3687-4ee0-adba-e1f86d7ebddd	kediaman-birch-teratai	Kediaman Birch Teratai	Kota Depok	0.6346	\N	0.3702	0.5024	13	f	2026-11-09 17:50:22.767734+00
e021c766-a22d-4e97-9f0f-7820d1653c68	kediaman-birch-teratai	Kediaman Birch Teratai	Kuningan	0.5769	\N	0.4337	0.5053	12	f	2026-11-09 17:50:22.767734+00
2913fd9a-d76a-4461-bf3a-6c0f8f2c00b1	kediaman-birch-teratai	Kediaman Birch Teratai	Sukabumi	0.6923	\N	0.4971	0.5947	3	t	2026-11-09 17:50:22.767734+00
9d87752d-c4d9-43c1-a8cd-b98f78aea1fe	kediaman-birch-teratai	Kediaman Birch Teratai	Sumedang	0.5192	\N	0.3596	0.4394	18	f	2026-11-09 17:50:22.767734+00
9a888bac-e379-4db6-8717-de6a19c7ba95	kediaman-birch-teratai	Kediaman Birch Teratai	Tasikmalaya	0.649	\N	0.5394	0.5942	4	t	2026-11-09 17:50:22.767734+00
0c2ec0fb-7726-4fe2-b6fb-2e9b04d97bd9	kediaman-birch-teratai	Kediaman Birch Teratai	Majalengka	0.5337	\N	0.349	0.4413	17	f	2026-11-09 17:50:22.767734+00
96411902-310b-4a0e-96e4-5a91ef30970b	kediaman-birch-teratai	Kediaman Birch Teratai	Pangandaran	0.7067	\N	0.476	0.5913	5	t	2026-11-09 17:50:22.767734+00
b081240c-5977-46a0-b2bf-0d340651f23d	kediaman-birch-teratai	Kediaman Birch Teratai	Purwakarta	0.6058	\N	0.3808	0.4933	15	f	2026-11-09 17:50:22.767734+00
d9a7e4ef-2696-4eb1-95bd-d1021f8bc145	kediaman-birch-teratai	Kediaman Birch Teratai	Subang	0.476	\N	0.3067	0.3913	22	f	2026-11-09 17:50:22.767734+00
18dea38d-57ce-4b99-bc44-f1d34702f2f1	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Kota Sukabumi	0.5663	0.3718	\N	0.4691	24	f	2026-11-09 17:50:22.767734+00
decb86a6-1889-4db2-a283-89b4800a7157	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Bandung	0.6111	0.3334	\N	0.4722	23	f	2026-11-09 17:50:22.767734+00
856311aa-8d7a-40be-92cb-ec3065aebbef	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Bandung Barat	0.5216	0.3462	\N	0.4339	25	f	2026-11-09 17:50:22.767734+00
748b1d43-ea84-483f-bd3d-b1d3168003a2	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Bekasi	0.4173	0.6282	\N	0.5228	20	f	2026-11-09 17:50:22.767734+00
e3e823ef-7425-47a8-87a2-5586c7b4df6d	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Bogor	0.7601	0.5	\N	0.6301	2	t	2026-11-09 17:50:22.767734+00
7560d49a-b830-4b1b-b995-5f6d7409db43	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Ciamis	0.6856	0.4872	\N	0.5864	6	t	2026-11-09 17:50:22.767734+00
08f0edaa-8ae4-4d77-9666-548b0b09c6d1	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Cianjur	0.7005	0.3846	\N	0.5426	14	f	2026-11-09 17:50:22.767734+00
f080863e-41cb-4c42-b37a-eecc7a95db51	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Cirebon	0.4769	0.6026	\N	0.5398	16	f	2026-11-09 17:50:22.767734+00
44cdcacd-23e0-481b-b9af-a2fc242046f8	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Garut	0.6409	0.359	\N	0.4999	22	f	2026-11-09 17:50:22.767734+00
f62ad24f-0beb-45ae-abba-e97a56ff0d29	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Indramayu	0.3875	0.6667	\N	0.5271	18	f	2026-11-09 17:50:22.767734+00
9a4ada48-001d-4d0e-b096-35d7f3e29bc1	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Karawang	0.4024	0.6411	\N	0.5217	21	f	2026-11-09 17:50:22.767734+00
ceacbd9f-6c3c-4703-9e00-3ca2ff7ea389	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Kota Bandung	0.4322	0.4231	\N	0.4277	26	f	2026-11-09 17:50:22.767734+00
eebc3b4f-609f-4344-962d-06a3bfcd0e30	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Kota Tasikmalaya	0.7452	0.4359	\N	0.5906	5	t	2026-11-09 17:50:22.767734+00
2585586f-fb1f-4722-85e1-e83e5059ffab	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Kota Banjar	0.5812	0.5641	\N	0.5727	9	f	2026-11-09 17:50:22.767734+00
7569f2af-27ff-4272-b388-8ecd435ffd70	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Kota Bekasi	0.462	0.6539	\N	0.5579	11	f	2026-11-09 17:50:22.767734+00
2e2faebb-7d79-4514-a346-2312c7ce370b	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Kota Bogor	0.775	0.4744	\N	0.6247	3	t	2026-11-09 17:50:22.767734+00
c4408c56-e3c7-4a67-8651-99ad2bda1b15	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Kota Cimahi	0.4471	0.3975	\N	0.4223	27	f	2026-11-09 17:50:22.767734+00
7e5fa047-0878-440e-ae30-62c4004157ca	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Kota Cirebon	0.5067	0.5898	\N	0.5483	13	f	2026-11-09 17:50:22.767734+00
56cf0f78-20f9-4786-a357-bf69b81b2e2b	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Kota Depok	0.6558	0.6154	\N	0.6356	1	t	2026-11-09 17:50:22.767734+00
46cc1800-f2ea-4418-b04d-a69547ad1dd9	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Kuningan	0.5962	0.5257	\N	0.5609	10	f	2026-11-09 17:50:22.767734+00
95cfac98-ba25-4c03-a001-a7eb85007e08	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Sukabumi	0.7154	0.4487	\N	0.5821	8	f	2026-11-09 17:50:22.767734+00
713ca176-a531-41c1-a1f3-582e87ed29ae	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Sumedang	0.5365	0.5128	\N	0.5247	19	f	2026-11-09 17:50:22.767734+00
07b9e40e-3814-439b-92f0-5f7d9fcac032	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Tasikmalaya	0.6707	0.4103	\N	0.5405	15	f	2026-11-09 17:50:22.767734+00
33c285e8-da5d-4c05-b566-ca2aa510440a	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Majalengka	0.5514	0.5513	\N	0.5514	12	f	2026-11-09 17:50:22.767734+00
5b9fb3eb-57d7-4812-8954-9cb3feac2ab0	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Pangandaran	0.7303	0.4616	\N	0.5959	4	t	2026-11-09 17:50:22.767734+00
1bca4156-749f-4029-aebe-5598f13ab9f7	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Purwakarta	0.626	0.5385	\N	0.5822	7	t	2026-11-09 17:50:22.767734+00
681ed660-60d2-4f52-84e3-9b7bbbbdb4f6	griya-khatulistiwa-samudra	Griya Khatulistiwa Samudra	Subang	0.4918	0.577	\N	0.5344	17	f	2026-11-09 17:50:22.767734+00
b3f822ff-a7f5-4643-8a37-56a895a4014b	griya-bidang-utama	Griya Bidang Utama	Kota Sukabumi	\N	0.3904	\N	0.3904	24	f	2026-11-09 17:50:22.767734+00
073337ae-90b6-448b-831b-b40053bc3d54	griya-bidang-utama	Griya Bidang Utama	Bandung	\N	0.35	\N	0.35	27	f	2026-11-09 17:50:22.767734+00
030812fa-b320-45d0-8e26-bf392e4f7a5e	griya-bidang-utama	Griya Bidang Utama	Bandung Barat	\N	0.3635	\N	0.3635	26	f	2026-11-09 17:50:22.767734+00
87952d3f-0103-44ec-9a77-fabfe112fd66	griya-bidang-utama	Griya Bidang Utama	Bekasi	\N	0.6596	\N	0.6596	4	t	2026-11-09 17:50:22.767734+00
9e54b90f-99be-417b-8b85-3d0e61b2585a	griya-bidang-utama	Griya Bidang Utama	Bogor	\N	0.525	\N	0.525	14	f	2026-11-09 17:50:22.767734+00
998e4499-bb57-4df4-af4d-21976e4aef5a	griya-bidang-utama	Griya Bidang Utama	Ciamis	\N	0.5115	\N	0.5115	15	f	2026-11-09 17:50:22.767734+00
da0e78bf-add3-4aee-822a-a8b57c652eb9	griya-bidang-utama	Griya Bidang Utama	Cianjur	\N	0.4038	\N	0.4038	23	f	2026-11-09 17:50:22.767734+00
4e19a6c4-93ef-4fde-9c1b-405f60aa2b55	griya-bidang-utama	Griya Bidang Utama	Cirebon	\N	0.6327	\N	0.6327	6	t	2026-11-09 17:50:22.767734+00
3b476466-baf6-4239-b87f-ab63775fa15a	griya-bidang-utama	Griya Bidang Utama	Garut	\N	0.3769	\N	0.3769	25	f	2026-11-09 17:50:22.767734+00
fad8e237-53b6-4bc4-93e8-16163ad18ad6	griya-bidang-utama	Griya Bidang Utama	Indramayu	\N	0.7	\N	0.7	1	t	2026-11-09 17:50:22.767734+00
5635b9ed-9860-49dd-92d3-aee37d6f3fd3	griya-bidang-utama	Griya Bidang Utama	Karawang	\N	0.6731	\N	0.6731	3	t	2026-11-09 17:50:22.767734+00
5d52a37b-d333-4ae5-a534-74f8d7d3f206	griya-bidang-utama	Griya Bidang Utama	Kota Bandung	\N	0.4442	\N	0.4442	20	f	2026-11-09 17:50:22.767734+00
119069df-3a07-45ab-927f-116f3112f1b2	griya-bidang-utama	Griya Bidang Utama	Kota Tasikmalaya	\N	0.4577	\N	0.4577	19	f	2026-11-09 17:50:22.767734+00
cf407453-e62d-4d2d-b6bc-c23be15632da	griya-bidang-utama	Griya Bidang Utama	Kota Banjar	\N	0.5923	\N	0.5923	9	f	2026-11-09 17:50:22.767734+00
084cefe1-99fd-4fe2-8fbd-b85b50310310	griya-bidang-utama	Griya Bidang Utama	Kota Bekasi	\N	0.6865	\N	0.6865	2	t	2026-11-09 17:50:22.767734+00
89adc926-43f1-4ffe-942c-4be22de00b74	griya-bidang-utama	Griya Bidang Utama	Kota Bogor	\N	0.4981	\N	0.4981	16	f	2026-11-09 17:50:22.767734+00
94ac9e16-a448-4a36-88e3-f0e1dc08e32f	griya-bidang-utama	Griya Bidang Utama	Kota Cimahi	\N	0.4173	\N	0.4173	22	f	2026-11-09 17:50:22.767734+00
1bb20280-b80b-4529-aaff-9e50effbc995	griya-bidang-utama	Griya Bidang Utama	Kota Cirebon	\N	0.6192	\N	0.6192	7	t	2026-11-09 17:50:22.767734+00
ab237afd-ea45-4c6a-965a-8210e29d7933	griya-bidang-utama	Griya Bidang Utama	Kota Depok	\N	0.6462	\N	0.6462	5	t	2026-11-09 17:50:22.767734+00
6cdaf122-5e83-4586-86c8-9c7a21b6dd88	griya-bidang-utama	Griya Bidang Utama	Kuningan	\N	0.5519	\N	0.5519	12	f	2026-11-09 17:50:22.767734+00
a75626ff-1fc5-4c3d-b488-4105c0ec7082	griya-bidang-utama	Griya Bidang Utama	Sukabumi	\N	0.4712	\N	0.4712	18	f	2026-11-09 17:50:22.767734+00
04d72aa0-6140-43fd-bf57-f4d6cb84f68d	griya-bidang-utama	Griya Bidang Utama	Sumedang	\N	0.5385	\N	0.5385	13	f	2026-11-09 17:50:22.767734+00
45246495-cbf4-4c32-9ce0-0c9aa1402252	griya-bidang-utama	Griya Bidang Utama	Tasikmalaya	\N	0.4308	\N	0.4308	21	f	2026-11-09 17:50:22.767734+00
25bf5b8f-9b79-4638-9a73-a4b288dab219	griya-bidang-utama	Griya Bidang Utama	Majalengka	\N	0.5788	\N	0.5788	10	f	2026-11-09 17:50:22.767734+00
4747f422-ddf4-431e-801d-57149e64f924	griya-bidang-utama	Griya Bidang Utama	Pangandaran	\N	0.4846	\N	0.4846	17	f	2026-11-09 17:50:22.767734+00
0d5d1cf1-4e4d-493a-b0c1-ea70b1d55070	griya-bidang-utama	Griya Bidang Utama	Purwakarta	\N	0.5654	\N	0.5654	11	f	2026-11-09 17:50:22.767734+00
0381764e-9d31-4920-9849-60ca526a0d53	griya-bidang-utama	Griya Bidang Utama	Subang	\N	0.6058	\N	0.6058	8	f	2026-11-09 17:50:22.767734+00
ba0fd454-35b1-4311-ba5e-42fd5540c42a	griya-loteng-samudra	Griya Loteng Samudra	Kota Sukabumi	0.475	0.1952	0.3721	0.3474	15	f	2026-11-09 17:50:22.767734+00
9a6cb052-daa4-4fff-ad1d-ee9c06edf535	griya-loteng-samudra	Griya Loteng Samudra	Bandung	0.5125	0.175	0.3808	0.3561	14	f	2026-11-09 17:50:22.767734+00
8dc4456d-bc31-468a-aead-c0b409a36bab	griya-loteng-samudra	Griya Loteng Samudra	Bandung Barat	0.4375	0.1817	0.3635	0.3276	19	f	2026-11-09 17:50:22.767734+00
9ec7147c-648a-4cde-9f37-1071a09b6c27	griya-loteng-samudra	Griya Loteng Samudra	Bekasi	0.35	0.3298	0.2683	0.316	23	f	2026-11-09 17:50:22.767734+00
0a20f0e8-8814-47ee-a331-4cbeb241e330	griya-loteng-samudra	Griya Loteng Samudra	Bogor	0.6375	0.2625	0.3288	0.4096	5	t	2026-11-09 17:50:22.767734+00
ba66987a-3bef-48f1-b2af-cea3ab334ee2	griya-loteng-samudra	Griya Loteng Samudra	Ciamis	0.575	0.2558	0.4327	0.4212	2	t	2026-11-09 17:50:22.767734+00
0c9fb2ac-53d9-4646-b2c1-ff1be3cc9567	griya-loteng-samudra	Griya Loteng Samudra	Cianjur	0.5875	0.2019	0.3981	0.3958	9	f	2026-11-09 17:50:22.767734+00
9e145678-4320-43ab-b88e-69a16821203a	griya-loteng-samudra	Griya Loteng Samudra	Cirebon	0.4	0.3163	0.2423	0.3196	22	f	2026-11-09 17:50:22.767734+00
6167c088-a81c-477f-85ed-928f62c42a92	griya-loteng-samudra	Griya Loteng Samudra	Garut	0.5375	0.1885	0.4154	0.3804	11	f	2026-11-09 17:50:22.767734+00
ac3774b0-bdff-4d8b-aef0-93158e91874b	griya-loteng-samudra	Griya Loteng Samudra	Indramayu	0.325	0.35	0.225	0.3	27	f	2026-11-09 17:50:22.767734+00
07ed0ed7-3cd5-4000-afeb-4f62eb17d704	griya-loteng-samudra	Griya Loteng Samudra	Karawang	0.3375	0.3365	0.2596	0.3112	24	f	2026-11-09 17:50:22.767734+00
321779b9-d6c4-4548-a4be-29e8b574aa6c	griya-loteng-samudra	Griya Loteng Samudra	Kota Bandung	0.3625	0.2221	0.3375	0.3074	26	f	2026-11-09 17:50:22.767734+00
f2fc7be7-d0f2-4541-88d3-8e25d4304373	griya-loteng-samudra	Griya Loteng Samudra	Kota Tasikmalaya	0.625	0.2288	0.45	0.4346	1	t	2026-11-09 17:50:22.767734+00
c69f92e4-f492-4e40-a791-1c377bf7f2de	griya-loteng-samudra	Griya Loteng Samudra	Kota Banjar	0.4875	0.2962	0.424	0.4026	8	f	2026-11-09 17:50:22.767734+00
25b2bdad-24c4-4496-98d2-64645949284b	griya-loteng-samudra	Griya Loteng Samudra	Kota Bekasi	0.3875	0.3433	0.2769	0.3359	18	f	2026-11-09 17:50:22.767734+00
33970e64-2b8c-4e80-bc1f-ee925a6a8f7f	griya-loteng-samudra	Griya Loteng Samudra	Kota Bogor	0.65	0.249	0.3202	0.4064	6	t	2026-11-09 17:50:22.767734+00
08399b05-aa99-413d-b1c0-96020f561f3a	griya-loteng-samudra	Griya Loteng Samudra	Kota Cimahi	0.375	0.2087	0.3462	0.3099	25	f	2026-11-09 17:50:22.767734+00
219e531b-de2d-4777-8219-13b123bbc107	griya-loteng-samudra	Griya Loteng Samudra	Kota Cirebon	0.425	0.3096	0.2337	0.3228	20	f	2026-11-09 17:50:22.767734+00
10a43222-4d55-4334-8588-5d0a93dea5c3	griya-loteng-samudra	Griya Loteng Samudra	Kota Depok	0.55	0.3231	0.3029	0.392	10	f	2026-11-09 17:50:22.767734+00
9a2178df-ab3c-47f9-b8fe-093a5c47d44d	griya-loteng-samudra	Griya Loteng Samudra	Kuningan	0.5	0.276	0.3548	0.3769	12	f	2026-11-09 17:50:22.767734+00
2b07b03c-0829-4119-9351-7080fe3f0e99	griya-loteng-samudra	Griya Loteng Samudra	Sukabumi	0.6	0.2356	0.4067	0.4141	4	t	2026-11-09 17:50:22.767734+00
51aa831b-0d42-4001-a68f-e1274cba1234	griya-loteng-samudra	Griya Loteng Samudra	Sumedang	0.45	0.2692	0.2942	0.3378	17	f	2026-11-09 17:50:22.767734+00
5a459c5d-26db-4428-bc8a-ece03f60fe3f	griya-loteng-samudra	Griya Loteng Samudra	Tasikmalaya	0.5625	0.2154	0.4413	0.4064	6	t	2026-11-09 17:50:22.767734+00
de7b0fb8-414d-410a-890d-862c0e09ed5d	griya-loteng-samudra	Griya Loteng Samudra	Majalengka	0.4625	0.2894	0.2856	0.3458	16	f	2026-11-09 17:50:22.767734+00
5d23cd0e-27eb-4da5-9595-d44bfa613313	griya-loteng-samudra	Griya Loteng Samudra	Pangandaran	0.6125	0.2423	0.3894	0.4147	3	t	2026-11-09 17:50:22.767734+00
006fe095-fd10-410a-98b8-376e30ae5e99	griya-loteng-samudra	Griya Loteng Samudra	Purwakarta	0.525	0.2827	0.3115	0.3731	13	f	2026-11-09 17:50:22.767734+00
588c02fd-2526-4393-a61c-86c996ea3a00	griya-loteng-samudra	Griya Loteng Samudra	Subang	0.4125	0.3029	0.251	0.3221	21	f	2026-11-09 17:50:22.767734+00
65fec99f-4455-41ab-9df6-8eef9cfae611	griya-hygge-embun	Griya Hygge Embun	Kota Sukabumi	0.6942	0.474	0.2274	0.4652	24	f	2026-11-09 17:50:22.767734+00
87602d77-fd57-44f3-bcac-9fff89179a42	griya-hygge-embun	Griya Hygge Embun	Bandung	0.749	0.425	0.2327	0.4689	23	f	2026-11-09 17:50:22.767734+00
4c7fa2c3-7375-4635-b20c-e1dcec427ef4	griya-hygge-embun	Griya Hygge Embun	Bandung Barat	0.6394	0.4413	0.2221	0.4343	25	f	2026-11-09 17:50:22.767734+00
5d29d880-ca55-4f32-b774-f229e9a3609a	griya-hygge-embun	Griya Hygge Embun	Bekasi	0.5115	0.801	0.1639	0.4921	20	f	2026-11-09 17:50:22.767734+00
dda4e323-1000-4ce7-8e7d-bb29247c0a25	griya-hygge-embun	Griya Hygge Embun	Bogor	0.9317	0.6375	0.201	0.5901	2	t	2026-11-09 17:50:22.767734+00
bb87296d-c23e-4251-9488-3e579f79f60e	griya-hygge-embun	Griya Hygge Embun	Ciamis	0.8404	0.6212	0.2644	0.5753	5	t	2026-11-09 17:50:22.767734+00
7a162092-0271-4686-84fe-1d2521d51ce5	griya-hygge-embun	Griya Hygge Embun	Cianjur	0.8587	0.4904	0.2433	0.5308	12	f	2026-11-09 17:50:22.767734+00
5bbdb00f-afec-4976-b0ca-baaa61b5f66d	griya-hygge-embun	Griya Hygge Embun	Cirebon	0.5846	0.7683	0.1481	0.5003	16	f	2026-11-09 17:50:22.767734+00
a35f6d11-1955-4109-a4c5-c840fd55a0d1	griya-hygge-embun	Griya Hygge Embun	Garut	0.7856	0.4577	0.2538	0.499	17	f	2026-11-09 17:50:22.767734+00
3f41c5c1-fe65-47e2-95c0-8cd059010e20	griya-hygge-embun	Griya Hygge Embun	Indramayu	0.475	0.85	0.1375	0.4875	22	f	2026-11-09 17:50:22.767734+00
850348c7-4bd1-434e-9fa2-573b66999dcc	griya-hygge-embun	Griya Hygge Embun	Karawang	0.4933	0.8173	0.1587	0.4897	21	f	2026-11-09 17:50:22.767734+00
5c848259-471f-43c1-92b2-0fa7b0031ee6	griya-hygge-embun	Griya Hygge Embun	Kota Bandung	0.5298	0.5394	0.2062	0.4252	26	f	2026-11-09 17:50:22.767734+00
fb2c1edb-93c3-4119-8892-3d8cc639add3	griya-hygge-embun	Griya Hygge Embun	Kota Tasikmalaya	0.9135	0.5558	0.275	0.5814	4	t	2026-11-09 17:50:22.767734+00
60da2bcb-5d53-423b-a83d-7c3c430f04d6	griya-hygge-embun	Griya Hygge Embun	Kota Banjar	0.7125	0.7192	0.2591	0.5636	8	f	2026-11-09 17:50:22.767734+00
03dc7b44-a0fd-45a4-bdb3-4ff709ead03e	griya-hygge-embun	Griya Hygge Embun	Kota Bekasi	0.5663	0.8337	0.1692	0.5231	13	f	2026-11-09 17:50:22.767734+00
4ee1adc3-c11e-46dc-b484-d61f0d129c49	griya-hygge-embun	Griya Hygge Embun	Kota Bogor	0.95	0.6048	0.1957	0.5835	3	t	2026-11-09 17:50:22.767734+00
46502f07-6261-44b5-ad72-b530a973c09d	griya-hygge-embun	Griya Hygge Embun	Kota Cimahi	0.5481	0.5067	0.2115	0.4221	27	f	2026-11-09 17:50:22.767734+00
82a9e7ec-28da-47bd-8ff9-adb6c111c6d6	griya-hygge-embun	Griya Hygge Embun	Kota Cirebon	0.6212	0.7519	0.1428	0.5053	15	f	2026-11-09 17:50:22.767734+00
3f5c6da6-4fda-4ac6-b217-58892ba25630	griya-hygge-embun	Griya Hygge Embun	Kota Depok	0.8038	0.7846	0.1851	0.5912	1	t	2026-11-09 17:50:22.767734+00
b8695f7e-c4e6-41d8-80a4-293cdea79c9c	griya-hygge-embun	Griya Hygge Embun	Kuningan	0.7308	0.6702	0.2168	0.5393	10	f	2026-11-09 17:50:22.767734+00
3cb3ab07-e3ae-4d0b-a303-d9fd5368872b	griya-hygge-embun	Griya Hygge Embun	Sukabumi	0.8769	0.5721	0.2486	0.5659	7	t	2026-11-09 17:50:22.767734+00
908c9ea1-5b74-4bdb-a87d-43c88f677e5e	griya-hygge-embun	Griya Hygge Embun	Sumedang	0.6577	0.6538	0.1798	0.4971	19	f	2026-11-09 17:50:22.767734+00
75cf4159-a081-4a6b-97e7-198f203d3d63	griya-hygge-embun	Griya Hygge Embun	Tasikmalaya	0.8221	0.5231	0.2697	0.5383	11	f	2026-11-09 17:50:22.767734+00
50ffd506-ad97-442f-8239-a66834c2d8cd	griya-hygge-embun	Griya Hygge Embun	Majalengka	0.676	0.7029	0.1745	0.5178	14	f	2026-11-09 17:50:22.767734+00
fe5b97e5-078c-47f6-a5b0-330e926e6cb6	griya-hygge-embun	Griya Hygge Embun	Pangandaran	0.8952	0.5885	0.238	0.5739	6	t	2026-11-09 17:50:22.767734+00
aeffa84a-5b73-4b92-8a99-4028eceab0e1	griya-hygge-embun	Griya Hygge Embun	Purwakarta	0.7673	0.6865	0.1904	0.5481	9	f	2026-11-09 17:50:22.767734+00
7a3a8202-a69f-42c5-af30-e51edf504a9a	griya-hygge-embun	Griya Hygge Embun	Subang	0.6029	0.7356	0.1534	0.4973	18	f	2026-11-09 17:50:22.767734+00
843b8d51-6607-4096-b035-6019e006df59	griya-rindang-harmoni	Griya Rindang Harmoni	Kota Sukabumi	0.5115	0.2788	0.3721	0.3875	18	f	2026-11-09 17:50:22.767734+00
1e8056b4-a08c-42f7-8117-c28a60144b60	griya-rindang-harmoni	Griya Rindang Harmoni	Bandung	0.5519	0.25	0.3808	0.3942	16	f	2026-11-09 17:50:22.767734+00
7d9af330-9dcd-4891-a2ec-dd7e669e0baf	griya-rindang-harmoni	Griya Rindang Harmoni	Bandung Barat	0.4712	0.2596	0.3635	0.3647	24	f	2026-11-09 17:50:22.767734+00
4e6ca1b6-cf45-4bd9-9a75-6c2347cf0ed2	griya-rindang-harmoni	Griya Rindang Harmoni	Bekasi	0.3769	0.4712	0.2683	0.3721	22	f	2026-11-09 17:50:22.767734+00
2b3e12e2-0ad3-4e7d-96ca-c2abd196df05	griya-rindang-harmoni	Griya Rindang Harmoni	Bogor	0.6865	0.375	0.3288	0.4635	4	t	2026-11-09 17:50:22.767734+00
fd3718b8-3038-43e5-93a0-d7b54a7486f4	griya-rindang-harmoni	Griya Rindang Harmoni	Ciamis	0.6192	0.3654	0.4327	0.4724	2	t	2026-11-09 17:50:22.767734+00
c90542ed-4a75-416b-a8c7-af20f8eb8a58	griya-rindang-harmoni	Griya Rindang Harmoni	Cianjur	0.6327	0.2885	0.3981	0.4397	10	f	2026-11-09 17:50:22.767734+00
9f916c28-a248-4ddc-af84-8fef6f482de4	griya-rindang-harmoni	Griya Rindang Harmoni	Cirebon	0.4308	0.4519	0.2423	0.375	21	f	2026-11-09 17:50:22.767734+00
871d9269-d80a-4c52-ad50-207a04db042b	griya-rindang-harmoni	Griya Rindang Harmoni	Garut	0.5788	0.2692	0.4154	0.4212	13	f	2026-11-09 17:50:22.767734+00
00697d76-2487-4f7f-bddd-71bc1cdd1223	griya-rindang-harmoni	Griya Rindang Harmoni	Indramayu	0.35	0.5	0.225	0.3583	25	f	2026-11-09 17:50:22.767734+00
e5923530-f847-44d8-b92d-e8ae6f37da8e	griya-rindang-harmoni	Griya Rindang Harmoni	Karawang	0.3635	0.4808	0.2596	0.3679	23	f	2026-11-09 17:50:22.767734+00
5a39db94-e1f5-4999-861d-412fee83cad6	griya-rindang-harmoni	Griya Rindang Harmoni	Kota Bandung	0.3904	0.3173	0.3375	0.3484	27	f	2026-11-09 17:50:22.767734+00
8632d963-abb6-49f2-80e6-df8060189f99	griya-rindang-harmoni	Griya Rindang Harmoni	Kota Tasikmalaya	0.6731	0.3269	0.45	0.4833	1	t	2026-11-09 17:50:22.767734+00
e99873cf-573c-473e-b548-3de03863bd65	griya-rindang-harmoni	Griya Rindang Harmoni	Kota Banjar	0.525	0.4231	0.424	0.4574	7	t	2026-11-09 17:50:22.767734+00
46a92190-422b-4da6-a7d4-8bb85d2290f4	griya-rindang-harmoni	Griya Rindang Harmoni	Kota Bekasi	0.4173	0.4904	0.2769	0.3949	15	f	2026-11-09 17:50:22.767734+00
a7a4d302-10c2-4dba-83db-cd680254fcba	griya-rindang-harmoni	Griya Rindang Harmoni	Kota Bogor	0.7	0.3558	0.3202	0.4587	6	t	2026-11-09 17:50:22.767734+00
d09bbafb-7919-4146-be53-81fc5c0d37a1	griya-rindang-harmoni	Griya Rindang Harmoni	Kota Cimahi	0.4038	0.2981	0.3462	0.3494	26	f	2026-11-09 17:50:22.767734+00
601d6a6c-59ca-42e5-b7b2-72a8ead9f561	griya-rindang-harmoni	Griya Rindang Harmoni	Kota Cirebon	0.4577	0.4423	0.2337	0.3779	19	f	2026-11-09 17:50:22.767734+00
a6cae89d-36b6-4738-83a9-6063a995135e	griya-rindang-harmoni	Griya Rindang Harmoni	Kota Depok	0.5923	0.4615	0.3029	0.4522	8	f	2026-11-09 17:50:22.767734+00
ee85e423-d73b-4609-bd83-5d5095ef83a8	griya-rindang-harmoni	Griya Rindang Harmoni	Kuningan	0.5385	0.3942	0.3548	0.4292	11	f	2026-11-09 17:50:22.767734+00
26558054-0531-433e-9061-a3fbda600d78	griya-rindang-harmoni	Griya Rindang Harmoni	Sukabumi	0.6462	0.3365	0.4067	0.4631	5	t	2026-11-09 17:50:22.767734+00
4754d027-3241-4a82-a712-55e3c6793fee	griya-rindang-harmoni	Griya Rindang Harmoni	Sumedang	0.4846	0.3846	0.2942	0.3878	17	f	2026-11-09 17:50:22.767734+00
18e2fe51-2316-47e2-a359-4be1ebac33e1	griya-rindang-harmoni	Griya Rindang Harmoni	Tasikmalaya	0.6058	0.3077	0.4413	0.4516	9	f	2026-11-09 17:50:22.767734+00
eb211f9c-e92d-487c-ab96-f9f1d87b2432	griya-rindang-harmoni	Griya Rindang Harmoni	Majalengka	0.4981	0.4135	0.2856	0.399	14	f	2026-11-09 17:50:22.767734+00
cc4fd3bb-1a39-4e17-885f-476191ff6ca0	griya-rindang-harmoni	Griya Rindang Harmoni	Pangandaran	0.6596	0.3462	0.3894	0.4651	3	t	2026-11-09 17:50:22.767734+00
34c71989-837d-4c2b-91cb-2758321fc7d9	griya-rindang-harmoni	Griya Rindang Harmoni	Purwakarta	0.5654	0.4038	0.3115	0.4269	12	f	2026-11-09 17:50:22.767734+00
27b94c00-7713-439d-8f4e-384d0cc10df5	griya-rindang-harmoni	Griya Rindang Harmoni	Subang	0.4442	0.4327	0.251	0.376	20	f	2026-11-09 17:50:22.767734+00
344b0091-56ff-410e-a180-e0ffe3f84984	griya-loteng-flamboyan	Griya Loteng Flamboyan	Kota Sukabumi	0.5115	0.3067	0.4135	0.4106	18	f	2026-11-09 17:50:22.767734+00
11640b0f-a36f-4b09-a0c2-a15412200c50	griya-loteng-flamboyan	Griya Loteng Flamboyan	Bandung	0.5519	0.275	0.4231	0.4167	16	f	2026-11-09 17:50:22.767734+00
1c909c99-3bda-4de1-b8c4-95394eaf9d5c	griya-loteng-flamboyan	Griya Loteng Flamboyan	Bandung Barat	0.4712	0.2856	0.4038	0.3869	24	f	2026-11-09 17:50:22.767734+00
37047069-a56d-457f-81b4-ace2f49aaa61	griya-loteng-flamboyan	Griya Loteng Flamboyan	Bekasi	0.3769	0.5183	0.2981	0.3978	22	f	2026-11-09 17:50:22.767734+00
252082ce-f532-41bd-886d-db31818d41dc	griya-loteng-flamboyan	Griya Loteng Flamboyan	Bogor	0.6865	0.4125	0.3654	0.4881	5	t	2026-11-09 17:50:22.767734+00
7e704660-0cfa-4917-ae6e-55a3ac4ab0ee	griya-loteng-flamboyan	Griya Loteng Flamboyan	Ciamis	0.6192	0.4019	0.4808	0.5006	2	t	2026-11-09 17:50:22.767734+00
d49f7aac-3f93-4de0-8ae8-dcc9ddf38a44	griya-loteng-flamboyan	Griya Loteng Flamboyan	Cianjur	0.6327	0.3173	0.4423	0.4641	10	f	2026-11-09 17:50:22.767734+00
ab615806-04fe-44b2-bf11-21fed4139fb3	griya-loteng-flamboyan	Griya Loteng Flamboyan	Cirebon	0.4308	0.4971	0.2692	0.399	21	f	2026-11-09 17:50:22.767734+00
2f6be4c2-107f-49f8-abe4-0d667fd43aca	griya-loteng-flamboyan	Griya Loteng Flamboyan	Garut	0.5788	0.2962	0.4615	0.4455	13	f	2026-11-09 17:50:22.767734+00
ea72b509-eab0-4e05-9f4a-310edd5c06e0	griya-loteng-flamboyan	Griya Loteng Flamboyan	Indramayu	0.35	0.55	0.25	0.3833	25	f	2026-11-09 17:50:22.767734+00
ede4f333-0e21-4f2c-9f87-d98708aa5c63	griya-loteng-flamboyan	Griya Loteng Flamboyan	Karawang	0.3635	0.5288	0.2885	0.3936	23	f	2026-11-09 17:50:22.767734+00
6c4ece38-8433-4e50-a8b6-df387ca130fb	griya-loteng-flamboyan	Griya Loteng Flamboyan	Kota Bandung	0.3904	0.349	0.375	0.3715	27	f	2026-11-09 17:50:22.767734+00
b67e6826-e7da-4e12-92ed-d1791975a7c7	griya-loteng-flamboyan	Griya Loteng Flamboyan	Kota Tasikmalaya	0.6731	0.3596	0.5	0.5109	1	t	2026-11-09 17:50:22.767734+00
ade95dcd-abd1-4c80-ae64-2b91c1ce00a0	griya-loteng-flamboyan	Griya Loteng Flamboyan	Kota Banjar	0.525	0.4654	0.4712	0.4872	6	t	2026-11-09 17:50:22.767734+00
e8d0691b-4a49-4089-b6f5-a1591dfae099	griya-loteng-flamboyan	Griya Loteng Flamboyan	Kota Bekasi	0.4173	0.5394	0.3077	0.4215	15	f	2026-11-09 17:50:22.767734+00
bcc7ca28-ba76-4bc2-9754-dcf6a2f4a6df	griya-loteng-flamboyan	Griya Loteng Flamboyan	Kota Bogor	0.7	0.3913	0.3558	0.4824	7	t	2026-11-09 17:50:22.767734+00
c018e43b-a1b3-4046-99b2-c58b38147447	griya-loteng-flamboyan	Griya Loteng Flamboyan	Kota Cimahi	0.4038	0.3279	0.3846	0.3721	26	f	2026-11-09 17:50:22.767734+00
1dee2b1d-77e9-4ce6-9434-f648c6505b80	griya-loteng-flamboyan	Griya Loteng Flamboyan	Kota Cirebon	0.4577	0.4865	0.2596	0.4013	19	f	2026-11-09 17:50:22.767734+00
dc4b54c1-a241-4b12-82aa-ac0ec4b25a23	griya-loteng-flamboyan	Griya Loteng Flamboyan	Kota Depok	0.5923	0.5077	0.3365	0.4788	8	f	2026-11-09 17:50:22.767734+00
1894a322-31ce-4638-a858-16701ba590d0	griya-loteng-flamboyan	Griya Loteng Flamboyan	Kuningan	0.5385	0.4337	0.3942	0.4554	11	f	2026-11-09 17:50:22.767734+00
8ecea6bc-c3ec-485e-b6fb-d562bb456718	griya-loteng-flamboyan	Griya Loteng Flamboyan	Sukabumi	0.6462	0.3702	0.4519	0.4894	4	t	2026-11-09 17:50:22.767734+00
2f12738b-7c71-42ff-bbc5-e6f9425d632d	griya-loteng-flamboyan	Griya Loteng Flamboyan	Sumedang	0.4846	0.4231	0.3269	0.4115	17	f	2026-11-09 17:50:22.767734+00
8e39e85d-4a01-4e53-b39a-2eeee6a1ea63	griya-loteng-flamboyan	Griya Loteng Flamboyan	Tasikmalaya	0.6058	0.3385	0.4904	0.4782	9	f	2026-11-09 17:50:22.767734+00
ff8d23ec-d26e-440b-af13-50629e26d036	griya-loteng-flamboyan	Griya Loteng Flamboyan	Majalengka	0.4981	0.4548	0.3173	0.4234	14	f	2026-11-09 17:50:22.767734+00
8fcad03c-f6a3-44a5-af49-f1d9d03bbb2f	griya-loteng-flamboyan	Griya Loteng Flamboyan	Pangandaran	0.6596	0.3808	0.4327	0.491	3	t	2026-11-09 17:50:22.767734+00
471abc11-f3ca-445b-86b5-abd219a490b8	griya-loteng-flamboyan	Griya Loteng Flamboyan	Purwakarta	0.5654	0.4442	0.3462	0.4519	12	f	2026-11-09 17:50:22.767734+00
75f9e8fb-2a1d-48d9-8334-f5bacb420c9e	griya-loteng-flamboyan	Griya Loteng Flamboyan	Subang	0.4442	0.476	0.2788	0.3997	20	f	2026-11-09 17:50:22.767734+00
e366c684-3f7f-4f1a-9eb7-60188fafedd0	hunian-salju-fajar	Hunian Salju Fajar	Kota Sukabumi	0.6942	\N	0.0827	0.3885	15	f	2026-11-09 17:50:22.767734+00
8a83f86a-2d2f-47eb-9638-7c841623be41	hunian-salju-fajar	Hunian Salju Fajar	Bandung	0.749	\N	0.0846	0.4168	12	f	2026-11-09 17:50:22.767734+00
2b6704fe-857c-455a-acb4-8bb19f081dc9	hunian-salju-fajar	Hunian Salju Fajar	Bandung Barat	0.6394	\N	0.0808	0.3601	18	f	2026-11-09 17:50:22.767734+00
8d36a889-bc31-4f56-9760-ae41331d4f59	hunian-salju-fajar	Hunian Salju Fajar	Bekasi	0.5115	\N	0.0596	0.2856	25	f	2026-11-09 17:50:22.767734+00
55c9fb7c-67fd-4e6c-8d82-ebee8eb0f5a7	hunian-salju-fajar	Hunian Salju Fajar	Bogor	0.9317	\N	0.0731	0.5024	3	t	2026-11-09 17:50:22.767734+00
4a10fd11-5f02-4498-a4c9-0e750694824e	hunian-salju-fajar	Hunian Salju Fajar	Ciamis	0.8404	\N	0.0962	0.4683	7	t	2026-11-09 17:50:22.767734+00
57f27eba-4af0-4687-b05c-2fa5ec8ad37d	hunian-salju-fajar	Hunian Salju Fajar	Cianjur	0.8587	\N	0.0885	0.4736	6	t	2026-11-09 17:50:22.767734+00
bfdf9583-2f1f-4329-9c91-92dc6b03f038	hunian-salju-fajar	Hunian Salju Fajar	Cirebon	0.5846	\N	0.0538	0.3192	21	f	2026-11-09 17:50:22.767734+00
bc2812e7-8201-4d3c-931c-1e9d1fcc938b	hunian-salju-fajar	Hunian Salju Fajar	Garut	0.7856	\N	0.0923	0.4389	9	f	2026-11-09 17:50:22.767734+00
8eb112b9-3c5d-4f62-b77e-cd6d794eef87	hunian-salju-fajar	Hunian Salju Fajar	Indramayu	0.475	\N	0.05	0.2625	27	f	2026-11-09 17:50:22.767734+00
569c2971-5adc-42f3-b4c0-5488f9a9f4e5	hunian-salju-fajar	Hunian Salju Fajar	Karawang	0.4933	\N	0.0577	0.2755	26	f	2026-11-09 17:50:22.767734+00
29840ef9-f53c-495f-994e-88fc8f0d8331	hunian-salju-fajar	Hunian Salju Fajar	Kota Bandung	0.5298	\N	0.075	0.3024	24	f	2026-11-09 17:50:22.767734+00
ba30fe45-4e95-4e28-9e45-6d9ac1111e36	hunian-salju-fajar	Hunian Salju Fajar	Kota Tasikmalaya	0.9135	\N	0.1	0.5067	2	t	2026-11-09 17:50:22.767734+00
91780969-b1b3-41cb-b411-1619ee60873e	hunian-salju-fajar	Hunian Salju Fajar	Kota Banjar	0.7125	\N	0.0942	0.4034	14	f	2026-11-09 17:50:22.767734+00
8935aeb7-1f94-41d6-9b9a-9a1354da70f7	hunian-salju-fajar	Hunian Salju Fajar	Kota Bekasi	0.5663	\N	0.0615	0.3139	22	f	2026-11-09 17:50:22.767734+00
83978677-0634-4d03-bb5e-ef7305503c03	hunian-salju-fajar	Hunian Salju Fajar	Kota Bogor	0.95	\N	0.0712	0.5106	1	t	2026-11-09 17:50:22.767734+00
ab1c9efd-440b-4a24-b9ba-888ffc2406c4	hunian-salju-fajar	Hunian Salju Fajar	Kota Cimahi	0.5481	\N	0.0769	0.3125	23	f	2026-11-09 17:50:22.767734+00
01c8533e-4256-4a74-84a3-c144e5b812a1	hunian-salju-fajar	Hunian Salju Fajar	Kota Cirebon	0.6212	\N	0.0519	0.3365	19	f	2026-11-09 17:50:22.767734+00
0d22ba17-f27e-4418-956c-243a7df4a71b	hunian-salju-fajar	Hunian Salju Fajar	Kota Depok	0.8038	\N	0.0673	0.4356	10	f	2026-11-09 17:50:22.767734+00
24f7eed2-06c3-4d69-b2ec-23b6977f2e9e	hunian-salju-fajar	Hunian Salju Fajar	Kuningan	0.7308	\N	0.0788	0.4048	13	f	2026-11-09 17:50:22.767734+00
a740a768-7720-463c-a331-ec985d8baddc	hunian-salju-fajar	Hunian Salju Fajar	Sukabumi	0.8769	\N	0.0904	0.4837	5	t	2026-11-09 17:50:22.767734+00
1d3727e9-041e-435f-8e37-32f7ebacb128	hunian-salju-fajar	Hunian Salju Fajar	Sumedang	0.6577	\N	0.0654	0.3615	17	f	2026-11-09 17:50:22.767734+00
c9b7f77e-49bc-41a8-9837-a21b317419be	hunian-salju-fajar	Hunian Salju Fajar	Tasikmalaya	0.8221	\N	0.0981	0.4601	8	f	2026-11-09 17:50:22.767734+00
7fc0f7f7-6717-40b8-8007-799275a9ef1a	hunian-salju-fajar	Hunian Salju Fajar	Majalengka	0.676	\N	0.0635	0.3697	16	f	2026-11-09 17:50:22.767734+00
2657d11f-84bf-4d1c-ab97-03e7b6069818	hunian-salju-fajar	Hunian Salju Fajar	Pangandaran	0.8952	\N	0.0865	0.4909	4	t	2026-11-09 17:50:22.767734+00
a1c59a12-9274-46ba-b7b2-0f7e0c47ddb3	hunian-salju-fajar	Hunian Salju Fajar	Purwakarta	0.7673	\N	0.0692	0.4183	11	f	2026-11-09 17:50:22.767734+00
07329e5a-d8a6-4a7f-921f-c0f69b39a093	hunian-salju-fajar	Hunian Salju Fajar	Subang	0.6029	\N	0.0558	0.3293	20	f	2026-11-09 17:50:22.767734+00
8b759804-88a7-4dab-a4e5-18e3f3de3e00	kediaman-jernih-fajar	Kediaman Jernih Fajar	Kota Sukabumi	\N	0.3904	\N	0.3904	24	f	2026-11-09 17:50:22.767734+00
1ebca862-3bd8-43fb-a79e-d246f90b9cad	kediaman-jernih-fajar	Kediaman Jernih Fajar	Bandung	\N	0.35	\N	0.35	27	f	2026-11-09 17:50:22.767734+00
41a24328-c88c-414d-9d72-46da10f41ca0	kediaman-jernih-fajar	Kediaman Jernih Fajar	Bandung Barat	\N	0.3635	\N	0.3635	26	f	2026-11-09 17:50:22.767734+00
fa0389f9-914a-4c98-8119-6a46ed7958b3	kediaman-jernih-fajar	Kediaman Jernih Fajar	Bekasi	\N	0.6596	\N	0.6596	4	t	2026-11-09 17:50:23.063039+00
33dd0941-4a2d-4d6c-ad23-0118104fc782	kediaman-jernih-fajar	Kediaman Jernih Fajar	Bogor	\N	0.525	\N	0.525	14	f	2026-11-09 17:50:23.063039+00
b50ffcf8-ee59-4a2d-8af3-8c5d351289ae	kediaman-jernih-fajar	Kediaman Jernih Fajar	Ciamis	\N	0.5115	\N	0.5115	15	f	2026-11-09 17:50:23.063039+00
8f5d03ce-8521-448c-9c4c-8020a0cb1779	kediaman-jernih-fajar	Kediaman Jernih Fajar	Cianjur	\N	0.4038	\N	0.4038	23	f	2026-11-09 17:50:23.063039+00
980be2cd-0ded-441f-9ed6-d6b751e2a8e0	kediaman-jernih-fajar	Kediaman Jernih Fajar	Cirebon	\N	0.6327	\N	0.6327	6	t	2026-11-09 17:50:23.063039+00
5e4999c3-609c-484d-9c93-e3d5df0e7cdd	kediaman-jernih-fajar	Kediaman Jernih Fajar	Garut	\N	0.3769	\N	0.3769	25	f	2026-11-09 17:50:23.063039+00
f449c103-d9b8-46df-bce2-aa2755ee4901	kediaman-jernih-fajar	Kediaman Jernih Fajar	Indramayu	\N	0.7	\N	0.7	1	t	2026-11-09 17:50:23.063039+00
deea57a3-f7c8-4844-acac-21fd7cd4a692	kediaman-jernih-fajar	Kediaman Jernih Fajar	Karawang	\N	0.6731	\N	0.6731	3	t	2026-11-09 17:50:23.063039+00
0b63f85d-8988-4f9c-9cd5-7e3405487f7c	kediaman-jernih-fajar	Kediaman Jernih Fajar	Kota Bandung	\N	0.4442	\N	0.4442	20	f	2026-11-09 17:50:23.063039+00
c5ec5d70-3034-47c8-9e74-7659d3ba901d	kediaman-jernih-fajar	Kediaman Jernih Fajar	Kota Tasikmalaya	\N	0.4577	\N	0.4577	19	f	2026-11-09 17:50:23.063039+00
fe126b59-ac06-4169-b48a-d41d67cb660e	kediaman-jernih-fajar	Kediaman Jernih Fajar	Kota Banjar	\N	0.5923	\N	0.5923	9	f	2026-11-09 17:50:23.063039+00
a3eedb91-75d1-4d38-8bf9-66e4e0508d95	kediaman-jernih-fajar	Kediaman Jernih Fajar	Kota Bekasi	\N	0.6865	\N	0.6865	2	t	2026-11-09 17:50:23.063039+00
bff1a107-91cf-4ca0-8bba-8a8eb2df5c5d	kediaman-jernih-fajar	Kediaman Jernih Fajar	Kota Bogor	\N	0.4981	\N	0.4981	16	f	2026-11-09 17:50:23.063039+00
b98fff94-5f9f-4f1c-8583-240c8162e181	kediaman-jernih-fajar	Kediaman Jernih Fajar	Kota Cimahi	\N	0.4173	\N	0.4173	22	f	2026-11-09 17:50:23.063039+00
86b3e5c1-b49e-481d-bd59-4e645c8ebe6c	kediaman-jernih-fajar	Kediaman Jernih Fajar	Kota Cirebon	\N	0.6192	\N	0.6192	7	t	2026-11-09 17:50:23.063039+00
7dd35894-9c55-45dc-abcc-4ced1d5ef4ac	kediaman-jernih-fajar	Kediaman Jernih Fajar	Kota Depok	\N	0.6462	\N	0.6462	5	t	2026-11-09 17:50:23.063039+00
c3a5a056-d791-4ecb-a63e-ff2ebd9ce1be	kediaman-jernih-fajar	Kediaman Jernih Fajar	Kuningan	\N	0.5519	\N	0.5519	12	f	2026-11-09 17:50:23.063039+00
56413622-01f8-4267-acbf-785c36cd374a	kediaman-jernih-fajar	Kediaman Jernih Fajar	Sukabumi	\N	0.4712	\N	0.4712	18	f	2026-11-09 17:50:23.063039+00
626a2685-68f9-4134-b59c-6f11a87988f8	kediaman-jernih-fajar	Kediaman Jernih Fajar	Sumedang	\N	0.5385	\N	0.5385	13	f	2026-11-09 17:50:23.063039+00
17d0ae51-a770-4ce7-a323-0f307f09287d	kediaman-jernih-fajar	Kediaman Jernih Fajar	Tasikmalaya	\N	0.4308	\N	0.4308	21	f	2026-11-09 17:50:23.063039+00
bac9f3bc-636b-4b28-9c25-c81304c2609b	kediaman-jernih-fajar	Kediaman Jernih Fajar	Majalengka	\N	0.5788	\N	0.5788	10	f	2026-11-09 17:50:23.063039+00
aa6f25a6-4b1d-4708-b1f3-04da9117f118	kediaman-jernih-fajar	Kediaman Jernih Fajar	Pangandaran	\N	0.4846	\N	0.4846	17	f	2026-11-09 17:50:23.063039+00
2f886f11-0b9e-4c5d-8389-80643f222017	kediaman-jernih-fajar	Kediaman Jernih Fajar	Purwakarta	\N	0.5654	\N	0.5654	11	f	2026-11-09 17:50:23.063039+00
3183aec1-5738-4cea-a207-ac9243852b49	kediaman-jernih-fajar	Kediaman Jernih Fajar	Subang	\N	0.6058	\N	0.6058	8	f	2026-11-09 17:50:23.063039+00
02c8fea4-b120-4d39-8f84-05c387dcad79	rumah-perspektif-lavender	Rumah Perspektif Lavender	Kota Sukabumi	0.5481	0.474	0.4548	0.4923	24	f	2026-11-09 17:50:23.063039+00
600d6723-d52f-4204-a465-5b375a739c71	rumah-perspektif-lavender	Rumah Perspektif Lavender	Bandung	0.5913	0.425	0.4654	0.4939	23	f	2026-11-09 17:50:23.063039+00
5cad6b0c-bcb2-43a4-98e7-e00b5ac1e9e9	rumah-perspektif-lavender	Rumah Perspektif Lavender	Bandung Barat	0.5048	0.4413	0.4442	0.4635	25	f	2026-11-09 17:50:23.063039+00
2163dd0d-6319-4c5a-8189-227fa06d8224	rumah-perspektif-lavender	Rumah Perspektif Lavender	Bekasi	0.4038	0.801	0.3279	0.5109	16	f	2026-11-09 17:50:23.063039+00
dfbadf73-8cfb-4111-a3bc-96437ee89a07	rumah-perspektif-lavender	Rumah Perspektif Lavender	Bogor	0.7356	0.6375	0.4019	0.5917	5	t	2026-11-09 17:50:23.063039+00
b6106500-1cb5-48a4-ad00-c26f09cd35b7	rumah-perspektif-lavender	Rumah Perspektif Lavender	Ciamis	0.6635	0.6212	0.5288	0.6045	2	t	2026-11-09 17:50:23.063039+00
085941ae-2298-457b-aef2-1f1626bc9a8c	rumah-perspektif-lavender	Rumah Perspektif Lavender	Cianjur	0.6779	0.4904	0.4865	0.5516	12	f	2026-11-09 17:50:23.063039+00
ca1250fe-bdbf-430e-9b7c-02cb7cd8a10d	rumah-perspektif-lavender	Rumah Perspektif Lavender	Cirebon	0.4615	0.7683	0.2962	0.5087	19	f	2026-11-09 17:50:23.063039+00
1927db4c-bb87-4a54-b1e5-0a2b9480b506	rumah-perspektif-lavender	Rumah Perspektif Lavender	Garut	0.6202	0.4577	0.5077	0.5285	14	f	2026-11-09 17:50:23.063039+00
5cac3aec-382f-467b-a4f2-e02b7cf1adfd	rumah-perspektif-lavender	Rumah Perspektif Lavender	Indramayu	0.375	0.85	0.275	0.5	22	f	2026-11-09 17:50:23.063039+00
d3fa8ee0-8a61-445e-beb4-0d4765e4ede5	rumah-perspektif-lavender	Rumah Perspektif Lavender	Karawang	0.3894	0.8173	0.3173	0.508	20	f	2026-11-09 17:50:23.063039+00
ccb8829f-5f40-48d1-8ab9-251e3bd75f4b	rumah-perspektif-lavender	Rumah Perspektif Lavender	Kota Bandung	0.4183	0.5394	0.4125	0.4567	26	f	2026-11-09 17:50:23.063039+00
55ec6e5f-f1f6-4231-838e-fd31d55d02f1	rumah-perspektif-lavender	Rumah Perspektif Lavender	Kota Tasikmalaya	0.7212	0.5558	0.55	0.609	1	t	2026-11-09 17:50:23.063039+00
f70d40f8-db3a-413f-a419-d4c5333d2d3b	rumah-perspektif-lavender	Rumah Perspektif Lavender	Kota Banjar	0.5625	0.7192	0.5183	0.6	3	t	2026-11-09 17:50:23.063039+00
f78ff861-29d5-4a2c-bd78-f921ec78e077	rumah-perspektif-lavender	Rumah Perspektif Lavender	Kota Bekasi	0.4471	0.8337	0.3385	0.5397	13	f	2026-11-09 17:50:23.063039+00
46e668e1-8d30-4950-b053-0228f73eb0e3	rumah-perspektif-lavender	Rumah Perspektif Lavender	Kota Bogor	0.75	0.6048	0.3913	0.5821	8	f	2026-11-09 17:50:23.063039+00
affee5ab-36d7-473f-ac8a-d2b71f45192a	rumah-perspektif-lavender	Rumah Perspektif Lavender	Kota Cimahi	0.4327	0.5067	0.4231	0.4542	27	f	2026-11-09 17:50:23.063039+00
9066d9e5-f1d0-4a18-a8b9-6811eeeb3926	rumah-perspektif-lavender	Rumah Perspektif Lavender	Kota Cirebon	0.4904	0.7519	0.2856	0.5093	18	f	2026-11-09 17:50:23.063039+00
ed0b8a16-9d1f-4a8d-8f66-aaf4d1c4ad17	rumah-perspektif-lavender	Rumah Perspektif Lavender	Kota Depok	0.6346	0.7846	0.3702	0.5965	4	t	2026-11-09 17:50:23.063039+00
110093c5-cc50-4b53-8124-0f795102b6e2	rumah-perspektif-lavender	Rumah Perspektif Lavender	Kuningan	0.5769	0.6702	0.4337	0.5603	10	f	2026-11-09 17:50:23.063039+00
b21bcb25-ad9d-4ff8-acc7-66b52ea38b97	rumah-perspektif-lavender	Rumah Perspektif Lavender	Sukabumi	0.6923	0.5721	0.4971	0.5872	7	t	2026-11-09 17:50:23.063039+00
2263c316-b9b0-4b4e-8be4-1341fcda79e7	rumah-perspektif-lavender	Rumah Perspektif Lavender	Sumedang	0.5192	0.6538	0.3596	0.5109	16	f	2026-11-09 17:50:23.063039+00
586976fe-36eb-451b-bdf1-6129d84880a1	rumah-perspektif-lavender	Rumah Perspektif Lavender	Tasikmalaya	0.649	0.5231	0.5394	0.5705	9	f	2026-11-09 17:50:23.063039+00
ecb8e0cd-11c0-43a9-8042-cd9339d55312	rumah-perspektif-lavender	Rumah Perspektif Lavender	Majalengka	0.5337	0.7029	0.349	0.5285	14	f	2026-11-09 17:50:23.063039+00
dc1a4168-f351-42e2-8f03-6504726362d9	rumah-perspektif-lavender	Rumah Perspektif Lavender	Pangandaran	0.7067	0.5885	0.476	0.5904	6	t	2026-11-09 17:50:23.063039+00
94f2ff99-3464-4dab-ac45-60e6987235de	rumah-perspektif-lavender	Rumah Perspektif Lavender	Purwakarta	0.6058	0.6865	0.3808	0.5577	11	f	2026-11-09 17:50:23.063039+00
0d799a25-4acc-48c6-9bd4-221ad3be0333	rumah-perspektif-lavender	Rumah Perspektif Lavender	Subang	0.476	0.7356	0.3067	0.5061	21	f	2026-11-09 17:50:23.063039+00
4bffe364-65ae-4e0b-87c1-2ecd4b6485cc	rumah-bayu-lestari	Rumah Bayu Lestari	Kota Sukabumi	0.5115	0.3625	0.4135	0.4292	19	f	2026-11-09 17:50:23.063039+00
785ae911-ba68-4020-a272-b1ac90598e55	rumah-bayu-lestari	Rumah Bayu Lestari	Bandung	0.5519	0.325	0.4231	0.4333	17	f	2026-11-09 17:50:23.063039+00
612cd2b1-1a15-4197-938e-f261313c1ba2	rumah-bayu-lestari	Rumah Bayu Lestari	Bandung Barat	0.4712	0.3375	0.4038	0.4042	25	f	2026-11-09 17:50:23.063039+00
203125c6-82a9-4346-b674-43c9e01133c1	rumah-bayu-lestari	Rumah Bayu Lestari	Bekasi	0.3769	0.6125	0.2981	0.4292	19	f	2026-11-09 17:50:23.063039+00
542d86e7-50b8-453b-878d-3821196b4094	rumah-bayu-lestari	Rumah Bayu Lestari	Bogor	0.6865	0.4875	0.3654	0.5131	5	t	2026-11-09 17:50:23.063039+00
34816459-f557-42ea-a000-cc6b1ac8934c	rumah-bayu-lestari	Rumah Bayu Lestari	Ciamis	0.6192	0.475	0.4808	0.525	2	t	2026-11-09 17:50:23.063039+00
663e6667-cd89-483d-ad6f-9e56f87e59d4	rumah-bayu-lestari	Rumah Bayu Lestari	Cianjur	0.6327	0.375	0.4423	0.4833	10	f	2026-11-09 17:50:23.063039+00
03840217-2f23-49a0-a86a-1978f936d381	rumah-bayu-lestari	Rumah Bayu Lestari	Cirebon	0.4308	0.5875	0.2692	0.4292	19	f	2026-11-09 17:50:23.063039+00
172185cf-b00c-4bd6-a6c1-947995481829	rumah-bayu-lestari	Rumah Bayu Lestari	Garut	0.5788	0.35	0.4615	0.4635	13	f	2026-11-09 17:50:23.063039+00
4b1755de-0609-45e1-a99d-016a2fb5fcaf	rumah-bayu-lestari	Rumah Bayu Lestari	Indramayu	0.35	0.65	0.25	0.4167	24	f	2026-11-09 17:50:23.063039+00
756128af-44ae-49bf-9f35-dac025f60919	rumah-bayu-lestari	Rumah Bayu Lestari	Karawang	0.3635	0.625	0.2885	0.4256	23	f	2026-11-09 17:50:23.063039+00
3633d333-e242-4d2d-ab2c-627ef36233ea	rumah-bayu-lestari	Rumah Bayu Lestari	Kota Bandung	0.3904	0.4125	0.375	0.3926	26	f	2026-11-09 17:50:23.063039+00
9878bc6d-0428-4ceb-8bc9-e60c0e8cd539	rumah-bayu-lestari	Rumah Bayu Lestari	Kota Tasikmalaya	0.6731	0.425	0.5	0.5327	1	t	2026-11-09 17:50:23.063039+00
6f36872c-f912-41ea-b6b1-10b21e084077	rumah-bayu-lestari	Rumah Bayu Lestari	Kota Banjar	0.525	0.55	0.4712	0.5154	3	t	2026-11-09 17:50:23.063039+00
bec90624-9ad7-4236-b84e-93ae160f013f	rumah-bayu-lestari	Rumah Bayu Lestari	Kota Bekasi	0.4173	0.6375	0.3077	0.4542	14	f	2026-11-09 17:50:23.063039+00
3b7f3af2-68df-4ed1-a596-2e7b6e5ffc7a	rumah-bayu-lestari	Rumah Bayu Lestari	Kota Bogor	0.7	0.4625	0.3558	0.5061	8	f	2026-11-09 17:50:23.063039+00
8fef74c5-8baa-44c2-8612-39dc84ff76fa	rumah-bayu-lestari	Rumah Bayu Lestari	Kota Cimahi	0.4038	0.3875	0.3846	0.392	27	f	2026-11-09 17:50:23.063039+00
d77797af-92cb-4124-8732-5333f8e08d3f	rumah-bayu-lestari	Rumah Bayu Lestari	Kota Cirebon	0.4577	0.575	0.2596	0.4308	18	f	2026-11-09 17:50:23.063039+00
b493a1b5-33c0-4a79-81ea-f6f4b85ac85e	rumah-bayu-lestari	Rumah Bayu Lestari	Kota Depok	0.5923	0.6	0.3365	0.5096	7	t	2026-11-09 17:50:23.063039+00
e6693973-8a15-405f-b5b4-b696a0401ee3	rumah-bayu-lestari	Rumah Bayu Lestari	Kuningan	0.5385	0.5125	0.3942	0.4817	11	f	2026-11-09 17:50:23.063039+00
4bb8603d-b7b5-4977-ba1d-e115d5f02c36	rumah-bayu-lestari	Rumah Bayu Lestari	Sukabumi	0.6462	0.4375	0.4519	0.5119	6	t	2026-11-09 17:50:23.063039+00
b35337ec-655d-41a4-976e-f6bba3e32b7a	rumah-bayu-lestari	Rumah Bayu Lestari	Sumedang	0.4846	0.5	0.3269	0.4372	16	f	2026-11-09 17:50:23.063039+00
a701bcb9-67e5-41c3-8561-f43f43c13a73	rumah-bayu-lestari	Rumah Bayu Lestari	Tasikmalaya	0.6058	0.4	0.4904	0.4987	9	f	2026-11-09 17:50:23.063039+00
2b40a522-e5a8-41ae-804c-2ae96c125413	rumah-bayu-lestari	Rumah Bayu Lestari	Majalengka	0.4981	0.5375	0.3173	0.451	15	f	2026-11-09 17:50:23.063039+00
7aafadca-c4dd-4756-8361-be31b572467b	rumah-bayu-lestari	Rumah Bayu Lestari	Pangandaran	0.6596	0.45	0.4327	0.5141	4	t	2026-11-09 17:50:23.063039+00
c0674909-b21a-497c-becf-2f2d1ffc9dc1	rumah-bayu-lestari	Rumah Bayu Lestari	Purwakarta	0.5654	0.525	0.3462	0.4788	12	f	2026-11-09 17:50:23.063039+00
c7848086-ae43-431e-b75e-95cb0fcc0a1e	rumah-bayu-lestari	Rumah Bayu Lestari	Subang	0.4442	0.5625	0.2788	0.4285	22	f	2026-11-09 17:50:23.063039+00
fd347741-3925-4d05-b121-2cde72117d43	rumah-gudang-samudra	Rumah Gudang Samudra	Kota Sukabumi	\N	0.3067	0.3928	0.3498	24	f	2026-11-09 17:50:23.063039+00
c0c2794c-7cec-4634-b945-c47c4c880d12	rumah-gudang-samudra	Rumah Gudang Samudra	Bandung	\N	0.275	0.4019	0.3385	26	f	2026-11-09 17:50:23.063039+00
61bfe07c-33ca-4335-8161-e09845a6e543	rumah-gudang-samudra	Rumah Gudang Samudra	Bandung Barat	\N	0.2856	0.3837	0.3346	27	f	2026-11-09 17:50:23.063039+00
9e1a5f62-957c-49da-ac30-c7fedf95d03b	rumah-gudang-samudra	Rumah Gudang Samudra	Bekasi	\N	0.5183	0.2832	0.4007	9	f	2026-11-09 17:50:23.063039+00
ec8bfaf2-8dea-4c61-835e-81e95e9835e6	rumah-gudang-samudra	Rumah Gudang Samudra	Bogor	\N	0.4125	0.3471	0.3798	14	f	2026-11-09 17:50:23.063039+00
24b2344a-2ef5-4565-91ef-2cc984848939	rumah-gudang-samudra	Rumah Gudang Samudra	Ciamis	\N	0.4019	0.4567	0.4293	2	t	2026-11-09 17:50:23.063039+00
35fa0df7-3534-4326-88a0-59f537b2fbd0	rumah-gudang-samudra	Rumah Gudang Samudra	Cianjur	\N	0.3173	0.4202	0.3687	18	f	2026-11-09 17:50:23.063039+00
03966c63-c7c7-45b2-b0f8-10340f50c58b	rumah-gudang-samudra	Rumah Gudang Samudra	Cirebon	\N	0.4971	0.2558	0.3764	16	f	2026-11-09 17:50:23.063039+00
08ca7634-951d-498f-9d3c-a24293f09309	rumah-gudang-samudra	Rumah Gudang Samudra	Garut	\N	0.2962	0.4385	0.3673	19	f	2026-11-09 17:50:23.063039+00
0010f8e3-6dca-4990-973e-7af6ffa9f927	rumah-gudang-samudra	Rumah Gudang Samudra	Indramayu	\N	0.55	0.2375	0.3938	12	f	2026-11-09 17:50:23.063039+00
297e384d-5f95-4cd1-b96e-0b728534b440	rumah-gudang-samudra	Rumah Gudang Samudra	Karawang	\N	0.5288	0.274	0.4014	8	f	2026-11-09 17:50:23.063039+00
49e0c716-51bc-41e3-ad39-fc8a12501678	rumah-gudang-samudra	Rumah Gudang Samudra	Kota Bandung	\N	0.349	0.3562	0.3526	23	f	2026-11-09 17:50:23.063039+00
0e5f8bcb-f194-4208-a417-9726167b3ccc	rumah-gudang-samudra	Rumah Gudang Samudra	Kota Tasikmalaya	\N	0.3596	0.475	0.4173	3	t	2026-11-09 17:50:23.063039+00
b637492b-f3f7-44be-96e3-be4cb9a2ea91	rumah-gudang-samudra	Rumah Gudang Samudra	Kota Banjar	\N	0.4654	0.4476	0.4565	1	t	2026-11-09 17:50:23.063039+00
7281c9b2-1a99-4ce9-ae3a-1b05e31d0ded	rumah-gudang-samudra	Rumah Gudang Samudra	Kota Bekasi	\N	0.5394	0.2923	0.4159	4	t	2026-11-09 17:50:23.063039+00
03e8d090-f8af-4e61-acd5-a98b67ab19bd	rumah-gudang-samudra	Rumah Gudang Samudra	Kota Bogor	\N	0.3913	0.338	0.3647	22	f	2026-11-09 17:50:23.063039+00
a368bcc3-d751-440f-a876-0d70f993be31	rumah-gudang-samudra	Rumah Gudang Samudra	Kota Cimahi	\N	0.3279	0.3654	0.3466	25	f	2026-11-09 17:50:23.063039+00
b181e6d1-d08d-4806-bff9-19d9ef323c85	rumah-gudang-samudra	Rumah Gudang Samudra	Kota Cirebon	\N	0.4865	0.2466	0.3666	21	f	2026-11-09 17:50:23.063039+00
655a3bce-4563-4ec5-8718-0f0fa77f69c4	rumah-gudang-samudra	Rumah Gudang Samudra	Kota Depok	\N	0.5077	0.3197	0.4137	5	t	2026-11-09 17:50:23.063039+00
145ec699-96b3-4a8a-9f0f-da1df4af74ed	rumah-gudang-samudra	Rumah Gudang Samudra	Kuningan	\N	0.4337	0.3745	0.4041	6	t	2026-11-09 17:50:23.063039+00
89f9fabe-2773-4f1c-b88a-424e67824692	rumah-gudang-samudra	Rumah Gudang Samudra	Sukabumi	\N	0.3702	0.4293	0.3998	10	f	2026-11-09 17:50:23.063039+00
441b7407-323f-40c8-ab34-4f1d2d149332	rumah-gudang-samudra	Rumah Gudang Samudra	Sumedang	\N	0.4231	0.3106	0.3668	20	f	2026-11-09 17:50:23.063039+00
c18baa78-2133-4de2-ba1a-f0bff901e7fc	rumah-gudang-samudra	Rumah Gudang Samudra	Tasikmalaya	\N	0.3385	0.4659	0.4022	7	t	2026-11-09 17:50:23.063039+00
f78d901b-1087-4f2a-8525-d578d482f07c	rumah-gudang-samudra	Rumah Gudang Samudra	Majalengka	\N	0.4548	0.3014	0.3781	15	f	2026-11-09 17:50:23.063039+00
10a53679-18fb-4b4f-b12b-6e5cb5cec167	rumah-gudang-samudra	Rumah Gudang Samudra	Pangandaran	\N	0.3808	0.4111	0.3959	11	f	2026-11-09 17:50:23.063039+00
abefab0a-adfc-436b-bcec-231b542843ca	rumah-gudang-samudra	Rumah Gudang Samudra	Purwakarta	\N	0.4442	0.3288	0.3865	13	f	2026-11-09 17:50:23.063039+00
f925da28-9555-4e54-9a6e-22b6cfd6bb5a	rumah-gudang-samudra	Rumah Gudang Samudra	Subang	\N	0.476	0.2649	0.3704	17	f	2026-11-09 17:50:23.063039+00
4ed49bc2-57ac-4970-add5-5f6f33b34fea	rumah-putih-bintang	Rumah Putih Bintang	Kota Sukabumi	0.6942	\N	0.2481	0.4712	15	f	2026-11-09 17:50:23.063039+00
b6baeddb-131a-4c60-9969-46d3cd14fbef	rumah-putih-bintang	Rumah Putih Bintang	Bandung	0.749	\N	0.2538	0.5014	11	f	2026-11-09 17:50:23.063039+00
6c3429db-3383-4c41-8a60-7347958bb5b7	rumah-putih-bintang	Rumah Putih Bintang	Bandung Barat	0.6394	\N	0.2423	0.4409	16	f	2026-11-09 17:50:23.063039+00
53e08ff4-37d1-41d1-8a8e-5258b3a9bc36	rumah-putih-bintang	Rumah Putih Bintang	Bekasi	0.5115	\N	0.1788	0.3452	25	f	2026-11-09 17:50:23.063039+00
b978aee2-d1b2-40f1-b3d0-fef17c074378	rumah-putih-bintang	Rumah Putih Bintang	Bogor	0.9317	\N	0.2192	0.5755	4	t	2026-11-09 17:50:23.063039+00
6eeb7771-fcf0-42df-8db6-0774493daa05	rumah-putih-bintang	Rumah Putih Bintang	Ciamis	0.8404	\N	0.2885	0.5644	6	t	2026-11-09 17:50:23.063039+00
050bca0c-c6d1-4ad3-a686-ad527366e66d	rumah-putih-bintang	Rumah Putih Bintang	Cianjur	0.8587	\N	0.2654	0.562	7	t	2026-11-09 17:50:23.063039+00
67892fd5-88ea-42cf-bcac-1e2fd16c5677	rumah-putih-bintang	Rumah Putih Bintang	Cirebon	0.5846	\N	0.1615	0.3731	24	f	2026-11-09 17:50:23.063039+00
9b2adee7-5ec2-4656-9073-8c9dc0a5cda3	rumah-putih-bintang	Rumah Putih Bintang	Garut	0.7856	\N	0.2769	0.5312	9	f	2026-11-09 17:50:23.063039+00
f5bb1d7d-c23f-4e03-8d76-bf91d5c74f82	rumah-putih-bintang	Rumah Putih Bintang	Indramayu	0.475	\N	0.15	0.3125	27	f	2026-11-09 17:50:23.063039+00
4e7397db-75c9-4753-b29b-661d58275120	rumah-putih-bintang	Rumah Putih Bintang	Karawang	0.4933	\N	0.1731	0.3332	26	f	2026-11-09 17:50:23.063039+00
c61ee3a1-86e8-4755-bf97-7b40cbac222d	rumah-putih-bintang	Rumah Putih Bintang	Kota Bandung	0.5298	\N	0.225	0.3774	22	f	2026-11-09 17:50:23.063039+00
9efa5fbd-c939-4f7f-a748-e64dbc30c2c4	rumah-putih-bintang	Rumah Putih Bintang	Kota Tasikmalaya	0.9135	\N	0.3	0.6067	1	t	2026-11-09 17:50:23.063039+00
0e18cdd6-5ef7-4011-9483-4c8ab0d9904d	rumah-putih-bintang	Rumah Putih Bintang	Kota Banjar	0.7125	\N	0.2827	0.4976	12	f	2026-11-09 17:50:23.063039+00
c03e9c3a-0078-4281-8cf8-eed83f85bd97	rumah-putih-bintang	Rumah Putih Bintang	Kota Bekasi	0.5663	\N	0.1846	0.3755	23	f	2026-11-09 17:50:23.063039+00
4f2682ba-c28d-43a9-8ee2-72220e700ca7	rumah-putih-bintang	Rumah Putih Bintang	Kota Bogor	0.95	\N	0.2135	0.5817	2	t	2026-11-09 17:50:23.063039+00
befe0e34-1b24-45be-ba56-cbb63ef749a7	rumah-putih-bintang	Rumah Putih Bintang	Kota Cimahi	0.5481	\N	0.2308	0.3894	19	f	2026-11-09 17:50:23.063039+00
01673bcb-3b42-401d-8590-009963cd7977	rumah-putih-bintang	Rumah Putih Bintang	Kota Cirebon	0.6212	\N	0.1558	0.3885	20	f	2026-11-09 17:50:23.063039+00
ed475381-37c6-4d77-8d4d-a709bc47ccd5	rumah-putih-bintang	Rumah Putih Bintang	Kota Depok	0.8038	\N	0.2019	0.5029	10	f	2026-11-09 17:50:23.063039+00
416db14c-2ba1-4c83-8184-59791eb4878c	rumah-putih-bintang	Rumah Putih Bintang	Kuningan	0.7308	\N	0.2365	0.4837	14	f	2026-11-09 17:50:23.063039+00
bc85a287-8491-4e34-8a39-e9033b16035c	rumah-putih-bintang	Rumah Putih Bintang	Sukabumi	0.8769	\N	0.2712	0.574	5	t	2026-11-09 17:50:23.063039+00
35d30b7a-772a-455d-9a68-1b34fdf93df5	rumah-putih-bintang	Rumah Putih Bintang	Sumedang	0.6577	\N	0.1962	0.4269	18	f	2026-11-09 17:50:23.063039+00
8621dee6-0c6d-45bc-b69b-c7cbd1216586	rumah-putih-bintang	Rumah Putih Bintang	Tasikmalaya	0.8221	\N	0.2942	0.5582	8	f	2026-11-09 17:50:23.063039+00
3f6ba883-9b1f-43f1-962a-7f7896143708	rumah-putih-bintang	Rumah Putih Bintang	Majalengka	0.676	\N	0.1904	0.4332	17	f	2026-11-09 17:50:23.063039+00
9f738bcc-4fae-4a4f-bf12-d33a3342c857	rumah-putih-bintang	Rumah Putih Bintang	Pangandaran	0.8952	\N	0.2596	0.5774	3	t	2026-11-09 17:50:23.063039+00
9c857fd6-aa88-4482-aa49-2153b27ef7ed	rumah-putih-bintang	Rumah Putih Bintang	Purwakarta	0.7673	\N	0.2077	0.4875	13	f	2026-11-09 17:50:23.063039+00
9dc776fa-1469-4a11-92d8-c5a10a932bbb	rumah-putih-bintang	Rumah Putih Bintang	Subang	0.6029	\N	0.1673	0.3851	21	f	2026-11-09 17:50:23.063039+00
b1392dbf-15ea-4cce-8e8b-8f6414b79c98	kediaman-bidang-teratai	Kediaman Bidang Teratai	Kota Sukabumi	0.4385	0.2231	\N	0.3308	24	f	2026-11-09 17:50:23.063039+00
e27a6f1d-9409-4edb-aef1-20fd6a011973	kediaman-bidang-teratai	Kediaman Bidang Teratai	Bandung	0.4731	0.2	\N	0.3365	23	f	2026-11-09 17:50:23.063039+00
4d78f2fb-9fcd-4e6d-974c-c071c73fd452	kediaman-bidang-teratai	Kediaman Bidang Teratai	Bandung Barat	0.4038	0.2077	\N	0.3058	25	f	2026-11-09 17:50:23.063039+00
27ee436a-8952-43fd-8387-f4f5701e9fef	kediaman-bidang-teratai	Kediaman Bidang Teratai	Bekasi	0.3231	0.3769	\N	0.35	20	f	2026-11-09 17:50:23.063039+00
dbc6cd47-3185-4634-a225-5b7eab55665c	kediaman-bidang-teratai	Kediaman Bidang Teratai	Bogor	0.5885	0.3	\N	0.4442	1	t	2026-11-09 17:50:23.063039+00
93730ec3-f724-4b0a-9974-8115697c83fd	kediaman-bidang-teratai	Kediaman Bidang Teratai	Ciamis	0.5308	0.2923	\N	0.4115	6	t	2026-11-09 17:50:23.063039+00
62c7e210-6bea-4ff1-be34-f200b287d41d	kediaman-bidang-teratai	Kediaman Bidang Teratai	Cianjur	0.5423	0.2308	\N	0.3865	11	f	2026-11-09 17:50:23.063039+00
a1347b03-7cee-40d6-8bbc-f1009a0d9942	kediaman-bidang-teratai	Kediaman Bidang Teratai	Cirebon	0.3692	0.3615	\N	0.3654	16	f	2026-11-09 17:50:23.063039+00
6f050940-5571-4f4f-ab16-91cb744ac88e	kediaman-bidang-teratai	Kediaman Bidang Teratai	Garut	0.4962	0.2154	\N	0.3558	19	f	2026-11-09 17:50:23.063039+00
1c6a5667-5f4d-4854-88c9-c56804b6842f	kediaman-bidang-teratai	Kediaman Bidang Teratai	Indramayu	0.3	0.4	\N	0.35	20	f	2026-11-09 17:50:23.063039+00
3750a608-1fad-4f43-b63b-d44cd9f786cb	kediaman-bidang-teratai	Kediaman Bidang Teratai	Karawang	0.3115	0.3846	\N	0.3481	22	f	2026-11-09 17:50:23.063039+00
f0aad7be-fc3b-4d8f-b04b-a2bc19de46bd	kediaman-bidang-teratai	Kediaman Bidang Teratai	Kota Bandung	0.3346	0.2538	\N	0.2942	26	f	2026-11-09 17:50:23.063039+00
08d32929-a11b-455d-b9ac-a6f8306fb872	kediaman-bidang-teratai	Kediaman Bidang Teratai	Kota Tasikmalaya	0.5769	0.2615	\N	0.4192	5	t	2026-11-09 17:50:23.063039+00
a0965912-7d56-4621-af29-b6de5c9746d5	kediaman-bidang-teratai	Kediaman Bidang Teratai	Kota Banjar	0.45	0.3385	\N	0.3942	9	f	2026-11-09 17:50:23.063039+00
89cd105f-b585-4051-9ce0-f17e45f76498	kediaman-bidang-teratai	Kediaman Bidang Teratai	Kota Bekasi	0.3577	0.3923	\N	0.375	14	f	2026-11-09 17:50:23.063039+00
a322366b-0557-48de-8637-06350c0f70a2	kediaman-bidang-teratai	Kediaman Bidang Teratai	Kota Bogor	0.6	0.2846	\N	0.4423	2	t	2026-11-09 17:50:23.063039+00
78138978-25ac-4495-9e9b-f71d59cc7e68	kediaman-bidang-teratai	Kediaman Bidang Teratai	Kota Cimahi	0.3462	0.2385	\N	0.2923	27	f	2026-11-09 17:50:23.063039+00
3ecec461-5bcb-4ad0-9b6e-ca8397841115	kediaman-bidang-teratai	Kediaman Bidang Teratai	Kota Cirebon	0.3923	0.3538	\N	0.3731	15	f	2026-11-09 17:50:23.063039+00
951f9ead-1ffa-46de-b0b5-56c3f6a9b2ee	kediaman-bidang-teratai	Kediaman Bidang Teratai	Kota Depok	0.5077	0.3692	\N	0.4385	3	t	2026-11-09 17:50:23.063039+00
57de9699-5410-4c96-a46d-a36ea5b83f89	kediaman-bidang-teratai	Kediaman Bidang Teratai	Kuningan	0.4615	0.3154	\N	0.3885	10	f	2026-11-09 17:50:23.063039+00
f3e41bc4-f70c-4f30-815f-bdaf646ccd14	kediaman-bidang-teratai	Kediaman Bidang Teratai	Sukabumi	0.5538	0.2692	\N	0.4115	6	t	2026-11-09 17:50:23.063039+00
b8d97c73-0176-4e9e-a237-acee62540b1d	kediaman-bidang-teratai	Kediaman Bidang Teratai	Sumedang	0.4154	0.3077	\N	0.3615	18	f	2026-11-09 17:50:23.063039+00
c043b2e0-4ac7-4bee-b766-712599291fa4	kediaman-bidang-teratai	Kediaman Bidang Teratai	Tasikmalaya	0.5192	0.2462	\N	0.3827	12	f	2026-11-09 17:50:23.063039+00
1c8558c1-9e76-45b7-b45a-96c8ed2ca38e	kediaman-bidang-teratai	Kediaman Bidang Teratai	Majalengka	0.4269	0.3308	\N	0.3788	13	f	2026-11-09 17:50:23.063039+00
8f3426c8-2f67-4fa7-82ae-1643487714c5	kediaman-bidang-teratai	Kediaman Bidang Teratai	Pangandaran	0.5654	0.2769	\N	0.4212	4	t	2026-11-09 17:50:23.063039+00
97c9e27d-777e-49a9-a8cb-cfa6683b7d27	kediaman-bidang-teratai	Kediaman Bidang Teratai	Purwakarta	0.4846	0.3231	\N	0.4038	8	f	2026-11-09 17:50:23.063039+00
52922195-c619-4d2f-9d8b-6aed4cf1d48f	kediaman-bidang-teratai	Kediaman Bidang Teratai	Subang	0.3808	0.3462	\N	0.3635	17	f	2026-11-09 17:50:23.063039+00
900e850a-3edf-43dd-b5db-7dd565428bd6	kediaman-jernih-surya	Kediaman Jernih Surya	Kota Sukabumi	0.5115	0.3625	\N	0.437	24	f	2026-11-09 17:50:23.063039+00
09256b75-70f9-4438-9ab7-e758d9cb8885	kediaman-jernih-surya	Kediaman Jernih Surya	Bandung	0.5519	0.325	\N	0.4385	23	f	2026-11-09 17:50:23.063039+00
12553086-4e99-4516-a2e8-50fd14da3998	kediaman-jernih-surya	Kediaman Jernih Surya	Bandung Barat	0.4712	0.3375	\N	0.4043	25	f	2026-11-09 17:50:23.063039+00
8483661e-f9a9-437a-9b59-55d9799e9fc2	kediaman-jernih-surya	Kediaman Jernih Surya	Bekasi	0.3769	0.6125	\N	0.4947	19	f	2026-11-09 17:50:23.063039+00
b5fdc321-823b-495b-8287-15809bfa447a	kediaman-jernih-surya	Kediaman Jernih Surya	Bogor	0.6865	0.4875	\N	0.587	2	t	2026-11-09 17:50:23.063039+00
89771a41-b278-4f2f-a517-194f3a766587	kediaman-jernih-surya	Kediaman Jernih Surya	Ciamis	0.6192	0.475	\N	0.5471	6	t	2026-11-09 17:50:23.063039+00
c4b2f0b6-5579-4557-9981-69ddaad882b0	kediaman-jernih-surya	Kediaman Jernih Surya	Cianjur	0.6327	0.375	\N	0.5038	15	f	2026-11-09 17:50:23.063039+00
5d88b96d-e80e-4cf0-9037-5d45c5c28667	kediaman-jernih-surya	Kediaman Jernih Surya	Cirebon	0.4308	0.5875	\N	0.5091	14	f	2026-11-09 17:50:23.063039+00
0f4e5d78-d108-4afb-b090-45a4b864bb3f	kediaman-jernih-surya	Kediaman Jernih Surya	Garut	0.5788	0.35	\N	0.4644	22	f	2026-11-09 17:50:23.063039+00
e1f669c2-56b2-44c6-8ad3-ee9f4cdbbf3f	kediaman-jernih-surya	Kediaman Jernih Surya	Indramayu	0.35	0.65	\N	0.5	18	f	2026-11-09 17:50:23.063039+00
c007d6ea-aedf-4656-8bcb-1f2487eaedea	kediaman-jernih-surya	Kediaman Jernih Surya	Karawang	0.3635	0.625	\N	0.4942	20	f	2026-11-09 17:50:23.063039+00
a15d33ea-0ab0-49e9-bd2c-74a1581dc9d8	kediaman-jernih-surya	Kediaman Jernih Surya	Kota Bandung	0.3904	0.4125	\N	0.4014	26	f	2026-11-09 17:50:23.063039+00
4a3636f7-45c5-43c5-8a8d-7c0a47b0ddf9	kediaman-jernih-surya	Kediaman Jernih Surya	Kota Tasikmalaya	0.6731	0.425	\N	0.549	5	t	2026-11-09 17:50:23.063039+00
a3374e51-e00d-4d24-b316-ede9e65f5aee	kediaman-jernih-surya	Kediaman Jernih Surya	Kota Banjar	0.525	0.55	\N	0.5375	9	f	2026-11-09 17:50:23.063039+00
61129788-8317-4e4f-ae69-d9588fb5f97d	kediaman-jernih-surya	Kediaman Jernih Surya	Kota Bekasi	0.4173	0.6375	\N	0.5274	10	f	2026-11-09 17:50:23.063039+00
a7d95f34-16ad-4774-ba4b-920c5b63933d	kediaman-jernih-surya	Kediaman Jernih Surya	Kota Bogor	0.7	0.4625	\N	0.5812	3	t	2026-11-09 17:50:23.063039+00
8ece7d65-bf90-4b3b-bd53-01bd4c033e87	kediaman-jernih-surya	Kediaman Jernih Surya	Kota Cimahi	0.4038	0.3875	\N	0.3957	27	f	2026-11-09 17:50:23.063039+00
12c80eaf-7e5a-4c3a-9a7a-277a3f558ba2	kediaman-jernih-surya	Kediaman Jernih Surya	Kota Cirebon	0.4577	0.575	\N	0.5163	13	f	2026-11-09 17:50:23.063039+00
291cd9b8-dc94-4b4f-a789-40ee53051125	kediaman-jernih-surya	Kediaman Jernih Surya	Kota Depok	0.5923	0.6	\N	0.5962	1	t	2026-11-09 17:50:23.063039+00
a424e57e-121c-44eb-9309-b82b42155da2	kediaman-jernih-surya	Kediaman Jernih Surya	Kuningan	0.5385	0.5125	\N	0.5255	11	f	2026-11-09 17:50:23.063039+00
be095ec2-bdf4-4094-948c-8e5c920ffbdf	kediaman-jernih-surya	Kediaman Jernih Surya	Sukabumi	0.6462	0.4375	\N	0.5418	8	f	2026-11-09 17:50:23.063039+00
7770a296-1aa5-4583-ae0f-8cf48c959fdc	kediaman-jernih-surya	Kediaman Jernih Surya	Sumedang	0.4846	0.5	\N	0.4923	21	f	2026-11-09 17:50:23.063039+00
4ec215cd-9375-4535-8c74-e02111b7c114	kediaman-jernih-surya	Kediaman Jernih Surya	Tasikmalaya	0.6058	0.4	\N	0.5029	17	f	2026-11-09 17:50:23.063039+00
8a5e177d-b4bf-4707-b805-22ee0a6d423e	kediaman-jernih-surya	Kediaman Jernih Surya	Majalengka	0.4981	0.5375	\N	0.5178	12	f	2026-11-09 17:50:23.063039+00
2be44b60-6bef-4e56-bfe5-b9d8a2c9011c	kediaman-jernih-surya	Kediaman Jernih Surya	Pangandaran	0.6596	0.45	\N	0.5548	4	t	2026-11-09 17:50:23.063039+00
c8f7960b-9ea4-44ce-b835-d6cd3383f7df	kediaman-jernih-surya	Kediaman Jernih Surya	Purwakarta	0.5654	0.525	\N	0.5452	7	t	2026-11-09 17:50:23.063039+00
b25f4e95-94eb-4349-a35f-29fb4e5e5669	kediaman-jernih-surya	Kediaman Jernih Surya	Subang	0.4442	0.5625	\N	0.5034	16	f	2026-11-09 17:50:23.063039+00
81e107fc-25f4-4333-893f-1f985e06b614	griya-cemara-telaga	Griya Cemara Telaga	Kota Sukabumi	0.5481	0.3067	0.4548	0.4365	17	f	2026-11-09 17:50:23.063039+00
bcfdbb58-c1a2-4070-bd34-07848b8841dc	griya-cemara-telaga	Griya Cemara Telaga	Bandung	0.5913	0.275	0.4654	0.4439	15	f	2026-11-09 17:50:23.063039+00
d7e1a375-8376-4e05-9b8b-e36d9373992d	griya-cemara-telaga	Griya Cemara Telaga	Bandung Barat	0.5048	0.2856	0.4442	0.4115	24	f	2026-11-09 17:50:23.063039+00
14fa9e66-a64d-4b6a-a9c5-b6c202db54b5	griya-cemara-telaga	Griya Cemara Telaga	Bekasi	0.4038	0.5183	0.3279	0.4167	22	f	2026-11-09 17:50:23.063039+00
dae44297-04b5-495a-801f-0074ac97bdb0	griya-cemara-telaga	Griya Cemara Telaga	Bogor	0.7356	0.4125	0.4019	0.5167	5	t	2026-11-09 17:50:23.063039+00
5dff9500-4504-4a9c-a55f-0ee0463bf86d	griya-cemara-telaga	Griya Cemara Telaga	Ciamis	0.6635	0.4019	0.5288	0.5314	2	t	2026-11-09 17:50:23.063039+00
e5da4f42-1840-4de5-99a8-141821aaa404	griya-cemara-telaga	Griya Cemara Telaga	Cianjur	0.6779	0.3173	0.4865	0.4939	10	f	2026-11-09 17:50:23.063039+00
9a150546-a989-459d-94e2-b89f14210988	griya-cemara-telaga	Griya Cemara Telaga	Cirebon	0.4615	0.4971	0.2962	0.4183	21	f	2026-11-09 17:50:23.063039+00
3fd5aa3d-d388-4bd7-9850-12bd89561451	griya-cemara-telaga	Griya Cemara Telaga	Garut	0.6202	0.2962	0.5077	0.4747	13	f	2026-11-09 17:50:23.063039+00
c4b5120f-ac81-403d-9b10-bb9ac46ad3d5	griya-cemara-telaga	Griya Cemara Telaga	Indramayu	0.375	0.55	0.275	0.4	25	f	2026-11-09 17:50:23.063039+00
593575d0-5a78-4596-a780-0e3105d2f5cd	griya-cemara-telaga	Griya Cemara Telaga	Karawang	0.3894	0.5288	0.3173	0.4119	23	f	2026-11-09 17:50:23.063039+00
649875bd-11cc-41bc-9462-9f2dcfef1e57	griya-cemara-telaga	Griya Cemara Telaga	Kota Bandung	0.4183	0.349	0.4125	0.3933	27	f	2026-11-09 17:50:23.063039+00
5ac4059d-ad3a-40fc-b19c-b328e2806e2f	griya-cemara-telaga	Griya Cemara Telaga	Kota Tasikmalaya	0.7212	0.3596	0.55	0.5436	1	t	2026-11-09 17:50:23.063039+00
f07794a2-9787-4723-b91a-48a09bcb276e	griya-cemara-telaga	Griya Cemara Telaga	Kota Banjar	0.5625	0.4654	0.5183	0.5154	6	t	2026-11-09 17:50:23.063039+00
268135e9-4b1d-4a83-9547-8ef74eb0a634	griya-cemara-telaga	Griya Cemara Telaga	Kota Bekasi	0.4471	0.5394	0.3385	0.4417	16	f	2026-11-09 17:50:23.063039+00
69d0fdab-2937-47a3-9b98-5cf2c0cb2761	griya-cemara-telaga	Griya Cemara Telaga	Kota Bogor	0.75	0.3913	0.3913	0.5109	7	t	2026-11-09 17:50:23.063039+00
1a2352f5-6a7a-43e4-8d0c-8a4ba7615447	griya-cemara-telaga	Griya Cemara Telaga	Kota Cimahi	0.4327	0.3279	0.4231	0.3946	26	f	2026-11-09 17:50:23.063039+00
6f42371a-7fd9-4e37-bc75-86a7709b543e	griya-cemara-telaga	Griya Cemara Telaga	Kota Cirebon	0.4904	0.4865	0.2856	0.4208	19	f	2026-11-09 17:50:23.063039+00
96557548-b657-468e-857e-f11ddc991921	griya-cemara-telaga	Griya Cemara Telaga	Kota Depok	0.6346	0.5077	0.3702	0.5042	9	f	2026-11-09 17:50:23.063039+00
c6c4361d-2571-45a1-82ed-db49711cf198	griya-cemara-telaga	Griya Cemara Telaga	Kuningan	0.5769	0.4337	0.4337	0.4814	11	f	2026-11-09 17:50:23.063039+00
bd0497e2-80a1-4bb3-88d0-0c6129a38459	griya-cemara-telaga	Griya Cemara Telaga	Sukabumi	0.6923	0.3702	0.4971	0.5199	4	t	2026-11-09 17:50:23.063039+00
60ce7c69-4519-4c0a-a833-3cbfb5f031f3	griya-cemara-telaga	Griya Cemara Telaga	Sumedang	0.5192	0.4231	0.3596	0.434	18	f	2026-11-09 17:50:23.063039+00
8f6dcaca-47d4-474c-b0ab-8d34843f5b95	griya-cemara-telaga	Griya Cemara Telaga	Tasikmalaya	0.649	0.3385	0.5394	0.509	8	f	2026-11-09 17:50:23.063039+00
3952f75d-f774-4336-aee4-f63cb3ef8869	griya-cemara-telaga	Griya Cemara Telaga	Majalengka	0.5337	0.4548	0.349	0.4458	14	f	2026-11-09 17:50:23.063039+00
fe8a34bb-8a67-46bc-b0dc-0f3843652aab	griya-cemara-telaga	Griya Cemara Telaga	Pangandaran	0.7067	0.3808	0.476	0.5212	3	t	2026-11-09 17:50:23.063039+00
0eb94268-fa14-4a33-ab65-e46f431f3c81	griya-cemara-telaga	Griya Cemara Telaga	Purwakarta	0.6058	0.4442	0.3808	0.4769	12	f	2026-11-09 17:50:23.063039+00
c585f361-4a44-4023-8595-9d5cb688b85a	griya-cemara-telaga	Griya Cemara Telaga	Subang	0.476	0.476	0.3067	0.4196	20	f	2026-11-09 17:50:23.063039+00
973c6e73-ab18-4af8-8ec8-888f08f90e4b	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Kota Sukabumi	0.3288	0.474	0.5582	0.4537	23	f	2026-11-09 17:50:23.063039+00
5832da25-8584-4c71-bfcb-f276c1caedcb	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Bandung	0.3548	0.425	0.5712	0.4503	24	f	2026-11-09 17:50:23.063039+00
7d7f3557-e69a-4aa5-a4e3-1669888f9fe0	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Bandung Barat	0.3029	0.4413	0.5452	0.4298	26	f	2026-11-09 17:50:23.063039+00
538e6985-b069-41e0-84ae-f4d4fe4d098c	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Bekasi	0.2423	0.801	0.4024	0.4819	16	f	2026-11-09 17:50:23.063039+00
47c2b974-56d0-4d4c-adbf-556c53fac927	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Bogor	0.4413	0.6375	0.4933	0.524	8	f	2026-11-09 17:50:23.063039+00
dac83590-e490-4d43-ab7f-ee7140ad093f	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Ciamis	0.3981	0.6212	0.649	0.5561	2	t	2026-11-09 17:50:23.063039+00
3d31e1cc-b391-427c-9ef0-4434e4997dff	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Cianjur	0.4067	0.4904	0.5971	0.4981	13	f	2026-11-09 17:50:23.063039+00
ddbe2a5f-73c0-4e42-81f5-9ff7068a77d4	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Cirebon	0.2769	0.7683	0.3635	0.4696	19	f	2026-11-09 17:50:23.063039+00
da0aeb87-13da-412d-a87d-52b21884f3e2	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Garut	0.3721	0.4577	0.6231	0.4843	14	f	2026-11-09 17:50:23.063039+00
582e2ce4-79d2-456e-a463-c8e0c52e4cb3	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Indramayu	0.225	0.85	0.3375	0.4708	18	f	2026-11-09 17:50:23.063039+00
c80cbf39-b03b-45da-b90c-08b20c99b967	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Karawang	0.2337	0.8173	0.3894	0.4801	17	f	2026-11-09 17:50:23.063039+00
038f4b53-e98b-4f30-b2ff-788e156e9436	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Kota Bandung	0.251	0.5394	0.5063	0.4322	25	f	2026-11-09 17:50:23.063039+00
d4f83643-9844-4bea-a490-e539ed6f6356	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Kota Tasikmalaya	0.4327	0.5558	0.675	0.5545	3	t	2026-11-09 17:50:23.063039+00
f4e1363a-e7fa-48ae-9c2c-abc90f5a9466	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Kota Banjar	0.3375	0.7192	0.6361	0.5643	1	t	2026-11-09 17:50:23.063039+00
c38426b3-636e-46db-b3b7-f9dcc0c5273c	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Kota Bekasi	0.2683	0.8337	0.4154	0.5058	11	f	2026-11-09 17:50:23.063039+00
f1b99889-d556-4278-837b-c797888d7445	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Kota Bogor	0.45	0.6048	0.4803	0.5117	10	f	2026-11-09 17:50:23.063039+00
7fa0e05d-9295-49b2-a5ec-4336469f0afd	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Kota Cimahi	0.2596	0.5067	0.5192	0.4285	27	f	2026-11-09 17:50:23.063039+00
25639902-d3fa-45ba-9268-0c57ab4f9eff	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Kota Cirebon	0.2942	0.7519	0.3505	0.4655	22	f	2026-11-09 17:50:23.063039+00
581ce731-0a8f-45e1-bb58-71e69696e8d2	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Kota Depok	0.3808	0.7846	0.4543	0.5399	4	t	2026-11-09 17:50:23.063039+00
64a28268-2772-4e32-81a3-dfe32f783525	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Kuningan	0.3462	0.6702	0.5322	0.5162	9	f	2026-11-09 17:50:23.063039+00
0f09e89a-9244-4bfc-a8be-55f84041f39a	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Sukabumi	0.4154	0.5721	0.6101	0.5325	5	t	2026-11-09 17:50:23.063039+00
53f4c917-1498-44a5-8eb2-6226206b23b1	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Sumedang	0.3115	0.6538	0.4413	0.4689	20	f	2026-11-09 17:50:23.063039+00
3baf0d64-22e7-4ecd-945e-3ab8ffe94cac	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Tasikmalaya	0.3894	0.5231	0.662	0.5248	7	t	2026-11-09 17:50:23.063039+00
f7ba7a5f-7d1d-4281-9502-abf2e50bda4c	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Majalengka	0.3202	0.7029	0.4284	0.4838	15	f	2026-11-09 17:50:23.063039+00
9e6f4c66-d5a6-4979-9e07-f037c198aeb3	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Pangandaran	0.424	0.5885	0.5841	0.5322	6	t	2026-11-09 17:50:23.063039+00
6949c887-1afa-4101-af9e-ce0fe81e3a7e	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Purwakarta	0.3635	0.6865	0.4673	0.5058	11	f	2026-11-09 17:50:23.063039+00
f7bcf258-5669-4ee7-b1fc-36a410b9b362	kediaman-pabrik-bukit	Kediaman Pabrik Bukit	Subang	0.2856	0.7356	0.3764	0.4659	21	f	2026-11-09 17:50:23.063039+00
07fb9e97-854f-4b50-96c1-6777c3a4e962	hunian-palem-taman	Hunian Palem Taman	Kota Sukabumi	\N	0.3067	0.3721	0.3394	24	f	2026-11-09 17:50:23.063039+00
eb22404e-ab05-498b-ae33-e4ab803be20a	hunian-palem-taman	Hunian Palem Taman	Bandung	\N	0.275	0.3808	0.3279	26	f	2026-11-09 17:50:23.063039+00
0209a943-3423-4aa0-a5e4-7ec996ee7823	hunian-palem-taman	Hunian Palem Taman	Bandung Barat	\N	0.2856	0.3635	0.3245	27	f	2026-11-09 17:50:23.063039+00
7155da54-6212-4225-8a30-cdcd017af6a4	hunian-palem-taman	Hunian Palem Taman	Bekasi	\N	0.5183	0.2683	0.3933	8	f	2026-11-09 17:50:23.063039+00
ba57b6d0-db47-4813-b2a3-de59b55bd164	hunian-palem-taman	Hunian Palem Taman	Bogor	\N	0.4125	0.3288	0.3707	14	f	2026-11-09 17:50:23.063039+00
77e65878-7a66-493b-b2bb-7bd7ce032983	hunian-palem-taman	Hunian Palem Taman	Ciamis	\N	0.4019	0.4327	0.4173	2	t	2026-11-09 17:50:23.063039+00
5e0c59d5-3340-464e-86f5-1421d978ac9d	hunian-palem-taman	Hunian Palem Taman	Cianjur	\N	0.3173	0.3981	0.3577	20	f	2026-11-09 17:50:23.063039+00
add4fd9f-6fa9-4381-88d2-f832e49e946d	hunian-palem-taman	Hunian Palem Taman	Cirebon	\N	0.4971	0.2423	0.3697	16	f	2026-11-09 17:50:23.063039+00
9c22fe22-577f-4fc1-80a4-1232a0f0f2a2	hunian-palem-taman	Hunian Palem Taman	Garut	\N	0.2962	0.4154	0.3558	21	f	2026-11-09 17:50:23.063039+00
55317800-ce62-40e6-83d4-ed41ecafe59c	hunian-palem-taman	Hunian Palem Taman	Indramayu	\N	0.55	0.225	0.3875	11	f	2026-11-09 17:50:23.063039+00
a8e1613e-d7a9-4ed7-b4f9-ee13ab186567	hunian-palem-taman	Hunian Palem Taman	Karawang	\N	0.5288	0.2596	0.3942	6	t	2026-11-09 17:50:23.063039+00
f1f007e9-406b-4f44-a777-9289b01f0ad4	hunian-palem-taman	Hunian Palem Taman	Kota Bandung	\N	0.349	0.3375	0.3433	23	f	2026-11-09 17:50:23.063039+00
303c9ac1-cd12-4d42-8d94-bfaabac26cd8	hunian-palem-taman	Hunian Palem Taman	Kota Tasikmalaya	\N	0.3596	0.45	0.4048	5	t	2026-11-09 17:50:23.063039+00
a5fda567-a1f8-4371-8899-becd3a80a5ba	hunian-palem-taman	Hunian Palem Taman	Kota Banjar	\N	0.4654	0.424	0.4447	1	t	2026-11-09 17:50:23.063039+00
86cf74ee-93ef-45b1-a518-b669154bec54	hunian-palem-taman	Hunian Palem Taman	Kota Bekasi	\N	0.5394	0.2769	0.4082	3	t	2026-11-09 17:50:23.063039+00
23117de2-65f8-41f1-abd6-97b9b7b26194	hunian-palem-taman	Hunian Palem Taman	Kota Bogor	\N	0.3913	0.3202	0.3558	21	f	2026-11-09 17:50:23.063039+00
1f2f3b4c-a164-469b-88e0-34895ae105f1	hunian-palem-taman	Hunian Palem Taman	Kota Cimahi	\N	0.3279	0.3462	0.337	25	f	2026-11-09 17:50:23.063039+00
287db785-eaaa-4adc-b4c9-2d59f5c2a12e	hunian-palem-taman	Hunian Palem Taman	Kota Cirebon	\N	0.4865	0.2337	0.3601	18	f	2026-11-09 17:50:23.063039+00
e8a07b5e-ee3f-4615-8aaa-3578e0e88e27	hunian-palem-taman	Hunian Palem Taman	Kota Depok	\N	0.5077	0.3029	0.4053	4	t	2026-11-09 17:50:23.063039+00
010d9b88-c60a-498d-bedb-9366c822bf9f	hunian-palem-taman	Hunian Palem Taman	Kuningan	\N	0.4337	0.3548	0.3942	6	t	2026-11-09 17:50:23.063039+00
07c1d077-0162-4f4e-b096-7c4e7d377f48	hunian-palem-taman	Hunian Palem Taman	Sukabumi	\N	0.3702	0.4067	0.3885	10	f	2026-11-09 17:50:23.063039+00
f2a0c90b-881b-4abc-93a4-92ec3acab1a8	hunian-palem-taman	Hunian Palem Taman	Sumedang	\N	0.4231	0.2942	0.3587	19	f	2026-11-09 17:50:23.063039+00
ddc1cb45-c596-479b-9762-a5f7785e660c	hunian-palem-taman	Hunian Palem Taman	Tasikmalaya	\N	0.3385	0.4413	0.3899	9	f	2026-11-09 17:50:23.063039+00
659abbe2-ae02-4c3b-908e-3d1907ad44b1	hunian-palem-taman	Hunian Palem Taman	Majalengka	\N	0.4548	0.2856	0.3702	15	f	2026-11-09 17:50:23.063039+00
212c3fcd-a1f6-458b-a56e-012ff7dcd4b9	hunian-palem-taman	Hunian Palem Taman	Pangandaran	\N	0.3808	0.3894	0.3851	12	f	2026-11-09 17:50:23.063039+00
f26edf3b-1478-4e20-8f43-c3465a697eb1	hunian-palem-taman	Hunian Palem Taman	Purwakarta	\N	0.4442	0.3115	0.3779	13	f	2026-11-09 17:50:23.063039+00
ee86090d-9e96-44dd-a13b-ccd7bc19dc3c	hunian-palem-taman	Hunian Palem Taman	Subang	\N	0.476	0.251	0.3635	17	f	2026-11-09 17:50:23.063039+00
4eafe76b-948f-42f8-b4b3-277a955d7212	hunian-pendopo-fajar	Hunian Pendopo Fajar	Kota Sukabumi	0.5663	0.3207	0.4135	0.4335	18	f	2026-11-09 17:50:23.063039+00
2304e1c7-93da-4ef3-8e48-a94a803786fc	hunian-pendopo-fajar	Hunian Pendopo Fajar	Bandung	0.6111	0.2875	0.4231	0.4405	16	f	2026-11-09 17:50:23.063039+00
751a2d78-119f-4222-95f5-6d8c6f22ad4f	hunian-pendopo-fajar	Hunian Pendopo Fajar	Bandung Barat	0.5216	0.2986	0.4038	0.408	24	f	2026-11-09 17:50:23.063039+00
08259912-664a-4dd0-a6fe-8ce53c0ee873	hunian-pendopo-fajar	Hunian Pendopo Fajar	Bekasi	0.4173	0.5418	0.2981	0.4191	22	f	2026-11-09 17:50:23.063039+00
31e11d01-185b-4a57-a85d-8fe482e41878	hunian-pendopo-fajar	Hunian Pendopo Fajar	Bogor	0.7601	0.4312	0.3654	0.5189	4	t	2026-11-09 17:50:23.063039+00
82df7707-be5b-4d2a-af23-d7e6d828ce8e	hunian-pendopo-fajar	Hunian Pendopo Fajar	Ciamis	0.6856	0.4202	0.4808	0.5288	2	t	2026-11-09 17:50:23.063039+00
d3c756ad-abcb-40c1-9a17-ab0c2755e11e	hunian-pendopo-fajar	Hunian Pendopo Fajar	Cianjur	0.7005	0.3317	0.4423	0.4915	10	f	2026-11-09 17:50:23.063039+00
97760dbb-de78-443e-99d2-4b4785573a51	hunian-pendopo-fajar	Hunian Pendopo Fajar	Cirebon	0.4769	0.5197	0.2692	0.422	21	f	2026-11-09 17:50:23.063039+00
9c3cefc4-d345-4563-8aa2-e4e9dd3bfc7f	hunian-pendopo-fajar	Hunian Pendopo Fajar	Garut	0.6409	0.3096	0.4615	0.4707	13	f	2026-11-09 17:50:23.063039+00
ce887ccd-3655-4065-a129-acdde319bdac	hunian-pendopo-fajar	Hunian Pendopo Fajar	Indramayu	0.3875	0.575	0.25	0.4042	25	f	2026-11-09 17:50:23.063039+00
b112623c-7462-4c61-a6c5-7d2dbec6f737	hunian-pendopo-fajar	Hunian Pendopo Fajar	Karawang	0.4024	0.5529	0.2885	0.4146	23	f	2026-11-09 17:50:23.063039+00
79a18fe6-e243-4623-ad22-35332986bf33	hunian-pendopo-fajar	Hunian Pendopo Fajar	Kota Bandung	0.4322	0.3649	0.375	0.3907	27	f	2026-11-09 17:50:23.063039+00
503a99eb-21e0-4800-86cf-3161679e1489	hunian-pendopo-fajar	Hunian Pendopo Fajar	Kota Tasikmalaya	0.7452	0.376	0.5	0.5404	1	t	2026-11-09 17:50:23.063039+00
755f44c3-d3bc-40db-b7c6-255ec2b95e8f	hunian-pendopo-fajar	Hunian Pendopo Fajar	Kota Banjar	0.5812	0.4865	0.4712	0.513	7	t	2026-11-09 17:50:23.063039+00
7a16e7be-1c57-418a-9573-f40c3feda994	hunian-pendopo-fajar	Hunian Pendopo Fajar	Kota Bekasi	0.462	0.5639	0.3077	0.4446	15	f	2026-11-09 17:50:23.063039+00
cbd42475-40ac-4d55-bfe1-be6f84a731dd	hunian-pendopo-fajar	Hunian Pendopo Fajar	Kota Bogor	0.775	0.4091	0.3558	0.5133	6	t	2026-11-09 17:50:23.063039+00
e1ca3d14-d62d-4960-9187-bcc8f03a70b9	hunian-pendopo-fajar	Hunian Pendopo Fajar	Kota Cimahi	0.4471	0.3428	0.3846	0.3915	26	f	2026-11-09 17:50:23.063039+00
9158c16e-ccf5-42ff-898b-50e9cf0add3a	hunian-pendopo-fajar	Hunian Pendopo Fajar	Kota Cirebon	0.5067	0.5087	0.2596	0.425	19	f	2026-11-09 17:50:23.063039+00
20a79540-36ad-455d-b926-01220d68251b	hunian-pendopo-fajar	Hunian Pendopo Fajar	Kota Depok	0.6558	0.5308	0.3365	0.5077	8	f	2026-11-09 17:50:23.063039+00
62d9e3e0-5805-4748-93c2-cef758e70c81	hunian-pendopo-fajar	Hunian Pendopo Fajar	Kuningan	0.5962	0.4534	0.3942	0.4812	11	f	2026-11-09 17:50:23.063039+00
0fb8986a-b7fa-46c2-b5e6-0eee3f5145d9	hunian-pendopo-fajar	Hunian Pendopo Fajar	Sukabumi	0.7154	0.387	0.4519	0.5181	5	t	2026-11-09 17:50:23.063039+00
8ac40056-cabe-4006-b375-4da48d3ec2e5	hunian-pendopo-fajar	Hunian Pendopo Fajar	Sumedang	0.5365	0.4423	0.3269	0.4353	17	f	2026-11-09 17:50:23.063039+00
1b3fe891-9a54-476a-9c7b-679553e7e8bf	hunian-pendopo-fajar	Hunian Pendopo Fajar	Tasikmalaya	0.6707	0.3538	0.4904	0.505	9	f	2026-11-09 17:50:23.063039+00
35467145-d760-4751-ae19-43bcc2120319	hunian-pendopo-fajar	Hunian Pendopo Fajar	Majalengka	0.5514	0.4755	0.3173	0.4481	14	f	2026-11-09 17:50:23.063039+00
19984ad4-6238-4d33-8a1d-b0113ed8b4b6	hunian-pendopo-fajar	Hunian Pendopo Fajar	Pangandaran	0.7303	0.3981	0.4327	0.5204	3	t	2026-11-09 17:50:23.063039+00
3d7fde49-d1d4-40b5-bf4a-9c8c7b4553be	hunian-pendopo-fajar	Hunian Pendopo Fajar	Purwakarta	0.626	0.4644	0.3462	0.4788	12	f	2026-11-09 17:50:23.063039+00
d6116b35-2796-445f-9eb6-64690e16d84d	hunian-pendopo-fajar	Hunian Pendopo Fajar	Subang	0.4918	0.4976	0.2788	0.4228	20	f	2026-11-09 17:50:23.063039+00
eb2dc28e-94f9-45d6-aed8-b72436af52a4	griya-pendopo-anggrek	Griya Pendopo Anggrek	Kota Sukabumi	0.6212	0.3904	\N	0.5058	24	f	2026-11-09 17:50:23.063039+00
50d7a7fe-2df4-427b-a06f-2c1a3ad2eb6c	griya-pendopo-anggrek	Griya Pendopo Anggrek	Bandung	0.6702	0.35	\N	0.5101	23	f	2026-11-09 17:50:23.063039+00
a38c788e-4f1f-46f7-93ad-e9a9076813ef	griya-pendopo-anggrek	Griya Pendopo Anggrek	Bandung Barat	0.5721	0.3635	\N	0.4678	25	f	2026-11-09 17:50:23.063039+00
f3232b80-fba7-4bc0-b7d4-9c3b35a0c02d	griya-pendopo-anggrek	Griya Pendopo Anggrek	Bekasi	0.4577	0.6596	\N	0.5587	20	f	2026-11-09 17:50:23.063039+00
91a050b8-6de2-4ff6-a206-c5f4424bdce8	griya-pendopo-anggrek	Griya Pendopo Anggrek	Bogor	0.8337	0.525	\N	0.6793	2	t	2026-11-09 17:50:23.063039+00
82fed949-4e0d-4324-82d8-3643f6f64a84	griya-pendopo-anggrek	Griya Pendopo Anggrek	Ciamis	0.7519	0.5115	\N	0.6317	6	t	2026-11-09 17:50:23.063039+00
bd107b06-339f-4f2e-b2fa-7d1f7cee6a9f	griya-pendopo-anggrek	Griya Pendopo Anggrek	Cianjur	0.7683	0.4038	\N	0.5861	14	f	2026-11-09 17:50:23.063039+00
5e6d240e-ad21-4c7a-8bcf-c5ffda7d0e12	griya-pendopo-anggrek	Griya Pendopo Anggrek	Cirebon	0.5231	0.6327	\N	0.5779	16	f	2026-11-09 17:50:23.063039+00
2c35fdf9-9f93-46da-aef8-e977d6a01eb5	griya-pendopo-anggrek	Griya Pendopo Anggrek	Garut	0.7029	0.3769	\N	0.5399	22	f	2026-11-09 17:50:23.063039+00
6d31e605-6f13-4747-b3dc-16a225c3ed67	griya-pendopo-anggrek	Griya Pendopo Anggrek	Indramayu	0.425	0.7	\N	0.5625	19	f	2026-11-09 17:50:23.063039+00
137d8bec-ca1f-4e6b-a8f2-51c9ec9f2e87	griya-pendopo-anggrek	Griya Pendopo Anggrek	Karawang	0.4413	0.6731	\N	0.5572	21	f	2026-11-09 17:50:23.063039+00
1cd191c4-d7a4-4982-abbd-9608f6b148b2	griya-pendopo-anggrek	Griya Pendopo Anggrek	Kota Bandung	0.474	0.4442	\N	0.4591	26	f	2026-11-09 17:50:23.063039+00
835befbe-e5e8-4802-b20a-39a8cde962ab	griya-pendopo-anggrek	Griya Pendopo Anggrek	Kota Tasikmalaya	0.8173	0.4577	\N	0.6375	5	t	2026-11-09 17:50:23.063039+00
fbdd8c6f-a8a6-435c-8086-4fd1689f9d59	griya-pendopo-anggrek	Griya Pendopo Anggrek	Kota Banjar	0.6375	0.5923	\N	0.6149	9	f	2026-11-09 17:50:23.063039+00
cdb570bf-dcda-4c27-8353-a74e1f253e39	griya-pendopo-anggrek	Griya Pendopo Anggrek	Kota Bekasi	0.5067	0.6865	\N	0.5966	11	f	2026-11-09 17:50:23.063039+00
b97eebce-01a4-4ad1-a47b-d910300731a1	griya-pendopo-anggrek	Griya Pendopo Anggrek	Kota Bogor	0.85	0.4981	\N	0.674	3	t	2026-11-09 17:50:23.063039+00
acf1860d-6acd-4f91-a483-c99b0d0b74a1	griya-pendopo-anggrek	Griya Pendopo Anggrek	Kota Cimahi	0.4904	0.4173	\N	0.4538	27	f	2026-11-09 17:50:23.063039+00
659c2612-fa71-4a40-b023-ca9ca4904525	griya-pendopo-anggrek	Griya Pendopo Anggrek	Kota Cirebon	0.5558	0.6192	\N	0.5875	13	f	2026-11-09 17:50:23.063039+00
4329ac57-18c8-40d3-b0dd-8b7b373ac6d5	griya-pendopo-anggrek	Griya Pendopo Anggrek	Kota Depok	0.7192	0.6462	\N	0.6827	1	t	2026-11-09 17:50:23.063039+00
5fa18834-c66e-4d80-9a3a-e7ea603b0f54	griya-pendopo-anggrek	Griya Pendopo Anggrek	Kuningan	0.6538	0.5519	\N	0.6029	10	f	2026-11-09 17:50:23.063039+00
1db4960f-93c2-4170-ae9c-a1203de511d6	griya-pendopo-anggrek	Griya Pendopo Anggrek	Sukabumi	0.7846	0.4712	\N	0.6279	7	t	2026-11-09 17:50:23.063039+00
50942024-22c1-4214-ad0a-87203b838117	griya-pendopo-anggrek	Griya Pendopo Anggrek	Sumedang	0.5885	0.5385	\N	0.5635	18	f	2026-11-09 17:50:23.063039+00
35fc125f-4341-4d2c-9132-a2bbb1dafb4a	griya-pendopo-anggrek	Griya Pendopo Anggrek	Tasikmalaya	0.7356	0.4308	\N	0.5832	15	f	2026-11-09 17:50:23.063039+00
b520dd01-d11b-4429-82e3-64863c7b18a1	griya-pendopo-anggrek	Griya Pendopo Anggrek	Majalengka	0.6048	0.5788	\N	0.5918	12	f	2026-11-09 17:50:23.063039+00
92751a5a-cbe7-411f-b29b-a221ef832eed	griya-pendopo-anggrek	Griya Pendopo Anggrek	Pangandaran	0.801	0.4846	\N	0.6428	4	t	2026-11-09 17:50:23.063039+00
9abccfab-9311-44fc-8209-0bc1b5a9bb71	griya-pendopo-anggrek	Griya Pendopo Anggrek	Purwakarta	0.6865	0.5654	\N	0.626	8	f	2026-11-09 17:50:23.063039+00
33d998e2-6ffb-4cac-ba19-0f1b5dc02bb8	griya-pendopo-anggrek	Griya Pendopo Anggrek	Subang	0.5394	0.6058	\N	0.5726	17	f	2026-11-09 17:50:23.063039+00
45953f68-ca0d-40d3-be60-46e5d5357d7b	rumah-wabi-candra	Rumah Wabi Candra	Kota Sukabumi	0.6212	0.4322	\N	0.5267	24	f	2026-11-09 17:50:23.063039+00
2ba5a990-1c5d-44f0-86af-2e2891583dd8	rumah-wabi-candra	Rumah Wabi Candra	Bandung	0.6702	0.3875	\N	0.5288	23	f	2026-11-09 17:50:23.063039+00
05b3a25d-50b4-4eab-8592-dcbe0077b7f5	rumah-wabi-candra	Rumah Wabi Candra	Bandung Barat	0.5721	0.4024	\N	0.4873	25	f	2026-11-09 17:50:23.063039+00
bfee8195-4bb6-446f-a270-f7fb41d32519	rumah-wabi-candra	Rumah Wabi Candra	Bekasi	0.4577	0.7303	\N	0.594	19	f	2026-11-09 17:50:23.063039+00
cea0c1e8-702b-4b06-8e60-478d21fe7057	rumah-wabi-candra	Rumah Wabi Candra	Bogor	0.8337	0.5812	\N	0.7075	2	t	2026-11-09 17:50:23.063039+00
7fb0f786-8e79-4812-b78a-2229ca1b18b6	rumah-wabi-candra	Rumah Wabi Candra	Ciamis	0.7519	0.5663	\N	0.6591	6	t	2026-11-09 17:50:23.063039+00
9af58c71-0082-4787-965f-6e8db7906137	rumah-wabi-candra	Rumah Wabi Candra	Cianjur	0.7683	0.4471	\N	0.6077	15	f	2026-11-09 17:50:23.063039+00
47da3f7c-76c3-4ef5-b3be-72a96b55e388	rumah-wabi-candra	Rumah Wabi Candra	Cirebon	0.5231	0.7005	\N	0.6118	14	f	2026-11-09 17:50:23.063039+00
0824e905-1f99-4cb9-93c9-e0cef2834a13	rumah-wabi-candra	Rumah Wabi Candra	Garut	0.7029	0.4173	\N	0.5601	22	f	2026-11-09 17:50:23.063039+00
edde2c64-661d-4920-bcad-9a3e799650db	rumah-wabi-candra	Rumah Wabi Candra	Indramayu	0.425	0.775	\N	0.6	18	f	2026-11-09 17:50:23.063039+00
839e1c63-553c-4b35-8b0d-3febec5578ff	rumah-wabi-candra	Rumah Wabi Candra	Karawang	0.4413	0.7452	\N	0.5933	20	f	2026-11-09 17:50:23.063039+00
1f588d35-ef3b-4eb1-b95d-00dd4ea158bd	rumah-wabi-candra	Rumah Wabi Candra	Kota Bandung	0.474	0.4918	\N	0.4829	26	f	2026-11-09 17:50:23.063039+00
e1a67d33-86f9-41cd-90fe-8e4f549fec3b	rumah-wabi-candra	Rumah Wabi Candra	Kota Tasikmalaya	0.8173	0.5067	\N	0.662	5	t	2026-11-09 17:50:23.063039+00
f7cf2021-1b5b-4138-bb02-f5b65ef87fb9	rumah-wabi-candra	Rumah Wabi Candra	Kota Banjar	0.6375	0.6558	\N	0.6466	9	f	2026-11-09 17:50:23.063039+00
2615ecab-3810-446a-be7d-9c8f727bb954	rumah-wabi-candra	Rumah Wabi Candra	Kota Bekasi	0.5067	0.7601	\N	0.6334	10	f	2026-11-09 17:50:23.063039+00
cb50aa92-a00b-4eaf-9504-cf2df593ae22	rumah-wabi-candra	Rumah Wabi Candra	Kota Bogor	0.85	0.5514	\N	0.7007	3	t	2026-11-09 17:50:23.063039+00
7e6f3186-7715-4bf6-9282-5c8771694cb1	rumah-wabi-candra	Rumah Wabi Candra	Kota Cimahi	0.4904	0.462	\N	0.4762	27	f	2026-11-09 17:50:23.063039+00
7cdbc30a-88e5-49b0-9542-7e73ed66277e	rumah-wabi-candra	Rumah Wabi Candra	Kota Cirebon	0.5558	0.6856	\N	0.6207	13	f	2026-11-09 17:50:23.063039+00
e87ede53-b710-4704-9df3-65c832b2e454	rumah-wabi-candra	Rumah Wabi Candra	Kota Depok	0.7192	0.7154	\N	0.7173	1	t	2026-11-09 17:50:23.063039+00
4bbffdbc-c02f-44ae-9f1c-03fe5d40746d	rumah-wabi-candra	Rumah Wabi Candra	Kuningan	0.6538	0.6111	\N	0.6325	11	f	2026-11-09 17:50:23.063039+00
a1074ffb-d466-4166-b9a7-452fc4e9a44a	rumah-wabi-candra	Rumah Wabi Candra	Sukabumi	0.7846	0.5216	\N	0.6531	8	f	2026-11-09 17:50:23.063039+00
f72ba1eb-3bb5-45af-9e97-a45ba45e21ef	rumah-wabi-candra	Rumah Wabi Candra	Sumedang	0.5885	0.5962	\N	0.5923	21	f	2026-11-09 17:50:23.063039+00
d008b95f-6db8-41aa-a9c6-a410be9d0db6	rumah-wabi-candra	Rumah Wabi Candra	Tasikmalaya	0.7356	0.4769	\N	0.6063	16	f	2026-11-09 17:50:23.063039+00
10ad7a39-0526-4e91-a9e5-5492d6d136d8	rumah-wabi-candra	Rumah Wabi Candra	Majalengka	0.6048	0.6409	\N	0.6228	12	f	2026-11-09 17:50:23.063039+00
00cbb508-8f5a-492f-87bd-350eaaa429fd	rumah-wabi-candra	Rumah Wabi Candra	Pangandaran	0.801	0.5365	\N	0.6688	4	t	2026-11-09 17:50:23.063039+00
eef622be-7d76-4c98-98be-a8f45991eda9	rumah-wabi-candra	Rumah Wabi Candra	Purwakarta	0.6865	0.626	\N	0.6562	7	t	2026-11-09 17:50:23.063039+00
387e166b-5fac-4e58-87a3-6995fc9da7eb	rumah-wabi-candra	Rumah Wabi Candra	Subang	0.5394	0.6707	\N	0.605	17	f	2026-11-09 17:50:23.063039+00
2fcb0fea-b65d-4a23-aca7-1eb1c3866c91	griya-lembah-melati	Griya Lembah Melati	Kota Sukabumi	0.6029	0.2788	0.2274	0.3697	20	f	2026-11-09 17:50:23.063039+00
cdae1d6f-b6b0-49f2-bdf7-885d28183b05	griya-lembah-melati	Griya Lembah Melati	Bandung	0.6505	0.25	0.2327	0.3777	17	f	2026-11-09 17:50:23.063039+00
87e20ee3-f602-4ac1-a398-6d0f4a01dd47	griya-lembah-melati	Griya Lembah Melati	Bandung Barat	0.5553	0.2596	0.2221	0.3457	25	f	2026-11-09 17:50:23.063039+00
068ac6cd-d0e0-4cd6-b5b6-0a1c3b855861	griya-lembah-melati	Griya Lembah Melati	Bekasi	0.4442	0.4712	0.1639	0.3598	22	f	2026-11-09 17:50:23.063039+00
c9664e73-1b29-46b2-b26e-d3c34d848e49	griya-lembah-melati	Griya Lembah Melati	Bogor	0.8091	0.375	0.201	0.4617	2	t	2026-11-09 17:50:23.063039+00
97f45665-a5c1-4219-8c24-869c799d61fb	griya-lembah-melati	Griya Lembah Melati	Ciamis	0.7298	0.3654	0.2644	0.4532	5	t	2026-11-09 17:50:23.063039+00
6d32d9d2-459b-4edb-bbc4-dab480032cf1	griya-lembah-melati	Griya Lembah Melati	Cianjur	0.7457	0.2885	0.2433	0.4258	10	f	2026-11-09 17:50:23.063039+00
f724c9b5-5a11-4259-a999-d2c78f6a7c24	griya-lembah-melati	Griya Lembah Melati	Cirebon	0.5077	0.4519	0.1481	0.3692	21	f	2026-11-09 17:50:23.063039+00
3bed4806-a0cf-43a1-b975-d1eb2ec2080a	griya-lembah-melati	Griya Lembah Melati	Garut	0.6822	0.2692	0.2538	0.4018	13	f	2026-11-09 17:50:23.063039+00
50f0d70e-26cc-43f1-8a15-0fac09f2a054	griya-lembah-melati	Griya Lembah Melati	Indramayu	0.4125	0.5	0.1375	0.35	24	f	2026-11-09 17:50:23.063039+00
aaf4e165-076d-46d9-bddb-86ec878ab190	griya-lembah-melati	Griya Lembah Melati	Karawang	0.4284	0.4808	0.1587	0.3559	23	f	2026-11-09 17:50:23.063039+00
43332d1e-9000-4ed6-9ec8-70c0846fcc05	griya-lembah-melati	Griya Lembah Melati	Kota Bandung	0.4601	0.3173	0.2062	0.3279	27	f	2026-11-09 17:50:23.063039+00
bb54cbc5-c88a-49b8-ac40-4211145a2b64	griya-lembah-melati	Griya Lembah Melati	Kota Tasikmalaya	0.7933	0.3269	0.275	0.4651	1	t	2026-11-09 17:50:23.063039+00
a933e91b-7390-4172-baca-33d1ea262f54	griya-lembah-melati	Griya Lembah Melati	Kota Banjar	0.6187	0.4231	0.2591	0.4337	8	f	2026-11-09 17:50:23.063039+00
94d4dc76-c0f3-4b7b-b633-beca4267a9c1	griya-lembah-melati	Griya Lembah Melati	Kota Bekasi	0.4918	0.4904	0.1692	0.3838	15	f	2026-11-09 17:50:23.063039+00
d5912e08-0451-49a4-ab09-a0d39384691c	griya-lembah-melati	Griya Lembah Melati	Kota Bogor	0.825	0.3558	0.1957	0.4588	3	t	2026-11-09 17:50:23.063039+00
3d9d7469-9e8a-4f8c-a12b-27a7bf9f31e9	griya-lembah-melati	Griya Lembah Melati	Kota Cimahi	0.476	0.2981	0.2115	0.3285	26	f	2026-11-09 17:50:23.063039+00
c7530f8c-2d1b-4cfe-9f0a-3a6ca29249a0	griya-lembah-melati	Griya Lembah Melati	Kota Cirebon	0.5394	0.4423	0.1428	0.3748	18	f	2026-11-09 17:50:23.063039+00
d0323c29-562d-4cca-a8b2-32f1344cc61c	griya-lembah-melati	Griya Lembah Melati	Kota Depok	0.6981	0.4615	0.1851	0.4482	7	t	2026-11-09 17:50:23.063039+00
fa41fd70-ad85-43ab-9d7a-449f9806941c	griya-lembah-melati	Griya Lembah Melati	Kuningan	0.6346	0.3942	0.2168	0.4152	12	f	2026-11-09 17:50:23.063039+00
fb254d68-d042-4db0-8f31-a942a4ca829b	griya-lembah-melati	Griya Lembah Melati	Sukabumi	0.7615	0.3365	0.2486	0.4489	6	t	2026-11-09 17:50:23.063039+00
30ae7958-48f4-4727-a395-0407b3c06e3c	griya-lembah-melati	Griya Lembah Melati	Sumedang	0.5712	0.3846	0.1798	0.3785	16	f	2026-11-09 17:50:23.063039+00
639c53e9-e0b3-4172-9b1e-99edb7fe1de9	griya-lembah-melati	Griya Lembah Melati	Tasikmalaya	0.7139	0.3077	0.2697	0.4304	9	f	2026-11-09 17:50:23.063039+00
ded5fd72-37bb-49b5-81bd-6cc4307ffcff	griya-lembah-melati	Griya Lembah Melati	Majalengka	0.587	0.4135	0.1745	0.3917	14	f	2026-11-09 17:50:23.063039+00
52e6bd5e-f4e7-48cb-bc08-5d8611ea2be1	griya-lembah-melati	Griya Lembah Melati	Pangandaran	0.7774	0.3462	0.238	0.4538	4	t	2026-11-09 17:50:23.063039+00
59ea5f4e-4357-4128-ae2d-ebfb07ebf198	griya-lembah-melati	Griya Lembah Melati	Purwakarta	0.6663	0.4038	0.1904	0.4202	11	f	2026-11-09 17:50:23.063039+00
2dc6d182-7b12-42a8-af3f-78231eefc831	griya-lembah-melati	Griya Lembah Melati	Subang	0.5236	0.4327	0.1534	0.3699	19	f	2026-11-09 17:50:23.063039+00
56bc780f-3451-45ef-af73-60a02fcfe4a2	hunian-teduh-anggrek	Hunian Teduh Anggrek	Kota Sukabumi	\N	0.3067	0.4135	0.3601	24	f	2026-11-09 17:50:23.063039+00
9d65b8e5-a28e-47bb-8cf8-0abc50642959	hunian-teduh-anggrek	Hunian Teduh Anggrek	Bandung	\N	0.275	0.4231	0.349	26	f	2026-11-09 17:50:23.063039+00
318b0853-23bb-4a15-bcf7-02da8178867e	hunian-teduh-anggrek	Hunian Teduh Anggrek	Bandung Barat	\N	0.2856	0.4038	0.3447	27	f	2026-11-09 17:50:23.063039+00
4a1cc4e0-0f3d-44c4-9045-350909a06a30	hunian-teduh-anggrek	Hunian Teduh Anggrek	Bekasi	\N	0.5183	0.2981	0.4082	10	f	2026-11-09 17:50:23.063039+00
fcc71fc1-bfd5-4899-99ef-10f980f82c5b	hunian-teduh-anggrek	Hunian Teduh Anggrek	Bogor	\N	0.4125	0.3654	0.3889	14	f	2026-11-09 17:50:23.063039+00
90a94ded-ab80-4b87-be87-64d6a868162f	hunian-teduh-anggrek	Hunian Teduh Anggrek	Ciamis	\N	0.4019	0.4808	0.4413	2	t	2026-11-09 17:50:23.063039+00
fcb97345-7111-45ed-ac5f-b6308426729d	hunian-teduh-anggrek	Hunian Teduh Anggrek	Cianjur	\N	0.3173	0.4423	0.3798	17	f	2026-11-09 17:50:23.063039+00
8476709b-24f0-4f0e-bea8-b24836976373	hunian-teduh-anggrek	Hunian Teduh Anggrek	Cirebon	\N	0.4971	0.2692	0.3832	16	f	2026-11-09 17:50:23.063039+00
3222f6f7-75fa-44b4-af78-ac81302c0fc5	hunian-teduh-anggrek	Hunian Teduh Anggrek	Garut	\N	0.2962	0.4615	0.3788	18	f	2026-11-09 17:50:23.063039+00
64179294-9619-4515-8334-b983629edef5	hunian-teduh-anggrek	Hunian Teduh Anggrek	Indramayu	\N	0.55	0.25	0.4	12	f	2026-11-09 17:50:23.063039+00
ec344406-2307-47ec-b3d6-c5d41dfaf1fa	hunian-teduh-anggrek	Hunian Teduh Anggrek	Karawang	\N	0.5288	0.2885	0.4087	9	f	2026-11-09 17:50:23.063039+00
97eea11f-7459-43da-9142-253010689af3	hunian-teduh-anggrek	Hunian Teduh Anggrek	Kota Bandung	\N	0.349	0.375	0.362	23	f	2026-11-09 17:50:23.063039+00
2f7c9eea-56f1-4a8e-bc6a-09795ac59768	hunian-teduh-anggrek	Hunian Teduh Anggrek	Kota Tasikmalaya	\N	0.3596	0.5	0.4298	3	t	2026-11-09 17:50:23.063039+00
936b2c1a-a53a-4e84-ab05-0f8fed144a84	hunian-teduh-anggrek	Hunian Teduh Anggrek	Kota Banjar	\N	0.4654	0.4712	0.4683	1	t	2026-11-09 17:50:23.063039+00
4a788cca-dceb-403c-94d4-5893b35d9a67	hunian-teduh-anggrek	Hunian Teduh Anggrek	Kota Bekasi	\N	0.5394	0.3077	0.4236	4	t	2026-11-09 17:50:23.063039+00
8807eb6f-9395-4036-bcbe-b47e5e42ecea	hunian-teduh-anggrek	Hunian Teduh Anggrek	Kota Bogor	\N	0.3913	0.3558	0.3736	21	f	2026-11-09 17:50:23.063039+00
a31518b7-c967-444d-89fd-e495041a501a	hunian-teduh-anggrek	Hunian Teduh Anggrek	Kota Cimahi	\N	0.3279	0.3846	0.3562	25	f	2026-11-09 17:50:23.063039+00
e703af01-e452-4836-83e1-c118e739caf4	hunian-teduh-anggrek	Hunian Teduh Anggrek	Kota Cirebon	\N	0.4865	0.2596	0.3731	22	f	2026-11-09 17:50:23.063039+00
f1a238fc-259f-4704-bbe5-930a149e79af	hunian-teduh-anggrek	Hunian Teduh Anggrek	Kota Depok	\N	0.5077	0.3365	0.4221	5	t	2026-11-09 17:50:23.063039+00
c87c4a97-5dfb-4865-a333-42bd17e9be57	hunian-teduh-anggrek	Hunian Teduh Anggrek	Kuningan	\N	0.4337	0.3942	0.4139	7	t	2026-11-09 17:50:23.063039+00
21696d99-10ec-4458-acc0-e9cb0548780a	hunian-teduh-anggrek	Hunian Teduh Anggrek	Sukabumi	\N	0.3702	0.4519	0.4111	8	f	2026-11-09 17:50:23.063039+00
b77b0311-5ebb-4d23-bdd2-5794a6666385	hunian-teduh-anggrek	Hunian Teduh Anggrek	Sumedang	\N	0.4231	0.3269	0.375	20	f	2026-11-09 17:50:23.063039+00
7ba02d97-448f-4398-8e22-f0b66598f318	hunian-teduh-anggrek	Hunian Teduh Anggrek	Tasikmalaya	\N	0.3385	0.4904	0.4144	6	t	2026-11-09 17:50:23.063039+00
64757677-4689-4594-b8e3-9c747a6d4807	hunian-teduh-anggrek	Hunian Teduh Anggrek	Majalengka	\N	0.4548	0.3173	0.3861	15	f	2026-11-09 17:50:23.063039+00
f7c2a282-ea3a-4fd2-8ca2-d87796bc3c2d	hunian-teduh-anggrek	Hunian Teduh Anggrek	Pangandaran	\N	0.3808	0.4327	0.4067	11	f	2026-11-09 17:50:23.063039+00
1de72ba0-580a-454e-8014-adf8dd15ffa8	hunian-teduh-anggrek	Hunian Teduh Anggrek	Purwakarta	\N	0.4442	0.3462	0.3952	13	f	2026-11-09 17:50:23.063039+00
3de19926-4a3a-49f2-885d-7bfd5325bb1e	hunian-teduh-anggrek	Hunian Teduh Anggrek	Subang	\N	0.476	0.2788	0.3774	19	f	2026-11-09 17:50:23.063039+00
716827e9-c617-411c-a94f-f5cd340137a3	rumah-wabi-samudra	Rumah Wabi Samudra	Kota Sukabumi	0.5627	0.2603	0.2688	0.3639	18	f	2026-11-09 17:50:23.063039+00
dca8d8e4-f57e-4936-9081-4b160a4ce2c2	rumah-wabi-samudra	Rumah Wabi Samudra	Bandung	0.6071	0.2334	0.275	0.3718	16	f	2026-11-09 17:50:23.063039+00
7141f71d-2204-4004-be9c-d4ab215ad2fa	rumah-wabi-samudra	Rumah Wabi Samudra	Bandung Barat	0.5183	0.2423	0.2625	0.341	24	f	2026-11-09 17:50:23.063039+00
e1121cf1-a68a-4799-8f57-15e986077238	rumah-wabi-samudra	Rumah Wabi Samudra	Bekasi	0.4146	0.4398	0.1938	0.3494	22	f	2026-11-09 17:50:23.063039+00
566e40ba-05bd-4819-bfd6-b3ae4f973553	rumah-wabi-samudra	Rumah Wabi Samudra	Bogor	0.7552	0.35	0.2375	0.4476	2	t	2026-11-09 17:50:23.063039+00
424b564a-f7d2-4251-9ec8-b1ef75822872	rumah-wabi-samudra	Rumah Wabi Samudra	Ciamis	0.6812	0.341	0.3125	0.4449	3	t	2026-11-09 17:50:23.063039+00
01637aa4-a657-483b-b97c-8959ba89e0bd	rumah-wabi-samudra	Rumah Wabi Samudra	Cianjur	0.696	0.2692	0.2875	0.4176	10	f	2026-11-09 17:50:23.063039+00
a1021938-743d-4521-9618-ae130be68315	rumah-wabi-samudra	Rumah Wabi Samudra	Cirebon	0.4738	0.4218	0.175	0.3569	21	f	2026-11-09 17:50:23.063039+00
4b140ca7-e565-43f1-8e42-5f36d34278db	rumah-wabi-samudra	Rumah Wabi Samudra	Garut	0.6367	0.2513	0.3	0.396	13	f	2026-11-09 17:50:23.063039+00
5119ad54-a0ea-4d5d-91f3-4f208cbff3d3	rumah-wabi-samudra	Rumah Wabi Samudra	Indramayu	0.385	0.4667	0.1625	0.3381	25	f	2026-11-09 17:50:23.063039+00
b0e8d701-8e98-4c99-94c4-c30f04294a63	rumah-wabi-samudra	Rumah Wabi Samudra	Karawang	0.3998	0.4488	0.1875	0.3454	23	f	2026-11-09 17:50:23.063039+00
11288b5e-d4f6-4d82-8e70-75771e3e7324	rumah-wabi-samudra	Rumah Wabi Samudra	Kota Bandung	0.4294	0.2962	0.2438	0.3231	27	f	2026-11-09 17:50:23.063039+00
43a9fbf8-f451-4972-8e73-d099bab78f78	rumah-wabi-samudra	Rumah Wabi Samudra	Kota Tasikmalaya	0.7404	0.3052	0.325	0.4568	1	t	2026-11-09 17:50:23.063039+00
520aee3c-9fb1-4ea6-8a2d-a8ce3c5f9c11	rumah-wabi-samudra	Rumah Wabi Samudra	Kota Banjar	0.5775	0.3949	0.3062	0.4262	8	f	2026-11-09 17:50:23.063039+00
eeab57cd-05c8-43b0-9435-ffd0130a5367	rumah-wabi-samudra	Rumah Wabi Samudra	Kota Bekasi	0.459	0.4577	0.2	0.3723	15	f	2026-11-09 17:50:23.063039+00
dbf0229b-54de-4bcc-9016-e3750376c35b	rumah-wabi-samudra	Rumah Wabi Samudra	Kota Bogor	0.77	0.3321	0.2312	0.4444	4	t	2026-11-09 17:50:23.063039+00
70b0978a-e773-44ba-aa79-5c69195b2f4a	rumah-wabi-samudra	Rumah Wabi Samudra	Kota Cimahi	0.4442	0.2782	0.25	0.3242	26	f	2026-11-09 17:50:23.063039+00
e032ff1a-75e8-438a-8e17-bebbae921a5c	rumah-wabi-samudra	Rumah Wabi Samudra	Kota Cirebon	0.5035	0.4128	0.1688	0.3617	19	f	2026-11-09 17:50:23.063039+00
2cc12976-8de4-494d-b1c6-63bb22dbb198	rumah-wabi-samudra	Rumah Wabi Samudra	Kota Depok	0.6515	0.4308	0.2188	0.4337	7	t	2026-11-09 17:50:23.063039+00
faa732e0-993a-495f-a09c-3e85e85a506c	rumah-wabi-samudra	Rumah Wabi Samudra	Kuningan	0.5923	0.368	0.2562	0.4055	12	f	2026-11-09 17:50:23.063039+00
5e714dd2-5558-48aa-a107-f3585142fc28	rumah-wabi-samudra	Rumah Wabi Samudra	Sukabumi	0.7108	0.3141	0.2938	0.4395	6	t	2026-11-09 17:50:23.063039+00
ff56e785-e022-4dce-bf7f-b3f4b25f0577	rumah-wabi-samudra	Rumah Wabi Samudra	Sumedang	0.5331	0.359	0.2125	0.3682	17	f	2026-11-09 17:50:23.063039+00
6c521a47-9d17-48fa-a106-aacf5ee12a03	rumah-wabi-samudra	Rumah Wabi Samudra	Tasikmalaya	0.6663	0.2872	0.3188	0.4241	9	f	2026-11-09 17:50:23.063039+00
11a5375c-b1df-4c7f-8cb9-00763db806a9	rumah-wabi-samudra	Rumah Wabi Samudra	Majalengka	0.5479	0.3859	0.2062	0.38	14	f	2026-11-09 17:50:23.063039+00
d8f89ee0-9822-4779-a3cd-1e3631bfa366	rumah-wabi-samudra	Rumah Wabi Samudra	Pangandaran	0.7256	0.3231	0.2812	0.4433	5	t	2026-11-09 17:50:23.063039+00
33e6b408-d076-496f-813a-1882ce0615dc	rumah-wabi-samudra	Rumah Wabi Samudra	Purwakarta	0.6219	0.377	0.225	0.408	11	f	2026-11-09 17:50:23.063039+00
04a0f0a2-5c90-49ce-b89e-72231aa7bdff	rumah-wabi-samudra	Rumah Wabi Samudra	Subang	0.4887	0.4039	0.1813	0.3579	20	f	2026-11-09 17:50:23.063039+00
b279ed88-3f06-4c9e-8bf9-19304c6c9469	griya-panorama-dahlia	Griya Panorama Dahlia	Kota Sukabumi	0.6212	0.3904	0.3721	0.4612	22	f	2026-11-09 17:50:23.063039+00
afd2506f-57d0-4b99-830b-3a8501226df9	griya-panorama-dahlia	Griya Panorama Dahlia	Bandung	0.6702	0.35	0.3808	0.467	18	f	2026-11-09 17:50:23.063039+00
00816881-2e95-4c9b-89ef-84fa95452571	griya-panorama-dahlia	Griya Panorama Dahlia	Bandung Barat	0.5721	0.3635	0.3635	0.433	25	f	2026-11-09 17:50:23.063039+00
330525a9-4fa8-4ca6-b220-692cc0fb3a04	griya-panorama-dahlia	Griya Panorama Dahlia	Bekasi	0.4577	0.6596	0.2683	0.4619	21	f	2026-11-09 17:50:23.063039+00
24b98a9c-10dc-4d6b-9356-de7cd8c4f8fb	griya-panorama-dahlia	Griya Panorama Dahlia	Bogor	0.8337	0.525	0.3288	0.5625	3	t	2026-11-09 17:50:23.063039+00
a886aa0e-dc50-4651-8d85-725f73332f00	griya-panorama-dahlia	Griya Panorama Dahlia	Ciamis	0.7519	0.5115	0.4327	0.5654	2	t	2026-11-09 17:50:23.063039+00
ad4e9ae3-4cab-44f2-921e-8c8e230fc9f6	griya-panorama-dahlia	Griya Panorama Dahlia	Cianjur	0.7683	0.4038	0.3981	0.5234	10	f	2026-11-09 17:50:23.063039+00
0ffcb1c8-f7a9-418c-9693-dd15ff90b25f	griya-panorama-dahlia	Griya Panorama Dahlia	Cirebon	0.5231	0.6327	0.2423	0.466	19	f	2026-11-09 17:50:23.063039+00
7467b786-bff1-4a46-abfa-4f0d0e23777a	griya-panorama-dahlia	Griya Panorama Dahlia	Garut	0.7029	0.3769	0.4154	0.4984	13	f	2026-11-09 17:50:23.063039+00
7ca0c0e2-be3e-4760-a0bb-d2c1a8457fdb	griya-panorama-dahlia	Griya Panorama Dahlia	Indramayu	0.425	0.7	0.225	0.45	24	f	2026-11-09 17:50:23.063039+00
3913fb34-2c10-49ec-990c-dcdb28a2b629	griya-panorama-dahlia	Griya Panorama Dahlia	Karawang	0.4413	0.6731	0.2596	0.458	23	f	2026-11-09 17:50:23.063039+00
5e1068ff-1257-4d5c-87e1-ab0c832f873c	griya-panorama-dahlia	Griya Panorama Dahlia	Kota Bandung	0.474	0.4442	0.3375	0.4186	26	f	2026-11-09 17:50:23.063039+00
0c20c87f-3dde-436e-a2ac-5759f7a8f750	griya-panorama-dahlia	Griya Panorama Dahlia	Kota Tasikmalaya	0.8173	0.4577	0.45	0.575	1	t	2026-11-09 17:50:23.063039+00
322fc403-2144-4e56-9469-b9ef7fd3a277	griya-panorama-dahlia	Griya Panorama Dahlia	Kota Banjar	0.6375	0.5923	0.424	0.5513	8	f	2026-11-09 17:50:23.063039+00
0fbad44f-a18c-48e1-bb7d-ad3f512d54ac	griya-panorama-dahlia	Griya Panorama Dahlia	Kota Bekasi	0.5067	0.6865	0.2769	0.4901	14	f	2026-11-09 17:50:23.063039+00
09bf17ba-f62d-4e79-9103-5249974b351f	griya-panorama-dahlia	Griya Panorama Dahlia	Kota Bogor	0.85	0.4981	0.3202	0.5561	5	t	2026-11-09 17:50:23.063039+00
1bc44fbc-f9e5-4369-86b5-d36f72db769d	griya-panorama-dahlia	Griya Panorama Dahlia	Kota Cimahi	0.4904	0.4173	0.3462	0.4179	27	f	2026-11-09 17:50:23.063039+00
9d867780-615c-4815-9f40-a79668d7f656	griya-panorama-dahlia	Griya Panorama Dahlia	Kota Cirebon	0.5558	0.6192	0.2337	0.4696	17	f	2026-11-09 17:50:23.063039+00
43c82cc8-67c5-4ac8-8085-deeec98f87c7	griya-panorama-dahlia	Griya Panorama Dahlia	Kota Depok	0.7192	0.6462	0.3029	0.5561	5	t	2026-11-09 17:50:23.063039+00
585b75b7-dcd9-448b-a520-f2b49fd1c03a	griya-panorama-dahlia	Griya Panorama Dahlia	Kuningan	0.6538	0.5519	0.3548	0.5202	12	f	2026-11-09 17:50:23.063039+00
18d25365-084b-4fc8-bffb-9118f97ca44b	griya-panorama-dahlia	Griya Panorama Dahlia	Sukabumi	0.7846	0.4712	0.4067	0.5542	7	t	2026-11-09 17:50:23.063039+00
202a4a50-6400-49d9-8e5d-07e52197114f	griya-panorama-dahlia	Griya Panorama Dahlia	Sumedang	0.5885	0.5385	0.2942	0.4737	16	f	2026-11-09 17:50:23.063039+00
93261443-7c28-4ef0-a873-4f0decf5126c	griya-panorama-dahlia	Griya Panorama Dahlia	Tasikmalaya	0.7356	0.4308	0.4413	0.5359	9	f	2026-11-09 17:50:23.063039+00
4b1e4abe-7520-40d0-a5ab-74b031fc141e	griya-panorama-dahlia	Griya Panorama Dahlia	Majalengka	0.6048	0.5788	0.2856	0.4897	15	f	2026-11-09 17:50:23.063039+00
2d9662f9-a01b-4978-a14d-911c4be9dbc8	griya-panorama-dahlia	Griya Panorama Dahlia	Pangandaran	0.801	0.4846	0.3894	0.5583	4	t	2026-11-09 17:50:23.063039+00
2fee5f34-a027-4c1d-bbef-e8e0b3e0f982	griya-panorama-dahlia	Griya Panorama Dahlia	Purwakarta	0.6865	0.5654	0.3115	0.5212	11	f	2026-11-09 17:50:23.063039+00
92df4ff9-ce9f-4026-832e-bcec852ec1bd	griya-panorama-dahlia	Griya Panorama Dahlia	Subang	0.5394	0.6058	0.251	0.4654	20	f	2026-11-09 17:50:23.063039+00
e04c35a8-2cab-4d9d-a73d-7b6a3bf4bde6	kediaman-zen-surya	Kediaman Zen Surya	Kota Sukabumi	0.5115	0.3625	0.4135	0.4292	19	f	2026-11-09 17:50:23.063039+00
dced0a87-a87a-4982-9cd4-dfbde3a3ed9d	kediaman-zen-surya	Kediaman Zen Surya	Bandung	0.5519	0.325	0.4231	0.4333	17	f	2026-11-09 17:50:23.063039+00
d6c9b657-483a-4b86-9936-632e4ded2cd2	kediaman-zen-surya	Kediaman Zen Surya	Bandung Barat	0.4712	0.3375	0.4038	0.4042	25	f	2026-11-09 17:50:23.063039+00
8de107d8-0271-4894-b6cc-8a9c20a03e0a	kediaman-zen-surya	Kediaman Zen Surya	Bekasi	0.3769	0.6125	0.2981	0.4292	19	f	2026-11-09 17:50:23.063039+00
ce24e8f0-5fc5-4891-945b-f0dbf79b980d	kediaman-zen-surya	Kediaman Zen Surya	Bogor	0.6865	0.4875	0.3654	0.5131	5	t	2026-11-09 17:50:23.063039+00
39ec450b-b703-4a02-8f76-28a190056aa3	kediaman-zen-surya	Kediaman Zen Surya	Ciamis	0.6192	0.475	0.4808	0.525	2	t	2026-11-09 17:50:23.063039+00
c5982e83-1c63-4d50-9230-aa2e965397e4	kediaman-zen-surya	Kediaman Zen Surya	Cianjur	0.6327	0.375	0.4423	0.4833	10	f	2026-11-09 17:50:23.063039+00
a2973ca1-417d-4b98-be1b-f58e1d1ff299	kediaman-zen-surya	Kediaman Zen Surya	Cirebon	0.4308	0.5875	0.2692	0.4292	19	f	2026-11-09 17:50:23.063039+00
b4997ddc-7d46-49d6-9096-ecee94cd8538	kediaman-zen-surya	Kediaman Zen Surya	Garut	0.5788	0.35	0.4615	0.4635	13	f	2026-11-09 17:50:23.063039+00
6fa39fdf-655a-4b92-9a21-3e23da346abe	kediaman-zen-surya	Kediaman Zen Surya	Indramayu	0.35	0.65	0.25	0.4167	24	f	2026-11-09 17:50:23.063039+00
6781e441-b985-446c-9c0c-d73e87e09e5b	kediaman-zen-surya	Kediaman Zen Surya	Karawang	0.3635	0.625	0.2885	0.4256	23	f	2026-11-09 17:50:23.063039+00
da0d543e-4bda-42d8-a528-3bb6b9526d2c	kediaman-zen-surya	Kediaman Zen Surya	Kota Bandung	0.3904	0.4125	0.375	0.3926	26	f	2026-11-09 17:50:23.063039+00
28a14b04-1136-42a7-a810-d71272e5f288	kediaman-zen-surya	Kediaman Zen Surya	Kota Tasikmalaya	0.6731	0.425	0.5	0.5327	1	t	2026-11-09 17:50:23.063039+00
4fce8115-2e2c-4f59-9779-4ddee7f79d15	kediaman-zen-surya	Kediaman Zen Surya	Kota Banjar	0.525	0.55	0.4712	0.5154	3	t	2026-11-09 17:50:23.063039+00
93f26288-b562-4bd9-8547-021d9829e94b	kediaman-zen-surya	Kediaman Zen Surya	Kota Bekasi	0.4173	0.6375	0.3077	0.4542	14	f	2026-11-09 17:50:23.063039+00
4b61f668-f5dc-4f03-8694-14bb46f07a73	kediaman-zen-surya	Kediaman Zen Surya	Kota Bogor	0.7	0.4625	0.3558	0.5061	8	f	2026-11-09 17:50:23.063039+00
c9c5b07b-4255-477e-bd4c-875582548627	kediaman-zen-surya	Kediaman Zen Surya	Kota Cimahi	0.4038	0.3875	0.3846	0.392	27	f	2026-11-09 17:50:23.063039+00
dce0cef4-0905-4e9e-bbbe-0b3bd6cc2020	kediaman-zen-surya	Kediaman Zen Surya	Kota Cirebon	0.4577	0.575	0.2596	0.4308	18	f	2026-11-09 17:50:23.063039+00
8412b803-8cc7-4e7c-8da7-42bda8bcbed1	kediaman-zen-surya	Kediaman Zen Surya	Kota Depok	0.5923	0.6	0.3365	0.5096	7	t	2026-11-09 17:50:23.063039+00
0e5794e2-2626-49d3-a2b5-a9b8bbe3592f	kediaman-zen-surya	Kediaman Zen Surya	Kuningan	0.5385	0.5125	0.3942	0.4817	11	f	2026-11-09 17:50:23.063039+00
1a5a85ca-d6d5-4d32-b656-ea86eb15a245	kediaman-zen-surya	Kediaman Zen Surya	Sukabumi	0.6462	0.4375	0.4519	0.5119	6	t	2026-11-09 17:50:23.063039+00
4f07654d-2a0a-4ffe-a8d8-21ffcc8d7305	kediaman-zen-surya	Kediaman Zen Surya	Sumedang	0.4846	0.5	0.3269	0.4372	16	f	2026-11-09 17:50:23.063039+00
cbf5d473-d718-4b94-846d-06c2752bcacc	kediaman-zen-surya	Kediaman Zen Surya	Tasikmalaya	0.6058	0.4	0.4904	0.4987	9	f	2026-11-09 17:50:23.063039+00
1db1a62d-69b1-40f2-a010-2eed7ac056f3	kediaman-zen-surya	Kediaman Zen Surya	Majalengka	0.4981	0.5375	0.3173	0.451	15	f	2026-11-09 17:50:23.063039+00
35b58d33-a046-4935-83ef-9654890ec7bd	kediaman-zen-surya	Kediaman Zen Surya	Pangandaran	0.6596	0.45	0.4327	0.5141	4	t	2026-11-09 17:50:23.063039+00
973e85dc-7e3f-4197-b17e-7bbc6e87dbd3	kediaman-zen-surya	Kediaman Zen Surya	Purwakarta	0.5654	0.525	0.3462	0.4788	12	f	2026-11-09 17:50:23.063039+00
3b7f4b93-e621-44c5-9cab-1447c0cf7f73	kediaman-zen-surya	Kediaman Zen Surya	Subang	0.4442	0.5625	0.2788	0.4285	22	f	2026-11-09 17:50:23.063039+00
2d75d509-8cc3-4f65-bdd8-041284aa857a	rumah-palem-samudra	Rumah Palem Samudra	Kota Sukabumi	\N	0.3067	0.4135	0.3601	24	f	2026-11-09 17:50:23.063039+00
fdd6836f-ea83-4ed5-9c46-63a06749642d	rumah-palem-samudra	Rumah Palem Samudra	Bandung	\N	0.275	0.4231	0.349	26	f	2026-11-09 17:50:23.063039+00
f5fd3555-eb69-4fc7-b2c7-54b25c38f49b	rumah-palem-samudra	Rumah Palem Samudra	Bandung Barat	\N	0.2856	0.4038	0.3447	27	f	2026-11-09 17:50:23.063039+00
1bf38231-e1ea-490e-8c0c-797c8d7f5f61	rumah-palem-samudra	Rumah Palem Samudra	Bekasi	\N	0.5183	0.2981	0.4082	10	f	2026-11-09 17:50:23.063039+00
eae3e2ff-c677-4077-b8c4-f733c871dcac	rumah-palem-samudra	Rumah Palem Samudra	Bogor	\N	0.4125	0.3654	0.3889	14	f	2026-11-09 17:50:23.063039+00
ac883999-98b4-4957-ad7e-264f4c6d2db7	rumah-palem-samudra	Rumah Palem Samudra	Ciamis	\N	0.4019	0.4808	0.4413	2	t	2026-11-09 17:50:23.063039+00
89850fc2-b265-4ec8-8878-f58cff98f7e3	rumah-palem-samudra	Rumah Palem Samudra	Cianjur	\N	0.3173	0.4423	0.3798	17	f	2026-11-09 17:50:23.063039+00
3557a47f-a165-4322-842d-68a9590402a8	rumah-palem-samudra	Rumah Palem Samudra	Cirebon	\N	0.4971	0.2692	0.3832	16	f	2026-11-09 17:50:23.063039+00
7de0cd58-d3f0-4c5a-b59c-f70187af7084	rumah-palem-samudra	Rumah Palem Samudra	Garut	\N	0.2962	0.4615	0.3788	18	f	2026-11-09 17:50:23.063039+00
9abcf9aa-699f-4435-b308-65d7b353d468	rumah-palem-samudra	Rumah Palem Samudra	Indramayu	\N	0.55	0.25	0.4	12	f	2026-11-09 17:50:23.063039+00
a3036ac5-7726-4cb8-ab94-5296305db61f	rumah-palem-samudra	Rumah Palem Samudra	Karawang	\N	0.5288	0.2885	0.4087	9	f	2026-11-09 17:50:23.063039+00
da954d52-afa9-4e39-9097-c7c4ba911883	rumah-palem-samudra	Rumah Palem Samudra	Kota Bandung	\N	0.349	0.375	0.362	23	f	2026-11-09 17:50:23.063039+00
169db72b-00d6-487d-8ad9-e8c08ffe2a1a	rumah-palem-samudra	Rumah Palem Samudra	Kota Tasikmalaya	\N	0.3596	0.5	0.4298	3	t	2026-11-09 17:50:23.063039+00
f2067baf-41df-47ec-8bb4-fafa0046c914	rumah-palem-samudra	Rumah Palem Samudra	Kota Banjar	\N	0.4654	0.4712	0.4683	1	t	2026-11-09 17:50:23.063039+00
7ffa4421-ebb2-48f3-91c4-0ee9ab843d40	rumah-palem-samudra	Rumah Palem Samudra	Kota Bekasi	\N	0.5394	0.3077	0.4236	4	t	2026-11-09 17:50:23.063039+00
4d829a1a-a1cb-4d3a-9fa0-0816ea1535a6	rumah-palem-samudra	Rumah Palem Samudra	Kota Bogor	\N	0.3913	0.3558	0.3736	21	f	2026-11-09 17:50:23.063039+00
32725abd-d9fe-404f-a5f6-841d0129a1ac	rumah-palem-samudra	Rumah Palem Samudra	Kota Cimahi	\N	0.3279	0.3846	0.3562	25	f	2026-11-09 17:50:23.063039+00
2535760e-e85c-4b50-88c2-95aefdeb6c3e	rumah-palem-samudra	Rumah Palem Samudra	Kota Cirebon	\N	0.4865	0.2596	0.3731	22	f	2026-11-09 17:50:23.063039+00
2f18ce6f-56f5-4203-bfc6-763c86cef8de	rumah-palem-samudra	Rumah Palem Samudra	Kota Depok	\N	0.5077	0.3365	0.4221	5	t	2026-11-09 17:50:23.063039+00
a12a20a1-3b4a-45c4-9aad-85bc13778057	rumah-palem-samudra	Rumah Palem Samudra	Kuningan	\N	0.4337	0.3942	0.4139	7	t	2026-11-09 17:50:23.063039+00
3d2ba796-92b8-4df7-87ae-3bb6e40a7681	rumah-palem-samudra	Rumah Palem Samudra	Sukabumi	\N	0.3702	0.4519	0.4111	8	f	2026-11-09 17:50:23.063039+00
fd599c18-564d-455b-96d9-0fab133b8f7a	rumah-palem-samudra	Rumah Palem Samudra	Sumedang	\N	0.4231	0.3269	0.375	20	f	2026-11-09 17:50:23.063039+00
41610c1a-93ba-4339-acc3-940daa50141f	rumah-palem-samudra	Rumah Palem Samudra	Tasikmalaya	\N	0.3385	0.4904	0.4144	6	t	2026-11-09 17:50:23.063039+00
a4e11086-62fa-4a55-a348-6528e95827dd	rumah-palem-samudra	Rumah Palem Samudra	Majalengka	\N	0.4548	0.3173	0.3861	15	f	2026-11-09 17:50:23.063039+00
ea39ee8e-dc54-496a-ade1-705dbdb4401e	rumah-palem-samudra	Rumah Palem Samudra	Pangandaran	\N	0.3808	0.4327	0.4067	11	f	2026-11-09 17:50:23.063039+00
7606a01b-82a4-48e3-b516-1b2fab4ac05a	rumah-palem-samudra	Rumah Palem Samudra	Purwakarta	\N	0.4442	0.3462	0.3952	13	f	2026-11-09 17:50:23.063039+00
7a1169ea-d59a-43b9-b257-ef3084efd3a1	rumah-palem-samudra	Rumah Palem Samudra	Subang	\N	0.476	0.2788	0.3774	19	f	2026-11-09 17:50:23.063039+00
343113b5-46b2-4add-a9ea-859cbc86d8e3	griya-nusa-lestari	Griya Nusa Lestari	Kota Sukabumi	0.4385	0.1394	0.3721	0.3167	15	f	2026-11-09 17:50:23.063039+00
e8189eee-751b-4f9a-84ef-3af681554894	griya-nusa-lestari	Griya Nusa Lestari	Bandung	0.4731	0.125	0.3808	0.3263	14	f	2026-11-09 17:50:23.063039+00
243fea03-34c0-4fac-af69-80250afdb4d0	griya-nusa-lestari	Griya Nusa Lestari	Bandung Barat	0.4038	0.1298	0.3635	0.299	18	f	2026-11-09 17:50:23.063039+00
5ea0bb2e-ea43-4b78-a51a-a838cfd6c12c	griya-nusa-lestari	Griya Nusa Lestari	Bekasi	0.3231	0.2356	0.2683	0.2756	25	f	2026-11-09 17:50:23.063039+00
e0b3a27d-b0ec-4064-8f65-6a6f55e162e3	griya-nusa-lestari	Griya Nusa Lestari	Bogor	0.5885	0.1875	0.3288	0.3683	6	t	2026-11-09 17:50:23.063039+00
df8779b5-4eb0-4e9b-b634-4fc4c6b6f817	griya-nusa-lestari	Griya Nusa Lestari	Ciamis	0.5308	0.1827	0.4327	0.3821	2	t	2026-11-09 17:50:23.063039+00
e4a7f80a-c28c-4c64-b833-db1e40ab837d	griya-nusa-lestari	Griya Nusa Lestari	Cianjur	0.5423	0.1442	0.3981	0.3615	9	f	2026-11-09 17:50:23.063039+00
592cb971-99b2-4908-b79e-fe78c5cdabbc	griya-nusa-lestari	Griya Nusa Lestari	Cirebon	0.3692	0.226	0.2423	0.2792	23	f	2026-11-09 17:50:23.063039+00
13476bf5-e4d1-4f38-a91e-352e35776579	griya-nusa-lestari	Griya Nusa Lestari	Garut	0.4962	0.1346	0.4154	0.3487	10	f	2026-11-09 17:50:23.063039+00
bcfb1701-d67f-4ca9-b199-385f70eb0630	griya-nusa-lestari	Griya Nusa Lestari	Indramayu	0.3	0.25	0.225	0.2583	27	f	2026-11-09 17:50:23.063039+00
a6a4229d-c098-495a-98be-75a15b8f30d4	griya-nusa-lestari	Griya Nusa Lestari	Karawang	0.3115	0.2404	0.2596	0.2705	26	f	2026-11-09 17:50:23.063039+00
bd195f01-524c-4659-b285-f903ad15ba94	griya-nusa-lestari	Griya Nusa Lestari	Kota Bandung	0.3346	0.1587	0.3375	0.2769	24	f	2026-11-09 17:50:23.063039+00
8c93b293-2354-4954-8bfa-7b01bf698b7e	griya-nusa-lestari	Griya Nusa Lestari	Kota Tasikmalaya	0.5769	0.1635	0.45	0.3968	1	t	2026-11-09 17:50:23.063039+00
c6099d46-fc03-4bc6-aad3-09bbc160b776	griya-nusa-lestari	Griya Nusa Lestari	Kota Banjar	0.45	0.2115	0.424	0.3619	8	f	2026-11-09 17:50:23.063039+00
6d082e64-5e7f-4198-b457-7460691f632f	griya-nusa-lestari	Griya Nusa Lestari	Kota Bekasi	0.3577	0.2452	0.2769	0.2933	19	f	2026-11-09 17:50:23.063039+00
5436eada-c368-453e-b42c-8b7d4de7c30e	griya-nusa-lestari	Griya Nusa Lestari	Kota Bogor	0.6	0.1779	0.3202	0.366	7	t	2026-11-09 17:50:23.063039+00
d56a9ffc-fdb9-4bae-ab78-7e319f7bd6da	griya-nusa-lestari	Griya Nusa Lestari	Kota Cimahi	0.3462	0.149	0.3462	0.2804	22	f	2026-11-09 17:50:23.063039+00
c5a3e003-1845-4cfa-a396-f2675eb7aa92	griya-nusa-lestari	Griya Nusa Lestari	Kota Cirebon	0.3923	0.2212	0.2337	0.2824	21	f	2026-11-09 17:50:23.063039+00
1977c5f0-8e5c-4aca-8bb1-f4db7c43a131	griya-nusa-lestari	Griya Nusa Lestari	Kota Depok	0.5077	0.2308	0.3029	0.3471	11	f	2026-11-09 17:50:23.063039+00
2dbe3f80-25cf-42fa-889c-63843b23d06c	griya-nusa-lestari	Griya Nusa Lestari	Kuningan	0.4615	0.1971	0.3548	0.3378	12	f	2026-11-09 17:50:23.063039+00
e778e664-f5ee-4ba8-a4cf-cffa02285445	griya-nusa-lestari	Griya Nusa Lestari	Sukabumi	0.5538	0.1683	0.4067	0.3763	3	t	2026-11-09 17:50:23.063039+00
5701baaa-8b35-4dd9-8f6b-4a3a0cb7c42b	griya-nusa-lestari	Griya Nusa Lestari	Sumedang	0.4154	0.1923	0.2942	0.3006	17	f	2026-11-09 17:50:23.063039+00
f50a0123-840f-4847-81db-48e5f9e6bf43	griya-nusa-lestari	Griya Nusa Lestari	Tasikmalaya	0.5192	0.1538	0.4413	0.3715	5	t	2026-11-09 17:50:23.063039+00
4df8fcf4-143b-413c-8e01-6ca170e1f1e4	griya-nusa-lestari	Griya Nusa Lestari	Majalengka	0.4269	0.2067	0.2856	0.3064	16	f	2026-11-09 17:50:23.063039+00
9336038e-a012-4d69-8c45-6ce0c3cb0dd4	griya-nusa-lestari	Griya Nusa Lestari	Pangandaran	0.5654	0.1731	0.3894	0.376	4	t	2026-11-09 17:50:23.063039+00
2d75e9b4-3af2-43f5-a139-c35b014de071	griya-nusa-lestari	Griya Nusa Lestari	Purwakarta	0.4846	0.2019	0.3115	0.3327	13	f	2026-11-09 17:50:23.063039+00
7b17f42c-3db0-475b-8466-d1402eecb2bc	griya-nusa-lestari	Griya Nusa Lestari	Subang	0.3808	0.2163	0.251	0.2827	20	f	2026-11-09 17:50:23.063039+00
719b5a15-ce8b-4d7f-a4d5-0ab9b965ad5c	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Kota Sukabumi	\N	0.3904	0.3721	0.3812	25	f	2026-11-09 17:50:23.063039+00
3abe9612-e04a-4f04-b272-afa3eef3f67d	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Bandung	\N	0.35	0.3808	0.3654	26	f	2026-11-09 17:50:23.063039+00
19fb4301-3005-49b1-aaeb-4f6254d0d16d	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Bandung Barat	\N	0.3635	0.3635	0.3635	27	f	2026-11-09 17:50:23.063039+00
79b0f011-d45a-46f1-9de1-14d488600c16	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Bekasi	\N	0.6596	0.2683	0.4639	6	t	2026-11-09 17:50:23.063039+00
93284bfc-20ad-46a5-946b-6be4135dbf25	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Bogor	\N	0.525	0.3288	0.4269	17	f	2026-11-09 17:50:23.063039+00
1ce08702-10ba-4276-84e2-2f486c016687	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Ciamis	\N	0.5115	0.4327	0.4721	4	t	2026-11-09 17:50:23.063039+00
b23ccbdc-00c4-40f2-b7ca-e453933a457e	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Cianjur	\N	0.4038	0.3981	0.401	21	f	2026-11-09 17:50:23.063039+00
8422983a-c3d1-4165-9817-8b27dd61d58c	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Cirebon	\N	0.6327	0.2423	0.4375	12	f	2026-11-09 17:50:23.063039+00
f32b3e55-0b12-44bf-91aa-0f9f42d171fe	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Garut	\N	0.3769	0.4154	0.3962	22	f	2026-11-09 17:50:23.063039+00
95e7049b-ab36-42d9-a6b9-7621a49eaace	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Indramayu	\N	0.7	0.225	0.4625	7	t	2026-11-09 17:50:23.063039+00
e1cbbb51-8a64-4211-ac26-6fba84497d39	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Karawang	\N	0.6731	0.2596	0.4663	5	t	2026-11-09 17:50:23.063039+00
3196ebe3-49b8-40f9-aabd-15e7ad5aa5c9	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Kota Bandung	\N	0.4442	0.3375	0.3909	23	f	2026-11-09 17:50:23.063039+00
12f0be07-49da-491c-ba40-7e8d1216e256	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Kota Tasikmalaya	\N	0.4577	0.45	0.4538	8	f	2026-11-09 17:50:23.063039+00
0c26c7f2-2fb3-4df1-9060-e9dc7e89c485	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Kota Banjar	\N	0.5923	0.424	0.5082	1	t	2026-11-09 17:50:23.063039+00
132e6d88-e3df-465c-9c44-aefbf42163ae	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Kota Bekasi	\N	0.6865	0.2769	0.4817	2	t	2026-11-09 17:50:23.063039+00
6cd097b7-cd9d-45fb-a946-688eb1842283	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Kota Bogor	\N	0.4981	0.3202	0.4091	20	f	2026-11-09 17:50:23.063039+00
91d1b561-f914-4e8d-86e7-6fae4167535c	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Kota Cimahi	\N	0.4173	0.3462	0.3817	24	f	2026-11-09 17:50:23.063039+00
e174cd8c-1936-4dda-9741-1c6e4fe98ebd	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Kota Cirebon	\N	0.6192	0.2337	0.4264	18	f	2026-11-09 17:50:23.063039+00
a743698e-3101-4606-b1cb-f7a34b7452d1	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Kota Depok	\N	0.6462	0.3029	0.4745	3	t	2026-11-09 17:50:23.063039+00
5bc0f5ea-455c-4b7d-9a94-0dc677011a10	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Kuningan	\N	0.5519	0.3548	0.4534	9	f	2026-11-09 17:50:23.063039+00
5617c274-604b-4203-9cca-049bc46d2455	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Sukabumi	\N	0.4712	0.4067	0.4389	10	f	2026-11-09 17:50:23.063039+00
8e1f5754-a84f-46c9-826b-ba900928498b	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Sumedang	\N	0.5385	0.2942	0.4163	19	f	2026-11-09 17:50:23.063039+00
ddc12e39-6b8a-48c2-8786-f88a3dbe3d50	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Tasikmalaya	\N	0.4308	0.4413	0.4361	14	f	2026-11-09 17:50:23.063039+00
34467233-4384-44a7-99dc-b58284b6fcef	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Majalengka	\N	0.5788	0.2856	0.4322	15	f	2026-11-09 17:50:23.063039+00
4cd4d1ea-97f6-4b9b-8886-f924c1ffcf05	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Pangandaran	\N	0.4846	0.3894	0.437	13	f	2026-11-09 17:50:23.063039+00
bc1a4bac-c8c4-40b4-9a90-602055237fe0	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Purwakarta	\N	0.5654	0.3115	0.4385	11	f	2026-11-09 17:50:23.063039+00
54a1bbf3-efb5-435b-af22-56b702fcb5c2	rumah-dinamis-cempaka	Rumah Dinamis Cempaka	Subang	\N	0.6058	0.251	0.4284	16	f	2026-11-09 17:50:23.063039+00
282d860c-8443-48d3-8522-6b2777fefee8	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Kota Sukabumi	0.5846	0.4322	0.4341	0.4837	23	f	2026-11-09 17:50:23.063039+00
c539b990-6578-4bad-bcc8-a742493298aa	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Bandung	0.6308	0.3875	0.4442	0.4875	22	f	2026-11-09 17:50:23.063039+00
7f2b92eb-e65b-4c3d-9b69-0eb84da7d6f2	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Bandung Barat	0.5385	0.4024	0.424	0.455	25	f	2026-11-09 17:50:23.063039+00
4b572b92-6134-4090-9966-b92143a12234	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Bekasi	0.4308	0.7303	0.313	0.4913	19	f	2026-11-09 17:50:23.063039+00
a0a31774-f81f-4cf0-b02c-776ad3e583ed	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Bogor	0.7846	0.5812	0.3837	0.5832	4	t	2026-11-09 17:50:23.063039+00
27fd5543-6d73-4f13-b657-6342eed786b8	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Ciamis	0.7077	0.5663	0.5048	0.5929	2	t	2026-11-09 17:50:23.063039+00
39d418a4-dd64-4dab-b66f-c15dab622de4	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Cianjur	0.7231	0.4471	0.4644	0.5449	12	f	2026-11-09 17:50:23.063039+00
68505646-8aa9-41cf-844f-83d89bdd8676	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Cirebon	0.4923	0.7005	0.2827	0.4918	18	f	2026-11-09 17:50:23.063039+00
783b4867-9bc6-4a20-846e-05a0e50c406b	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Garut	0.6615	0.4173	0.4846	0.5212	13	f	2026-11-09 17:50:23.063039+00
62047159-52c3-40b8-8745-96f0fcbdcb26	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Indramayu	0.4	0.775	0.2625	0.4792	24	f	2026-11-09 17:50:23.063039+00
0b46559d-621e-41b0-b04b-7cd193c58b1d	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Karawang	0.4154	0.7452	0.3029	0.4878	21	f	2026-11-09 17:50:23.063039+00
ab60de32-1f42-490a-a539-6093954271d6	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Kota Bandung	0.4462	0.4918	0.3938	0.4439	26	f	2026-11-09 17:50:23.063039+00
bc93de66-a271-48bf-978e-e235453f6563	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Kota Tasikmalaya	0.7692	0.5067	0.525	0.6003	1	t	2026-11-09 17:50:23.063039+00
557d1aaa-102d-468d-b226-b210b3bdce57	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Kota Banjar	0.6	0.6558	0.4947	0.5835	3	t	2026-11-09 17:50:23.063039+00
cfbde120-fd5a-4aaf-8d0d-63ac7023590a	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Kota Bekasi	0.4769	0.7601	0.3231	0.52	14	f	2026-11-09 17:50:23.063039+00
b1c4f9ef-fe2b-4ca0-ade4-142cf648adce	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Kota Bogor	0.8	0.5514	0.3736	0.575	8	f	2026-11-09 17:50:23.063039+00
707c3ead-2f99-4cf8-b81f-db18101e7cdf	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Kota Cimahi	0.4615	0.462	0.4038	0.4425	27	f	2026-11-09 17:50:23.063039+00
2799b564-5862-459c-b919-708e5b9c6f0c	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Kota Cirebon	0.5231	0.6856	0.2726	0.4938	17	f	2026-11-09 17:50:23.063039+00
cd75cef2-399e-42be-99ac-654f5670bad8	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Kota Depok	0.6769	0.7154	0.3534	0.5819	5	t	2026-11-09 17:50:23.063039+00
d7b965e2-ebcd-45a0-a1d6-9fcca856286e	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Kuningan	0.6154	0.6111	0.4139	0.5468	10	f	2026-11-09 17:50:23.063039+00
c21c329a-b7e5-4001-b9e3-5c27bf86857b	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Sukabumi	0.7385	0.5216	0.4745	0.5782	7	t	2026-11-09 17:50:23.063039+00
b0e54a46-8d62-4ba6-ab0b-27a4e902ed99	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Sumedang	0.5538	0.5962	0.3433	0.4978	16	f	2026-11-09 17:50:23.063039+00
7ba4b236-77ac-430c-95fc-5ca2280fbcea	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Tasikmalaya	0.6923	0.4769	0.5149	0.5614	9	f	2026-11-09 17:50:23.063039+00
294a80b2-2293-42a5-9bc8-98346b21bc65	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Majalengka	0.5692	0.6409	0.3332	0.5144	15	f	2026-11-09 17:50:23.063039+00
189105fc-3803-462b-9022-4bc2f9e103a5	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Pangandaran	0.7538	0.5365	0.4543	0.5816	6	t	2026-11-09 17:50:23.063039+00
fa0e1438-19ee-4321-9c5a-240b01619fde	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Purwakarta	0.6462	0.626	0.3635	0.5452	11	f	2026-11-09 17:50:23.063039+00
8265ddf5-4e61-47d0-a8cc-5b12e4fe8a36	rumah-perspektif-pelangi	Rumah Perspektif Pelangi	Subang	0.5077	0.6707	0.2928	0.4904	20	f	2026-11-09 17:50:23.063039+00
2649afb8-ef99-443f-be9d-65cf82c3df56	rumah-limasan-taman	Rumah Limasan Taman	Kota Sukabumi	0.5042	0.1952	0.4273	0.3756	15	f	2026-11-09 17:50:23.063039+00
5fee4baf-0522-4c01-ab19-d621957cd8f4	rumah-limasan-taman	Rumah Limasan Taman	Bandung	0.544	0.175	0.4372	0.3854	14	f	2026-11-09 17:50:23.063039+00
484af733-4092-4714-b2de-4e868163573f	rumah-limasan-taman	Rumah Limasan Taman	Bandung Barat	0.4644	0.1817	0.4173	0.3545	19	f	2026-11-09 17:50:23.063039+00
37dc0556-5a98-45bb-8e48-5f857f680410	rumah-limasan-taman	Rumah Limasan Taman	Bekasi	0.3715	0.3298	0.308	0.3365	23	f	2026-11-09 17:50:23.063039+00
f07fe58b-4e83-421d-9745-c71dcb87bff9	rumah-limasan-taman	Rumah Limasan Taman	Bogor	0.6767	0.2625	0.3776	0.4389	6	t	2026-11-09 17:50:23.063039+00
f7992b16-e24c-4473-87f6-b6cab0885661	rumah-limasan-taman	Rumah Limasan Taman	Ciamis	0.6104	0.2558	0.4968	0.4543	2	t	2026-11-09 17:50:23.063039+00
5341678b-de45-427c-ba3b-b6f8b716fffc	rumah-limasan-taman	Rumah Limasan Taman	Cianjur	0.6237	0.2019	0.4571	0.4276	9	f	2026-11-09 17:50:23.063039+00
aa82566a-d798-4bf2-9337-b3478d689e09	rumah-limasan-taman	Rumah Limasan Taman	Cirebon	0.4246	0.3163	0.2782	0.3397	22	f	2026-11-09 17:50:23.063039+00
d0c02faf-ccbf-4edb-9e87-6a74cda5dc81	rumah-limasan-taman	Rumah Limasan Taman	Garut	0.5706	0.1885	0.477	0.412	11	f	2026-11-09 17:50:23.063039+00
7998b94c-fa0d-4211-b4f2-8dbce617f803	rumah-limasan-taman	Rumah Limasan Taman	Indramayu	0.345	0.35	0.2584	0.3178	27	f	2026-11-09 17:50:23.063039+00
0e0a02b3-d22d-416f-81fe-327a1600c19e	rumah-limasan-taman	Rumah Limasan Taman	Karawang	0.3583	0.3365	0.2981	0.331	26	f	2026-11-09 17:50:23.063039+00
934a4d31-f895-4137-9ef3-fa70c1e5ab67	rumah-limasan-taman	Rumah Limasan Taman	Kota Bandung	0.3848	0.2221	0.3875	0.3315	25	f	2026-11-09 17:50:23.063039+00
c9eb2cda-7fb8-4415-883a-1c5e312cc9a2	rumah-limasan-taman	Rumah Limasan Taman	Kota Tasikmalaya	0.6635	0.2288	0.5167	0.4697	1	t	2026-11-09 17:50:23.063039+00
42df5dc5-4b04-4696-ab75-7a04ac5bf71f	rumah-limasan-taman	Rumah Limasan Taman	Kota Banjar	0.5175	0.2962	0.4869	0.4335	8	f	2026-11-09 17:50:23.063039+00
9dc06c84-fd30-4385-9f0a-622b8ff03266	rumah-limasan-taman	Rumah Limasan Taman	Kota Bekasi	0.4113	0.3433	0.318	0.3575	18	f	2026-11-09 17:50:23.063039+00
2918ff73-2ccf-44f9-bf89-f2ab448b4a3a	rumah-limasan-taman	Rumah Limasan Taman	Kota Bogor	0.69	0.249	0.3677	0.4356	7	t	2026-11-09 17:50:23.063039+00
37e438c7-c8b7-43ce-8d38-ee26de18fc62	rumah-limasan-taman	Rumah Limasan Taman	Kota Cimahi	0.3981	0.2087	0.3975	0.3347	24	f	2026-11-09 17:50:23.063039+00
6a1c5fda-db57-4cb0-975c-5ff8091156fe	rumah-limasan-taman	Rumah Limasan Taman	Kota Cirebon	0.4512	0.3096	0.2683	0.343	20	f	2026-11-09 17:50:23.063039+00
c9fd8a7d-75b8-44cd-b475-9edc3f4c652e	rumah-limasan-taman	Rumah Limasan Taman	Kota Depok	0.5838	0.3231	0.3478	0.4182	10	f	2026-11-09 17:50:23.063039+00
fa7ee124-ebbb-4f03-ad72-4f785d2ac458	rumah-limasan-taman	Rumah Limasan Taman	Kuningan	0.5308	0.276	0.4074	0.4047	12	f	2026-11-09 17:50:23.063039+00
5e77ecef-253e-43f2-96d9-dca63370c299	rumah-limasan-taman	Rumah Limasan Taman	Sukabumi	0.6369	0.2356	0.467	0.4465	3	t	2026-11-09 17:50:23.063039+00
c2c428f0-d1f7-4a56-aa91-3cb7afb57c66	rumah-limasan-taman	Rumah Limasan Taman	Sumedang	0.4777	0.2692	0.3378	0.3616	17	f	2026-11-09 17:50:23.063039+00
eba846da-d16b-444a-9dfa-5be1f4bdc0d1	rumah-limasan-taman	Rumah Limasan Taman	Tasikmalaya	0.5971	0.2154	0.5068	0.4398	5	t	2026-11-09 17:50:23.063039+00
dc2a2b79-5d47-4725-9c5f-923022b7d008	rumah-limasan-taman	Rumah Limasan Taman	Majalengka	0.491	0.2894	0.3279	0.3694	16	f	2026-11-09 17:50:23.063039+00
fca670c3-9008-4b76-8a22-b46af7440369	rumah-limasan-taman	Rumah Limasan Taman	Pangandaran	0.6502	0.2423	0.4471	0.4465	3	t	2026-11-09 17:50:23.063039+00
b27a348f-3e3b-4498-b637-74921a5140b9	rumah-limasan-taman	Rumah Limasan Taman	Purwakarta	0.5573	0.2827	0.3577	0.3992	13	f	2026-11-09 17:50:23.063039+00
e1ab9b14-3ac2-418b-8225-3f43a32a0ba1	rumah-limasan-taman	Rumah Limasan Taman	Subang	0.4379	0.3029	0.2882	0.343	20	f	2026-11-09 17:50:23.063039+00
1611a14c-28f9-42b7-8168-782301f4884c	rumah-fasad-taman	Rumah Fasad Taman	Kota Sukabumi	0.5115	0.251	\N	0.3813	24	f	2026-11-09 17:50:23.063039+00
97492fd1-8763-46d4-9855-548196c91852	rumah-fasad-taman	Rumah Fasad Taman	Bandung	0.5519	0.225	\N	0.3885	23	f	2026-11-09 17:50:23.063039+00
fe87d5eb-2bfa-41b8-88ef-d93a8e859a5f	rumah-fasad-taman	Rumah Fasad Taman	Bandung Barat	0.4712	0.2337	\N	0.3524	25	f	2026-11-09 17:50:23.063039+00
573d47dd-2ebb-4607-a9ce-fb41c34a4e94	rumah-fasad-taman	Rumah Fasad Taman	Bekasi	0.3769	0.424	\N	0.4005	20	f	2026-11-09 17:50:23.063039+00
ce721083-bb7b-43f0-8ef1-ec70aa2569e8	rumah-fasad-taman	Rumah Fasad Taman	Bogor	0.6865	0.3375	\N	0.512	1	t	2026-11-09 17:50:23.063039+00
4aa3cc45-785f-427b-9b33-f390ea2e4da4	rumah-fasad-taman	Rumah Fasad Taman	Ciamis	0.6192	0.3288	\N	0.474	7	t	2026-11-09 17:50:23.063039+00
6d05537f-a9e3-4f1a-8888-82c992315e6d	rumah-fasad-taman	Rumah Fasad Taman	Cianjur	0.6327	0.2596	\N	0.4462	11	f	2026-11-09 17:50:23.063039+00
9f4660dd-020d-4e61-84e6-ee3275f8837f	rumah-fasad-taman	Rumah Fasad Taman	Cirebon	0.4308	0.4067	\N	0.4188	16	f	2026-11-09 17:50:23.063039+00
fb7392c4-a1c7-4385-a26b-c66a35fd9e74	rumah-fasad-taman	Rumah Fasad Taman	Garut	0.5788	0.2423	\N	0.4106	19	f	2026-11-09 17:50:23.063039+00
81cba335-e0bd-49b0-ac29-974824250b11	rumah-fasad-taman	Rumah Fasad Taman	Indramayu	0.35	0.45	\N	0.4	21	f	2026-11-09 17:50:23.063039+00
2d13237b-feb3-406c-84f0-1fc4b588e3d6	rumah-fasad-taman	Rumah Fasad Taman	Karawang	0.3635	0.4327	\N	0.3981	22	f	2026-11-09 17:50:23.063039+00
b3493581-b3d1-4780-aa78-2162651b8c68	rumah-fasad-taman	Rumah Fasad Taman	Kota Bandung	0.3904	0.2856	\N	0.338	26	f	2026-11-09 17:50:23.063039+00
bef1b86a-40bf-4dc6-a4ba-0a853ee9722d	rumah-fasad-taman	Rumah Fasad Taman	Kota Tasikmalaya	0.6731	0.2942	\N	0.4837	5	t	2026-11-09 17:50:23.063039+00
79cd0881-84c3-4237-9e97-df8a31d3f85c	rumah-fasad-taman	Rumah Fasad Taman	Kota Banjar	0.525	0.3808	\N	0.4529	9	f	2026-11-09 17:50:23.063039+00
47fb7a79-52f2-4a0d-959c-8473620c6480	rumah-fasad-taman	Rumah Fasad Taman	Kota Bekasi	0.4173	0.4413	\N	0.4293	14	f	2026-11-09 17:50:23.063039+00
3465bdf1-f4a8-48c6-948c-c29c4603248e	rumah-fasad-taman	Rumah Fasad Taman	Kota Bogor	0.7	0.3202	\N	0.5101	2	t	2026-11-09 17:50:23.063039+00
8ac914ab-97f3-4b66-8ffd-eb3e8fdaca5b	rumah-fasad-taman	Rumah Fasad Taman	Kota Cimahi	0.4038	0.2683	\N	0.3361	27	f	2026-11-09 17:50:23.063039+00
d71f2844-c661-44da-b100-2ab3a9a44e8b	rumah-fasad-taman	Rumah Fasad Taman	Kota Cirebon	0.4577	0.3981	\N	0.4279	15	f	2026-11-09 17:50:23.063039+00
be5de126-6076-41a3-9e5d-2e763910e282	rumah-fasad-taman	Rumah Fasad Taman	Kota Depok	0.5923	0.4154	\N	0.5038	3	t	2026-11-09 17:50:23.063039+00
9e5a7c01-72ef-4925-b0f4-9b828764f9ff	rumah-fasad-taman	Rumah Fasad Taman	Kuningan	0.5385	0.3548	\N	0.4466	10	f	2026-11-09 17:50:23.063039+00
4b8ab6f7-029d-4d97-a3f1-c5de2da293c1	rumah-fasad-taman	Rumah Fasad Taman	Sukabumi	0.6462	0.3029	\N	0.4745	6	t	2026-11-09 17:50:23.063039+00
d67d7500-c990-44d8-a367-812c54a26147	rumah-fasad-taman	Rumah Fasad Taman	Sumedang	0.4846	0.3462	\N	0.4154	18	f	2026-11-09 17:50:23.063039+00
5225474e-fc26-400b-8b4f-8d7d5a702674	rumah-fasad-taman	Rumah Fasad Taman	Tasikmalaya	0.6058	0.2769	\N	0.4413	12	f	2026-11-09 17:50:23.063039+00
07badd88-1417-4b26-bd8e-3c420ee6fb02	rumah-fasad-taman	Rumah Fasad Taman	Majalengka	0.4981	0.3721	\N	0.4351	13	f	2026-11-09 17:50:23.063039+00
b3137623-7ad2-4fae-a6a8-33e4240ca849	rumah-fasad-taman	Rumah Fasad Taman	Pangandaran	0.6596	0.3115	\N	0.4856	4	t	2026-11-09 17:50:23.063039+00
58c8c3fa-b68b-4edd-9674-723d0d377a1c	rumah-fasad-taman	Rumah Fasad Taman	Purwakarta	0.5654	0.3635	\N	0.4644	8	f	2026-11-09 17:50:23.063039+00
3c2ed556-fc81-4dbb-b04a-6d3e5e2945a6	rumah-fasad-taman	Rumah Fasad Taman	Subang	0.4442	0.3894	\N	0.4168	17	f	2026-11-09 17:50:23.063039+00
2186d8b4-bdec-46ad-9e7d-ebd88cc3b377	rumah-wabi-dahlia	Rumah Wabi Dahlia	Kota Sukabumi	0.4385	0.2231	0.5995	0.4204	15	f	2026-11-09 17:50:23.063039+00
8840d491-4404-4518-b507-db651c791735	rumah-wabi-dahlia	Rumah Wabi Dahlia	Bandung	0.4731	0.2	0.6135	0.4288	14	f	2026-11-09 17:50:23.063039+00
e6e9743a-a08d-4305-aa94-a1217cd711fd	rumah-wabi-dahlia	Rumah Wabi Dahlia	Bandung Barat	0.4038	0.2077	0.5856	0.399	17	f	2026-11-09 17:50:23.063039+00
cb91eabc-afcd-4376-bf76-23abd343361f	rumah-wabi-dahlia	Rumah Wabi Dahlia	Bekasi	0.3231	0.3769	0.4322	0.3774	21	f	2026-11-09 17:50:23.063039+00
3cfc22e0-4218-4771-b413-aff59de6f7b3	rumah-wabi-dahlia	Rumah Wabi Dahlia	Bogor	0.5885	0.3	0.5298	0.4728	7	t	2026-11-09 17:50:23.063039+00
712d7d8c-5b5a-47f4-9698-3ab5b020cafc	rumah-wabi-dahlia	Rumah Wabi Dahlia	Ciamis	0.5308	0.2923	0.6971	0.5067	2	t	2026-11-09 17:50:23.063039+00
ee1f7178-9b9b-4cc0-9dd4-af2510ae026f	rumah-wabi-dahlia	Rumah Wabi Dahlia	Cianjur	0.5423	0.2308	0.6413	0.4715	8	f	2026-11-09 17:50:23.063039+00
e37943ae-954e-4b44-b7de-2a6e2233846e	rumah-wabi-dahlia	Rumah Wabi Dahlia	Cirebon	0.3692	0.3615	0.3904	0.3737	25	f	2026-11-09 17:50:23.063039+00
4acbac3c-ff3d-4545-bfce-bbf662825d24	rumah-wabi-dahlia	Rumah Wabi Dahlia	Garut	0.4962	0.2154	0.6692	0.4603	10	f	2026-11-09 17:50:23.063039+00
9caad002-0f82-4082-9fc4-11223a069db7	rumah-wabi-dahlia	Rumah Wabi Dahlia	Indramayu	0.3	0.4	0.3625	0.3542	27	f	2026-11-09 17:50:23.063039+00
37d1de68-d5c2-4bc0-9d77-947cc495f9ab	rumah-wabi-dahlia	Rumah Wabi Dahlia	Karawang	0.3115	0.3846	0.4183	0.3715	26	f	2026-11-09 17:50:23.063039+00
d49cd11e-7042-4d11-865a-fdde56c2166e	rumah-wabi-dahlia	Rumah Wabi Dahlia	Kota Bandung	0.3346	0.2538	0.5438	0.3774	21	f	2026-11-09 17:50:23.063039+00
95e88ecd-e2f0-4538-a815-96bcd6aa1646	rumah-wabi-dahlia	Rumah Wabi Dahlia	Kota Tasikmalaya	0.5769	0.2615	0.725	0.5212	1	t	2026-11-09 17:50:23.063039+00
68718099-9d47-4a3d-b3eb-473967401fee	rumah-wabi-dahlia	Rumah Wabi Dahlia	Kota Banjar	0.45	0.3385	0.6832	0.4905	5	t	2026-11-09 17:50:23.063039+00
c9fc13a9-970b-4bd2-b8f6-a8a83142185d	rumah-wabi-dahlia	Rumah Wabi Dahlia	Kota Bekasi	0.3577	0.3923	0.4462	0.3987	19	f	2026-11-09 17:50:23.063039+00
e036c3b4-12c1-41d6-a7ad-90a9506f3a3d	rumah-wabi-dahlia	Rumah Wabi Dahlia	Kota Bogor	0.6	0.2846	0.5159	0.4668	9	f	2026-11-09 17:50:23.063039+00
b5a40ddd-9542-423b-b5d1-6040b0a873ec	rumah-wabi-dahlia	Rumah Wabi Dahlia	Kota Cimahi	0.3462	0.2385	0.5577	0.3808	20	f	2026-11-09 17:50:23.063039+00
952e226d-608d-46bb-a2a6-eb175ffec44e	rumah-wabi-dahlia	Rumah Wabi Dahlia	Kota Cirebon	0.3923	0.3538	0.3764	0.3742	24	f	2026-11-09 17:50:23.063039+00
b952429b-426a-44d0-a5fa-d4f2f968d8d6	rumah-wabi-dahlia	Rumah Wabi Dahlia	Kota Depok	0.5077	0.3692	0.488	0.455	11	f	2026-11-09 17:50:23.063039+00
150fba1a-9748-4aff-ac86-e700c1d6b638	rumah-wabi-dahlia	Rumah Wabi Dahlia	Kuningan	0.4615	0.3154	0.5716	0.4495	12	f	2026-11-09 17:50:23.063039+00
332e7980-93fb-40c2-83d1-420540ad8290	rumah-wabi-dahlia	Rumah Wabi Dahlia	Sukabumi	0.5538	0.2692	0.6553	0.4928	3	t	2026-11-09 17:50:23.063039+00
a00c957e-b93b-44c3-8d52-7419e0ee8e60	rumah-wabi-dahlia	Rumah Wabi Dahlia	Sumedang	0.4154	0.3077	0.474	0.399	17	f	2026-11-09 17:50:23.063039+00
06ee9ba7-68ed-43ce-bb46-f588c653192e	rumah-wabi-dahlia	Rumah Wabi Dahlia	Tasikmalaya	0.5192	0.2462	0.7111	0.4921	4	t	2026-11-09 17:50:23.063039+00
6c8f1c7f-b29b-40c8-b4a6-16ad29099c55	rumah-wabi-dahlia	Rumah Wabi Dahlia	Majalengka	0.4269	0.3308	0.4601	0.4059	16	f	2026-11-09 17:50:23.063039+00
3cb21e32-1abd-45a4-80a8-170ca9703297	rumah-wabi-dahlia	Rumah Wabi Dahlia	Pangandaran	0.5654	0.2769	0.6274	0.4899	6	t	2026-11-09 17:50:23.063039+00
ad2d1bf7-d7d2-419b-82e7-e9f060d6ef91	rumah-wabi-dahlia	Rumah Wabi Dahlia	Purwakarta	0.4846	0.3231	0.5019	0.4365	13	f	2026-11-09 17:50:23.063039+00
01e432c5-8913-4b2d-abb1-9e8f34b288a2	rumah-wabi-dahlia	Rumah Wabi Dahlia	Subang	0.3808	0.3462	0.4043	0.3771	23	f	2026-11-09 17:50:23.063039+00
4beb18b4-ddf8-42f2-b842-ce5434b0033b	kediaman-rapi-utama	Kediaman Rapi Utama	Kota Sukabumi	0.3837	0.1394	0.7442	0.4224	14	f	2026-11-09 17:50:23.063039+00
a13d3a3d-a900-4b85-a9f4-855be04483aa	kediaman-rapi-utama	Kediaman Rapi Utama	Bandung	0.4139	0.125	0.7615	0.4335	12	f	2026-11-09 17:50:23.063039+00
6dd4b468-cb79-4ab4-806d-6fd74cb73f93	kediaman-rapi-utama	Kediaman Rapi Utama	Bandung Barat	0.3534	0.1298	0.7269	0.4034	16	f	2026-11-09 17:50:23.063039+00
b3c040e9-15ef-4c91-a595-484405039bbe	kediaman-rapi-utama	Kediaman Rapi Utama	Bekasi	0.2827	0.2356	0.5365	0.3516	22	f	2026-11-09 17:50:23.063039+00
d21700ef-ce7c-410f-bbc5-aef748c92221	kediaman-rapi-utama	Kediaman Rapi Utama	Bogor	0.5149	0.1875	0.6577	0.4534	9	f	2026-11-09 17:50:23.063039+00
3b93d6b0-a1d0-431e-9b79-40a2575101c3	kediaman-rapi-utama	Kediaman Rapi Utama	Ciamis	0.4644	0.1827	0.8654	0.5042	2	t	2026-11-09 17:50:23.063039+00
158cba33-10ae-4683-ae61-0d2dcd53da98	kediaman-rapi-utama	Kediaman Rapi Utama	Cianjur	0.4745	0.1442	0.7962	0.4716	7	t	2026-11-09 17:50:23.063039+00
c294807e-a9e4-4824-9f33-446300c57f5c	kediaman-rapi-utama	Kediaman Rapi Utama	Cirebon	0.3231	0.226	0.4846	0.3446	24	f	2026-11-09 17:50:23.063039+00
cac7467e-5c78-462d-8135-a4ff252247ab	kediaman-rapi-utama	Kediaman Rapi Utama	Garut	0.4341	0.1346	0.8308	0.4665	8	f	2026-11-09 17:50:23.063039+00
10cdbf75-baa5-43c9-9c91-a670d1029016	kediaman-rapi-utama	Kediaman Rapi Utama	Indramayu	0.2625	0.25	0.45	0.3208	27	f	2026-11-09 17:50:23.063039+00
a3680d46-861e-47bc-a66c-ba3073f3a8ac	kediaman-rapi-utama	Kediaman Rapi Utama	Karawang	0.2726	0.2404	0.5192	0.3441	25	f	2026-11-09 17:50:23.063039+00
e245e2b4-6552-4f0f-a649-87cbd5ea2b3c	kediaman-rapi-utama	Kediaman Rapi Utama	Kota Bandung	0.2928	0.1587	0.675	0.3755	20	f	2026-11-09 17:50:23.063039+00
8ae9e487-df5c-4a82-96a7-4d1963d7871a	kediaman-rapi-utama	Kediaman Rapi Utama	Kota Tasikmalaya	0.5048	0.1635	0.9	0.5228	1	t	2026-11-09 17:50:23.063039+00
cb4ecca4-4159-4646-877c-5c3cc1a5f1f9	kediaman-rapi-utama	Kediaman Rapi Utama	Kota Banjar	0.3938	0.2115	0.8481	0.4845	5	t	2026-11-09 17:50:23.063039+00
6a1fd18d-5dd8-40ff-a4a2-3746d70c7ca3	kediaman-rapi-utama	Kediaman Rapi Utama	Kota Bekasi	0.313	0.2452	0.5538	0.3707	21	f	2026-11-09 17:50:23.063039+00
4ae7da31-44d9-4b2c-8440-cb8caed99920	kediaman-rapi-utama	Kediaman Rapi Utama	Kota Bogor	0.525	0.1779	0.6404	0.4478	10	f	2026-11-09 17:50:23.063039+00
c4c50ba8-8983-403c-9ae3-10e0c67df1fd	kediaman-rapi-utama	Kediaman Rapi Utama	Kota Cimahi	0.3029	0.149	0.6923	0.3814	18	f	2026-11-09 17:50:23.063039+00
aefb9816-5d01-43d2-bd7b-877a619dc7b1	kediaman-rapi-utama	Kediaman Rapi Utama	Kota Cirebon	0.3433	0.2212	0.4673	0.3439	26	f	2026-11-09 17:50:23.063039+00
9e6fcbdf-e1f0-484d-a9b6-04980f895d1a	kediaman-rapi-utama	Kediaman Rapi Utama	Kota Depok	0.4442	0.2308	0.6058	0.4269	13	f	2026-11-09 17:50:23.063039+00
85a76790-c939-4bf1-87c2-42e166c85636	kediaman-rapi-utama	Kediaman Rapi Utama	Kuningan	0.4038	0.1971	0.7096	0.4369	11	f	2026-11-09 17:50:23.063039+00
76bb2b63-c85b-4cb1-bb90-ca3b74814afa	kediaman-rapi-utama	Kediaman Rapi Utama	Sukabumi	0.4846	0.1683	0.8135	0.4888	4	t	2026-11-09 17:50:23.063039+00
2e2df243-c997-431b-988a-d0914bd1e815	kediaman-rapi-utama	Kediaman Rapi Utama	Sumedang	0.3635	0.1923	0.5885	0.3814	18	f	2026-11-09 17:50:23.063039+00
963b9a63-e54a-4abc-be93-4843034e5dcc	kediaman-rapi-utama	Kediaman Rapi Utama	Tasikmalaya	0.4543	0.1538	0.8827	0.497	3	t	2026-11-09 17:50:23.063039+00
85283cd5-52d8-431d-adbd-1625fe2077fa	kediaman-rapi-utama	Kediaman Rapi Utama	Majalengka	0.3736	0.2067	0.5712	0.3838	17	f	2026-11-09 17:50:23.063039+00
c8639c11-03db-4f00-b2eb-2f152f933d3e	kediaman-rapi-utama	Kediaman Rapi Utama	Pangandaran	0.4947	0.1731	0.7788	0.4822	6	t	2026-11-09 17:50:23.063039+00
cdd2d2a2-a379-4c03-85ed-07acc4470a6b	kediaman-rapi-utama	Kediaman Rapi Utama	Purwakarta	0.424	0.2019	0.6231	0.4163	15	f	2026-11-09 17:50:23.063039+00
c8268df4-bd73-4516-b0fc-7e8584808781	kediaman-rapi-utama	Kediaman Rapi Utama	Subang	0.3332	0.2163	0.5019	0.3505	23	f	2026-11-09 17:50:23.063039+00
3ce3e701-b412-4284-af8c-112d969bb306	rumah-urban-anggrek	Rumah Urban Anggrek	Kota Sukabumi	0.6577	0.3904	0.0827	0.3769	24	f	2026-11-09 17:50:23.063039+00
244fe204-2fa6-4eaa-92b8-baf559fba472	rumah-urban-anggrek	Rumah Urban Anggrek	Bandung	0.7096	0.35	0.0846	0.3814	23	f	2026-11-09 17:50:23.063039+00
77735ac7-9f75-441a-baea-acca78067284	rumah-urban-anggrek	Rumah Urban Anggrek	Bandung Barat	0.6058	0.3635	0.0808	0.35	25	f	2026-11-09 17:50:23.063039+00
7ef0658a-4d2e-4f61-8991-e60346afbba3	rumah-urban-anggrek	Rumah Urban Anggrek	Bekasi	0.4846	0.6596	0.0596	0.4013	20	f	2026-11-09 17:50:23.063039+00
1abf503c-5b85-4f52-b075-efbcfb1c14b5	rumah-urban-anggrek	Rumah Urban Anggrek	Bogor	0.8827	0.525	0.0731	0.4936	1	t	2026-11-09 17:50:23.063039+00
81ee6f66-51f5-4fca-84b7-6aa23fa4d890	rumah-urban-anggrek	Rumah Urban Anggrek	Ciamis	0.7962	0.5115	0.0962	0.4679	6	t	2026-11-09 17:50:23.063039+00
9220946d-df1c-4caf-ae77-3fa64a07e9ad	rumah-urban-anggrek	Rumah Urban Anggrek	Cianjur	0.8135	0.4038	0.0885	0.4353	12	f	2026-11-09 17:50:23.063039+00
7b33cdbd-e462-4ea8-82a6-f7e9c1bee4c9	rumah-urban-anggrek	Rumah Urban Anggrek	Cirebon	0.5538	0.6327	0.0538	0.4135	16	f	2026-11-09 17:50:23.063039+00
3c7ebf0e-6bc5-4832-8103-f08d2b01ab45	rumah-urban-anggrek	Rumah Urban Anggrek	Garut	0.7442	0.3769	0.0923	0.4045	19	f	2026-11-09 17:50:23.063039+00
7fb91138-f3d1-4c99-a978-56003f37cb09	rumah-urban-anggrek	Rumah Urban Anggrek	Indramayu	0.45	0.7	0.05	0.4	21	f	2026-11-09 17:50:23.063039+00
9bc51b69-571a-45f4-b55c-50518c43020a	rumah-urban-anggrek	Rumah Urban Anggrek	Karawang	0.4673	0.6731	0.0577	0.3994	22	f	2026-11-09 17:50:23.063039+00
6e0319ef-216e-48a7-ba0d-941ead556335	rumah-urban-anggrek	Rumah Urban Anggrek	Kota Bandung	0.5019	0.4442	0.075	0.3404	26	f	2026-11-09 17:50:23.063039+00
52ea4b87-59c6-477a-a3d4-f9706c208125	rumah-urban-anggrek	Rumah Urban Anggrek	Kota Tasikmalaya	0.8654	0.4577	0.1	0.4744	4	t	2026-11-09 17:50:23.063039+00
d53ca39e-eed6-434e-89aa-7b8d6154cab6	rumah-urban-anggrek	Rumah Urban Anggrek	Kota Banjar	0.675	0.5923	0.0942	0.4538	8	f	2026-11-09 17:50:23.063039+00
5de3dda9-5c0b-46b7-8951-6670bd9a8d76	rumah-urban-anggrek	Rumah Urban Anggrek	Kota Bekasi	0.5365	0.6865	0.0615	0.4282	13	f	2026-11-09 17:50:23.063039+00
d73eb780-ada5-4af6-805d-d295adcd9803	rumah-urban-anggrek	Rumah Urban Anggrek	Kota Bogor	0.9	0.4981	0.0712	0.4897	3	t	2026-11-09 17:50:23.063039+00
365ba4ed-f13c-4347-9550-2b145756335b	rumah-urban-anggrek	Rumah Urban Anggrek	Kota Cimahi	0.5192	0.4173	0.0769	0.3378	27	f	2026-11-09 17:50:23.063039+00
857df20c-f013-4f3c-8c27-9741e540a2e4	rumah-urban-anggrek	Rumah Urban Anggrek	Kota Cirebon	0.5885	0.6192	0.0519	0.4199	15	f	2026-11-09 17:50:23.063039+00
b38a3b98-38fe-4006-bfa0-dfd7f72bc6f0	rumah-urban-anggrek	Rumah Urban Anggrek	Kota Depok	0.7615	0.6462	0.0673	0.4917	2	t	2026-11-09 17:50:23.063039+00
5f7fae21-3c78-4099-baf8-c6f7c501e7e6	rumah-urban-anggrek	Rumah Urban Anggrek	Kuningan	0.6923	0.5519	0.0788	0.441	10	f	2026-11-09 17:50:23.063039+00
e761433c-d81b-49dd-8c91-7a751e4f0a05	rumah-urban-anggrek	Rumah Urban Anggrek	Sukabumi	0.8308	0.4712	0.0904	0.4641	7	t	2026-11-09 17:50:23.063039+00
e26f6711-c5d9-4420-a660-30a3229849a9	rumah-urban-anggrek	Rumah Urban Anggrek	Sumedang	0.6231	0.5385	0.0654	0.409	18	f	2026-11-09 17:50:23.063039+00
06894fb1-1394-4997-a572-fa4a460c4465	rumah-urban-anggrek	Rumah Urban Anggrek	Tasikmalaya	0.7788	0.4308	0.0981	0.4359	11	f	2026-11-09 17:50:23.063039+00
29243ab7-3bd6-4f72-9ddb-196162e76061	rumah-urban-anggrek	Rumah Urban Anggrek	Majalengka	0.6404	0.5788	0.0635	0.4276	14	f	2026-11-09 17:50:23.063039+00
faa9b410-f8be-4d42-b6cc-6108d84f9773	rumah-urban-anggrek	Rumah Urban Anggrek	Pangandaran	0.8481	0.4846	0.0865	0.4731	5	t	2026-11-09 17:50:23.063039+00
37fc5ede-447b-4701-910b-1a3722d477fa	rumah-urban-anggrek	Rumah Urban Anggrek	Purwakarta	0.7269	0.5654	0.0692	0.4538	8	f	2026-11-09 17:50:23.063039+00
464fa18c-f7eb-4451-9cef-6a3aae3f9bc6	rumah-urban-anggrek	Rumah Urban Anggrek	Subang	0.5712	0.6058	0.0558	0.4109	17	f	2026-11-09 17:50:23.063039+00
d6266084-8832-46f8-9bcc-c652d3a632a6	hunian-putih-embun	Hunian Putih Embun	Kota Sukabumi	0.6942	0.3067	0.0827	0.3612	22	f	2026-11-09 17:50:23.063039+00
c910561b-5048-4f0a-aedc-8a46642e8296	hunian-putih-embun	Hunian Putih Embun	Bandung	0.749	0.275	0.0846	0.3696	20	f	2026-11-09 17:50:23.063039+00
83f2b8cd-0761-4c6e-86d7-3aa0e0e0e56a	hunian-putih-embun	Hunian Putih Embun	Bandung Barat	0.6394	0.2856	0.0808	0.3353	25	f	2026-11-09 17:50:23.063039+00
4c0a74aa-c8c4-4478-9724-af72151bf661	hunian-putih-embun	Hunian Putih Embun	Bekasi	0.5115	0.5183	0.0596	0.3631	21	f	2026-11-09 17:50:23.063039+00
065a7e0b-012c-46bc-98ec-1600596de607	hunian-putih-embun	Hunian Putih Embun	Bogor	0.9317	0.4125	0.0731	0.4724	1	t	2026-11-09 17:50:23.063039+00
27ac6645-5d73-49e7-a911-6e033eef5b90	hunian-putih-embun	Hunian Putih Embun	Ciamis	0.8404	0.4019	0.0962	0.4462	6	t	2026-11-09 17:50:23.063039+00
ec2f5f29-b2e0-4d08-8fe5-6e9a4948bf36	hunian-putih-embun	Hunian Putih Embun	Cianjur	0.8587	0.3173	0.0885	0.4215	10	f	2026-11-09 17:50:23.063039+00
eeec4208-c2ef-4918-8cfc-c6bc1a549c1a	hunian-putih-embun	Hunian Putih Embun	Cirebon	0.5846	0.4971	0.0538	0.3785	18	f	2026-11-09 17:50:23.063039+00
97ea7fd3-086b-4440-b6ac-aeebb94beefa	hunian-putih-embun	Hunian Putih Embun	Garut	0.7856	0.2962	0.0923	0.3913	14	f	2026-11-09 17:50:23.063039+00
acd37557-0d91-453d-9483-3487b615fafb	hunian-putih-embun	Hunian Putih Embun	Indramayu	0.475	0.55	0.05	0.3583	24	f	2026-11-09 17:50:23.063039+00
1c03d0d3-49ed-4806-a199-6e1829dbef00	hunian-putih-embun	Hunian Putih Embun	Karawang	0.4933	0.5288	0.0577	0.3599	23	f	2026-11-09 17:50:23.063039+00
08159be4-05c7-4a20-8e5d-e502c116388b	hunian-putih-embun	Hunian Putih Embun	Kota Bandung	0.5298	0.349	0.075	0.3179	26	f	2026-11-09 17:50:23.063039+00
879c4013-f5b5-4620-810d-f68f12477261	hunian-putih-embun	Hunian Putih Embun	Kota Tasikmalaya	0.9135	0.3596	0.1	0.4577	4	t	2026-11-09 17:50:23.063039+00
7f32ffba-05dc-417c-ae96-ea5f166856a0	hunian-putih-embun	Hunian Putih Embun	Kota Banjar	0.7125	0.4654	0.0942	0.424	9	f	2026-11-09 17:50:23.063039+00
28f23269-ae3c-4aa5-b75e-80086e8867b7	hunian-putih-embun	Hunian Putih Embun	Kota Bekasi	0.5663	0.5394	0.0615	0.3891	15	f	2026-11-09 17:50:23.063039+00
ba81f30f-0d12-4dc2-8c40-74b059850d2d	hunian-putih-embun	Hunian Putih Embun	Kota Bogor	0.95	0.3913	0.0712	0.4708	2	t	2026-11-09 17:50:23.063039+00
afded2d2-a5ef-449e-9d1c-4d19061a3884	hunian-putih-embun	Hunian Putih Embun	Kota Cimahi	0.5481	0.3279	0.0769	0.3176	27	f	2026-11-09 17:50:23.063039+00
289f368b-a658-4679-b09e-3f9a3c549bff	hunian-putih-embun	Hunian Putih Embun	Kota Cirebon	0.6212	0.4865	0.0519	0.3865	16	f	2026-11-09 17:50:23.063039+00
6c808434-59d4-4ea5-852e-0599a70560e8	hunian-putih-embun	Hunian Putih Embun	Kota Depok	0.8038	0.5077	0.0673	0.4596	3	t	2026-11-09 17:50:23.063039+00
41deafab-1ef0-4e83-af96-dc762ae73fe2	hunian-putih-embun	Hunian Putih Embun	Kuningan	0.7308	0.4337	0.0788	0.4144	12	f	2026-11-09 17:50:23.063039+00
10446a08-09ab-4bb0-ade4-16727a6b2350	hunian-putih-embun	Hunian Putih Embun	Sukabumi	0.8769	0.3702	0.0904	0.4458	7	t	2026-11-09 17:50:23.063039+00
d64f3d5b-758a-4277-a396-5768b483e89d	hunian-putih-embun	Hunian Putih Embun	Sumedang	0.6577	0.4231	0.0654	0.3821	17	f	2026-11-09 17:50:23.063039+00
e2b83fc7-8da8-48de-b24b-36af4fa5b37e	hunian-putih-embun	Hunian Putih Embun	Tasikmalaya	0.8221	0.3385	0.0981	0.4196	11	f	2026-11-09 17:50:23.063039+00
4f13f99a-182a-4d1c-868d-e245bfe1ecc4	hunian-putih-embun	Hunian Putih Embun	Majalengka	0.676	0.4548	0.0635	0.3981	13	f	2026-11-09 17:50:23.063039+00
279f1889-8576-4fbb-9403-383e2572dadb	hunian-putih-embun	Hunian Putih Embun	Pangandaran	0.8952	0.3808	0.0865	0.4542	5	t	2026-11-09 17:50:23.063039+00
21f189fe-5b73-4711-8013-799ad72b0c15	hunian-putih-embun	Hunian Putih Embun	Purwakarta	0.7673	0.4442	0.0692	0.4269	8	f	2026-11-09 17:50:23.063039+00
8b39bf01-0339-4a4b-a601-7bfbb5a17cf2	hunian-putih-embun	Hunian Putih Embun	Subang	0.6029	0.476	0.0558	0.3782	19	f	2026-11-09 17:50:23.063039+00
c89916aa-2393-48af-897b-69a6daa6c265	hunian-fjord-teratai	Hunian Fjord Teratai	Kota Sukabumi	0.6942	0.3067	0.2274	0.4095	21	f	2026-11-09 17:50:23.063039+00
2009b20a-633d-4570-b494-5ae478963242	hunian-fjord-teratai	Hunian Fjord Teratai	Bandung	0.749	0.275	0.2327	0.4189	17	f	2026-11-09 17:50:23.063039+00
9e9d2900-feeb-4df9-8806-76ece88c2874	hunian-fjord-teratai	Hunian Fjord Teratai	Bandung Barat	0.6394	0.2856	0.2221	0.3824	25	f	2026-11-09 17:50:23.063039+00
acae5ce6-59b4-4b50-8eea-f1be087a65ec	hunian-fjord-teratai	Hunian Fjord Teratai	Bekasi	0.5115	0.5183	0.1639	0.3979	22	f	2026-11-09 17:50:23.063039+00
7ab8a5a8-0352-4fec-9eb1-677934c1caa3	hunian-fjord-teratai	Hunian Fjord Teratai	Bogor	0.9317	0.4125	0.201	0.5151	2	t	2026-11-09 17:50:23.063039+00
4f47b520-3e7f-437b-a94a-14a88e500d8f	hunian-fjord-teratai	Hunian Fjord Teratai	Ciamis	0.8404	0.4019	0.2644	0.5022	5	t	2026-11-09 17:50:23.063039+00
efa30d62-f835-4775-86be-6541c6222b55	hunian-fjord-teratai	Hunian Fjord Teratai	Cianjur	0.8587	0.3173	0.2433	0.4731	10	f	2026-11-09 17:50:23.063039+00
838acd98-488b-4648-81be-95a01dd5a0e7	hunian-fjord-teratai	Hunian Fjord Teratai	Cirebon	0.5846	0.4971	0.1481	0.4099	20	f	2026-11-09 17:50:23.063039+00
e1980404-f70f-4f8b-9269-2dfec5a5b2aa	hunian-fjord-teratai	Hunian Fjord Teratai	Garut	0.7856	0.2962	0.2538	0.4452	13	f	2026-11-09 17:50:23.063039+00
e426411e-7fe0-402d-8451-cdeaa0295eb1	hunian-fjord-teratai	Hunian Fjord Teratai	Indramayu	0.475	0.55	0.1375	0.3875	24	f	2026-11-09 17:50:23.063039+00
aa396994-db68-4072-ab83-83d81155d2ce	hunian-fjord-teratai	Hunian Fjord Teratai	Karawang	0.4933	0.5288	0.1587	0.3936	23	f	2026-11-09 17:50:23.063039+00
58767ae9-80ca-4c44-8e45-7555582f88b0	hunian-fjord-teratai	Hunian Fjord Teratai	Kota Bandung	0.5298	0.349	0.2062	0.3617	27	f	2026-11-09 17:50:23.063039+00
cbefe9cc-99e1-423c-bbd4-596f832d266b	hunian-fjord-teratai	Hunian Fjord Teratai	Kota Tasikmalaya	0.9135	0.3596	0.275	0.516	1	t	2026-11-09 17:50:23.063039+00
725d08b5-c7a1-45e9-943e-9dcb5c2c11b9	hunian-fjord-teratai	Hunian Fjord Teratai	Kota Banjar	0.7125	0.4654	0.2591	0.479	8	f	2026-11-09 17:50:23.063039+00
362279b8-477c-4f99-991a-1f926ea945c5	hunian-fjord-teratai	Hunian Fjord Teratai	Kota Bekasi	0.5663	0.5394	0.1692	0.425	15	f	2026-11-09 17:50:23.063039+00
0028e6a4-f1c8-4263-bcc4-ae071fd253a3	hunian-fjord-teratai	Hunian Fjord Teratai	Kota Bogor	0.95	0.3913	0.1957	0.5123	3	t	2026-11-09 17:50:23.063039+00
3d38cd7f-a84b-4796-9f7b-c2220caad73b	hunian-fjord-teratai	Hunian Fjord Teratai	Kota Cimahi	0.5481	0.3279	0.2115	0.3625	26	f	2026-11-09 17:50:23.063039+00
afc982bd-64b6-47ff-aeaa-ea35cde429da	hunian-fjord-teratai	Hunian Fjord Teratai	Kota Cirebon	0.6212	0.4865	0.1428	0.4168	18	f	2026-11-09 17:50:23.063039+00
87800ca6-879d-4191-aa32-a7bd79bfdf70	hunian-fjord-teratai	Hunian Fjord Teratai	Kota Depok	0.8038	0.5077	0.1851	0.4989	6	t	2026-11-09 17:50:23.063039+00
237deab5-b8d9-446e-908f-5e45ecafeb31	hunian-fjord-teratai	Hunian Fjord Teratai	Kuningan	0.7308	0.4337	0.2168	0.4604	12	f	2026-11-09 17:50:23.063039+00
5042bd07-2d68-4130-a436-8bad1cf45993	hunian-fjord-teratai	Hunian Fjord Teratai	Sukabumi	0.8769	0.3702	0.2486	0.4986	7	t	2026-11-09 17:50:23.063039+00
cd60a835-a7c1-4c09-92a1-6a83e099c71d	hunian-fjord-teratai	Hunian Fjord Teratai	Sumedang	0.6577	0.4231	0.1798	0.4202	16	f	2026-11-09 17:50:23.063039+00
6757757e-3e77-46cb-89cb-54dec3ccb09c	hunian-fjord-teratai	Hunian Fjord Teratai	Tasikmalaya	0.8221	0.3385	0.2697	0.4768	9	f	2026-11-09 17:50:23.063039+00
3c4be7a7-ee2c-4ac1-ab58-7e1412afc4cd	hunian-fjord-teratai	Hunian Fjord Teratai	Majalengka	0.676	0.4548	0.1745	0.4351	14	f	2026-11-09 17:50:23.063039+00
88b73eca-e4eb-42a8-9481-8d48141215d1	hunian-fjord-teratai	Hunian Fjord Teratai	Pangandaran	0.8952	0.3808	0.238	0.5046	4	t	2026-11-09 17:50:23.063039+00
17a68e3e-1692-4337-b4be-eeee973630af	hunian-fjord-teratai	Hunian Fjord Teratai	Purwakarta	0.7673	0.4442	0.1904	0.4673	11	f	2026-11-09 17:50:23.063039+00
20947bb1-a512-45a6-8f6e-5bfc82f2b543	hunian-fjord-teratai	Hunian Fjord Teratai	Subang	0.6029	0.476	0.1534	0.4107	19	f	2026-11-09 17:50:23.063039+00
c0c04ef7-fe7c-4725-9c62-daed6f235bad	hunian-lengkung-permata	Hunian Lengkung Permata	Kota Sukabumi	\N	0.3904	0.4135	0.4019	24	f	2026-11-09 17:50:23.063039+00
d38d9ab7-f362-4cd3-bb98-692605f52f88	hunian-lengkung-permata	Hunian Lengkung Permata	Bandung	\N	0.35	0.4231	0.3865	26	f	2026-11-09 17:50:23.063039+00
c98ae97c-ebd4-49b6-a0e6-c015c2c1ca5a	hunian-lengkung-permata	Hunian Lengkung Permata	Bandung Barat	\N	0.3635	0.4038	0.3837	27	f	2026-11-09 17:50:23.063039+00
25db0deb-d1fa-4b86-9a76-4a5e968b7a27	hunian-lengkung-permata	Hunian Lengkung Permata	Bekasi	\N	0.6596	0.2981	0.4788	6	t	2026-11-09 17:50:23.063039+00
ebadd6c4-9a30-478a-b2aa-5307e8cfc08b	hunian-lengkung-permata	Hunian Lengkung Permata	Bogor	\N	0.525	0.3654	0.4452	16	f	2026-11-09 17:50:23.063039+00
4077466d-5507-4845-bf1d-8e81b61ac0ef	hunian-lengkung-permata	Hunian Lengkung Permata	Ciamis	\N	0.5115	0.4808	0.4962	3	t	2026-11-09 17:50:23.063039+00
9e2037d9-b803-4779-ad50-32e5daf60523	hunian-lengkung-permata	Hunian Lengkung Permata	Cianjur	\N	0.4038	0.4423	0.4231	21	f	2026-11-09 17:50:23.063039+00
e0e69309-9e15-48c0-95fa-9e2bd3f91c8a	hunian-lengkung-permata	Hunian Lengkung Permata	Cirebon	\N	0.6327	0.2692	0.451	14	f	2026-11-09 17:50:23.063039+00
1a75c25b-d6d3-4a07-8ce0-064b87dc1e47	hunian-lengkung-permata	Hunian Lengkung Permata	Garut	\N	0.3769	0.4615	0.4192	22	f	2026-11-09 17:50:23.063039+00
693e1cda-43d7-4f6c-a8d2-d71f76b95853	hunian-lengkung-permata	Hunian Lengkung Permata	Indramayu	\N	0.7	0.25	0.475	8	f	2026-11-09 17:50:23.063039+00
e307c0b1-a9e2-4c8b-a4c5-4228fe790c36	hunian-lengkung-permata	Hunian Lengkung Permata	Karawang	\N	0.6731	0.2885	0.4808	5	t	2026-11-09 17:50:23.063039+00
f29fb7fd-1802-435f-a0b4-d912254de520	hunian-lengkung-permata	Hunian Lengkung Permata	Kota Bandung	\N	0.4442	0.375	0.4096	23	f	2026-11-09 17:50:23.063039+00
25ecfb48-4731-43ac-b468-de5b50dec5e7	hunian-lengkung-permata	Hunian Lengkung Permata	Kota Tasikmalaya	\N	0.4577	0.5	0.4788	6	t	2026-11-09 17:50:23.063039+00
acca8e1f-b532-4545-83f7-d8859562be1b	hunian-lengkung-permata	Hunian Lengkung Permata	Kota Banjar	\N	0.5923	0.4712	0.5317	1	t	2026-11-09 17:50:23.063039+00
38eaf990-b0eb-4726-86f6-297935022567	hunian-lengkung-permata	Hunian Lengkung Permata	Kota Bekasi	\N	0.6865	0.3077	0.4971	2	t	2026-11-09 17:50:23.063039+00
7c17dc16-60bc-40bc-96a2-621f272e6fe0	hunian-lengkung-permata	Hunian Lengkung Permata	Kota Bogor	\N	0.4981	0.3558	0.4269	20	f	2026-11-09 17:50:23.063039+00
96ca6778-b22f-4573-89e5-2b4a2cb372ee	hunian-lengkung-permata	Hunian Lengkung Permata	Kota Cimahi	\N	0.4173	0.3846	0.401	25	f	2026-11-09 17:50:23.063039+00
f4bbcdfd-4bd2-4f18-a85a-589e635c7ce1	hunian-lengkung-permata	Hunian Lengkung Permata	Kota Cirebon	\N	0.6192	0.2596	0.4394	18	f	2026-11-09 17:50:23.063039+00
c9ec3b85-fda5-45d3-8652-8155a9cad4e0	hunian-lengkung-permata	Hunian Lengkung Permata	Kota Depok	\N	0.6462	0.3365	0.4913	4	t	2026-11-09 17:50:23.063039+00
f8f3e2b3-07cd-4a5c-9a17-fde28b02eaae	hunian-lengkung-permata	Hunian Lengkung Permata	Kuningan	\N	0.5519	0.3942	0.4731	9	f	2026-11-09 17:50:23.063039+00
6c791597-566b-4172-85e9-a125d528678e	hunian-lengkung-permata	Hunian Lengkung Permata	Sukabumi	\N	0.4712	0.4519	0.4615	10	f	2026-11-09 17:50:23.063039+00
9e9e87b5-ace1-4bfa-8013-75860893d968	hunian-lengkung-permata	Hunian Lengkung Permata	Sumedang	\N	0.5385	0.3269	0.4327	19	f	2026-11-09 17:50:23.063039+00
8fca4eed-ff18-446a-8282-3ca93af12a13	hunian-lengkung-permata	Hunian Lengkung Permata	Tasikmalaya	\N	0.4308	0.4904	0.4606	11	f	2026-11-09 17:50:23.063039+00
cd839c2e-bd7b-4176-938d-cf6b635e93e9	hunian-lengkung-permata	Hunian Lengkung Permata	Majalengka	\N	0.5788	0.3173	0.4481	15	f	2026-11-09 17:50:23.063039+00
0a12d0c6-5c80-459b-befb-a88f1fdaa7f8	hunian-lengkung-permata	Hunian Lengkung Permata	Pangandaran	\N	0.4846	0.4327	0.4587	12	f	2026-11-09 17:50:23.063039+00
31968d95-ff25-44ab-bbbc-6d700743b6e3	hunian-lengkung-permata	Hunian Lengkung Permata	Purwakarta	\N	0.5654	0.3462	0.4558	13	f	2026-11-09 17:50:23.063039+00
26c35215-1d41-4a53-b1fb-1ee305b168c1	hunian-lengkung-permata	Hunian Lengkung Permata	Subang	\N	0.6058	0.2788	0.4423	17	f	2026-11-09 17:50:23.063039+00
e8c255de-6026-470d-a4d7-84ce1d520ca1	hunian-kawung-bukit	Hunian Kawung Bukit	Kota Sukabumi	0.5115	0.251	0.4135	0.392	16	f	2026-11-09 17:50:23.063039+00
e5b4f2a9-7fd7-4013-9a44-a58592d50ee7	hunian-kawung-bukit	Hunian Kawung Bukit	Bandung	0.5519	0.225	0.4231	0.4	14	f	2026-11-09 17:50:23.063039+00
8fa1c96b-89cc-49f9-8438-09a10049885a	hunian-kawung-bukit	Hunian Kawung Bukit	Bandung Barat	0.4712	0.2337	0.4038	0.3696	21	f	2026-11-09 17:50:23.063039+00
f0b7c6b4-710a-44d8-9cfe-4c1f196af00f	hunian-kawung-bukit	Hunian Kawung Bukit	Bekasi	0.3769	0.424	0.2981	0.3663	23	f	2026-11-09 17:50:23.063039+00
b1c648bd-d122-46b0-8b95-4cf5509de57e	hunian-kawung-bukit	Hunian Kawung Bukit	Bogor	0.6865	0.3375	0.3654	0.4631	5	t	2026-11-09 17:50:23.063039+00
d3e02c06-b627-4488-8a9e-1f14bf98b14a	hunian-kawung-bukit	Hunian Kawung Bukit	Ciamis	0.6192	0.3288	0.4808	0.4763	2	t	2026-11-09 17:50:23.063039+00
0591eed6-7200-4d78-b5ea-d79d5f5d324c	hunian-kawung-bukit	Hunian Kawung Bukit	Cianjur	0.6327	0.2596	0.4423	0.4449	10	f	2026-11-09 17:50:23.063039+00
b21ab035-c6d8-463d-ae9d-e37346741b9f	hunian-kawung-bukit	Hunian Kawung Bukit	Cirebon	0.4308	0.4067	0.2692	0.3689	22	f	2026-11-09 17:50:23.063039+00
54e92539-3b80-41aa-9119-196c7a2b6371	hunian-kawung-bukit	Hunian Kawung Bukit	Garut	0.5788	0.2423	0.4615	0.4276	12	f	2026-11-09 17:50:23.063039+00
51a17461-cbdf-4a8f-a4c4-64576423a238	hunian-kawung-bukit	Hunian Kawung Bukit	Indramayu	0.35	0.45	0.25	0.35	27	f	2026-11-09 17:50:23.063039+00
415cfb53-5e0b-480f-ad87-68702a7be926	hunian-kawung-bukit	Hunian Kawung Bukit	Karawang	0.3635	0.4327	0.2885	0.3615	24	f	2026-11-09 17:50:23.063039+00
e739b774-a2be-4ab9-8205-da4c6144694f	hunian-kawung-bukit	Hunian Kawung Bukit	Kota Bandung	0.3904	0.2856	0.375	0.3503	26	f	2026-11-09 17:50:23.063039+00
74a96e8a-ab04-4ac9-a84c-6ee0ee2af3dc	hunian-kawung-bukit	Hunian Kawung Bukit	Kota Tasikmalaya	0.6731	0.2942	0.5	0.4891	1	t	2026-11-09 17:50:23.063039+00
ec687374-77b6-4594-8d2d-82fc8afd3bca	hunian-kawung-bukit	Hunian Kawung Bukit	Kota Banjar	0.525	0.3808	0.4712	0.459	6	t	2026-11-09 17:50:23.063039+00
d44952b1-1c3c-4cbb-86e0-5d8add06256b	hunian-kawung-bukit	Hunian Kawung Bukit	Kota Bekasi	0.4173	0.4413	0.3077	0.3888	17	f	2026-11-09 17:50:23.063039+00
3c6d36b4-48ce-4dcd-aa9d-3a675cab0eda	hunian-kawung-bukit	Hunian Kawung Bukit	Kota Bogor	0.7	0.3202	0.3558	0.4587	7	t	2026-11-09 17:50:23.063039+00
9280f4ff-d54e-470c-8d4b-07ebb5d628bd	hunian-kawung-bukit	Hunian Kawung Bukit	Kota Cimahi	0.4038	0.2683	0.3846	0.3522	25	f	2026-11-09 17:50:23.063039+00
9524eb49-9ead-424b-8226-8c494bf79508	hunian-kawung-bukit	Hunian Kawung Bukit	Kota Cirebon	0.4577	0.3981	0.2596	0.3718	19	f	2026-11-09 17:50:23.063039+00
52f35ed1-ee48-4e05-b5d8-1295044ee972	hunian-kawung-bukit	Hunian Kawung Bukit	Kota Depok	0.5923	0.4154	0.3365	0.4481	9	f	2026-11-09 17:50:23.063039+00
b0789182-186e-4d14-97d2-f252efbb46d1	hunian-kawung-bukit	Hunian Kawung Bukit	Kuningan	0.5385	0.3548	0.3942	0.4292	11	f	2026-11-09 17:50:23.063039+00
930b35f7-6ba0-4d2b-b012-5a8bbf4369ed	hunian-kawung-bukit	Hunian Kawung Bukit	Sukabumi	0.6462	0.3029	0.4519	0.467	4	t	2026-11-09 17:50:23.063039+00
e23a8db1-7c71-4973-91ea-951052103370	hunian-kawung-bukit	Hunian Kawung Bukit	Sumedang	0.4846	0.3462	0.3269	0.3859	18	f	2026-11-09 17:50:23.063039+00
999852ee-93cc-4430-bfbf-cf98a9748513	hunian-kawung-bukit	Hunian Kawung Bukit	Tasikmalaya	0.6058	0.2769	0.4904	0.4577	8	f	2026-11-09 17:50:23.063039+00
13d40d4f-cb1a-4e24-a494-3a4b84382178	hunian-kawung-bukit	Hunian Kawung Bukit	Majalengka	0.4981	0.3721	0.3173	0.3958	15	f	2026-11-09 17:50:23.063039+00
90bc4241-1466-4a23-8cad-b1d8552274a7	hunian-kawung-bukit	Hunian Kawung Bukit	Pangandaran	0.6596	0.3115	0.4327	0.4679	3	t	2026-11-09 17:50:23.063039+00
d181f4de-1674-466b-a929-f0f33632dcda	hunian-kawung-bukit	Hunian Kawung Bukit	Purwakarta	0.5654	0.3635	0.3462	0.425	13	f	2026-11-09 17:50:23.063039+00
ff7b3346-4236-4ab1-93c0-0a50dfc70e4c	hunian-kawung-bukit	Hunian Kawung Bukit	Subang	0.4442	0.3894	0.2788	0.3708	20	f	2026-11-09 17:50:23.063039+00
28f51c14-de72-4b46-8fbe-d0440724b169	hunian-teduh-melati	Hunian Teduh Melati	Kota Sukabumi	0.4628	0.251	0.5237	0.4125	15	f	2026-11-09 17:50:23.063039+00
83c8e405-817b-460a-bf04-430e8cf17356	hunian-teduh-melati	Hunian Teduh Melati	Bandung	0.4993	0.225	0.5359	0.4201	14	f	2026-11-09 17:50:23.063039+00
af9e3442-e795-4641-82dd-51c7c72546e8	hunian-teduh-melati	Hunian Teduh Melati	Bandung Barat	0.4263	0.2337	0.5115	0.3905	19	f	2026-11-09 17:50:23.063039+00
bf6faa1f-fc70-4aa6-93ab-e570b41cb01b	hunian-teduh-melati	Hunian Teduh Melati	Bekasi	0.341	0.424	0.3775	0.3809	21	f	2026-11-09 17:50:23.063039+00
a08515c9-6783-479d-8bac-10d2b4b1ac65	hunian-teduh-melati	Hunian Teduh Melati	Bogor	0.6211	0.3375	0.4628	0.4738	7	t	2026-11-09 17:50:23.063039+00
0f06e9ea-5496-4ead-b8de-4f08895f4646	hunian-teduh-melati	Hunian Teduh Melati	Ciamis	0.5602	0.3288	0.6089	0.4993	2	t	2026-11-09 17:50:23.063039+00
3c7c7924-262a-4e40-8240-daa5e4c5deca	hunian-teduh-melati	Hunian Teduh Melati	Cianjur	0.5724	0.2596	0.5602	0.4641	9	f	2026-11-09 17:50:23.063039+00
65c6e5f2-a0c8-494f-9596-238bfb18671b	hunian-teduh-melati	Hunian Teduh Melati	Cirebon	0.3897	0.4067	0.341	0.3792	23	f	2026-11-09 17:50:23.063039+00
b4c85d31-0f3b-42f1-a511-9bff79c8e078	hunian-teduh-melati	Hunian Teduh Melati	Garut	0.5237	0.2423	0.5846	0.4502	11	f	2026-11-09 17:50:23.063039+00
5a43b984-1caf-4533-93a1-21e1763c9ae4	hunian-teduh-melati	Hunian Teduh Melati	Indramayu	0.3166	0.45	0.3166	0.3611	27	f	2026-11-09 17:50:23.063039+00
4b6f00b6-f1c3-40ea-ae50-466b33643ce2	hunian-teduh-melati	Hunian Teduh Melati	Karawang	0.3288	0.4327	0.3654	0.3756	24	f	2026-11-09 17:50:23.063039+00
77ee1db9-2159-450a-a187-296ad3c23133	hunian-teduh-melati	Hunian Teduh Melati	Kota Bandung	0.3532	0.2856	0.475	0.3712	26	f	2026-11-09 17:50:23.063039+00
a917765b-929d-4810-a2c1-b6814d25503c	hunian-teduh-melati	Hunian Teduh Melati	Kota Tasikmalaya	0.6089	0.2942	0.6333	0.5122	1	t	2026-11-09 17:50:23.063039+00
907fa6b2-93c2-495d-b8f0-051772d7a2a5	hunian-teduh-melati	Hunian Teduh Melati	Kota Banjar	0.475	0.3808	0.5968	0.4842	5	t	2026-11-09 17:50:23.063039+00
9c5574d8-3588-4af2-b66d-501864ac4776	hunian-teduh-melati	Hunian Teduh Melati	Kota Bekasi	0.3775	0.4413	0.3897	0.4029	17	f	2026-11-09 17:50:23.063039+00
63f9af36-36e9-46fc-9c93-0927e3fc8e12	hunian-teduh-melati	Hunian Teduh Melati	Kota Bogor	0.6333	0.3202	0.4506	0.468	8	f	2026-11-09 17:50:23.063039+00
fc00ac14-cb07-4887-be0a-4952781ced70	hunian-teduh-melati	Hunian Teduh Melati	Kota Cimahi	0.3654	0.2683	0.4872	0.3736	25	f	2026-11-09 17:50:23.063039+00
63a707f7-2c1f-4cf4-9583-228d55834b5f	hunian-teduh-melati	Hunian Teduh Melati	Kota Cirebon	0.4141	0.3981	0.3288	0.3803	22	f	2026-11-09 17:50:23.063039+00
05615b32-6abc-42be-9faa-48a25a870e79	hunian-teduh-melati	Hunian Teduh Melati	Kota Depok	0.5359	0.4154	0.4263	0.4592	10	f	2026-11-09 17:50:23.063039+00
16e9bb93-de44-4dc9-9c48-dbce1ff63cbd	hunian-teduh-melati	Hunian Teduh Melati	Kuningan	0.4872	0.3548	0.4993	0.4471	12	f	2026-11-09 17:50:23.063039+00
66a46b50-da8a-4e93-8e32-7fe52a6db701	hunian-teduh-melati	Hunian Teduh Melati	Sukabumi	0.5846	0.3029	0.5724	0.4866	3	t	2026-11-09 17:50:23.063039+00
c13d76b8-1c4e-4520-a127-764240cd667b	hunian-teduh-melati	Hunian Teduh Melati	Sumedang	0.4384	0.3462	0.4141	0.3996	18	f	2026-11-09 17:50:23.063039+00
2231175f-010a-4c45-9d4f-671f844810be	hunian-teduh-melati	Hunian Teduh Melati	Tasikmalaya	0.548	0.2769	0.6211	0.482	6	t	2026-11-09 17:50:23.063039+00
b1d78659-c4c2-411a-a83e-ee0448e6e589	hunian-teduh-melati	Hunian Teduh Melati	Majalengka	0.4506	0.3721	0.4019	0.4082	16	f	2026-11-09 17:50:23.063039+00
0a3cab14-8389-460b-aabf-542ed6fa84c4	hunian-teduh-melati	Hunian Teduh Melati	Pangandaran	0.5968	0.3115	0.548	0.4854	4	t	2026-11-09 17:50:23.063039+00
490660cb-2338-46ae-ad79-bd9a37e1ec23	hunian-teduh-melati	Hunian Teduh Melati	Purwakarta	0.5115	0.3635	0.4384	0.4378	13	f	2026-11-09 17:50:23.063039+00
8c99ef61-3d4d-4a8b-8bf6-943d35008e1b	hunian-teduh-melati	Hunian Teduh Melati	Subang	0.4019	0.3894	0.3532	0.3815	20	f	2026-11-09 17:50:23.063039+00
c41664a1-02b2-4e6a-9eb4-23771d56df09	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Kota Sukabumi	0.5115	\N	0.4031	0.4573	14	f	2026-11-09 17:50:23.063039+00
489bb544-ebe7-4d72-85b8-c8beee248c43	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Bandung	0.5519	\N	0.4125	0.4822	11	f	2026-11-09 17:50:23.063039+00
d84eaaeb-8eb9-443b-b427-6417ac99a39c	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Bandung Barat	0.4712	\N	0.3938	0.4325	16	f	2026-11-09 17:50:23.063039+00
5cd233e8-465c-4701-9563-a8b56e701162	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Bekasi	0.3769	\N	0.2906	0.3338	25	f	2026-11-09 17:50:23.063039+00
b0cb242d-1861-4ff2-8d7c-3033616de643	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Bogor	0.6865	\N	0.3562	0.5214	8	f	2026-11-09 17:50:23.063039+00
617e2002-701a-4e1f-8ee5-ee5ae658f092	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Ciamis	0.6192	\N	0.4688	0.544	2	t	2026-11-09 17:50:23.063039+00
d0e60d26-08a2-420c-a875-6a052862ada4	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Cianjur	0.6327	\N	0.4312	0.532	6	t	2026-11-09 17:50:23.063039+00
605b14aa-0912-4d98-bb80-c85d3cd9c08e	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Cirebon	0.4308	\N	0.2625	0.3466	24	f	2026-11-09 17:50:23.063039+00
ddfd39b9-bdab-4593-9084-d4a0a5db8df2	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Garut	0.5788	\N	0.45	0.5144	9	f	2026-11-09 17:50:23.063039+00
ebd5236c-b8f5-4dda-ac64-06a6e3edef36	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Indramayu	0.35	\N	0.2438	0.2969	27	f	2026-11-09 17:50:23.063039+00
9eb89bb8-51a3-4bd4-b5b6-ad4abb5ae344	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Karawang	0.3635	\N	0.2812	0.3224	26	f	2026-11-09 17:50:23.063039+00
de15234a-eabf-4922-8e7b-89b7f21f961f	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Kota Bandung	0.3904	\N	0.3656	0.378	20	f	2026-11-09 17:50:23.063039+00
e75d41a2-f1a3-4e70-9645-972830fc7dc4	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Kota Tasikmalaya	0.6731	\N	0.4875	0.5803	1	t	2026-11-09 17:50:23.063039+00
bb947875-2592-4d80-a43f-26f4789b4217	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Kota Banjar	0.525	\N	0.4594	0.4922	10	f	2026-11-09 17:50:23.063039+00
6cd8bffd-b1e6-4f15-b5f2-3fb51d3a4ede	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Kota Bekasi	0.4173	\N	0.3	0.3587	21	f	2026-11-09 17:50:23.063039+00
fd010f5a-9b37-4878-a19c-043d47642e26	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Kota Bogor	0.7	\N	0.3469	0.5234	7	t	2026-11-09 17:50:23.063039+00
251ac62d-5b39-4a4f-a00f-0506e0e4569b	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Kota Cimahi	0.4038	\N	0.375	0.3894	19	f	2026-11-09 17:50:23.063039+00
63279a1a-2aae-45e7-896d-edabc54f76f7	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Kota Cirebon	0.4577	\N	0.2531	0.3554	23	f	2026-11-09 17:50:23.063039+00
c6326559-9d8b-472c-8d6f-eec5ed34680a	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Kota Depok	0.5923	\N	0.3281	0.4602	13	f	2026-11-09 17:50:23.063039+00
18b41a53-d376-42bb-b042-d025a4220130	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Kuningan	0.5385	\N	0.3844	0.4614	12	f	2026-11-09 17:50:23.063039+00
89f28552-39e1-43d1-9802-c378decc511c	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Sukabumi	0.6462	\N	0.4406	0.5434	3	t	2026-11-09 17:50:23.063039+00
d7253fc1-5fdc-477e-b5fc-b3716dd4e3e8	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Sumedang	0.4846	\N	0.3188	0.4017	18	f	2026-11-09 17:50:23.063039+00
63a145ad-3093-4cab-a5d1-36af97a93327	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Tasikmalaya	0.6058	\N	0.4781	0.5419	4	t	2026-11-09 17:50:23.063039+00
bb391797-5860-4d6d-9691-1bd64f63908e	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Majalengka	0.4981	\N	0.3094	0.4037	17	f	2026-11-09 17:50:23.063039+00
c1e9ab52-1692-4d66-a36f-827512399169	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Pangandaran	0.6596	\N	0.4219	0.5407	5	t	2026-11-09 17:50:23.063039+00
9e9bdc8a-d6b1-439b-bf64-e2a2abbbe92d	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Purwakarta	0.5654	\N	0.3375	0.4514	15	f	2026-11-09 17:50:23.063039+00
122ee74b-7b66-48bb-83f6-a492e2c97e18	rumah-gudang-flamboyan	Rumah Gudang Flamboyan	Subang	0.4442	\N	0.2719	0.3581	22	f	2026-11-09 17:50:23.063039+00
6cccf092-ffbb-4864-8f00-d8cf8c711e1a	kediaman-zen-permata	Kediaman Zen Permata	Kota Sukabumi	0.5115	0.251	0.3721	0.3782	17	f	2026-11-09 17:50:23.063039+00
140794e2-eaa5-40b8-9def-1ee8b1312524	kediaman-zen-permata	Kediaman Zen Permata	Bandung	0.5519	0.225	0.3808	0.3859	14	f	2026-11-09 17:50:23.063039+00
034ec73e-97e1-4a18-8a34-0ffdcfc393dd	kediaman-zen-permata	Kediaman Zen Permata	Bandung Barat	0.4712	0.2337	0.3635	0.3561	23	f	2026-11-09 17:50:23.063039+00
b0df8106-81dd-40fe-9487-c8c8c23cb164	kediaman-zen-permata	Kediaman Zen Permata	Bekasi	0.3769	0.424	0.2683	0.3564	22	f	2026-11-09 17:50:23.063039+00
cdb2f5f6-c582-4371-a7e1-d1fdf07f5282	kediaman-zen-permata	Kediaman Zen Permata	Bogor	0.6865	0.3375	0.3288	0.451	5	t	2026-11-09 17:50:23.063039+00
b9748806-1eaa-42bd-adad-348085575e08	kediaman-zen-permata	Kediaman Zen Permata	Ciamis	0.6192	0.3288	0.4327	0.4603	2	t	2026-11-09 17:50:23.063039+00
806e00c4-53bb-4dad-87d8-6d91582f9fbe	kediaman-zen-permata	Kediaman Zen Permata	Cianjur	0.6327	0.2596	0.3981	0.4301	10	f	2026-11-09 17:50:23.063039+00
53c2cd68-58e5-4473-83f2-1818104da983	kediaman-zen-permata	Kediaman Zen Permata	Cirebon	0.4308	0.4067	0.2423	0.3599	21	f	2026-11-09 17:50:23.063039+00
8c192dc1-3216-4492-b48f-3765d98109e1	kediaman-zen-permata	Kediaman Zen Permata	Garut	0.5788	0.2423	0.4154	0.4122	13	f	2026-11-09 17:50:23.063039+00
410e9723-664e-4f5a-8bdf-158e4cd16386	kediaman-zen-permata	Kediaman Zen Permata	Indramayu	0.35	0.45	0.225	0.3417	25	f	2026-11-09 17:50:23.063039+00
23c0532c-0a16-492b-ae60-7aa4aa82082b	kediaman-zen-permata	Kediaman Zen Permata	Karawang	0.3635	0.4327	0.2596	0.3519	24	f	2026-11-09 17:50:23.063039+00
56b3af75-adbb-4cc5-a484-4c7d346b1987	kediaman-zen-permata	Kediaman Zen Permata	Kota Bandung	0.3904	0.2856	0.3375	0.3378	27	f	2026-11-09 17:50:23.063039+00
7b981cc1-c0b8-4fd3-a928-4c9191f3f81a	kediaman-zen-permata	Kediaman Zen Permata	Kota Tasikmalaya	0.6731	0.2942	0.45	0.4724	1	t	2026-11-09 17:50:23.063039+00
1553a964-16cc-419f-897a-7946ab9b7d50	kediaman-zen-permata	Kediaman Zen Permata	Kota Banjar	0.525	0.3808	0.424	0.4433	7	t	2026-11-09 17:50:23.063039+00
31ce8d15-6798-48d6-b2e3-2e0d7eacaabe	kediaman-zen-permata	Kediaman Zen Permata	Kota Bekasi	0.4173	0.4413	0.2769	0.3785	16	f	2026-11-09 17:50:23.063039+00
d2622a53-8065-48b6-a867-8278f76788e6	kediaman-zen-permata	Kediaman Zen Permata	Kota Bogor	0.7	0.3202	0.3202	0.4468	6	t	2026-11-09 17:50:23.063039+00
334dd400-fbf5-40e3-8807-fbe51d28b16e	kediaman-zen-permata	Kediaman Zen Permata	Kota Cimahi	0.4038	0.2683	0.3462	0.3394	26	f	2026-11-09 17:50:23.063039+00
85d7c80a-fb85-4864-bd94-da0f4ee78d07	kediaman-zen-permata	Kediaman Zen Permata	Kota Cirebon	0.4577	0.3981	0.2337	0.3631	19	f	2026-11-09 17:50:23.063039+00
8e2295ba-e647-4923-aab9-27c5ec400596	kediaman-zen-permata	Kediaman Zen Permata	Kota Depok	0.5923	0.4154	0.3029	0.4369	9	f	2026-11-09 17:50:23.063039+00
13160296-c28b-4948-bd90-114b440e853d	kediaman-zen-permata	Kediaman Zen Permata	Kuningan	0.5385	0.3548	0.3548	0.416	11	f	2026-11-09 17:50:23.063039+00
c57ee709-84a9-4926-8a68-d2034861ac57	kediaman-zen-permata	Kediaman Zen Permata	Sukabumi	0.6462	0.3029	0.4067	0.4519	4	t	2026-11-09 17:50:23.063039+00
0b1f94bb-7c75-4ee2-a723-1be14cf34f08	kediaman-zen-permata	Kediaman Zen Permata	Sumedang	0.4846	0.3462	0.2942	0.375	18	f	2026-11-09 17:50:23.063039+00
1be35593-50fa-42c4-a4c5-3615549b0e21	kediaman-zen-permata	Kediaman Zen Permata	Tasikmalaya	0.6058	0.2769	0.4413	0.4413	8	f	2026-11-09 17:50:23.063039+00
1a4dbc03-37d2-48b2-a5f8-d8a62d4a1a80	kediaman-zen-permata	Kediaman Zen Permata	Majalengka	0.4981	0.3721	0.2856	0.3853	15	f	2026-11-09 17:50:23.063039+00
a9bc25d4-c047-4770-b272-5c8bcde66e74	kediaman-zen-permata	Kediaman Zen Permata	Pangandaran	0.6596	0.3115	0.3894	0.4535	3	t	2026-11-09 17:50:23.063039+00
1dfbf84d-c402-48c3-b54c-03c572e6cd7a	kediaman-zen-permata	Kediaman Zen Permata	Purwakarta	0.5654	0.3635	0.3115	0.4135	12	f	2026-11-09 17:50:23.063039+00
c29df037-102e-418c-97d5-84da6770ba38	kediaman-zen-permata	Kediaman Zen Permata	Subang	0.4442	0.3894	0.251	0.3615	20	f	2026-11-09 17:50:23.063039+00
bb49bc0a-b941-44d3-9d99-36b611d6a994	rumah-perspektif-taman	Rumah Perspektif Taman	Kota Sukabumi	\N	0.3067	\N	0.3067	24	f	2026-11-09 17:50:23.063039+00
5702bb0e-a770-4491-8bf1-cfbf2e320e08	rumah-perspektif-taman	Rumah Perspektif Taman	Bandung	\N	0.275	\N	0.275	27	f	2026-11-09 17:50:23.063039+00
785306e6-fca0-4f2e-af89-c3b1df0ba95d	rumah-perspektif-taman	Rumah Perspektif Taman	Bandung Barat	\N	0.2856	\N	0.2856	26	f	2026-11-09 17:50:23.063039+00
7c60e2a8-7903-4b0c-a635-54d030c91ac9	rumah-perspektif-taman	Rumah Perspektif Taman	Bekasi	\N	0.5183	\N	0.5183	4	t	2026-11-09 17:50:23.063039+00
fd9e4fbf-98a3-459e-8f25-8842d595169a	rumah-perspektif-taman	Rumah Perspektif Taman	Bogor	\N	0.4125	\N	0.4125	14	f	2026-11-09 17:50:23.063039+00
c5c4b20c-6ec0-479e-b01b-fd911a1266c6	rumah-perspektif-taman	Rumah Perspektif Taman	Ciamis	\N	0.4019	\N	0.4019	15	f	2026-11-09 17:50:23.063039+00
d20bdedd-d382-4a89-8d4d-c21b347aaca9	rumah-perspektif-taman	Rumah Perspektif Taman	Cianjur	\N	0.3173	\N	0.3173	23	f	2026-11-09 17:50:23.063039+00
2174185f-738a-4bbf-827f-e9db6eb708f7	rumah-perspektif-taman	Rumah Perspektif Taman	Cirebon	\N	0.4971	\N	0.4971	6	t	2026-11-09 17:50:23.063039+00
50fcbe0e-afb3-4e3c-8b84-3853afa440ad	rumah-perspektif-taman	Rumah Perspektif Taman	Garut	\N	0.2962	\N	0.2962	25	f	2026-11-09 17:50:23.063039+00
52b6dfcd-7c5f-4ac5-b20c-ffafdd8541fe	rumah-perspektif-taman	Rumah Perspektif Taman	Indramayu	\N	0.55	\N	0.55	1	t	2026-11-09 17:50:23.063039+00
279b288c-6d4a-4df9-a7ab-9d236f341fac	rumah-perspektif-taman	Rumah Perspektif Taman	Karawang	\N	0.5288	\N	0.5288	3	t	2026-11-09 17:50:23.063039+00
36f5e8da-e1d4-4c99-89f5-ccff5f2a090a	rumah-perspektif-taman	Rumah Perspektif Taman	Kota Bandung	\N	0.349	\N	0.349	20	f	2026-11-09 17:50:23.063039+00
e128c077-335c-4e64-9029-dcf298f6027c	rumah-perspektif-taman	Rumah Perspektif Taman	Kota Tasikmalaya	\N	0.3596	\N	0.3596	19	f	2026-11-09 17:50:23.063039+00
c3474267-f4f9-4412-8480-7cb260c55c82	rumah-perspektif-taman	Rumah Perspektif Taman	Kota Banjar	\N	0.4654	\N	0.4654	9	f	2026-11-09 17:50:23.063039+00
4605f71d-618d-442b-8360-c28dcf317c5b	rumah-perspektif-taman	Rumah Perspektif Taman	Kota Bekasi	\N	0.5394	\N	0.5394	2	t	2026-11-09 17:50:23.063039+00
7f661b87-d849-4302-ba44-0be816549aa0	rumah-perspektif-taman	Rumah Perspektif Taman	Kota Bogor	\N	0.3913	\N	0.3913	16	f	2026-11-09 17:50:23.063039+00
0f5c0c1b-a438-4689-8297-8121b8eb2f86	rumah-perspektif-taman	Rumah Perspektif Taman	Kota Cimahi	\N	0.3279	\N	0.3279	22	f	2026-11-09 17:50:23.063039+00
b289a551-5c8a-44c8-8db9-ae7ec8718038	rumah-perspektif-taman	Rumah Perspektif Taman	Kota Cirebon	\N	0.4865	\N	0.4865	7	t	2026-11-09 17:50:23.063039+00
4c4d67de-70d8-47a5-a8aa-d29ba7998930	rumah-perspektif-taman	Rumah Perspektif Taman	Kota Depok	\N	0.5077	\N	0.5077	5	t	2026-11-09 17:50:23.063039+00
499f072e-6b7d-4cb3-8d24-ddfdda1ef47a	rumah-perspektif-taman	Rumah Perspektif Taman	Kuningan	\N	0.4337	\N	0.4337	12	f	2026-11-09 17:50:23.063039+00
6ccedbe4-5272-4257-9196-6a7c478d6ebd	rumah-perspektif-taman	Rumah Perspektif Taman	Sukabumi	\N	0.3702	\N	0.3702	18	f	2026-11-09 17:50:23.063039+00
0fb1ccc2-f294-4a68-9952-a48b73b7b29c	rumah-perspektif-taman	Rumah Perspektif Taman	Sumedang	\N	0.4231	\N	0.4231	13	f	2026-11-09 17:50:23.063039+00
bbccc25d-efb6-49dc-b2b0-8a80f7ab4382	rumah-perspektif-taman	Rumah Perspektif Taman	Tasikmalaya	\N	0.3385	\N	0.3385	21	f	2026-11-09 17:50:23.063039+00
4b9310aa-96c5-424c-b7e2-a21415ae7fde	rumah-perspektif-taman	Rumah Perspektif Taman	Majalengka	\N	0.4548	\N	0.4548	10	f	2026-11-09 17:50:23.063039+00
d897fb1e-e559-49a0-b8fb-aae8e6c086e1	rumah-perspektif-taman	Rumah Perspektif Taman	Pangandaran	\N	0.3808	\N	0.3808	17	f	2026-11-09 17:50:23.063039+00
ea5e50aa-4603-40f8-be64-5ec5860d9376	rumah-perspektif-taman	Rumah Perspektif Taman	Purwakarta	\N	0.4442	\N	0.4442	11	f	2026-11-09 17:50:23.063039+00
2c5a8fa4-ad7f-4900-a315-7cde04a79206	rumah-perspektif-taman	Rumah Perspektif Taman	Subang	\N	0.476	\N	0.476	8	f	2026-11-09 17:50:23.063039+00
f567b388-8e4f-4bba-8ab0-b084df54efd4	kediaman-panorama-samudra	Kediaman Panorama Samudra	Kota Sukabumi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
ebe7e4db-a2c7-488a-b017-f69a85871d1c	kediaman-panorama-samudra	Kediaman Panorama Samudra	Bandung	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
4a02b38e-5c31-4a66-9a26-ff533ae378e9	kediaman-panorama-samudra	Kediaman Panorama Samudra	Bandung Barat	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
a0cc4e9d-c2da-4b70-967e-7bfb7f1a9908	kediaman-panorama-samudra	Kediaman Panorama Samudra	Bekasi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
e3f5b49b-145f-4b7f-b54c-44df191c4254	kediaman-panorama-samudra	Kediaman Panorama Samudra	Bogor	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
d39edecb-7386-4a2d-9854-88f65441c56d	kediaman-panorama-samudra	Kediaman Panorama Samudra	Ciamis	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
9a8f133f-f6a6-47de-8d92-71c58e5dcf29	kediaman-panorama-samudra	Kediaman Panorama Samudra	Cianjur	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
052d0d3c-52e8-428d-9ebe-24c14f549cad	kediaman-panorama-samudra	Kediaman Panorama Samudra	Cirebon	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
f98a368e-7c10-4c68-9c32-7da2eb883661	kediaman-panorama-samudra	Kediaman Panorama Samudra	Garut	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
5775bcd9-f13a-4ef2-8b3b-3a7d307444f6	kediaman-panorama-samudra	Kediaman Panorama Samudra	Indramayu	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
c8ca40e8-f1f4-489e-abd3-592366d7ec85	kediaman-panorama-samudra	Kediaman Panorama Samudra	Karawang	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
02f1d069-aaa6-4249-9219-671b9ceceb1f	kediaman-panorama-samudra	Kediaman Panorama Samudra	Kota Bandung	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
5ce3d10c-3249-40a4-b4b4-47718480a874	kediaman-panorama-samudra	Kediaman Panorama Samudra	Kota Tasikmalaya	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
f82b4b1b-ff4a-4313-99e5-bbf2ee16e0e6	kediaman-panorama-samudra	Kediaman Panorama Samudra	Kota Banjar	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
046984c0-c8f1-4bb2-b548-a906d2230819	kediaman-panorama-samudra	Kediaman Panorama Samudra	Kota Bekasi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
6dc1036e-e4c6-4909-a3d2-99b0789be162	kediaman-panorama-samudra	Kediaman Panorama Samudra	Kota Bogor	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
be138e68-9052-49e9-a6bf-2de07b724687	kediaman-panorama-samudra	Kediaman Panorama Samudra	Kota Cimahi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
aa0f8664-c726-4107-ba98-726e52995c90	kediaman-panorama-samudra	Kediaman Panorama Samudra	Kota Cirebon	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
bc267d26-eacc-427f-a22e-7b9cb24bd2c2	kediaman-panorama-samudra	Kediaman Panorama Samudra	Kota Depok	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
62f869cc-f7c4-407a-800d-6c2cbcd1bb7a	kediaman-panorama-samudra	Kediaman Panorama Samudra	Kuningan	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
81334f8e-da60-41f6-a80a-1e40675c56f5	kediaman-panorama-samudra	Kediaman Panorama Samudra	Sukabumi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
8475c274-2d89-438e-9dae-c9d4f5e2f081	kediaman-panorama-samudra	Kediaman Panorama Samudra	Sumedang	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
22edf943-94db-4eaa-902f-b6520c896edd	kediaman-panorama-samudra	Kediaman Panorama Samudra	Tasikmalaya	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
cf2f5368-8cc9-41a8-98fa-a97de66ad7ca	kediaman-panorama-samudra	Kediaman Panorama Samudra	Majalengka	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
e1cf5003-dc02-45e8-8a9e-101e8cff5c9d	kediaman-panorama-samudra	Kediaman Panorama Samudra	Pangandaran	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
34b17a75-6caf-452c-ac8a-ab90b6fd7d63	kediaman-panorama-samudra	Kediaman Panorama Samudra	Purwakarta	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
6b78edbf-7eb0-4a23-a1d3-1105e2aa4d30	kediaman-panorama-samudra	Kediaman Panorama Samudra	Subang	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.063039+00
1ddcaba6-52a3-43d8-bb44-f5b1c2531604	rumah-rimba-teratai	Rumah Rimba Teratai	Kota Sukabumi	\N	0.3067	0.4135	0.3601	24	f	2026-11-09 17:50:23.063039+00
83bdcabc-97be-48d8-bc85-1331c9dc9d46	rumah-rimba-teratai	Rumah Rimba Teratai	Bandung	\N	0.275	0.4231	0.349	26	f	2026-11-09 17:50:23.063039+00
ad30e42d-aae8-4442-a861-8abe9310fc19	rumah-rimba-teratai	Rumah Rimba Teratai	Bandung Barat	\N	0.2856	0.4038	0.3447	27	f	2026-11-09 17:50:23.063039+00
86823a6c-e1fd-46fe-91cd-626bbd6cd298	rumah-rimba-teratai	Rumah Rimba Teratai	Bekasi	\N	0.5183	0.2981	0.4082	10	f	2026-11-09 17:50:23.063039+00
fc1c1ec4-7db0-43aa-a901-4b8db34b23f4	rumah-rimba-teratai	Rumah Rimba Teratai	Bogor	\N	0.4125	0.3654	0.3889	14	f	2026-11-09 17:50:23.063039+00
61b313a1-288b-4926-881a-6b7a9cb290c0	rumah-rimba-teratai	Rumah Rimba Teratai	Ciamis	\N	0.4019	0.4808	0.4413	2	t	2026-11-09 17:50:23.063039+00
65828e47-3c10-44d3-afe6-16b10748d09b	rumah-rimba-teratai	Rumah Rimba Teratai	Cianjur	\N	0.3173	0.4423	0.3798	17	f	2026-11-09 17:50:23.063039+00
c5b938e2-fb00-494c-a233-35bb0259e9ce	rumah-rimba-teratai	Rumah Rimba Teratai	Cirebon	\N	0.4971	0.2692	0.3832	16	f	2026-11-09 17:50:23.063039+00
f3c6d46f-68b3-4bd1-9ad7-f1973835df26	rumah-rimba-teratai	Rumah Rimba Teratai	Garut	\N	0.2962	0.4615	0.3788	18	f	2026-11-09 17:50:23.063039+00
b7f1a5cc-fd24-45f9-b02b-81456731d62e	rumah-rimba-teratai	Rumah Rimba Teratai	Indramayu	\N	0.55	0.25	0.4	12	f	2026-11-09 17:50:23.063039+00
cdd58044-c4d3-4e49-b324-27677ce7d437	rumah-rimba-teratai	Rumah Rimba Teratai	Karawang	\N	0.5288	0.2885	0.4087	9	f	2026-11-09 17:50:23.063039+00
16245c82-59b4-491e-a918-60ac144c8183	rumah-rimba-teratai	Rumah Rimba Teratai	Kota Bandung	\N	0.349	0.375	0.362	23	f	2026-11-09 17:50:23.063039+00
48a20884-b6be-4645-ad81-7ba6eda1190b	rumah-rimba-teratai	Rumah Rimba Teratai	Kota Tasikmalaya	\N	0.3596	0.5	0.4298	3	t	2026-11-09 17:50:23.063039+00
87316b1a-65f8-4c89-b68c-a8f55d185c94	rumah-rimba-teratai	Rumah Rimba Teratai	Kota Banjar	\N	0.4654	0.4712	0.4683	1	t	2026-11-09 17:50:23.063039+00
1294f00d-5e2f-41e2-9cab-23308ab9a97d	rumah-rimba-teratai	Rumah Rimba Teratai	Kota Bekasi	\N	0.5394	0.3077	0.4236	4	t	2026-11-09 17:50:23.063039+00
dc52a067-e945-479f-a2d4-d811e37839fe	rumah-rimba-teratai	Rumah Rimba Teratai	Kota Bogor	\N	0.3913	0.3558	0.3736	21	f	2026-11-09 17:50:23.063039+00
dbdde73a-0906-4e45-8317-e743f96cb72a	rumah-rimba-teratai	Rumah Rimba Teratai	Kota Cimahi	\N	0.3279	0.3846	0.3562	25	f	2026-11-09 17:50:23.063039+00
c31f8e25-5b7a-4f13-ac6b-8e1801ef9e4f	rumah-rimba-teratai	Rumah Rimba Teratai	Kota Cirebon	\N	0.4865	0.2596	0.3731	22	f	2026-11-09 17:50:23.063039+00
1f9a62c6-86ec-4738-9972-926cd8b71247	rumah-rimba-teratai	Rumah Rimba Teratai	Kota Depok	\N	0.5077	0.3365	0.4221	5	t	2026-11-09 17:50:23.063039+00
8e993d07-6341-4182-a824-f9700002be5d	rumah-rimba-teratai	Rumah Rimba Teratai	Kuningan	\N	0.4337	0.3942	0.4139	7	t	2026-11-09 17:50:23.063039+00
d9e58ba2-ab33-4702-a97c-f5c26749f5e3	rumah-rimba-teratai	Rumah Rimba Teratai	Sukabumi	\N	0.3702	0.4519	0.4111	8	f	2026-11-09 17:50:23.063039+00
38dffb25-c90a-4e9a-80e9-acbc48afe155	rumah-rimba-teratai	Rumah Rimba Teratai	Sumedang	\N	0.4231	0.3269	0.375	20	f	2026-11-09 17:50:23.063039+00
f9e7b91c-c89e-4319-91f8-76a0bd9e0eb7	rumah-rimba-teratai	Rumah Rimba Teratai	Tasikmalaya	\N	0.3385	0.4904	0.4144	6	t	2026-11-09 17:50:23.063039+00
9baa6c5f-8658-4ff7-9f54-c340984712a8	rumah-rimba-teratai	Rumah Rimba Teratai	Majalengka	\N	0.4548	0.3173	0.3861	15	f	2026-11-09 17:50:23.063039+00
e0866a25-1785-414d-9228-7c916c7b683a	rumah-rimba-teratai	Rumah Rimba Teratai	Pangandaran	\N	0.3808	0.4327	0.4067	11	f	2026-11-09 17:50:23.063039+00
aa790a19-8467-417e-b9eb-3a630dfd1a28	rumah-rimba-teratai	Rumah Rimba Teratai	Purwakarta	\N	0.4442	0.3462	0.3952	13	f	2026-11-09 17:50:23.063039+00
06a862ae-88f2-42dd-ad62-124d4e8ea5de	rumah-rimba-teratai	Rumah Rimba Teratai	Subang	\N	0.476	0.2788	0.3774	19	f	2026-11-09 17:50:23.063039+00
98baa9de-caa3-444e-bfd3-39ddcccb84db	rumah-lembah-fajar	Rumah Lembah Fajar	Kota Sukabumi	0.5115	0.474	0.3997	0.4617	24	f	2026-11-09 17:50:23.063039+00
9a671135-53da-46a4-9e1d-197e719d64da	rumah-lembah-fajar	Rumah Lembah Fajar	Bandung	0.5519	0.425	0.4089	0.462	23	f	2026-11-09 17:50:23.063039+00
a4dd1a52-a6aa-418c-b934-d744e5cafb0e	rumah-lembah-fajar	Rumah Lembah Fajar	Bandung Barat	0.4712	0.4413	0.3904	0.4343	25	f	2026-11-09 17:50:23.063039+00
f2cd83be-1654-458a-bba4-92977e92f239	rumah-lembah-fajar	Rumah Lembah Fajar	Bekasi	0.3769	0.801	0.2881	0.4887	16	f	2026-11-09 17:50:23.063039+00
90a8a03c-963b-44fd-a12e-abab478ef080	rumah-lembah-fajar	Rumah Lembah Fajar	Bogor	0.6865	0.6375	0.3532	0.5591	5	t	2026-11-09 17:50:23.063039+00
3d08baac-e0b1-4346-bbbd-9c7a49490e5c	rumah-lembah-fajar	Rumah Lembah Fajar	Ciamis	0.6192	0.6212	0.4647	0.5684	2	t	2026-11-09 17:50:23.063039+00
f96becd6-98a9-43a8-bfb5-389ba5468df7	rumah-lembah-fajar	Rumah Lembah Fajar	Cianjur	0.6327	0.4904	0.4275	0.5169	12	f	2026-11-09 17:50:23.063039+00
52615290-86a3-4629-80a0-aa1257bcffb7	rumah-lembah-fajar	Rumah Lembah Fajar	Cirebon	0.4308	0.7683	0.2602	0.4864	19	f	2026-11-09 17:50:23.063039+00
f565e0e7-4a7f-4906-8af4-90cb4b58d800	rumah-lembah-fajar	Rumah Lembah Fajar	Garut	0.5788	0.4577	0.4461	0.4942	15	f	2026-11-09 17:50:23.063039+00
c06ab833-b696-4c92-9e52-89af5207480a	rumah-lembah-fajar	Rumah Lembah Fajar	Indramayu	0.35	0.85	0.2416	0.4806	22	f	2026-11-09 17:50:23.063039+00
078a8bc4-a978-4453-ac2a-9e36a340f3bc	rumah-lembah-fajar	Rumah Lembah Fajar	Karawang	0.3635	0.8173	0.2788	0.4865	18	f	2026-11-09 17:50:23.063039+00
96fbe5a7-8710-43e3-8108-396ab0988e3c	rumah-lembah-fajar	Rumah Lembah Fajar	Kota Bandung	0.3904	0.5394	0.3625	0.4308	26	f	2026-11-09 17:50:23.063039+00
40f891b7-9c65-49d5-83e4-a3b58e4d1f52	rumah-lembah-fajar	Rumah Lembah Fajar	Kota Tasikmalaya	0.6731	0.5558	0.4833	0.5707	1	t	2026-11-09 17:50:23.063039+00
36e2106b-5c06-4490-87e6-cc7cf98e07d8	rumah-lembah-fajar	Rumah Lembah Fajar	Kota Banjar	0.525	0.7192	0.4554	0.5665	4	t	2026-11-09 17:50:23.063039+00
233a706b-e4d9-4788-8a5c-f3cb056a5f52	rumah-lembah-fajar	Rumah Lembah Fajar	Kota Bekasi	0.4173	0.8337	0.2974	0.5161	13	f	2026-11-09 17:50:23.063039+00
65df7875-421e-4197-9469-4ac445ae1744	rumah-lembah-fajar	Rumah Lembah Fajar	Kota Bogor	0.7	0.6048	0.3439	0.5496	8	f	2026-11-09 17:50:23.063039+00
821f9d38-29a8-4fc8-910b-287af72c4093	rumah-lembah-fajar	Rumah Lembah Fajar	Kota Cimahi	0.4038	0.5067	0.3718	0.4274	27	f	2026-11-09 17:50:23.063039+00
d24870dc-1d5a-400c-9284-10e4f404d26c	rumah-lembah-fajar	Rumah Lembah Fajar	Kota Cirebon	0.4577	0.7519	0.2509	0.4869	17	f	2026-11-09 17:50:23.063039+00
66749a7f-e944-4ea0-a29b-eaed422a3a5c	rumah-lembah-fajar	Rumah Lembah Fajar	Kota Depok	0.5923	0.7846	0.3253	0.5674	3	t	2026-11-09 17:50:23.063039+00
3641473b-919b-4f38-97b5-27d75a5aae9f	rumah-lembah-fajar	Rumah Lembah Fajar	Kuningan	0.5385	0.6702	0.3811	0.5299	10	f	2026-11-09 17:50:23.063039+00
9697710f-41f1-467b-8dc4-677d434eebed	rumah-lembah-fajar	Rumah Lembah Fajar	Sukabumi	0.6462	0.5721	0.4368	0.5517	7	t	2026-11-09 17:50:23.063039+00
95a9a69f-b43c-40eb-a805-bbd9e4304263	rumah-lembah-fajar	Rumah Lembah Fajar	Sumedang	0.4846	0.6538	0.316	0.4848	20	f	2026-11-09 17:50:23.063039+00
f4a1d145-36ae-425a-bbe5-946754d3e2c3	rumah-lembah-fajar	Rumah Lembah Fajar	Tasikmalaya	0.6058	0.5231	0.474	0.5343	9	f	2026-11-09 17:50:23.063039+00
fd4a4140-1547-445c-b456-2f5684b48b0b	rumah-lembah-fajar	Rumah Lembah Fajar	Majalengka	0.4981	0.7029	0.3067	0.5026	14	f	2026-11-09 17:50:23.063039+00
3d004e85-95ac-4a9f-a970-6b7027ad304e	rumah-lembah-fajar	Rumah Lembah Fajar	Pangandaran	0.6596	0.5885	0.4182	0.5554	6	t	2026-11-09 17:50:23.063039+00
7440f674-2631-429e-814c-eddae1ddc985	rumah-lembah-fajar	Rumah Lembah Fajar	Purwakarta	0.5654	0.6865	0.3346	0.5288	11	f	2026-11-09 17:50:23.063039+00
d632bb69-2760-40ae-9fed-efbc59c9dce2	rumah-lembah-fajar	Rumah Lembah Fajar	Subang	0.4442	0.7356	0.2695	0.4831	21	f	2026-11-09 17:50:23.063039+00
454ffe82-18ea-490a-9a85-3fe5026270d4	rumah-mozaik-telaga	Rumah Mozaik Telaga	Kota Sukabumi	\N	0.474	\N	0.474	24	f	2026-11-09 17:50:23.063039+00
7f0e2c1f-1db1-4f61-97fa-bbcc6e509a10	rumah-mozaik-telaga	Rumah Mozaik Telaga	Bandung	\N	0.425	\N	0.425	27	f	2026-11-09 17:50:23.063039+00
ddec07bb-7f7b-4410-959e-b5b8f0886d41	rumah-mozaik-telaga	Rumah Mozaik Telaga	Bandung Barat	\N	0.4413	\N	0.4413	26	f	2026-11-09 17:50:23.063039+00
99558935-47e3-41dc-b0ac-fd899b3943e7	rumah-mozaik-telaga	Rumah Mozaik Telaga	Bekasi	\N	0.801	\N	0.801	4	t	2026-11-09 17:50:23.063039+00
de59ded6-e7dc-4953-9bc8-de316d4c0cbd	rumah-mozaik-telaga	Rumah Mozaik Telaga	Bogor	\N	0.6375	\N	0.6375	14	f	2026-11-09 17:50:23.063039+00
c8b7ecb0-7389-48c3-99d7-5c1c443d7da2	rumah-mozaik-telaga	Rumah Mozaik Telaga	Ciamis	\N	0.6212	\N	0.6212	15	f	2026-11-09 17:50:23.063039+00
ad3fd150-91ea-4fad-8ae1-b3ca082dc1c4	rumah-mozaik-telaga	Rumah Mozaik Telaga	Cianjur	\N	0.4904	\N	0.4904	23	f	2026-11-09 17:50:23.063039+00
978c8de9-6adf-4d2b-b832-4be6c55388d8	rumah-mozaik-telaga	Rumah Mozaik Telaga	Cirebon	\N	0.7683	\N	0.7683	6	t	2026-11-09 17:50:23.063039+00
461d2819-0609-4c95-9ce0-2790ec5c15e3	rumah-mozaik-telaga	Rumah Mozaik Telaga	Garut	\N	0.4577	\N	0.4577	25	f	2026-11-09 17:50:23.063039+00
02099a40-987e-4d8d-a977-578de2acec6c	rumah-mozaik-telaga	Rumah Mozaik Telaga	Indramayu	\N	0.85	\N	0.85	1	t	2026-11-09 17:50:23.063039+00
3209510d-0d6b-4543-8a03-7fba8e6735e9	rumah-mozaik-telaga	Rumah Mozaik Telaga	Karawang	\N	0.8173	\N	0.8173	3	t	2026-11-09 17:50:23.063039+00
d12e4c43-ec19-47e5-826e-288277c2f469	rumah-mozaik-telaga	Rumah Mozaik Telaga	Kota Bandung	\N	0.5394	\N	0.5394	20	f	2026-11-09 17:50:23.063039+00
0975ff5a-9152-4cab-af99-c9874a13c1aa	rumah-mozaik-telaga	Rumah Mozaik Telaga	Kota Tasikmalaya	\N	0.5558	\N	0.5558	19	f	2026-11-09 17:50:23.063039+00
cd5ba8c2-9daa-4b45-bb2c-c15799768958	rumah-mozaik-telaga	Rumah Mozaik Telaga	Kota Banjar	\N	0.7192	\N	0.7192	9	f	2026-11-09 17:50:23.063039+00
ca9805fc-4549-4563-ba92-8afa16b0df56	rumah-mozaik-telaga	Rumah Mozaik Telaga	Kota Bekasi	\N	0.8337	\N	0.8337	2	t	2026-11-09 17:50:23.063039+00
f5f23353-f940-44b5-9692-32bc0f5f36c4	rumah-mozaik-telaga	Rumah Mozaik Telaga	Kota Bogor	\N	0.6048	\N	0.6048	16	f	2026-11-09 17:50:23.063039+00
d1f7830a-17e0-4b7c-8df1-29a73ea683ad	rumah-mozaik-telaga	Rumah Mozaik Telaga	Kota Cimahi	\N	0.5067	\N	0.5067	22	f	2026-11-09 17:50:23.063039+00
5dfb7f9c-67b7-4cd5-aa96-51c54c534e2b	rumah-mozaik-telaga	Rumah Mozaik Telaga	Kota Cirebon	\N	0.7519	\N	0.7519	7	t	2026-11-09 17:50:23.063039+00
00da3bb5-deb4-4917-8ae3-5f2f78786b01	rumah-mozaik-telaga	Rumah Mozaik Telaga	Kota Depok	\N	0.7846	\N	0.7846	5	t	2026-11-09 17:50:23.063039+00
dfb1fb75-e12d-447b-ab4c-84886d551430	rumah-mozaik-telaga	Rumah Mozaik Telaga	Kuningan	\N	0.6702	\N	0.6702	12	f	2026-11-09 17:50:23.063039+00
ec8680e0-995e-4adc-bfc3-1cce72f75707	rumah-mozaik-telaga	Rumah Mozaik Telaga	Sukabumi	\N	0.5721	\N	0.5721	18	f	2026-11-09 17:50:23.063039+00
68b8b287-8d18-413a-926c-56b38efc687c	rumah-mozaik-telaga	Rumah Mozaik Telaga	Sumedang	\N	0.6538	\N	0.6538	13	f	2026-11-09 17:50:23.063039+00
75295825-0b01-438f-98b9-22a87fb59dcc	rumah-mozaik-telaga	Rumah Mozaik Telaga	Tasikmalaya	\N	0.5231	\N	0.5231	21	f	2026-11-09 17:50:23.063039+00
6986e3b7-9c82-488e-b5c0-195a5c080507	rumah-mozaik-telaga	Rumah Mozaik Telaga	Majalengka	\N	0.7029	\N	0.7029	10	f	2026-11-09 17:50:23.063039+00
d2e712f9-1ea4-49a7-8419-6841e3fde208	rumah-mozaik-telaga	Rumah Mozaik Telaga	Pangandaran	\N	0.5885	\N	0.5885	17	f	2026-11-09 17:50:23.063039+00
2fe9169e-b188-4181-b84d-715888e111ec	rumah-mozaik-telaga	Rumah Mozaik Telaga	Purwakarta	\N	0.6865	\N	0.6865	11	f	2026-11-09 17:50:23.063039+00
41274414-76ab-416f-8601-d330405e4d8e	rumah-mozaik-telaga	Rumah Mozaik Telaga	Subang	\N	0.7356	\N	0.7356	8	f	2026-11-09 17:50:23.063039+00
0eb3d46c-10cf-445d-8d8d-43493e52cd5d	griya-hygge-pelangi	Griya Hygge Pelangi	Kota Sukabumi	0.3288	0.474	0.7442	0.5157	19	f	2026-11-09 17:50:23.063039+00
a5e7bace-56d6-4f62-950b-d9f5a808c474	griya-hygge-pelangi	Griya Hygge Pelangi	Bandung	0.3548	0.425	0.7615	0.5138	20	f	2026-11-09 17:50:23.063039+00
93b56ab3-bc55-47c1-ba44-c1b985a9cf97	griya-hygge-pelangi	Griya Hygge Pelangi	Bandung Barat	0.3029	0.4413	0.7269	0.4904	25	f	2026-11-09 17:50:23.063039+00
5be9b66e-9594-4f73-a7ae-42971dba9c3d	griya-hygge-pelangi	Griya Hygge Pelangi	Bekasi	0.2423	0.801	0.5365	0.5266	16	f	2026-11-09 17:50:23.063039+00
8ba9e1dd-e4c6-4eb5-a69e-796d037c09c3	griya-hygge-pelangi	Griya Hygge Pelangi	Bogor	0.4413	0.6375	0.6577	0.5788	8	f	2026-11-09 17:50:23.063039+00
ad94687d-2487-48c8-b0c9-696178b5d023	griya-hygge-pelangi	Griya Hygge Pelangi	Ciamis	0.3981	0.6212	0.8654	0.6282	3	t	2026-11-09 17:50:23.063039+00
9dad1fc8-d22e-4e0d-a901-943d052b020a	griya-hygge-pelangi	Griya Hygge Pelangi	Cianjur	0.4067	0.4904	0.7962	0.5644	11	f	2026-11-09 17:50:23.063039+00
503624c7-5b50-487d-a75b-5f42dd7c2b47	griya-hygge-pelangi	Griya Hygge Pelangi	Cirebon	0.2769	0.7683	0.4846	0.5099	21	f	2026-11-09 17:50:23.063039+00
2ecc743d-73ec-4981-8a1a-9f524791c08f	griya-hygge-pelangi	Griya Hygge Pelangi	Garut	0.3721	0.4577	0.8308	0.5535	13	f	2026-11-09 17:50:23.063039+00
30a50e43-0c69-40e5-a505-080e29da427b	griya-hygge-pelangi	Griya Hygge Pelangi	Indramayu	0.225	0.85	0.45	0.5083	22	f	2026-11-09 17:50:23.063039+00
ce84f9cc-8193-4b60-a464-913ca934b6da	griya-hygge-pelangi	Griya Hygge Pelangi	Karawang	0.2337	0.8173	0.5192	0.5234	17	f	2026-11-09 17:50:23.063039+00
65938357-8536-4664-97a1-f642d88671d5	griya-hygge-pelangi	Griya Hygge Pelangi	Kota Bandung	0.251	0.5394	0.675	0.4885	26	f	2026-11-09 17:50:23.063039+00
8929d34a-6f46-42ce-9f6b-cebe843336f5	griya-hygge-pelangi	Griya Hygge Pelangi	Kota Tasikmalaya	0.4327	0.5558	0.9	0.6295	2	t	2026-11-09 17:50:23.063039+00
6d20ae88-9f9d-4874-9a04-6cd33c673f2e	griya-hygge-pelangi	Griya Hygge Pelangi	Kota Banjar	0.3375	0.7192	0.8481	0.6349	1	t	2026-11-09 17:50:23.063039+00
d6eb2b39-aa00-4ab1-b918-396a2ee946c4	griya-hygge-pelangi	Griya Hygge Pelangi	Kota Bekasi	0.2683	0.8337	0.5538	0.5519	14	f	2026-11-09 17:50:23.063039+00
b919d4e2-6d64-4d50-bf60-0fb4af607fe1	griya-hygge-pelangi	Griya Hygge Pelangi	Kota Bogor	0.45	0.6048	0.6404	0.5651	10	f	2026-11-09 17:50:23.063039+00
eea8b953-b41a-4d27-972e-5e976f5d3200	griya-hygge-pelangi	Griya Hygge Pelangi	Kota Cimahi	0.2596	0.5067	0.6923	0.4862	27	f	2026-11-09 17:50:23.063039+00
74a61556-b31f-407f-a548-fe7dbeb77e66	griya-hygge-pelangi	Griya Hygge Pelangi	Kota Cirebon	0.2942	0.7519	0.4673	0.5045	24	f	2026-11-09 17:50:23.063039+00
f07c4f18-6b96-46b3-8fef-1e5e840098c2	griya-hygge-pelangi	Griya Hygge Pelangi	Kota Depok	0.3808	0.7846	0.6058	0.5904	7	t	2026-11-09 17:50:23.063039+00
94cc191d-736a-42ff-9b07-e92c1ce929e5	griya-hygge-pelangi	Griya Hygge Pelangi	Kuningan	0.3462	0.6702	0.7096	0.5753	9	f	2026-11-09 17:50:23.063039+00
08da64c9-6f13-496e-9f39-fab4bc3ded0b	griya-hygge-pelangi	Griya Hygge Pelangi	Sukabumi	0.4154	0.5721	0.8135	0.6003	4	t	2026-11-09 17:50:23.063039+00
534cdd62-7893-4522-a2f0-d9522317122b	griya-hygge-pelangi	Griya Hygge Pelangi	Sumedang	0.3115	0.6538	0.5885	0.5179	18	f	2026-11-09 17:50:23.063039+00
09f86581-f879-4380-96b7-9ea024b9cb49	griya-hygge-pelangi	Griya Hygge Pelangi	Tasikmalaya	0.3894	0.5231	0.8827	0.5984	5	t	2026-11-09 17:50:23.063039+00
27252aaf-edbb-427f-b8bf-c0a46912b229	griya-hygge-pelangi	Griya Hygge Pelangi	Majalengka	0.3202	0.7029	0.5712	0.5314	15	f	2026-11-09 17:50:23.063039+00
d9f8a432-fe14-4fee-b773-f38fe1d8dfa7	griya-hygge-pelangi	Griya Hygge Pelangi	Pangandaran	0.424	0.5885	0.7788	0.5971	6	t	2026-11-09 17:50:23.063039+00
e732092d-d088-4510-a96f-9980b09a5de0	griya-hygge-pelangi	Griya Hygge Pelangi	Purwakarta	0.3635	0.6865	0.6231	0.5577	12	f	2026-11-09 17:50:23.063039+00
585c97ac-94f0-4ca7-893f-c327b21d1cc1	griya-hygge-pelangi	Griya Hygge Pelangi	Subang	0.2856	0.7356	0.5019	0.5077	23	f	2026-11-09 17:50:23.063039+00
0d24bc91-a6c3-4a92-ae72-062ce5ff2be0	kediaman-bidang-asri	Kediaman Bidang Asri	Kota Sukabumi	0.5663	0.3718	0.3721	0.4368	22	f	2026-11-09 17:50:23.063039+00
b8abf592-05e8-4a99-8b45-91a4ede2fc46	kediaman-bidang-asri	Kediaman Bidang Asri	Bandung	0.6111	0.3334	0.3808	0.4417	18	f	2026-11-09 17:50:23.063039+00
dc3a2d0a-2cd3-4685-8ce3-231dafaec6b8	kediaman-bidang-asri	Kediaman Bidang Asri	Bandung Barat	0.5216	0.3462	0.3635	0.4104	25	f	2026-11-09 17:50:23.063039+00
8caaf1f4-d3c2-49e3-a62a-2cd88ee394bc	kediaman-bidang-asri	Kediaman Bidang Asri	Bekasi	0.4173	0.6282	0.2683	0.4379	21	f	2026-11-09 17:50:23.063039+00
a85a1fc5-234a-4ac9-9e2c-892c78a7162e	kediaman-bidang-asri	Kediaman Bidang Asri	Bogor	0.7601	0.5	0.3288	0.5297	3	t	2026-11-09 17:50:23.063039+00
79425ef9-13a1-40d5-a8bc-ee678dbdeded	kediaman-bidang-asri	Kediaman Bidang Asri	Ciamis	0.6856	0.4872	0.4327	0.5352	2	t	2026-11-09 17:50:23.063039+00
2e04f195-0278-4c47-aa99-4d9afe40bf02	kediaman-bidang-asri	Kediaman Bidang Asri	Cianjur	0.7005	0.3846	0.3981	0.4944	10	f	2026-11-09 17:50:23.063039+00
3384098b-4008-4165-ba93-4a0fdfce7098	kediaman-bidang-asri	Kediaman Bidang Asri	Cirebon	0.4769	0.6026	0.2423	0.4406	19	f	2026-11-09 17:50:23.063039+00
1824f88a-02e9-43f6-8835-b7ef558dbe42	kediaman-bidang-asri	Kediaman Bidang Asri	Garut	0.6409	0.359	0.4154	0.4717	13	f	2026-11-09 17:50:23.063039+00
beda0d11-3f0b-4564-b71b-6e435f833529	kediaman-bidang-asri	Kediaman Bidang Asri	Indramayu	0.3875	0.6667	0.225	0.4264	24	f	2026-11-09 17:50:23.063039+00
1da39aeb-6944-45ef-a4d9-9bdcdf976446	kediaman-bidang-asri	Kediaman Bidang Asri	Karawang	0.4024	0.6411	0.2596	0.4344	23	f	2026-11-09 17:50:23.063039+00
9b496bec-4733-4337-93e3-187c14113d88	kediaman-bidang-asri	Kediaman Bidang Asri	Kota Bandung	0.4322	0.4231	0.3375	0.3976	26	f	2026-11-09 17:50:23.063039+00
7fe22244-876d-412d-a91f-1711b8a69f69	kediaman-bidang-asri	Kediaman Bidang Asri	Kota Tasikmalaya	0.7452	0.4359	0.45	0.5437	1	t	2026-11-09 17:50:23.063039+00
bf321ff7-7875-4644-a92f-e402fa3b3235	kediaman-bidang-asri	Kediaman Bidang Asri	Kota Banjar	0.5812	0.5641	0.424	0.5231	8	f	2026-11-09 17:50:23.063039+00
24417e1a-a32d-442a-8b73-8b8329b7ba87	kediaman-bidang-asri	Kediaman Bidang Asri	Kota Bekasi	0.462	0.6539	0.2769	0.4643	14	f	2026-11-09 17:50:23.063039+00
0daf2d03-4de1-4b41-9c4a-30fc9c5b7441	kediaman-bidang-asri	Kediaman Bidang Asri	Kota Bogor	0.775	0.4744	0.3202	0.5232	7	t	2026-11-09 17:50:23.063039+00
8dab000c-5972-4b0a-b7c0-08084582f2b8	kediaman-bidang-asri	Kediaman Bidang Asri	Kota Cimahi	0.4471	0.3975	0.3462	0.3969	27	f	2026-11-09 17:50:23.063039+00
db602930-3c12-4db0-8a4b-701e97218aff	kediaman-bidang-asri	Kediaman Bidang Asri	Kota Cirebon	0.5067	0.5898	0.2337	0.4434	17	f	2026-11-09 17:50:23.063039+00
2c4caa89-db83-4217-af70-d519007f6a96	kediaman-bidang-asri	Kediaman Bidang Asri	Kota Depok	0.6558	0.6154	0.3029	0.5247	5	t	2026-11-09 17:50:23.063039+00
9890af11-9499-4aaf-9732-a9961c8cd690	kediaman-bidang-asri	Kediaman Bidang Asri	Kuningan	0.5962	0.5257	0.3548	0.4922	11	f	2026-11-09 17:50:23.063039+00
45434125-f278-4347-b211-b5e3e50b7c9a	kediaman-bidang-asri	Kediaman Bidang Asri	Sukabumi	0.7154	0.4487	0.4067	0.5236	6	t	2026-11-09 17:50:23.063039+00
a759c2da-86f0-4cb1-8266-73555fa9a7c6	kediaman-bidang-asri	Kediaman Bidang Asri	Sumedang	0.5365	0.5128	0.2942	0.4479	16	f	2026-11-09 17:50:23.063039+00
1df0ad1f-7406-4e94-8115-db13971e0b60	kediaman-bidang-asri	Kediaman Bidang Asri	Tasikmalaya	0.6707	0.4103	0.4413	0.5074	9	f	2026-11-09 17:50:23.063039+00
8a17c73f-2a7b-4f99-84e0-ef9df707d9c4	kediaman-bidang-asri	Kediaman Bidang Asri	Majalengka	0.5514	0.5513	0.2856	0.4628	15	f	2026-11-09 17:50:23.063039+00
ad7397f7-f295-400c-bb5f-bb0e1c1475c7	kediaman-bidang-asri	Kediaman Bidang Asri	Pangandaran	0.7303	0.4616	0.3894	0.5271	4	t	2026-11-09 17:50:23.063039+00
7cd4c7d6-826b-443f-854c-687f4e162059	kediaman-bidang-asri	Kediaman Bidang Asri	Purwakarta	0.626	0.5385	0.3115	0.492	12	f	2026-11-09 17:50:23.063039+00
85aa5dec-5557-43e9-9b4f-9df894f0cf57	kediaman-bidang-asri	Kediaman Bidang Asri	Subang	0.4918	0.577	0.251	0.4399	20	f	2026-11-09 17:50:23.063039+00
58669cd9-be05-486b-81d5-683077ce9405	hunian-polos-teratai	Hunian Polos Teratai	Kota Sukabumi	\N	0.3067	\N	0.3067	24	f	2026-11-09 17:50:23.063039+00
14e09e16-9ace-44fc-a97f-36e8fad813a0	hunian-polos-teratai	Hunian Polos Teratai	Bandung	\N	0.275	\N	0.275	27	f	2026-11-09 17:50:23.063039+00
ef6837f8-e060-497d-94e8-d29a5610b572	hunian-polos-teratai	Hunian Polos Teratai	Bandung Barat	\N	0.2856	\N	0.2856	26	f	2026-11-09 17:50:23.063039+00
e90464bd-a577-45e4-8a04-60a9a7f88e48	hunian-polos-teratai	Hunian Polos Teratai	Bekasi	\N	0.5183	\N	0.5183	4	t	2026-11-09 17:50:23.063039+00
f17f85d9-823c-45c4-8b92-9682827d02ed	hunian-polos-teratai	Hunian Polos Teratai	Bogor	\N	0.4125	\N	0.4125	14	f	2026-11-09 17:50:23.063039+00
38460c43-26bd-4b91-8aa1-0f356ff15d33	hunian-polos-teratai	Hunian Polos Teratai	Ciamis	\N	0.4019	\N	0.4019	15	f	2026-11-09 17:50:23.063039+00
b0098c82-2293-455d-850a-ede23b8a2cd7	hunian-polos-teratai	Hunian Polos Teratai	Cianjur	\N	0.3173	\N	0.3173	23	f	2026-11-09 17:50:23.063039+00
33ab1f0a-9197-42bc-a204-83f95816bfb2	hunian-polos-teratai	Hunian Polos Teratai	Cirebon	\N	0.4971	\N	0.4971	6	t	2026-11-09 17:50:23.063039+00
8b033a34-ddf1-489d-bbd2-111ee2d1ad8c	hunian-polos-teratai	Hunian Polos Teratai	Garut	\N	0.2962	\N	0.2962	25	f	2026-11-09 17:50:23.063039+00
16f81391-7356-4b0c-8eb8-2aadebe2a654	hunian-polos-teratai	Hunian Polos Teratai	Indramayu	\N	0.55	\N	0.55	1	t	2026-11-09 17:50:23.063039+00
8d24ae46-8c25-44b0-82f3-695b48a56294	hunian-polos-teratai	Hunian Polos Teratai	Karawang	\N	0.5288	\N	0.5288	3	t	2026-11-09 17:50:23.063039+00
d491a0ed-ff55-4fee-b6c7-0287872901cc	hunian-polos-teratai	Hunian Polos Teratai	Kota Bandung	\N	0.349	\N	0.349	20	f	2026-11-09 17:50:23.063039+00
6292fb05-849c-4b0f-a0e0-d2502c8ddb0a	hunian-polos-teratai	Hunian Polos Teratai	Kota Tasikmalaya	\N	0.3596	\N	0.3596	19	f	2026-11-09 17:50:23.063039+00
1fa75b47-2cb9-4d05-b989-2241d9cc9cfc	hunian-polos-teratai	Hunian Polos Teratai	Kota Banjar	\N	0.4654	\N	0.4654	9	f	2026-11-09 17:50:23.063039+00
b5f6e3fa-fff1-44c8-baeb-33bfe59365e0	hunian-polos-teratai	Hunian Polos Teratai	Kota Bekasi	\N	0.5394	\N	0.5394	2	t	2026-11-09 17:50:23.063039+00
a81b45dc-e412-4613-af53-07dfe81f0c1a	hunian-polos-teratai	Hunian Polos Teratai	Kota Bogor	\N	0.3913	\N	0.3913	16	f	2026-11-09 17:50:23.063039+00
28e1b04a-5b0e-4453-b8c1-2ee752ab76ee	hunian-polos-teratai	Hunian Polos Teratai	Kota Cimahi	\N	0.3279	\N	0.3279	22	f	2026-11-09 17:50:23.063039+00
a7855e75-23be-4523-8f9c-25c2c8bfc25e	hunian-polos-teratai	Hunian Polos Teratai	Kota Cirebon	\N	0.4865	\N	0.4865	7	t	2026-11-09 17:50:23.063039+00
609e5f77-bc15-4b97-a456-0d59bc4e9cb4	hunian-polos-teratai	Hunian Polos Teratai	Kota Depok	\N	0.5077	\N	0.5077	5	t	2026-11-09 17:50:23.063039+00
fdd44e81-5dcf-48d9-b8f6-d64bc7e1e53f	hunian-polos-teratai	Hunian Polos Teratai	Kuningan	\N	0.4337	\N	0.4337	12	f	2026-11-09 17:50:23.063039+00
4e227909-a043-41ac-8de9-2aad7dc5236d	hunian-polos-teratai	Hunian Polos Teratai	Sukabumi	\N	0.3702	\N	0.3702	18	f	2026-11-09 17:50:23.063039+00
c3a8d488-dc45-49d7-9b03-9a5868eb00f3	hunian-polos-teratai	Hunian Polos Teratai	Sumedang	\N	0.4231	\N	0.4231	13	f	2026-11-09 17:50:23.063039+00
dc0877f1-42a7-42b6-995f-adc4d7bb91f3	hunian-polos-teratai	Hunian Polos Teratai	Tasikmalaya	\N	0.3385	\N	0.3385	21	f	2026-11-09 17:50:23.063039+00
b3f3d3cb-59c1-4170-ba79-3cca68ec6f95	hunian-polos-teratai	Hunian Polos Teratai	Majalengka	\N	0.4548	\N	0.4548	10	f	2026-11-09 17:50:23.063039+00
d9ec13f7-5ea9-4a7e-b267-e5b4b8dbacbb	hunian-polos-teratai	Hunian Polos Teratai	Pangandaran	\N	0.3808	\N	0.3808	17	f	2026-11-09 17:50:23.063039+00
4afa4afb-230d-4ec4-abce-fc34aa8955f8	hunian-polos-teratai	Hunian Polos Teratai	Purwakarta	\N	0.4442	\N	0.4442	11	f	2026-11-09 17:50:23.063039+00
88295e5b-882e-4180-bded-6f70a57c8b41	hunian-polos-teratai	Hunian Polos Teratai	Subang	\N	0.476	\N	0.476	8	f	2026-11-09 17:50:23.063039+00
3a23daa1-4ab2-4c0d-b723-fa6ae6044b85	rumah-palem-harmoni	Rumah Palem Harmoni	Kota Sukabumi	0.5663	0.1394	0.2274	0.3111	15	f	2026-11-09 17:50:23.063039+00
26e707e9-da77-40e6-b319-bc61a337ed38	rumah-palem-harmoni	Rumah Palem Harmoni	Bandung	0.6111	0.125	0.2327	0.3229	14	f	2026-11-09 17:50:23.063039+00
36a5f659-9a81-4613-b870-346497bb96fa	rumah-palem-harmoni	Rumah Palem Harmoni	Bandung Barat	0.5216	0.1298	0.2221	0.2912	19	f	2026-11-09 17:50:23.063039+00
aadb3e5e-41ec-4bf9-b24c-c7e7b096132d	rumah-palem-harmoni	Rumah Palem Harmoni	Bekasi	0.4173	0.2356	0.1639	0.2723	23	f	2026-11-09 17:50:23.063039+00
758ad0d5-f65a-431c-9423-c8e8f46ef184	rumah-palem-harmoni	Rumah Palem Harmoni	Bogor	0.7601	0.1875	0.201	0.3829	2	t	2026-11-09 17:50:23.063039+00
48cb3458-3e0e-4666-a94c-150e5d14c8e0	rumah-palem-harmoni	Rumah Palem Harmoni	Ciamis	0.6856	0.1827	0.2644	0.3776	5	t	2026-11-09 17:50:23.063039+00
8c367e98-bcc9-4e0d-ae5b-091e6ceeca64	rumah-palem-harmoni	Rumah Palem Harmoni	Cianjur	0.7005	0.1442	0.2433	0.3627	8	f	2026-11-09 17:50:23.063039+00
76f27f71-2ede-4af5-8873-a9a00ed2ba1f	rumah-palem-harmoni	Rumah Palem Harmoni	Cirebon	0.4769	0.226	0.1481	0.2837	22	f	2026-11-09 17:50:23.063039+00
5b6cfc4f-3ddf-4df7-baef-c7ac343afb2a	rumah-palem-harmoni	Rumah Palem Harmoni	Garut	0.6409	0.1346	0.2538	0.3431	11	f	2026-11-09 17:50:23.063039+00
ef1271a3-694d-4155-8440-2d5354cafc7b	rumah-palem-harmoni	Rumah Palem Harmoni	Indramayu	0.3875	0.25	0.1375	0.2583	27	f	2026-11-09 17:50:23.063039+00
22b7ee57-5cfa-4e71-9baa-e296c1e2c136	rumah-palem-harmoni	Rumah Palem Harmoni	Karawang	0.4024	0.2404	0.1587	0.2671	25	f	2026-11-09 17:50:23.063039+00
275a135d-f39f-4431-a2de-a77c30d895f0	rumah-palem-harmoni	Rumah Palem Harmoni	Kota Bandung	0.4322	0.1587	0.2062	0.2657	26	f	2026-11-09 17:50:23.063039+00
a80f0d9d-68c1-43f8-a849-4da14a9f380a	rumah-palem-harmoni	Rumah Palem Harmoni	Kota Tasikmalaya	0.7452	0.1635	0.275	0.3946	1	t	2026-11-09 17:50:23.063039+00
bd4a0a87-923c-4b30-870d-ae111f52fabb	rumah-palem-harmoni	Rumah Palem Harmoni	Kota Banjar	0.5812	0.2115	0.2591	0.3506	10	f	2026-11-09 17:50:23.063039+00
5c7b90db-851f-48ee-be6f-a2ce0a1ffb92	rumah-palem-harmoni	Rumah Palem Harmoni	Kota Bekasi	0.462	0.2452	0.1692	0.2921	18	f	2026-11-09 17:50:23.063039+00
c2c8e7b0-33c1-4d70-8a2f-e6d39f66e7cf	rumah-palem-harmoni	Rumah Palem Harmoni	Kota Bogor	0.775	0.1779	0.1957	0.3829	2	t	2026-11-09 17:50:23.063039+00
a363e1bd-d0b3-44f9-8f68-d30835f1fab1	rumah-palem-harmoni	Rumah Palem Harmoni	Kota Cimahi	0.4471	0.149	0.2115	0.2692	24	f	2026-11-09 17:50:23.063039+00
2928be42-7d63-4985-9ef8-72e622bbe34f	rumah-palem-harmoni	Rumah Palem Harmoni	Kota Cirebon	0.5067	0.2212	0.1428	0.2902	20	f	2026-11-09 17:50:23.063039+00
156a28b8-1ffb-494d-a8dc-68a10f1cb8e9	rumah-palem-harmoni	Rumah Palem Harmoni	Kota Depok	0.6558	0.2308	0.1851	0.3572	9	f	2026-11-09 17:50:23.063039+00
413a0479-266e-44aa-958f-67113998c588	rumah-palem-harmoni	Rumah Palem Harmoni	Kuningan	0.5962	0.1971	0.2168	0.3367	13	f	2026-11-09 17:50:23.063039+00
501cafdb-64c0-4c36-abb9-87d7d1156993	rumah-palem-harmoni	Rumah Palem Harmoni	Sukabumi	0.7154	0.1683	0.2486	0.3774	6	t	2026-11-09 17:50:23.063039+00
0f31e9d8-a6c9-4e35-b4bc-6bb2ffdcba43	rumah-palem-harmoni	Rumah Palem Harmoni	Sumedang	0.5365	0.1923	0.1798	0.3029	17	f	2026-11-09 17:50:23.063039+00
a29ba8a6-ab03-4dda-9431-dc6d99e6de9d	rumah-palem-harmoni	Rumah Palem Harmoni	Tasikmalaya	0.6707	0.1538	0.2697	0.3647	7	t	2026-11-09 17:50:23.063039+00
f4a5f9a9-244e-4611-bb6c-af1bc03e3255	rumah-palem-harmoni	Rumah Palem Harmoni	Majalengka	0.5514	0.2067	0.1745	0.3109	16	f	2026-11-09 17:50:23.063039+00
716308bf-f8db-4f35-8a29-0c3ebf44768d	rumah-palem-harmoni	Rumah Palem Harmoni	Pangandaran	0.7303	0.1731	0.238	0.3804	4	t	2026-11-09 17:50:23.063039+00
87576894-7e1b-4bd0-8b84-a853b98a546a	rumah-palem-harmoni	Rumah Palem Harmoni	Purwakarta	0.626	0.2019	0.1904	0.3394	12	f	2026-11-09 17:50:23.063039+00
a6510503-aeef-4ab2-a832-b81e45a91e7d	rumah-palem-harmoni	Rumah Palem Harmoni	Subang	0.4918	0.2163	0.1534	0.2872	21	f	2026-11-09 17:50:23.063039+00
08cf9526-a9f4-4fa0-a264-46beb7536f43	griya-mesin-utama	Griya Mesin Utama	Kota Sukabumi	\N	0.474	0.3721	0.4231	25	f	2026-11-09 17:50:23.063039+00
fdd9c41c-1ce0-4a0a-997d-c684004514ae	griya-mesin-utama	Griya Mesin Utama	Bandung	\N	0.425	0.3808	0.4029	26	f	2026-11-09 17:50:23.063039+00
8f5d449a-1c42-4b44-8ac3-3046290a1679	griya-mesin-utama	Griya Mesin Utama	Bandung Barat	\N	0.4413	0.3635	0.4024	27	f	2026-11-09 17:50:23.063039+00
0218a409-207d-4451-9009-22e8968e9908	griya-mesin-utama	Griya Mesin Utama	Bekasi	\N	0.801	0.2683	0.5346	6	t	2026-11-09 17:50:23.063039+00
8918c23b-7a2c-4769-a80a-b745a51afeca	griya-mesin-utama	Griya Mesin Utama	Bogor	\N	0.6375	0.3288	0.4832	17	f	2026-11-09 17:50:23.063039+00
d7d6eeb7-ac9e-4446-ae65-72700f4d61de	griya-mesin-utama	Griya Mesin Utama	Ciamis	\N	0.6212	0.4327	0.5269	7	t	2026-11-09 17:50:23.063039+00
a99cdfed-ae2e-43cf-9196-d26cc4fb5ce7	griya-mesin-utama	Griya Mesin Utama	Cianjur	\N	0.4904	0.3981	0.4442	21	f	2026-11-09 17:50:23.063039+00
38cfca7a-c6c1-428f-aafb-6ab7b8d09ea1	griya-mesin-utama	Griya Mesin Utama	Cirebon	\N	0.7683	0.2423	0.5053	9	f	2026-11-09 17:50:23.063039+00
7c2506d2-bee2-42cd-9214-cb1a3e305810	griya-mesin-utama	Griya Mesin Utama	Garut	\N	0.4577	0.4154	0.4365	23	f	2026-11-09 17:50:23.063039+00
d142f167-e733-4918-b144-608ab0a6ffb8	griya-mesin-utama	Griya Mesin Utama	Indramayu	\N	0.85	0.225	0.5375	5	t	2026-11-09 17:50:23.063039+00
9bb19648-f008-452b-98de-c05d1fe206ef	griya-mesin-utama	Griya Mesin Utama	Karawang	\N	0.8173	0.2596	0.5385	4	t	2026-11-09 17:50:23.063039+00
e3b5b379-4bf9-41a9-90d1-ba281908c406	griya-mesin-utama	Griya Mesin Utama	Kota Bandung	\N	0.5394	0.3375	0.4385	22	f	2026-11-09 17:50:23.063039+00
21977a09-2a3f-4fa2-9520-48726e36721e	griya-mesin-utama	Griya Mesin Utama	Kota Tasikmalaya	\N	0.5558	0.45	0.5029	10	f	2026-11-09 17:50:23.063039+00
efc58960-b5ea-4167-9fea-a1cdb5428fca	griya-mesin-utama	Griya Mesin Utama	Kota Banjar	\N	0.7192	0.424	0.5716	1	t	2026-11-09 17:50:23.063039+00
cedb52c3-b27c-4146-91ed-8cf896b5e53b	griya-mesin-utama	Griya Mesin Utama	Kota Bekasi	\N	0.8337	0.2769	0.5553	2	t	2026-11-09 17:50:23.063039+00
1c3e2781-12f7-485d-80b2-799febc3117d	griya-mesin-utama	Griya Mesin Utama	Kota Bogor	\N	0.6048	0.3202	0.4625	20	f	2026-11-09 17:50:23.063039+00
92e25838-5b3b-4c66-a431-9b7d0b58ca33	griya-mesin-utama	Griya Mesin Utama	Kota Cimahi	\N	0.5067	0.3462	0.4264	24	f	2026-11-09 17:50:23.063039+00
a2e26185-2eb1-4c11-8e39-e34a435b53b4	griya-mesin-utama	Griya Mesin Utama	Kota Cirebon	\N	0.7519	0.2337	0.4928	14	f	2026-11-09 17:50:23.063039+00
2af1330d-3eae-4c27-9450-d998c5ed1bfc	griya-mesin-utama	Griya Mesin Utama	Kota Depok	\N	0.7846	0.3029	0.5438	3	t	2026-11-09 17:50:23.063039+00
b22fe5c8-7b33-4ce1-b0f9-4e641eaa25a6	griya-mesin-utama	Griya Mesin Utama	Kuningan	\N	0.6702	0.3548	0.5125	8	f	2026-11-09 17:50:23.063039+00
2a0832d8-85d1-4d53-a61a-ea30fc1f6bc4	griya-mesin-utama	Griya Mesin Utama	Sukabumi	\N	0.5721	0.4067	0.4894	15	f	2026-11-09 17:50:23.063039+00
7c4d05b4-4bd4-424d-8ae7-2fd199910a4a	griya-mesin-utama	Griya Mesin Utama	Sumedang	\N	0.6538	0.2942	0.474	19	f	2026-11-09 17:50:23.063039+00
19c885fc-ce71-47a2-943e-a735b57db8aa	griya-mesin-utama	Griya Mesin Utama	Tasikmalaya	\N	0.5231	0.4413	0.4822	18	f	2026-11-09 17:50:23.063039+00
aeadaf22-b81a-4b4c-bf35-ad65a1c0146e	griya-mesin-utama	Griya Mesin Utama	Majalengka	\N	0.7029	0.2856	0.4942	12	f	2026-11-09 17:50:23.063039+00
bd64f84f-4ebb-4efc-8213-9913b68f332c	griya-mesin-utama	Griya Mesin Utama	Pangandaran	\N	0.5885	0.3894	0.4889	16	f	2026-11-09 17:50:23.063039+00
e2d7f289-11f5-4778-91e9-fcb05bc1ff9e	griya-mesin-utama	Griya Mesin Utama	Purwakarta	\N	0.6865	0.3115	0.499	11	f	2026-11-09 17:50:23.063039+00
4b135519-20e3-434e-88d3-2eabfc8fe40c	griya-mesin-utama	Griya Mesin Utama	Subang	\N	0.7356	0.251	0.4933	13	f	2026-11-09 17:50:23.063039+00
60ab13ec-ff05-472c-b8de-5d5861fed3f2	kediaman-hening-mandiri	Kediaman Hening Mandiri	Kota Sukabumi	0.5298	0.2788	0.4548	0.4212	16	f	2026-11-09 17:50:23.063039+00
c957868e-fb00-41da-9514-5b55b3ee7c81	kediaman-hening-mandiri	Kediaman Hening Mandiri	Bandung	0.5716	0.25	0.4654	0.429	14	f	2026-11-09 17:50:23.063039+00
f34aae8b-4d16-4ef8-b784-65daf982da0e	kediaman-hening-mandiri	Kediaman Hening Mandiri	Bandung Barat	0.488	0.2596	0.4442	0.3973	22	f	2026-11-09 17:50:23.063039+00
fa7e5977-ffcc-4770-bea1-b485dba628fd	kediaman-hening-mandiri	Kediaman Hening Mandiri	Bekasi	0.3904	0.4712	0.3279	0.3965	23	f	2026-11-09 17:50:23.063039+00
c43f60af-2311-4c1c-b048-9e4e4526a35f	kediaman-hening-mandiri	Kediaman Hening Mandiri	Bogor	0.7111	0.375	0.4019	0.496	5	t	2026-11-09 17:50:23.063039+00
97fb23d1-5df6-412f-95d3-728eea418a98	kediaman-hening-mandiri	Kediaman Hening Mandiri	Ciamis	0.6413	0.3654	0.5288	0.5119	2	t	2026-11-09 17:50:23.063039+00
86e36df1-1e2a-4385-9833-e3319956496c	kediaman-hening-mandiri	Kediaman Hening Mandiri	Cianjur	0.6553	0.2885	0.4865	0.4768	10	f	2026-11-09 17:50:23.063039+00
5c54df76-295f-4aee-862a-05d1a4a501bb	kediaman-hening-mandiri	Kediaman Hening Mandiri	Cirebon	0.4462	0.4519	0.2962	0.3981	21	f	2026-11-09 17:50:23.063039+00
08f0839d-3517-4fa8-8ae5-9aca2e462bef	kediaman-hening-mandiri	Kediaman Hening Mandiri	Garut	0.5995	0.2692	0.5077	0.4588	12	f	2026-11-09 17:50:23.063039+00
a9a6095d-defa-45f4-abc1-d0ecf3af8f68	kediaman-hening-mandiri	Kediaman Hening Mandiri	Indramayu	0.3625	0.5	0.275	0.3792	26	f	2026-11-09 17:50:23.063039+00
ac58ae60-aa39-4fe0-952a-a15d4be9394f	kediaman-hening-mandiri	Kediaman Hening Mandiri	Karawang	0.3764	0.4808	0.3173	0.3915	24	f	2026-11-09 17:50:23.063039+00
9b772611-8aed-479e-b44c-08738d2e95e2	kediaman-hening-mandiri	Kediaman Hening Mandiri	Kota Bandung	0.4043	0.3173	0.4125	0.378	27	f	2026-11-09 17:50:23.063039+00
60536a57-6c97-405d-9681-0e97fe8bc1e3	kediaman-hening-mandiri	Kediaman Hening Mandiri	Kota Tasikmalaya	0.6971	0.3269	0.55	0.5247	1	t	2026-11-09 17:50:23.063039+00
f1089296-7b87-4a25-ac29-2e5658923074	kediaman-hening-mandiri	Kediaman Hening Mandiri	Kota Banjar	0.5438	0.4231	0.5183	0.495	6	t	2026-11-09 17:50:23.063039+00
7956834d-cdba-4f68-9be3-8ee78297d2a3	kediaman-hening-mandiri	Kediaman Hening Mandiri	Kota Bekasi	0.4322	0.4904	0.3385	0.4204	17	f	2026-11-09 17:50:23.063039+00
a2773747-cac2-4719-bb9a-fb0c6c4a35c3	kediaman-hening-mandiri	Kediaman Hening Mandiri	Kota Bogor	0.725	0.3558	0.3913	0.4907	8	f	2026-11-09 17:50:23.063039+00
65e4bcd3-e636-4497-9675-190376054b52	kediaman-hening-mandiri	Kediaman Hening Mandiri	Kota Cimahi	0.4183	0.2981	0.4231	0.3798	25	f	2026-11-09 17:50:23.063039+00
abb3407f-75dc-4e21-ad7d-d6c19fe56686	kediaman-hening-mandiri	Kediaman Hening Mandiri	Kota Cirebon	0.474	0.4423	0.2856	0.4006	19	f	2026-11-09 17:50:23.063039+00
4efb5409-8146-43b8-a144-c7eb1956f7c9	kediaman-hening-mandiri	Kediaman Hening Mandiri	Kota Depok	0.6135	0.4615	0.3702	0.4817	9	f	2026-11-09 17:50:23.063039+00
012d9716-f2ee-41c3-8eac-6a5aec03c9ad	kediaman-hening-mandiri	Kediaman Hening Mandiri	Kuningan	0.5577	0.3942	0.4337	0.4619	11	f	2026-11-09 17:50:23.063039+00
dd38b9ab-7faa-4391-9a1b-d8fa3033d308	kediaman-hening-mandiri	Kediaman Hening Mandiri	Sukabumi	0.6692	0.3365	0.4971	0.501	4	t	2026-11-09 17:50:23.063039+00
8b7f96ed-244d-4468-b9f4-9d248a4a2f4f	kediaman-hening-mandiri	Kediaman Hening Mandiri	Sumedang	0.5019	0.3846	0.3596	0.4154	18	f	2026-11-09 17:50:23.063039+00
4e50785f-dc88-48a6-baf3-f0651039b3b0	kediaman-hening-mandiri	Kediaman Hening Mandiri	Tasikmalaya	0.6274	0.3077	0.5394	0.4915	7	t	2026-11-09 17:50:23.063039+00
6757f921-38bf-4d90-b5cf-212daf2e7a05	kediaman-hening-mandiri	Kediaman Hening Mandiri	Majalengka	0.5159	0.4135	0.349	0.4261	15	f	2026-11-09 17:50:23.063039+00
83428fc5-a574-47e3-a3e3-cf2442f5903d	kediaman-hening-mandiri	Kediaman Hening Mandiri	Pangandaran	0.6832	0.3462	0.476	0.5018	3	t	2026-11-09 17:50:23.063039+00
73794397-c231-4def-9f28-e94f588b5c53	kediaman-hening-mandiri	Kediaman Hening Mandiri	Purwakarta	0.5856	0.4038	0.3808	0.4567	13	f	2026-11-09 17:50:23.063039+00
32dfc505-86ce-4236-b0e4-58288e7bcf14	kediaman-hening-mandiri	Kediaman Hening Mandiri	Subang	0.4601	0.4327	0.3067	0.3998	20	f	2026-11-09 17:50:23.063039+00
5c16ec2d-7b9b-4204-aea5-afc531e9cbe5	griya-polos-nirwana	Griya Polos Nirwana	Kota Sukabumi	0.6212	0.4322	0.3721	0.4752	23	f	2026-11-09 17:50:23.063039+00
c510a1e7-36dd-4c18-94e0-f84980ff06ec	griya-polos-nirwana	Griya Polos Nirwana	Bandung	0.6702	0.3875	0.3808	0.4795	22	f	2026-11-09 17:50:23.063039+00
56dadd3d-eabe-46a4-a2d4-9b4bde7acd93	griya-polos-nirwana	Griya Polos Nirwana	Bandung Barat	0.5721	0.4024	0.3635	0.446	25	f	2026-11-09 17:50:23.063039+00
5adc10cf-1158-484e-b6bd-4ecacf84c5dd	griya-polos-nirwana	Griya Polos Nirwana	Bekasi	0.4577	0.7303	0.2683	0.4854	20	f	2026-11-09 17:50:23.063039+00
128d9141-1c5c-4231-868a-0e79126d3003	griya-polos-nirwana	Griya Polos Nirwana	Bogor	0.8337	0.5812	0.3288	0.5813	3	t	2026-11-09 17:50:23.063039+00
1e4190a5-729e-480d-824e-fa16f661d494	griya-polos-nirwana	Griya Polos Nirwana	Ciamis	0.7519	0.5663	0.4327	0.5837	2	t	2026-11-09 17:50:23.063039+00
94e86f33-85ea-4d54-bf9c-c355daf1aa8e	griya-polos-nirwana	Griya Polos Nirwana	Cianjur	0.7683	0.4471	0.3981	0.5378	12	f	2026-11-09 17:50:23.063039+00
8bd9f4f9-b51a-42da-ae38-3223bf981adb	griya-polos-nirwana	Griya Polos Nirwana	Cirebon	0.5231	0.7005	0.2423	0.4886	18	f	2026-11-09 17:50:23.063039+00
f9702145-6a64-4752-9e49-e1fcf959586c	griya-polos-nirwana	Griya Polos Nirwana	Garut	0.7029	0.4173	0.4154	0.5119	14	f	2026-11-09 17:50:23.063039+00
849cacac-1c96-41ed-8746-5a826271b7f1	griya-polos-nirwana	Griya Polos Nirwana	Indramayu	0.425	0.775	0.225	0.475	24	f	2026-11-09 17:50:23.063039+00
df60d484-28dc-4108-93e2-dd4187be582b	griya-polos-nirwana	Griya Polos Nirwana	Karawang	0.4413	0.7452	0.2596	0.4821	21	f	2026-11-09 17:50:23.063039+00
68ad0916-bcb6-4425-b51c-497dc2631fb8	griya-polos-nirwana	Griya Polos Nirwana	Kota Bandung	0.474	0.4918	0.3375	0.4345	26	f	2026-11-09 17:50:23.063039+00
6367fa7e-a68d-4336-86ca-b5a3fa3c7d38	griya-polos-nirwana	Griya Polos Nirwana	Kota Tasikmalaya	0.8173	0.5067	0.45	0.5913	1	t	2026-11-09 17:50:23.063039+00
a7eb897a-5858-4e44-98c1-ec470231c28f	griya-polos-nirwana	Griya Polos Nirwana	Kota Banjar	0.6375	0.6558	0.424	0.5724	7	t	2026-11-09 17:50:23.063039+00
56a22bd4-6be9-494a-b572-da106db9bde2	griya-polos-nirwana	Griya Polos Nirwana	Kota Bekasi	0.5067	0.7601	0.2769	0.5146	13	f	2026-11-09 17:50:23.063039+00
309a1945-c919-4f21-83a6-0f5eb2a962bd	griya-polos-nirwana	Griya Polos Nirwana	Kota Bogor	0.85	0.5514	0.3202	0.5739	6	t	2026-11-09 17:50:23.063039+00
ff1d9948-bcf7-4faa-90ac-59a03788ffc5	griya-polos-nirwana	Griya Polos Nirwana	Kota Cimahi	0.4904	0.462	0.3462	0.4329	27	f	2026-11-09 17:50:23.063039+00
a545ec4c-e5fb-46cc-a469-fbdabdf01eb4	griya-polos-nirwana	Griya Polos Nirwana	Kota Cirebon	0.5558	0.6856	0.2337	0.4917	17	f	2026-11-09 17:50:23.063039+00
cc39f97a-db95-4f2d-ba1f-2be6acc956c2	griya-polos-nirwana	Griya Polos Nirwana	Kota Depok	0.7192	0.7154	0.3029	0.5792	4	t	2026-11-09 17:50:23.063039+00
7d2b28c0-87e1-4d9b-874d-643574de6dd7	griya-polos-nirwana	Griya Polos Nirwana	Kuningan	0.6538	0.6111	0.3548	0.5399	11	f	2026-11-09 17:50:23.269396+00
1c9dc0e9-ca02-4cc4-86eb-579346c506a7	griya-polos-nirwana	Griya Polos Nirwana	Sukabumi	0.7846	0.5216	0.4067	0.571	8	f	2026-11-09 17:50:23.269396+00
f6d92e3c-2534-4388-b8e4-6e7214dad311	griya-polos-nirwana	Griya Polos Nirwana	Sumedang	0.5885	0.5962	0.2942	0.4929	16	f	2026-11-09 17:50:23.269396+00
745b5347-a829-4fa3-9990-553babb017bd	griya-polos-nirwana	Griya Polos Nirwana	Tasikmalaya	0.7356	0.4769	0.4413	0.5513	9	f	2026-11-09 17:50:23.269396+00
96006ec3-5bc5-4ae6-b974-d5d969b2dbc6	griya-polos-nirwana	Griya Polos Nirwana	Majalengka	0.6048	0.6409	0.2856	0.5104	15	f	2026-11-09 17:50:23.269396+00
44ab3de8-c3be-453c-a8d9-5e35ed4a313e	griya-polos-nirwana	Griya Polos Nirwana	Pangandaran	0.801	0.5365	0.3894	0.5756	5	t	2026-11-09 17:50:23.269396+00
e45abcd6-c056-4c3c-9eb4-64b11390b013	griya-polos-nirwana	Griya Polos Nirwana	Purwakarta	0.6865	0.626	0.3115	0.5413	10	f	2026-11-09 17:50:23.269396+00
1fc438b5-db79-4176-b047-e4e91b3d541e	griya-polos-nirwana	Griya Polos Nirwana	Subang	0.5394	0.6707	0.251	0.487	19	f	2026-11-09 17:50:23.269396+00
b4b7c58b-0eef-4c49-8147-6568c55e0ed5	kediaman-jernih-bukit	Kediaman Jernih Bukit	Kota Sukabumi	\N	0.3067	0.3928	0.3498	24	f	2026-11-09 17:50:23.269396+00
baff9030-cc31-412b-a9d0-21b9ba1a671d	kediaman-jernih-bukit	Kediaman Jernih Bukit	Bandung	\N	0.275	0.4019	0.3385	26	f	2026-11-09 17:50:23.269396+00
facc0595-ffa0-4a04-ac36-6fb00fe04cd1	kediaman-jernih-bukit	Kediaman Jernih Bukit	Bandung Barat	\N	0.2856	0.3837	0.3346	27	f	2026-11-09 17:50:23.269396+00
94a2d054-a229-461b-98d1-4e3ee3e751e9	kediaman-jernih-bukit	Kediaman Jernih Bukit	Bekasi	\N	0.5183	0.2832	0.4007	9	f	2026-11-09 17:50:23.269396+00
9e87f37a-8fa0-402e-8545-f0974a3f51c5	kediaman-jernih-bukit	Kediaman Jernih Bukit	Bogor	\N	0.4125	0.3471	0.3798	14	f	2026-11-09 17:50:23.269396+00
46877f54-77b8-423c-aba9-682414134e55	kediaman-jernih-bukit	Kediaman Jernih Bukit	Ciamis	\N	0.4019	0.4567	0.4293	2	t	2026-11-09 17:50:23.269396+00
a4f0837e-5692-44a1-86e2-b0491b4fdf25	kediaman-jernih-bukit	Kediaman Jernih Bukit	Cianjur	\N	0.3173	0.4202	0.3687	18	f	2026-11-09 17:50:23.269396+00
2e7c3123-a4b2-4fde-8376-f249ac164698	kediaman-jernih-bukit	Kediaman Jernih Bukit	Cirebon	\N	0.4971	0.2558	0.3764	16	f	2026-11-09 17:50:23.269396+00
e891bde5-40f5-4d05-83b1-4fb9ccfcbb73	kediaman-jernih-bukit	Kediaman Jernih Bukit	Garut	\N	0.2962	0.4385	0.3673	19	f	2026-11-09 17:50:23.269396+00
847d7011-246c-449e-8ee8-edbe94364a9f	kediaman-jernih-bukit	Kediaman Jernih Bukit	Indramayu	\N	0.55	0.2375	0.3938	12	f	2026-11-09 17:50:23.269396+00
176b18ab-503c-43cf-8870-05a6b92ce9cc	kediaman-jernih-bukit	Kediaman Jernih Bukit	Karawang	\N	0.5288	0.274	0.4014	8	f	2026-11-09 17:50:23.269396+00
e05c07ad-c919-434e-a837-1eff241120c7	kediaman-jernih-bukit	Kediaman Jernih Bukit	Kota Bandung	\N	0.349	0.3562	0.3526	23	f	2026-11-09 17:50:23.269396+00
dd70a9d9-8fc6-4eb6-806f-8613cb0a1459	kediaman-jernih-bukit	Kediaman Jernih Bukit	Kota Tasikmalaya	\N	0.3596	0.475	0.4173	3	t	2026-11-09 17:50:23.269396+00
6da9e28d-a53c-41fb-87ab-3ebd3494abe9	kediaman-jernih-bukit	Kediaman Jernih Bukit	Kota Banjar	\N	0.4654	0.4476	0.4565	1	t	2026-11-09 17:50:23.269396+00
649508e2-0da6-4a2f-90c6-af8fa2cf021e	kediaman-jernih-bukit	Kediaman Jernih Bukit	Kota Bekasi	\N	0.5394	0.2923	0.4159	4	t	2026-11-09 17:50:23.269396+00
98dc89e2-46c4-4550-93d1-b8c962b4489d	kediaman-jernih-bukit	Kediaman Jernih Bukit	Kota Bogor	\N	0.3913	0.338	0.3647	22	f	2026-11-09 17:50:23.269396+00
c41ba845-54fe-4335-afe2-0580ab04fb9a	kediaman-jernih-bukit	Kediaman Jernih Bukit	Kota Cimahi	\N	0.3279	0.3654	0.3466	25	f	2026-11-09 17:50:23.269396+00
4097d250-b1f7-4778-b04d-b1cc71e1a092	kediaman-jernih-bukit	Kediaman Jernih Bukit	Kota Cirebon	\N	0.4865	0.2466	0.3666	21	f	2026-11-09 17:50:23.269396+00
b5c55623-9278-48fc-9cf6-9e9d76ab74e9	kediaman-jernih-bukit	Kediaman Jernih Bukit	Kota Depok	\N	0.5077	0.3197	0.4137	5	t	2026-11-09 17:50:23.269396+00
3904cc17-1da3-4be9-aed0-da684d8743b6	kediaman-jernih-bukit	Kediaman Jernih Bukit	Kuningan	\N	0.4337	0.3745	0.4041	6	t	2026-11-09 17:50:23.269396+00
f7cf1ecd-31bd-4a9a-95b0-29dbf248f6a5	kediaman-jernih-bukit	Kediaman Jernih Bukit	Sukabumi	\N	0.3702	0.4293	0.3998	10	f	2026-11-09 17:50:23.269396+00
ef3fc58b-f3ad-472c-9357-3a3e8d145448	kediaman-jernih-bukit	Kediaman Jernih Bukit	Sumedang	\N	0.4231	0.3106	0.3668	20	f	2026-11-09 17:50:23.269396+00
9fd7240a-b38e-4b98-95d5-afc160837124	kediaman-jernih-bukit	Kediaman Jernih Bukit	Tasikmalaya	\N	0.3385	0.4659	0.4022	7	t	2026-11-09 17:50:23.269396+00
889ae4b7-d996-4b6f-bd74-6aa589df8f1b	kediaman-jernih-bukit	Kediaman Jernih Bukit	Majalengka	\N	0.4548	0.3014	0.3781	15	f	2026-11-09 17:50:23.269396+00
3a4b0903-59a2-4dc0-b78a-9438876c4592	kediaman-jernih-bukit	Kediaman Jernih Bukit	Pangandaran	\N	0.3808	0.4111	0.3959	11	f	2026-11-09 17:50:23.269396+00
d4355939-71ac-4c5d-af7d-c09327c3e803	kediaman-jernih-bukit	Kediaman Jernih Bukit	Purwakarta	\N	0.4442	0.3288	0.3865	13	f	2026-11-09 17:50:23.269396+00
18d411f6-87d1-401a-b23e-9ac0639a704d	kediaman-jernih-bukit	Kediaman Jernih Bukit	Subang	\N	0.476	0.2649	0.3704	17	f	2026-11-09 17:50:23.269396+00
6e9928fb-889d-49f7-b37b-120155711cda	griya-nusa-bintang	Griya Nusa Bintang	Kota Sukabumi	0.475	0.3904	0.5582	0.4745	18	f	2026-11-09 17:50:23.269396+00
182baad5-306a-4241-9481-41624a1f702b	griya-nusa-bintang	Griya Nusa Bintang	Bandung	0.5125	0.35	0.5712	0.4779	16	f	2026-11-09 17:50:23.269396+00
e1eceb21-cddf-4e27-8025-1d1277b8a0be	griya-nusa-bintang	Griya Nusa Bintang	Bandung Barat	0.4375	0.3635	0.5452	0.4487	25	f	2026-11-09 17:50:23.269396+00
6ca64a0c-5ec8-4ab4-89e7-1e2acd1f2e39	griya-nusa-bintang	Griya Nusa Bintang	Bekasi	0.35	0.6596	0.4024	0.4707	19	f	2026-11-09 17:50:23.269396+00
96329fdb-6941-4cba-995c-52a654fd7e8d	griya-nusa-bintang	Griya Nusa Bintang	Bogor	0.6375	0.525	0.4933	0.5519	6	t	2026-11-09 17:50:23.269396+00
d6f847b4-4374-4f3c-880c-d099a59e94df	griya-nusa-bintang	Griya Nusa Bintang	Ciamis	0.575	0.5115	0.649	0.5785	2	t	2026-11-09 17:50:23.269396+00
a9c1f457-da9d-487a-9387-3a2c7f096fc8	griya-nusa-bintang	Griya Nusa Bintang	Cianjur	0.5875	0.4038	0.5971	0.5295	10	f	2026-11-09 17:50:23.269396+00
a77501ef-ef44-44d7-8934-31c6d7d8b311	griya-nusa-bintang	Griya Nusa Bintang	Cirebon	0.4	0.6327	0.3635	0.4654	21	f	2026-11-09 17:50:23.269396+00
db49ced9-8f57-4aeb-afd3-96cbfd3d1d5d	griya-nusa-bintang	Griya Nusa Bintang	Garut	0.5375	0.3769	0.6231	0.5125	13	f	2026-11-09 17:50:23.269396+00
18bcbfb0-44db-46d5-b3c3-b124d109f67d	griya-nusa-bintang	Griya Nusa Bintang	Indramayu	0.325	0.7	0.3375	0.4542	24	f	2026-11-09 17:50:23.269396+00
89e4cb70-83ab-4c1a-b772-1f8c863d058b	griya-nusa-bintang	Griya Nusa Bintang	Karawang	0.3375	0.6731	0.3894	0.4667	20	f	2026-11-09 17:50:23.269396+00
d2e1087c-dd5c-49b0-8fc4-3e9d0cd22ba5	griya-nusa-bintang	Griya Nusa Bintang	Kota Bandung	0.3625	0.4442	0.5063	0.4377	26	f	2026-11-09 17:50:23.269396+00
de78c3a7-8c06-4cf8-9c73-56b357a8b3e5	griya-nusa-bintang	Griya Nusa Bintang	Kota Tasikmalaya	0.625	0.4577	0.675	0.5859	1	t	2026-11-09 17:50:23.269396+00
facc6c7a-17fe-42b8-b0f5-2686ca03c301	griya-nusa-bintang	Griya Nusa Bintang	Kota Banjar	0.4875	0.5923	0.6361	0.572	3	t	2026-11-09 17:50:23.269396+00
314f409c-e2dd-48d8-8ec3-936d80a71ffc	griya-nusa-bintang	Griya Nusa Bintang	Kota Bekasi	0.3875	0.6865	0.4154	0.4965	14	f	2026-11-09 17:50:23.269396+00
ae9f40b3-fd3a-461a-9858-1e0dbbaeb810	griya-nusa-bintang	Griya Nusa Bintang	Kota Bogor	0.65	0.4981	0.4803	0.5428	9	f	2026-11-09 17:50:23.269396+00
977d3803-351d-49dc-ac23-af4114ad484a	griya-nusa-bintang	Griya Nusa Bintang	Kota Cimahi	0.375	0.4173	0.5192	0.4372	27	f	2026-11-09 17:50:23.269396+00
5fd36e41-1159-4740-84dc-0b1f5403d9cc	griya-nusa-bintang	Griya Nusa Bintang	Kota Cirebon	0.425	0.6192	0.3505	0.4649	22	f	2026-11-09 17:50:23.269396+00
b5f774d7-3c88-4e8d-b004-13cce6965ebc	griya-nusa-bintang	Griya Nusa Bintang	Kota Depok	0.55	0.6462	0.4543	0.5502	8	f	2026-11-09 17:50:23.269396+00
9742bb1f-6aa0-4ca6-ad42-7fd9f33cf444	griya-nusa-bintang	Griya Nusa Bintang	Kuningan	0.5	0.5519	0.5322	0.528	11	f	2026-11-09 17:50:23.269396+00
78b404f4-9800-496b-9bf5-00b64ffc3aa7	griya-nusa-bintang	Griya Nusa Bintang	Sukabumi	0.6	0.4712	0.6101	0.5604	4	t	2026-11-09 17:50:23.269396+00
1717077b-f5aa-4e4b-993e-a14fc98a0e55	griya-nusa-bintang	Griya Nusa Bintang	Sumedang	0.45	0.5385	0.4413	0.4766	17	f	2026-11-09 17:50:23.269396+00
5d41866b-f1a8-4b4a-bc75-278eca8a12f1	griya-nusa-bintang	Griya Nusa Bintang	Tasikmalaya	0.5625	0.4308	0.662	0.5518	7	t	2026-11-09 17:50:23.269396+00
086770bc-2719-4a04-81df-c5315c3c2719	griya-nusa-bintang	Griya Nusa Bintang	Majalengka	0.4625	0.5788	0.4284	0.4899	15	f	2026-11-09 17:50:23.269396+00
ea3299e8-ce14-48a8-8b42-715e5906e9a8	griya-nusa-bintang	Griya Nusa Bintang	Pangandaran	0.6125	0.4846	0.5841	0.5604	4	t	2026-11-09 17:50:23.269396+00
f3ddab9c-b0ec-46d3-a9d1-e0575b537ed0	griya-nusa-bintang	Griya Nusa Bintang	Purwakarta	0.525	0.5654	0.4673	0.5192	12	f	2026-11-09 17:50:23.269396+00
f6dafd84-734c-4003-8b07-dd99fb9bf936	griya-nusa-bintang	Griya Nusa Bintang	Subang	0.4125	0.6058	0.3764	0.4649	22	f	2026-11-09 17:50:23.269396+00
e87b6174-8676-4626-a755-43487c6f67c1	kediaman-loteng-lavender	Kediaman Loteng Lavender	Kota Sukabumi	0.3288	\N	0.5582	0.4435	12	f	2026-11-09 17:50:23.269396+00
687e5aac-4f21-49c9-960e-2a2851b4e43a	kediaman-loteng-lavender	Kediaman Loteng Lavender	Bandung	0.3548	\N	0.5712	0.463	11	f	2026-11-09 17:50:23.269396+00
13083761-94f7-42e3-b938-4b68ac37f5f4	kediaman-loteng-lavender	Kediaman Loteng Lavender	Bandung Barat	0.3029	\N	0.5452	0.424	14	f	2026-11-09 17:50:23.269396+00
85bd3322-6d33-4c6c-b204-a5393fc8b1da	kediaman-loteng-lavender	Kediaman Loteng Lavender	Bekasi	0.2423	\N	0.4024	0.3224	23	f	2026-11-09 17:50:23.269396+00
468be219-4c66-48ae-b3d1-0ebb4551c0eb	kediaman-loteng-lavender	Kediaman Loteng Lavender	Bogor	0.4413	\N	0.4933	0.4673	9	f	2026-11-09 17:50:23.269396+00
9a21eff2-f01b-4d3f-9905-5a3ccd03b251	kediaman-loteng-lavender	Kediaman Loteng Lavender	Ciamis	0.3981	\N	0.649	0.5236	3	t	2026-11-09 17:50:23.269396+00
91062bc7-b420-41bd-9f02-348d4dd31803	kediaman-loteng-lavender	Kediaman Loteng Lavender	Cianjur	0.4067	\N	0.5971	0.5019	6	t	2026-11-09 17:50:23.269396+00
de96e1c1-69c8-4f4e-9201-a55ed55f20f3	kediaman-loteng-lavender	Kediaman Loteng Lavender	Cirebon	0.2769	\N	0.3635	0.3202	25	f	2026-11-09 17:50:23.269396+00
401fd1f4-8304-45ee-a9a4-08da3b961a7f	kediaman-loteng-lavender	Kediaman Loteng Lavender	Garut	0.3721	\N	0.6231	0.4976	7	t	2026-11-09 17:50:23.269396+00
4ef3ac64-dc32-4068-8b59-316aa38416c6	kediaman-loteng-lavender	Kediaman Loteng Lavender	Indramayu	0.225	\N	0.3375	0.2812	27	f	2026-11-09 17:50:23.269396+00
1b6feaaf-dfb6-45a8-bb06-cca2e6e03d6e	kediaman-loteng-lavender	Kediaman Loteng Lavender	Karawang	0.2337	\N	0.3894	0.3115	26	f	2026-11-09 17:50:23.269396+00
93307782-6199-47f7-bd53-60203352dfd2	kediaman-loteng-lavender	Kediaman Loteng Lavender	Kota Bandung	0.251	\N	0.5063	0.3786	18	f	2026-11-09 17:50:23.269396+00
45263a0d-388c-449b-bd32-11cfe1412b30	kediaman-loteng-lavender	Kediaman Loteng Lavender	Kota Tasikmalaya	0.4327	\N	0.675	0.5538	1	t	2026-11-09 17:50:23.269396+00
ad8b67f5-6d3c-46dc-9598-716b98938f99	kediaman-loteng-lavender	Kediaman Loteng Lavender	Kota Banjar	0.3375	\N	0.6361	0.4868	8	f	2026-11-09 17:50:23.269396+00
b35b77c1-394c-4673-9d17-e8b0613fe488	kediaman-loteng-lavender	Kediaman Loteng Lavender	Kota Bekasi	0.2683	\N	0.4154	0.3418	21	f	2026-11-09 17:50:23.269396+00
d080684c-b069-411b-9c83-4fbe9c98c09b	kediaman-loteng-lavender	Kediaman Loteng Lavender	Kota Bogor	0.45	\N	0.4803	0.4651	10	f	2026-11-09 17:50:23.269396+00
813465af-acfb-496e-b868-6ebfd8d4ea25	kediaman-loteng-lavender	Kediaman Loteng Lavender	Kota Cimahi	0.2596	\N	0.5192	0.3894	17	f	2026-11-09 17:50:23.269396+00
4bfa066d-a259-4d42-969c-6d3ccb3948b9	kediaman-loteng-lavender	Kediaman Loteng Lavender	Kota Cirebon	0.2942	\N	0.3505	0.3224	23	f	2026-11-09 17:50:23.269396+00
9b039603-5c26-47e1-bc53-f2080265fb66	kediaman-loteng-lavender	Kediaman Loteng Lavender	Kota Depok	0.3808	\N	0.4543	0.4175	15	f	2026-11-09 17:50:23.269396+00
7951e055-0b97-4400-aa4d-fe7d259a34bb	kediaman-loteng-lavender	Kediaman Loteng Lavender	Kuningan	0.3462	\N	0.5322	0.4392	13	f	2026-11-09 17:50:23.269396+00
58f870cc-c762-420f-be2c-24d6c43ddbe5	kediaman-loteng-lavender	Kediaman Loteng Lavender	Sukabumi	0.4154	\N	0.6101	0.5127	4	t	2026-11-09 17:50:23.269396+00
aac2bef1-c840-4c53-8a0d-5ba29cce6ec1	kediaman-loteng-lavender	Kediaman Loteng Lavender	Sumedang	0.3115	\N	0.4413	0.3764	19	f	2026-11-09 17:50:23.269396+00
f437b49f-0f9d-40d6-9eef-64fbb8952b3f	kediaman-loteng-lavender	Kediaman Loteng Lavender	Tasikmalaya	0.3894	\N	0.662	0.5257	2	t	2026-11-09 17:50:23.269396+00
0035ee9a-2958-4eec-bf87-51c9567c39e5	kediaman-loteng-lavender	Kediaman Loteng Lavender	Majalengka	0.3202	\N	0.4284	0.3743	20	f	2026-11-09 17:50:23.269396+00
12402a6f-b1ce-4075-829c-aae81cc04d41	kediaman-loteng-lavender	Kediaman Loteng Lavender	Pangandaran	0.424	\N	0.5841	0.5041	5	t	2026-11-09 17:50:23.269396+00
27feb42b-ba22-4041-940d-a790cc9388d8	kediaman-loteng-lavender	Kediaman Loteng Lavender	Purwakarta	0.3635	\N	0.4673	0.4154	16	f	2026-11-09 17:50:23.269396+00
438e9f9c-28ce-429c-ad4b-ef7ed7cb4fdf	kediaman-loteng-lavender	Kediaman Loteng Lavender	Subang	0.2856	\N	0.3764	0.331	22	f	2026-11-09 17:50:23.269396+00
afdafebd-9b85-4ed7-832a-ec5fd8907ffe	hunian-teduh-dahlia	Hunian Teduh Dahlia	Kota Sukabumi	0.5846	0.251	0.3032	0.3796	18	f	2026-11-09 17:50:23.269396+00
45eb68c3-4612-4275-a5ec-afacf1903598	hunian-teduh-dahlia	Hunian Teduh Dahlia	Bandung	0.6308	0.225	0.3103	0.3887	15	f	2026-11-09 17:50:23.269396+00
4054500d-96af-4943-aeac-5fc9792da4fd	hunian-teduh-dahlia	Hunian Teduh Dahlia	Bandung Barat	0.5385	0.2337	0.2962	0.3561	23	f	2026-11-09 17:50:23.269396+00
3023e627-0e75-4882-aecb-008bb7bdb013	hunian-teduh-dahlia	Hunian Teduh Dahlia	Bekasi	0.4308	0.424	0.2186	0.3578	22	f	2026-11-09 17:50:23.269396+00
5c5f9abe-711c-4a75-9de9-59fe23ad4dff	hunian-teduh-dahlia	Hunian Teduh Dahlia	Bogor	0.7846	0.3375	0.268	0.4634	2	t	2026-11-09 17:50:23.269396+00
f242e8bd-c09b-4b20-af80-2cd632d0e43a	hunian-teduh-dahlia	Hunian Teduh Dahlia	Ciamis	0.7077	0.3288	0.3526	0.463	3	t	2026-11-09 17:50:23.269396+00
97f9d5d1-1edf-4afe-8bb2-5eb0805dfde4	hunian-teduh-dahlia	Hunian Teduh Dahlia	Cianjur	0.7231	0.2596	0.3244	0.4357	10	f	2026-11-09 17:50:23.269396+00
65548be4-9f47-4b69-bd57-1ff327a7f797	hunian-teduh-dahlia	Hunian Teduh Dahlia	Cirebon	0.4923	0.4067	0.1975	0.3655	21	f	2026-11-09 17:50:23.269396+00
583b9348-1d25-4283-9632-fc71a7fbb71e	hunian-teduh-dahlia	Hunian Teduh Dahlia	Garut	0.6615	0.2423	0.3385	0.4141	13	f	2026-11-09 17:50:23.269396+00
7dbadbc1-58a8-48bb-9fe6-7e589fd32b20	hunian-teduh-dahlia	Hunian Teduh Dahlia	Indramayu	0.4	0.45	0.1834	0.3444	25	f	2026-11-09 17:50:23.269396+00
1a0a7e05-9a9f-47dd-aacf-d1b9893448d0	hunian-teduh-dahlia	Hunian Teduh Dahlia	Karawang	0.4154	0.4327	0.2116	0.3532	24	f	2026-11-09 17:50:23.269396+00
b888046b-4769-4363-94fc-e298aa152b11	hunian-teduh-dahlia	Hunian Teduh Dahlia	Kota Bandung	0.4462	0.2856	0.275	0.3356	27	f	2026-11-09 17:50:23.269396+00
3af83030-206c-490b-be27-8e07ec5862d3	hunian-teduh-dahlia	Hunian Teduh Dahlia	Kota Tasikmalaya	0.7692	0.2942	0.3667	0.4767	1	t	2026-11-09 17:50:23.269396+00
e4fdd927-4c4b-4d54-8a0f-825a0faf4fe2	hunian-teduh-dahlia	Hunian Teduh Dahlia	Kota Banjar	0.6	0.3808	0.3455	0.4421	9	f	2026-11-09 17:50:23.269396+00
e0395b64-4f31-483f-bbe4-5b023dcb4934	hunian-teduh-dahlia	Hunian Teduh Dahlia	Kota Bekasi	0.4769	0.4413	0.2257	0.3813	16	f	2026-11-09 17:50:23.269396+00
e82a5e9f-8f13-4274-8289-c0468ac2fd0f	hunian-teduh-dahlia	Hunian Teduh Dahlia	Kota Bogor	0.8	0.3202	0.2609	0.4604	5	t	2026-11-09 17:50:23.269396+00
e0d0036f-834c-4105-be78-6d3955b7bbcd	hunian-teduh-dahlia	Hunian Teduh Dahlia	Kota Cimahi	0.4615	0.2683	0.2821	0.3373	26	f	2026-11-09 17:50:23.269396+00
ca2b2d06-db00-46ce-9693-1b279d3af65e	hunian-teduh-dahlia	Hunian Teduh Dahlia	Kota Cirebon	0.5231	0.3981	0.1904	0.3705	19	f	2026-11-09 17:50:23.269396+00
1ae679d4-8e4f-4f0c-b606-e9a4fb5474f8	hunian-teduh-dahlia	Hunian Teduh Dahlia	Kota Depok	0.6769	0.4154	0.2468	0.4464	7	t	2026-11-09 17:50:23.269396+00
828d2c1d-f84d-47e7-813e-c7207848a0d4	hunian-teduh-dahlia	Hunian Teduh Dahlia	Kuningan	0.6154	0.3548	0.2891	0.4198	12	f	2026-11-09 17:50:23.269396+00
f0de4971-a23b-455e-ad72-47436f3b3513	hunian-teduh-dahlia	Hunian Teduh Dahlia	Sukabumi	0.7385	0.3029	0.3314	0.4576	6	t	2026-11-09 17:50:23.269396+00
8b89df12-6f2e-4c05-b617-9d160edc92ba	hunian-teduh-dahlia	Hunian Teduh Dahlia	Sumedang	0.5538	0.3462	0.2398	0.3799	17	f	2026-11-09 17:50:23.269396+00
f238135b-e2d5-445c-82ea-3d694816138d	hunian-teduh-dahlia	Hunian Teduh Dahlia	Tasikmalaya	0.6923	0.2769	0.3596	0.443	8	f	2026-11-09 17:50:23.269396+00
b064b0fb-f31f-4148-92ee-1637cf1ed3a0	hunian-teduh-dahlia	Hunian Teduh Dahlia	Majalengka	0.5692	0.3721	0.2327	0.3914	14	f	2026-11-09 17:50:23.269396+00
8b506a23-37db-4e84-9821-ea153f22bba6	hunian-teduh-dahlia	Hunian Teduh Dahlia	Pangandaran	0.7538	0.3115	0.3173	0.4609	4	t	2026-11-09 17:50:23.269396+00
708be9a8-cb75-4313-a6a9-7a06edd62277	hunian-teduh-dahlia	Hunian Teduh Dahlia	Purwakarta	0.6462	0.3635	0.2539	0.4212	11	f	2026-11-09 17:50:23.269396+00
abc8af6b-cac3-4375-a575-1b60e9233d86	hunian-teduh-dahlia	Hunian Teduh Dahlia	Subang	0.5077	0.3894	0.2045	0.3672	20	f	2026-11-09 17:50:23.269396+00
9d1f602d-fe12-44c9-aa33-6d16056e0f7e	kediaman-polos-permata	Kediaman Polos Permata	Kota Sukabumi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
7d0d38bb-25e7-4efe-8b78-b02baa3ec8a4	kediaman-polos-permata	Kediaman Polos Permata	Bandung	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
db4323f2-4634-4a56-a052-d9dcd19700df	kediaman-polos-permata	Kediaman Polos Permata	Bandung Barat	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
4e480bdc-2dd1-483a-b945-cf9ea599036e	kediaman-polos-permata	Kediaman Polos Permata	Bekasi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
091e0108-54f8-43d2-b0f8-64b5d8010e52	kediaman-polos-permata	Kediaman Polos Permata	Bogor	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
33d6dbc3-50e2-468f-a8db-5ef9ebb523cb	kediaman-polos-permata	Kediaman Polos Permata	Ciamis	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
011cb74f-fa24-49b5-9bae-fe5065d508d3	kediaman-polos-permata	Kediaman Polos Permata	Cianjur	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
25efc808-bfd3-4ae8-a781-55bb18a05ee3	kediaman-polos-permata	Kediaman Polos Permata	Cirebon	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
43367737-0d17-4aa0-bad3-3e13f0bcde32	kediaman-polos-permata	Kediaman Polos Permata	Garut	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
c39f2fdd-7d70-4e0f-bcdf-acc672f5ad0f	kediaman-polos-permata	Kediaman Polos Permata	Indramayu	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
62e73601-534f-4b1a-bfb1-e5c2459643bc	kediaman-polos-permata	Kediaman Polos Permata	Karawang	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
81730d19-76ca-45cc-a1ae-259b1297eac5	kediaman-polos-permata	Kediaman Polos Permata	Kota Bandung	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
fb10f8fa-5faa-4168-9c28-368b70290e0d	kediaman-polos-permata	Kediaman Polos Permata	Kota Tasikmalaya	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
3febc49e-cf15-4e13-a598-7426e0b34851	kediaman-polos-permata	Kediaman Polos Permata	Kota Banjar	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
399bf401-a0bb-490f-b048-a7c6953f3d79	kediaman-polos-permata	Kediaman Polos Permata	Kota Bekasi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
c5858250-e9e8-4cf1-bf28-1ec4b315b3ab	kediaman-polos-permata	Kediaman Polos Permata	Kota Bogor	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
6e744522-2a57-4df1-a9c2-a7edb2d0bbd4	kediaman-polos-permata	Kediaman Polos Permata	Kota Cimahi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
8bf319d4-edbe-4632-a4b0-65245239ac24	kediaman-polos-permata	Kediaman Polos Permata	Kota Cirebon	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
84135b89-a9ab-4c0c-bacb-f94541390b22	kediaman-polos-permata	Kediaman Polos Permata	Kota Depok	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
c2d1367d-3b3f-493e-900b-1e3c5774d092	kediaman-polos-permata	Kediaman Polos Permata	Kuningan	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
30748271-14df-4d8a-9df0-5ae3c48a2d95	kediaman-polos-permata	Kediaman Polos Permata	Sukabumi	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
dcd36ab7-0813-454e-b722-5f9a04731afa	kediaman-polos-permata	Kediaman Polos Permata	Sumedang	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
4a4e5cbb-4873-4a73-8a8e-a3049f4c0c3d	kediaman-polos-permata	Kediaman Polos Permata	Tasikmalaya	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
4970c547-eb9f-4521-a127-34bd13137c07	kediaman-polos-permata	Kediaman Polos Permata	Majalengka	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
5e34992c-1d64-4866-8c6c-deeb98b68d57	kediaman-polos-permata	Kediaman Polos Permata	Pangandaran	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
53abdf16-0c2f-43ee-a8c0-ef13ed2f0b03	kediaman-polos-permata	Kediaman Polos Permata	Purwakarta	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
3515c0d2-5f96-47b9-ba2d-31f8e66743f1	kediaman-polos-permata	Kediaman Polos Permata	Subang	\N	\N	\N	\N	\N	f	2026-11-09 17:50:23.269396+00
8bd92d9c-f9b0-4aed-b5e6-a5ca5de221cb	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Kota Sukabumi	0.6029	0.2788	0.2481	0.3766	19	f	2026-11-09 17:50:23.269396+00
263340a1-7b1e-4397-b78b-0e2dbcc49330	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Bandung	0.6505	0.25	0.2538	0.3848	16	f	2026-11-09 17:50:23.269396+00
7ed34602-b7b3-4db2-9210-9dbce57b0951	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Bandung Barat	0.5553	0.2596	0.2423	0.3524	25	f	2026-11-09 17:50:23.269396+00
1b88ab7a-e584-4762-ba25-0d056cbf32ba	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Bekasi	0.4442	0.4712	0.1788	0.3647	22	f	2026-11-09 17:50:23.269396+00
984bafaf-e4c5-4256-abc9-a25623b8b9e9	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Bogor	0.8091	0.375	0.2192	0.4678	2	t	2026-11-09 17:50:23.269396+00
d45e1dc7-2f33-4bac-8449-7149b0ef8446	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Ciamis	0.7298	0.3654	0.2885	0.4612	4	t	2026-11-09 17:50:23.269396+00
1c455c92-03dc-4f25-a068-619da81210f6	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Cianjur	0.7457	0.2885	0.2654	0.4332	10	f	2026-11-09 17:50:23.269396+00
bd7a4f72-d91e-4a8a-b4d0-83f883799c62	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Cirebon	0.5077	0.4519	0.1615	0.3737	21	f	2026-11-09 17:50:23.269396+00
92771262-e9a6-4204-9303-558be8f34326	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Garut	0.6822	0.2692	0.2769	0.4095	13	f	2026-11-09 17:50:23.269396+00
325ac040-1fc8-427f-a6be-02fa0aafab5f	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Indramayu	0.4125	0.5	0.15	0.3542	24	f	2026-11-09 17:50:23.269396+00
05f4077b-8ec4-4257-a1a5-5bcc98e3b7d5	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Karawang	0.4284	0.4808	0.1731	0.3607	23	f	2026-11-09 17:50:23.269396+00
7f8256f8-1d22-45c6-accd-66ef55ae78b4	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Kota Bandung	0.4601	0.3173	0.225	0.3341	27	f	2026-11-09 17:50:23.269396+00
facd2d77-00c4-4573-ad1b-8c25465ee18b	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Kota Tasikmalaya	0.7933	0.3269	0.3	0.4734	1	t	2026-11-09 17:50:23.269396+00
7d36e303-bbf8-45c5-abfc-8b2c61ce5ed4	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Kota Banjar	0.6187	0.4231	0.2827	0.4415	8	f	2026-11-09 17:50:23.269396+00
be26b3e7-c45c-4786-b5a1-5fd71ccfaecf	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Kota Bekasi	0.4918	0.4904	0.1846	0.3889	15	f	2026-11-09 17:50:23.269396+00
e53835e2-dd87-4e42-944c-f2fead49cca2	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Kota Bogor	0.825	0.3558	0.2135	0.4647	3	t	2026-11-09 17:50:23.269396+00
0beafcd2-af3e-4bb0-8782-c85fa6519268	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Kota Cimahi	0.476	0.2981	0.2308	0.3349	26	f	2026-11-09 17:50:23.269396+00
6b756ab9-b4cd-42e9-b4e7-f02f525d7e88	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Kota Cirebon	0.5394	0.4423	0.1558	0.3792	18	f	2026-11-09 17:50:23.269396+00
456a121a-89be-44b3-9512-a7db346f6ab5	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Kota Depok	0.6981	0.4615	0.2019	0.4538	7	t	2026-11-09 17:50:23.269396+00
e0f9293a-ee15-4662-8f88-862ed9b234bc	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Kuningan	0.6346	0.3942	0.2365	0.4218	12	f	2026-11-09 17:50:23.269396+00
4bb243b3-69ad-46e7-8e0d-a96389a1b137	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Sukabumi	0.7615	0.3365	0.2712	0.4564	6	t	2026-11-09 17:50:23.269396+00
de8e7065-7355-4904-833f-fc585ee9bdc8	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Sumedang	0.5712	0.3846	0.1962	0.384	17	f	2026-11-09 17:50:23.269396+00
4f349dd7-ba1c-4528-98cb-9ee3f868ce45	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Tasikmalaya	0.7139	0.3077	0.2942	0.4386	9	f	2026-11-09 17:50:23.269396+00
e4020a50-2ed5-465d-880e-004b92d10cdc	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Majalengka	0.587	0.4135	0.1904	0.397	14	f	2026-11-09 17:50:23.269396+00
ecd6de28-77d1-436d-9267-76b3b4bec7c5	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Pangandaran	0.7774	0.3462	0.2596	0.4611	5	t	2026-11-09 17:50:23.269396+00
22ad993b-50ed-4d5f-88c1-f0521a42e1ae	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Purwakarta	0.6663	0.4038	0.2077	0.426	11	f	2026-11-09 17:50:23.269396+00
01451d7a-67d3-40b4-b9fc-fdf149c03dd4	kediaman-nusantara-cempaka	Kediaman Nusantara Cempaka	Subang	0.5236	0.4327	0.1673	0.3745	20	f	2026-11-09 17:50:23.269396+00
a889555d-660f-47f1-b442-ce897cd5e535	griya-sakura-melati	Griya Sakura Melati	Kota Sukabumi	0.5298	0.251	0.4135	0.3981	16	f	2026-11-09 17:50:23.269396+00
c827b753-891e-4ea1-8993-3b77c76cf53e	griya-sakura-melati	Griya Sakura Melati	Bandung	0.5716	0.225	0.4231	0.4066	14	f	2026-11-09 17:50:23.269396+00
c505d5d7-99de-4811-a645-37b18633ecd6	griya-sakura-melati	Griya Sakura Melati	Bandung Barat	0.488	0.2337	0.4038	0.3752	21	f	2026-11-09 17:50:23.269396+00
d658393c-3ec1-4ee1-9c57-496b07d6685d	griya-sakura-melati	Griya Sakura Melati	Bekasi	0.3904	0.424	0.2981	0.3708	23	f	2026-11-09 17:50:23.269396+00
7a50a52b-4afe-4717-9797-a7a87e47497b	griya-sakura-melati	Griya Sakura Melati	Bogor	0.7111	0.3375	0.3654	0.4713	5	t	2026-11-09 17:50:23.269396+00
58f08336-0114-4a85-b124-3b6cecbc8ec2	griya-sakura-melati	Griya Sakura Melati	Ciamis	0.6413	0.3288	0.4808	0.4837	2	t	2026-11-09 17:50:23.269396+00
5fcf7102-a497-4799-8803-3199f67d5d2f	griya-sakura-melati	Griya Sakura Melati	Cianjur	0.6553	0.2596	0.4423	0.4524	10	f	2026-11-09 17:50:23.269396+00
4f2ecd00-5d6f-4a0c-9e44-86380be0878f	griya-sakura-melati	Griya Sakura Melati	Cirebon	0.4462	0.4067	0.2692	0.374	22	f	2026-11-09 17:50:23.269396+00
0c1f3e8d-9c21-427a-b705-acfd49efc3c5	griya-sakura-melati	Griya Sakura Melati	Garut	0.5995	0.2423	0.4615	0.4345	12	f	2026-11-09 17:50:23.269396+00
a5caa57c-35c3-4e92-a7ec-9c5c1eab3337	griya-sakura-melati	Griya Sakura Melati	Indramayu	0.3625	0.45	0.25	0.3542	27	f	2026-11-09 17:50:23.269396+00
e15d1c76-de02-4e7c-bfe3-0015c85fb906	griya-sakura-melati	Griya Sakura Melati	Karawang	0.3764	0.4327	0.2885	0.3659	24	f	2026-11-09 17:50:23.269396+00
c3252dd9-97f1-4436-b334-30a34e1fd21f	griya-sakura-melati	Griya Sakura Melati	Kota Bandung	0.4043	0.2856	0.375	0.355	26	f	2026-11-09 17:50:23.269396+00
63ef3744-b71c-4e99-b441-75246cb90ad0	griya-sakura-melati	Griya Sakura Melati	Kota Tasikmalaya	0.6971	0.2942	0.5	0.4971	1	t	2026-11-09 17:50:23.269396+00
37dfbfdc-5247-4a36-ada1-2bf810e79d67	griya-sakura-melati	Griya Sakura Melati	Kota Banjar	0.5438	0.3808	0.4712	0.4652	7	t	2026-11-09 17:50:23.269396+00
af6c84a7-d743-4544-a5ed-45a45b82edf5	griya-sakura-melati	Griya Sakura Melati	Kota Bekasi	0.4322	0.4413	0.3077	0.3938	17	f	2026-11-09 17:50:23.269396+00
5be389d2-b9cf-410a-a4f9-1c70fed9d993	griya-sakura-melati	Griya Sakura Melati	Kota Bogor	0.725	0.3202	0.3558	0.467	6	t	2026-11-09 17:50:23.269396+00
c5a65753-62aa-4515-8797-8e1904c8fb05	griya-sakura-melati	Griya Sakura Melati	Kota Cimahi	0.4183	0.2683	0.3846	0.3571	25	f	2026-11-09 17:50:23.269396+00
00114a48-10b6-4644-a9da-89dbfd2edc1c	griya-sakura-melati	Griya Sakura Melati	Kota Cirebon	0.474	0.3981	0.2596	0.3772	19	f	2026-11-09 17:50:23.269396+00
b71bf0fc-ebeb-4297-a85d-24777bf2b05a	griya-sakura-melati	Griya Sakura Melati	Kota Depok	0.6135	0.4154	0.3365	0.4551	9	f	2026-11-09 17:50:23.269396+00
3e5b6c28-b7dd-4192-9be1-e5217e934f7b	griya-sakura-melati	Griya Sakura Melati	Kuningan	0.5577	0.3548	0.3942	0.4356	11	f	2026-11-09 17:50:23.269396+00
652bee50-249b-48d0-923e-9249363c2bf7	griya-sakura-melati	Griya Sakura Melati	Sukabumi	0.6692	0.3029	0.4519	0.4747	4	t	2026-11-09 17:50:23.269396+00
0a4e3278-0874-4544-bf68-c8057d69a3bb	griya-sakura-melati	Griya Sakura Melati	Sumedang	0.5019	0.3462	0.3269	0.3917	18	f	2026-11-09 17:50:23.269396+00
9623822c-8206-4f58-8999-4c15764e52e7	griya-sakura-melati	Griya Sakura Melati	Tasikmalaya	0.6274	0.2769	0.4904	0.4649	8	f	2026-11-09 17:50:23.269396+00
46e9a9be-5500-46ce-8f88-87b131426d19	griya-sakura-melati	Griya Sakura Melati	Majalengka	0.5159	0.3721	0.3173	0.4018	15	f	2026-11-09 17:50:23.269396+00
207c3637-be2b-4d10-aac7-97df1b1c2da0	griya-sakura-melati	Griya Sakura Melati	Pangandaran	0.6832	0.3115	0.4327	0.4758	3	t	2026-11-09 17:50:23.269396+00
42a529b1-7e5d-4460-9cbd-123720c4241e	griya-sakura-melati	Griya Sakura Melati	Purwakarta	0.5856	0.3635	0.3462	0.4317	13	f	2026-11-09 17:50:23.269396+00
eee1cf85-08b1-4c68-aa93-1e9ebddbce02	griya-sakura-melati	Griya Sakura Melati	Subang	0.4601	0.3894	0.2788	0.3761	20	f	2026-11-09 17:50:23.269396+00
ab0162ed-bf7e-4ce9-9deb-a1dfacc99ae4	griya-zen-kamboja	Griya Zen Kamboja	Kota Sukabumi	0.4933	0.1394	0.4548	0.3625	15	f	2026-11-09 17:50:23.269396+00
daf89542-2332-436a-a2f6-22bf726c1bfb	griya-zen-kamboja	Griya Zen Kamboja	Bandung	0.5322	0.125	0.4654	0.3742	14	f	2026-11-09 17:50:23.269396+00
900060f7-5c62-4a12-9a2a-f889114b29dc	griya-zen-kamboja	Griya Zen Kamboja	Bandung Barat	0.4543	0.1298	0.4442	0.3428	17	f	2026-11-09 17:50:23.269396+00
0721ee44-bc11-42c6-8c24-97c181ba77b2	griya-zen-kamboja	Griya Zen Kamboja	Bekasi	0.3635	0.2356	0.3279	0.309	25	f	2026-11-09 17:50:23.269396+00
9104fcae-8d10-4773-a298-d9092e9078a3	griya-zen-kamboja	Griya Zen Kamboja	Bogor	0.662	0.1875	0.4019	0.4171	6	t	2026-11-09 17:50:23.269396+00
3fbdc658-1e67-413e-8a8d-a337c3557bcd	griya-zen-kamboja	Griya Zen Kamboja	Ciamis	0.5971	0.1827	0.5288	0.4362	2	t	2026-11-09 17:50:23.269396+00
6171cad6-01e0-4e5d-a48d-4836ab907938	griya-zen-kamboja	Griya Zen Kamboja	Cianjur	0.6101	0.1442	0.4865	0.4136	8	f	2026-11-09 17:50:23.269396+00
de154fb9-5497-4c4c-911f-509549d57041	griya-zen-kamboja	Griya Zen Kamboja	Cirebon	0.4154	0.226	0.2962	0.3125	24	f	2026-11-09 17:50:23.269396+00
8bd2eaa7-ba13-417b-8e50-5048211cccee	griya-zen-kamboja	Griya Zen Kamboja	Garut	0.5582	0.1346	0.5077	0.4002	10	f	2026-11-09 17:50:23.269396+00
582bdc07-a8c0-4657-8107-f4c2214175e5	griya-zen-kamboja	Griya Zen Kamboja	Indramayu	0.3375	0.25	0.275	0.2875	27	f	2026-11-09 17:50:23.269396+00
78a3557c-215c-4fab-b49e-ebc09730dd81	griya-zen-kamboja	Griya Zen Kamboja	Karawang	0.3505	0.2404	0.3173	0.3027	26	f	2026-11-09 17:50:23.269396+00
bbbc2590-6083-4d6d-94c2-6f00ff51e93d	griya-zen-kamboja	Griya Zen Kamboja	Kota Bandung	0.3764	0.1587	0.4125	0.3159	23	f	2026-11-09 17:50:23.269396+00
21b2239f-136e-4c6a-9df4-ac472052906b	griya-zen-kamboja	Griya Zen Kamboja	Kota Tasikmalaya	0.649	0.1635	0.55	0.4542	1	t	2026-11-09 17:50:23.269396+00
78b89eb3-655b-469f-9ec5-0c7b5a9bcd98	griya-zen-kamboja	Griya Zen Kamboja	Kota Banjar	0.5063	0.2115	0.5183	0.412	9	f	2026-11-09 17:50:23.269396+00
5b0c08e4-9ac9-4439-ab0a-c933d59335ac	griya-zen-kamboja	Griya Zen Kamboja	Kota Bekasi	0.4024	0.2452	0.3385	0.3287	19	f	2026-11-09 17:50:23.269396+00
a05f293e-755f-47a5-be0f-59fadd1b47e6	griya-zen-kamboja	Griya Zen Kamboja	Kota Bogor	0.675	0.1779	0.3913	0.4147	7	t	2026-11-09 17:50:23.269396+00
164a5783-4f51-4e67-943a-81bfee797ef5	griya-zen-kamboja	Griya Zen Kamboja	Kota Cimahi	0.3894	0.149	0.4231	0.3205	20	f	2026-11-09 17:50:23.269396+00
281a9a7a-9035-43bd-be9a-80a3afc320fe	griya-zen-kamboja	Griya Zen Kamboja	Kota Cirebon	0.4413	0.2212	0.2856	0.316	22	f	2026-11-09 17:50:23.269396+00
ed7708ea-eae8-431f-8574-d59fde63083a	griya-zen-kamboja	Griya Zen Kamboja	Kota Depok	0.5712	0.2308	0.3702	0.3907	11	f	2026-11-09 17:50:23.269396+00
b912a7bb-7f17-455b-be25-8905060db2f5	griya-zen-kamboja	Griya Zen Kamboja	Kuningan	0.5192	0.1971	0.4337	0.3833	12	f	2026-11-09 17:50:23.269396+00
1e6ccbcd-6455-4dfa-a4f1-e790d791b850	griya-zen-kamboja	Griya Zen Kamboja	Sukabumi	0.6231	0.1683	0.4971	0.4295	3	t	2026-11-09 17:50:23.269396+00
5b98659e-9ce4-4b30-85f1-92dd1d93a576	griya-zen-kamboja	Griya Zen Kamboja	Sumedang	0.4673	0.1923	0.3596	0.3397	18	f	2026-11-09 17:50:23.269396+00
9b237558-6ac9-42b4-99cc-80d30327fa1e	griya-zen-kamboja	Griya Zen Kamboja	Tasikmalaya	0.5841	0.1538	0.5394	0.4258	5	t	2026-11-09 17:50:23.269396+00
d8702367-739c-4240-bb18-9367a0cda071	griya-zen-kamboja	Griya Zen Kamboja	Majalengka	0.4803	0.2067	0.349	0.3454	16	f	2026-11-09 17:50:23.269396+00
621996e3-5b8a-4ed4-b8e2-60f0a69fd888	griya-zen-kamboja	Griya Zen Kamboja	Pangandaran	0.6361	0.1731	0.476	0.4284	4	t	2026-11-09 17:50:23.269396+00
227ad549-8c30-4912-ac0e-065d11ddfc13	griya-zen-kamboja	Griya Zen Kamboja	Purwakarta	0.5452	0.2019	0.3808	0.376	13	f	2026-11-09 17:50:23.269396+00
ca68935b-a2fd-4917-97db-f6557083700a	griya-zen-kamboja	Griya Zen Kamboja	Subang	0.4284	0.2163	0.3067	0.3171	21	f	2026-11-09 17:50:23.269396+00
ae27749b-79a4-4355-a90f-99871f0cfb21	griya-lurus-asri	Griya Lurus Asri	Kota Sukabumi	0.6212	0.3904	\N	0.5058	24	f	2026-11-09 17:50:23.269396+00
e53d8482-b9db-47f8-8d3d-a37972a5bbfa	griya-lurus-asri	Griya Lurus Asri	Bandung	0.6702	0.35	\N	0.5101	23	f	2026-11-09 17:50:23.269396+00
37913b1a-369d-4ac3-b30f-34983627a9f7	griya-lurus-asri	Griya Lurus Asri	Bandung Barat	0.5721	0.3635	\N	0.4678	25	f	2026-11-09 17:50:23.269396+00
aa88f985-30a3-467c-a835-36930e864025	griya-lurus-asri	Griya Lurus Asri	Bekasi	0.4577	0.6596	\N	0.5587	20	f	2026-11-09 17:50:23.269396+00
da5f9398-d138-4493-80ba-e6d7618fa953	griya-lurus-asri	Griya Lurus Asri	Bogor	0.8337	0.525	\N	0.6793	2	t	2026-11-09 17:50:23.269396+00
3496123f-c2fd-41fb-a792-bac3a2d33016	griya-lurus-asri	Griya Lurus Asri	Ciamis	0.7519	0.5115	\N	0.6317	6	t	2026-11-09 17:50:23.269396+00
c5385052-fb97-43e1-9e8e-1e3e8b7fe13e	griya-lurus-asri	Griya Lurus Asri	Cianjur	0.7683	0.4038	\N	0.5861	14	f	2026-11-09 17:50:23.269396+00
8d8a3d64-073c-4e94-a97b-7e77664aa1ed	griya-lurus-asri	Griya Lurus Asri	Cirebon	0.5231	0.6327	\N	0.5779	16	f	2026-11-09 17:50:23.269396+00
02609b01-a708-4655-b98e-0f9cbe841018	griya-lurus-asri	Griya Lurus Asri	Garut	0.7029	0.3769	\N	0.5399	22	f	2026-11-09 17:50:23.269396+00
acde8697-b47b-4bbc-919a-8ed25fb289e7	griya-lurus-asri	Griya Lurus Asri	Indramayu	0.425	0.7	\N	0.5625	19	f	2026-11-09 17:50:23.269396+00
31d5f4c0-0c20-412e-9eae-aa68c411b483	griya-lurus-asri	Griya Lurus Asri	Karawang	0.4413	0.6731	\N	0.5572	21	f	2026-11-09 17:50:23.269396+00
7d3bcc6f-aced-40f2-aba7-e89e3d1ec636	griya-lurus-asri	Griya Lurus Asri	Kota Bandung	0.474	0.4442	\N	0.4591	26	f	2026-11-09 17:50:23.269396+00
451d7b1b-703f-4a2a-b90d-c2160b2048d4	griya-lurus-asri	Griya Lurus Asri	Kota Tasikmalaya	0.8173	0.4577	\N	0.6375	5	t	2026-11-09 17:50:23.269396+00
b3b7ce8d-688a-4514-9801-05cf607b384d	griya-lurus-asri	Griya Lurus Asri	Kota Banjar	0.6375	0.5923	\N	0.6149	9	f	2026-11-09 17:50:23.269396+00
7bc29eee-3933-47a7-9b0a-6c8b155cd50c	griya-lurus-asri	Griya Lurus Asri	Kota Bekasi	0.5067	0.6865	\N	0.5966	11	f	2026-11-09 17:50:23.269396+00
d5b20e00-bb83-4871-a746-d8e5b6198416	griya-lurus-asri	Griya Lurus Asri	Kota Bogor	0.85	0.4981	\N	0.674	3	t	2026-11-09 17:50:23.269396+00
919be765-f2b3-4f55-9374-3f901fc6010a	griya-lurus-asri	Griya Lurus Asri	Kota Cimahi	0.4904	0.4173	\N	0.4538	27	f	2026-11-09 17:50:23.269396+00
db970011-7fcb-44ef-8df4-587a990d43cd	griya-lurus-asri	Griya Lurus Asri	Kota Cirebon	0.5558	0.6192	\N	0.5875	13	f	2026-11-09 17:50:23.269396+00
4fca3277-11a8-4dd2-9ada-a62f5d02cd7f	griya-lurus-asri	Griya Lurus Asri	Kota Depok	0.7192	0.6462	\N	0.6827	1	t	2026-11-09 17:50:23.269396+00
3ddd2ec9-78b4-47bb-ab3e-b34dc2c08dcf	griya-lurus-asri	Griya Lurus Asri	Kuningan	0.6538	0.5519	\N	0.6029	10	f	2026-11-09 17:50:23.269396+00
6961cee9-5d16-4e93-bd3e-255b1d500501	griya-lurus-asri	Griya Lurus Asri	Sukabumi	0.7846	0.4712	\N	0.6279	7	t	2026-11-09 17:50:23.269396+00
abb38f1b-0a3a-4966-b679-79f43abe9833	griya-lurus-asri	Griya Lurus Asri	Sumedang	0.5885	0.5385	\N	0.5635	18	f	2026-11-09 17:50:23.269396+00
12867133-40a6-49e3-b8ff-fe22526a5517	griya-lurus-asri	Griya Lurus Asri	Tasikmalaya	0.7356	0.4308	\N	0.5832	15	f	2026-11-09 17:50:23.269396+00
b3e3e092-9776-4ef6-bb8c-39093e049dca	griya-lurus-asri	Griya Lurus Asri	Majalengka	0.6048	0.5788	\N	0.5918	12	f	2026-11-09 17:50:23.269396+00
b0a1b967-51d6-4f60-951f-e574e31e960a	griya-lurus-asri	Griya Lurus Asri	Pangandaran	0.801	0.4846	\N	0.6428	4	t	2026-11-09 17:50:23.269396+00
b798c765-78d0-4d04-af23-5a6f09b3c8e0	griya-lurus-asri	Griya Lurus Asri	Purwakarta	0.6865	0.5654	\N	0.626	8	f	2026-11-09 17:50:23.269396+00
2963f48d-ec81-4fd7-bcb4-09a1912e6dfb	griya-lurus-asri	Griya Lurus Asri	Subang	0.5394	0.6058	\N	0.5726	17	f	2026-11-09 17:50:23.269396+00
59e08ff1-477e-4c6a-bfec-2e53ae313c8f	griya-embun-permata	Griya Embun Permata	Kota Sukabumi	0.5481	0.3067	0.4548	0.4365	17	f	2026-11-09 17:50:23.269396+00
4a2a24c2-16a9-46e7-8b05-415d7e4f9604	griya-embun-permata	Griya Embun Permata	Bandung	0.5913	0.275	0.4654	0.4439	15	f	2026-11-09 17:50:23.269396+00
bd8d526d-8451-4069-8214-47ad67bf31a7	griya-embun-permata	Griya Embun Permata	Bandung Barat	0.5048	0.2856	0.4442	0.4115	24	f	2026-11-09 17:50:23.269396+00
78ddf598-37ea-466c-9282-04bb2d8c0630	griya-embun-permata	Griya Embun Permata	Bekasi	0.4038	0.5183	0.3279	0.4167	22	f	2026-11-09 17:50:23.269396+00
6298c080-cd7e-4d12-8cff-c0b70dd533bb	griya-embun-permata	Griya Embun Permata	Bogor	0.7356	0.4125	0.4019	0.5167	5	t	2026-11-09 17:50:23.269396+00
43267e87-1d15-4621-94d0-2c5c60b0abdc	griya-embun-permata	Griya Embun Permata	Ciamis	0.6635	0.4019	0.5288	0.5314	2	t	2026-11-09 17:50:23.269396+00
cc3e67ae-c671-4899-a79b-db29ab26b5c3	griya-embun-permata	Griya Embun Permata	Cianjur	0.6779	0.3173	0.4865	0.4939	10	f	2026-11-09 17:50:23.269396+00
5da37001-5869-4a56-b761-1490df4090d0	griya-embun-permata	Griya Embun Permata	Cirebon	0.4615	0.4971	0.2962	0.4183	21	f	2026-11-09 17:50:23.269396+00
2b5b8db5-5a3e-445f-8db7-1779918f8cd7	griya-embun-permata	Griya Embun Permata	Garut	0.6202	0.2962	0.5077	0.4747	13	f	2026-11-09 17:50:23.269396+00
4343a4e1-e0b9-453a-b1f5-e3820c344697	griya-embun-permata	Griya Embun Permata	Indramayu	0.375	0.55	0.275	0.4	25	f	2026-11-09 17:50:23.269396+00
7402a95e-2c6b-41fc-ab8a-40040637fab3	griya-embun-permata	Griya Embun Permata	Karawang	0.3894	0.5288	0.3173	0.4119	23	f	2026-11-09 17:50:23.269396+00
ae1f51b7-46ca-492b-af67-000244d02f22	griya-embun-permata	Griya Embun Permata	Kota Bandung	0.4183	0.349	0.4125	0.3933	27	f	2026-11-09 17:50:23.269396+00
efab3261-e0ec-4840-b76e-090fdcdc0eb9	griya-embun-permata	Griya Embun Permata	Kota Tasikmalaya	0.7212	0.3596	0.55	0.5436	1	t	2026-11-09 17:50:23.269396+00
6c1135af-c7fb-4e01-bfa4-6947ceae74c0	griya-embun-permata	Griya Embun Permata	Kota Banjar	0.5625	0.4654	0.5183	0.5154	6	t	2026-11-09 17:50:23.269396+00
3a8ba290-b59d-4895-b4be-7b5c729eb287	griya-embun-permata	Griya Embun Permata	Kota Bekasi	0.4471	0.5394	0.3385	0.4417	16	f	2026-11-09 17:50:23.269396+00
6949752a-a15f-4cbb-84bf-2eb12feb0795	griya-embun-permata	Griya Embun Permata	Kota Bogor	0.75	0.3913	0.3913	0.5109	7	t	2026-11-09 17:50:23.269396+00
316ab34e-6aae-4435-a486-c96b88232d84	griya-embun-permata	Griya Embun Permata	Kota Cimahi	0.4327	0.3279	0.4231	0.3946	26	f	2026-11-09 17:50:23.269396+00
e58fac54-e898-4f7c-8798-33f9d9930d4a	griya-embun-permata	Griya Embun Permata	Kota Cirebon	0.4904	0.4865	0.2856	0.4208	19	f	2026-11-09 17:50:23.269396+00
fbdac62b-c77d-48d6-8a38-2ed54b234935	griya-embun-permata	Griya Embun Permata	Kota Depok	0.6346	0.5077	0.3702	0.5042	9	f	2026-11-09 17:50:23.269396+00
22df9798-0e7c-4bd5-96ee-8dd9115f3f23	griya-embun-permata	Griya Embun Permata	Kuningan	0.5769	0.4337	0.4337	0.4814	11	f	2026-11-09 17:50:23.269396+00
d3203e57-0f1b-48bb-9c79-4c478229a5b7	griya-embun-permata	Griya Embun Permata	Sukabumi	0.6923	0.3702	0.4971	0.5199	4	t	2026-11-09 17:50:23.269396+00
2486579e-203a-42c9-b460-d7d9479178a1	griya-embun-permata	Griya Embun Permata	Sumedang	0.5192	0.4231	0.3596	0.434	18	f	2026-11-09 17:50:23.269396+00
681195ec-ae83-4b28-8b31-2ad2e49c18ec	griya-embun-permata	Griya Embun Permata	Tasikmalaya	0.649	0.3385	0.5394	0.509	8	f	2026-11-09 17:50:23.269396+00
2d449832-ae36-412c-94f8-2b72c7419cb0	griya-embun-permata	Griya Embun Permata	Majalengka	0.5337	0.4548	0.349	0.4458	14	f	2026-11-09 17:50:23.269396+00
5206082b-dcde-44ae-924d-4aae65050699	griya-embun-permata	Griya Embun Permata	Pangandaran	0.7067	0.3808	0.476	0.5212	3	t	2026-11-09 17:50:23.269396+00
47d91b2c-ab6e-4c16-9226-58c75bf27d1b	griya-embun-permata	Griya Embun Permata	Purwakarta	0.6058	0.4442	0.3808	0.4769	12	f	2026-11-09 17:50:23.269396+00
c733e011-4372-4995-a184-b30da3b1b0f8	griya-embun-permata	Griya Embun Permata	Subang	0.476	0.476	0.3067	0.4196	20	f	2026-11-09 17:50:23.269396+00
14cd664a-7dbf-46a1-8ba6-e7062348a388	hunian-bayu-bintang	Hunian Bayu Bintang	Kota Sukabumi	0.4872	0.2231	0.4135	0.3746	15	f	2026-11-09 17:50:23.269396+00
f7642f51-f1e0-4129-ac29-847f8ba1cc50	hunian-bayu-bintang	Hunian Bayu Bintang	Bandung	0.5257	0.2	0.4231	0.3829	14	f	2026-11-09 17:50:23.269396+00
4d8505a2-94c3-4b19-b69b-e2771961fad8	hunian-bayu-bintang	Hunian Bayu Bintang	Bandung Barat	0.4487	0.2077	0.4038	0.3534	19	f	2026-11-09 17:50:23.269396+00
9d8fbfa6-6a5a-4cb4-8dde-40949efbce6f	hunian-bayu-bintang	Hunian Bayu Bintang	Bekasi	0.359	0.3769	0.2981	0.3447	23	f	2026-11-09 17:50:23.269396+00
444d434a-a8f0-4dd0-93df-87ff4c6625cb	hunian-bayu-bintang	Hunian Bayu Bintang	Bogor	0.6539	0.3	0.3654	0.4398	5	t	2026-11-09 17:50:23.269396+00
524792bd-3f1f-406e-9762-eed17cb33f21	hunian-bayu-bintang	Hunian Bayu Bintang	Ciamis	0.5898	0.2923	0.4808	0.4543	2	t	2026-11-09 17:50:23.269396+00
fea0002e-c407-49e5-9b25-9b52a30033a8	hunian-bayu-bintang	Hunian Bayu Bintang	Cianjur	0.6026	0.2308	0.4423	0.4252	9	f	2026-11-09 17:50:23.269396+00
8ebbe836-80ef-4271-8970-416b763b39a5	hunian-bayu-bintang	Hunian Bayu Bintang	Cirebon	0.4103	0.3615	0.2692	0.347	22	f	2026-11-09 17:50:23.269396+00
f24e4192-1946-47b4-8bd6-1fb1d6b8767e	hunian-bayu-bintang	Hunian Bayu Bintang	Garut	0.5513	0.2154	0.4615	0.4094	11	f	2026-11-09 17:50:23.269396+00
1be22e59-6b9e-4889-b32b-810bd6241091	hunian-bayu-bintang	Hunian Bayu Bintang	Indramayu	0.3334	0.4	0.25	0.3278	27	f	2026-11-09 17:50:23.269396+00
8adaeb6f-928a-43f1-8d67-29ad404d0a6e	hunian-bayu-bintang	Hunian Bayu Bintang	Karawang	0.3462	0.3846	0.2885	0.3397	24	f	2026-11-09 17:50:23.269396+00
a1c8a16f-cf89-4704-94e8-4dce1a7e6a89	hunian-bayu-bintang	Hunian Bayu Bintang	Kota Bandung	0.3718	0.2538	0.375	0.3336	26	f	2026-11-09 17:50:23.269396+00
1996a58c-56c4-4c19-aeb1-410397e40833	hunian-bayu-bintang	Hunian Bayu Bintang	Kota Tasikmalaya	0.6411	0.2615	0.5	0.4675	1	t	2026-11-09 17:50:23.269396+00
367d1d40-76f2-435e-806b-4c45500c41b7	hunian-bayu-bintang	Hunian Bayu Bintang	Kota Banjar	0.5	0.3385	0.4712	0.4365	7	t	2026-11-09 17:50:23.269396+00
791d31b1-6dce-496d-85e7-ee893d1ec406	hunian-bayu-bintang	Hunian Bayu Bintang	Kota Bekasi	0.3975	0.3923	0.3077	0.3658	17	f	2026-11-09 17:50:23.269396+00
b3ff6c8a-ea1d-42e3-ab10-022c9a6f7113	hunian-bayu-bintang	Hunian Bayu Bintang	Kota Bogor	0.6667	0.2846	0.3558	0.4357	8	f	2026-11-09 17:50:23.269396+00
59b0251e-3b44-4502-a472-232bae47f0d4	hunian-bayu-bintang	Hunian Bayu Bintang	Kota Cimahi	0.3846	0.2385	0.3846	0.3359	25	f	2026-11-09 17:50:23.269396+00
4cfde32b-ac85-4c4f-8840-e68f9ef7f8ef	hunian-bayu-bintang	Hunian Bayu Bintang	Kota Cirebon	0.4359	0.3538	0.2596	0.3498	20	f	2026-11-09 17:50:23.269396+00
9c7a7e52-e1b8-4ff5-b911-bf5c8d1000b5	hunian-bayu-bintang	Hunian Bayu Bintang	Kota Depok	0.5641	0.3692	0.3365	0.4233	10	f	2026-11-09 17:50:23.269396+00
eb68ed35-8850-4cb6-a334-51144c230f13	hunian-bayu-bintang	Hunian Bayu Bintang	Kuningan	0.5128	0.3154	0.3942	0.4075	12	f	2026-11-09 17:50:23.269396+00
59bd01a5-d4e2-49e0-9af2-4a4a11261718	hunian-bayu-bintang	Hunian Bayu Bintang	Sukabumi	0.6154	0.2692	0.4519	0.4455	4	t	2026-11-09 17:50:23.269396+00
da85f34f-bcff-43fd-8bfa-123da2d14d4b	hunian-bayu-bintang	Hunian Bayu Bintang	Sumedang	0.4616	0.3077	0.3269	0.3654	18	f	2026-11-09 17:50:23.269396+00
6f035b82-483c-444a-8f72-a906a042a234	hunian-bayu-bintang	Hunian Bayu Bintang	Tasikmalaya	0.577	0.2462	0.4904	0.4378	6	t	2026-11-09 17:50:23.269396+00
37a1b084-7366-4857-b123-8950d09a2a49	hunian-bayu-bintang	Hunian Bayu Bintang	Majalengka	0.4744	0.3308	0.3173	0.3742	16	f	2026-11-09 17:50:23.269396+00
4edf377d-d321-44fb-9622-83931b0ae2fa	hunian-bayu-bintang	Hunian Bayu Bintang	Pangandaran	0.6282	0.2769	0.4327	0.446	3	t	2026-11-09 17:50:23.269396+00
5bff90a0-1e89-44b2-b0c3-042e1c04479d	hunian-bayu-bintang	Hunian Bayu Bintang	Purwakarta	0.5385	0.3231	0.3462	0.4026	13	f	2026-11-09 17:50:23.269396+00
7ad9cd4c-1097-4cb1-be26-f3869453ef7d	hunian-bayu-bintang	Hunian Bayu Bintang	Subang	0.4231	0.3462	0.2788	0.3494	21	f	2026-11-09 17:50:23.269396+00
21bd1276-653d-4a24-8b7f-d8090ed841f4	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Kota Sukabumi	0.4385	0.1394	0.3721	0.3167	15	f	2026-11-09 17:50:23.269396+00
f230fdff-5295-4c93-ab71-f1566e74a004	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Bandung	0.4731	0.125	0.3808	0.3263	14	f	2026-11-09 17:50:23.269396+00
97b5eb4f-e88c-4f73-9cec-d287192afa6d	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Bandung Barat	0.4038	0.1298	0.3635	0.299	18	f	2026-11-09 17:50:23.269396+00
ad359531-9eb6-42c9-83be-3dcf83a9db1f	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Bekasi	0.3231	0.2356	0.2683	0.2756	25	f	2026-11-09 17:50:23.269396+00
0da93fce-e98e-4b47-9014-d613c855cbed	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Bogor	0.5885	0.1875	0.3288	0.3683	6	t	2026-11-09 17:50:23.269396+00
99e45851-019b-4c6b-a810-2f36aca70a19	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Ciamis	0.5308	0.1827	0.4327	0.3821	2	t	2026-11-09 17:50:23.269396+00
86c4d33c-c13e-4385-b473-4bfdefdcda1c	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Cianjur	0.5423	0.1442	0.3981	0.3615	9	f	2026-11-09 17:50:23.269396+00
1d69ecab-ab41-40f4-9e5c-f25f3bbf70c9	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Cirebon	0.3692	0.226	0.2423	0.2792	23	f	2026-11-09 17:50:23.269396+00
26c9d5cb-a4b3-41d9-83b4-ebcf7c1914e4	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Garut	0.4962	0.1346	0.4154	0.3487	10	f	2026-11-09 17:50:23.269396+00
ff3dfb13-3daf-4919-ada2-4537ad2d5e9f	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Indramayu	0.3	0.25	0.225	0.2583	27	f	2026-11-09 17:50:23.269396+00
07b46e20-db83-46b2-b24f-228a4eca63c1	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Karawang	0.3115	0.2404	0.2596	0.2705	26	f	2026-11-09 17:50:23.269396+00
3ce41b30-9c94-4a64-baa4-066353249326	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Kota Bandung	0.3346	0.1587	0.3375	0.2769	24	f	2026-11-09 17:50:23.269396+00
2447db5a-d5bc-4d1c-8cd0-e2dc66fd0240	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Kota Tasikmalaya	0.5769	0.1635	0.45	0.3968	1	t	2026-11-09 17:50:23.269396+00
0642e3cb-63e9-4ec3-85d0-57ceecc12442	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Kota Banjar	0.45	0.2115	0.424	0.3619	8	f	2026-11-09 17:50:23.269396+00
dbe77e5f-9c1c-4235-97d6-4bf705e9e572	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Kota Bekasi	0.3577	0.2452	0.2769	0.2933	19	f	2026-11-09 17:50:23.269396+00
869eed0b-e657-4d4e-abf8-1b773da5e2a8	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Kota Bogor	0.6	0.1779	0.3202	0.366	7	t	2026-11-09 17:50:23.269396+00
c78aec22-a580-4259-8bb3-3c0d6344a19a	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Kota Cimahi	0.3462	0.149	0.3462	0.2804	22	f	2026-11-09 17:50:23.269396+00
f0e5a20b-e172-4e1c-97c4-e1aaffef08c7	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Kota Cirebon	0.3923	0.2212	0.2337	0.2824	21	f	2026-11-09 17:50:23.269396+00
cbdbef57-00ab-47a1-8b2c-9281722607b9	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Kota Depok	0.5077	0.2308	0.3029	0.3471	11	f	2026-11-09 17:50:23.269396+00
bf8fdf0c-e751-445c-84a1-0676f4ee3e37	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Kuningan	0.4615	0.1971	0.3548	0.3378	12	f	2026-11-09 17:50:23.269396+00
8865772e-10e5-4356-9a9b-67beab02954f	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Sukabumi	0.5538	0.1683	0.4067	0.3763	3	t	2026-11-09 17:50:23.269396+00
924e972b-8ea7-4b3b-93ca-f0101e5b9faf	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Sumedang	0.4154	0.1923	0.2942	0.3006	17	f	2026-11-09 17:50:23.269396+00
d380c75a-d4e7-4117-89da-4b280ea7fc19	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Tasikmalaya	0.5192	0.1538	0.4413	0.3715	5	t	2026-11-09 17:50:23.269396+00
c516bbc2-ca3e-43a9-8c4e-e4d70fc2c7a8	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Majalengka	0.4269	0.2067	0.2856	0.3064	16	f	2026-11-09 17:50:23.269396+00
310558ce-f36e-4880-9691-b452ff52d66f	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Pangandaran	0.5654	0.1731	0.3894	0.376	4	t	2026-11-09 17:50:23.269396+00
672b050a-1e70-44f0-80ab-c138f2bb0d4d	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Purwakarta	0.4846	0.2019	0.3115	0.3327	13	f	2026-11-09 17:50:23.269396+00
201d7ee7-5be0-4ecc-9b65-44ed7dcc6a43	kediaman-ekspos-mandiri	Kediaman Ekspos Mandiri	Subang	0.3808	0.2163	0.251	0.2827	20	f	2026-11-09 17:50:23.269396+00
07ed6bc5-0c01-4869-9b33-732d1497f94e	griya-sunda-harmoni	Griya Sunda Harmoni	Kota Sukabumi	0.4628	0.251	0.5237	0.4125	15	f	2026-11-09 17:50:23.269396+00
1f904cbc-c67b-4419-a33b-b68a281f1396	griya-sunda-harmoni	Griya Sunda Harmoni	Bandung	0.4993	0.225	0.5359	0.4201	14	f	2026-11-09 17:50:23.269396+00
cc8036a8-9a51-4316-b4e1-e25f91413358	griya-sunda-harmoni	Griya Sunda Harmoni	Bandung Barat	0.4263	0.2337	0.5115	0.3905	19	f	2026-11-09 17:50:23.269396+00
cf90bfaa-6d13-4a8f-a4d2-d495364154b3	griya-sunda-harmoni	Griya Sunda Harmoni	Bekasi	0.341	0.424	0.3775	0.3809	21	f	2026-11-09 17:50:23.269396+00
d278dcd9-0531-49cc-ae3d-b4ccf80dc1f3	griya-sunda-harmoni	Griya Sunda Harmoni	Bogor	0.6211	0.3375	0.4628	0.4738	7	t	2026-11-09 17:50:23.269396+00
d9fd4615-9e68-4dc7-b21e-485023c93727	griya-sunda-harmoni	Griya Sunda Harmoni	Ciamis	0.5602	0.3288	0.6089	0.4993	2	t	2026-11-09 17:50:23.269396+00
cb73c76f-5ac9-4d70-8f86-dddd70f57d4b	griya-sunda-harmoni	Griya Sunda Harmoni	Cianjur	0.5724	0.2596	0.5602	0.4641	9	f	2026-11-09 17:50:23.269396+00
1193952c-1ae5-4476-ae98-276223d7438a	griya-sunda-harmoni	Griya Sunda Harmoni	Cirebon	0.3897	0.4067	0.341	0.3792	23	f	2026-11-09 17:50:23.269396+00
11143e03-f3a7-4d6c-9f33-7824f2f3221c	griya-sunda-harmoni	Griya Sunda Harmoni	Garut	0.5237	0.2423	0.5846	0.4502	11	f	2026-11-09 17:50:23.269396+00
fc49dd04-8c40-436c-84a1-662e2b0010ac	griya-sunda-harmoni	Griya Sunda Harmoni	Indramayu	0.3166	0.45	0.3166	0.3611	27	f	2026-11-09 17:50:23.269396+00
7e288e84-86d2-49e7-a29d-878834c8b972	griya-sunda-harmoni	Griya Sunda Harmoni	Karawang	0.3288	0.4327	0.3654	0.3756	24	f	2026-11-09 17:50:23.269396+00
a595681b-f9af-436d-8c35-54ff1b701108	griya-sunda-harmoni	Griya Sunda Harmoni	Kota Bandung	0.3532	0.2856	0.475	0.3712	26	f	2026-11-09 17:50:23.269396+00
c8b23a5c-a2f7-4917-bbcd-a59c159a3b1c	griya-sunda-harmoni	Griya Sunda Harmoni	Kota Tasikmalaya	0.6089	0.2942	0.6333	0.5122	1	t	2026-11-09 17:50:23.269396+00
bec622d5-4294-41ba-bc25-1dca25f075d3	griya-sunda-harmoni	Griya Sunda Harmoni	Kota Banjar	0.475	0.3808	0.5968	0.4842	5	t	2026-11-09 17:50:23.269396+00
22a71a21-a247-497f-904e-3f0ff2aeab81	griya-sunda-harmoni	Griya Sunda Harmoni	Kota Bekasi	0.3775	0.4413	0.3897	0.4029	17	f	2026-11-09 17:50:23.269396+00
769f5911-14fd-4b7c-a461-da7f07bf38cd	griya-sunda-harmoni	Griya Sunda Harmoni	Kota Bogor	0.6333	0.3202	0.4506	0.468	8	f	2026-11-09 17:50:23.269396+00
f673d4d6-06d0-4681-b4e8-dae6e79608ff	griya-sunda-harmoni	Griya Sunda Harmoni	Kota Cimahi	0.3654	0.2683	0.4872	0.3736	25	f	2026-11-09 17:50:23.269396+00
158fdb96-8ee8-4277-9fa9-1cfc6b7629a4	griya-sunda-harmoni	Griya Sunda Harmoni	Kota Cirebon	0.4141	0.3981	0.3288	0.3803	22	f	2026-11-09 17:50:23.269396+00
ac7cf95b-7041-4dd1-94e0-f1869b5623f8	griya-sunda-harmoni	Griya Sunda Harmoni	Kota Depok	0.5359	0.4154	0.4263	0.4592	10	f	2026-11-09 17:50:23.269396+00
5d0d6e46-bedf-4251-aef0-dc9e4c02906b	griya-sunda-harmoni	Griya Sunda Harmoni	Kuningan	0.4872	0.3548	0.4993	0.4471	12	f	2026-11-09 17:50:23.269396+00
c8d11203-4c5f-48ff-a70c-1fed85bcb80a	griya-sunda-harmoni	Griya Sunda Harmoni	Sukabumi	0.5846	0.3029	0.5724	0.4866	3	t	2026-11-09 17:50:23.269396+00
dc9d745c-795c-4133-878b-64b7df7a1caa	griya-sunda-harmoni	Griya Sunda Harmoni	Sumedang	0.4384	0.3462	0.4141	0.3996	18	f	2026-11-09 17:50:23.269396+00
5d6f66ae-80dd-44d5-b38b-b35d052eef43	griya-sunda-harmoni	Griya Sunda Harmoni	Tasikmalaya	0.548	0.2769	0.6211	0.482	6	t	2026-11-09 17:50:23.269396+00
dacd5a21-120c-465b-8ccf-5fd37ce7285f	griya-sunda-harmoni	Griya Sunda Harmoni	Majalengka	0.4506	0.3721	0.4019	0.4082	16	f	2026-11-09 17:50:23.269396+00
12a70272-5d6b-4545-9ea3-cb24b6ce93c9	griya-sunda-harmoni	Griya Sunda Harmoni	Pangandaran	0.5968	0.3115	0.548	0.4854	4	t	2026-11-09 17:50:23.269396+00
a1fecbb9-b08c-419c-9403-df0234fc29c2	griya-sunda-harmoni	Griya Sunda Harmoni	Purwakarta	0.5115	0.3635	0.4384	0.4378	13	f	2026-11-09 17:50:23.269396+00
7a6b974d-088c-4dda-a6e5-b30bc5494592	griya-sunda-harmoni	Griya Sunda Harmoni	Subang	0.4019	0.3894	0.3532	0.3815	20	f	2026-11-09 17:50:23.269396+00
\.


--
-- PostgreSQL database dump complete
--

\unrestrict Hi6lG0GbzXdLzDbbaguyB3O3OcS6mXYxk0rwBoPxlZoWiDGFVTQmhDe3tydZ23j

