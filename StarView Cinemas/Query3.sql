USE StarView_Cinemas;

SELECT
    Screen.ScreenID,
    CinemaLocation.Name AS LocationName,
    COUNT(Showtime.ShowtimeID) AS TotalShowtimes

FROM Screen

JOIN CinemaLocation
ON Screen.LocationID = CinemaLocation.LocationID

JOIN Showtime
ON Screen.ScreenID = Showtime.ScreenID

GROUP BY 
    Screen.ScreenID,
    CinemaLocation.Name

HAVING COUNT(Showtime.ShowtimeID) > 5

ORDER BY TotalShowtimes DESC;