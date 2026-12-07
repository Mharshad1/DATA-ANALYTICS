USE company_db;
SHOW TABLES;
SELECT * FROM student_ai_tool_usage_dataset;

# To check how many rows
SELECT COUNT(*) AS total_rows
FROM student_ai_tool_usage_dataset;

# To check sum of values 
SELECT 
    SUM(timestamp IS NULL) AS timestamp_nulls,
    SUM(student_id IS NULL) AS student_id_nulls,
    SUM(ai_tool_used IS NULL) AS ai_tool_used_nulls,
	SUM(usage_hours_per_week IS NULL) AS usage_hours_per_week_nulls,
	SUM(purpose IS NULL) AS purpose_nulls,
    SUM(satisfaction_level IS NULL) AS satisfaction_nulls,
    SUM(academic_performance IS NULL) AS academic_performance_nulls,
    SUM(comments IS NULL) AS comments_nulls
FROM student_ai_tool_usage_dataset;

# Checking sum of null values in comment
SELECT COUNT(*) - COUNT(comments)
AS null_count
FROM student_ai_tool_usage_dataset;

# Checking how many null and empty values present in comment
SELECT 
  COUNT(*) AS total_rows,
  SUM(comments IS NULL) AS
null_comments,
  SUM(TRIM(comments) ='') AS
empty_comments
FROM student_ai_tool_usage_dataset;

# Checking how many duplicates present in dataset
SELECT COUNT(*) AS duplicate_groups
FROM (
      SELECT timestamp,student_id,ai_tool_used,usage_hours_per_week,purpose,satisfaction_level,academic_performance,comments
      FROM student_ai_tool_usage_dataset
      GROUP BY timestamp,student_id,ai_tool_used,usage_hours_per_week,purpose,satisfaction_level,academic_performance,comments
      HAVING COUNT(*) > 1
) AS duplicates;

SET SQL_SAFE_UPDATES = 0;

# Permanently repalcing empty values into no comment
UPDATE student_ai_tool_usage_dataset
SET comments = 'no_comments'
WHERE comments IS NULL OR TRIM(comments) = '';

# Rechecking any null and empty values present in comments
SELECT 
  COUNT(*) AS total_rows,
  SUM(comments IS NULL) AS
null_comments,
  SUM(TRIM(comments) ='') AS
empty_comments
FROM student_ai_tool_usage_dataset;

# Checking the empty values present in comments is replaced with 'no comments'
SELECT comments FROM student_ai_tool_usage_dataset;

# Observations :
# Checking which ai tool is used most
SELECT ai_tool_used ,
     COUNT(*) AS most_ai_tool_used
FROM student_ai_tool_usage_dataset
GROUP BY ai_tool_used
ORDER BY most_ai_tool_used DESC;

# To see which student and tool according to usage hour per week from highest to lowest :
SELECT student_id, ai_tool_used, usage_hours_per_week
FROM student_ai_tool_usage_dataset
ORDER BY usage_hours_per_week DESC
LIMIT 5;

# To check which purpose is most used :
SELECT purpose, COUNT(*) AS total_students
FROM student_ai_tool_usage_dataset
GROUP BY purpose
ORDER BY total_students DESC;

# To count how many students gave each rating, from highest to lowest
SELECT satisfaction_level, COUNT(*) AS total_students
FROM student_ai_tool_usage_dataset
GROUP BY satisfaction_level
ORDER BY satisfaction_level DESC;

# Removing spaces in academic performance permanently
update student_ai_tool_usage_dataset
SET academic_performance = trim(academic_performance);

SELECT DISTINCT academic_performance
FROM student_ai_tool_usage_dataset;

# Setting text as number
UPDATE student_ai_tool_usage_dataset
SET academic_performance = 40 
WHERE academic_performance = 'Yes';

UPDATE student_ai_tool_usage_dataset
SET academic_performance =  45
WHERE academic_performance = 'Good';

UPDATE student_ai_tool_usage_dataset
SET academic_performance =  50
WHERE academic_performance = 'Better';

UPDATE student_ai_tool_usage_dataset
SET academic_performance = 53
WHERE academic_performance = 'Great';

UPDATE student_ai_tool_usage_dataset
SET academic_performance =  55
WHERE academic_performance = 'Improved';

