  USE RESTAURANTS;
  SELECT * FROM CONSUMERS;
  SELECT * FROM CONSUMER_PREFERENCES;
  SELECT * FROM RESTAURANTS;
  SELECT * FROM RESTAURANT_CUISINES;
  SELECT * FROM RATINGS;
  
  -- List all details of consumers who live in the city of 'Cuernavaca'.
  SELECT * FROM CONSUMERS
  WHERE CITY = "CUERNAVACA";

-- Find the Consumer_ID, Age, and Occupation of all consumers who are 'Students' AND are 'Smokers'.
SELECT CONSUMER_ID, AGE, OCCUPATION FROM CONSUMERS
WHERE OCCUPATION = "STUDENT" AND SMOKER = "YES";

-- List the Name, City, Alcohol_Service, and Price of all restaurants that serve 'Wine & Beer' and have a 'Medium' price level.
SELECT NAME, CITY, ALCOHOL_SERVICE, PRICE FROM RESTAURANTS
WHERE ALCOHOL_SERVICE = "WINE & BEER" AND PRICE = "MEDIUM";

-- Find the names and cities of all restaurants that are part of a 'Franchise'
SELECT NAME, CITY FROM restaurants
WHERE FRANCHISE = "YES";

-- Show the Consumer_ID, Restaurant_ID, and Overall_Rating for all ratings where the Overall_Rating was 'Highly Satisfactory' (which corresponds to a value of 2, according to the data dictionary).
SELECT CONSUMER_ID, RESTAURANT_ID, OVERALL_RATING 
FROM RATINGS
WHERE OVERALL_RATING = 2;

-- List the names and cities of all restaurants that have an Overall_Rating of 2 (Highly Satisfactory) from at least one consumer.
SELECT DISTINCT R.NAME, R.CITY 
FROM RESTAURANTS R
JOIN RATINGS RA
ON R.RESTAURANT_ID = RA.RESTAURANT_ID
WHERE RA.OVERALL_RATING = 2;

-- Find the Consumer_ID and Age of consumers who have rated restaurants located in 'San Luis Potosi'.
SELECT C.CONSUMER_ID, C.AGE
FROM CONSUMERS C
JOIN RATINGS RA
ON C.CONSUMER_ID = RA.CONSUMER_ID
JOIN RESTAURANTS RS
ON RA.RESTAURANT_ID = RS.RESTAURANT_ID
WHERE C.CITY = "SAN LUIS POTOSI";

-- List the names of restaurants that serve 'Mexican' cuisine and have been rated by consumer 'U1001'.
SELECT RS.NAME 
FROM RESTAURANTS RS
JOIN restaurant_cuisines R_C
ON RS.RESTAURANT_ID = R_C.RESTAURANT_ID
JOIN ratings RA
ON RS.RESTAURANT_ID = RA.RESTAURANT_ID
WHERE RA.CONSUMER_ID = 'U1001' AND R_C.CUISINE = "MEXICAN";

-- Find all details of consumers who prefer 'American' cuisine AND have a 'Medium' budget.
SELECT * FROM CONSUMERS
JOIN consumer_preferences C_P
ON CONSUMERS.CONSUMER_ID = C_P.CONSUMER_ID
WHERE PREFERRED_CUISINE = 'AMERICAN' AND BUDGET = 'MEDIUM';

-- List restaurants (Name, City) that have received a Food_Rating lower than the average Food_Rating across all rated restaurants.
SELECT RS.NAME, RS.CITY 
FROM RESTAURANTS RS
JOIN RATINGS RA
ON RS.RESTAURANT_ID = RA.RESTAURANT_ID
WHERE RA.FOOD_RATING < (SELECT AVG(FOOD_RATING) FROM RATINGS);

