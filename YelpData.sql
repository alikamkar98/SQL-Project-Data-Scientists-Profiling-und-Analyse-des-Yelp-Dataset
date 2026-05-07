Data Scientist Role Play: Profiling and Analyzing the Yelp Dataset Coursera Worksheet

This is a 2-part assignment. In the first part, you are asked a series of questions that will help you profile and understand the data just like a data scientist would. For this first part of the assignment, you will be assessed both on the correctness of your findings, as well as the code you used to arrive at your answer. You will be graded on how easy your code is to read, so remember to use proper formatting and comments where necessary.

In the second part of the assignment, you are asked to come up with your own inferences and analysis of the data for a particular research question you want to answer. You will be required to prepare the dataset for the analysis you choose to do. As with the first part, you will be graded, in part, on how easy your code is to read, so use proper formatting and comments to illustrate and communicate your intent as required.

For both parts of this assignment, use this "worksheet." It provides all the questions you are being asked, and your job will be to transfer your answers and SQL coding where indicated into this worksheet so that your peers can review your work. You should be able to use any Text Editor (Windows Notepad, Apple TextEdit, Notepad ++, Sublime Text, etc.) to copy and paste your answers. If you are going to use Word or some other page layout application, just be careful to make sure your answers and code are lined appropriately.
In this case, you may want to save as a PDF to ensure your formatting remains intact for you reviewer.



Part 1: Yelp Dataset Profiling and Understanding

1. Profile the data by finding the total number of records for each of the tables below:
	
i. Attribute table =
ii. Business table =
iii. Category table =
iv. Checkin table =
v. elite_years table =
vi. friend table = 
vii. hours table =
viii. photo table = 
ix. review table = 
x. tip table = 
xi. user table =
	

Answer:
SELECT COUNT(*) AS Attribute_count
FROM Attribute;

SELECT COUNT(*) AS Business_count
FROM Business;

SELECT COUNT(*) AS Category_count
FROM Category;

SELECT COUNT(*) AS Checkin_count
FROM Checkin;

SELECT COUNT(*) AS Elite_years_count
FROM elite_years;

SELECT COUNT(*) AS Friend_count
FROM Friend;

SELECT COUNT(*) AS Hours_count
FROM Hours;

SELECT COUNT(*) AS Photo_count
FROM Photo;

SELECT COUNT(*) AS Review_count
FROM Review;

SELECT COUNT(*) AS Tip_count
FROM Tip;

SELECT COUNT(*) AS User_count
FROM User;


2. Find the total distinct records by either the foreign key or primary key for each table. If two foreign keys are listed in the table, please specify which foreign key.

i. Business =
ii. Hours =
iii. Category =
iv. Attribute =
v. Review =
vi. Checkin = 
vii. Photo =
viii. Tip = 
ix. User = 
x. Friend = 
xi. Elite_years =

Note: Primary Keys are denoted in the ER-Diagram with a yellow key icon.	

Answer:
SELECT COUNT(DISTINCT id) AS Business_unique
FROM Business;

SELECT COUNT(DISTINCT business_id) AS Hours_unique
FROM Hours;

SELECT COUNT(DISTINCT business_id) AS Category_unique
FROM Category;

SELECT COUNT(DISTINCT business_id) AS Attribute_unique
FROM Attribute;

SELECT COUNT(DISTINCT id) AS Review_unique
FROM Review;

SELECT COUNT(DISTINCT business_id) AS Checkin_unique
FROM Checkin;

SELECT COUNT(DISTINCT id) AS Photo_unique
FROM Photo;

SELECT COUNT(DISTINCT user_id) AS Tip_unique
FROM Tip;

SELECT COUNT(DISTINCT id) AS User_unique
FROM User;

SELECT COUNT(DISTINCT user_id) AS Friend_unique
FROM Friend;

SELECT COUNT(DISTINCT user_id) AS Elite_years_unique
FROM Elite_years;


3. Are there any columns with null values in the Users table? Indicate "yes," or "no."

	Answer:
	"no."
	
	SQL code used to arrive at answer:
	
	SELECT
		COUNT(*) - COUNT(id) AS id_nulls,
		COUNT(*) - COUNT(name) AS name_nulls,
		COUNT(*) - COUNT(review_count) AS review_count_nulls,
		COUNT(*) - COUNT(yelping_since) AS yelping_since_nulls,
		COUNT(*) - COUNT(useful) AS useful_nulls,
		COUNT(*) - COUNT(funny) AS funny_nulls,
		COUNT(*) - COUNT(cool) AS cool_nulls,
		COUNT(*) - COUNT(fans) AS fans_nulls,
		COUNT(*) - COUNT(average_stars) AS average_stars_nulls
	FROM user;

	