UPDATE student_ai_tool_usage_dataset
SET academic_performance = 57
WHERE  academic_performance = 'Average';

UPDATE student_ai_tool_usage_dataset
SET academic_performance = 75
WHERE academic_performance = 'Best';

UPDATE student_ai_tool_usage_dataset
SET academic_performance = 59
WHERE academic_performance = 'just satsifed';

UPDATE student_ai_tool_usage_dataset
SET academic_performance = 58
WHERE academic_performance = 'Moderate';

UPDATE student_ai_tool_usage_dataset
SET academic_performance =  95
WHERE academic_performance = 'Excellent';

alter table student_ai_tool_usage_dataset
add column performance_status VARCHAR(50);

UPDATE student_ai_tool_usage_dataset
SET performance_status = 
          CASE 
              WHEN academic_performance >= 90 THEN 'Outstanding'
              WHEN academic_performance >= 80 THEN 'Excellent'
              WHEN academic_performance >= 70 THEN 'Average'
              WHEN academic_performance >= 60 THEN 'Need Improvement'
			  ELSE 'poor'
		END;
        
SELECT * FROM student_ai_tool_usage_dataset;

# To check the lowest usage hour per week
SELECT MIN(usage_hours_per_week) AS lowest_hours
FROM student_ai_tool_usage_dataset;

# To see which student has the lowest hour
SELECT student_id, ai_tool_used, usage_hours_per_week
FROM student_ai_tool_usage_dataset
ORDER BY usage_hours_per_week ASC
LIMIT 5;

# To check the average of satisfaction level
SELECT AVG(satisfaction_level) AS avg_level
FROM student_ai_tool_usage_dataset;

# To see which are the students use greater than 10 hours
SELECT student_id, ai_tool_used, usage_hours_per_week
FROM student_ai_tool_usage_dataset
WHERE usage_hours_per_week > 10
ORDER BY usage_hours_per_week DESC;

# To check the students which academic performance above 90
SELECT student_id, ai_tool_used, academic_performance
FROM student_ai_tool_usage_dataset
WHERE academic_performance > 90
ORDER BY academic_performance DESC
LIMIT 5;

# To check which are the students get less than 50 in academic performance
SELECT student_id, ai_tool_used, academic_performance
FROM student_ai_tool_usage_dataset
WHERE academic_performance < 50
ORDER BY academic_performance ASC
LIMIT 5;

# To count how many students have academic performance less than 50
SELECT COUNT(*) AS students_below_50
FROM student_ai_tool_usage_dataset
WHERE academic_performance < 50;

# To count how many students have academic performance above 90
SELECT COUNT(*) AS students_above_90
FROM student_ai_tool_usage_dataset
WHERE academic_performance > 90;

# To check the average of academic performance 
SELECT ROUND(AVG(academic_performance)) AS avg_mark
FROM student_ai_tool_usage_dataset;

# To check most common purpose which less than 50 in academic performance
SELECT purpose,
       COUNT(*) AS total_students,
       MIN(academic_performance) AS lowest_mark,
       MAX(academic_performance) AS highest_mark
FROM student_ai_tool_usage_dataset
WHERE academic_performance < 50
GROUP BY purpose
ORDER BY total_students DESC;

# To check most common purpose which is above 90 in academic performance.
SELECT purpose,
       COUNT(*) AS total_students,
       MIN(academic_performance) AS lowest_mark,
       MAX(academic_performance) AS highest_mark
FROM student_ai_tool_usage_dataset
WHERE academic_performance > 90
GROUP BY purpose
ORDER BY total_students DESC;

# To check which AI tool is most used which academic performance less than 50.
SELECT ai_tool_used,
       COUNT(*) AS most_used_students_less_than_50	
FROM student_ai_tool_usage_dataset
WHERE academic_performance < 50
GROUP BY ai_tool_used
ORDER BY most_used_students_less_than_50 DESC;

# To check which AI tool is most used which academic performance is above 90.
SELECT ai_tool_used,
       COUNT(*) AS most_used_students_above_90	
FROM student_ai_tool_usage_dataset
WHERE academic_performance > 90
GROUP BY ai_tool_used
ORDER BY most_used_students_above_90 DESC;

SELECT * FROM student_ai_tool_usage_dataset;
