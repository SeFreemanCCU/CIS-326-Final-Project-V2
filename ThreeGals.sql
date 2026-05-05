use master;
go
drop database if exists ThreeGals;
go
create database ThreeGals;
go
use ThreeGals;
go

/* ===================== TABLES ===================== */

create table menu_items
(
    item_id int identity(1,1) primary key,
    slug_id varchar(100) not null unique,
    item_name varchar(100) not null,
    full_description varchar(1000),
    short_description varchar(255),
    price decimal(10,2) not null,
    category varchar(50) not null,
    image_name varchar(100),
    details_json nvarchar(max),
    tags_json nvarchar(max),
    calories int null,
    carbs int null,
    fat int null,
    sodium int null
);
go

create table orders
(
    order_id int identity(1,1) primary key,
    customer_name varchar(100) not null,
    order_time datetime not null default getdate(),
    order_type varchar(50) not null default 'Online',
    ticket_number int,
    [status] varchar(50) not null,
    total_amount decimal(10,2) not null
);
go

create table order_details
(
    order_detail_id int identity(1,1) primary key,
    order_id int not null foreign key references orders(order_id),
    item_id int not null foreign key references menu_items(item_id),
    quantity int not null,
    unit_price decimal(10,2) not null
);
go

create table feature_table
(
    item_id int not null foreign key references menu_items(item_id)
);
go

create table toppings
(
    topping_id int identity primary key,
    slug_id varchar(100) not null unique,
    topping_name varchar(100) not null,
    price decimal(10,2) not null default 0.00,
    category varchar(50) not null,
    image_name varchar(100),
    short_description varchar(255),
    full_description varchar(1000),
    details_json nvarchar(max),
    tags_json nvarchar(max),
    calories int null
);
go

create table topping_details
(
    topping_detail_id int identity primary key,
    topping_id int foreign key references toppings(topping_id),
    order_detail_id int foreign key references order_details(order_detail_id)
);
go

create table order_icons
(
    icon_id int identity primary key,
    icon_name varchar(50) not null,
    image_name varchar(100) not null,
    display_order int not null
);
go

/* ===================== DATA ===================== */

insert into menu_items
    (slug_id, item_name, price, category, image_name, short_description, full_description, details_json, tags_json)
