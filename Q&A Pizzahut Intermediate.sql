-- Intermediate:
-- Q6:- Join the necessary tables 
-- to find the total quantity of each pizza category ordered.
Select pizza_types.category, sum(order_details.quantity) as Quant from
pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details
on order_details.pizza_id = pizzas.pizza_id
group by pizza_types.category;

-- Q7:- Determine the distribution of orders by hour of the day.

Select * from orders
select hour(order_time) from orders

Select hour(order_time) as Hours, count(order_id) as order_count from
orders
group by hour(order_time);

-- Q8:- Join relevant tables to find the category-wise distribution of pizzas.
Select category, count(name) from pizza_types
group by category;

-- Q9:- Group the orders by date and calculate the average number of pizzas ordered per day.

Select orders.order_date, sum(order_details.quantity) from
orders join order_details
on orders.order_id = order_details.order_id
group by orders.order_date;


Select round(avg (quantity),0) from
(Select orders.order_date, sum(order_details.quantity) as quantity from
orders join order_details
on orders.order_id = order_details.order_id
group by orders.order_date) as input_data


-- Q10:- Determine the top 3 most ordered pizza types based on revenue.

Select pizza_types.name, 
sum(order_details.quantity*pizzas.price) as revenue from
pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details
on order_details.pizza_id = pizzas.pizza_id
group by pizza_types.name
order by revenue desc limit 3;
