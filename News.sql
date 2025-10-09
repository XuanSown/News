use ASM_Java3News
go

create table Categories (
	Id nvarchar(50) primary key,
	Name nvarchar(200) not null
);

create table Users (
	Id nvarchar(50) primary key,
	Password nvarchar(50) not null,
	Fullname nvarchar(100) not null,
	Birthday date null,
	Gender bit null,
	Mobile nvarchar(10) null, --SDT
	Email nvarchar(50) unique, 
	Role bit not null -- 1: Quan tri; 2: Phong vien
);

create table News (
	Id nvarchar(50) primary key,
	Title nvarchar(200) not null, -- Tieu de`
	Content nvarchar(max) not null, -- Noi dung
	Image nvarchar(500) null,
	PostedDate date not null, -- Ngay dang
	Author nvarchar(50) not null, -- Ma phong vien
	ViewCount int default 0, 
	CategoryId nvarchar(50) not null, -- Ma loai tin
	Home bit default 0, -- Trang nhat: 1 la` true

	FOREIGN KEY (Author) REFERENCES Users(Id),
    FOREIGN KEY (CategoryId) REFERENCES Categories(Id)
);

create table Newsletters (
	Email nvarchar(50) primary key,
	Enabled bit not null default 1 -- 1: con hieu luc; 0: huy?
);
