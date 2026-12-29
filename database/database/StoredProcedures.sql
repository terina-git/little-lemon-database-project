USE LittleLemonDB;

DELIMITER //

-- 1. Get Maximum Quantity
CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(Quantity) AS MaxQuantity
    FROM Orders;
END //

-- 2. Manage Booking
CREATE PROCEDURE ManageBooking(
    IN p_BookingDate DATE,
    IN p_TableNo INT
)
BEGIN
    IF EXISTS (
        SELECT 1 FROM Bookings
        WHERE BookingDate = p_BookingDate
        AND TableNo = p_TableNo
    ) THEN
        SELECT 'Table is already booked' AS BookingStatus;
    ELSE
        SELECT 'Table is available' AS BookingStatus;
    END IF;
END //

-- 3. Update Booking
CREATE PROCEDURE UpdateBooking(
    IN p_BookingID INT,
    IN p_BookingDate DATE
)
BEGIN
    UPDATE Bookings
    SET BookingDate = p_BookingDate
    WHERE BookingID = p_BookingID;

    SELECT 'Booking updated successfully' AS Message;
END //

-- 4. Add Booking
CREATE PROCEDURE AddBooking(
    IN p_BookingID INT,
    IN p_CustomerID INT,
    IN p_BookingDate DATE,
    IN p_TableNo INT,
    IN p_NumberOfGuests INT
)
BEGIN
    INSERT INTO Bookings
    (BookingID, CustomerID, BookingDate, TableNo, NumberOfGuests)
    VALUES
    (p_BookingID, p_CustomerID, p_BookingDate,
     p_TableNo, p_NumberOfGuests);

    SELECT 'Booking added successfully' AS Message;
END //

-- 5. Cancel Booking
CREATE PROCEDURE CancelBooking(
    IN p_BookingID INT
)
BEGIN
    DELETE FROM Bookings
    WHERE BookingID = p_BookingID;

    SELECT 'Booking cancelled successfully' AS Message;
END //

DELIMITER ;
