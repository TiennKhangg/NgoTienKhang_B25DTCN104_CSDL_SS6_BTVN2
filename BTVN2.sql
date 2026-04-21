SELECT hotel_id, room_name, price_per_night
FROM Rooms
WHERE status = 'Phòng trống'
AND room.price_per_night = (
	SELECT MIN(price_per_night)
    FROM Rooms
    WHERE status = 'Phòng trống'
)
