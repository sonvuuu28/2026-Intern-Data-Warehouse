CREATE DATABASE `SkyOrderDB` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

-- SkyOrderDB.Bookings definition

CREATE TABLE `Bookings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Phone` varchar(20) NOT NULL,
  `Note` text,
  `GuestCount` int NOT NULL,
  `Email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OrderTime` datetime NOT NULL,
  `Status` int NOT NULL DEFAULT '0',
  `CreatedById` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedDate` datetime NOT NULL,
  `UpdatedById` varchar(50) DEFAULT NULL,
  `LastUpdated` datetime DEFAULT NULL,
  `Code` varchar(40) DEFAULT NULL,
  `QueueNumber` int DEFAULT NULL,
  `QueueStatus` int DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.Carts definition

CREATE TABLE `Carts` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `TableId` int NOT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `LastUpdated` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.DiscountMappings definition

CREATE TABLE `DiscountMappings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Code` varchar(200) NOT NULL,
  `RefId` int NOT NULL,
  `OrderProviderSystemName` varchar(100) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=524 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.DishLimits definition

CREATE TABLE `DishLimits` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `StoreId` int NOT NULL,
  `MenuItemId` int NOT NULL,
  `Quantity` int NOT NULL,
  `Date` datetime NOT NULL,
  `ChannelSystemName` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_DishLimits_Store_Date` (`StoreId`,`Date`)
) ENGINE=InnoDB AUTO_INCREMENT=4435 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.LocalizedProperty definition

CREATE TABLE `LocalizedProperty` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `LocaleKeyGroup` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `LocaleKey` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `LocaleValue` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `EntityId` int NOT NULL,
  `LanguageId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.MigrationVersionInfo definition

CREATE TABLE `MigrationVersionInfo` (
  `Version` bigint NOT NULL,
  `AppliedOn` datetime DEFAULT NULL,
  `Description` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  UNIQUE KEY `UC_Version` (`Version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.ModifierLimits definition

CREATE TABLE `ModifierLimits` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `StoreId` int NOT NULL,
  `ModifierId` int NOT NULL,
  `Quantity` int NOT NULL,
  `Date` datetime NOT NULL,
  `ChannelSystemName` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=624 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.OperationMetrics definition

CREATE TABLE `OperationMetrics` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `AgentId` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `OrderQueue` json DEFAULT NULL,
  `Network` json DEFAULT NULL,
  `Agent` json DEFAULT NULL,
  `MidServer` json DEFAULT NULL,
  `Printer` json DEFAULT NULL,
  `MasterData` json DEFAULT NULL,
  `OrderSync` json DEFAULT NULL,
  `StoreAvailability` json DEFAULT NULL,
  `OverallStatus` int DEFAULT NULL,
  `LastUpdated` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.OrderStatusHistories definition

CREATE TABLE `OrderStatusHistories` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `CurrentStatus` int NOT NULL,
  `CreatedOnUtc` datetime NOT NULL,
  `UpdatedOnUtc` datetime NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=16405 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.OrderStatusHistoryDetails definition

CREATE TABLE `OrderStatusHistoryDetails` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrderStatusHistoryId` int NOT NULL,
  `OrderId` int NOT NULL,
  `Metadata` longtext NOT NULL,
  `Status` int NOT NULL,
  `CreatedOnUtc` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_OrderStatusHistoryDetails_OrderStatusHistoryId` (`OrderStatusHistoryId`),
  KEY `FK_OrderStatusHistoryDetail_OrderId` (`OrderId`)
) ENGINE=InnoDB AUTO_INCREMENT=33427 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.Orders definition

