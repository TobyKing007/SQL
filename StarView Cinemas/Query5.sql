USE StarView_Cinemas;

SELECT
    Movie.Genre,
    ROUND(AVG(SeatCount.TotalSeats), 1) AS AverageSeatsPerBooking

FROM Movie

JOIN Showtime
ON Movie.MovieID = Showtime.MovieID

JOIN Booking
ON Showtime.ShowtimeID = Booking.ShowtimeID
AND Booking.Status = 'Confirmed'

JOIN
(
    SELECT
        BookingID,
        COUNT(SeatID) AS TotalSeats
    FROM BookingSeat
    GROUP BY BookingID
) AS SeatCount

ON Booking.BookingID = SeatCount.BookingID

GROUP BY Movie.Genre

HAVING COUNT(Booking.BookingID) >= 3;