values
    -- BURGERS
    ('classic-gal', 'Klassic Kenna Burger', 9.50, 'burgers', 'Klassic Kenna Burger.png', 'Double smashed patties, crisp lettuce, tomato, pickles, onion.', 'A balanced house burger with juicy beef, toasted bun, and the perfect amount of veggies.', '["One beef patty","Pickles, onion, lettuce, tomato","Served on toasted brioche"]', '["Best Seller","House Favorite","Kenna''s Favorite"]'),
    ('pb-gal', 'PB + Java Burger', 9.75, 'burgers', 'PBJava.jpg', 'Beef patty, peanut butter glaze, espresso BBQ, lettuce, jalapenos.', 'A bold sweet-and-savory burger featuring a juicy beef patty topped with creamy peanut butter and smoky espresso-infused BBQ sauce, balanced with crisp lettuce and a kick of jalapeno.', '["Beef patty","Peanut butter glaze","Espresso BBQ sause","Lettuce, jalapenos","Served on toasted brioche"]', '["A Coding Special","Fresh"]'),
    ('veg-gal', 'Vegitaidan Burger', 9.75, 'burgers', 'Vegitaidan Burger.jpg', 'Vegetarian patty, avocado, spinach, pickled onion, lemon aioli.', 'A fresh vegetarian option with creamy avocado and a bright finish.', '["Vegetarian patty","Avocado & spinach","Pickled red onion","Lemon aioli"]', '["Vegetarian","Fresh"]'),
    ('death-gal', 'Leviathan Burger', 23.75, 'burgers', 'Leviathan Burger.png', 'Four smash patties on 6 inch buns, avocado, lettuce, tomato, onion rings, pickles, bacon, and ketchup.', 'More meal than most people can survive. Includes triple batch of hot-honey fries.', '["Four smash patties","Avocado, lettuce, tomato","Onion rings, pickles, bacon","Hot-honey fries"]', '["Carnavore","Death by Burger"]'),
    ('han-gal', 'Classic Han Burger', 11.50, 'burgers', 'Classic Han Burger.png', 'Juicy beef patty, crisp lettuce, tomato, pickles, cucumber, onions, and house green sauce.', 'A balanced house burger with juicy beef, toasted gluten-free bun, and a bright green herb sauce that makes it stand out.', '["Juicy beef patty","Green herb sauce","Pickles, onion, tomato, cucumber, lettuce","Served on a tasty gluten-free bun"]', '["Allergy-Friendly","Hannah''s Favorite"]'),
    ('bacon-gal', 'Bacon Beach Burger', 12.50, 'burgers', 'Bacon Beach.png', 'Beef patty, crispy bacon, grilled pineapple, BBQ sauce, lettuce, tomato.', 'A tropical twist on a classic burger featuring a juicy beef patty stacked with crispy bacon, sweet grilled pineapple, and rich BBQ sauce.', '["Juicy beef patty","Crispy bacon","Grilled pineapple","BBQ sauce","Lettuce & tomato","Served on toasted brioche"]', '["Best Seller","House Favorite","Beachside Blast"]'),
    -- FRIES
    ('Regular-Fries', 'House Fries', 3.75, 'Fries', 'Regular Fries.png', 'House-cut, Crispy, Perfectly Seasoned.', 'Crispy, golden house-cut fries with a perfectly seasoned crunch and fluffy interior.', '["House Cut","Perfectly Seasoned","Comfort Food"]', '["Comfort Food","Fresh"]'),
    ('Cheesy-Fries', 'Cheesy Fries', 4.25, 'Fries', 'Cheese Fries.png', 'Crispy golden fries smothered in rich, melted cheese.', 'A comforting classic loaded with gooey cheese over hot, crispy fries.', '["Crispy house-cut fries","Melted cheddar cheese","Creamy, gooey texture","Served hot and fresh"]', '["Cheesy","Comfort Food"]'),
    ('Guaco-Fries', 'Guaco Gideon Fries', 4.75, 'Fries', 'Guaco Gideon.png', 'Crispy golden fries topped with fresh guacamole, zesty seasoning, and a bold burst of flavor.', 'A vibrant twist on a classic with creamy guacamole and zesty toppings.', '["Crispy house-cut fries","Fresh-made guacamole","Zesty seasoning","Served hot and fresh"]', '["Fresh","Savory"]'),
    ('Syler-Fries', 'Syler Sweet Potato Fries', 4.25, 'Fries', 'Syler Sweet Potato.jpg', 'Crispy sweet potato fries with a lightly caramelized exterior and soft center.', 'Perfectly fried sweet potato fries with natural sweetness and crunch.', '["Crispy sweet potato fries","Naturally sweet flavor","Lightly seasoned","Served hot and fresh"]', '["Sweet","Savory"]'),
    ('Seth-Fries', 'The Seth Specialty Fries', 6.25, 'Fries', 'The Seth.jpg', 'Loaded fries with jalapeños, bacon, and queso.', 'A house favorite loaded fry basket.', '["Crispy house-cut fries","Melted queso","Crispy bacon","Sliced jalapeños"]', '["House Favorite","Loaded"]'),
    -- DRINKS
    ('green-lemonade', 'Green Lemonade', 5.50, 'drinks', 'Greenlemonade.png', 'A refreshing blend of green tea, lemon, and natural sweeteners.', 'A revitalizing drink combining green tea and lemon.', '["Green tea","Lemon","Natural sweeteners"]', '["Fresh","House Favorite"]'),
    ('Soda', 'Soda', 2.75, 'drinks', 'Normal Soda.png', 'A refreshing beverage.', 'A refreshing soda with a crisp bright taste and bubbly texture.', '["Carbonated water","Artificial flavors","Artificial Sweeteners"]', '["Refreshment","Classic"]'),
    ('vanilla-milkshake', 'Drew-Nilla Shake', 7.50, 'drinks', 'Drew-nilla Shake.png', 'A blend of vanilla ice cream and milk.', 'A creamy milkshake made with rich ice cream and milk.', '["Ice cream","Milk","Vanilla"]', '["Indulgent","Classic"]'),
    ('chocolate-milkshake', 'Chocolate Shake', 7.50, 'drinks', 'Chocolate Shake.png', 'A flavorful blend of chocolate ice cream and milk.', 'A rich chocolate milkshake.', '["Chocolate ice cream","Milk","Chocolate syrup"]', '["Indulgent","Classic"]'),
    ('mint-milkshake', 'Mint Shake', 7.75, 'drinks', 'Mint Shake.png', 'A refreshing blend of mint and chocolate ice cream with milk.', 'A refreshing mint chocolate milkshake.', '["Mint ice cream","Chocolate ice cream","Milk"]', '["Indulgent","House Favorite"]'),
    -- HOT DOGS
    ('hot-dog', 'OG Hot Dog', 1.75, 'hot-dogs', 'hotdog.jpg', 'The original hot dog.', 'An original hot dog with cost efficient ingredients and unique flavor.', '["Meat","Bun","Toppings"]', '["Classic","Budget Friendly"]'),
    ('chillin-dylan-dog', 'Chillin Dylan Dog', 4.50, 'hot-dogs', 'Chillin Dylan Dog.png', 'Grilled hot dog with chili, cheese, onions.', 'A messy hearty chili dog.', '["Grilled hot dog","Warm chili","Shredded cheese","Diced onions","Toasted bun"]', '["Hearty","Loaded"]'),
    ('jalapeno-dog', 'Jalapeño Dog', 4.25, 'hot-dogs', 'Jalapeno Dog.png', 'Grilled hot dog with jalapeños and cheese.', 'A bold spicy hot dog.', '["Grilled hot dog","Sliced jalapeños","Melted cheese","Spicy sauce","Toasted bun"]', '["Spicy","Bold"]'),
    ('pickles-dog', 'Pickles Dog', 4.25, 'hot-dogs', 'Pickle Dog.png', 'Hot dog with pickles and tangy flavor.', 'A tangy twist loaded with pickles.', '["Grilled hot dog","Sliced pickles","Pickle relish","Mustard","Toasted bun"]', '["Tangy","Crunchy"]');