-- Find consumers (Consumer_ID, Age, Occupation) who have rated at least one restaurant but have NOT rated any restaurant that serves 'Italian' cuisine.
SELECT DISTINCT C.CONSUMER_ID, C.AGE, C.OCCUPATION 
FROM CONSUMERS C
JOIN RATINGS R
ON C.CONSUMER_ID = R.CONSUMER_ID
WHERE C.CONSUMER_ID NOT IN (
SELECT DISTINCT R1.CONSUMER_ID
FROM RATINGS R1
JOIN RESTAURANTS RT JOIN RESTAURANT_CUISINES RC
 ON R1.RESTAURANT_ID = RC.RESTAURANT_ID
 WHERE RC.CUISINE = "ITALIAN");
 
 
 -- List restaurants (Name) that have received ratings from consumers older than 30.
 SELECT RS.NAME 
 FROM RESTAURANTS RS
 JOIN RATINGS R
 ON RS.RESTAURANT_ID = R.RESTAURANT_ID
 JOIN CONSUMERS C
 ON R.CONSUMER_ID = C.CONSUMER_ID
 WHERE C.AGE > '30';
 
 -- Find the Consumer_ID and Occupation of consumers whose preferred cuisine is 'Mexican' and who have given an Overall_Rating of 0 to at least one restaurant (any restaurant).
 SELECT DISTINCT C.CONSUMER_ID, C.OCCUPATION
 FROM CONSUMERS C 
 JOIN CONSUMER_PREFERENCES RP
 ON C.CONSUMER_ID = RP.CONSUMER_ID
 WHERE RP.PREFERRED_CUISINE = 'MEXICAN'
 AND C.CONSUMER_ID IN (SELECT OVERALL_RATING  FROM RATINGS
 WHERE OVERALL_RATING >= 0);


 -- List the names and cities of restaurants that serve 'Pizzeria' cuisine and are located in a city where at least one 'Student' consumer lives.
 SELECT R.NAME, R.CITY
 FROM RESTAURANTS R
JOIN RESTAURANT_CUISINES RP
ON R.RESTAURANT_ID = RP.RESTAURANT_ID
WHERE RP.CUISINE= "PIZZERIA" AND R.CITY in( SELECT CITY FROM CONSUMERS WHERE OCCUPATION = "STUDENT");

 -- Find consumers (Consumer_ID, Age) who are 'Social Drinkers' and have rated a restaurant that has 'No' parking.
SELECT DISTINCT c.Consumer_ID, c.Age
FROM consumers c
JOIN ratings r 
ON c.Consumer_ID = r.Consumer_ID
JOIN restaurants res 
ON r.Restaurant_ID = res.Restaurant_ID
WHERE c.Drink_Level = 'Social Drinker'
AND res.Parking = 'No';


-- Questions Emphasizing WHERE Clause and Order of Execution 
-- 1. List Consumer_IDs and the count of restaurants they've rated, but only for consumers who are 'Students'. Show only students who have rated more than 2 restaurants. 
 SELECT r.Consumer_ID, 
COUNT(DISTINCT r.Restaurant_ID) AS Restaurant_Count
FROM consumers c
JOIN ratings r 
ON c.Consumer_ID = r.Consumer_ID
WHERE c.Occupation = 'Student'
GROUP BY r.Consumer_ID
HAVING COUNT(DISTINCT r.Restaurant_ID) > 2;

-- We want to categorize consumers by an 'Engagement_Score' which is their Age divided by 10 (integer division). List the Consumer_ID, Age, and this calculated Engagement_Score, but only for consumers whose Engagement_Score would be exactly 2 and who use 'Public' transportation. 
 SELECT Consumer_ID, Age, FLOOR(Age / 10) AS Engagement_Score
FROM consumers
WHERE FLOOR(Age / 10) = 2
AND Transportation_Method = 'Public';
  
  -- For each restaurant, calculate its average Overall_Rating. Then, list the restaurant Name, City, and its calculated average Overall_Rating, but only for restaurants located in 'Cuernavaca' AND whose calculated average Overall_Rating is greater than 1.0. 
SELECT res.Name, res.City,
AVG(r.Overall_Rating) AS Avg_Overall_Rating
FROM restaurants res
JOIN ratings r 
ON res.Restaurant_ID = r.Restaurant_ID
WHERE res.City = 'Cuernavaca'
GROUP BY res.Name, res.City
HAVING AVG(r.Overall_Rating) > 1.0;

 -- Find consumers (Consumer_ID, Age) who are 'Married' and whose Food_Rating for any restaurant is equal to their Service_Rating for that same restaurant, but only consider ratings where the Overall_Rating was 2. 
 SELECT DISTINCT c.Consumer_ID, c.Age
