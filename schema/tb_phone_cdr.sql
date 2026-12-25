DROP TABLE IF EXISTS `phone_cdr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `phone_cdr` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `source` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `destination` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `disposition` int(10) unsigned NOT NULL,
  `start_date_time` datetime NOT NULL,
  `answered_date_time` datetime DEFAULT NULL,
  `end_date_time` datetime NOT NULL,
  `duration_seconds` int(10) unsigned NOT NULL,
  `billable_seconds` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

