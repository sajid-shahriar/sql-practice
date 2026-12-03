Assume you're given two tables containing data about Facebook Pages and their respective likes (as in "Like a Facebook Page").

Write a query to return the IDs of the Facebook pages that have zero likes. The output should be sorted in ascending order based on the page IDs.

### `pages` Table:

| **Column Name** | **Type** |
| --- | --- |
| page\_id | integer |
| page\_name | varchar |

### `pages` Example Input:

| **page\_id** | **page\_name** |
| --- | --- |
| 20001 | SQL Solutions |
| 20045 | Brain Exercises |
| 20701 | Tips for Data Analysts |

### `page_likes` Table:

| **Column Name** | **Type** |
| --- | --- |
| user\_id | integer |
| page\_id | integer |
| liked\_date | datetime |

### `page_likes` Example Input:

| **user\_id** | **page\_id** | **liked\_date** |
| --- | --- | --- |
| 111 | 20001 | 04/08/2022 00:00:00 |
| 121 | 20045 | 03/12/2022 00:00:00 |
| 156 | 20001 | 07/25/2022 00:00:00 |

### Example Output:

| **page\_id** |
| --- |
| 20701 |

The dataset you are querying against may have different input & output - **this is just an example**!