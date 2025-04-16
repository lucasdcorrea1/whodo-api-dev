DROP TABLE IF EXISTS `card_tracking_histories`; 

CREATE TABLE IF NOT EXISTS `card_tracking_histories` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `card_id` bigint NOT NULL,
  `event_type` varchar(50) DEFAULT NULL,
  `event_timestamp` datetime DEFAULT CURRENT_TIMESTAMP,
  `tracked_time` decimal(10,2) DEFAULT NULL,
  `details` text,
  PRIMARY KEY (`id`),
  KEY `fk_tracking_card` (`card_id`),
  CONSTRAINT `fk_tracking_card` FOREIGN KEY (`card_id`) REFERENCES `cards` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