FROM consumers c
JOIN ratings r 
ON c.Consumer_ID = r.Consumer_ID
WHERE c.Marital_Status = 'Married'
AND r.Food_Rating = r.Service_Rating
AND r.Overall_Rating = 2;

 
 -- List Consumer_ID, Age, and the Name of any restaurant they rated, but only for consumers who are 'Employed' and have given a Food_Rating of 0 to at least one restaurant located in 'Ciudad Victoria'. 
 SELECT DISTINCT c.Consumer_ID, c.Age, res.Name AS Restaurant_Name
FROM consumers c
JOIN ratings r 
ON c.Consumer_ID = r.Consumer_ID
JOIN restaurants res 
ON r.Restaurant_ID = res.Restaurant_ID
WHERE c.Occupation = 'Employed'
AND r.Food_Rating = 0
AND res.City = 'Ciudad Victoria';

 
 -- Advanced SQL Concepts: Derived Tables, CTEs, Window Functions, Views, Stored Procedures 
-- 1. Using a CTE, find all consumers who live in 'San Luis Potosi'. Then, list their Consumer_ID, Age, and the Name of any Mexican restaurant they have rated with an Overall_Rating of 2. 
 WITH SanLuisConsumers AS (
SELECT Consumer_ID, Age
FROM consumers
WHERE City = 'San Luis Potosi'
)
SELECT DISTINCT cte.Consumer_ID, cte.Age,
       res.Name AS Restaurant_Name
FROM SanLuisConsumers cte
JOIN ratings r 
ON cte.Consumer_ID = r.Consumer_ID
JOIN restaurants res 
ON r.Restaurant_ID = res.Restaurant_ID
JOIN restaurant_cuisines rc 
ON res.Restaurant_ID = rc.Restaurant_ID
WHERE rc.Cuisine = 'Mexican'
AND r.Overall_Rating = 2;

-- For each Occupation, find the average age of consumers. Only consider consumers who have made at least one rating. (Use a derived table to get consumers who have rated).
 SELECT c.Occupation, AVG(c.Age) AS Avg_Age
FROM consumers c
JOIN (
SELECT DISTINCT Consumer_ID
FROM ratings
) rated_consumers
ON c.Consumer_ID = rated_consumers.Consumer_ID
GROUP BY c.Occupation;

-- Using a CTE to get all ratings for restaurants in 'Cuernavaca', rank these ratings within each restaurant based on Overall_Rating (highest first). Display Restaurant_ID, Consumer_ID, Overall_Rating, and the RatingRank. 
WITH CuernavacaRatings AS (
SELECT r.Restaurant_ID, r.Consumer_ID, r.Overall_Rating
FROM ratings r
JOIN restaurants res 
ON r.Restaurant_ID = res.Restaurant_ID
WHERE res.City = 'Cuernavaca'
)
SELECT Restaurant_ID, Consumer_ID, Overall_Rating,
RANK() OVER (PARTITION BY Restaurant_ID ORDER BY Overall_Rating DESC)
AS RatingRank
FROM CuernavacaRatings;

-- For each rating, show the Consumer_ID, Restaurant_ID, Overall_Rating, and also display the average Overall_Rating given by that specific consumer across all their ratings. 
SELECT r.Consumer_ID, r.Restaurant_ID, r.Overall_Rating,
AVG(r.Overall_Rating) OVER (PARTITION BY r.Consumer_ID) 
AS Avg_Rating_By_Consumer
FROM ratings r;

-- Using a CTE, identify students who have a 'Low' budget. Then, for each of these students, list their top 3 most preferred cuisines based on the order they appear in the Consumer_Preferences table (assuming no explicit preference order, use Consumer_ID, Preferred_Cuisine to define order for ROW_NUMBER).
WITH LowBudgetStudents AS (
SELECT Consumer_ID
FROM consumers
WHERE Occupation = 'Student'
AND Budget = 'Low'
),
RankedCuisines AS (
SELECT cp.Consumer_ID, cp.Preferred_Cuisine,
ROW_NUMBER() OVER (PARTITION BY cp.Consumer_ID 
ORDER BY cp.Consumer_ID, cp.Preferred_Cuisine) AS rn
FROM consumer_preferences cp
JOIN LowBudgetStudents lbs 
ON cp.Consumer_ID = lbs.Consumer_ID
)
SELECT Consumer_ID, Preferred_Cuisine
FROM RankedCuisines
WHERE rn <= 3;

