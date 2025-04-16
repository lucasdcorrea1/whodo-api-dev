DROP TABLE IF EXISTS `cards`; 

CREATE TABLE IF NOT EXISTS `cards` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `custom_data` text,
  `comments` text,
  `status` varchar(50) DEFAULT 'todo',
  `priority` int DEFAULT '1',
  `estimated_delivery` datetime DEFAULT NULL,
  `development_hours` decimal(10,2) DEFAULT NULL,
  `company_id` bigint DEFAULT NULL,
  `is_recurring` tinyint(1) DEFAULT '0',
  `recurrence_type` varchar(50) DEFAULT NULL,
  `sync_recurrence` tinyint(1) DEFAULT '0',
  `recurrence_id` varchar(255) DEFAULT NULL,
  `tracking_started_at` datetime DEFAULT NULL,
  `total_tracked_time` decimal(10,2) DEFAULT '0.00',
  `toggle_count` int DEFAULT '0',
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `task_id` varchar(255) DEFAULT NULL,
  `scheduled` tinyint(1) DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_project` (`company_id`),
  CONSTRAINT `fk_project` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=1742410515084 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
