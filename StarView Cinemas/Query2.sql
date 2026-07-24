USE StarView_Cinemas;

SELECT
    Movie.Title,
    COUNT(BookingSeat.SeatID) AS TotalSeatsBooked
FROM Movie

JOIN Showtime
    ON Movie.MovieID = Showtime.MovieID

JOIN Booking
    ON Showtime.ShowtimeID = Booking.ShowtimeID

JOIN BookingSeat
    ON Booking.BookingID = BookingSeat.BookingID

WHERE Booking.Status = 'Confirmed'

GROUP BY Movie.MovieID, Movie.Title

ORDER BY TotalSeatsBooked DESC;