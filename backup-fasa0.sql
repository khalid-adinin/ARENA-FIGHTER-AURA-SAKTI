-- ============================================================
-- ARENA FIGHTER: Aura Sakti
-- SANDARAN PENUH FASA 0 (Langkah 1 - 10) - VERSI SEMAK
-- 28 jadual. Tampal fail ini dalam Supabase SQL Editor
-- projek kosong untuk hidupkan semula seluruh database.
-- ============================================================

-- ---------- LANGKAH 1: MARTIAL ARTS ----------
create table if not exists public.martial_arts (
  id text primary key,
  name text not null,
  guru_name text not null,
  aura_color text not null,
  base_hp int not null,
  base_damage int not null,
  base_defense int not null,
  base_speed int not null,
  base_dodge int not null,
  base_crit int not null,
  strength text not null,
  weakness text not null,
  description text not null,
  sort_order int not null,
  is_open boolean not null default true
);
alter table public.martial_arts enable row level security;
drop policy if exists "Aliran boleh dibaca semua" on public.martial_arts;
create policy "Aliran boleh dibaca semua" on public.martial_arts for select using (true);

insert into public.martial_arts
(id, name, guru_name, aura_color, base_hp, base_damage, base_defense, base_speed, base_dodge, base_crit, strength, weakness, description, sort_order)
values
('silat','Silat','Tok Rimba','#22C55E',100,14,8,12,20,15,'Mengelak dan crit balas','HP rendah','Bayang rimba yang sukar disentuh.',1),
('taekwondo','Taekwondo','Master Han','#38BDF8',100,15,7,14,12,20,'Tendangan crit tinggi','Pertahanan rendah','Kaki langit yang memecah papan aura.',2),
('karate','Karate','Sensei Batu','#EF4444',130,16,14,7,5,10,'Damage dan pertahanan padu','Lambat','Gunung besi yang tak berganjak.',3),
('muay_thai','Muay Thai','Kru Siam','#F97316',120,15,10,9,8,12,'Kesan Berdarah berlapis','Tenaga cepat habis','Lapan senjata badan yang melukakan perlahan-lahan.',4),
('aikido','Aikido','Guru Sungai','#E2E8F0',110,10,12,10,15,8,'Tangkis dan campak','Damage asas rendah','Sungai perak yang meminjam tenaga lawan.',5),
('wing_chun','Wing Chun','Sifu Emas','#FACC15',100,12,8,16,12,12,'Combo rantaian pantas','Damage sepukulan kecil','Ribut emas seribu tangan.',6),
('shaolin','Shaolin','Rahib Loceng','#A855F7',140,13,12,8,6,8,'HP dan pemulihan tinggi','Crit rendah','Loceng kuil yang berbunyi paling lama.',7),
('mma','MMA','Coach Sangkar','#111827',125,15,10,10,10,12,'Takedown dan Ground','Tiada kelebihan melampau','Sangkar besi, semua jarak dia kuasai.',8)
on conflict (id) do nothing;

-- ---------- LANGKAH 2: TECHNIQUES ----------
create table if not exists public.techniques (
  id text primary key,
  martial_art_id text not null references public.martial_arts(id),
  name text not null,
  technique_type text not null check (technique_type in ('serangan','pertahanan','aura','khas')),
  unlock_level int not null default 1,
  energy_cost int not null default 10,
  damage_multiplier numeric not null default 1.0,
  cooldown_rounds int not null default 0,
  effect text,
  description text not null,
  sort_order int not null
);
alter table public.techniques enable row level security;
drop policy if exists "Teknik boleh dibaca semua" on public.techniques;
create policy "Teknik boleh dibaca semua" on public.techniques for select using (true);

