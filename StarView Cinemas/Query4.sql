USE StarView_Cinemas;

SELECT
    Screen.ScreenType,
    COALESCE(SUM(Booking.AmountPaid), 0) AS TotalRevenue

FROM Screen

LEFT JOIN Showtime
ON Screen.ScreenID = Showtime.ScreenID

LEFT JOIN Booking
ON Showtime.ShowtimeID = Booking.ShowtimeID
AND Booking.Status = 'Confirmed'

GROUP BY Screen.ScreenType;