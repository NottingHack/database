DROP TABLE IF EXISTS `membership_status_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `membership_status_notifications` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT NULL,
  `account_id` int(10) unsigned DEFAULT NULL,
  `bank_transaction_id` int(10) unsigned DEFAULT NULL,
  `issued_reason` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'NON_PAYMENT',
  `time_issued` datetime NOT NULL,
  `time_cleared` datetime DEFAULT NULL,
  `cleared_reason` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_3ACFFDCAA76ED395` (`user_id`),
  KEY `IDX_3ACFFDCA9B6B5FBA` (`account_id`),
  KEY `IDX_3ACFFDCAB898B7D6` (`bank_transaction_id`),
  CONSTRAINT `FK_3ACFFDCA9B6B5FBA` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`),
  CONSTRAINT `FK_3ACFFDCAA76ED395` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`),
  CONSTRAINT `FK_3ACFFDCAB898B7D6` FOREIGN KEY (`bank_transaction_id`) REFERENCES `bank_transactions` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