insert into feature_table
    (item_id)
values
    (1),
    (2),
    (3);
go


insert into toppings
    (slug_id, topping_name, price, category, image_name, short_description, full_description, details_json, tags_json, calories)
values
    -- CORE TOPPINGS
    ('Ketchup', 'Ketchup', 0.00, 'Toppings', 'ketchup.png', 'A tangy and savory condiment.', 'A classic ketchup that adds a perfect flavor to any dish.', '["Tomatoes","Vinegar","Sugar","Spices"]', '["Condiment","Classic"]', 20),
    ('Mustard', 'Mustard', 0.00, 'Toppings', 'mustard.png', 'A tangy and savory condiment.', 'A classic mustard that adds a tangy flavor to any dish.', '["Mustard seeds","Spices"]', '["Condiment","Classic"]', 10),
    ('Pickles', 'Pickles', 0.50, 'Toppings', 'pickles.png', 'A savory sliced pickle.', 'A classic pickled cucumber to add to any dish.', '["Cucumbers","Vinegar"]', '["Condiment","Classic"]', 5),
    ('Onions', 'Onions', 0.50, 'Toppings', 'onions.png', 'Sliced onions.', 'Fresh sliced onions to add a crisp and flavorful bite to any dish.', '["Onions"]', '["Condiment","Classic"]', 10),
    ('Lettuce', 'Lettuce', 0.50, 'Toppings', 'lettuce.png', 'Fresh lettuce leaves.', 'Crisp and fresh lettuce leaves to add a refreshing crunch to any dish.', '["Lettuce"]', '["Condiment","Fresh"]', 5),
    ('Tomato', 'Tomato', 0.50, 'Toppings', 'tomato.png', 'Sliced tomatoes.', 'Juicy and ripe sliced tomatoes to add a burst of flavor.', '["Tomatoes"]', '["Condiment","Fresh"]', 5),
    ('Bacon', 'Bacon', 1.50, 'Toppings', 'bacon.png', 'Crispy bacon strips.', 'Savory and crispy bacon strips to add a smoky flavor.', '["Pork","Salt","Spices"]', '["Condiment","Indulgent"]', 120),
    ('Avocado', 'Avocado', 1.75, 'Toppings', 'avocado.png', 'Creamy avocado slices.', 'Rich and creamy avocado slices for smooth texture.', '["Avocado"]', '["Condiment","Fresh"]', 80),
    ('Jalapenos', 'Jalapeños', 0.75, 'Toppings', 'jalapenos.png', 'Spicy jalapeño slices.', 'Fiery and flavorful jalapeño slices.', '["Jalapeños"]', '["Condiment","Spicy"]', 5),
    ('Green-Herb-Sauce', 'Green Herb Sauce', 0.50, 'Toppings', 'green_sauce.png', 'A vibrant green sauce made with fresh herbs.', 'A zesty and flavorful herb sauce.', '["Fresh herbs","Olive oil","Garlic","Lemon juice"]', '["Condiment","Fresh"]', 40),
    ('Cheese', 'Cheese', 0.75, 'Toppings', 'cheese.png', 'Melted cheese.', 'Rich and creamy melted cheese.', '["Cheese"]', '["Condiment","Indulgent"]', 110),
    ('BBQ-Sauce', 'BBQ Sauce', 0.50, 'Toppings', 'bbq.png', 'A smoky and tangy barbecue sauce.', 'A flavorful barbecue sauce with balanced taste.', '["Tomatoes","Vinegar","Sugar","Spices"]', '["Condiment","Savory"]', 45),
    ('Peanut-Butter-Glaze', 'Peanut Butter Glaze', 1.00, 'Toppings', 'pb.png', 'A sweet and savory peanut butter glaze.', 'Rich peanut butter glaze with balance.', '["Peanut butter","Honey","Soy sauce"]', '["Condiment","Sweet & Savory"]', 150),
    ('Espresso-BBQ-Sauce', 'Espresso BBQ Sauce', 1.00, 'Toppings', 'espresso_bbq.png', 'A bold espresso-infused BBQ sauce.', 'A robust BBQ sauce with espresso.', '["Tomatoes","Vinegar","Sugar","Espresso","Spices"]', '["Condiment","Bold"]', 50),
    -- BUNS / EXTRAS
    ('Gluten-Free-Bun', 'Gluten-Free Bun', 2.00, 'Toppings', 'gf_bun.png', 'A soft gluten-free bun.', 'A tasty gluten-free bun option.', '["Gluten-free flour","Yeast","Sugar","Salt"]', '["Bun","Gluten-Free"]', 150),
    ('Brioche-Bun', 'Brioche Bun', 1.50, 'Toppings', 'brioche.png', 'A soft and buttery brioche bun.', 'A rich and fluffy bun.', '["Flour","Butter","Eggs","Sugar","Yeast"]', '["Bun","Indulgent"]', 180),
    ('Lettuce-Wrap', 'Lettuce Wrap', 0.00, 'Toppings', 'lettuce_wrap.png', 'A fresh lettuce wrap.', 'A low-carb bun alternative.', '["Lettuce leaves"]', '["Bun","Low-Carb"]', 5),
    -- MIX-INS
    ('Chocolate-Syrup', 'Chocolate Syrup', 0.75, 'Mix-ins', 'chocolate.png', 'Sweet chocolate syrup.', 'A rich chocolate topping.', '["Chocolate","Milk","Sugar"]', '["Mix-in","Sweet"]', 70),
    ('Caramel-Syrup', 'Caramel Syrup', 0.75, 'Mix-ins', 'caramel.png', 'Sweet caramel syrup.', 'A rich caramel topping.', '["Caramel","Milk","Sugar"]', '["Mix-in","Sweet"]', 80),
    ('mixin-oreo', 'Oreo Crumbles', 1.00, 'Mix-ins', 'oreo.png', 'Crushed Oreo cookies.', 'Chocolatey crunch topping.', '["Oreo cookies"]', '["Mix-in","Classic"]', 120),
    ('mixin-banana', 'Fresh Banana', 1.00, 'Mix-ins', 'banana.png', 'Fresh banana slices.', 'Natural sweetness.', '["Banana"]', '["Mix-in","Fresh"]', 90),
    ('mixin-whipped-cream', 'Whipped Cream', 0.25, 'Mix-ins', 'whipped_cream.png', 'Light whipped cream.', 'A fluffy topping.', '["Cream"]', '["Mix-in","Classic"]', 80);
