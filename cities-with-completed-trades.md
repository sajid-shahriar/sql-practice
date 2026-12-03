This is the same question as problem #2 in the SQL Chapter of [Ace the Data Science Interview](https://amzn.to/3kF79Fx)!

Assume you're given the tables containing completed trade orders and user details in a Robinhood trading system.

Write a query to retrieve the top three cities that have the highest number of completed trade orders listed in descending order. Output the city name and the corresponding number of completed trade orders.

### `trades` Table:

| Column Name | Type |
| --- | --- |
| order\_id | integer |
| user\_id | integer |
| quantity | integer |
| status | string ('Completed', 'Cancelled') |
| date | timestamp |
| price | decimal (5, 2) |

### `trades` Example Input:

| order\_id | user\_id | quantity | status | date | price |
| --- | --- | --- | --- | --- | --- |
| 100101 | 111 | 10 | Cancelled | 08/17/2022 12:00:00 | 9.80 |
| 100102 | 111 | 10 | Completed | 08/17/2022 12:00:00 | 10.00 |
| 100259 | 148 | 35 | Completed | 08/25/2022 12:00:00 | 5.10 |
| 100264 | 148 | 40 | Completed | 08/26/2022 12:00:00 | 4.80 |
| 100305 | 300 | 15 | Completed | 09/05/2022 12:00:00 | 10.00 |
| 100400 | 178 | 32 | Completed | 09/17/2022 12:00:00 | 12.00 |
| 100565 | 265 | 2 | Completed | 09/27/2022 12:00:00 | 8.70 |

### `users` Table:

| Column Name | Type |
| --- | --- |
| user\_id | integer |
| city | string |
| email | string |
| signup\_date | datetime |

### `users` Example Input:

| user\_id | city | email | signup\_date |
| --- | --- | --- | --- |
| 111 | San Francisco | [rrok10@gmail.com](mailto:rrok10@gmail.com) | 08/03/2021 12:00:00 |
| 148 | Boston | [sailor9820@gmail.com](mailto:sailor9820@gmail.com) | 08/20/2021 12:00:00 |
| 178 | San Francisco | [harrypotterfan182@gmail.com](mailto:harrypotterfan182@gmail.com) | 01/05/2022 12:00:00 |
| 265 | Denver | [shadower\_@hotmail.com](mailto:shadower_@hotmail.com) | 02/26/2022 12:00:00 |
| 300 | San Francisco | [houstoncowboy1122@hotmail.com](mailto:houstoncowboy1122@hotmail.com) | 06/30/2022 12:00:00 |

### Example Output:

| city | total\_orders |
| --- | --- |
| San Francisco | 3 |
| Boston | 2 |
| Denver | 1 |

In the given dataset, San Francisco has the highest number of completed trade orders with 3 orders. Boston holds the second position with 2 orders, and Denver ranks third with 1 order.