-- Consider all ratings made by 'Consumer_ID' = 'U1008'. For each rating, show the Restaurant_ID, Overall_Rating, and the Overall_Rating of the next restaurant they rated (if any), ordered by Restaurant_ID (as a proxy for time if rating time isn't available). Use a derived table to filter for the consumer's ratings first.
SELECT Restaurant_ID, Overall_Rating,
LEAD(Overall_Rating) OVER (ORDER BY Restaurant_ID) 
AS Next_Overall_Rating
FROM (
SELECT Restaurant_ID, Overall_Rating
FROM ratings
WHERE Consumer_ID = 'U1008'
) AS consumer_ratings;

-- Create a VIEW named HighlyRatedMexicanRestaurants that shows the Restaurant_ID, Name, and City of all Mexican restaurants that have an average Overall_Rating greater than 1.5.
CREATE VIEW HighlyRatedMexicanRestaurants AS
SELECT res.Restaurant_ID,
       res.Name,
       res.City
FROM restaurants res
JOIN restaurant_cuisines rc
    ON res.Restaurant_ID = rc.Restaurant_ID
JOIN ratings r
    ON res.Restaurant_ID = r.Restaurant_ID
WHERE rc.Cuisine = 'Mexican'
GROUP BY res.Restaurant_ID, res.Name, res.City
HAVING AVG(r.Overall_Rating) > 1.5;

SELECT * FROM HighlyRatedMexicanRestaurants;

-- First, ensure the HighlyRatedMexicanRestaurants view from Q7 exists. Then, using a CTE to find consumers who prefer 'Mexican' cuisine, list those consumers (Consumer_ID) who have not rated any restaurant listed in the HighlyRatedMexicanRestaurants view.
WITH MexicanPrefConsumers AS (
SELECT DISTINCT Consumer_ID
FROM consumer_preferences
WHERE Preferred_Cuisine = 'Mexican'
)
SELECT mpc.Consumer_ID
FROM MexicanPrefConsumers mpc
WHERE mpc.Consumer_ID NOT IN (
SELECT DISTINCT r.Consumer_ID
FROM ratings r
JOIN HighlyRatedMexicanRestaurants hr
ON r.Restaurant_ID = hr.Restaurant_ID
);

-- Create a stored procedure GetRestaurantRatingsAboveThreshold that accepts a Restaurant_ID and a minimum Overall_Rating as input. It should return the Consumer_ID, Overall_Rating, Food_Rating, and Service_Rating for that restaurant where the Overall_Rating meets or exceeds the threshold.
DELIMITER $$

CREATE PROCEDURE GetRestaurantRatingsAboveThreshold (
IN p_Restaurant_ID INT,
IN p_MinOverallRating INT
)
BEGIN
SELECT Consumer_ID, Overall_Rating, Food_Rating, Service_Rating
FROM ratings
WHERE Restaurant_ID = p_Restaurant_ID
AND Overall_Rating >= p_MinOverallRating;
END $$

DELIMITER ;
-- example call
CALL GetRestaurantRatingsAboveThreshold(132583, 2);


-- Identify the top 2 highest-rated (by Overall_Rating) restaurants for each cuisine type. If there are ties in rating, include all tied restaurants. Display Cuisine, Restaurant_Name, City, and Overall_Rating.
WITH CuisineRatings AS (
SELECT rc.Cuisine, res.Name AS Restaurant_Name, res.City, r.Overall_Rating,
DENSE_RANK() OVER (
PARTITION BY rc.Cuisine
ORDER BY r.Overall_Rating DESC) AS rating_rank
FROM restaurant_cuisines rc
JOIN restaurants res USING (Restaurant_ID)
JOIN ratings r USING (Restaurant_ID)
)
SELECT Cuisine, Restaurant_Name, City, Overall_Rating
FROM CuisineRatings
WHERE rating_rank <= 2;

-- First, create a VIEW named ConsumerAverageRatings that lists Consumer_ID and their average Overall_Rating. Then, using this view and a CTE, find the top 5 consumers by their average overall rating. For these top 5 consumers, list their Consumer_ID, their average rating, and the number of 'Mexican' restaurants they have rated.
-- Step 1: Create the view
WITH ConsumerAverageRatings AS (
SELECT Consumer_ID,
AVG(Overall_Rating) AS Avg_Overall_Rating
FROM ratings
GROUP BY Consumer_ID
),
TopConsumers AS (
SELECT Consumer_ID, Avg_Overall_Rating
FROM ConsumerAverageRatings
ORDER BY Avg_Overall_Rating DESC
LIMIT 5
)
SELECT tc.Consumer_ID, tc.Avg_Overall_Rating,
COUNT(DISTINCT r.Restaurant_ID) AS Mexican_Restaurant_Count
FROM TopConsumers tc
JOIN ratings r 
ON tc.Consumer_ID = r.Consumer_ID
JOIN restaurant_cuisines rc 
ON r.Restaurant_ID = rc.Restaurant_ID
WHERE rc.Cuisine = 'Mexican'
GROUP BY tc.Consumer_ID, tc.Avg_Overall_Rating;

-- Create a stored procedure named GetConsumerSegmentAndRestaurantPerformance that accepts a Consumer_ID as input.

-- 1.The procedure should:
-- Determine the consumer's "Spending Segment" based on their Budget:
-- 'Low' -> 'Budget Conscious'
-- 'Medium' -> 'Moderate Spender'
-- 'High' -> 'Premium Spender'
-- NULL or other -> 'Unknown Budget'

-- 2.For all restaurants rated by this consumer:
-- List the Restaurant_Name.
-- The Overall_Rating given by this consumer.
-- The average Overall_Rating this restaurant has received from all consumers (not just the input consumer).
-- A "Performance_Flag" indicating if the input consumer's rating for that restaurant is 'Above Average', 'At Average', or 'Below Average' compared to the restaurant's overall average rating.
-- Rank these restaurants for the input consumer based on the Overall_Rating they gave (highest rating = rank 1).

DELIMITER $$

CREATE PROCEDURE GetConsumerSegmentAndRestaurantPerformance (
    IN p_Consumer_ID VARCHAR(10)
)
BEGIN
    -- Step 1: Determine the spending segment
    SELECT 
        CASE 
            WHEN Budget = 'Low' THEN 'Budget Conscious'
            WHEN Budget = 'Medium' THEN 'Moderate Spender'
            WHEN Budget = 'High' THEN 'Premium Spender'
            ELSE 'Unknown Budget'
        END AS Spending_Segment
    FROM consumers
    WHERE Consumer_ID = p_Consumer_ID;

    -- Step 2: Show restaurant performance for this consumer
    SELECT 
	res.Name AS Restaurant_Name,
	r.Overall_Rating AS Consumer_Rating,
	AVG(all_r.Overall_Rating) AS Avg_Restaurant_Rating,
	CASE 
	WHEN r.Overall_Rating > AVG(all_r.Overall_Rating) THEN 'Above Average'
	WHEN r.Overall_Rating = AVG(all_r.Overall_Rating) THEN 'At Average'
	ELSE 'Below Average'
	END AS Performance_Flag,
	RANK() OVER (ORDER BY r.Overall_Rating DESC) AS Rank_For_Consumer
    FROM ratings r
    JOIN restaurants res 
	ON r.Restaurant_ID = res.Restaurant_ID
    JOIN ratings all_r 
	ON res.Restaurant_ID = all_r.Restaurant_ID
WHERE r.Consumer_ID = p_Consumer_ID
GROUP BY res.Name, r.Overall_Rating;
END $$
DELIMITER ;
-- example call
CALL GetConsumerSegmentAndRestaurantPerformance('U1008');






 
 SELECT * FROM CONSUMERS;
 SELECT * FROM RATINGS;
 SELECT * FROM CONSUMER_PREFERENCES;
 SELECT * FROM RESTAURANTS;