go

insert into order_icons
    (icon_name, image_name, display_order)
values
    ('Burger', 'burger_icon.png', 1),
    ('Dog', 'dog_icon.png', 2),
    ('Fries', 'fries_icon.png', 3),
    ('Drink', 'drink_icon.png', 4),
    ('Shake', 'shake_icon.png', 5);
go

/* ===================== TEST ORDERS ===================== */
insert into orders
    (customer_name, order_time, status, total_amount)
values
    ('John Doe', getdate(), 'Completed', 14.98);

declare @order1 int = scope_identity();

insert into order_details
    (order_id, item_id, quantity, unit_price)
values
    (@order1, 2, 1, 9.99),
    (@order1, 7, 1, 4.99);

insert into orders
    (customer_name, order_time, status, total_amount)
values
    ('Jane Smith', dateadd(minute, -30, getdate()), 'Processing', 27.47);

declare @order2 int = scope_identity();

insert into order_details
    (order_id, item_id, quantity, unit_price)
values
    (@order2, 5, 2, 10.49),
    (@order2, 8, 1, 6.49);

insert into orders
    (customer_name, order_time, status, total_amount)
values
    ('Hungry Bob', dateadd(hour, -1, getdate()), 'Completed', 17.47);

declare @order3 int = scope_identity();

