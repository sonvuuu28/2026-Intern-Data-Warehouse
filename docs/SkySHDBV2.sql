CREATE DATABASE `SkySHDBV2` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

-- SkySHDBV2.ContactTypes definition

CREATE TABLE `ContactTypes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Code` varchar(100) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `CreatedDate` datetime NOT NULL,
  `UpdatedDate` datetime NOT NULL,
  `Status` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.DocRefs definition

CREATE TABLE `DocRefs` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `DocId` int DEFAULT NULL,
  `DocTypeId` int DEFAULT NULL,
  `RefDocId` int DEFAULT NULL,
  `RefDocTypeId` int DEFAULT NULL,
  `CreatedDate` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=960 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.DocTemplateItems definition

CREATE TABLE `DocTemplateItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `TemplateId` int NOT NULL,
  `Quantity` decimal(18,6) DEFAULT NULL,
  `ProductId` int NOT NULL,
  `UnitId` int NOT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=157 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.DocTemplates definition

CREATE TABLE `DocTemplates` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `Type` int NOT NULL,
  `IsForAllStores` tinyint(1) NOT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.GoodsIssues definition

CREATE TABLE `GoodsIssues` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `MovementTypeId` int DEFAULT NULL,
  `DocDate` date NOT NULL,
  `DocNumber` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DocStatus` int NOT NULL,
  `Notes` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `StockId` int DEFAULT NULL,
  `ToStoreId` int DEFAULT NULL,
  `Status` int DEFAULT NULL,
  `CreatedBy` varchar(100) DEFAULT NULL,
  `UpdatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  `IssuedBy` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=175 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.GoodsReceipts definition

CREATE TABLE `GoodsReceipts` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `MovementTypeId` int DEFAULT NULL,
  `StockId` int DEFAULT NULL,
  `SupplierId` int NOT NULL,
  `DocDate` date NOT NULL,
  `DocNumber` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DocStatus` int NOT NULL,
  `InvoiceNumber` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Notes` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Status` int DEFAULT NULL,
  `CreatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `UpdatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  `ReceivedBy` varchar(100) DEFAULT NULL,
  `BatchNumber` varchar(30) DEFAULT NULL,
  `SerialNumber` varchar(30) DEFAULT NULL,
  `InputType` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IDX_DocDate` (`DocDate`),
  KEY `IDX_OrganizationId` (`OrganizationId`),
  KEY `IDX_StoreId` (`StoreId`)
) ENGINE=InnoDB AUTO_INCREMENT=530 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.GoodsReturns definition

CREATE TABLE `GoodsReturns` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `MovementTypeId` int DEFAULT NULL,
  `StockId` int DEFAULT NULL,
  `SupplierId` int NOT NULL,
  `DocDate` date NOT NULL,
  `DocNumber` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DocStatus` int NOT NULL,
  `Notes` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `UpdatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Status` int DEFAULT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  `IssuedBy` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.GoodsTransfers definition

CREATE TABLE `GoodsTransfers` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `MovementTypeId` int DEFAULT NULL,
  `FromStoreId` int NOT NULL,
  `ToStoreId` int NOT NULL,
  `StockId` int DEFAULT NULL,
  `DocDate` date NOT NULL,
  `DocNumber` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DocStatus` int NOT NULL,
  `Notes` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Status` int DEFAULT NULL,
  `CreatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `UpdatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  `IssuedBy` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=118 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.InventoryDailySnapshots definition