CREATE TABLE `Orders` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `OrderNumber` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `OrderProviderSystemName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `PaymentMethodSystemName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `DeliveryMethodSystemName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `SubTotal` decimal(18,2) NOT NULL,
  `OrderTax` decimal(18,2) NOT NULL,
  `DeliveryFee` decimal(18,2) NOT NULL,
  `OrderDiscount` decimal(18,2) NOT NULL,
  `OrderTotal` decimal(18,2) NOT NULL,
  `Remarks` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `PartnerOrderId` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `SharedLink` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `OrderDate` datetime(6) NOT NULL,
  `SectionId` int NOT NULL,
  `OrderTypeId` int NOT NULL,
  `OrderStatusId` int NOT NULL,
  `PaymentStatusId` int NOT NULL,
  `DeliveryStatusId` int NOT NULL,
  `ReadyForPickup` datetime(6) DEFAULT NULL,
  `CustomerId` int NOT NULL,
  `CreatedOnUtc` datetime(6) NOT NULL,
  `AcceptTime` datetime(6) DEFAULT NULL,
  `CancelTime` datetime(6) DEFAULT NULL,
  `PickupTime` datetime(6) DEFAULT NULL,
  `CompleteTime` datetime(6) DEFAULT NULL,
  `ReturnTime` datetime(6) DEFAULT NULL,
  `LastUpdated` datetime(6) DEFAULT NULL,
  `Synced` int NOT NULL,
  `POSHallId` int NOT NULL,
  `POSTableId` int NOT NULL,
  `POSGuestTypeId` int NOT NULL,
  `POSGuestCount` int NOT NULL,
  `POSOrderCategoryId` int NOT NULL,
  `POSOrderTypeId` int NOT NULL,
  `POSDiscountId` int NOT NULL,
  `ChannelSystemName` varchar(100) DEFAULT NULL,
  `CustomerName` varchar(100) DEFAULT NULL,
  `CustomerPhone` varchar(20) DEFAULT NULL,
  `CustomerAddress` varchar(500) DEFAULT NULL,
  `EstimateDeliveryFee` decimal(18,2) DEFAULT NULL,
  `RiderName` varchar(100) DEFAULT NULL,
  `RiderPhone` varchar(20) DEFAULT NULL,
  `RecipientName` varchar(100) DEFAULT NULL,
  `RecipientPhone` varchar(20) DEFAULT NULL,
  `RecipientAddress` varchar(500) DEFAULT NULL,
  `ConfirmTime` datetime DEFAULT NULL,
  `RejectTime` datetime DEFAULT NULL,
  `ReadyTime` datetime DEFAULT NULL,
  `POSPaymentCode` int DEFAULT NULL,
  `OrderSyncStatusId` int NOT NULL,
  `OriginalOrderGuid` varchar(36) DEFAULT NULL,
  `NewStatusHistoryId` int DEFAULT NULL,
  `PreparingStatusHistoryId` int DEFAULT NULL,
  `ReadyStatusHistoryId` int DEFAULT NULL,
  `CompletedStatusHistoryId` int DEFAULT NULL,
  `DeliveryStatusHistoryId` int DEFAULT NULL,
  `Priority` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`Id`),
  KEY `IX_Orders_Org_Date` (`OrganizationId`,`OrderDate`),
  KEY `IX_Orders_Org_Store_Date` (`OrganizationId`,`StoreId`,`OrderDate`),
  KEY `IX_Orders_GuidString` (`GuidString`),
  KEY `IX_Orders_Org_Store_Date_OrderStatus` (`OrganizationId`,`StoreId`,`OrderDate`,`OrderStatusId`),
  KEY `IX_Orders_OrgId_StoreId_OrderDate` (`OrganizationId`,`StoreId`,`OrderDate`),
  KEY `IX_Orders_OrderTypeId_OrderStatusId` (`OrderTypeId`,`OrderStatusId`),
  KEY `IX_Orders_PaymentStatusId_DeliveryStatusId` (`PaymentStatusId`,`DeliveryStatusId`),
  KEY `IX_Orders_ChannelSystemName` (`ChannelSystemName`),
  KEY `IX_Orders_OrgId_StoreId_OrderDate_Id` (`OrganizationId`,`StoreId`,`OrderDate`,`Id` DESC),
  KEY `IX_Orders_OrgId_OrderStatusId_Id` (`OrganizationId`,`OrderStatusId`,`Id` DESC),
  KEY `IX_Orders_OrgId_ChannelSystemName_Id` (`OrganizationId`,`ChannelSystemName`,`Id` DESC),
  KEY `IX_Order_StoreId_PartnerOrderId` (`PartnerOrderId`,`StoreId`),
  KEY `IX_Orders_OriginalOrderGuid` (`OriginalOrderGuid`),
  KEY `IX_StoreMappings_StoreId_OrderProviderSystemName` (`StoreId`,`OrderProviderSystemName`)
) ENGINE=InnoDB AUTO_INCREMENT=1260971 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.PartnerItemMappings definition

CREATE TABLE `PartnerItemMappings` (
  `Id` int NOT NULL,
  `OrganizationId` int NOT NULL,
  `ItemId` int NOT NULL,
  `PartnerItemId` varchar(200) DEFAULT NULL,
  `OrderProviderSystemName` varchar(100) DEFAULT NULL,
  `Type` int NOT NULL,
  `CreatedOnUtc` datetime(6) DEFAULT NULL,
  `UpdatedOnUtc` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.ProviderHistories definition

CREATE TABLE `ProviderHistories` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `ProviderSystemName` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Tên hệ thống provider (VD: Order.VTI, Order.GrabFood)',
  `RequestId` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Request ID (correlation ID)',
  `TraceId` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Trace ID',
  `RequestTime` datetime(6) NOT NULL COMMENT 'Thời gian gửi request (UTC)',
  `HttpMethod` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'HTTP method (GET, POST, PUT, DELETE)',
  `Endpoint` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Endpoint URL',
  `RequestPayload` longtext COLLATE utf8mb4_unicode_ci COMMENT 'Request payload/body',
  `RequestHeaders` longtext COLLATE utf8mb4_unicode_ci COMMENT 'Request headers (JSON serialized)',
  `ResponseStatusCode` int DEFAULT NULL COMMENT 'HTTP status code của response',
  `ResponseContent` longtext COLLATE utf8mb4_unicode_ci COMMENT 'Response content/body',
  `ResponseHeaders` longtext COLLATE utf8mb4_unicode_ci COMMENT 'Response headers (JSON serialized)',
  `DurationMs` bigint DEFAULT NULL COMMENT 'Thời gian xử lý request (milliseconds)',
  `Status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Trạng thái request (Success, Failed, Timeout, etc.)',
  `ErrorMessage` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Thông báo lỗi nếu request thất bại',
  `ResponseTime` datetime(6) DEFAULT NULL COMMENT 'Thời gian nhận response (UTC)',
  `Metadata` longtext COLLATE utf8mb4_unicode_ci COMMENT 'Metadata bổ sung (JSON serialized)',
  `EntityType` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Loại entity gây ra API call (VD: DishLimit, Order, ModifierLimit)',
  `EntityId` int DEFAULT NULL COMMENT 'ID của entity gây ra API call',
  `Action` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Hành động được thực hiện (VD: UpdateMenuAvailable, UpdateOrderState)',
  `CreatedOnUtc` datetime(6) NOT NULL COMMENT 'Thời gian tạo record (UTC)',
  `LastUpdated` datetime(6) DEFAULT NULL COMMENT 'Thời gian cập nhật lần cuối (UTC)',
  `ActorType` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_ProviderHistory_Org_Store` (`OrganizationId`,`StoreId`),
  KEY `IX_ProviderHistory_RequestTime` (`RequestTime`),
  KEY `IX_ProviderHistory_RequestId` (`RequestId`),
  KEY `IX_ProviderHistory_TraceId` (`TraceId`),
  KEY `IX_ProviderHistory_Provider` (`ProviderSystemName`),
  KEY `IX_ProviderHistory_Status` (`Status`),
  KEY `IX_ProviderHistory_Entity` (`EntityType`,`EntityId`),
  KEY `IX_ProviderHistory_Action` (`Action`),
  KEY `IX_ProviderHistory_Entity_Action` (`EntityType`,`EntityId`,`Action`)
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Lịch sử gọi API sang đối tác (provider services)';


-- SkyOrderDB.ScheduleTasks definition

CREATE TABLE `ScheduleTasks` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(400) NOT NULL,
  `Type` varchar(400) NOT NULL,
  `Seconds` int NOT NULL,
  `LastEnabledUtc` datetime DEFAULT NULL,
  `Enabled` tinyint NOT NULL,
  `StopOnError` tinyint NOT NULL,
  `LastStartUtc` datetime DEFAULT NULL,
  `LastEndUtc` datetime DEFAULT NULL,
  `LastSuccessUtc` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_ScheduleTasks_Type_Id` (`Type`,`Id` DESC)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.Settings definition