insert into order_details
    (order_id, item_id, quantity, unit_price)
values
    (@order3, 6, 1, 5.49),
    (@order3, 8, 1, 5.49),
    (@order3, 9, 1, 6.49);

go

/* ===================== VIEWS ===================== */

-- STANDARD DESCRIPTION
create or alter view StandardDescription
as
    select
        mi.slug_id as id,
        mi.item_name as [name],
        mi.price as price,
        mi.category as category,
        mi.image_name as [image],
        short_description as shortDescription,
        mi.full_description as [description],
        mi.calories as calories,
        mi.carbs as carbs,
        mi.fat as fat,
        mi.sodium as sodium
    from feature_table ft
        join menu_items mi on ft.item_id=mi.item_id;
go

-- NEW SHORT DESCRIPTION VIEW
create view ShortDescription
as
    select
        mi.category as Category,
        mi.item_name as [Name],
        mi.price as Price,
        mi.calories as Calories,
        left(mi.[full_description], 50) as ShortDescription,
        mi.image_name as ImageName
    from menu_items mi;
go

/* ===================== PROCEDURES ===================== */

create procedure FeaturedMenu
as
begin
    select sd.*
    from feature_table ft
        join menu_items mi on mi.item_id = ft.item_id
        join StandardDescription sd on sd.Name = mi.item_name;
end;
go

create procedure OverviewMenu
as
begin
    select distinct category Category, image_name ImageName
    from menu_items;
end;
go

create procedure BurgersMenu
as
begin
    select *
    from StandardDescription
    where Category = 'Burger'
    order by [Name];
end;
go

create procedure BurgerSpecificToppings
as
begin
    select category Category, topping_name ToppingName, image_name ImageName, calories Calories
    from toppings
    where category = 'Burger'
    order by topping_name;
end;
go