insert into public.techniques
(id, martial_art_id, name, technique_type, unlock_level, energy_cost, damage_multiplier, cooldown_rounds, effect, description, sort_order)
values
('silat_01','silat','Langkah Bayang','pertahanan',1,10,0,2,'elak_naik','Langkah senyap menaikkan peluang mengelak.',1),
('silat_02','silat','Tetakan Keris Aura','serangan',1,15,1.4,1,'crit_naik','Tetakan pantas dari sisi buta lawan.',2),
('silat_03','silat','Sapu Kaki Rimba','serangan',5,20,1.2,3,'jatuh','Sapuan rendah menjatuhkan lawan.',3),
('tkd_01','taekwondo','Tendangan Pusing Langit','serangan',1,15,1.5,1,'crit_naik','Tendangan pusing tinggi ke kepala.',1),
('tkd_02','taekwondo','Langkah Kaki Ringan','pertahanan',1,10,0,2,'kelajuan_naik','Pergerakan kaki menaikkan kelajuan.',2),
('tkd_03','taekwondo','Tendangan Kapak','serangan',5,20,1.6,3,null,'Tendangan kapak dari atas ke bawah.',3),
('karate_01','karate','Tumbukan Lurus Gunung','serangan',1,15,1.5,1,null,'Tumbukan lurus seberat batu.',1),
('karate_02','karate','Kiai Besi','aura',1,10,0,3,'kiai','Jeritan aura menaikkan pertahanan.',2),
('karate_03','karate','Tendangan Sisi Padu','serangan',5,20,1.4,2,'tolak','Tendangan sisi menolak lawan ke belakang.',3),
('muay_01','muay_thai','Siku Berdarah','serangan',1,15,1.3,1,'berdarah','Siku tajam membuka luka berdarah.',1),
('muay_02','muay_thai','Clinch Lutut','serangan',1,20,1.4,2,'berdarah','Pegang kepala, lutut bertalu-talu.',2),
('muay_03','muay_thai','Tendangan Betis','serangan',5,15,1.2,2,'kelajuan_turun','Tendangan betis memperlahankan lawan.',3),
('aikido_01','aikido','Tangkis Sungai','pertahanan',1,10,0,2,'tangkis','Tangkis mengalih serangan lawan.',1),
('aikido_02','aikido','Campak Bahu','khas',1,20,1.2,3,'tenaga_pinjaman','Campak lawan guna tenaga dia sendiri.',2),
('aikido_03','aikido','Kuncian Pergelangan','khas',5,20,1.1,3,'lumpuh','Kuncian pergelangan melemahkan serangan lawan.',3),
('wing_01','wing_chun','Tumbukan Rantaian','serangan',1,15,1.2,0,'combo','Tumbukan bertalu membina combo.',1),
('wing_02','wing_chun','Tangan Melekat','pertahanan',1,10,0,2,'combo_kekal','Tangan melekat membaca gerakan lawan.',2),
('wing_03','wing_chun','Tapak Jantung','serangan',5,25,1.5,3,'combo_pecah','Tapak padu melepaskan kuasa combo.',3),
('shaolin_01','shaolin','Tapak Loceng','serangan',1,15,1.3,1,'tolak','Tapak berbunyi seperti loceng kuil.',1),
('shaolin_02','shaolin','Pernafasan Dalam','aura',1,15,0,4,'pulih_hp','Nafas dalam memulihkan HP.',2),
('shaolin_03','shaolin','Tongkat Pusing Kuil','serangan',5,20,1.4,2,null,'Tongkat panjang berpusing melindungi badan.',3),
('mma_01','mma','Takedown Sangkar','khas',1,20,1.2,3,'ground','Jatuhkan lawan ke lantai sangkar.',1),
('mma_02','mma','Ground and Pound','serangan',1,15,1.4,1,'ground_damage','Tumbukan bertalu di lantai.',2),
('mma_03','mma','Kuncian Leher','khas',5,25,1.3,4,'lumpuh','Kuncian leher memaksa lawan menyerah.',3)
on conflict (id) do nothing;