4. For each table and column listed below, display the smallest (minimum), largest (maximum), and average (mean) value for the following fields:

	i. Table: Review, Column: Stars
	
		min:1		max:5	avg:3.7082
		
	ii. Table: Business, Column: Stars
	
		min:1.0		max:5.0		avg:3.6549
	
	iii. Table: Tip, Column: Likes
	
		min: 0		max: 2		avg: 0.0144
	
	iv. Table: Checkin, Column: Count
	
		min:1		max:53		avg:1.9414

	
	v. Table: User, Column: Review_count
	
		min: 0		max: 2000		avg: 24.2995



5. List the cities with the most reviews in descending order:

	SQL code used to arrive at answer:
SELECT city, review_count
FROM Business
ORDER BY review_count DESC;	
	
	Copy and Paste the Result Below:
	
+------------+--------------+
| city       | review_count |
+------------+--------------+
| Las Vegas  |         3873 |
| Montréal   |         1757 |
| Gilbert    |         1549 |
| Las Vegas  |         1410 |
| Las Vegas  |         1389 |
| Las Vegas  |         1252 |
| Las Vegas  |         1116 |
| Las Vegas  |         1084 |
| Las Vegas  |          961 |
| Gilbert    |          902 |
| Las Vegas  |          864 |
| Scottsdale |          823 |
| Las Vegas  |          821 |
| Las Vegas  |          786 |
| Henderson  |          785 |
| Toronto    |          778 |
| Las Vegas  |          768 |
| Las Vegas  |          758 |
| Scottsdale |          726 |
| Cleveland  |          723 |
| Las Vegas  |          720 |
| Charlotte  |          715 |
| Phoenix    |          711 |
| Las Vegas  |          706 |
| Phoenix    |          700 |
+------------+--------------+
(Output limit exceeded, 25 of 10000 total rows shown)
	
6. Find the distribution of star ratings to the business in the following cities:

i. Avon

SQL code used to arrive at answer:
SELECT stars, COUNT(name) AS count
FROM Business
WHERE city = 'Avon'
GROUP BY stars;

Copy and Paste the Resulting Table Below (2 columns – star rating and count):
+-------+-------+
| stars | count |
+-------+-------+
|   1.5 |     1 |
|   2.5 |     2 |
|   3.5 |     3 |
|   4.0 |     2 |
|   4.5 |     1 |
|   5.0 |     1 |
+-------+-------+

ii. Beachwood

SQL code used to arrive at answer:

SELECT stars, COUNT(name) AS count
FROM Business
WHERE city = 'Beachwood'
GROUP BY stars;

Copy and Paste the Resulting Table Below (2 columns – star rating and count):
+-------+-------+
| stars | count |
+-------+-------+
|   2.0 |     1 |
|   2.5 |     1 |		


7. Find the top 3 users based on their total number of reviews:
		
	SQL code used to arrive at answer:
Select name, id, review_count
From user
order by review_count
limit 3;
		
	Copy and Paste the Result Below:
+--------+------------------------+--------------+
| name   | id                     | review_count |
+--------+------------------------+--------------+
| Gerald | -G7Zkl1wIWBBmD0KRy_sCw |         2000 |
| Sara   | -3s52C4zL_DHRK0ULG6qtg |         1629 |
| Yuri   | -8lbUNlXVSoXqaRRiHiSNg |         1339 |
+--------+------------------------+--------------+


8. Does posing more reviews correlate with more fans?

SELECT name, review_count, fans
FROM User
ORDER BY review_count DESC;
Reset
+-----------+--------------+------+
| name      | review_count | fans |
+-----------+--------------+------+
| Gerald    |         2000 |  253 |
| Sara      |         1629 |   50 |
| Yuri      |         1339 |   76 |
| .Hon      |         1246 |  101 |
| William   |         1215 |  126 |

	Please explain your findings and interpretation of the results:
	No, posting more reviews does not correlate with more fans. Looking at the data,
	Gerald has the most reviews (2000) but only 253 fans, while Mimi has nearly half
	the reviews (968) yet leads with 497 fans. More reviews doesn't mean more fans
	other factors like review quality likely matter more

	
9. Are there more reviews with the word "love" or with the word "hate" in them?

	Answer: love
+------------+------------+
| love_count | hate_count |
+------------+------------+
|       1780 |        232 |
+------------+------------+
	
	SQL code used to arrive at answer:

	SELECT 
    (SELECT COUNT(*) FROM review WHERE text LIKE '%love%') AS love_count,
    (SELECT COUNT(*) FROM review WHERE text LIKE '%hate%') AS hate_count;
	
	10. Find the top 10 users with the most fans:

		SQL code used to arrive at answer:
SELECT name, fans
FROM User
ORDER BY fans DESC
LIMIT 10;		
		
		Copy and Paste the Result Below:

	+-----------+------+
| name      | fans |
+-----------+------+
| Amy       |  503 |
| Mimi      |  497 |
| Harald    |  311 |
| Gerald    |  253 |
| Christine |  173 |
| Lisa      |  159 |
| Cat       |  133 |
| William   |  126 |
| Fran      |  124 |
| Lissa     |  120 |
+-----------+------+
		

Part 2: Inferences and Analysis

1. Pick one city and category of your choice and group the businesses in that city or category by their overall star rating. Compare the businesses with 2-3 stars to the businesses with 4-5 stars and answer the following questions. Include your code.
	
i. Do the two groups you chose to analyze have a different distribution of hours?

Yes. Wingstop (2-3 stars) is open from 11:00-0:00 (midnight) every day, while the 4-5 star restaurants have shorter hours — Big Wong closes at 23:00 and Jacques Cafe closes even earlier at 20:00 (14:00 on Sundays). So
 lower-rated restaurants stay open later while higher-rated ones have more limited hours.
ii. Do the two groups you chose to analyze have a different number of reviews?
   Yes. Big Wong Restaurant (4 stars) has 768 reviews and Jacques Cafe (4 stars) has 168 reviews, while Wingstop (3 stars) has only 123 reviews. The higher-rated restaurants tend to have more reviews.      
         
iii. Are you able to infer anything from the location data provided between these two groups? Explain.
Yes. The businesses are in different postal codes — Wingstop is in 89103, Big Wong in 89146, and Jacques Cafe in 89134. They are spread across different areas of Las Vegas, so no strong location pattern can be confirmed from this limited data alone.
SQL code used for analysis:

SELECT 
    b.name,
    b.stars,
    b.review_count,
    b.address,
    b.postal_code,
    h.hours,
    CASE 
        WHEN b.stars BETWEEN 2 AND 3 THEN '2-3 stars'
        WHEN b.stars BETWEEN 4 AND 5 THEN '4-5 stars'
    END AS star_group
FROM Business b
JOIN Category c ON b.id = c.business_id
JOIN Hours h ON b.id = h.business_id
WHERE b.city = 'Las Vegas'
AND c.category = 'Restaurants'
AND (b.stars BETWEEN 2 AND 3 OR b.stars BETWEEN 4 AND 5)
ORDER BY b.stars;		
		
2. Group business based on the ones that are open and the ones that are closed. What differences can you find between the ones that are still open and the ones that are closed? List at least two differences and the SQL code you used to arrive at your answer.
		
i. Difference 1:
          Average Star Rating
Open businesses (is_open=1) have a slightly higher average star rating (3.68) compared to closed businesses (3.52), suggesting that better-rated businesses are more likely to stay open.
         
ii. Difference 2:
 Average Reviews
Open businesses have significantly more average reviews (31.76) than closed businesses (23.20), indicating that more engaged/popular businesses tend to remain open.        
         
         
SQL code used for analysis:
SELECT 
    is_open,
    COUNT(*) AS total_businesses,
    AVG(stars) AS avg_stars,
    AVG(review_count) AS avg_reviews
FROM Business
GROUP BY is_open;
	
	
3. For this last part of your analysis, you are going to choose the type of analysis you want to conduct on the Yelp dataset and are going to prepare the data for analysis.

Ideas for analysis include: Parsing out keywords and business attributes for sentiment analysis, clustering businesses to find commonalities or anomalies between them, predicting the overall star rating for a business, predicting the number of fans a user will have, and so on. These are just a few examples to get you started, so feel free to be creative and come up with your own problem you want to solve. Provide answers, in-line, to all of the following:
	
i. Indicate the type of analysis you chose to do:
  Type of Analysis:
Predicting what factors most influence the number of fans a user will have.       
         
ii. Write 1-2 brief paragraphs on the type of data you will need for your analysis and why you chose that data:
        Data Description:
Looking at the results, fan count seems to correlate more with engagement metrics (useful, funny, cool votes) and compliments rather than just review count. For example, Harald has 122,921 useful votes with 311 fans, while Amy has only 3,226 useful votes but leads with 503 fans. This suggests a complex mix of factors drives fan count.                   
                  
iii. Output of your finished dataset:
         Findings:

High review count alone doesn't guarantee fans (Gerald: 2000 reviews, 253 fans)
Engagement quality matters more than quantity
Average stars don't strongly predict fans either 
         
iv. Provide the SQL code you used to create your final dataset:

SELECT 
    name,
    review_count,
    fans,
    useful,
    funny,
    cool,
    compliment_writer,
    average_stars
FROM User
ORDER BY fans DESC
LIMIT 10;