create procedure DogsMenu
as
begin
    select *
    from StandardDescription
    where Category = 'Dog'
    order by Name;
end;
go

create procedure DogsSpecificToppings
as
begin
    select category, topping_name, image_name, calories
    from toppings
    where category = 'Dog'
    order by topping_name;
end;
go

create procedure DrinksMenu
as
begin
    select *
    from StandardDescription
    where Category = 'Drink'
    order by [Name];
end;
go

create procedure FriesMenu
as
begin
    select *
    from StandardDescription
    where Category = 'Fries'
    order by [Name];
end;
go

create procedure ShakesMenu
as
begin
    select *
    from StandardDescription
    where Category = 'Shake'
    order by [Name];
end;
go

create procedure ShakesSpecificToppings
as
begin
    select category Category, topping_name ToppingName, image_name ImageName, calories Calories
    from toppings
    where category = 'Shake'
    order by topping_name;
end;
go

create procedure OrderIcons
as
begin
    select icon_name IconName, image_name ImageName
    from order_icons
    order by display_order;
end;
go

create procedure OrderBurger
as
begin
    select *
    from ShortDescription
    where Category = 'Burger'
    order by [Name];
end;
go

create procedure OrderDog
as
begin
    select *
    from ShortDescription
    where Category = 'Dog'
    order by [Name];
end;
go

create procedure OrderFries
as
begin
    select *
    from ShortDescription
    where Category = 'Fries'
    order by [Name];
end;
go

create procedure OrderDrink
as
begin
    select *
    from ShortDescription
    where Category = 'Drink'
    order by [Name];
end;
go

create procedure OrderShake
as
begin
    select *
    from ShortDescription
    where Category = 'Shake'
    order by [Name];
end;
go

create or alter procedure OrderSummary
    @order_id int
as
begin
    select
        o.order_type as Kind,
        o.customer_name as [Name],
        string_agg(concat(od.quantity, 'x ', mi.item_name), ', ') as ItemString,
        concat('$', o.total_amount) as TotalString
    from orders o
        join order_details od on o.order_id = od.order_id
        join menu_items mi on od.item_id = mi.item_id
    where o.order_id = @order_id
    group by o.order_id, o.order_type, o.customer_name, o.total_amount;
end;
go

create or alter procedure OrderDetail
    @order_id int
as
begin
    select
        o.order_type as Kind,
        o.customer_name as [Name],
        concat(
            string_agg(concat(od.quantity, 'x ', mi.item_name), ', '), 
            ' | Status: ', o.[status], 
            ' | Date: ', convert(varchar, o.order_time, 120)
        ) as [String Information]
    from orders o
        join order_details od on o.order_id = od.order_id
        join menu_items mi on od.item_id = mi.item_id
    where o.order_id = @order_id
    group by o.order_id, o.order_type, o.customer_name, o.[status], o.order_time;
end;
go

create procedure SetupFeaturedItems
    @items varchar(max)
as
begin
    if @items is null or ltrim(rtrim(@items)) = ''
        return;

    delete from feature_table;

    insert into feature_table
        (item_id)
    select mi.item_id
    from string_split(@items, ',') s
        join menu_items mi
        on ltrim(rtrim(s.value)) = mi.item_name;
end;
go

create sequence AssignTicket
    start with 1
    increment by 1
    minvalue 1
    maxvalue 99
    cycle
;
go

create or alter procedure MakeNewOrder
    @order_id int,
    @item_status varchar(30)
as
begin
    set nocount on;

    insert into orders
        (order_id, status, order_time, ticket_number, total_amount, customer_name)
    values
        (@order_id, @item_status, getdate(), next value for AssignTicket, 0.00, 'Unknown');
end;
go
create or alter procedure AddMenuItem
    @order_id int,
    @identifier varchar(100),
    -- can be slug_id or item_name
    @quantity int,
    @toppings varchar(max)
