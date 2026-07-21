use ola;
describe ola;
ALTER TABLE ola MODIFY COLUMN Driver_Ratings VARCHAR(255);
ALTER TABLE ola MODIFY COLUMN C_TAT VARCHAR(255);
ALTER TABLE ola MODIFY COLUMN Canceled_Rides_by_Driver VARCHAR(255);
ALTER TABLE ola MODIFY COLUMN Booking_Status VARCHAR(255);
ALTER TABLE ola MODIFY COLUMN V_TAT VARCHAR(255);

-- code to load very large file (other method or fastest method)
set global LOCAL_INFILE=1;
Load data local infile "I:/OLA Project/Ola.csv" into table ola
fields terminated by ','
enclosed by '"'
lines terminated by '\r\n'
ignore 1 lines;

select * from ola;

#Questions
#1. Retrieve all successful bookings:
Create View Successful_bookings as 
select * from ola where Booking_status="Success";

#select * from successful_bookings;

#2.Find the average ride distance for each vehicle type:
create View  ride_distance_for_each_vehicle As
select vehicle_type,round(avg(ride_distance),2)  as average
from ola
group by 1;

#3.Get the total number of cancelled rides by customers:
Create View cancelled_rides_by_customers As
select Count(*) from ola where Booking_Status="Canceled by Customer";

#4.List the top 5 customers who booked the highest number of rides:
Create View Top_5_Customers As
select customer_id,count(booking_id) as number_Of_rides 
from ola 
group by 1
order by number_Of_rides desc
limit 5;

#5.Get the number of rides cancelled by drivers due to personal and car-related issues:
Create View Rides_cancelled_by_Drivers_P_C_Issues As
select count(*) 
from ola 
where  canceled_Rides_by_Driver = 'Personal & Car related issue';

#6.Find the maximum and minimum driver ratings for Prime Sedan bookings:
Create View Max_Min_Driver_Rating As
select max(Driver_Ratings) as max,min(Driver_Ratings) as min
from ola
where vehicle_type="Prime Sedan";

#7. Retrieve all rides where payment was made using UPI: 
Create View UPI_Payment As
select *
from ola
where Payment_Method="UPI";

#8. Find the average customer rating per vehicle type:
Create View AVG_Cust_Rating As
select vehicle_type,avg(Customer_Rating) as avg_customer_rating from ola group by 1;

#9. Calculate the total booking value of rides completed successfully:
Create View total_successful_ride_value As
SELECT SUM(Booking_Value) as total_successful_ride_value
FROM ola
WHERE Booking_Status = 'Success';

#10. List all incomplete rides along with the reason:
Create View Incomplete_Rides_Reason As
SELECT Booking_ID, Incomplete_Rides_Reason
FROM ola
WHERE Incomplete_Rides = 'Yes';

