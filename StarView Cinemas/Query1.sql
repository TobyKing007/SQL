USE StarView_Cinemas;

SELECT
    LoyaltyMember.FullName,
    COUNT(Booking.BookingID) AS ConfirmedBookings
FROM LoyaltyMember

LEFT JOIN Booking
ON LoyaltyMember.MemberID = Booking.MemberID
AND Booking.Status = 'Confirmed'

GROUP BY LoyaltyMember.MemberID, LoyaltyMember.FullName;