-- expanded to handle more toppings
as
begin
    set nocount on;

    declare @item_id int;
    declare @unit_price decimal(10,2);
    declare @new_order_detail_id int;

    -- look up item by slug_id first, then fallback to item_name
    select @item_id = item_id, @unit_price = price
    from menu_items
    where slug_id = @identifier or item_name = @identifier;

    if @item_id is null
    begin
        raiserror('error: menu item not found.', 16, 1);
        return;
    end

    -- record the line item
    insert into order_details
        (order_id, item_id, quantity, unit_price)
    values
        (@order_id, @item_id, @quantity, @unit_price);

    set @new_order_detail_id = scope_identity();

    -- process toppings if provided
    if @toppings is not null and @toppings <> 'none' and ltrim(rtrim(@toppings)) <> ''
    begin
        insert into topping_details
            (order_detail_id, topping_id)
        select @new_order_detail_id, t.item_id
        -- assuming toppings are also in menu_items or a similar table
        from string_split(@toppings, ',') s
            join menu_items t on ltrim(rtrim(s.value)) = t.item_name
        where t.category = 'toppings';
    end

    -- return the current state of the order
    select
        od.order_id,
        od.order_detail_id as order_line_id,
        mi.slug_id,
        mi.item_name,
        od.quantity,
        mi.price as unit_price,
        (od.quantity * mi.price) as line_total
    from order_details od
        join menu_items mi on od.item_id = mi.item_id
    where od.order_id = @order_id;
end;
go

create or alter procedure StartOrder
    @customer_name varchar(100)
as
begin
    set nocount on;

    declare @new_order_id int;
    declare @current_ticket int = next value for AssignTicket;

    select @new_order_id = isnull(max(order_id), 0) + 1
    from Orders;

    insert into orders
        (order_id, customer_name, status, order_time, ticket_number, total_amount)
    values
        (@new_order_id, @customer_name, 'Open', getdate(), @current_ticket, 0.00);

    select
        o.order_id       as order_id,
        o.ticket_number  as Ticket,
        o.status         as OrderStatus,
        o.order_time     as OrderStarted,
        o.customer_name  as CustomerName
    from orders o
    where o.order_id = @new_order_id;
end;
Go

create or alter procedure GetOrders
as
begin
    set nocount on;

    select
        order_id as OrderNumber,
        ticket_number as Ticket,
        order_time as [Date],
        [status] as [Status]
    from orders
    order by order_time desc;
end;
go

create or alter procedure FullMenu
as
begin
    set nocount on;

    select
        slug_id                       as id,
        item_name                     as [name],
        price                         as price,
        category                      as category,
        image_name                    as [image],
        short_description             as shortDescription,
        full_description              as [description],
        JSON_QUERY(details_json)      as details,
        JSON_QUERY(tags_json)         as tags,
        calories                      as calories,
        carbs                         as carbs,
        fat                           as fat,
        sodium                        as sodium
    from menu_items
    order by 
        case category
            when 'burgers'   then 1
            when 'hot-dogs'  then 2
            when 'Fries'     then 3
            when 'drinks'    then 4
            when 'Toppings'  then 5
            when 'Mix-ins'   then 6
            else 7
        end,
        name;
end;
go

create or alter procedure AllToppings
as
begin
    set nocount on;

    select
        slug_id as id,
        topping_name as name,
        price as price,
        category as category,
        image_name as image,
        short_description as shortDescription,
        full_description as description,
        JSON_QUERY(details_json) as details,
        JSON_QUERY(tags_json) as tags,
        calories as calories
    from toppings
    order by
        case category
            when 'Toppings' then 1
            when 'Mix-ins' then 2
            else 3
        end,
        name;
end;
go

create or alter procedure AllMixIns
as
begin
    set nocount on;

    select
        slug_id as id,
        topping_name as name,
        price as price,
        category as category,
        image_name as image,
        short_description as shortDescription,
        full_description as description,
        JSON_QUERY(details_json) as details,
        JSON_QUERY(tags_json) as tags,
        calories as calories
    from toppings
    where category like 'Mix-ins'
    order by name;
end;
go

---------------------------------------------------------------------------
--------------------- SECURITY PROCEDURES ---------------------		
-- Begin with Logins
BEGIN TRY
	DROP LOGIN Cook
