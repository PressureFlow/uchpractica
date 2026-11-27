CREATE TABLE Clients (
	client_id int identity(1,1) primary key,
	last_name nvarchar(50) not null,
	first_name nvarchar(50) not null,
	middle_name nvarchar(50),
	phone nvarchar(20) not null,
	email nvarchar(100),
	site_address nvarchar(250) not null
);

CREATE TABLE Designers (
	designer_id int identity(1,1) primary key,
	last_name nvarchar(50) not null,
	first_name nvarchar(50) not null,
	middle_name nvarchar(50),
	phone nvarchar(20) not null,
	work_cost DECIMAL(10,2) NOT NULL 
		CHECK (work_cost >= 0)
);
CREATE TABLE Complexity (
	complexity_id int identity(1,1) primary key,
	complexity_name nvarchar(100) not null,
	description nvarchar(250)
);

create table Landscape_Styles (
	style_id int identity(1,1) primary key,
	style_name nvarchar(100) not null,
	description nvarchar(500),
	complexity_id int not null,
	development_time int not null
		check (development_time > 0)
	constraint FK_LandscapeStyles_Complexity
		foreign key (complexity_id) references Complexity(complexity_id)
);

CREATE TABLE Seasonality (
	seasonality_id int identity(1,1) primary key,
	seasonality_name nvarchar(50) not null unique,
);

CREATE TABLE Plants (
	plant_id  int identity(1,1) primary key,
	plant_name nvarchar(100) not null,
	seasonality_id int not null,
	price_per_seedling decimal(10,2) not null
		check (price_per_seedling >= 10),
	stock_quantity int not null default 0
		check (stock_quantity >= 0),
	constraint FK_Plants_Seosonality
		foreign key (seasonality_id) references Seasonality(seasonality_id)
);

CREATE TABLE Order_Status (
	status_id int identity(1,1) primary key,
	status_name nvarchar(50) not null,
	description nvarchar(250),
);

create table Orders (
	order_id int identity(1,1) primary key,

	client_id int not null,
	designer_id int not null,
	style_id int not null,
	status_id int not null,

	order_date date not null,
	site_visit_date date not null,
	development_time date not null,

	order_cost decimal(12,2) not null
		check (order_cost >= 0),

	constraint FK_Orders_Clients
		foreign key (client_id) references Clients(client_id),

	constraint FK_Orders_Designers
		foreign key (designer_id) references Designers(designer_id),

	constraint FK_Orders_LandscapeStyles
		foreign key (style_id) references Landscape_Styles(style_id),

	constraint FK_Orders_Order_Statuses
		foreign key (status_id) references Order_Status(status_id),

	check (
		site_visit_date is null 
		or site_visit_date >= order_date
	),
	check (
		development_time is null 
		or development_time >= order_date
	),

);

create table Order_Items (
	item_id int identity(1,1) primary key,
	order_id int not null,
	plant_id int not null,

	quantity int not null
		check (quantity > 0),

	constraint FK_Orders_Items_Orders
		foreign key (order_id) references Orders(order_id),

	constraint FK_Orders_Items_Plants
		foreign key (plant_id) references Plants(plant_id),

	constraint FK_Orders_Items_Order_Plant
		unique (order_id, plant_id)

);