CREATE TABLE `Settings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Value` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `StoreId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Settings_OrganizationId` (`OrganizationId`),
  KEY `IX_Settings_OrganizationId_Id` (`OrganizationId`,`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=15678 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.StoreBusinessPeriodMapping definition

CREATE TABLE `StoreBusinessPeriodMapping` (
  `id` int NOT NULL AUTO_INCREMENT,
  `StoreId` int DEFAULT NULL,
  `BusinessPeriodId` int DEFAULT NULL,
  `ChannelSystemNames` varchar(250) DEFAULT NULL,
  `State` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.StoreMappings definition

CREATE TABLE `StoreMappings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `PartnerStoreCode` varchar(200) NOT NULL,
  `StoreId` int NOT NULL,
  `OrderProviderSystemName` varchar(200) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_StoreMappings_PartnerStoreCode_OrderProviderSystemName` (`PartnerStoreCode`,`OrderProviderSystemName`),
  KEY `IX_StoreMappings_PartnerStoreCode_OrderProviderSystemName_Id` (`PartnerStoreCode`,`OrderProviderSystemName`,`Id`),
  KEY `IX_StoreMappings_StoreId_OrderProviderSystemName` (`StoreId`,`OrderProviderSystemName`,`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=945 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.VTI_Orders definition

CREATE TABLE `VTI_Orders` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `OrderGuid` varchar(38) NOT NULL,
  `CheckGuid` varchar(38) NOT NULL,
  `SubTotal` decimal(18,2) NOT NULL,
  `OrderTax` decimal(18,2) NOT NULL,
  `OrderDiscount` decimal(18,2) NOT NULL,
  `OrderTotal` decimal(18,2) NOT NULL,
  `ReceiptNum` int NOT NULL,
  `OrderDate` datetime NOT NULL,
  `OrderStatusId` int NOT NULL,
  `Synced` int NOT NULL,
  `CreatedOnUtc` datetime NOT NULL,
  `LastUpdated` datetime DEFAULT NULL,
  `RetryCount` int DEFAULT NULL,
  `LastErrorMessage` text,
  `SyncStartedAt` datetime DEFAULT NULL,
  `LastRetryAt` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_VTIOrders_OrgId_StoreId_Synced` (`OrganizationId`,`StoreId`,`Synced`),
  KEY `IX_VTIOrders_OrgId_StoreId_OrderStatusId_Synced` (`OrganizationId`,`StoreId`,`OrderStatusId`,`Synced`),
  KEY `IX_VTIOrders_OrgId_StoreId_OrderStatusId` (`OrganizationId`,`StoreId`,`OrderStatusId`),
  KEY `IX_VTIOrders_OrgId_StoreId_CheckGuid` (`OrganizationId`,`StoreId`,`CheckGuid`)
) ENGINE=InnoDB AUTO_INCREMENT=2031962 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.CartItems definition

CREATE TABLE `CartItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `CartId` int NOT NULL,
  `ItemId` int NOT NULL,
  `ItemName` varchar(250) DEFAULT NULL,
  `UnitName` varchar(250) DEFAULT NULL,
  `Price` decimal(18,2) DEFAULT NULL,
  `Quantity` int DEFAULT NULL,
  `Amount` decimal(18,2) DEFAULT NULL,
  `SortOrder` int DEFAULT NULL,
  `RefId` int DEFAULT NULL,
  `IsCombo` int DEFAULT NULL,
  `IsComboComp` int DEFAULT NULL,
  `ComboUni` varchar(250) DEFAULT NULL,
  `State` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `FK_CartItems_CartId` (`CartId`),
  CONSTRAINT `FK_CartItems_CartId` FOREIGN KEY (`CartId`) REFERENCES `Carts` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.CartModifiers definition

CREATE TABLE `CartModifiers` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `CartItemId` int NOT NULL,
  `ItemId` int NOT NULL,
  `ItemName` varchar(250) DEFAULT NULL,
  `UnitName` varchar(50) DEFAULT NULL,
  `Price` decimal(18,2) DEFAULT NULL,
  `Quantity` int DEFAULT NULL,
  `Amount` decimal(18,2) DEFAULT NULL,
  `SortOrder` int DEFAULT NULL,
  `RefId` int DEFAULT NULL,
  `DishId` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `FK_CartModifiers_CartItemId` (`CartItemId`),
  CONSTRAINT `FK_CartModifiers_CartItemId` FOREIGN KEY (`CartItemId`) REFERENCES `CartItems` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.OrderDiscounts definition

CREATE TABLE `OrderDiscounts` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrderId` int NOT NULL,
  `DiscountCode` varchar(100) NOT NULL,
  `DiscountRefId` int NOT NULL,
  `Amount` decimal(18,2) NOT NULL,
  `Type` int NOT NULL,
  `CreatedOnUtc` datetime NOT NULL,
  `LastUpdated` datetime DEFAULT NULL,
  `ItemId` int DEFAULT NULL,
  `ItemName` varchar(100) DEFAULT NULL,
  `LineGuid` varchar(36) DEFAULT NULL,
  `OrderItemId` int DEFAULT NULL,
  `CardCode` varchar(25) DEFAULT NULL,
  `Interface` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `FK_OrderDiscounts_OrderId_Orders_Id` (`OrderId`),
  CONSTRAINT `FK_OrderDiscounts_OrderId_Orders_Id` FOREIGN KEY (`OrderId`) REFERENCES `Orders` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2069306 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.OrderItems definition

CREATE TABLE `OrderItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrderId` int NOT NULL,
  `ItemName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `UnitName` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Price` decimal(18,2) NOT NULL,
  `Quantity` decimal(18,2) NOT NULL,
  `Amount` decimal(18,2) NOT NULL,
  `SortOrder` int NOT NULL,
  `ItemId` int NOT NULL,
  `RefId` int NOT NULL,
  `IsCombo` tinyint(1) NOT NULL,
  `IsComboComp` tinyint(1) NOT NULL,
  `ComboUni` int NOT NULL,
  `State` int NOT NULL,
  `CreatedTime` datetime(6) NOT NULL,
  `PrintedTime` datetime(6) DEFAULT NULL,
  `LineGuid` varchar(36) NOT NULL,
  `Remarks` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_CE5BE97095299D2855199CBFCCF3D9315954F697` (`OrderId`),
  CONSTRAINT `FK_79D112EC2DD044712B996FFB6F7C5EEA3A588DE5` FOREIGN KEY (`OrderId`) REFERENCES `Orders` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2287759 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.OrderModifiers definition

CREATE TABLE `OrderModifiers` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrderItemId` int NOT NULL,
  `ItemName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `UnitName` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Price` decimal(18,2) NOT NULL,
  `Quantity` decimal(18,2) NOT NULL,
  `Amount` decimal(18,2) NOT NULL,
  `SortOrder` int NOT NULL,
  `ItemId` int NOT NULL,
  `RefId` int NOT NULL,
  `DishId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_92D81508BFF559B74A9FE1E3B4FF56F0DE00D775` (`OrderItemId`),
  CONSTRAINT `FK_C9CFA8316A1D3B82FDCE53D5394FC59F3D14C045` FOREIGN KEY (`OrderItemId`) REFERENCES `OrderItems` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=598788 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.OrderNotes definition

CREATE TABLE `OrderNotes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrderId` int NOT NULL,
  `Note` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `CreatedOnUtc` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_27D320766CD867336CDF2C33E39F062B397BE92F` (`OrderId`),
  CONSTRAINT `FK_114564097E8E636D11190EB17B9C28E2C80AF77D` FOREIGN KEY (`OrderId`) REFERENCES `Orders` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=730999 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.OrdersVoid definition

CREATE TABLE `OrdersVoid` (
  `id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int DEFAULT NULL,
  `StoreId` int DEFAULT NULL,
  `OrderId` int DEFAULT NULL,
  `VoidReasonId` int DEFAULT NULL,
  `VoidDate` datetime DEFAULT NULL,
  `CreatedOnUtc` datetime DEFAULT NULL,
  `LastUpdated` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_OrdersVoid_OrderId` (`OrderId`),
  CONSTRAINT `FK_OrdersVoid_OrderId` FOREIGN KEY (`OrderId`) REFERENCES `Orders` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyOrderDB.Shipments definition

CREATE TABLE `Shipments` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrderId` int NOT NULL,
  `TrackingCode` varchar(100) DEFAULT NULL,
  `TrackingUrl` varchar(500) DEFAULT NULL,
  `PartnerType` varchar(20) DEFAULT NULL,
  `State` varchar(20) DEFAULT NULL,
  `RiderName` varchar(250) DEFAULT NULL,
  `RiderPhone` varchar(20) DEFAULT NULL,
  `CreatedOnUtc` datetime DEFAULT NULL,
  `DistanceInMetres` int DEFAULT NULL,
  `FailedReason` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `FK_OrderDeliveries_OrderId_Order_Id` (`OrderId`),
  CONSTRAINT `FK_OrderDeliveries_OrderId_Order_Id` FOREIGN KEY (`OrderId`) REFERENCES `Orders` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=881309 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;