END TRY
BEGIN CATCH
END CATCH
BEGIN TRY
	DROP LOGIN Ser
END TRY
BEGIN CATCH
END CATCH
BEGIN TRY
	DROP LOGIN Cass
END TRY
BEGIN CATCH
END CATCH
BEGIN TRY
	DROP LOGIN Manny
END TRY
BEGIN CATCH
END CATCH
BEGIN TRY
	DROP LOGIN Sam
END TRY
BEGIN CATCH
END CATCH
GO

-- Empty Roles
BEGIN TRY
	ALTER ROLE [Cooks] DROP MEMBER Cook
END TRY
BEGIN CATCH
END CATCH
BEGIN TRY
	ALTER ROLE [Servers] DROP MEMBER Ser
END TRY
BEGIN CATCH
END CATCH
BEGIN TRY
	ALTER ROLE [Cashiers] DROP MEMBER Cass
END TRY
BEGIN CATCH
END CATCH
BEGIN TRY
	ALTER ROLE [Servers] DROP MEMBER [Managers]
END TRY
BEGIN CATCH
END CATCH
BEGIN TRY
	ALTER ROLE [Cashiers] DROP MEMBER [Managers]
END TRY
BEGIN CATCH
END CATCH
BEGIN TRY
	ALTER ROLE [Managers] DROP MEMBER Manny
END TRY
BEGIN CATCH
END CATCH
BEGIN TRY
	ALTER ROLE [Owners] DROP MEMBER Sam
END TRY
BEGIN CATCH
END CATCH
GO

-- Drop Roles
DROP ROLE IF EXISTS Cooks
DROP ROLE IF EXISTS [Servers]
DROP ROLE IF EXISTS Cashiers
DROP ROLE IF EXISTS Managers
DROP ROLE IF EXISTS Owners
-- Drop users
DROP USER IF EXISTS Cook
DROP USER IF EXISTS Ser
DROP USER IF EXISTS Cass
DROP USER IF EXISTS Manny
DROP USER IF EXISTS Sam
GO

-- Creating logins/users
CREATE LOGIN Cook WITH PASSWORD = 'pass'
CREATE LOGIN Ser WITH PASSWORD = 'pass'
CREATE LOGIN Cass WITH PASSWORD = 'pass'
CREATE LOGIN Manny WITH PASSWORD = 'pass'
CREATE LOGIN Sam WITH PASSWORD = 'pass'
GO

CREATE USER Cook FROM LOGIN Cook
CREATE USER Ser FROM LOGIN Ser
CREATE USER Cass FROM LOGIN Cass
CREATE USER Manny FROM LOGIN Manny
CREATE USER Sam FROM LOGIN Sam
GO

CREATE ROLE [Cooks]
CREATE ROLE [Servers]
CREATE ROLE [Cashiers]
CREATE ROLE [Managers]
CREATE ROLE [Owners]
GO

ALTER ROLE [Cooks] ADD MEMBER Cook
ALTER ROLE [Servers] ADD MEMBER Ser
ALTER ROLE [Cashiers] ADD MEMBER Cass
ALTER ROLE [Servers] ADD MEMBER [Managers]
ALTER ROLE [Cashiers] ADD MEMBER [Managers]
ALTER ROLE [Managers] ADD MEMBER Manny
ALTER ROLE [Owners] ADD MEMBER Sam
GO

GRANT execute, select to [Cooks]
GRANT update ON orders([status]) TO [Cooks]
DENY insert to [Cooks]
GRANT execute, select to [Servers]
GRANT insert, update ON orders TO [Servers]
GRANT insert, update ON order_details TO [Servers]
GRANT insert, update ON topping_details TO [Servers]
GRANT execute, select to [Cashiers]
GRANT insert, update to [Cashiers]
DENY insert, update ON orders TO [Cashiers]
GRANT execute, select to [Managers]
GRANT delete to [Managers]
GRANT execute, select to [Owners]
DENY insert, update TO [Owners]
GO