-- ---------- LANGKAH 3: PROFILES DAN CHARACTERS ----------
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username text not null unique,
  display_name text,
  role text not null default 'pemain' check (role in ('pemain','admin')),
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.characters (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  name text not null unique,
  martial_art_id text not null references public.martial_arts(id),
  level int not null default 1 check (level >= 1 and level <= 80),
  exp int not null default 0 check (exp >= 0),
  rank text not null default 'Pelatih',
  gold int not null default 100 check (gold >= 0),
  aura_stone int not null default 0 check (aura_stone >= 0),
  mission_energy int not null default 50 check (mission_energy >= 0),
  max_mission_energy int not null default 50,
  training_points int not null default 0 check (training_points >= 0),
  wins int not null default 0,
  losses int not null default 0,
  created_at timestamptz not null default now(),
  last_active_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.characters enable row level security;

drop policy if exists "Pemain baca profil sendiri" on public.profiles;
create policy "Pemain baca profil sendiri"
on public.profiles for select using (id = auth.uid());

drop policy if exists "Watak boleh dibaca semua" on public.characters;
create policy "Watak boleh dibaca semua"
on public.characters for select using (true);

-- ---------- LANGKAH 4: CHARACTER TECHNIQUES ----------
create table if not exists public.character_techniques (
  character_id uuid not null references public.characters(id) on delete cascade,
  technique_id text not null references public.techniques(id),
  level int not null default 1 check (level >= 1 and level <= 10),
  is_equipped boolean not null default false,
  slot_no int check (slot_no >= 1 and slot_no <= 4),
  obtained_at timestamptz not null default now(),
  primary key (character_id, technique_id)
);

create unique index if not exists one_technique_per_slot
on public.character_techniques (character_id, slot_no)
where is_equipped = true and slot_no is not null;

alter table public.character_techniques enable row level security;
drop policy if exists "Pemain baca teknik watak sendiri" on public.character_techniques;
create policy "Pemain baca teknik watak sendiri"
on public.character_techniques for select
using (exists (select 1 from public.characters c
               where c.id = character_id and c.user_id = auth.uid()));

-- ---------- LANGKAH 5: GEAR SETS, ITEMS, CHARACTER ITEMS ----------
create table if not exists public.gear_sets (
  id text primary key,
  martial_art_id text references public.martial_arts(id),
  name text not null,
  bonus_2 text not null,
  bonus_4 text not null,
  created_at timestamptz not null default now()
);

create table if not exists public.items (
  id text primary key,
  name text not null,
  slot text not null check (slot in
    ('uniform','sarung_tangan','pelindung_kaki','senjata','tali_pinggang','back_item','ubat','bahan')),
  rarity text not null default 'biasa'
    check (rarity in ('biasa','mahir','sakti','legenda','aura_agung')),
  martial_art_id text references public.martial_arts(id),
  gear_set_id text references public.gear_sets(id),
  required_level int not null default 1,
  bonus_damage int not null default 0,
  bonus_defense int not null default 0,
  bonus_speed int not null default 0,
  bonus_hp int not null default 0,
  bonus_crit int not null default 0,
  price_gold int not null default 0,
  description text not null,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.character_items (
  id uuid primary key default gen_random_uuid(),
  character_id uuid not null references public.characters(id) on delete cascade,
  item_id text not null references public.items(id),
  quantity int not null default 1 check (quantity > 0),
  upgrade_level int not null default 0 check (upgrade_level >= 0 and upgrade_level <= 10),
  is_equipped boolean not null default false,
  obtained_at timestamptz not null default now()
);

alter table public.gear_sets enable row level security;
alter table public.items enable row level security;
alter table public.character_items enable row level security;

drop policy if exists "Set gear boleh dibaca semua" on public.gear_sets;
create policy "Set gear boleh dibaca semua" on public.gear_sets for select using (true);
drop policy if exists "Item boleh dibaca semua" on public.items;
create policy "Item boleh dibaca semua" on public.items for select using (true);
drop policy if exists "Pemain baca item watak sendiri" on public.character_items;
create policy "Pemain baca item watak sendiri"
on public.character_items for select
using (exists (select 1 from public.characters c
               where c.id = character_id and c.user_id = auth.uid()));

insert into public.gear_sets (id, martial_art_id, name, bonus_2, bonus_4) values
('set_bayang_rimba','silat','Set Bayang Rimba','Mengelak naik','Crit automatik lepas berjaya mengelak'),
('set_kaki_langit','taekwondo','Set Kaki Langit','Crit naik','Tendangan pertama dijamin crit'),
('set_gunung_besi','karate','Set Gunung Besi','Pertahanan naik','Kiai maksimum naik ke 7 lapisan'),
('set_lapan_senjata','muay_thai','Set Lapan Senjata','Peluang Berdarah naik','Lapisan Berdarah maksimum naik ke 4'),
('set_sungai_perak','aikido','Set Sungai Perak','Tangkis naik','Tenaga Pinjaman maksimum naik ke 4 lapisan'),
('set_ribut_emas','wing_chun','Set Ribut Emas','Kelajuan naik','Combo maksimum naik ke 25'),
('set_loceng_kuil','shaolin','Set Loceng Kuil','HP naik','Pernafasan Dalam pulih dua kali ganda'),
('set_sangkar_besi','mma','Set Sangkar Besi','Peluang takedown naik','Damage Ground naik tinggi')
on conflict (id) do nothing;

insert into public.items
(id, name, slot, rarity, martial_art_id, gear_set_id, required_level,
 bonus_damage, bonus_defense, bonus_speed, bonus_hp, bonus_crit, price_gold, description)
values
('uniform_silat','Baju Silat Hitam','uniform','biasa','silat','set_bayang_rimba',1,0,5,2,20,0,0,'Baju silat hitam dengan kain samping.'),
('uniform_tkd','Dobok Putih','uniform','biasa','taekwondo','set_kaki_langit',1,0,4,3,15,1,0,'Dobok putih bersih tali pinggang pelatih.'),
('uniform_karate','Gi Putih Lusuh','uniform','biasa','karate','set_gunung_besi',1,0,7,0,30,0,0,'Gi tebal yang dah lalui ribuan latihan.'),
('uniform_muay','Seluar Muay Thai','uniform','biasa','muay_thai','set_lapan_senjata',1,2,4,2,20,0,0,'Seluar pendek gelanggang dengan mongkol.'),
('uniform_aikido','Gi dan Hakama','uniform','biasa','aikido','set_sungai_perak',1,0,6,2,20,0,0,'Gi putih dan hakama hitam lebar.'),
('uniform_wing','Baju Kung Fu Hitam','uniform','biasa','wing_chun','set_ribut_emas',1,1,4,3,15,1,0,'Baju kancing Cina, lengan bebas bergerak.'),
('uniform_shaolin','Jubah Rahib Kelabu','uniform','biasa','shaolin','set_loceng_kuil',1,0,6,1,35,0,0,'Jubah rahib dengan manik tasbih besar.'),
('uniform_mma','Seluar Sangkar','uniform','biasa','mma','set_sangkar_besi',1,2,4,2,25,0,0,'Seluar pendek sangkar besi.'),
('senjata_keris_latihan','Keris Latihan','senjata','biasa','silat','set_bayang_rimba',1,5,0,1,0,3,0,'Keris tumpul untuk latihan gelanggang.'),
('senjata_pelindung_kaki_tkd','Pelindung Kaki Gelanggang','senjata','biasa','taekwondo','set_kaki_langit',1,6,0,1,0,2,0,'Pelindung kaki khas tendangan tinggi.'),
('senjata_balutan_karate','Balutan Tangan Keras','senjata','biasa','karate','set_gunung_besi',1,6,2,0,0,0,0,'Balutan tangan untuk tumbukan padu.'),
('senjata_balutan_siku','Balutan Siku','senjata','biasa','muay_thai','set_lapan_senjata',1,6,1,0,0,1,0,'Balutan siku untuk serangan rapat.'),
('senjata_bokken','Bokken Kayu','senjata','biasa','aikido','set_sungai_perak',1,3,3,1,0,0,0,'Pedang kayu untuk latihan tangkis dan campak.'),
('senjata_pisau_rama','Pisau Rama-Rama Latihan','senjata','biasa','wing_chun','set_ribut_emas',1,5,0,2,0,3,0,'Pisau berkembar tumpul, laju dan tepat.'),
('senjata_tongkat_shaolin','Tongkat Panjang Kuil','senjata','biasa','shaolin','set_loceng_kuil',1,5,3,0,10,0,0,'Tongkat panjang rahib Shaolin.'),
('senjata_sarung_grappling','Sarung Tangan Grappling','senjata','biasa','mma','set_sangkar_besi',1,5,1,1,0,1,0,'Sarung tangan terbuka jari untuk kuncian.'),
('sarung_tangan_pelatih','Sarung Tangan Pelatih','sarung_tangan','biasa',null,null,1,3,1,0,0,0,50,'Sarung tangan asas semua aliran.'),
('kasut_gelanggang','Kasut Gelanggang','pelindung_kaki','biasa',null,null,1,2,1,2,0,0,50,'Kasut ringan untuk pergerakan pantas.'),
('tali_pinggang_pelatih','Tali Pinggang Pelatih','tali_pinggang','biasa',null,null,1,0,1,0,10,0,0,'Tanda pangkat Pelatih Kota Gelanggang.'),
('ubat_hp_kecil','Ubat HP Kecil','ubat','biasa',null,null,1,0,0,0,0,0,30,'Pulihkan HP dalam perlawanan misi.'),
('tonik_tenaga','Tonik Tenaga','ubat','biasa',null,null,1,0,0,0,0,0,30,'Pulihkan tenaga untuk teknik.'),
('batu_aura','Batu Aura','bahan','mahir',null,null,1,0,0,0,0,0,0,'Bahan naik taraf gear.')
on conflict (id) do nothing;

-- ---------- LANGKAH 6: ZONES, NPC, MISSIONS, RANK EXAMS ----------
create table if not exists public.zones (
  id text primary key, name text not null,
  min_level int not null, max_level int not null,
  description text not null, sort_order int not null,
  is_open boolean not null default false
);
create table if not exists public.npc_enemies (
  id text primary key, zone_id text references public.zones(id),
  name text not null, level int not null default 1,
  max_hp int not null, damage int not null, defense int not null, speed int not null,
  dodge int not null default 5, crit int not null default 5,
  exp_reward int not null default 10, gold_reward int not null default 5,
  is_boss boolean not null default false, description text not null
);
create table if not exists public.missions (
  id text primary key, zone_id text not null references public.zones(id),
  enemy_id text references public.npc_enemies(id),
  name text not null,
  mission_type text not null default 'cerita' check (mission_type in ('cerita','harian','mingguan')),
  required_level int not null default 1, energy_cost int not null default 5,
  exp_reward int not null default 20, gold_reward int not null default 10,
  description text not null, sort_order int not null,
  is_active boolean not null default true
);
create table if not exists public.character_missions (
  character_id uuid not null references public.characters(id) on delete cascade,
  mission_id text not null references public.missions(id),
  times_completed int not null default 0,
  first_completed_at timestamptz, last_completed_at timestamptz,
  primary key (character_id, mission_id)
);
create table if not exists public.rank_exams (
  id text primary key,
  martial_art_id text not null references public.martial_arts(id),
  from_rank text not null, to_rank text not null,
  required_level int not null, name text not null, description text not null
);

alter table public.zones enable row level security;
alter table public.npc_enemies enable row level security;
alter table public.missions enable row level security;
alter table public.character_missions enable row level security;
alter table public.rank_exams enable row level security;

drop policy if exists "Zon boleh dibaca semua" on public.zones;
create policy "Zon boleh dibaca semua" on public.zones for select using (true);
drop policy if exists "Musuh boleh dibaca semua" on public.npc_enemies;
create policy "Musuh boleh dibaca semua" on public.npc_enemies for select using (true);
drop policy if exists "Misi boleh dibaca semua" on public.missions;
create policy "Misi boleh dibaca semua" on public.missions for select using (true);
drop policy if exists "Ujian boleh dibaca semua" on public.rank_exams;
create policy "Ujian boleh dibaca semua" on public.rank_exams for select using (true);
drop policy if exists "Pemain baca misi watak sendiri" on public.character_missions;
create policy "Pemain baca misi watak sendiri"
on public.character_missions for select
using (exists (select 1 from public.characters c
               where c.id = character_id and c.user_id = auth.uid()));

insert into public.zones (id, name, min_level, max_level, description, sort_order, is_open) values
('kampung_latihan','Kampung Latihan',1,10,'Kampung aman tempat fighter baru bermula.',1,true),
('pelabuhan_besi','Pelabuhan Besi',11,20,'Pelabuhan kontena dan geng sangkar haram.',2,false),
('rimba_sakti','Rimba Sakti',21,30,'Hutan tebal haiwan aura dan perangkap lama.',3,false),
('gunung_kuil','Gunung Kuil Purba',31,40,'Tangga batu dan kuil rahib di puncak gunung.',4,false),
('bandar_neon','Bandar Neon',41,50,'Bandar moden dan gym bawah tanah.',5,false),
('padang_pasir_kuno','Padang Pasir Kuil Kuno',51,60,'Runtuhan purba penjaga serpihan kristal.',6,false),
('pulau_bayang','Pulau Bayang Hitam',61,80,'Markas Organisasi Bayang Hitam.',7,false)
on conflict (id) do nothing;

insert into public.npc_enemies
(id, zone_id, name, level, max_hp, damage, defense, speed, dodge, crit, exp_reward, gold_reward, is_boss, description)
values
('pelatih_samseng','kampung_latihan','Pelatih Samseng',1,80,8,3,5,5,5,15,8,false,'Pelatih baru yang suka buli orang lebih lemah.'),
('kaki_pukul_kampung','kampung_latihan','Kaki Pukul Kampung',3,120,12,5,6,5,8,30,15,false,'Orang kanan ketua samseng, penumbuk dia berat.'),
('penendang_jalanan','kampung_latihan','Penendang Jalanan',5,150,15,6,9,10,12,50,25,false,'Belajar tendangan dari video, berlagak macam juara.'),
('pengawal_gelanggang','kampung_latihan','Pengawal Gelanggang Haram',8,220,20,10,7,8,10,90,45,false,'Pengawal gelanggang haram di hujung kampung.'),
('ketua_samseng','kampung_latihan','Ketua Samseng Kampung',10,350,26,12,8,8,15,200,120,true,'Boss pertama. Lelaki besar yang buli pelatih baru Kota Gelanggang.')
on conflict (id) do nothing;

insert into public.missions
(id, zone_id, enemy_id, name, mission_type, required_level, energy_cost, exp_reward, gold_reward, description, sort_order)
values
('misi_01','kampung_latihan','pelatih_samseng','Langkah Pertama','cerita',1,5,20,10,'Kalahkan pelatih samseng yang mengganggu pintu Kota Gelanggang.',1),
('misi_02','kampung_latihan','kaki_pukul_kampung','Orang Kanan Ketua','cerita',3,5,40,20,'Kaki pukul kampung mula cari pasal dengan pelatih baru.',2),
('misi_03','kampung_latihan','penendang_jalanan','Tendangan Berlagak','cerita',5,5,65,35,'Penendang jalanan cabar sesiapa yang lalu di pasar kampung.',3),
('misi_04','kampung_latihan','pengawal_gelanggang','Pintu Gelanggang Haram','cerita',8,8,110,60,'Tembusi pengawal gelanggang haram di hujung kampung.',4),
('misi_05','kampung_latihan','ketua_samseng','Bangkitnya Aura','cerita',10,10,250,150,'Lawan Ketua Samseng Kampung. Aura kau akan bangkit dalam perlawanan ini.',5)
on conflict (id) do nothing;

insert into public.rank_exams (id, martial_art_id, from_rank, to_rank, required_level, name, description) values
('ujian_silat_1','silat','Pelatih','Anak Gelanggang',10,'Ujian Bayang','Bertahan 10 pusingan tanpa kena pukul bersih lebih 3 kali.'),
('ujian_tkd_1','taekwondo','Pelatih','Anak Gelanggang',10,'Ujian Papan Aura','Pecahkan 5 papan aura dengan serangan crit dalam 5 pusingan.'),
('ujian_karate_1','karate','Pelatih','Anak Gelanggang',10,'Ujian Gunung','Tahan 8 pusingan, kemudian satu pukulan jatuhkan batu aura.'),
('ujian_muay_1','muay_thai','Pelatih','Anak Gelanggang',10,'Ujian Luka','Menang dengan kesan Berdarah, bukan pukulan terakhir.'),
('ujian_aikido_1','aikido','Pelatih','Anak Gelanggang',10,'Ujian Sungai','Jatuhkan 3 pelatih tanpa guna teknik serangan.'),
('ujian_wing_1','wing_chun','Pelatih','Anak Gelanggang',10,'Ujian Rantaian','Capai Combo 20 tanpa rantaian putus.'),
('ujian_shaolin_1','shaolin','Pelatih','Anak Gelanggang',10,'Ujian Nafas','Bertahan 15 pusingan dan akhiri dengan HP lebih tinggi dari mula.'),
('ujian_mma_1','mma','Pelatih','Anak Gelanggang',10,'Ujian Sangkar','Lawan 3 pelatih aliran berbeza berturut-turut tanpa pulih HP.')
on conflict (id) do nothing;

-- ---------- LANGKAH 7: BATTLES, LOGS, PVP ----------
create table if not exists public.battles (
  id uuid primary key default gen_random_uuid(),
  battle_type text not null check (battle_type in ('misi','pvp','boss','boss_dojo','ujian','latihan')),
  attacker_character_id uuid not null references public.characters(id) on delete cascade,
  defender_character_id uuid references public.characters(id) on delete set null,
  enemy_id text references public.npc_enemies(id),
  mission_id text references public.missions(id),
  status text not null default 'berlangsung' check (status in ('berlangsung','selesai','batal')),
  winner_character_id uuid references public.characters(id) on delete set null,
  attacker_won boolean,
  total_rounds int not null default 0,
  exp_reward int not null default 0,
  gold_reward int not null default 0,
  started_at timestamptz not null default now(),
  finished_at timestamptz
);
create table if not exists public.battle_logs (
  id bigint generated always as identity primary key,
  battle_id uuid not null references public.battles(id) on delete cascade,
  round_no int not null,
  actor text not null check (actor in ('pemain','musuh','rakan','sistem')),
  action_name text not null,
  damage int not null default 0,
  is_crit boolean not null default false,
  is_dodge boolean not null default false,
  effect_applied text,
  player_hp_after int, enemy_hp_after int,
  log_text text not null,
  created_at timestamptz not null default now()
);
create table if not exists public.pvp_rankings (
  character_id uuid primary key references public.characters(id) on delete cascade,
  season int not null default 1,
  points int not null default 1000,
  wins int not null default 0, losses int not null default 0,
  win_streak int not null default 0,
  updated_at timestamptz not null default now()
);

alter table public.battles enable row level security;
alter table public.battle_logs enable row level security;
alter table public.pvp_rankings enable row level security;

drop policy if exists "Pemain baca perlawanan sendiri" on public.battles;
create policy "Pemain baca perlawanan sendiri"
on public.battles for select
using (exists (select 1 from public.characters c
               where c.id in (attacker_character_id, defender_character_id)
               and c.user_id = auth.uid()));
drop policy if exists "Pemain baca log perlawanan sendiri" on public.battle_logs;
create policy "Pemain baca log perlawanan sendiri"
on public.battle_logs for select
using (exists (
  select 1 from public.battles b
  join public.characters c on c.id in (b.attacker_character_id, b.defender_character_id)
  where b.id = battle_id and c.user_id = auth.uid()
));
drop policy if exists "Ranking boleh dibaca semua" on public.pvp_rankings;
create policy "Ranking boleh dibaca semua" on public.pvp_rankings for select using (true);

-- ---------- LANGKAH 8: COMPANIONS DAN CHALLENGE BOSSES ----------
create table if not exists public.companions (
  id text primary key,
  martial_art_id text references public.martial_arts(id),
  name text not null, species text not null, aura_color text not null,
  buff_type text not null, buff_description text not null,
  base_damage int not null default 5,
  rarity text not null default 'biasa' check (rarity in ('biasa','mahir','sakti','legenda','aura_agung')),
  description text not null
);
create table if not exists public.character_companions (
  id uuid primary key default gen_random_uuid(),
  character_id uuid not null references public.characters(id) on delete cascade,
  companion_id text not null references public.companions(id),
  level int not null default 1 check (level >= 1 and level <= 80),
  exp int not null default 0,
  stage text not null default 'anak' check (stage in ('anak','dewasa','aura_agung')),
  loyalty int not null default 0 check (loyalty >= 0 and loyalty <= 100),
  is_active boolean not null default false,
  is_starter boolean not null default false,
  obtained_at timestamptz not null default now()
);
create unique index if not exists one_active_companion
on public.character_companions (character_id) where is_active = true;

create table if not exists public.challenge_bosses (
  id text primary key, name text not null,
  tier text not null check (tier in ('pemula','mahir','sakti','legenda')),
  min_level int not null default 10,
  max_hp int not null, damage int not null, defense int not null, speed int not null,
  weak_martial_art_id text references public.martial_arts(id),
  daily_limit int not null default 3,
  description text not null, is_open boolean not null default false
);
create table if not exists public.character_boss_records (
  character_id uuid not null references public.characters(id) on delete cascade,
  boss_id text not null references public.challenge_bosses(id),
  attempts int not null default 0, wins int not null default 0,
  technique_shards int not null default 0,
  last_attempt_date date, attempts_today int not null default 0,
  primary key (character_id, boss_id)
);

alter table public.companions enable row level security;
alter table public.character_companions enable row level security;
alter table public.challenge_bosses enable row level security;
alter table public.character_boss_records enable row level security;

drop policy if exists "Rakan boleh dibaca semua" on public.companions;
create policy "Rakan boleh dibaca semua" on public.companions for select using (true);
drop policy if exists "Boss boleh dibaca semua" on public.challenge_bosses;
create policy "Boss boleh dibaca semua" on public.challenge_bosses for select using (true);
drop policy if exists "Pemain baca rakan sendiri" on public.character_companions;
create policy "Pemain baca rakan sendiri"
on public.character_companions for select
using (exists (select 1 from public.characters c
               where c.id = character_id and c.user_id = auth.uid()));
drop policy if exists "Pemain baca rekod boss sendiri" on public.character_boss_records;
create policy "Pemain baca rekod boss sendiri"
on public.character_boss_records for select
using (exists (select 1 from public.characters c
               where c.id = character_id and c.user_id = auth.uid()));

insert into public.companions
(id, martial_art_id, name, species, aura_color, buff_type, buff_description, base_damage, description)
values
('harimau_rimba','silat','Harimau Rimba','Harimau','Hijau Zamrud','crit_lepas_elak','Crit naik lepas pemain berjaya mengelak.',8,'Anak harimau rimba yang senyap dan pantas.'),
('helang_langit','taekwondo','Helang Langit','Helang','Biru Langit','kelajuan_crit','Kelajuan dan crit pusingan pertama naik.',7,'Anak helang yang menyerang dari langit.'),
('beruang_gunung','karate','Beruang Gunung','Beruang','Merah','pertahanan_hp_rendah','Pertahanan naik bila HP pemain rendah.',9,'Anak beruang gunung yang keras kepala.'),
('gajah_perang','muay_thai','Gajah Perang','Gajah','Jingga Bara','peluang_berdarah','Peluang kesan Berdarah naik.',9,'Anak gajah perang gelanggang lama.'),
('bangau_sungai','aikido','Bangau Sungai','Bangau','Putih Perak','tangkis_elak','Tangkis dan mengelak naik.',5,'Anak bangau sungai yang tenang dan tepat.'),
('ular_emas','wing_chun','Ular Emas','Ular','Kuning Emas','combo_kekal','Combo tak reset bila kena serangan kecil.',6,'Anak ular emas yang bergerak tanpa henti.'),
('kura_besi','shaolin','Kura-Kura Besi','Kura-Kura','Ungu','hp_pulih','HP maksimum dan pemulihan naik.',5,'Anak kura-kura besi kuil purba.'),
('serigala_sangkar','mma','Serigala Sangkar','Serigala','Hitam Merah','damage_ground','Damage Ground dan peluang takedown naik.',8,'Anak serigala sangkar yang ganas dan setia.')
on conflict (id) do nothing;

insert into public.challenge_bosses
(id, name, tier, min_level, max_hp, damage, defense, speed, weak_martial_art_id, daily_limit, description, is_open)
values
('harimau_aura_rimba','Harimau Aura Rimba','pemula',10,600,30,12,14,'aikido',3,'Harimau aura yang terjahannya senang dicampak Aikido.',false),
('rahib_besi_sesat','Rahib Besi Sesat','pemula',15,900,28,25,6,'muay_thai',3,'Pertahanan besi, tapi luka berdarah tembus badan dia.',false),
('juara_sangkar','Juara Sangkar Bawah Tanah','mahir',25,1400,45,20,11,'silat',3,'Raja takedown bawah tanah, susah tangkap bayang Silat.',false),
('ratu_seribu_tangan','Ratu Seribu Tangan','mahir',35,1600,42,18,15,'karate',3,'Combo tanpa henti, badan besi Karate ialah jawapan dia.',false)
on conflict (id) do nothing;

-- ---------- LANGKAH 9: DOJO ----------
create table if not exists public.dojos (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  leader_character_id uuid not null references public.characters(id),
  emblem text not null default 'api',
  aura_color text not null default '#EF4444',
  level int not null default 1 check (level >= 1),
  max_members int not null default 30 check (max_members >= 1 and max_members <= 50),
  treasury_gold int not null default 0 check (treasury_gold >= 0),
  treasury_aura_stone int not null default 0 check (treasury_aura_stone >= 0),
  announcement text,
  created_at timestamptz not null default now()
);
create table if not exists public.dojo_members (
  character_id uuid primary key references public.characters(id) on delete cascade,
  dojo_id uuid not null references public.dojos(id) on delete cascade,
  role text not null default 'ahli'
    check (role in ('ketua','panglima','bendahara','penghulu','utusan','ahli')),
  contribution_points int not null default 0,
  contribution_gold int not null default 0,
  boss_damage_total bigint not null default 0,
  joined_at timestamptz not null default now(),
  last_active_at timestamptz not null default now()
);
create table if not exists public.dojo_buildings (
  dojo_id uuid not null references public.dojos(id) on delete cascade,
  building_type text not null
    check (building_type in ('dewan_latihan','gelanggang_dalam','bilik_rawatan','kuil_aura','kedai_dojo','menara_bendera')),
  level int not null default 0 check (level >= 0 and level <= 10),
  primary key (dojo_id, building_type)
);
create table if not exists public.dojo_wars (
  id uuid primary key default gen_random_uuid(),
  season int not null default 1, week_no int not null,
  dojo_a_id uuid not null references public.dojos(id) on delete cascade,
  dojo_b_id uuid not null references public.dojos(id) on delete cascade,
  points_a int not null default 0, points_b int not null default 0,
  winner_dojo_id uuid references public.dojos(id) on delete set null,
  status text not null default 'akan_datang'
    check (status in ('akan_datang','berlangsung','selesai')),
  started_at timestamptz, finished_at timestamptz,
  check (dojo_a_id <> dojo_b_id)
);
create table if not exists public.dojo_boss_records (
  id uuid primary key default gen_random_uuid(),
  dojo_id uuid not null references public.dojos(id) on delete cascade,
  character_id uuid not null references public.characters(id) on delete cascade,
  week_key text not null, boss_name text not null,
  damage_done bigint not null default 0,
  attempts int not null default 0,
  updated_at timestamptz not null default now(),
  unique (dojo_id, character_id, week_key)
);

alter table public.dojos enable row level security;
alter table public.dojo_members enable row level security;
alter table public.dojo_buildings enable row level security;
alter table public.dojo_wars enable row level security;
alter table public.dojo_boss_records enable row level security;

drop policy if exists "Dojo boleh dibaca semua" on public.dojos;
create policy "Dojo boleh dibaca semua" on public.dojos for select using (true);
drop policy if exists "Ahli dojo boleh dibaca semua" on public.dojo_members;
create policy "Ahli dojo boleh dibaca semua" on public.dojo_members for select using (true);
drop policy if exists "Bangunan dojo boleh dibaca semua" on public.dojo_buildings;
create policy "Bangunan dojo boleh dibaca semua" on public.dojo_buildings for select using (true);
drop policy if exists "Perang dojo boleh dibaca semua" on public.dojo_wars;
create policy "Perang dojo boleh dibaca semua" on public.dojo_wars for select using (true);
drop policy if exists "Rekod boss dojo boleh dibaca semua" on public.dojo_boss_records;
create policy "Rekod boss dojo boleh dibaca semua" on public.dojo_boss_records for select using (true);

-- ---------- LANGKAH 10: SISTEM ----------
create table if not exists public.audit_logs (
  id bigint generated always as identity primary key,
  actor_user_id uuid,
  character_id uuid references public.characters(id) on delete set null,
  action text not null,
  detail jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
create table if not exists public.daily_rewards (
  character_id uuid primary key references public.characters(id) on delete cascade,
  last_claim_date date,
  streak_days int not null default 0 check (streak_days >= 0),
  total_claims int not null default 0 check (total_claims >= 0),
  updated_at timestamptz not null default now()
);
create table if not exists public.announcements (
  id bigint generated always as identity primary key,
  title text not null, body text not null,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

alter table public.audit_logs enable row level security;
alter table public.daily_rewards enable row level security;
alter table public.announcements enable row level security;

drop policy if exists "Pemain baca ganjaran sendiri" on public.daily_rewards;
create policy "Pemain baca ganjaran sendiri"
on public.daily_rewards for select
using (exists (select 1 from public.characters c
               where c.id = character_id and c.user_id = auth.uid()));
drop policy if exists "Pengumuman boleh dibaca semua" on public.announcements;
create policy "Pengumuman boleh dibaca semua"
on public.announcements for select using (is_active = true);

insert into public.announcements (title, body)
select 'Selamat Datang ke Kota Gelanggang',
       'Semua Aliran. Satu Gelanggang. Aura Terakhir Yang Berdiri.'
where not exists (
  select 1 from public.announcements
  where title = 'Selamat Datang ke Kota Gelanggang'
);

-- ---------- SEMAKAN AKHIR ----------
select table_name
from information_schema.tables
where table_schema = 'public'
order by table_name;
-- Sepatutnya: 28 jadual
