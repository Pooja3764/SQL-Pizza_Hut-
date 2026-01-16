-- Q1: Retrieve the total number of orders placed.
Select Count(*) from orders
-- Ans: 21350

-- Q2: Calculate the total revenue generated from pizza sales.
-- Here we need product of qty(From order_details table) and price(From pizzas table) and then sum
-- Here we will use join

Select Round(sum(order_details.quantity * pizzas.price),2) As Revenue
from
order_details join pizzas
on pizzas.pizza_id = order_details.pizza_id;

-- Q3: List the top 5 most ordered pizza types along with their quantities.
Select pizza_types.name, pizzas.price
from pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
Order by pizzas.price desc limit 1;

-- Ans: The Greek Pizza = 35.95

-- Q4: List the top 5 most ordered pizza types along with their quantities.

Select pizzas.size, count(order_details.order_details_id) as Number_of_Orders
from pizzas join order_details
on pizzas.pizza_id = order_details.pizza_id
group by pizzas.size 
Order by Number_of_Orders desc;

-- Ans: l (size)

-- List the top 5 most ordered pizza types along with their quantities.

Select pizza_types.name , sum(order_details.quantity) as S_of_Quantity from
pizza_types join pizzas
on  pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details on
order_details.pizza_id = pizzas.pizza_id
group by pizza_types.name
order by S_of_Quantity desc limit 5;





