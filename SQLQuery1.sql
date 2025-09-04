ALTER TABLE bookings
ADD delivery_time VARCHAR(50) NULL;


ALTER TABLE bookings
ADD deal_id INT NULL;

ALTER TABLE bookings
ADD CONSTRAINT FK_bookings_deals
FOREIGN KEY (deal_id) REFERENCES deals(deal_id);

IF OBJECT_ID('dbo.booking_addons', 'U') IS NOT NULL
BEGIN
    DROP TABLE dbo.booking_addons;
END
