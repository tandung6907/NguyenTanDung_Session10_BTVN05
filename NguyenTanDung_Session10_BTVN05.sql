use homework_ss10;

-- 1. khoi tao cau truc bang
-- chi nhanh mien bac
create table records_north (
    record_id    int primary key,
    patient_name varchar(100),
    diagnosis    text,
    record_date  date
);

-- chi nhanh mien nam
create table records_south (
    record_id    int primary key,
    patient_name varchar(100),
    diagnosis    text,
    record_date  date
);

-- 2. chen du lieu mau
-- chu y: co truong hop trung ma id de kiem tra xu ly xung dot
insert into records_north values
(1, 'nguyen van a', 'flu',        '2026-04-28'),
(2, 'tran thi b',  'diabetes',   '2026-04-20'),
(3, 'le van c',    'hypertension','2026-04-15'),
(4, 'pham thi d',  'cold',        '2026-04-10');

insert into records_south values
(1, 'le thi b',    'cold',        '2026-04-28'),  -- trung record_id = 1 voi bac
(5, 'hoang van e', 'asthma',      '2026-04-22'),
(6, 'do thi f',    'dengue',      '2026-04-18'),
(7, 'bui van g',   'anemia',      '2026-04-05');

-- 3. xay dung view tong hop: national_record_view
-- dung union all de giu nguyen toan bo ban ghi tu ca hai bang
-- (ke ca truong hop trung record_id giua hai chi nhanh).
-- them cot branch_name de phan biet nguon du lieu.
create view national_record_view as
    select
        record_id,
        patient_name,
        diagnosis,
        record_date,
        'north' as branch_name
    from records_north

    union all

    select
        record_id,
        patient_name,
        diagnosis,
        record_date,
        'south' as branch_name
    from records_south;

-- 4. truy van kiem thu view
-- xem toan bo benh an tu ca hai chi nhanh
select * from national_record_view order by record_date desc;

-- loc theo chi nhanh mien bac
select *
from national_record_view
where branch_name = 'north';

-- loc theo chi nhanh mien nam
select *
from national_record_view
where branch_name = 'south';

-- tim kiem benh nhan theo ten
select *
from national_record_view
where patient_name like '%nguyen%';

-- 5. xu ly xung dot: kiem tra truong hop trung ma record_id
-- tim tat ca record_id xuat hien o ca hai chi nhanh
select
    n.record_id,
    n.patient_name  as patient_north,
    s.patient_name  as patient_south,
    n.record_date   as date_north,
    s.record_date   as date_south
from records_north n
inner join records_south s on n.record_id = s.record_id;

-- phan tich:
-- view dung union all nen du lieu khong bi mat (khac voi union bo trung).
-- truong hop record_id = 1: ca hai chi nhanh deu co ban ghi nay nhung
-- la hai benh nhan khac nhau ("nguyen van a" va "le thi b").
-- view hien thi ca hai dong, phan biet qua cot branch_name.
-- => khong mat du lieu, nhung nguoi dung can lua y khi loc theo record_id
--    vi mot record_id co the tra ve 2 ket qua tu 2 chi nhanh khac nhau.

-- vi du: truy van record_id = 1 tra ve 2 dong
select *
from national_record_view
where record_id = 1;

-- 6. thong ke tong hop
-- dem so luong benh nhan theo tung chi nhanh
select
    branch_name,
    count(*) as tong_benh_nhan
from national_record_view
group by branch_name;

-- benh pho bien nhat theo tung chi nhanh
select
    branch_name,
    diagnosis,
    count(*) as so_ca
from national_record_view
group by branch_name, diagnosis
order by branch_name, so_ca desc;

-- danh sach benh nhan kham trong 30 ngay gan nhat (ca hai chi nhanh)
select *
from national_record_view
where record_date >= date_sub(curdate(), interval 30 day)
order by record_date desc;