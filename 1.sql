PRAGMA foreign_keys = ON;
BEGIN TRANSACTION;
PRAGMA defer_foreign_keys = ON;
CREATE TABLE "category" (
	"id"	INTEGER NOT NULL,
	"category_name"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE "manufacturer" (
	"id"	INTEGER NOT NULL,
	"manufacturer_name"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE "order_item" (
	"id"	INTEGER NOT NULL,
	"order_id"	INTEGER,
	"stock_item_id"	INTEGER,
	"quantity"	INTEGER,
	"unit_price"	REAL,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("order_id") REFERENCES "orders"("id"),
	FOREIGN KEY("stock_item_id") REFERENCES "stock_item"("id")
);
CREATE TABLE "orders" (
	"id"	INTEGER NOT NULL,
	"order_number"	INTEGER,
	"order_date"	TEXT,
	"user_id"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("user_id") REFERENCES "users"("id")
);
CREATE TABLE "product" (
	"id"	INTEGER NOT NULL,
	"category_id"	INTEGER,
	"subcategory_id"	INTEGER,
	"manufacturer_id"	INTEGER,
	"product_name"	TEXT,
	"image_path"	TEXT,
	"description"	TEXT,
	"material"	TEXT,
	"price"	REAL,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("category_id") REFERENCES "category"("id"),
	FOREIGN KEY("manufacturer_id") REFERENCES "manufacturer"("id"),
	FOREIGN KEY("subcategory_id") REFERENCES "subcategory"("id")
);
CREATE TABLE "role" (
	"id"	INTEGER NOT NULL,
	"role_name"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE "size" (
	"id"	INTEGER NOT NULL,
	"size_value"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE "stock_item" (
	"id"	INTEGER NOT NULL,
	"product_id"	INTEGER,
	"size_id"	INTEGER,
	"available_count"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("product_id") REFERENCES "product"("id"),
	FOREIGN KEY("size_id") REFERENCES "size"("id")
);
CREATE TABLE "subcategory" (
	"id"	INTEGER NOT NULL,
	"subcategory_name"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE "users" (
	"id"	INTEGER NOT NULL,
	"surname"	TEXT,
	"first_name"	TEXT,
	"patronymic"	TEXT,
	"login"	TEXT,
	"role_id"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("role_id") REFERENCES "role"("id")
);
INSERT INTO "category" VALUES(1,'Женская верхняя одежда');
INSERT INTO "category" VALUES(2,'Мужская верхняя одежда');
INSERT INTO "category" VALUES(3,'Детская верхняя одежда');
INSERT INTO "manufacturer" VALUES(1,'Северная нить');
INSERT INTO "manufacturer" VALUES(2,'Верхний ветер');
INSERT INTO "manufacturer" VALUES(3,'Рябиновый цех');
INSERT INTO "manufacturer" VALUES(4,'Тканый берег');
INSERT INTO "manufacturer" VALUES(5,'Линия облаков');
INSERT INTO "manufacturer" VALUES(6,'Яркий карман');
INSERT INTO "order_item" VALUES(1,1,2,1,12742.5);
INSERT INTO "order_item" VALUES(2,1,20,1,8242.5);
INSERT INTO "order_item" VALUES(3,1,69,2,6367.5);
INSERT INTO "order_item" VALUES(4,2,40,1,14242.5);
INSERT INTO "order_item" VALUES(5,2,81,1,2992.5);
INSERT INTO "order_item" VALUES(6,2,34,1,5617.5);
INSERT INTO "order_item" VALUES(7,3,12,1,13492.5);
INSERT INTO "order_item" VALUES(8,3,7,1,11617.5);
INSERT INTO "order_item" VALUES(9,3,76,1,5467.5);
INSERT INTO "order_item" VALUES(10,4,41,1,18990.0);
INSERT INTO "order_item" VALUES(11,4,47,1,12742.5);
INSERT INTO "order_item" VALUES(12,4,73,1,6742.5);
INSERT INTO "order_item" VALUES(13,5,15,1,11242.5);
INSERT INTO "order_item" VALUES(14,5,31,2,5992.5);
INSERT INTO "order_item" VALUES(15,5,84,1,3217.5);
INSERT INTO "order_item" VALUES(16,5,95,1,11242.5);
INSERT INTO "order_item" VALUES(17,6,21,1,6742.5);
INSERT INTO "order_item" VALUES(18,6,82,1,3990.0);
INSERT INTO "order_item" VALUES(19,6,4,1,16990.0);
INSERT INTO "order_item" VALUES(20,7,57,1,10867.5);
INSERT INTO "order_item" VALUES(21,7,51,1,11617.5);
INSERT INTO "order_item" VALUES(22,7,70,2,8490.0);
INSERT INTO "order_item" VALUES(23,8,66,1,5242.5);
INSERT INTO "order_item" VALUES(24,8,61,1,6217.5);
INSERT INTO "order_item" VALUES(25,8,90,1,4192.5);
INSERT INTO "order_item" VALUES(26,9,16,1,14990.0);
INSERT INTO "order_item" VALUES(27,9,93,1,3667.5);
INSERT INTO "order_item" VALUES(28,9,9,1,10117.5);
INSERT INTO "order_item" VALUES(29,9,48,1,9742.5);
INSERT INTO "order_item" VALUES(30,10,11,2,13492.5);
INSERT INTO "order_item" VALUES(31,10,37,1,4867.5);
INSERT INTO "order_item" VALUES(32,10,75,1,5467.5);
INSERT INTO "order_item" VALUES(33,11,87,1,3442.5);
INSERT INTO "orders" VALUES(1,1001,'2027-03-05',12);
INSERT INTO "orders" VALUES(2,1002,'2027-03-18',13);
INSERT INTO "orders" VALUES(3,1003,'2027-03-31',14);
INSERT INTO "orders" VALUES(4,1004,'2027-04-01',15);
INSERT INTO "orders" VALUES(5,1005,'2027-04-07',16);
INSERT INTO "orders" VALUES(6,1006,'2027-04-14',17);
INSERT INTO "orders" VALUES(7,1007,'2027-04-23',18);
INSERT INTO "orders" VALUES(8,1008,'2027-04-30',19);
INSERT INTO "orders" VALUES(9,1009,'2027-05-01',20);
INSERT INTO "orders" VALUES(10,1010,'2027-05-08',14);
INSERT INTO "orders" VALUES(11,1011,'2027-05-12',21);
INSERT INTO "product" VALUES(1,1,1,1,'Пуховик «Зимний сад»','Images/IMG_W01.png','Молочный удлинённый пуховик с высоким воротником и съёмным капюшоном.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',16990.0);
INSERT INTO "product" VALUES(2,1,1,2,'Пуховик «Тихий снег»','Images/IMG_W02.png','Графитовый стёганый пуховик до колена со скрытой двусторонней молнией.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',15490.0);
INSERT INTO "product" VALUES(3,1,1,3,'Пуховик «Морошка»','Images/IMG_W03.png','Терракотовый укороченный пуховик с объёмным воротником и боковыми карманами.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',13490.0);
INSERT INTO "product" VALUES(4,1,2,4,'Пальто «Старая набережная»','Images/IMG_W04.png','Песочное двубортное пальто длины миди с лацканами и поясом.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',17990.0);
INSERT INTO "product" VALUES(5,1,2,5,'Пальто «Синий туман»','Images/IMG_W05.png','Пальто василькового цвета прямого кроя с потайной застёжкой.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',14990.0);
INSERT INTO "product" VALUES(6,1,2,3,'Пальто «Каштан»','Images/IMG_W06.png','Шоколадное пальто-халат со спущенным плечом и широким поясом.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',15990.0);
INSERT INTO "product" VALUES(7,1,3,4,'Тренч «Апрельский ветер»','Images/IMG_W07.png','Бежевый тренч с двойным рядом пуговиц, поясом и отлетной кокеткой.','Верх: хлопок 65%, полиэстер 35%. Подкладка: полиэстер 100%.',10990.0);
INSERT INTO "product" VALUES(8,1,3,5,'Плащ «Мелкий дождь»','Images/IMG_W08.png','Серо-голубой плащ с капюшоном и проклеенными швами на плечах.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',8990.0);
INSERT INTO "product" VALUES(9,1,4,1,'Парка «Сосновый бор»','Images/IMG_W09.png','Тёмно-зелёная утеплённая парка с кулиской на талии и клапанами карманов.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',12990.0);
INSERT INTO "product" VALUES(10,1,4,2,'Парка «Дальний склон»','Images/IMG_W10.png','Удлинённая парка лилового цвета с ветрозащитной планкой и трикотажными манжетами.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',13990.0);
INSERT INTO "product" VALUES(11,1,5,3,'Куртка «Первый иней»','Images/IMG_W11.png','Светло-серая стёганая куртка с воротником-стойкой и тонким утеплителем.','Верх: полиэстер 100%. Подкладка: нейлон 100%. Утеплитель: полиэстер 100%.',7990.0);
INSERT INTO "product" VALUES(12,1,5,4,'Куртка «Переулок»','Images/IMG_W12.png','Индиговая куртка из плотного хлопка с накладными нагрудными карманами.','Верх: хлопок 98%, эластан 2%. Подкладка: полиэстер 100%.',7490.0);
INSERT INTO "product" VALUES(13,1,5,5,'Куртка «Белая чайка»','picture.png','Молочная лёгкая куртка с резинкой по низу и карманами на молнии.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',6490.0);
INSERT INTO "product" VALUES(14,2,1,1,'Пуховик «Полярная станция»','Images/IMG_M01.png','Чёрный удлинённый пуховик с регулируемым капюшоном и крупными карманами.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',18990.0);
INSERT INTO "product" VALUES(15,2,1,2,'Пуховик «Тёмный лёд»','Images/IMG_M02.png','Тёмно-синий пуховик прямого кроя с высоким воротником и эластичными манжетами.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',16490.0);
INSERT INTO "product" VALUES(16,2,2,4,'Пальто «Старый мост»','Images/IMG_M03.png','Графитовое однобортное пальто с отложным воротником и шлицей сзади.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',16990.0);
INSERT INTO "product" VALUES(17,2,2,3,'Пальто «Охра»','Images/IMG_M04.png','Короткое двубортное пальто тёплого коричневого цвета с широкими лацканами.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',15490.0);
INSERT INTO "product" VALUES(18,2,4,1,'Парка «Таёжный тракт»','Images/IMG_M05.png','Оливковая зимняя парка с регулируемой талией и четырьмя карманами.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',14990.0);
INSERT INTO "product" VALUES(19,2,4,2,'Парка «Дальний рейс»','Images/IMG_M06.png','Тёмно-серая утеплённая парка с удлинённой спинкой и съёмным капюшоном.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',14490.0);
INSERT INTO "product" VALUES(20,2,3,5,'Плащ «Городской дождь»','Images/IMG_M07.png','Тёмно-синий плащ до колена с закрытой молнией и глубоким капюшоном.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',9990.0);
INSERT INTO "product" VALUES(21,2,5,4,'Куртка «Гавань»','Images/IMG_M08.png','Коричневая хлопковая куртка с отложным воротником и внутренним карманом.','Верх: хлопок 98%, эластан 2%. Подкладка: полиэстер 100%.',8290.0);
INSERT INTO "product" VALUES(22,2,5,2,'Куртка «Встречный ветер»','Images/IMG_M09.png','Графитовая лёгкая куртка на молнии со стойкой и регулировкой низа.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',6990.0);
INSERT INTO "product" VALUES(23,3,1,6,'Пуховик «Снежный фонарь»','Images/IMG_K01.png','Жёлтый пуховик со съёмным капюшоном и светоотражателями на рукавах.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',8490.0);
INSERT INTO "product" VALUES(24,3,1,1,'Пуховик «Черничный лёд»','Images/IMG_K02.png','Фиолетовый удлинённый пуховик с трикотажными манжетами и высоким воротником.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',8990.0);
INSERT INTO "product" VALUES(25,3,4,6,'Парка «Лесная тропа»','Images/IMG_K03.png','Зелёная утеплённая парка с кулиской и карманами на кнопках.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',7290.0);
INSERT INTO "product" VALUES(26,3,4,3,'Парка «Красный клён»','Images/IMG_K04.png','Бордовая парка с капюшоном и светоотражающей полосой на спинке.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',7690.0);
INSERT INTO "product" VALUES(27,3,3,6,'Дождевик «Лужи»','Images/IMG_K05.png','Ярко-синий непромокаемый плащ с капюшоном, кнопками и клапаном на спинке.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',3990.0);
INSERT INTO "product" VALUES(28,3,3,5,'Дождевик «Капля»','Images/IMG_K06.png','Мятный непромокаемый плащ с удлинённой спинкой и карманами под клапанами.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',4290.0);
INSERT INTO "product" VALUES(29,3,5,6,'Куртка «Бумажный змей»','Images/IMG_K07.png','Лёгкая двухцветная куртка с бирюзовым верхом, серым низом и капюшоном.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',4590.0);
INSERT INTO "product" VALUES(30,3,5,3,'Куртка «Рыжий ёж»','Images/IMG_K08.png','Оранжевая стёганая куртка с тонким утеплителем и молнией до подбородка.','Верх: полиэстер 100%. Подкладка: нейлон 100%. Утеплитель: полиэстер 100%.',5590.0);
INSERT INTO "product" VALUES(31,3,5,5,'Куртка «Синяя птица»','picture.png','Лёгкая куртка небесно-голубого цвета с эластичными манжетами.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',4890.0);
INSERT INTO "product" VALUES(32,2,4,1,'Парка «Старый кордон»','picture.png',NULL,NULL,NULL);
INSERT INTO "role" VALUES(1,'Администратор');
INSERT INTO "role" VALUES(2,'Менеджер');
INSERT INTO "role" VALUES(3,'Авторизованный пользователь');
INSERT INTO "size" VALUES(1,40);
INSERT INTO "size" VALUES(2,42);
INSERT INTO "size" VALUES(3,44);
INSERT INTO "size" VALUES(4,46);
INSERT INTO "size" VALUES(5,48);
INSERT INTO "size" VALUES(6,50);
INSERT INTO "size" VALUES(7,52);
INSERT INTO "size" VALUES(8,54);
INSERT INTO "size" VALUES(9,56);
INSERT INTO "size" VALUES(10,58);
INSERT INTO "size" VALUES(11,60);
INSERT INTO "size" VALUES(12,98);
INSERT INTO "size" VALUES(13,104);
INSERT INTO "size" VALUES(14,110);
INSERT INTO "size" VALUES(15,116);
INSERT INTO "size" VALUES(16,122);
INSERT INTO "size" VALUES(17,128);
INSERT INTO "size" VALUES(18,134);
INSERT INTO "size" VALUES(19,140);
INSERT INTO "size" VALUES(20,146);
INSERT INTO "size" VALUES(21,152);
INSERT INTO "size" VALUES(22,158);
INSERT INTO "size" VALUES(23,164);
INSERT INTO "size" VALUES(24,62);
DELETE FROM "sqlite_sequence";
INSERT INTO "sqlite_sequence" VALUES('category',3);
INSERT INTO "sqlite_sequence" VALUES('manufacturer',6);
INSERT INTO "sqlite_sequence" VALUES('order_item',33);
INSERT INTO "sqlite_sequence" VALUES('product',32);
INSERT INTO "sqlite_sequence" VALUES('role',3);
INSERT INTO "sqlite_sequence" VALUES('size',24);
INSERT INTO "sqlite_sequence" VALUES('stock_item',95);
INSERT INTO "sqlite_sequence" VALUES('subcategory',5);
INSERT INTO "sqlite_sequence" VALUES('users',21);
INSERT INTO "sqlite_sequence" VALUES('orders',11);
INSERT INTO "stock_item" VALUES(1,1,2,5);
INSERT INTO "stock_item" VALUES(2,1,3,8);
INSERT INTO "stock_item" VALUES(3,1,4,7);
INSERT INTO "stock_item" VALUES(4,1,5,3);
INSERT INTO "stock_item" VALUES(5,2,3,0);
INSERT INTO "stock_item" VALUES(6,2,4,1);
INSERT INTO "stock_item" VALUES(7,2,5,2);
INSERT INTO "stock_item" VALUES(8,3,1,1);
INSERT INTO "stock_item" VALUES(9,3,2,2);
INSERT INTO "stock_item" VALUES(10,3,3,1);
INSERT INTO "stock_item" VALUES(11,4,2,2);
INSERT INTO "stock_item" VALUES(12,4,3,3);
INSERT INTO "stock_item" VALUES(13,4,4,0);
INSERT INTO "stock_item" VALUES(14,5,3,1);
INSERT INTO "stock_item" VALUES(15,5,4,2);
INSERT INTO "stock_item" VALUES(16,5,5,3);
INSERT INTO "stock_item" VALUES(17,6,4,0);
INSERT INTO "stock_item" VALUES(18,6,5,0);
INSERT INTO "stock_item" VALUES(19,7,3,0);
INSERT INTO "stock_item" VALUES(20,7,4,1);
INSERT INTO "stock_item" VALUES(21,8,4,2);
INSERT INTO "stock_item" VALUES(22,8,5,0);
INSERT INTO "stock_item" VALUES(23,9,3,6);
INSERT INTO "stock_item" VALUES(24,9,4,9);
INSERT INTO "stock_item" VALUES(25,9,5,4);
INSERT INTO "stock_item" VALUES(26,9,6,3);
INSERT INTO "stock_item" VALUES(27,10,4,3);
INSERT INTO "stock_item" VALUES(28,10,5,6);
INSERT INTO "stock_item" VALUES(29,10,6,4);
INSERT INTO "stock_item" VALUES(30,11,2,6);
INSERT INTO "stock_item" VALUES(31,11,3,12);
INSERT INTO "stock_item" VALUES(32,11,4,8);
INSERT INTO "stock_item" VALUES(33,12,3,7);
INSERT INTO "stock_item" VALUES(34,12,4,8);
INSERT INTO "stock_item" VALUES(35,12,5,5);
INSERT INTO "stock_item" VALUES(36,13,2,4);
INSERT INTO "stock_item" VALUES(37,13,3,6);
INSERT INTO "stock_item" VALUES(38,13,4,3);
INSERT INTO "stock_item" VALUES(39,14,6,4);
INSERT INTO "stock_item" VALUES(40,14,7,7);
INSERT INTO "stock_item" VALUES(41,14,8,6);
INSERT INTO "stock_item" VALUES(42,14,9,2);
INSERT INTO "stock_item" VALUES(43,15,5,0);
INSERT INTO "stock_item" VALUES(44,15,6,2);
INSERT INTO "stock_item" VALUES(45,15,7,1);
INSERT INTO "stock_item" VALUES(46,16,5,3);
INSERT INTO "stock_item" VALUES(47,16,6,4);
INSERT INTO "stock_item" VALUES(48,32,7,1);
INSERT INTO "stock_item" VALUES(49,16,7,2);
INSERT INTO "stock_item" VALUES(50,17,6,2);
INSERT INTO "stock_item" VALUES(51,17,7,1);
INSERT INTO "stock_item" VALUES(52,17,8,2);
INSERT INTO "stock_item" VALUES(53,18,6,7);
INSERT INTO "stock_item" VALUES(54,18,7,9);
INSERT INTO "stock_item" VALUES(55,18,8,6);
INSERT INTO "stock_item" VALUES(56,19,9,5);
INSERT INTO "stock_item" VALUES(57,19,10,8);
INSERT INTO "stock_item" VALUES(58,19,11,4);
INSERT INTO "stock_item" VALUES(59,20,5,0);
INSERT INTO "stock_item" VALUES(60,20,6,4);
INSERT INTO "stock_item" VALUES(61,21,4,2);
INSERT INTO "stock_item" VALUES(62,21,5,4);
INSERT INTO "stock_item" VALUES(63,21,6,7);
INSERT INTO "stock_item" VALUES(64,22,5,6);
INSERT INTO "stock_item" VALUES(65,19,24,2);
INSERT INTO "stock_item" VALUES(66,22,6,10);
INSERT INTO "stock_item" VALUES(67,22,7,4);
INSERT INTO "stock_item" VALUES(68,23,13,4);
INSERT INTO "stock_item" VALUES(69,23,14,7);
INSERT INTO "stock_item" VALUES(70,23,15,9);
INSERT INTO "stock_item" VALUES(71,23,16,6);
INSERT INTO "stock_item" VALUES(72,24,16,1);
INSERT INTO "stock_item" VALUES(73,24,17,1);
INSERT INTO "stock_item" VALUES(74,24,18,0);
INSERT INTO "stock_item" VALUES(75,25,14,5);
INSERT INTO "stock_item" VALUES(76,25,15,7);
INSERT INTO "stock_item" VALUES(77,25,16,3);
INSERT INTO "stock_item" VALUES(78,26,18,1);
INSERT INTO "stock_item" VALUES(79,26,19,2);
INSERT INTO "stock_item" VALUES(80,27,12,4);
INSERT INTO "stock_item" VALUES(81,27,13,6);
INSERT INTO "stock_item" VALUES(82,27,14,8);
INSERT INTO "stock_item" VALUES(83,28,17,5);
INSERT INTO "stock_item" VALUES(84,28,18,9);
INSERT INTO "stock_item" VALUES(85,28,19,6);
INSERT INTO "stock_item" VALUES(86,29,15,5);
INSERT INTO "stock_item" VALUES(87,29,16,9);
INSERT INTO "stock_item" VALUES(88,29,17,7);
INSERT INTO "stock_item" VALUES(89,30,20,3);
INSERT INTO "stock_item" VALUES(90,30,21,8);
INSERT INTO "stock_item" VALUES(91,30,22,5);
INSERT INTO "stock_item" VALUES(92,31,21,0);
INSERT INTO "stock_item" VALUES(93,31,22,1);
INSERT INTO "stock_item" VALUES(94,31,23,2);
INSERT INTO "stock_item" VALUES(95,5,8,NULL);
INSERT INTO "subcategory" VALUES(1,'Пуховики');
INSERT INTO "subcategory" VALUES(2,'Пальто');
INSERT INTO "subcategory" VALUES(3,'Плащи');
INSERT INTO "subcategory" VALUES(4,'Парки');
INSERT INTO "subcategory" VALUES(5,'Куртки');
INSERT INTO "users" VALUES(1,'Платонова','Марина','Евгеньевна','mplatonova',1);
INSERT INTO "users" VALUES(2,'Корнеев','Арсений','Львович','akorneev',1);
INSERT INTO "users" VALUES(3,'Синицына','Дарья','Андреевна','dsinitsyna',1);
INSERT INTO "users" VALUES(4,'Рогов','Павел','Денисович','progov',1);
INSERT INTO "users" VALUES(5,'Филатова','Кира','Сергеевна','kfilatova',2);
INSERT INTO "users" VALUES(6,'Сафронов','Ярослав','Олегович','ysafronov',2);
INSERT INTO "users" VALUES(7,'Маслова','Олеся','Викторовна','omaslova',2);
INSERT INTO "users" VALUES(8,'Зорин','Денис','Аркадьевич','dzorin',2);
INSERT INTO "users" VALUES(9,'Лапшина','Арина','Ильинична','alapshina',2);
INSERT INTO "users" VALUES(10,'Буров','Леонид','Игоревич','lburov',2);
INSERT INTO "users" VALUES(11,'Галкина','Нина','Алексеевна','ngalkina',2);
INSERT INTO "users" VALUES(12,'Елизарова','Софья','Матвеевна','selizarova',3);
INSERT INTO "users" VALUES(13,'Власов','Кирилл','Валерьевич','kvlasov',3);
INSERT INTO "users" VALUES(14,'Мельникова','Полина','Степановна','pmelnikova',3);
INSERT INTO "users" VALUES(15,'Лебедев','Роман','Григорьевич','rlebedev',3);
INSERT INTO "users" VALUES(16,'Белова','Алиса','Ильинична','abelova',3);
INSERT INTO "users" VALUES(17,'Юдина','Вероника','Максимовна','vyudina',3);
INSERT INTO "users" VALUES(18,'Власов','Константин','Павлович',NULL,3);
INSERT INTO "users" VALUES(19,'Селиванов','Михаил','Дмитриевич','mselivanov',3);
INSERT INTO "users" VALUES(20,'Барсукова','Инга','Романовна','ibarsukova',3);
INSERT INTO "users" VALUES(21,'Орехова','Алёна','Игоревна',NULL,3);
COMMIT;
