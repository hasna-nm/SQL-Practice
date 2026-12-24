use hasna;
select *from marks;
#1.Display each student's name and SQL marks. Use the IF() function to check whether the student has scored 50 or above. Display 'Pass' or 'Fail'.
select student_name,sql_marks,if(sql_marks>=50,"pass","Fail")as above50 from marks;
#2.Display each student's name and attendance percentage. Check whether attendance is 75% or above. Display 'Eligible' or 'Not Eligible'.
select student_name,attendance_percentage, if(attendance_percentage>=75,"Eligible","Not Eligible")as elgibility from marks;
#3.3. Display each student's name and SQL marks. Categorize their performance using the following conditions:- 90 and above – Excellent- 75 to 89 – Very Good- 50 to 74 – Good- Below 50  Needs Improvement
select student_name,sql_marks,
case
when sql_marks>=90 then "Excellent"
when sql_marks<=89 then " Very Good"
when sql_marks<=74 then "Good"
else "need improvement"
end as marks_status from marks;
#4.4. Display each student's name and Python marks. Assign grades according to the following conditions:- 90 and above – A- 80 to 89 – B- 70 to 79 – C- 50 to 69 – D 50 – F
select student_name,python_marks,
case
when python_marks>=90 then "A"
when python_marks>=80 then " B"
when python_marks<=70 then "c"
when python_marks<=50 then "D"
else "F"
end as marks_status from marks;
#5.Display each student's name, SQL marks, and Python marks. Categorize students using the following conditions:
select student_name,python_marks,sql_marks,
case 
when sql_marks>75 and python_marks>75 then "Data Analytics Ready"
when sql_marks>75 or python_marks>75 then "Average"
else "Need training"
end from marks;
#6.Display each student's name and marks in SQL, Python, Excel, and Power BI. Identify and display the subject in which each student scored the highest marks.
select student_name,python_marks,sql_marks,excel_marks,powerbi_marks,
case
when sql_marks>powerbi_marks and sql_marks>python_marks and sql_marks>excel_marks then "sql"
when python_marks>sql_marks and python_marks>excel_marks and python_marks>powerbi_marks then "python"
when excel_marks>sql_marks and excel_marks>python_marks and excel_marks>powerbi_marks then "excel"
else "Powerbi" 
end as Highest_subject from marks;