CREATE TABLE `InventoryDailySnapshots` (
  `Id` int NOT NULL,
  `SnapshotDate` date NOT NULL,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `StockId` int NOT NULL,
  `ProductId` int NOT NULL,
  `OpeningQty` int DEFAULT NULL,
  `InQty` int DEFAULT NULL,
  `OutQty` int DEFAULT NULL,
  `SaleQty` int DEFAULT NULL,
  `WasteQty` int DEFAULT NULL,
  `AdjustPlusQty` int DEFAULT NULL,
  `AdjustMinusQty` int DEFAULT NULL,
  `StockCountPlusQty` int DEFAULT NULL,
  `StockCountMinusQty` int DEFAULT NULL,
  `ClosingQty` int DEFAULT NULL,
  `LastRecalcAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`,`SnapshotDate`,`OrganizationId`,`StoreId`,`StockId`,`ProductId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.InventoryMovements definition

CREATE TABLE `InventoryMovements` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `MovementType` int DEFAULT NULL,
  `SourceType` int NOT NULL,
  `SourceId` int NOT NULL COMMENT 'Id chứng từ gốc',
  `DocumentNo` varchar(50) DEFAULT NULL,
  `EffectiveDate` date NOT NULL COMMENT 'Ngày ảnh hưởng tồn',
  `Status` int NOT NULL COMMENT 'Draft/Posted/Void',
  `IsDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_InventoryMovements_Org_Store_Date_Type` (`OrganizationId`,`StoreId`,`EffectiveDate`,`SourceType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.InventoryProcessTrackers definition

CREATE TABLE `InventoryProcessTrackers` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `EventId` char(36) NOT NULL,
  `Payload` longtext NOT NULL,
  `Status` int DEFAULT NULL,
  `ErrorMessage` varchar(2000) DEFAULT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  `DocNumber` varchar(30) NOT NULL,
  `StoreId` int DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.KPMGItemsTMP definition

CREATE TABLE `KPMGItemsTMP` (
  `id` int NOT NULL AUTO_INCREMENT,
  `EntityCode` varchar(4) NOT NULL,
  `CompanyName` varchar(250) NOT NULL,
  `ItemNumber` varchar(250) NOT NULL,
  `ProductName` varchar(250) NOT NULL,
  `AltName` varchar(250) DEFAULT NULL,
  `InventoryUnitId` varchar(250) NOT NULL,
  `PurchaseUnitId` varchar(250) DEFAULT NULL,
  `SalesUnitId` varchar(250) DEFAULT NULL,
  `BomUnitId` varchar(250) DEFAULT NULL,
  `SalesTaxItemGroupId` varchar(250) NOT NULL,
  `PurchaseTaxItemGroupId` varchar(250) DEFAULT NULL,
  `RetailProductCategory` varchar(250) DEFAULT NULL,
  `ItemModelGroupId` varchar(250) DEFAULT NULL,
  `ItemGroupId` varchar(250) NOT NULL,
  `ConfigurationId` varchar(250) DEFAULT NULL,
  `ProductLifecycleStateId` varchar(250) DEFAULT NULL,
  `LimitTime` tinyint NOT NULL,
  `LtoStartDate` datetime DEFAULT NULL,
  `LtoEndDate` datetime DEFAULT NULL,
  `MerchandiseBarcode` tinyint DEFAULT NULL,
  `Level` varchar(250) DEFAULT NULL,
  `ProductType` varchar(250) DEFAULT NULL,
  `ProductNumber` varchar(250) NOT NULL,
  `IsDeleted` tinyint DEFAULT NULL,
  `Synced` int DEFAULT NULL,
  `CreatedOnUtc` datetime DEFAULT NULL,
  `SyncedOnUtc` datetime DEFAULT NULL,
  `StgOutId` varchar(250) NOT NULL,
  `ErrorMessage` varchar(250) DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `Modifiers` varchar(250) DEFAULT NULL,
  `InvoiceName` varchar(250) DEFAULT NULL,
  `ShowOnMenu` tinyint DEFAULT NULL,
  `ExtCode` varchar(250) DEFAULT NULL,
  `SalesUnitIdVN` varchar(250) DEFAULT NULL,
  `Season` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.KPMG_BOMDetails definition

CREATE TABLE `KPMG_BOMDetails` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `BomId` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `LineNum` varchar(31) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `ItemId` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `BomQty` decimal(20,6) NOT NULL DEFAULT (0),
  `BomQtySerie` decimal(20,6) NOT NULL DEFAULT (0),
  `UnitId` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `Synced` tinyint(1) NOT NULL,
  `CreatedOnUtc` datetime(6) NOT NULL,
  `SyncedOnUtc` datetime(6) DEFAULT NULL,
  `ErrorMessage` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IDX_BomId` (`BomId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=209 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.KPMG_BOMs definition

CREATE TABLE `KPMG_BOMs` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `BomId` varchar(30) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `ItemGroupId` varchar(20) NOT NULL,
  `SiteId` varchar(20) NOT NULL,
  `ItemId` varchar(20) NOT NULL,
  `InventSiteId` varchar(20) NOT NULL,
  `FromQty` decimal(20,6) NOT NULL,
  `FromDate` datetime(6) DEFAULT NULL,
  `ToDate` datetime(6) DEFAULT NULL,
  `Active` tinyint(1) NOT NULL,
  `IsDeleted` tinyint(1) NOT NULL,
  `Synced` tinyint(1) NOT NULL,
  `CreatedOnUtc` datetime(6) NOT NULL,
  `SyncedOnUtc` datetime(6) DEFAULT NULL,
  `ErrorMessage` varchar(250) DEFAULT NULL,
  `StgOutId` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.KPMG_ShipmentItems definition

CREATE TABLE `KPMG_ShipmentItems` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ShipmentId` int NOT NULL,
  `ItemId` varchar(250) NOT NULL,
  `TransferQty` float NOT NULL,
  `Synced` tinyint DEFAULT NULL,
  `CreatedOnUtc` datetime DEFAULT NULL,
  `SyncedOnUtc` datetime DEFAULT NULL,
  `ErrorMessage` varchar(250) DEFAULT NULL,
  `ShippedQty` decimal(18,4) DEFAULT NULL,
  `ShipRemainQty` float DEFAULT NULL,
  `ReceivedQty` float DEFAULT NULL,
  `ReceivedRemainQty` float DEFAULT NULL,
  `InventoryUnit` varchar(250) DEFAULT NULL,
  `ShipDate` datetime DEFAULT NULL,
  `ReceiveDate` datetime DEFAULT NULL,
  `BatchNumber` varchar(60) DEFAULT NULL,
  `SerialNumber` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=209 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.KPMG_Shipments definition

CREATE TABLE `KPMG_Shipments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `StoreCode` varchar(250) NOT NULL,
  `StoreOrderNumber` varchar(250) NOT NULL,
  `ShipmentNumber` varchar(250) NOT NULL,
  `ShipDate` datetime DEFAULT NULL,
  `FromWarehouse` varchar(250) DEFAULT NULL,
  `Synced` tinyint DEFAULT NULL,
  `CreatedOnUtc` datetime DEFAULT NULL,
  `SyncedOnUtc` datetime DEFAULT NULL,
  `ErrorMessage` varchar(250) DEFAULT NULL,
  `ToWarehouse` varchar(250) DEFAULT NULL,
  `ReceiveDate` datetime DEFAULT NULL,
  `StgOutId` varchar(250) DEFAULT NULL,
  `TransferOrderNumber` varchar(250) DEFAULT NULL,
  `TransferType` varchar(250) DEFAULT NULL,
  `TransferStatus` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=554 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.KPMG_Stores definition

CREATE TABLE `KPMG_Stores` (
  `id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `StoreCode` varchar(250) NOT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.KPMG_UOMConversions definition

CREATE TABLE `KPMG_UOMConversions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ItemNumber` varchar(250) NOT NULL,
  `ToUnit` varchar(250) NOT NULL,
  `ConversionRate` decimal(18,4) NOT NULL,
  `Rounding` varchar(250) NOT NULL,
  `FromUnit` varchar(250) NOT NULL,
  `Synced` tinyint DEFAULT NULL,
  `IsDeleted` tinyint DEFAULT NULL,
  `CreatedOnUtc` datetime DEFAULT NULL,
  `SyncedOnUtc` datetime DEFAULT NULL,
  `StgOutId` varchar(250) DEFAULT NULL,
  `ErrorMessage` varchar(250) DEFAULT NULL,
  `OrganizationId` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=636 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.KPMG_VendorContacts definition

CREATE TABLE `KPMG_VendorContacts` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `VendorId` varchar(250) NOT NULL,
  `Description` varchar(250) DEFAULT NULL,
  `Type` varchar(250) DEFAULT NULL,
  `Detail` varchar(250) DEFAULT NULL,
  `Synced` tinyint DEFAULT NULL,
  `CreatedOnUtc` datetime DEFAULT NULL,
  `SyncedOnUtc` datetime DEFAULT NULL,
  `ErrorMessage` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=218 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.KPMG_VendorItems definition

CREATE TABLE `KPMG_VendorItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `VendorId` varchar(250) NOT NULL,
  `ItemNumber` varchar(250) DEFAULT NULL,
  `ValidFrom` datetime NOT NULL,
  `ValidTo` datetime DEFAULT NULL,
  `Synced` tinyint DEFAULT NULL,
  `CreatedOnUtc` datetime DEFAULT NULL,
  `SyncedOnUtc` datetime DEFAULT NULL,
  `ErrorMessage` varchar(250) DEFAULT NULL,
  `StoreCode` varchar(1000) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=461 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.KPMG_Vendors definition

CREATE TABLE `KPMG_Vendors` (
  `id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `VendorAccount` varchar(250) NOT NULL,
  `Name` varchar(250) DEFAULT NULL,
  `IsCompany` tinyint(1) DEFAULT NULL,
  `TaxCode` varchar(250) DEFAULT NULL,
  `Address` varchar(250) DEFAULT NULL,
  `StgOutId` varchar(250) NOT NULL,
  `Synced` tinyint(1) DEFAULT NULL,
  `CreatedOnUtc` datetime DEFAULT NULL,
  `SyncedOnUtc` datetime DEFAULT NULL,
  `ErrorMessage` varchar(250) DEFAULT NULL,
  `IsIndividual` tinyint(1) DEFAULT NULL,
  `PhoneNumber` varchar(250) DEFAULT NULL,
  `Email` varchar(250) DEFAULT NULL,
  `VendorActive` tinyint DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=209 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.LocalizedProperty definition

CREATE TABLE `LocalizedProperty` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `LocaleKeyGroup` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `LocaleKey` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `LocaleValue` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `EntityId` int NOT NULL,
  `LanguageId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.MigrationVersionInfo definition

CREATE TABLE `MigrationVersionInfo` (
  `Version` bigint NOT NULL,
  `AppliedOn` datetime DEFAULT NULL,
  `Description` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  UNIQUE KEY `UC_Version` (`Version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.MovementTypes definition

CREATE TABLE `MovementTypes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Code` varchar(40) DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `Status` int DEFAULT NULL,
  `DocTypeFlags` int NOT NULL DEFAULT '0',
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.NotificationLogs definition

CREATE TABLE `NotificationLogs` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL DEFAULT '0',
  `StoreId` int NOT NULL DEFAULT '0',
  `UID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Status` int NOT NULL DEFAULT '1',
  `NotificationStatus` int NOT NULL DEFAULT '1',
  `ReferenceId` int NOT NULL DEFAULT '0',
  `ReferenceType` int NOT NULL DEFAULT '0',
  `NotificationType` int NOT NULL DEFAULT '0',
  `Receivers` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `SendDate` datetime(6) NOT NULL,
  `SentDate` datetime(6) DEFAULT NULL,
  `FailedDate` datetime(6) DEFAULT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  `ErrorMessage` varchar(10000) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `ReferenceId_ReferenceType` (`ReferenceId`,`ReferenceType`,`NotificationType`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=186 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.NumberGenerators definition

CREATE TABLE `NumberGenerators` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Pattern` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `code` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `LastUpdated` datetime(6) NOT NULL,
  `Current` int NOT NULL,
  `Next` int NOT NULL,
  `OrganizationId` int DEFAULT NULL,
  `StoreId` int DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.Operations definition

CREATE TABLE `Operations` (
  `Id` int NOT NULL,
  `Code` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `UK_Operations_Code` (`Code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- SkySHDBV2.ProductGroups definition

CREATE TABLE `ProductGroups` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT (uuid()),
  `Name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `ParentGuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL,
  `ParentId` int NOT NULL,
  `Status` int DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE,
  UNIQUE KEY `UQ_ProductGroups_Guid` (`Guid`) USING BTREE,
  KEY `IX_ProductGroups_OrganizationId` (`OrganizationId`) USING BTREE,
  KEY `IX_ProductGroups_ParentGuid` (`ParentGuid`) USING BTREE,
  KEY `IX_ProductGroups_ParentId` (`ParentId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.Products definition

CREATE TABLE `Products` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT (uuid()),
  `Name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `SKU` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ExtId` varchar(45) DEFAULT NULL,
  `RK7Code` int DEFAULT NULL,
  `IsProduce` tinyint DEFAULT NULL,
  `CreatedDate` datetime(6) DEFAULT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  `ProductGroupId` int NOT NULL,
  `Status` int NOT NULL,
  `RecipeId` int NOT NULL DEFAULT '0',
  `ProductType` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1172 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.PurchaseRequestItems definition

CREATE TABLE `PurchaseRequestItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `PurchaseRequestId` int NOT NULL,
  `ProductId` int NOT NULL,
  `Quantity` decimal(18,2) NOT NULL DEFAULT '0.00',
  `ConfirmQty` decimal(18,2) DEFAULT '0.00',
  `UnitId` int NOT NULL,
  `Notes` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedDate` datetime(6) DEFAULT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `UQ_Guid` (`Guid`),
  KEY `IX_PurchaseRequestId` (`PurchaseRequestId`),
  KEY `IX_ProductId` (`ProductId`),
  KEY `IX_OrganizationId` (`OrganizationId`)
) ENGINE=InnoDB AUTO_INCREMENT=432 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.PurchaseRequests definition

CREATE TABLE `PurchaseRequests` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `FromStoreId` int DEFAULT NULL,
  `ToStoreId` int NOT NULL,
  `DocNumber` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DocDate` date NOT NULL,
  `DocStatus` tinyint NOT NULL DEFAULT '0',
  `Notes` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `StockId` int DEFAULT NULL,
  `RequestedBy` varchar(100) DEFAULT NULL,
  `CreatedBy` varchar(100) DEFAULT NULL,
  `UpdatedBy` varchar(100) DEFAULT NULL,
  `CreatedDate` datetime(6) DEFAULT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  `ExpectedReceiveDate` datetime(6) NOT NULL DEFAULT (utc_date()),
  `Status` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`Id`),
  UNIQUE KEY `UK_PurchaseRequests_DocNumber` (`DocNumber`),
  UNIQUE KEY `UK_PurchaseRequests_Guid` (`Guid`)
) ENGINE=InnoDB AUTO_INCREMENT=162 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.RecipeGroups definition

CREATE TABLE `RecipeGroups` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` varchar(36) NOT NULL,
  `OrganizationId` int NOT NULL,
  `ParentId` int NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Code` varchar(100) DEFAULT NULL,
  `Status` int NOT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.RefTables definition

CREATE TABLE `RefTables` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.RefVersions definition

CREATE TABLE `RefVersions` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `RefId` int NOT NULL COMMENT 'Entity type being versioned',
  `OrganizationId` int DEFAULT NULL,
  `DataVersion` int NOT NULL,
  `ItemCount` int DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=168 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.ScheduleTask definition

CREATE TABLE `ScheduleTask` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Type` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Seconds` int NOT NULL,
  `LastEnabledUtc` datetime(6) DEFAULT NULL,
  `Enabled` tinyint(1) NOT NULL,
  `StopOnError` tinyint(1) NOT NULL,
  `LastStartUtc` datetime(6) DEFAULT NULL,
  `LastEndUtc` datetime(6) DEFAULT NULL,
  `LastSuccessUtc` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.Settings definition

CREATE TABLE `Settings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Value` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `StoreId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=197 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.ShipmentItems definition

CREATE TABLE `ShipmentItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `ShipmentId` int NOT NULL,
  `ProductId` int NOT NULL,
  `Quantity` decimal(18,2) NOT NULL DEFAULT '0.00',
  `UnitId` int NOT NULL,
  `Notes` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedDate` datetime(6) DEFAULT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  `TransferQuantity` decimal(20,4) DEFAULT NULL,
  `BatchNumber` varchar(60) DEFAULT NULL,
  `SerialNumber` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE,
  UNIQUE KEY `UQ_Guid` (`Guid`) USING BTREE,
  KEY `IX_ShipmentId` (`ShipmentId`) USING BTREE,
  KEY `IX_ProductId` (`ProductId`) USING BTREE,
  KEY `IX_OrganizationId` (`OrganizationId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1098 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.Shipments definition

CREATE TABLE `Shipments` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `ToStoreId` int NOT NULL,
  `DocNumber` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DocDate` date NOT NULL,
  `DocStatus` tinyint NOT NULL DEFAULT '0',
  `Notes` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `RequestedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `UpdatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedDate` datetime(6) DEFAULT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  `ExtId` char(50) DEFAULT NULL,
  `ExtCode` char(50) DEFAULT NULL,
  `TrackingNumber` varchar(250) DEFAULT NULL,
  `FromStoreId` int DEFAULT NULL,
  `FromStockId` int DEFAULT NULL,
  `Status` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`Id`) USING BTREE,
  UNIQUE KEY `UK_Shipments_DocNumber` (`DocNumber`) USING BTREE,
  UNIQUE KEY `UK_Shipments_Guid` (`Guid`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=142 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.StockBalanceReserves definition

CREATE TABLE `StockBalanceReserves` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL DEFAULT '0',
  `StoreId` int NOT NULL DEFAULT '0',
  `StockId` int NOT NULL DEFAULT '0',
  `ProductId` int NOT NULL,
  `MinReserve` decimal(20,6) NOT NULL DEFAULT (0),
  `MaxReserve` decimal(20,6) NOT NULL DEFAULT (0),
  `CreatedDate` datetime NOT NULL DEFAULT (utc_date()),
  `UpdatedDate` datetime NOT NULL DEFAULT (utc_date()),
  PRIMARY KEY (`Id`),
  UNIQUE KEY `uq_Reserves_Org_Store_Stock_Product` (`OrganizationId`,`StoreId`,`StockId`,`ProductId`),
  KEY `Idx_Reserves_OrganizationId` (`OrganizationId`) USING BTREE,
  KEY `Idx_Reserves_StoreId` (`StoreId`) USING BTREE,
  KEY `Idx_Reserves_StockId` (`StockId`) USING BTREE,
  KEY `Idx_Reserves_ProductId` (`ProductId`)
) ENGINE=InnoDB AUTO_INCREMENT=277 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.StockBalances definition

CREATE TABLE `StockBalances` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT (uuid()),
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `StockId` int NOT NULL,
  `ProductId` int NOT NULL,
  `Quantity` decimal(18,2) NOT NULL DEFAULT '0.00',
  `UpdatedDateTime` datetime(6) NOT NULL,
  `UpdatedDateOnly` date NOT NULL,
  `UnitId` int DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE,
  UNIQUE KEY `uq_stockbalance` (`OrganizationId`,`StoreId`,`StockId`,`ProductId`,`UpdatedDateOnly`) USING BTREE,
  KEY `idx_stockbalance_org` (`OrganizationId`) USING BTREE,
  KEY `idx_stockbalance_store` (`StoreId`) USING BTREE,
  KEY `idx_stockbalance_product` (`ProductId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=841 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.StockCounts definition

CREATE TABLE `StockCounts` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  `Status` int DEFAULT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  `MovementTypeId` int DEFAULT NULL,
  `DocDate` date NOT NULL,
  `DocNumber` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `StockId` int NOT NULL,
  `Notes` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `UpdatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `StoreId` int NOT NULL,
  `DocStatus` int NOT NULL,
  `IssuedBy` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=105 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.Stocks definition

CREATE TABLE `Stocks` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(100) DEFAULT NULL,
  `Status` int NOT NULL,
  `Deleted` tinyint(1) NOT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  `StoreId` int NOT NULL DEFAULT '0',
  `CompanyId` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.StoreMappings definition

CREATE TABLE `StoreMappings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `EntityName` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `StoreId` int NOT NULL,
  `EntityId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.Store_Supplier_Items definition

CREATE TABLE `Store_Supplier_Items` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `SupplierId` int NOT NULL,
  `ProductId` int NOT NULL,
  `ProductGroupId` int NOT NULL,
  `StartDate` date NOT NULL,
  `EndDate` date DEFAULT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1146 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.Store_Suppliers definition

CREATE TABLE `Store_Suppliers` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `SupplierId` int NOT NULL,
  `StartDate` date DEFAULT NULL,
  `EndDate` date DEFAULT NULL,
  `CreatedDate` datetime NOT NULL,
  `UpdatedDate` datetime NOT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=224 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;


-- SkySHDBV2.SupplierContacts definition

CREATE TABLE `SupplierContacts` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `SupplierId` int NOT NULL,
  `ContactTypeId` int NOT NULL,
  `Name` varchar(250) NOT NULL,
  `Information` varchar(250) NOT NULL,
  `Status` int NOT NULL DEFAULT '0',
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=962 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.Suppliers definition

CREATE TABLE `Suppliers` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  `Status` int NOT NULL,
  `Deleted` tinyint(1) NOT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  `Guid` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `IsCompany` tinyint(1) DEFAULT NULL,
  `IsIndividual` tinyint(1) DEFAULT NULL,
  `TaxCode` varchar(250) DEFAULT NULL,
  `Address` varchar(250) DEFAULT NULL,
  `Email` varchar(250) DEFAULT NULL,
  `Code` varchar(250) DEFAULT NULL,
  `MappingStoreId` int DEFAULT NULL,
  `Type` int DEFAULT NULL,
  `PaymentTerms` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.SyncTransactionLogs definition

CREATE TABLE `SyncTransactionLogs` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `RequestId` varchar(36) NOT NULL,
  `AgentId` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL DEFAULT '0',
  `RefId` int NOT NULL,
  `FromVersion` int NOT NULL DEFAULT '0',
  `ToVersion` int NOT NULL DEFAULT '0',
  `StartDate` datetime(6) NOT NULL,
  `EndDate` datetime(6) NOT NULL,
  `SyncStatus` int DEFAULT NULL,
  `Duration` int DEFAULT NULL,
  `ErrorCode` varchar(20) DEFAULT NULL,
  `ErrorMessage` varchar(10000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `Idx_RequestId` (`RequestId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.SyncTransactions definition

CREATE TABLE `SyncTransactions` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `RequestId` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '',
  `OrganizationId` int NOT NULL DEFAULT '0',
  `StoreId` int NOT NULL DEFAULT '0',
  `RequestedDate` datetime(6) NOT NULL,
  `SyncStatus` int NOT NULL,
  `SyncType` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `Uniq_RequestId` (`RequestId`),
  KEY `Idx_RequestId` (`RequestId`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.TemplateFiles definition

CREATE TABLE `TemplateFiles` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL DEFAULT '0',
  `FileStorageId` int NOT NULL DEFAULT '0',
  `OperationId` int NOT NULL DEFAULT '0',
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  `CreatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `UpdatedBy` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.UnitGroups definition

CREATE TABLE `UnitGroups` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) DEFAULT NULL,
  `Code` varchar(100) DEFAULT NULL,
  `Status` int DEFAULT NULL,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.WriteOffRecords definition

CREATE TABLE `WriteOffRecords` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  `Status` int NOT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  `MovementTypeId` int DEFAULT NULL,
  `DocDate` date DEFAULT NULL,
  `DocNumber` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `StockId` int NOT NULL,
  `Notes` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `IsActive` bit(1) DEFAULT NULL,
  `CreatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `UpdatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `StoreId` int NOT NULL,
  `DocStatus` int NOT NULL,
  `IssuedBy` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.DocTemplateStores definition

CREATE TABLE `DocTemplateStores` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `DocTemplateId` int NOT NULL,
  `StoreId` int NOT NULL,
  PRIMARY KEY (`Id`) USING BTREE,
  KEY `DocTemplateId` (`DocTemplateId`) USING BTREE,
  KEY `idx_store_id` (`StoreId`) USING BTREE,
  CONSTRAINT `DocTemplateStores_ibfk_1` FOREIGN KEY (`DocTemplateId`) REFERENCES `DocTemplates` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.InventoryMovementItems definition

CREATE TABLE `InventoryMovementItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `MovementId` int NOT NULL,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `MovementType` int NOT NULL,
  `SourceType` int NOT NULL,
  `SourceDetailId` int NOT NULL COMMENT 'Id dòng detail từ source',
  `ProductId` int NOT NULL,
  `EffectiveDate` date NOT NULL,
  `QtyDelta` decimal(20,4) NOT NULL COMMENT 'Signed qty để update tồn',
  `IsDeleted` tinyint(1) NOT NULL DEFAULT '0',
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `UX_InventoryMovementItems_SourceDetail` (`SourceType`,`SourceDetailId`,`MovementType`),
  KEY `IX_InventoryMovementItems_Store_Product_Date` (`OrganizationId`,`StoreId`,`ProductId`,`EffectiveDate`),
  KEY `IX_InventoryMovementItems_Product_Date` (`ProductId`,`EffectiveDate`),
  KEY `IX_InventoryMovementItems_MovementId` (`MovementId`),
  CONSTRAINT `FK_InventoryMovementItems_Movement` FOREIGN KEY (`MovementId`) REFERENCES `InventoryMovements` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.OperationLogs definition

CREATE TABLE `OperationLogs` (
  `Id` bigint NOT NULL AUTO_INCREMENT,
  `EntityTypeId` int NOT NULL,
  `EntityId` bigint NOT NULL,
  `OperationId` int NOT NULL,
  `DateTime` datetime(6) DEFAULT (now()),
  `CreatedBy` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IDX_OperationLogs_Entity` (`EntityTypeId`,`EntityId`),
  KEY `IDX_OperationLogs_OperationId` (`OperationId`),
  CONSTRAINT `FK_OperationLogs_Operations` FOREIGN KEY (`OperationId`) REFERENCES `Operations` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=385 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- SkySHDBV2.PurchaseOrders definition

CREATE TABLE `PurchaseOrders` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `DocNumber` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DocDate` date NOT NULL,
  `DocStatus` tinyint NOT NULL DEFAULT '0',
  `Notes` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `SupplierId` int DEFAULT NULL,
  `RequestedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `UpdatedBy` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedDate` datetime(6) DEFAULT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  `ExpectedReceiveDate` date DEFAULT NULL,
  `IsSendEmail` tinyint NOT NULL,
  `SendEmailStatus` int NOT NULL DEFAULT '0',
  `SupplierEmailsRaw` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Status` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`Id`) USING BTREE,
  UNIQUE KEY `UK_PurchaseOrders_DocNumber` (`DocNumber`) USING BTREE,
  UNIQUE KEY `UK_PurchaseOrders_Guid` (`Guid`) USING BTREE,
  KEY `IDX_DocDate` (`DocDate`),
  KEY `IDX_OrgId` (`OrganizationId`) USING BTREE,
  KEY `IDX_SendEmailStatus` (`SendEmailStatus`),
  KEY `IDX_Status` (`Status`),
  KEY `IDX_StoreId` (`StoreId`),
  KEY `IDX_ExpectedReceiveDate` (`ExpectedReceiveDate`),
  KEY `FK_PO_SupplierId` (`SupplierId`),
  CONSTRAINT `FK_PO_SupplierId` FOREIGN KEY (`SupplierId`) REFERENCES `Suppliers` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=262453 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.Units definition

CREATE TABLE `Units` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(250) DEFAULT NULL,
  `Code` varchar(10) DEFAULT NULL,
  `Status` int DEFAULT NULL,
  `BasicUnit` tinyint(1) DEFAULT NULL,
  `Description` varchar(500) DEFAULT NULL,
  `ExchangeRate` decimal(20,6) DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `GroupId` int DEFAULT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  `Guid` varchar(36) DEFAULT NULL,
  `AltName` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `Units_UnitGroups_FK` (`GroupId`),
  CONSTRAINT `Units_UnitGroups_FK` FOREIGN KEY (`GroupId`) REFERENCES `UnitGroups` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=376 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.WriteOffRecordItems definition

CREATE TABLE `WriteOffRecordItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Status` int DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  `WriteOffRecordId` int NOT NULL,
  `ProductId` int NOT NULL,
  `Quantity` decimal(10,0) DEFAULT NULL,
  `UnitId` int NOT NULL,
  `ExpiryDate` date DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `WriteOffRecordItems_WriteOffRecords_FK` (`WriteOffRecordId`),
  KEY `WriteOffRecordItems_Units_FK` (`UnitId`),
  KEY `WriteOffRecordItems_Products_FK` (`ProductId`),
  CONSTRAINT `WriteOffRecordItems_Products_FK` FOREIGN KEY (`ProductId`) REFERENCES `Products` (`Id`),
  CONSTRAINT `WriteOffRecordItems_Units_FK` FOREIGN KEY (`UnitId`) REFERENCES `Units` (`Id`),
  CONSTRAINT `WriteOffRecordItems_WriteOffRecords_FK` FOREIGN KEY (`WriteOffRecordId`) REFERENCES `WriteOffRecords` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=134 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.GoodsTransferItems definition

CREATE TABLE `GoodsTransferItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Status` int DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  `GoodsTransferId` int NOT NULL,
  `ProductId` int NOT NULL,
  `Quantity` decimal(10,6) DEFAULT NULL,
  `UnitId` int NOT NULL,
  `ExpiryDate` date DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `GoodsTransferItems_GoodsTransfers_FK` (`GoodsTransferId`),
  KEY `GoodsTransferItems_Products_FK` (`ProductId`),
  KEY `GoodsTransferItems_Units_FK` (`UnitId`),
  CONSTRAINT `GoodsTransferItems_GoodsTransfers_FK` FOREIGN KEY (`GoodsTransferId`) REFERENCES `GoodsTransfers` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `GoodsTransferItems_Products_FK` FOREIGN KEY (`ProductId`) REFERENCES `Products` (`Id`),
  CONSTRAINT `GoodsTransferItems_Units_FK` FOREIGN KEY (`UnitId`) REFERENCES `Units` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=271 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.ProductUnits definition

CREATE TABLE `ProductUnits` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `OrganizationId` int DEFAULT NULL,
  `UnitId` int NOT NULL,
  `ProductId` int NOT NULL,
  `Ratio` decimal(10,4) DEFAULT NULL,
  `IsBase` tinyint(1) NOT NULL,
  `IsForCalculation` tinyint(1) NOT NULL,
  `IsForReport` tinyint(1) NOT NULL,
  `IsForSale` tinyint(1) NOT NULL,
  `IsForDocument` tinyint(1) NOT NULL,
  `CreatedDate` datetime(6) DEFAULT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  `IsForPurchase` tinyint DEFAULT NULL,
  `Status` int DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE,
  UNIQUE KEY `UQ_ProductUnit_Product_Unit` (`ProductId`,`UnitId`),
  KEY `FK_ProductUnit_Product_Id` (`ProductId`) USING BTREE,
  KEY `FK_Unit_Id` (`UnitId`),
  CONSTRAINT `FK_ProductUnit_Product_Id` FOREIGN KEY (`ProductId`) REFERENCES `Products` (`Id`),
  CONSTRAINT `FK_Unit_Id` FOREIGN KEY (`UnitId`) REFERENCES `Units` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=17175 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.PurchaseOrderItems definition

CREATE TABLE `PurchaseOrderItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `PurchaseOrderId` int NOT NULL,
  `ProductId` int NOT NULL,
  `Quantity` decimal(18,2) NOT NULL DEFAULT '0.00',
  `UnitId` int NOT NULL,
  `Notes` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedDate` datetime(6) DEFAULT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE,
  UNIQUE KEY `UQ_Guid` (`Guid`) USING BTREE,
  KEY `IX_PurchaseOrderId` (`PurchaseOrderId`) USING BTREE,
  KEY `IX_ProductId` (`ProductId`) USING BTREE,
  KEY `IX_OrganizationId` (`OrganizationId`) USING BTREE,
  KEY `FK_POItems_ProductUnit` (`ProductId`,`UnitId`),
  CONSTRAINT `FK_Po_ProductId` FOREIGN KEY (`ProductId`) REFERENCES `Products` (`Id`),
  CONSTRAINT `FK_POId` FOREIGN KEY (`PurchaseOrderId`) REFERENCES `PurchaseOrders` (`Id`),
  CONSTRAINT `FK_POItems_ProductUnit` FOREIGN KEY (`ProductId`, `UnitId`) REFERENCES `ProductUnits` (`ProductId`, `UnitId`)
) ENGINE=InnoDB AUTO_INCREMENT=1442512 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.Recipes definition

CREATE TABLE `Recipes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` varchar(36) NOT NULL,
  `OrganizationId` int NOT NULL,
  `RecipeGroupId` int NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Code` varchar(100) DEFAULT NULL,
  `Modifier` tinyint(1) NOT NULL,
  `UnitId` int NOT NULL,
  `Status` int NOT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `Recipes_RecipeGroups_FK` (`RecipeGroupId`),
  KEY `Recipes_Units_FK` (`UnitId`),
  CONSTRAINT `Recipes_RecipeGroups_FK` FOREIGN KEY (`RecipeGroupId`) REFERENCES `RecipeGroups` (`Id`),
  CONSTRAINT `Recipes_Units_FK` FOREIGN KEY (`UnitId`) REFERENCES `Units` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.StockCountItems definition

CREATE TABLE `StockCountItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Status` int DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `StockCountId` int NOT NULL,
  `ProductId` int NOT NULL,
  `UnitId` int NOT NULL,
  `Quantity` decimal(18,6) DEFAULT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `StockCountItems_StockCounts_FK` (`StockCountId`),
  KEY `StockCountItems_Products_FK` (`ProductId`),
  KEY `StockCountItems_Units_FK` (`UnitId`),
  CONSTRAINT `StockCountItems_Products_FK` FOREIGN KEY (`ProductId`) REFERENCES `Products` (`Id`),
  CONSTRAINT `StockCountItems_StockCounts_FK` FOREIGN KEY (`StockCountId`) REFERENCES `StockCounts` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `StockCountItems_Units_FK` FOREIGN KEY (`UnitId`) REFERENCES `Units` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=356 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.GoodsIssueItems definition

CREATE TABLE `GoodsIssueItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Status` int DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  `GoodsIssueId` int NOT NULL,
  `ProductId` int NOT NULL,
  `Quantity` decimal(10,6) DEFAULT NULL,
  `UnitId` int NOT NULL,
  `ExpiryDate` date DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `FK_GoodsIssueItems_Units` (`UnitId`),
  KEY `FK_GoodsIssueItems_ProductUnits` (`ProductId`,`UnitId`) USING BTREE,
  KEY `FK_GoodsReceiptId` (`GoodsIssueId`),
  CONSTRAINT `FK_GoodsIssueItems_Products` FOREIGN KEY (`ProductId`) REFERENCES `Products` (`Id`),
  CONSTRAINT `FK_GoodsIssueItems_ProductUnits` FOREIGN KEY (`ProductId`, `UnitId`) REFERENCES `ProductUnits` (`ProductId`, `UnitId`),
  CONSTRAINT `FK_GoodsIssueItems_Units` FOREIGN KEY (`UnitId`) REFERENCES `Units` (`Id`),
  CONSTRAINT `FK_GoodsReceiptId` FOREIGN KEY (`GoodsIssueId`) REFERENCES `GoodsIssues` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=357 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.GoodsReceiptItems definition

CREATE TABLE `GoodsReceiptItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  `GoodsReceiptId` int NOT NULL,
  `ProductId` int NOT NULL,
  `UnitId` int NOT NULL,
  `Quantity` decimal(18,6) DEFAULT NULL,
  `ExpiryDate` date DEFAULT NULL,
  `UnitPrice` decimal(10,2) DEFAULT NULL,
  `TotalAmount` decimal(10,2) DEFAULT NULL,
  `Status` int DEFAULT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  `BatchNumber` varchar(30) DEFAULT NULL,
  `SerialNumber` varchar(30) DEFAULT NULL,
  `OrderQuantity` decimal(18,6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `UQ_Guid` (`Guid`) USING BTREE,
  KEY `FK_GoodsReceiptItems_Units` (`UnitId`),
  KEY `FK_GoodsReceiptId` (`GoodsReceiptId`) USING BTREE,
  KEY `FK_GoodsReceiptItems_ProductUnit` (`ProductId`,`UnitId`),
  KEY `IX_OrganizationId` (`OrganizationId`) USING BTREE,
  CONSTRAINT `FK_GoodsReceiptItems_GoodsReceipts` FOREIGN KEY (`GoodsReceiptId`) REFERENCES `GoodsReceipts` (`Id`),
  CONSTRAINT `FK_GoodsReceiptItems_Products` FOREIGN KEY (`ProductId`) REFERENCES `Products` (`Id`),
  CONSTRAINT `FK_GoodsReceiptItems_ProductUnit` FOREIGN KEY (`ProductId`, `UnitId`) REFERENCES `ProductUnits` (`ProductId`, `UnitId`),
  CONSTRAINT `FK_GoodsReceiptItems_Units` FOREIGN KEY (`UnitId`) REFERENCES `Units` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=1071 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.GoodsReturnItems definition

CREATE TABLE `GoodsReturnItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  `GoodsReturnId` int NOT NULL,
  `ProductId` int NOT NULL,
  `UnitId` int NOT NULL,
  `Quantity` decimal(10,6) DEFAULT NULL,
  `ExpiryDate` date DEFAULT NULL,
  `Status` int DEFAULT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  `BatchNumber` varchar(30) DEFAULT NULL,
  `SerialNumber` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `FK_GoodsReturnItems_Products` (`ProductId`) USING BTREE,
  KEY `FK_GoodsReturnItems_GoodsReturns` (`GoodsReturnId`),
  KEY `FK_GoodsReturnItems_Units` (`UnitId`),
  KEY `FK_GoodsReturnItems_ProductUnits` (`ProductId`,`UnitId`),
  CONSTRAINT `FK_GoodsReturnItems_GoodsReturns` FOREIGN KEY (`GoodsReturnId`) REFERENCES `GoodsReturns` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_GoodsReturnItems_Products` FOREIGN KEY (`ProductId`) REFERENCES `Products` (`Id`),
  CONSTRAINT `FK_GoodsReturnItems_ProductUnits` FOREIGN KEY (`ProductId`, `UnitId`) REFERENCES `ProductUnits` (`ProductId`, `UnitId`),
  CONSTRAINT `FK_GoodsReturnItems_Units` FOREIGN KEY (`UnitId`) REFERENCES `Units` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.RecipeDetails definition

CREATE TABLE `RecipeDetails` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` varchar(36) NOT NULL,
  `OrganizationId` int NOT NULL,
  `RecipeId` int NOT NULL,
  `Version` int NOT NULL,
  `Ratio` decimal(10,2) NOT NULL DEFAULT '0.00',
  `Status` int NOT NULL DEFAULT '3',
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `RecipeDetails_Recipes_FK` (`RecipeId`),
  CONSTRAINT `RecipeDetails_Recipes_FK` FOREIGN KEY (`RecipeId`) REFERENCES `Recipes` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=189 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.RecipeItems definition

CREATE TABLE `RecipeItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Guid` varchar(36) NOT NULL,
  `OrganizationId` int NOT NULL,
  `RecipeDetailId` int NOT NULL,
  `IsProduce` tinyint(1) DEFAULT NULL,
  `ProductId` int NOT NULL,
  `UnitId` int NOT NULL,
  `Quantity` decimal(18,2) NOT NULL,
  `PricePercentage` decimal(18,2) NOT NULL DEFAULT '0.00',
  `Status` int NOT NULL DEFAULT '3',
  `CreatedDate` datetime(6) NOT NULL,
  `UpdatedDate` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `RecipeItems_Products_FK` (`ProductId`),
  KEY `RecipeItems_Units_FK` (`UnitId`),
  KEY `RecipeItems_RecipeDetails_FK` (`RecipeDetailId`),
  CONSTRAINT `RecipeItems_Products_FK` FOREIGN KEY (`ProductId`) REFERENCES `Products` (`Id`),
  CONSTRAINT `RecipeItems_RecipeDetails_FK` FOREIGN KEY (`RecipeDetailId`) REFERENCES `RecipeDetails` (`Id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `RecipeItems_Units_FK` FOREIGN KEY (`UnitId`) REFERENCES `Units` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=326 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkySHDBV2.Product_Recipe_Mappings definition

CREATE TABLE `Product_Recipe_Mappings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Guid` varchar(36) NOT NULL,
  `StoreId` int NOT NULL,
  `ProductId` int NOT NULL,
  `RecipeDetailId` int NOT NULL,
  `StartDate` datetime(6) NOT NULL,
  `CreatedDate` datetime(6) DEFAULT NULL,
  `UpdatedDate` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `Product_Recipe_Mappings_Products_FK` (`ProductId`),
  KEY `Product_Recipe_Mappings_RecipeDetails_FK` (`RecipeDetailId`),
  CONSTRAINT `Product_Recipe_Mappings_Products_FK` FOREIGN KEY (`ProductId`) REFERENCES `Products` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `Product_Recipe_Mappings_RecipeDetails_FK` FOREIGN KEY (`RecipeDetailId`) REFERENCES `RecipeDetails` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=142 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;