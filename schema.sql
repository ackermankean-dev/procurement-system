-- Run this whole file in Supabase > SQL Editor

create table if not exists purchase_requests (
  id uuid primary key default gen_random_uuid(),
  no text not null,
  date text,
  name text,
  amt numeric(14,2) default 0,
  snap jsonb,
  created_at timestamptz default now()
);
alter table purchase_requests enable row level security;
create policy "open access" on purchase_requests for all to anon, authenticated using (true) with check (true);

create table if not exists purchase_orders (
  id uuid primary key default gen_random_uuid(),
  no text not null,
  date text,
  name text,
  amt numeric(14,2) default 0,
  snap jsonb,
  created_at timestamptz default now()
);
alter table purchase_orders enable row level security;
create policy "open access" on purchase_orders for all to anon, authenticated using (true) with check (true);

create table if not exists disbursement_vouchers (
  id uuid primary key default gen_random_uuid(),
  no text not null,
  date text,
  name text,
  amt numeric(14,2) default 0,
  snap jsonb,
  created_at timestamptz default now(),
  ors text,
  uacs text,
  part text,
  chk text,
  chkd text
);
alter table disbursement_vouchers enable row level security;
create policy "open access" on disbursement_vouchers for all to anon, authenticated using (true) with check (true);

-- Sample transactions from instructor (Report of Checks Issued, June 2026)
insert into disbursement_vouchers (date, chk, chkd, no, ors, name, uacs, part, amt) values
('6/4/2026', '1001', '6/4/2026', '26-06-0765', '2026-06-0614', 'Jake Yacapin', '50207020-00', 'CA, Salary of Project Staff for May 16-31, 2026', 9900),
('6/4/2026', '1002', '6/4/2026', '26-06-0770', '2026-06-0615', 'Jake Yacapin', '50212990-00', 'CA, Salary of JO Staff for May 16-31, 2026', 16800),
('6/5/2026', '1003', '6/5/2026', '26-04-0592', '2026-04-0467', 'Jake Yacapin', '50206010-00', 'CA, Payroll for Student Prizes', 12800),
('6/5/2026', '1004', '6/5/2026', '26-06-0782', '2026-06-0644', 'Suarez Sister Metal Arts', '50203990-00', 'Pymt., PO#26-05-265A, Service Ring for Retirees', 91000),
('6/13/2026', '1005', '6/13/2026', '26-06-0778', '2026-06-0631', 'Jake Yacapin', '50207020-00', 'CA, Payment for Farm Tractor Operator for Soybean Project', 13500),
('6/13/2026', '1006', '6/13/2026', '26-06-0781', '2026-06-0623', 'Bora bora Resort', '50203990-00', 'Pymt., PO#26-03-102, Catering Services', 104400),
('6/13/2026', '1007', '6/13/2026', '26-06-0793', '2026-06-0652', 'Emcorrect, Inc.', '50207020-00', 'Pymt. PO#26-05-220, Refrigerator Inverter', 41200),
('6/13/2026', '1008', '6/13/2026', '26-06-0780', '2026-06-0622', 'U and I Catering Services', '50203990-00', 'Pymt., PO#26-05-263, Catering Services for TESDA Visit', 2000),
('6/13/2026', '1009', '6/13/2026', '26-06-0783', '2026-06-0624', 'U and I Catering Services', '50203990-00', 'Pymt., PO#26-03-107, Catering Services for 2026 Women''s Month', 4300),
('6/18/2026', '1010', '6/18/2026', '26-06-0816', '2026-06-0667', 'Jake Yacapin', '50207020-00', 'CA, Estrablishment of solar panel mounting structure', 27600),
('6/18/2026', '1011', '6/18/2026', '26-06-0801', '2026-06-0669', 'Landbank of the Philippines', '', 'Remitt., LBP Loan for June 2026', 1207200),
('6/18/2026', '1012', '6/18/2026', '26-06-0809', '2026-06-0641', 'PHIC', '', 'Remitt., Newly Hired Personnel for Dec. 2024 - Apr. 2026', 58500),
('6/18/2026', '1013', '6/18/2026', '26-06-0834', '2026-06-0675', 'SK Auto Parts Trading', '50213060-01', 'Pymt., PO#26-04-151, Engine Parts', 20100),
('6/18/2026', '1014', '6/18/2026', '26-06-0787', '2026-06-0606', 'U and I Catering Services', '50203990-00', 'Pymt., PO#26-03-106, Catering Services for 2026 Women''s Month', 42800),
('6/20/2026', '1015', '6/20/2026', '26-06-0864', '2026-06-0695', 'Jake Yacapin', '50207020-00', 'CA, Salary of Project Staff for June 1 - 15, 2026', 10600),
('6/20/2026', '1016', '6/20/2026', '26-06-0876', '2026-05-0604', 'Jake Yacapin', '50216010-00', 'CA, Labor and wagees of Student Assistant', 3900),
('6/20/2026', '1017', '6/20/2026', '26-06-0867', '2026-06-0700', 'Jake Yacapin', '50212990-00', 'CA, Salary of JO Staff for June 1 - 15, 2026', 5400),
('6/20/2026', '1018', '6/20/2026', '26-06-0838', '2026-06-0701', 'HDMF', '', 'Remitt., Premiums and Loan Payment of JO Staff for April 2026', 10700);
