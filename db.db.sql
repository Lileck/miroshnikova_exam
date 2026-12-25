BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "categorys" (
	"CategoryID"	INTEGER NOT NULL UNIQUE,
	"Category"	TEXT,
	PRIMARY KEY("CategoryID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "compositions" (
	"CompositionID"	INTEGER NOT NULL UNIQUE,
	"Composition"	TEXT,
	"CompositionDetaitls"	TEXT,
	PRIMARY KEY("CompositionID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "orderdetails" (
	"OrderDetailID"	INTEGER NOT NULL UNIQUE,
	"Number"	INTEGER,
	"Data"	TEXT,
	"UserID"	TEXT,
	PRIMARY KEY("OrderDetailID" AUTOINCREMENT),
	FOREIGN KEY("UserID") REFERENCES "users"("UserID")
);
CREATE TABLE IF NOT EXISTS "orders" (
	"OrderID"	INTEGER NOT NULL UNIQUE,
	"OrderDetailID"	INTEGER,
	"CategoryID"	INTEGER,
	"TovarNameID"	INTEGER,
	"ProdactionID"	INTEGER,
	"SizeID"	INTEGER,
	"Quantity"	INTEGER,
	"UnitPrice"	REAL,
	PRIMARY KEY("OrderID" AUTOINCREMENT),
	FOREIGN KEY("CategoryID") REFERENCES "categorys"("CategoryID"),
	FOREIGN KEY("OrderDetailID") REFERENCES "orderdetails"("OrderDetailID"),
	FOREIGN KEY("ProdactionID") REFERENCES "prodactions"("ProdactionID"),
	FOREIGN KEY("SizeID") REFERENCES "sizes"("SizeID"),
	FOREIGN KEY("TovarNameID") REFERENCES "tovarnames"("TovarNameID")
);
CREATE TABLE IF NOT EXISTS "prodactions" (
	"ProdactionID"	INTEGER NOT NULL UNIQUE,
	"Prodaction"	TEXT,
	PRIMARY KEY("ProdactionID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "products" (
	"ProductID"	INTEGER NOT NULL UNIQUE,
	"CategoryID"	INTEGER,
	"SubCategoryID"	INTEGER,
	"Img"	TEXT,
	"TovarNameID"	INTEGER,
	"ProdactionID"	INTEGER,
	"Description"	TEXT,
	"CompositionID"	INTEGER,
	"Price"	INTEGER,
	PRIMARY KEY("ProductID" AUTOINCREMENT),
	FOREIGN KEY("CategoryID") REFERENCES "categorys"("CategoryID"),
	FOREIGN KEY("CompositionID") REFERENCES "compositions"("CompositionID"),
	FOREIGN KEY("ProdactionID") REFERENCES "prodactions"("ProdactionID"),
	FOREIGN KEY("SubCategoryID") REFERENCES "subcategorys"("SubCategoryID"),
	FOREIGN KEY("TovarNameID") REFERENCES "tovarnames"("TovarNameID")
);
CREATE TABLE IF NOT EXISTS "roles" (
	"RoleID"	INTEGER NOT NULL UNIQUE,
	"Role"	TEXT,
	PRIMARY KEY("RoleID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "sizes" (
	"SizeID"	INTEGER NOT NULL UNIQUE,
	"Sizes"	INTEGER,
	PRIMARY KEY("SizeID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "stock_items" (
	"StockItemsID"	INTEGER NOT NULL UNIQUE,
	"TovarNameID"	INTEGER,
	"ProdactionID"	INTEGER,
	"SizeID"	INTEGER,
	"OrderCount"	INTEGER,
	PRIMARY KEY("StockItemsID" AUTOINCREMENT),
	FOREIGN KEY("ProdactionID") REFERENCES "prodactions"("ProdactionID"),
	FOREIGN KEY("SizeID") REFERENCES "sizes"("SizeID"),
	FOREIGN KEY("TovarNameID") REFERENCES "tovarnames"("TovarNameID")
);
CREATE TABLE IF NOT EXISTS "subcategorys" (
	"SubCategoryID"	INTEGER NOT NULL UNIQUE,
	"SubCategory"	TEXT,
	PRIMARY KEY("SubCategoryID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "tovarnames" (
	"TovarNameID"	INTEGER NOT NULL UNIQUE,
	"TovarName"	TEXT,
	PRIMARY KEY("TovarNameID" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "users" (
	"UserID"	INTEGER NOT NULL UNIQUE,
	"FirstName"	TEXT,
	"Name"	TEXT,
	"LastName"	TEXT,
	"Login"	TEXT,
	"RoleID"	INTEGER,
	PRIMARY KEY("UserID" AUTOINCREMENT),
	FOREIGN KEY("RoleID") REFERENCES "roles"("RoleID")
);
INSERT INTO "categorys" VALUES (1,'Женская верхняя одежда');
INSERT INTO "categorys" VALUES (2,'Женская верхняя одежда');
INSERT INTO "categorys" VALUES (3,'Мужская верхняя одежда');
INSERT INTO "categorys" VALUES (4,'Детская верхняя одежда');
INSERT INTO "compositions" VALUES (1,'Верх и подкладка: полиэстер 100%','Наполнитель: пух 80%, перо 20%');
INSERT INTO "compositions" VALUES (2,'Верх и подкладка: полиэстер 100%','Наполнитель: пух 80%, перо 20%');
INSERT INTO "compositions" VALUES (3,'Верх и подкладка: полиэстер 100%','Наполнитель: пух 80%, перо 20%');
INSERT INTO "compositions" VALUES (4,'Верх: шерсть 70%, полиэстер 30%','Подкладка: вискоза 55%, полиэстер 45%');
INSERT INTO "compositions" VALUES (5,'Верх: шерсть 70%, полиэстер 30%','Подкладка: вискоза 55%, полиэстер 45%');
INSERT INTO "compositions" VALUES (6,'Верх: шерсть 70%, полиэстер 30%','Подкладка: вискоза 55%, полиэстер 45%');
INSERT INTO "compositions" VALUES (7,'Верх: хлопок 65%, полиэстер 35%','Подкладка: полиэстер 100%');
INSERT INTO "compositions" VALUES (8,'Верх: нейлон 100% с полиуретановым покрытием','Подкладка: полиэстер 100%');
INSERT INTO "compositions" VALUES (9,'Верх: хлопок 65%, полиэстер 35%','Подкладка и утеплитель: полиэстер 100%');
INSERT INTO "compositions" VALUES (10,'Верх: хлопок 65%, полиэстер 35%','Подкладка и утеплитель: полиэстер 100%');
INSERT INTO "compositions" VALUES (11,'Верх: полиэстер 100%','Подкладка: нейлон 100%');
INSERT INTO "compositions" VALUES (12,'Верх: хлопок 98%, эластан 2%','Подкладка: полиэстер 100%');
INSERT INTO "compositions" VALUES (13,'Верх: полиэстер 100%','Подкладка: полиэстер 100%');
INSERT INTO "compositions" VALUES (14,'Верх и подкладка: полиэстер 100%','Наполнитель: пух 80%, перо 20%');
INSERT INTO "compositions" VALUES (15,'Верх и подкладка: полиэстер 100%','Наполнитель: пух 80%, перо 20%');
INSERT INTO "compositions" VALUES (16,'Верх: шерсть 70%, полиэстер 30%','Подкладка: вискоза 55%, полиэстер 45%');
INSERT INTO "compositions" VALUES (17,'Верх: шерсть 70%, полиэстер 30%','Подкладка: вискоза 55%, полиэстер 45%');
INSERT INTO "compositions" VALUES (18,'Верх: шерсть 70%, полиэстер 30%','Подкладка: вискоза 55%, полиэстер 45%');
INSERT INTO "compositions" VALUES (19,'Верх: хлопок 65%, полиэстер 35%','Подкладка и утеплитель: полиэстер 100%');
INSERT INTO "compositions" VALUES (20,'Верх: хлопок 65%, полиэстер 35%','Подкладка и утеплитель: полиэстер 100%');
INSERT INTO "compositions" VALUES (21,'Верх: нейлон 100% с полиуретановым покрытием','Подкладка: полиэстер 100%');
INSERT INTO "compositions" VALUES (22,'Верх: хлопок 98%, эластан 2%','Подкладка: полиэстер 100%');
INSERT INTO "compositions" VALUES (23,'Верх: полиэстер 100%','Подкладка: полиэстер 100%');
INSERT INTO "compositions" VALUES (24,'Верх и подкладка: полиэстер 100%','Наполнитель: пух 80%, перо 20%');
INSERT INTO "compositions" VALUES (25,'Верх и подкладка: полиэстер 100%','Наполнитель: пух 80%, перо 20%');
INSERT INTO "compositions" VALUES (26,'Верх: хлопок 65%, полиэстер 35%','Подкладка и утеплитель: полиэстер 100%');
INSERT INTO "compositions" VALUES (27,'Верх: хлопок 65%, полиэстер 35%','Подкладка и утеплитель: полиэстер 100%');
INSERT INTO "compositions" VALUES (28,'Верх: нейлон 100% с полиуретановым покрытием','Подкладка: полиэстер 100%');
INSERT INTO "compositions" VALUES (29,'Верх: нейлон 100% с полиуретановым покрытием','Подкладка: полиэстер 100%');
INSERT INTO "compositions" VALUES (30,'Верх: полиэстер 100%','Подкладка: полиэстер 100%');
INSERT INTO "compositions" VALUES (31,'Верх: полиэстер 100%','Подкладка: нейлон 100%');
INSERT INTO "compositions" VALUES (32,'Верх: полиэстер 100%','Подкладка: полиэстер 100%');
INSERT INTO "orderdetails" VALUES (1,1001,'2027-03-05','Елизарова Софья Матвеевна');
INSERT INTO "orderdetails" VALUES (2,1002,'2027-03-18','Власов Кирилл Валерьевич');
INSERT INTO "orderdetails" VALUES (3,1003,'2027-03-31','Мельникова Полина Степановна');
INSERT INTO "orderdetails" VALUES (4,1004,'2027-04-01','Лебедев Роман Григорьевич');
INSERT INTO "orderdetails" VALUES (5,1005,'2027-04-07','Белова Алиса Ильинична');
INSERT INTO "orderdetails" VALUES (6,1006,'2027-04-14','Юдина Вероника Максимовна');
INSERT INTO "orderdetails" VALUES (7,1007,'2027-04-23','Власов Константин Павлович');
INSERT INTO "orderdetails" VALUES (8,1008,'2027-04-30','Селиванов Михаил Дмитриевич');
INSERT INTO "orderdetails" VALUES (9,1009,'2027-05-01','Барсукова Инга Романовна');
INSERT INTO "orderdetails" VALUES (10,1010,'2027-05-08','Мельникова Полина Степановна');
INSERT INTO "orders" VALUES (1,1,1,1,1,3,1,12742.5);
INSERT INTO "orders" VALUES (2,1,1,8,4,4,1,8242.5);
INSERT INTO "orders" VALUES (3,1,4,25,7,14,2,6367.5);
INSERT INTO "orders" VALUES (4,2,3,15,1,7,1,14242.5);
INSERT INTO "orders" VALUES (5,2,4,29,7,13,1,2992.5);
INSERT INTO "orders" VALUES (6,2,1,13,4,4,1,5617.5);
INSERT INTO "orders" VALUES (7,3,1,5,4,3,1,13492.5);
INSERT INTO "orders" VALUES (8,3,1,2,2,5,1,11617.5);
INSERT INTO "orders" VALUES (9,3,4,27,7,15,1,5467.5);
INSERT INTO "orders" VALUES (10,4,3,15,1,8,1,18990.0);
INSERT INTO "orders" VALUES (11,4,3,17,4,6,1,12742.5);
INSERT INTO "orders" VALUES (12,4,4,26,1,17,1,6742.5);
INSERT INTO "orders" VALUES (13,5,1,6,5,4,1,11242.5);
INSERT INTO "orders" VALUES (14,5,1,12,3,3,2,5992.5);
INSERT INTO "orders" VALUES (15,5,4,30,5,18,1,3217.5);
INSERT INTO "orders" VALUES (16,5,1,6,5,8,1,11242.5);
INSERT INTO "orders" VALUES (17,6,1,9,5,4,1,6742.5);
INSERT INTO "orders" VALUES (18,6,4,29,7,14,1,3990.0);
INSERT INTO "orders" VALUES (19,6,1,1,1,5,1,16990.0);
INSERT INTO "orders" VALUES (20,7,3,21,2,10,1,10867.5);
INSERT INTO "orders" VALUES (21,7,3,5,3,7,1,11617.5);
INSERT INTO "orders" VALUES (22,7,4,25,7,15,2,8490.0);
INSERT INTO "orders" VALUES (23,8,3,24,2,6,1,5242.5);
INSERT INTO "orders" VALUES (24,7,4,25,7,15,2,8490.0);
INSERT INTO "orders" VALUES (25,8,3,23,4,4,1,6217.5);
INSERT INTO "orders" VALUES (26,8,4,32,3,21,1,4192.5);
INSERT INTO "orders" VALUES (27,9,1,6,5,5,1,14990.0);
INSERT INTO "orders" VALUES (28,9,4,33,5,22,1,3667.5);
INSERT INTO "orders" VALUES (29,9,1,4,3,2,1,10117.5);
INSERT INTO "orders" VALUES (30,9,3,18,1,7,1,9742.5);
INSERT INTO "orders" VALUES (31,10,1,5,4,2,2,13492.5);
INSERT INTO "orders" VALUES (32,10,1,14,5,3,1,4867.5);
INSERT INTO "orders" VALUES (33,10,4,27,7,14,1,5467.5);
INSERT INTO "prodactions" VALUES (1,'Северная нить');
INSERT INTO "prodactions" VALUES (2,'Верхний ветер');
INSERT INTO "prodactions" VALUES (3,'Рябиновый цех');
INSERT INTO "prodactions" VALUES (4,'Тканый берег');
INSERT INTO "prodactions" VALUES (5,'Линия облаков');
INSERT INTO "prodactions" VALUES (6,'Северная нит');
INSERT INTO "prodactions" VALUES (7,'Яркий карман');
INSERT INTO "products" VALUES (1,1,1,'IMG_W01.png',1,1,'Молочный удлинённый пуховик с высоким воротником и съёмным капюшоном.',1,16990);
INSERT INTO "products" VALUES (2,1,1,'IMG_W02.png',2,2,'Графитовый стёганый пуховик до колена со скрытой двусторонней молнией.',1,15490);
INSERT INTO "products" VALUES (3,1,1,'IMG_W03.png',4,3,'Терракотовый укороченный пуховик с объёмным воротником и боковыми карманами.',1,13490);
INSERT INTO "products" VALUES (4,1,2,'IMG_W04.png',5,4,'Песочное двубортное пальто длины миди с лацканами и поясом.',4,17990);
INSERT INTO "products" VALUES (5,1,2,'IMG_W05.png',6,5,'Пальто василькового цвета прямого кроя с потайной застёжкой.',4,14990);
INSERT INTO "products" VALUES (6,1,2,'IMG_W06.png',7,3,'Шоколадное пальто-халат со спущенным плечом и широким поясом.',4,15990);
INSERT INTO "products" VALUES (7,1,3,'IMG_W07.png',8,4,'Бежевый тренч с двойным рядом пуговиц, поясом и отлетной кокеткой.',7,10990);
INSERT INTO "products" VALUES (8,2,3,'IMG_W08.png',9,5,'Серо-голубой плащ с капюшоном и проклеенными швами на плечах.',8,8990);
INSERT INTO "products" VALUES (9,1,4,'IMG_W09.png',10,1,'Тёмно-зелёная утеплённая парка с кулиской на талии и клапанами карманов.',7,12990);
INSERT INTO "products" VALUES (10,1,4,'IMG_W10.png',11,2,'Удлинённая парка лилового цвета с ветрозащитной планкой и трикотажными манжетами.',7,13990);
INSERT INTO "products" VALUES (11,1,5,'IMG_W11.png',12,3,'Светло-серая стёганая куртка с воротником-стойкой и тонким утеплителем.',11,7990);
INSERT INTO "products" VALUES (12,1,5,'IMG_W12.png',13,4,'Индиговая куртка из плотного хлопка с накладными нагрудными карманами.',12,7490);
INSERT INTO "products" VALUES (13,1,5,NULL,14,5,'Молочная лёгкая куртка с резинкой по низу и карманами на молнии.',11,6490);
INSERT INTO "products" VALUES (14,3,1,'IMG_M01.png',15,1,'Чёрный удлинённый пуховик с регулируемым капюшоном и крупными карманами.',1,18990);
INSERT INTO "products" VALUES (15,3,1,'IMG_M02.png',16,2,'Тёмно-синий пуховик прямого кроя с высоким воротником и эластичными манжетами.',1,16490);
INSERT INTO "products" VALUES (16,3,2,'IMG_M03.png',17,4,'Графитовое однобортное пальто с отложным воротником и шлицей сзади.',4,16990);
INSERT INTO "products" VALUES (17,3,2,'IMG_M04.png',19,3,'Короткое двубортное пальто тёплого коричневого цвета с широкими лацканами.',4,15490);
INSERT INTO "products" VALUES (18,1,2,'IMG_W05.png',6,5,'Пальто василькового цвета прямого кроя с потайной застёжкой.',4,14990);
INSERT INTO "products" VALUES (19,3,4,'IMG_M05.png',20,1,'Оливковая зимняя парка с регулируемой талией и четырьмя карманами.',7,14990);
INSERT INTO "products" VALUES (20,3,4,'IMG_M06.png',21,2,'Тёмно-серая утеплённая парка с удлинённой спинкой и съёмным капюшоном.',7,14490);
INSERT INTO "products" VALUES (21,3,3,'IMG_M07.png',22,5,'Тёмно-синий плащ до колена с закрытой молнией и глубоким капюшоном.',8,9990);
INSERT INTO "products" VALUES (22,3,5,'IMG_M08.png',23,4,'Коричневая хлопковая куртка с отложным воротником и внутренним карманом.',12,8290);
INSERT INTO "products" VALUES (23,3,5,'IMG_M09.png',24,2,'Графитовая лёгкая куртка на молнии со стойкой и регулировкой низа.',11,6990);
INSERT INTO "products" VALUES (24,4,1,'IMG_K01.png',25,7,'Жёлтый пуховик со съёмным капюшоном и светоотражателями на рукавах.',1,8490);
INSERT INTO "products" VALUES (25,4,1,'IMG_K02.png',26,1,'Фиолетовый удлинённый пуховик с трикотажными манжетами и высоким воротником.',1,8990);
INSERT INTO "products" VALUES (26,4,4,'IMG_K03.png',27,7,'Зелёная утеплённая парка с кулиской и карманами на кнопках.',7,7290);
INSERT INTO "products" VALUES (27,4,4,'IMG_K04.png',28,3,'Бордовая парка с капюшоном и светоотражающей полосой на спинке.',7,7690);
INSERT INTO "products" VALUES (28,4,3,'IMG_K05.png',29,7,'Ярко-синий непромокаемый плащ с капюшоном, кнопками и клапаном на спинке.',8,3990);
INSERT INTO "products" VALUES (29,4,3,'IMG_K06.png',30,5,'Мятный непромокаемый плащ с удлинённой спинкой и карманами под клапанами.',8,4290);
INSERT INTO "products" VALUES (30,4,5,'IMG_K07.png',31,7,'Лёгкая двухцветная куртка с бирюзовым верхом, серым низом и капюшоном.',11,4590);
INSERT INTO "products" VALUES (31,4,5,'IMG_K08.png',32,3,'Оранжевая стёганая куртка с тонким утеплителем и молнией до подбородка.',11,5590);
INSERT INTO "products" VALUES (32,4,5,NULL,33,5,'Лёгкая куртка небесно-голубого цвета с эластичными манжетами.',11,4890);
INSERT INTO "roles" VALUES (1,'Администратор');
INSERT INTO "roles" VALUES (2,'Менеджер');
INSERT INTO "roles" VALUES (3,'Менеджер');
INSERT INTO "roles" VALUES (4,'Авторизованный пользователь');
INSERT INTO "roles" VALUES (5,'авторизованный пользователь');
INSERT INTO "sizes" VALUES (1,40);
INSERT INTO "sizes" VALUES (2,42);
INSERT INTO "sizes" VALUES (3,44);
INSERT INTO "sizes" VALUES (4,46);
INSERT INTO "sizes" VALUES (5,48);
INSERT INTO "sizes" VALUES (6,50);
INSERT INTO "sizes" VALUES (7,52);
INSERT INTO "sizes" VALUES (8,54);
INSERT INTO "sizes" VALUES (9,56);
INSERT INTO "sizes" VALUES (10,58);
INSERT INTO "sizes" VALUES (11,60);
INSERT INTO "sizes" VALUES (12,98);
INSERT INTO "sizes" VALUES (13,104);
INSERT INTO "sizes" VALUES (14,110);
INSERT INTO "sizes" VALUES (15,116);
INSERT INTO "sizes" VALUES (16,122);
INSERT INTO "sizes" VALUES (17,128);
INSERT INTO "sizes" VALUES (18,134);
INSERT INTO "sizes" VALUES (19,140);
INSERT INTO "sizes" VALUES (20,146);
INSERT INTO "sizes" VALUES (21,152);
INSERT INTO "sizes" VALUES (22,158);
INSERT INTO "sizes" VALUES (23,164);
INSERT INTO "sizes" VALUES (24,46);
INSERT INTO "stock_items" VALUES (1,1,1,2,5);
INSERT INTO "stock_items" VALUES (2,1,1,3,8);
INSERT INTO "stock_items" VALUES (3,1,1,4,7);
INSERT INTO "stock_items" VALUES (4,1,1,5,3);
INSERT INTO "stock_items" VALUES (5,2,2,3,0);
INSERT INTO "stock_items" VALUES (6,3,2,4,1);
INSERT INTO "stock_items" VALUES (7,2,2,5,2);
INSERT INTO "stock_items" VALUES (8,4,3,1,1);
INSERT INTO "stock_items" VALUES (9,4,3,2,2);
INSERT INTO "stock_items" VALUES (10,4,3,3,1);
INSERT INTO "stock_items" VALUES (11,5,4,2,2);
INSERT INTO "stock_items" VALUES (12,5,4,3,3);
INSERT INTO "stock_items" VALUES (13,5,4,4,0);
INSERT INTO "stock_items" VALUES (14,6,5,3,1);
INSERT INTO "stock_items" VALUES (15,6,5,4,2);
INSERT INTO "stock_items" VALUES (16,6,5,5,3);
INSERT INTO "stock_items" VALUES (17,7,3,4,0);
INSERT INTO "stock_items" VALUES (18,7,3,5,0);
INSERT INTO "stock_items" VALUES (19,8,4,3,0);
INSERT INTO "stock_items" VALUES (20,8,4,4,1);
INSERT INTO "stock_items" VALUES (21,9,5,4,2);
INSERT INTO "stock_items" VALUES (22,9,5,5,0);
INSERT INTO "stock_items" VALUES (23,10,1,3,6);
INSERT INTO "stock_items" VALUES (24,10,1,4,9);
INSERT INTO "stock_items" VALUES (25,10,1,5,4);
INSERT INTO "stock_items" VALUES (26,10,1,6,3);
INSERT INTO "stock_items" VALUES (27,11,2,4,3);
INSERT INTO "stock_items" VALUES (28,11,2,5,6);
INSERT INTO "stock_items" VALUES (29,11,2,6,4);
INSERT INTO "stock_items" VALUES (30,12,3,2,6);
INSERT INTO "stock_items" VALUES (31,12,3,3,12);
INSERT INTO "stock_items" VALUES (32,12,3,4,8);
INSERT INTO "stock_items" VALUES (33,13,4,3,7);
INSERT INTO "stock_items" VALUES (34,13,4,4,8);
INSERT INTO "stock_items" VALUES (35,13,4,5,5);
INSERT INTO "stock_items" VALUES (36,14,5,2,4);
INSERT INTO "stock_items" VALUES (37,14,5,3,6);
INSERT INTO "stock_items" VALUES (38,14,5,4,3);
INSERT INTO "stock_items" VALUES (39,15,1,6,4);
INSERT INTO "stock_items" VALUES (40,15,1,7,7);
INSERT INTO "stock_items" VALUES (41,15,6,8,6);
INSERT INTO "stock_items" VALUES (42,15,1,9,2);
INSERT INTO "stock_items" VALUES (43,16,2,5,0);
INSERT INTO "stock_items" VALUES (44,16,2,6,2);
INSERT INTO "stock_items" VALUES (45,16,2,7,1);
INSERT INTO "stock_items" VALUES (46,17,4,5,3);
INSERT INTO "stock_items" VALUES (47,17,4,6,4);
INSERT INTO "stock_items" VALUES (48,18,1,7,1);
INSERT INTO "stock_items" VALUES (49,17,4,7,2);
INSERT INTO "stock_items" VALUES (50,19,3,6,2);
INSERT INTO "stock_items" VALUES (51,19,3,7,1);
INSERT INTO "stock_items" VALUES (52,19,3,8,2);
INSERT INTO "stock_items" VALUES (53,20,1,6,7);
INSERT INTO "stock_items" VALUES (54,20,1,7,9);
INSERT INTO "stock_items" VALUES (55,20,1,8,6);
INSERT INTO "stock_items" VALUES (56,21,2,9,5);
INSERT INTO "stock_items" VALUES (57,21,2,10,8);
INSERT INTO "stock_items" VALUES (58,21,2,11,4);
INSERT INTO "stock_items" VALUES (59,22,5,5,0);
INSERT INTO "stock_items" VALUES (60,22,5,6,4);
INSERT INTO "stock_items" VALUES (61,23,4,4,2);
INSERT INTO "stock_items" VALUES (62,23,4,5,4);
INSERT INTO "stock_items" VALUES (63,23,4,6,7);
INSERT INTO "stock_items" VALUES (64,24,2,5,6);
INSERT INTO "stock_items" VALUES (65,21,2,11,2);
INSERT INTO "stock_items" VALUES (66,24,2,6,10);
INSERT INTO "stock_items" VALUES (67,24,2,7,4);
INSERT INTO "stock_items" VALUES (68,25,7,13,4);
INSERT INTO "stock_items" VALUES (69,25,7,14,7);
INSERT INTO "stock_items" VALUES (70,25,7,15,9);
INSERT INTO "stock_items" VALUES (71,25,7,16,6);
INSERT INTO "stock_items" VALUES (72,26,1,16,1);
INSERT INTO "stock_items" VALUES (73,26,1,17,1);
INSERT INTO "stock_items" VALUES (74,26,1,18,0);
INSERT INTO "stock_items" VALUES (75,27,7,14,5);
INSERT INTO "stock_items" VALUES (76,27,7,15,7);
INSERT INTO "stock_items" VALUES (77,27,7,16,3);
INSERT INTO "stock_items" VALUES (78,28,3,18,1);
INSERT INTO "stock_items" VALUES (79,28,3,19,2);
INSERT INTO "stock_items" VALUES (80,29,7,12,4);
INSERT INTO "stock_items" VALUES (81,29,7,13,6);
INSERT INTO "stock_items" VALUES (82,29,7,14,8);
INSERT INTO "stock_items" VALUES (83,30,5,17,5);
INSERT INTO "stock_items" VALUES (84,30,5,18,9);
INSERT INTO "stock_items" VALUES (85,30,5,19,6);
INSERT INTO "stock_items" VALUES (86,31,7,15,5);
INSERT INTO "stock_items" VALUES (87,31,7,16,9);
INSERT INTO "stock_items" VALUES (88,31,7,17,7);
INSERT INTO "stock_items" VALUES (89,32,3,20,3);
INSERT INTO "stock_items" VALUES (90,32,3,21,8);
INSERT INTO "stock_items" VALUES (91,32,3,22,5);
INSERT INTO "stock_items" VALUES (92,33,5,21,0);
INSERT INTO "stock_items" VALUES (93,33,5,22,1);
INSERT INTO "stock_items" VALUES (94,33,5,23,2);
INSERT INTO "stock_items" VALUES (95,27,7,15,7);
INSERT INTO "subcategorys" VALUES (1,'Пуховики');
INSERT INTO "subcategorys" VALUES (2,'Пальто');
INSERT INTO "subcategorys" VALUES (3,'Плащи');
INSERT INTO "subcategorys" VALUES (4,'Парки');
INSERT INTO "subcategorys" VALUES (5,'Куртки');
INSERT INTO "tovarnames" VALUES (1,'Пуховик «Зимний сад»');
INSERT INTO "tovarnames" VALUES (2,'Пуховик «Тихий снег»');
INSERT INTO "tovarnames" VALUES (3,'Пуховик "Тихий снег"');
INSERT INTO "tovarnames" VALUES (4,'Пуховик «Морошка»');
INSERT INTO "tovarnames" VALUES (5,'Пальто «Старая набережная»');
INSERT INTO "tovarnames" VALUES (6,'Пальто «Синий туман»');
INSERT INTO "tovarnames" VALUES (7,'Пальто «Каштан»');
INSERT INTO "tovarnames" VALUES (8,'Тренч «Апрельский ветер»');
INSERT INTO "tovarnames" VALUES (9,'Плащ «Мелкий дождь»');
INSERT INTO "tovarnames" VALUES (10,'Парка «Сосновый бор»');
INSERT INTO "tovarnames" VALUES (11,'Парка «Дальний склон»');
INSERT INTO "tovarnames" VALUES (12,'Куртка «Первый иней»');
INSERT INTO "tovarnames" VALUES (13,'Куртка «Переулок»');
INSERT INTO "tovarnames" VALUES (14,'Куртка «Белая чайка»');
INSERT INTO "tovarnames" VALUES (15,'Пуховик «Полярная станция»');
INSERT INTO "tovarnames" VALUES (16,'Пуховик «Тёмный лёд»');
INSERT INTO "tovarnames" VALUES (17,'Пальто «Старый мост»');
INSERT INTO "tovarnames" VALUES (18,'Парка «Старый кордон»');
INSERT INTO "tovarnames" VALUES (19,'Пальто «Охра»');
INSERT INTO "tovarnames" VALUES (20,'Парка «Таёжный тракт»');
INSERT INTO "tovarnames" VALUES (21,'Парка «Дальний рейс»');
INSERT INTO "tovarnames" VALUES (22,'Плащ «Городской дождь»');
INSERT INTO "tovarnames" VALUES (23,'Куртка «Гавань»');
INSERT INTO "tovarnames" VALUES (24,'Куртка «Встречный ветер»');
INSERT INTO "tovarnames" VALUES (25,'Пуховик «Снежный фонарь»');
INSERT INTO "tovarnames" VALUES (26,'Пуховик «Черничный лёд»');
INSERT INTO "tovarnames" VALUES (27,'Парка «Лесная тропа»');
INSERT INTO "tovarnames" VALUES (28,'Парка «Красный клён»');
INSERT INTO "tovarnames" VALUES (29,'Дождевик «Лужи»');
INSERT INTO "tovarnames" VALUES (30,'Дождевик «Капля»');
INSERT INTO "tovarnames" VALUES (31,'Куртка «Бумажный змей»');
INSERT INTO "tovarnames" VALUES (32,'Куртка «Рыжий ёж»');
INSERT INTO "tovarnames" VALUES (33,'Куртка «Синяя птица»');
INSERT INTO "users" VALUES (1,'Платонова','Марина','Евгеньевна','mplatonova',1);
INSERT INTO "users" VALUES (2,'Корнеев','Арсений','Львович','akorneev',1);
INSERT INTO "users" VALUES (3,'Синицына','Дарья','Андреевна','dsinitsyna',1);
INSERT INTO "users" VALUES (4,'Рогов','Павел','Денисович','progov',1);
INSERT INTO "users" VALUES (5,'Филатова','Кира','Сергеевна','kfilatova',2);
INSERT INTO "users" VALUES (6,'Сафронов','Ярослав','Олегович','ysafronov',2);
INSERT INTO "users" VALUES (7,'Маслова','Олеся','Викторовна','omaslova',2);
INSERT INTO "users" VALUES (8,'Зорин','Денис','Аркадьевич','dzorin',3);
INSERT INTO "users" VALUES (9,'Лапшина','Арина','Ильинична','alapshina',2);
INSERT INTO "users" VALUES (10,'Буров','Леонид','Игоревич','lburov',2);
INSERT INTO "users" VALUES (11,'Галкина','Нина','Алексеевна','ngalkina',2);
INSERT INTO "users" VALUES (12,'Елизарова','Софья','Матвеевна','selizarova',4);
INSERT INTO "users" VALUES (13,'Власов','Кирилл','Валерьевич','kvlasov',4);
INSERT INTO "users" VALUES (14,'Мельникова','Полина','Степановна','pmelnikova',4);
INSERT INTO "users" VALUES (15,'Лебедев','Роман','Григорьевич','rlebedev',4);
INSERT INTO "users" VALUES (16,'Буров','Леонид','Игоревич','lburov',2);
INSERT INTO "users" VALUES (17,'Белова','Алиса','Ильинична','abelova',4);
INSERT INTO "users" VALUES (18,'Юдина','Вероника','Максимовна','vyudina',4);
INSERT INTO "users" VALUES (19,'Власов','Константин','Павлович','kvlasov',4);
INSERT INTO "users" VALUES (20,'Селиванов','Михаил','Дмитриевич','mselivanov',4);
INSERT INTO "users" VALUES (21,'Барсукова','Инга','Романовна','ibarsukova',4);
INSERT INTO "users" VALUES (22,'Мельникова','Полина','Степановна','pmelnikova',4);
COMMIT;
