
CREATE DATABASE `SkyMasterDataDB` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;



-- SkyMasterDataDB.AccCategories definition

CREATE TABLE `AccCategories` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `ParentId` int DEFAULT NULL,
  `Status` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.AccCurrencies definition

CREATE TABLE `AccCurrencies` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Description` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Rate` decimal(18,2) NOT NULL,
  `BasicCurrency` tinyint(1) NOT NULL,
  `Status` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.AccTaxes definition

CREATE TABLE `AccTaxes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Name` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Status` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Actions definition

CREATE TABLE `Actions` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) DEFAULT NULL,
  `SystemName` varchar(100) DEFAULT NULL,
  `Status` int NOT NULL,
  `CreatedDate` datetime NOT NULL,
  `LastUpdated` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.AgentConfigurations definition

CREATE TABLE `AgentConfigurations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `AgentId` int DEFAULT NULL,
  `ConfigValue` text,
  `Status` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `AgentId` (`AgentId`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.AgentVersionings definition

CREATE TABLE `AgentVersionings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `GuidString` varchar(36) DEFAULT NULL,
  `Name` varchar(200) DEFAULT NULL,
  `Status` int DEFAULT NULL,
  `Version` varchar(20) DEFAULT NULL,
  `ReleaseDate` datetime DEFAULT NULL,
  `Description` varchar(400) DEFAULT NULL,
  `Url` varchar(400) DEFAULT NULL,
  `CreatedOnUtc` datetime DEFAULT NULL,
  `CreatedBy` varchar(36) DEFAULT NULL,
  `LastUpdated` datetime DEFAULT NULL,
  `ModifierBy` varchar(36) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.ApplicationMarketSegmentMappings definition

CREATE TABLE `ApplicationMarketSegmentMappings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ApplicationId` int DEFAULT NULL,
  `MarketSegmentId` int DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=164 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Applications definition

CREATE TABLE `Applications` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Code` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `FullDescription` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `ShortDescription` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `PictureId` int NOT NULL,
  `AccProductId` int DEFAULT NULL,
  `GitlabProjectLink` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `ChangelogLink` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `RoadmapLink` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `ELearningLink` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `DocumentationLink` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `UpdatedDate` datetime DEFAULT NULL,
  `ReleaseDate` datetime DEFAULT NULL,
  `Version` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ExpectedPrice` decimal(18,2) DEFAULT NULL,
  `LocationType` int DEFAULT NULL,
  `ApplicationGroupId` int DEFAULT NULL,
  `OrganizationId` int DEFAULT NULL,
  `Database` int DEFAULT NULL,
  `ApplicationStatus` int DEFAULT NULL,
  `IsNew` int DEFAULT NULL,
  `ApplicationPurpose` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `Orientation` int DEFAULT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `CurrencyId` int DEFAULT NULL,
  `BillingType` int DEFAULT NULL,
  `CategoryId` int NOT NULL,
  `DisplayOrder` int NOT NULL,
  `Manufacture` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.ClassificatorGroups definition

CREATE TABLE `ClassificatorGroups` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Code` int NOT NULL,
  `GuidString` varchar(36) NOT NULL,
  `Description` varchar(200) DEFAULT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  `ParentId` int NOT NULL,
  `NumInGroup` int NOT NULL,
  `GroupingRequired` int DEFAULT NULL,
  `UseInReports` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_ClassificatorGroups_OrganizationId` (`OrganizationId`),
  KEY `IX_ClassificatorGroups_OrganizationId_ParentId` (`OrganizationId`,`ParentId`)
) ENGINE=InnoDB AUTO_INCREMENT=6693 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Companies definition

CREATE TABLE `Companies` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) NOT NULL DEFAULT '0',
  `GuidString` varchar(36) DEFAULT (uuid()),
  `BusinessType` int NOT NULL DEFAULT '0',
  `OrganizationId` int NOT NULL DEFAULT '0',
  `Description` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Status` int NOT NULL DEFAULT '0',
  `Code` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Concepts definition

CREATE TABLE `Concepts` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `RecStamp` varchar(36) DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  `BannerId` int NOT NULL,
  `PhotoId` int NOT NULL,
  `SyncPOS` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=445 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Discounts definition

CREATE TABLE `Discounts` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) NOT NULL,
  `Code` varchar(4000) DEFAULT NULL,
  `Description` varchar(400) DEFAULT NULL,
  `GuidString` varchar(36) NOT NULL,
  `OrganizationId` int NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  `SyncPOS` tinyint DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=7339 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.DishGroups definition

CREATE TABLE `DishGroups` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `GuidString` varchar(36) NOT NULL,
  `RecStamp` varchar(36) DEFAULT NULL,
  `RefId` int NOT NULL,
  `ClassificatorGroupId` int NOT NULL,
  `MenuItemId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_DishGroups_OrganizationId` (`OrganizationId`),
  KEY `IX_DishGroups_OrganizationId_ClassificatorGroupId` (`OrganizationId`,`ClassificatorGroupId`),
  KEY `IX_DishGroups_OrganizationId_MenuItemId` (`OrganizationId`,`MenuItemId`),
  KEY `IX_DishGroups_OrganizationId_ClassificatorGroupId_MenuItemId` (`OrganizationId`,`ClassificatorGroupId`,`MenuItemId`),
  KEY `IX_DishGroups_RecStamp` (`RecStamp`)
) ENGINE=InnoDB AUTO_INCREMENT=520681 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Districts definition

CREATE TABLE `Districts` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  `ProvinceId` int NOT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=706 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;


-- SkyMasterDataDB.Districts_Backup definition

CREATE TABLE `Districts_Backup` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  `ProvinceId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=706 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- SkyMasterDataDB.Downloads definition

CREATE TABLE `Downloads` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `DownloadUrl` varchar(1000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `ContentType` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Filename` varchar(300) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Extension` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `DownloadGuid` char(36) NOT NULL,
  `UseDownloadUrl` tinyint(1) NOT NULL,
  `DownloadBinary` longblob,
  `IsNew` tinyint(1) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.EmployeeRoles definition

CREATE TABLE `EmployeeRoles` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrgId` int DEFAULT NULL,
  `RoleId` int DEFAULT NULL,
  `EmployeeId` int DEFAULT NULL,
  `CreatedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=42651 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.FileStorages definition

CREATE TABLE `FileStorages` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `MimeType` varchar(255) DEFAULT NULL,
  `SeoFilename` varchar(500) DEFAULT NULL,
  `OriginalFilename` varchar(500) DEFAULT NULL,
  `FileExtension` varchar(50) DEFAULT NULL,
  `FileSize` int NOT NULL DEFAULT '0',
  `VirtualPath` varchar(1000) DEFAULT NULL,
  `ETag` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `IsNew` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.GeneratedPropDatas definition

CREATE TABLE `GeneratedPropDatas` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `RefId` int NOT NULL,
  `GeneratedPropTypeId` int NOT NULL,
  `ObjectRefNo` int NOT NULL,
  `ObjectRefId` int NOT NULL,
  `PropertyVal` longtext,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5819 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.GuestTypes definition

CREATE TABLE `GuestTypes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.HallPlans definition

CREATE TABLE `HallPlans` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Description` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  `SyncPOS` tinyint DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1550 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;


-- SkyMasterDataDB.JobScheduleStoreMaps definition

CREATE TABLE `JobScheduleStoreMaps` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `JobScheduleId` int NOT NULL,
  `StoreId` int DEFAULT NULL,
  `MapTypeId` int DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.JobScheduleTypes definition

CREATE TABLE `JobScheduleTypes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) NOT NULL,
  `Code` varchar(50) NOT NULL,
  `Description` varchar(250) DEFAULT NULL,
  `ServiceName` varchar(50) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.KPMGLogs definition

CREATE TABLE `KPMGLogs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ObjectId` int DEFAULT NULL,
  `ObjectName` varchar(250) DEFAULT NULL,
  `MetaData` longtext,
  `Synced` int DEFAULT NULL,
  `CreateOnUtc` datetime DEFAULT NULL,
  `SyncedOnUtc` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.KPMG_ItemCoverages definition

CREATE TABLE `KPMG_ItemCoverages` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `MinInventOnhand` decimal(18,4) NOT NULL,
  `MaxInventOnhand` decimal(18,4) NOT NULL,
  `StoreCode` varchar(15) DEFAULT NULL,
  `Synced` int DEFAULT NULL,
  `CreatedOnUtc` datetime DEFAULT NULL,
  `SyncedOnUtc` datetime DEFAULT NULL,
  `ErrorMessage` varchar(250) DEFAULT NULL,
  `ItemId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=232 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.KPMG_Items definition

CREATE TABLE `KPMG_Items` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `EntityCode` varchar(10) NOT NULL,
  `CompanyName` varchar(250) NOT NULL,
  `ItemNumber` varchar(30) NOT NULL,
  `ProductName` varchar(250) NOT NULL,
  `AltName` varchar(250) DEFAULT NULL,
  `InventoryUnitId` varchar(15) NOT NULL,
  `PurchaseUnitId` varchar(15) DEFAULT NULL,
  `SalesUnitId` varchar(15) DEFAULT NULL,
  `BomUnitId` varchar(15) DEFAULT NULL,
  `SalesTaxItemGroupId` varchar(10) DEFAULT NULL,
  `PurchaseTaxItemGroupId` varchar(30) DEFAULT NULL,
  `RetailProductCategory` varchar(60) DEFAULT NULL,
  `ItemModelGroupId` varchar(250) DEFAULT NULL,
  `ItemGroupId` varchar(60) DEFAULT NULL,
  `ConfigurationId` varchar(250) DEFAULT NULL,
  `ProductLifecycleStateId` varchar(10) DEFAULT NULL,
  `LimitTime` tinyint NOT NULL,
  `LtoStartDate` datetime DEFAULT NULL,
  `LtoEndDate` datetime DEFAULT NULL,
  `MerchandiseBarcode` tinyint DEFAULT NULL,
  `Level` varchar(250) DEFAULT NULL,
  `ProductType` varchar(250) DEFAULT NULL,
  `ProductNumber` varchar(30) NOT NULL,
  `IsDeleted` tinyint DEFAULT NULL,
  `Synced` int DEFAULT '1',
  `CreatedOnUtc` datetime DEFAULT NULL,
  `SyncedOnUtc` datetime DEFAULT NULL,
  `StgOutId` varchar(36) DEFAULT NULL,
  `ErrorMessage` varchar(250) DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `Modifiers` varchar(250) DEFAULT NULL,
  `InvoiceName` varchar(250) DEFAULT NULL,
  `ExtCode` varchar(30) DEFAULT NULL,
  `ShowOnMenu` tinyint DEFAULT NULL,
  `SalesUnitIdVN` varchar(15) DEFAULT NULL,
  `Season` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=6903 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.KPMG_PriceDetail definition

CREATE TABLE `KPMG_PriceDetail` (
  `id` int NOT NULL AUTO_INCREMENT,
  `JournalNum` varchar(20) NOT NULL,
  `ItemNumber` varchar(250) NOT NULL,
  `Amount` bigint NOT NULL,
  `FromDate` datetime NOT NULL,
  `ToDate` datetime DEFAULT NULL,
  `UnitId` varchar(10) NOT NULL,
  `SyncedOnUtc` datetime DEFAULT NULL,
  `CreatedOnUtc` datetime NOT NULL,
  `IsDeleted` tinyint DEFAULT NULL,
  `Synced` int DEFAULT NULL,
  `PriceId` int NOT NULL,
  `ErrorMessage` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=442 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.KPMG_Prices definition

CREATE TABLE `KPMG_Prices` (
  `id` int NOT NULL AUTO_INCREMENT,
  `JournalName` varchar(20) NOT NULL,
  `JournalNum` varchar(20) NOT NULL,
  `Name` varchar(100) DEFAULT NULL,
  `DefaultRelation` tinyint NOT NULL,
  `SyncedOnUtc` datetime DEFAULT NULL,
  `CreatedOnUtc` datetime NOT NULL,
  `Status` varchar(20) DEFAULT NULL,
  `Synced` bigint DEFAULT NULL,
  `StgOutId` varchar(250) NOT NULL,
  `EntityCode` varchar(20) DEFAULT NULL,
  `CompanyName` varchar(250) DEFAULT NULL,
  `ErrorMessage` varchar(250) DEFAULT NULL,
  `OrganizationId` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=331 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.KPMG_Promotions definition

CREATE TABLE `KPMG_Promotions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `OfferId` varchar(10) NOT NULL,
  `Name` varchar(60) NOT NULL,
  `DiscountType` varchar(30) NOT NULL,
  `Status` tinyint NOT NULL,
  `CurrencyCode` varchar(3) NOT NULL,
  `ValidFrom` datetime NOT NULL,
  `ValidTo` datetime DEFAULT NULL,
  `Description` varchar(60) DEFAULT NULL,
  `HeaderPricingGroupCode` tinyint NOT NULL,
  `PriceAttributeGroupName` varchar(60) DEFAULT NULL,
  `IsDeleted` tinyint DEFAULT NULL,
  `Synced` tinyint(1) DEFAULT NULL,
  `CreatedOnUtc` datetime DEFAULT NULL,
  `SyncedOnUtc` datetime DEFAULT NULL,
  `StgOutId` varchar(250) NOT NULL,
  `ErrorMessage` varchar(250) DEFAULT NULL,
  `OrganizationId` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.KPMG_Stores definition

CREATE TABLE `KPMG_Stores` (
  `id` int NOT NULL AUTO_INCREMENT,
  `StoreId` varchar(20) NOT NULL,
  `StoreName` varchar(200) NOT NULL,
  `Region` varchar(50) DEFAULT NULL,
  `Concept` varchar(50) DEFAULT NULL,
  `StoreAddress` varchar(250) DEFAULT NULL,
  `StorePhone` varchar(20) DEFAULT NULL,
  `VatCode` varchar(25) DEFAULT NULL,
  `IsDeleted` tinyint DEFAULT NULL,
  `Synced` tinyint(1) DEFAULT NULL,
  `CreatedOnUtc` datetime NOT NULL,
  `SyncedOnUtc` datetime DEFAULT NULL,
  `StgOutId` varchar(40) DEFAULT NULL,
  `ErrorMessage` varchar(250) DEFAULT NULL,
  `LegacyStoreCode` varchar(20) DEFAULT NULL,
  `OrganizationId` int DEFAULT NULL,
  `StoreEmail` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=218 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Languages definition

CREATE TABLE `Languages` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `LanguageCulture` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Status` int NOT NULL,
  `DisplayOrder` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Language_DisplayOrder` (`DisplayOrder`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.MigrationVersionInfo definition

CREATE TABLE `MigrationVersionInfo` (
  `Version` bigint NOT NULL,
  `AppliedOn` datetime DEFAULT NULL,
  `Description` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  UNIQUE KEY `UC_Version` (`Version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.NumberGenerators definition

CREATE TABLE `NumberGenerators` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Pattern` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `code` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `LastUpdated` datetime(6) NOT NULL,
  `Current` int NOT NULL,
  `Next` int NOT NULL,
  `OrganizationId` int DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.OrderCategories definition

CREATE TABLE `OrderCategories` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=88 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.OrderTypes definition

CREATE TABLE `OrderTypes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Organizations definition

CREATE TABLE `Organizations` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) NOT NULL,
  `Description` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Status` int NOT NULL,
  `ParentId` int NOT NULL,
  `BusinessType` int NOT NULL,
  `IsSupplier` tinyint(1) NOT NULL,
  `IsClient` tinyint(1) NOT NULL,
  `IsPartner` tinyint(1) NOT NULL,
  `IsVirtual` tinyint(1) NOT NULL,
  `RefCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `Id` (`Id`),
  KEY `IX_Org_BusinessType_Status` (`BusinessType`,`Status`)
) ENGINE=InnoDB AUTO_INCREMENT=8624 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.PartnerItemMappings definition

CREATE TABLE `PartnerItemMappings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `ItemId` int NOT NULL,
  `PartnerItemId` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `OrderProviderSystemName` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Type` int NOT NULL,
  `CreatedOnUtc` datetime(6) NOT NULL,
  `UpdatedOnUtc` datetime(6) NOT NULL,
  `ParentId` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_PIM_OrgType` (`OrganizationId`,`Type`)
) ENGINE=InnoDB AUTO_INCREMENT=14360 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- SkyMasterDataDB.PermissionGroups definition

CREATE TABLE `PermissionGroups` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) DEFAULT NULL,
  `SystemName` varchar(100) DEFAULT NULL,
  `Status` int NOT NULL,
  `CreatedDate` datetime NOT NULL,
  `LastUpdated` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Pictures definition

CREATE TABLE `Pictures` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `MimeType` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `SeoFilename` varchar(300) NOT NULL,
  `AltAttribute` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `TitleAttribute` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `VirtualPath` varchar(1000) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `IsNew` tinyint(1) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=17080 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Provinces definition

CREATE TABLE `Provinces` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;


-- SkyMasterDataDB.Provinces_Backup definition

CREATE TABLE `Provinces_Backup` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- SkyMasterDataDB.RK7RefMons definition

CREATE TABLE `RK7RefMons` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int DEFAULT NULL,
  `Name` varchar(100) DEFAULT NULL,
  `ServerAddress` varchar(100) DEFAULT NULL,
  `Login` varchar(100) DEFAULT NULL,
  `Password` varchar(100) DEFAULT NULL,
  `Status` int DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=123 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.RecommendationGroups definition

CREATE TABLE `RecommendationGroups` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  `Status` int NOT NULL COMMENT '0=Deleted, 1=Draft, 2=Inactive, 3=Active, 4=Preset',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.RefMasterDataVersion definition

CREATE TABLE `RefMasterDataVersion` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `RefName` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `DataVersion` int NOT NULL,
  `LastSynced` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_RefMasterDataVersion_OrganizationId_RefName` (`OrganizationId`,`RefName`),
  KEY `IX_RefMasterDataVersion_OrganizationId` (`OrganizationId`),
  KEY `IX_RefMasterDataVersion_RefName` (`RefName`)
) ENGINE=InnoDB AUTO_INCREMENT=156 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- SkyMasterDataDB.Regions definition

CREATE TABLE `Regions` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `RecStamp` varchar(36) DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  `SyncPOS` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=571 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Roles definition

CREATE TABLE `Roles` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrgId` int DEFAULT NULL,
  `RefId` int DEFAULT NULL,
  `Name` varchar(40) DEFAULT NULL,
  `Code` int DEFAULT NULL,
  `Status` smallint DEFAULT NULL,
  `StoreId` int DEFAULT NULL,
  `EditRight` int DEFAULT NULL,
  `Rights` blob,
  `OpRight` blob,
  `ReportRight` blob,
  `Privileges` blob,
  `GuidString` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedAt` datetime DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `UpdatedAt` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=6346 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.ScheduleTasks definition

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
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.TaskSyncHistory definition

CREATE TABLE `TaskSyncHistory` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `SyncTasks` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Comma-separated case numbers, e.g., "1,2,4"',
  `Type` int NOT NULL,
  `Status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Processing, Success, Failed, PartialSuccess',
  `StartedAt` datetime NOT NULL,
  `CompletedAt` datetime DEFAULT NULL,
  `DurationSeconds` int DEFAULT NULL,
  `ErrorMessage` text COLLATE utf8mb4_unicode_ci,
  `Metadata` text COLLATE utf8mb4_unicode_ci COMMENT 'JSON format: {"totalCases": 3, "successCases": 2, "failedCases": 1}',
  `CreatedAt` datetime NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_TaskSyncHistory_OrganizationId` (`OrganizationId`),
  KEY `IX_TaskSyncHistory_StartedAt` (`StartedAt`),
  KEY `IX_TaskSyncHistory_Status` (`Status`)
) ENGINE=InnoDB AUTO_INCREMENT=371 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- SkyMasterDataDB.Taxes definition

CREATE TABLE `Taxes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) DEFAULT NULL,
  `Description` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `RecStamp` varchar(36) DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.TempOrganizations definition

CREATE TABLE `TempOrganizations` (
  `Id` int NOT NULL DEFAULT '0',
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Units definition

CREATE TABLE `Units` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Description` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ExchangeRate` decimal(18,3) NOT NULL,
  `BasicUnit` tinyint(1) NOT NULL,
  `Status` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.UserRoles definition

CREATE TABLE `UserRoles` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) DEFAULT NULL,
  `SystemName` varchar(100) DEFAULT NULL,
  `Status` int NOT NULL,
  `CreatedDate` datetime NOT NULL,
  `LastUpdated` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Users definition

CREATE TABLE `Users` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(100) DEFAULT NULL,
  `LastName` varchar(100) DEFAULT NULL,
  `UserName` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Status` int NOT NULL,
  `RefId` longtext,
  `EmailVerified` tinyint NOT NULL,
  `PictureId` int NOT NULL,
  `UserType` int NOT NULL,
  `CreatedDate` datetime NOT NULL,
  `LastUpdated` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=680 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.new_table definition

CREATE TABLE `new_table` (
  `id` int NOT NULL AUTO_INCREMENT,
  `AgentId` int DEFAULT NULL,
  `ConfigValue` text,
  `Status` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.AccProducts definition

CREATE TABLE `AccProducts` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `AccCategoryId` int NOT NULL,
  `AccTaxId` int NOT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Name` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `ShortDescription` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `FullDescription` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `SKU` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Price` decimal(18,2) NOT NULL,
  `PictureId` int DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL,
  `SaleOrderTypeId` int NOT NULL,
  `Status` int NOT NULL,
  `IsDev` tinyint(1) NOT NULL,
  `GroupProduct` int DEFAULT NULL,
  `IsLicense` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_AFCE632F0435EF7DC6C5121C4379515A46FECBCE` (`AccCategoryId`),
  KEY `IX_362FAE6B1B2F255B53D08F2E58D2DDD7AB6F660C` (`AccTaxId`),
  CONSTRAINT `FK_6253E04064B7D690862948A5B85FBE8DC783E8A7` FOREIGN KEY (`AccCategoryId`) REFERENCES `AccCategories` (`Id`),
  CONSTRAINT `FK_E098D98C827C4F9DEA394715C15A75F09226C310` FOREIGN KEY (`AccTaxId`) REFERENCES `AccTaxes` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=546 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.AccTaxRates definition

CREATE TABLE `AccTaxRates` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `AccTaxId` int NOT NULL,
  `AccTaxValue` int NOT NULL,
  `Status` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_DB04746ADC25D25721404C8537626D5B2F7DF9F1` (`AccTaxId`),
  CONSTRAINT `FK_7DEF7C18FC0809F724E76E5C8814030FB425F902` FOREIGN KEY (`AccTaxId`) REFERENCES `AccTaxes` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Agents definition

CREATE TABLE `Agents` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Status` int NOT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `IsConnected` tinyint(1) DEFAULT NULL,
  `LastHeartbeatAt` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_0807C73EB08759DB5DEEE89A28BD22BA5584BE11` (`OrganizationId`),
  KEY `IX_21B3B3FA01972F7E7A9BA2FE2D9073423864C8B6` (`StoreId`),
  CONSTRAINT `FK_D0DB0D8B631989B106DE0B2917C182A870271950` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6064 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.ApplicationBusinessTypeMappings definition

CREATE TABLE `ApplicationBusinessTypeMappings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ApplicationId` int NOT NULL,
  `BusinessTypeId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_5270B8298EBE942E4A37F294CC45CBDDE71BBBF4` (`ApplicationId`),
  CONSTRAINT `FK_71F2104E0DC0B1206246448B8C8DCA2FE8686389` FOREIGN KEY (`ApplicationId`) REFERENCES `Applications` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=120 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.ApplicationDeviceMappings definition

CREATE TABLE `ApplicationDeviceMappings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ApplicationId` int NOT NULL,
  `DeviceId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_FB30BA9DCE99D0C49A229D5DA96A32A8E66DDB23` (`ApplicationId`),
  CONSTRAINT `FK_ABA893054DE0AA788B04AAA4F46425378C05A9E8` FOREIGN KEY (`ApplicationId`) REFERENCES `Applications` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=246 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.ApplicationPictures definition

CREATE TABLE `ApplicationPictures` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ApplicationId` int NOT NULL,
  `PictureId` int NOT NULL,
  `DisplayOrder` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_76C067EDEE7339164D1D59E92CA7BA468F98EF33` (`ApplicationId`),
  KEY `IX_18A4DBEDC1A86773C1663771C3EE874E65F46007` (`PictureId`),
  CONSTRAINT `FK_C4C571578D3F45820E7FC0022378345AFA57E29A` FOREIGN KEY (`PictureId`) REFERENCES `Pictures` (`Id`),
  CONSTRAINT `FK_EB15C28E8B4AC7FC9C603E425270104D6CAC7FD6` FOREIGN KEY (`ApplicationId`) REFERENCES `Applications` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=120 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.ApplicationReleaseNotes definition

CREATE TABLE `ApplicationReleaseNotes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ApplicationId` int NOT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Title` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `FullDescription` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `ShortDescription` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `ReleaseDate` datetime NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_18F1899C9B8CDC04ADA2C6AAD62B37BD062DD04B` (`ApplicationId`),
  CONSTRAINT `FK_F0E28B3A01B14AE29F3E5CFD1B2693DAB80F95A6` FOREIGN KEY (`ApplicationId`) REFERENCES `Applications` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.ApplicationUserTypeMappings definition

CREATE TABLE `ApplicationUserTypeMappings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ApplicationId` int NOT NULL,
  `UserTypeId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_62794FF81820D403A100B3D56BCF13DC1165BB45` (`ApplicationId`),
  CONSTRAINT `FK_EFCF6168C4CD4CAC48A69DB8C586B83EF8BA8DC8` FOREIGN KEY (`ApplicationId`) REFERENCES `Applications` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=370 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.ApplicationVersionHistory definition

CREATE TABLE `ApplicationVersionHistory` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ApplicationId` int NOT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `LastVersion` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `FullDescription` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `ShortDescription` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `CreatedDate` datetime NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_8E8C81D579801E11E5E6F745C32DC25A91B77FD6` (`ApplicationId`),
  CONSTRAINT `FK_305DCFAB4A940177AB7C21DFA44D53BA96B5C112` FOREIGN KEY (`ApplicationId`) REFERENCES `Applications` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.BusinessPeriods definition

CREATE TABLE `BusinessPeriods` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) DEFAULT NULL,
  `Status` int NOT NULL,
  `StartDate` datetime(6) DEFAULT NULL,
  `EndDate` datetime(6) DEFAULT NULL,
  `MonId` int DEFAULT NULL,
  `TueId` int DEFAULT NULL,
  `WedId` int DEFAULT NULL,
  `ThuId` int DEFAULT NULL,
  `FriId` int DEFAULT NULL,
  `SatId` int DEFAULT NULL,
  `SunId` int DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_EAC8A4D608D9ADEB3A0B9CA3BC30D5B268A12BFD` (`OrganizationId`),
  CONSTRAINT `FK_290ADED743D1CF17D692931B4F61997A6469981D` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3059 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Contacts definition

CREATE TABLE `Contacts` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `FirstName` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `LastName` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Email` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Phone` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `DateOfBirth` datetime(6) DEFAULT NULL,
  `Gender` int NOT NULL,
  `Status` int NOT NULL,
  `ContactType` int NOT NULL,
  `Code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_87C268231B9F076701BFBAAE224B79AC4B6DEAC0` (`OrganizationId`),
  CONSTRAINT `FK_45BFBA07CD1554B37CB1118E00B84D74C52029AD` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Currencies definition

CREATE TABLE `Currencies` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Description` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Status` int NOT NULL,
  `CurrencyTypeId` int NOT NULL,
  `RefId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_6493D87C57E471722B46404165CE0AE5AA97E876` (`OrganizationId`),
  CONSTRAINT `FK_C814C25BBF1C9A39848C68F6D3959B98E570222B` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2138 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.CurrencyTypes definition

CREATE TABLE `CurrencyTypes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Description` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Status` int NOT NULL,
  `ParentId` int NOT NULL,
  `RefId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_1D04A72DD73328FD0A632DC91F34AE9873DF45AE` (`OrganizationId`),
  CONSTRAINT `FK_88C404FD8D4F79640E33C7681800830CC1EDC63B` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=387 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Employees definition

CREATE TABLE `Employees` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  `RoleId` int DEFAULT NULL,
  `CardCode` varchar(40) DEFAULT NULL,
  `FullName` varchar(100) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Password` varchar(50) DEFAULT NULL,
  `CreatedAt` datetime DEFAULT NULL,
  `UpdatedAt` datetime DEFAULT NULL,
  `ParentRefId` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_B0960D7B7D58DF4005B4889F39D29CFEAE9038C4` (`OrganizationId`),
  CONSTRAINT `FK_87BEBB35B41819B79DDAED765B48832E31A6DECF` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=33855 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.FileStorageBinary definition

CREATE TABLE `FileStorageBinary` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `FileStorageId` int NOT NULL,
  `BinaryData` longblob,
  PRIMARY KEY (`Id`),
  KEY `FileStorageBinary_FileStorages_FK` (`FileStorageId`),
  CONSTRAINT `FileStorageBinary_FileStorages_FK` FOREIGN KEY (`FileStorageId`) REFERENCES `FileStorages` (`Id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.GeneratedPropGroups definition

CREATE TABLE `GeneratedPropGroups` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) NOT NULL,
  `AltName` varchar(100) DEFAULT NULL,
  `GuidString` varchar(36) NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  `ParentId` int NOT NULL,
  `Code` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IDX_OrgId` (`OrganizationId`),
  CONSTRAINT `FK_CED7EF0B1D43419718D35D1DD8BEB4F3B35E6253` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.GeneratedPropInfos definition

CREATE TABLE `GeneratedPropInfos` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `ClassInfo` int DEFAULT NULL,
  `GeneratedPropTypeId` int DEFAULT NULL,
  `ClassName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `RecStamp` varchar(36) DEFAULT NULL,
  `SyncPOS` tinyint(1) DEFAULT NULL,
  `Status` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_CB94E699587788C9AB01C3E7E474065C67D7C2AB` (`OrganizationId`),
  CONSTRAINT `GeneratedPropInfos_ibfk_1` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=941 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.GeneratedPropTypes definition

CREATE TABLE `GeneratedPropTypes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) NOT NULL,
  `AltName` varchar(100) DEFAULT NULL,
  `GuidString` varchar(36) NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  `Code` int NOT NULL,
  `GeneratedPropGroupId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IDX_OrgId` (`OrganizationId`),
  CONSTRAINT `FK_252DB0B4200B695FBEDB37ACDA62E3642097D60D` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.JobSchedules definition

CREATE TABLE `JobSchedules` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `JobTypeId` int NOT NULL,
  `JobScopeId` int NOT NULL,
  `CronExpression` varchar(50) DEFAULT NULL,
  `Status` int DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `GuidString` varchar(36) DEFAULT NULL,
  `TimeZone` varchar(250) DEFAULT NULL,
  `QueueName` varchar(50) DEFAULT NULL,
  `UsePreviousBusinessDate` tinyint(1) DEFAULT NULL,
  `TransactionCloseTime` varchar(20) DEFAULT NULL,
  `LockWaitTimeout` int DEFAULT NULL,
  `Name` varchar(100) DEFAULT NULL,
  `Description` varchar(250) DEFAULT NULL,
  `UseFixedTransactionCloseTime` tinyint DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `FK_9A3F21D6C4E8B17D52F0A1B9E6C73F42` (`OrganizationId`),
  KEY `FK_C4B7E2A9F8D31A6059B2E74D0ACF1E8B` (`JobTypeId`),
  CONSTRAINT `FK_9A3F21D6C4E8B17D52F0A1B9E6C73F42` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `FK_C4B7E2A9F8D31A6059B2E74D0ACF1E8B` FOREIGN KEY (`JobTypeId`) REFERENCES `JobScheduleTypes` (`Id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.LocaleStringResources definition

CREATE TABLE `LocaleStringResources` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `LanguageId` int NOT NULL,
  `ResourceName` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `ResourceValue` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_809A22F571AF6822E4A825D59ED83A872BF4E3FE` (`LanguageId`),
  KEY `IX_LocaleStringResource` (`ResourceName`,`LanguageId`),
  CONSTRAINT `FK_95F7D39D1F2614142A6827F27D43DB94A2E01E97` FOREIGN KEY (`LanguageId`) REFERENCES `Languages` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2049 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.LocalizedProperty definition

CREATE TABLE `LocalizedProperty` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `LanguageId` int NOT NULL,
  `LocaleKeyGroup` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `LocaleKey` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `LocaleValue` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `EntityId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_DBC6F45E7AB497D690C477A31075255AF97FFBBF` (`LanguageId`),
  CONSTRAINT `FK_AE4B3F2D653FC37673BB32D387BEC2BA741782C7` FOREIGN KEY (`LanguageId`) REFERENCES `Languages` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=621 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.MenuGroups definition

CREATE TABLE `MenuGroups` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` int NOT NULL,
  `Description` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `RecStamp` varchar(36) DEFAULT NULL,
  `Status` int NOT NULL,
  `ParentId` int NOT NULL,
  `RefId` int NOT NULL,
  `SyncPOS` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_DA2507308BEA044869677AA2825FCF00F28F30DE` (`OrganizationId`),
  CONSTRAINT `FK_F24ED86E4BD2BD0E6D96085C91500A7EDC302D0C` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23888 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.MenuItems definition

CREATE TABLE `MenuItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) NOT NULL,
  `AltName` varchar(100) DEFAULT NULL,
  `Code` int NOT NULL,
  `Description` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Status` int NOT NULL,
  `SaleObjectType` int NOT NULL,
  `TaxDishType` int NOT NULL,
  `MenuGroupId` int NOT NULL,
  `ModiSchemeId` int NOT NULL,
  `ComboSchemeId` int NOT NULL,
  `RefId` int NOT NULL,
  `OpenPrices` tinyint(1) NOT NULL,
  `PictureId` int NOT NULL,
  `UseOnline` tinyint(1) NOT NULL,
  `SyncPOS` tinyint(1) DEFAULT '0',
  `ItemGroupId` int NOT NULL DEFAULT '0',
  `RecStamp` varchar(36) DEFAULT NULL,
  `SyncTaskId` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_49A0774309A3DE89E73E76D09F9EFA10BD5E0DC8` (`OrganizationId`),
  CONSTRAINT `FK_926D1601DFA3659508E629961DAA53B71D7AA685` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2542462 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.ModiGroups definition

CREATE TABLE `ModiGroups` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `AltName` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Code` int DEFAULT NULL,
  `ModiGroupType` int DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `RecStamp` varchar(36) DEFAULT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  `ParentId` int NOT NULL,
  `SyncPOS` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_CB94E699587788C9AB01C3E7E474065C67D7C2AB` (`OrganizationId`),
  KEY `IX_ModiGroups_ParentId` (`ParentId`),
  CONSTRAINT `FK_7633B545B6F9FAB690D35C036FE7EE23D674A880` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=302881 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.ModiSchemeDetails definition

CREATE TABLE `ModiSchemeDetails` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `RecStamp` varchar(36) DEFAULT NULL,
  `ModiSchemeId` int NOT NULL,
  `ModiGroupId` int NOT NULL,
  `RefId` int NOT NULL,
  `UseUpLimit` tinyint(1) NOT NULL,
  `UpLimit` int NOT NULL,
  `UseDownLimit` tinyint(1) NOT NULL,
  `DownLimit` int NOT NULL,
  `DefaultModifier` int NOT NULL,
  `ReplaceDefModifier` int NOT NULL,
  `SortNum` int NOT NULL,
  `SyncPOS` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_93B867E03B96096FFECA4018AB97C0DB691E26B9` (`OrganizationId`),
  CONSTRAINT `FK_291637ACDEBC9FAB335CFB1F7EA5CB1BC7ABD097` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1637996 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.ModiSchemes definition

CREATE TABLE `ModiSchemes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Description` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `RecStamp` varchar(36) DEFAULT NULL,
  `AltName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Code` int NOT NULL,
  `ModiSchemeType` int NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  `ParentId` int NOT NULL,
  `AutoOpen` int NOT NULL,
  `SyncPOS` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_A9CDD43BD0ADFF623524408896EAE15835BBA2B1` (`OrganizationId`),
  KEY `IX_ModiSchemes_RecStamp` (`RecStamp`),
  CONSTRAINT `FK_CBB100B5409403292FF9E100B35B1E296632D57A` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=70827 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Modifiers definition

CREATE TABLE `Modifiers` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `AltName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Code` int NOT NULL,
  `InputName` int NOT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `RecStamp` varchar(36) DEFAULT NULL,
  `Status` int NOT NULL,
  `ModiGroupId` int NOT NULL,
  `RefId` int NOT NULL,
  `Dish` int NOT NULL,
  `MaxOneDish` int NOT NULL,
  `SortNum` int NOT NULL,
  `UseOnline` tinyint(1) NOT NULL,
  `SyncPOS` tinyint DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_254798857CAF1DA1BA2457F105CFB1B7F9E340EE` (`OrganizationId`),
  CONSTRAINT `FK_B0410E9A50868F9C0B4E2A76AE5BABABF53A45CD` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6514406 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Permissions definition

CREATE TABLE `Permissions` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `PermissionGroupId` int NOT NULL,
  `Name` varchar(100) DEFAULT NULL,
  `SystemName` varchar(100) DEFAULT NULL,
  `Status` int NOT NULL,
  `CreatedDate` datetime NOT NULL,
  `LastUpdated` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_835E373ABD1A9D0260C8CA14E558303152A16309` (`PermissionGroupId`),
  CONSTRAINT `FK_CCA728E788841CB5AAE54C716A1B6506A60148CD` FOREIGN KEY (`PermissionGroupId`) REFERENCES `PermissionGroups` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=883 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.PictureBinary definition

CREATE TABLE `PictureBinary` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `PictureId` int NOT NULL,
  `BinaryData` longblob,
  PRIMARY KEY (`Id`),
  KEY `IX_E19B7EA10CC9EEDC673118A073359DDDD6E23D5E` (`PictureId`),
  CONSTRAINT `FK_5EEBD1740366F6C9FAEF1862639E2A2A24DE6B56` FOREIGN KEY (`PictureId`) REFERENCES `Pictures` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=1078 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.PriceTypes definition

CREATE TABLE `PriceTypes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Description` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  `SyncPOS` tinyint(1) DEFAULT NULL,
  `SyncTaskId` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_A532634CFD3E7F29AC0D9BF52D55615CA49B10B6` (`OrganizationId`),
  CONSTRAINT `FK_2BE4A68679EA6EED15E70734B0405DCDEF99464A` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4861 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Prices definition

CREATE TABLE `Prices` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `ObjectName` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Value` bigint DEFAULT NULL,
  `ObjectId` int NOT NULL,
  `PriceType` int NOT NULL,
  `RefId` int DEFAULT NULL,
  `SyncPOS` tinyint(1) DEFAULT NULL,
  `SyncTaskId` int DEFAULT NULL,
  `RecStamp` varchar(36) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_809658C32286CD4FA093B6D167E7307C4FC7EF6A` (`OrganizationId`),
  KEY `IX_Prices_ObjectId_ObjectName` (`ObjectId`,`ObjectName`),
  CONSTRAINT `FK_6CDE2868ACA4D3A6AD4ADB44B51B5AC7E868D82F` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2886989 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.ProductCategories definition

CREATE TABLE `ProductCategories` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Status` int NOT NULL,
  `PictureId` int NOT NULL,
  `ParentId` int NOT NULL,
  `GuidString` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  PRIMARY KEY (`Id`),
  KEY `IX_30630100845806E22C31FF1D616CC0DD8D341926` (`OrganizationId`),
  CONSTRAINT `FK_763B019CB5414E3E3133B6183861B6518FF43689` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6895 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.ProductInCategories definition

CREATE TABLE `ProductInCategories` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ProductCategoryId` int NOT NULL,
  `MenuItemId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Description` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `DisplayOrder` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_A80F9BC03DE18667EA99A8ABD6DFED5A6F4497A7` (`ProductCategoryId`),
  KEY `IX_E219A0D9860D1A2FF6D415C5656EAD99F8140537` (`MenuItemId`),
  CONSTRAINT `FK_0635816184904F712869D1D3CAA002369830EF2A` FOREIGN KEY (`ProductCategoryId`) REFERENCES `ProductCategories` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=20556 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.ProductPictures definition

CREATE TABLE `ProductPictures` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ProductInCategoryId` int NOT NULL,
  `PictureId` int NOT NULL,
  `DisplayOrder` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_57CA1DA4127752A86B2E7649EAE01EB4747C6A36` (`ProductInCategoryId`),
  KEY `IX_7164EBF442580B50179F67CE6188C171135448EB` (`PictureId`),
  CONSTRAINT `FK_A057D50AE3EB61CF996FEF7D390F03D358A24FD5` FOREIGN KEY (`PictureId`) REFERENCES `Pictures` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=12119 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.RecommendationDishes definition

CREATE TABLE `RecommendationDishes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `RecommendationGroupId` int NOT NULL,
  `ProductInCategoryId` int NOT NULL,
  `DisplayOrder` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_2E9D1F0E05FB4CA55B974D570242EB936E4D9055` (`RecommendationGroupId`),
  KEY `IX_42B1146099C22D670B77E11D6CDAFA83B6155B3A` (`ProductInCategoryId`),
  CONSTRAINT `FK_84CEE0B227A3EB34E0E424E3642F3EA0EA062B97` FOREIGN KEY (`RecommendationGroupId`) REFERENCES `RecommendationGroups` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.RecommendationGroupItems definition

CREATE TABLE `RecommendationGroupItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `RecommendationGroupId` int NOT NULL,
  `RecommendedItemId` int NOT NULL,
  `DisplayOrder` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_DA0609F386A85A18772B2A0F8DB911A8C0C2F3DB` (`RecommendationGroupId`),
  KEY `IX_017F03B6704FC13E9D094C8B7015A82B74D22DBB` (`RecommendedItemId`),
  CONSTRAINT `FK_CD3821A12989DA68491E9BD70A94E64D7F133CFF` FOREIGN KEY (`RecommendationGroupId`) REFERENCES `RecommendationGroups` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=223 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.SectionGroups definition

CREATE TABLE `SectionGroups` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Status` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_A62885E0E970BF1F02EA1C5546B4FE231E46E2AC` (`OrganizationId`),
  CONSTRAINT `FK_D08F528442B7B93A02BEE6052EF90C774090FFFA` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4097 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Sections definition

CREATE TABLE `Sections` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `SectionGroupId` int NOT NULL,
  `BusinessPeriodId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Status` int NOT NULL,
  `PictureId` int NOT NULL,
  `DisplayOrder` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_8DCC1E2BA521738A78CB262CB5FB565D0256DE8B` (`SectionGroupId`),
  KEY `IX_6F2442F8083916D7E347AA0B61EE960C635F8769` (`BusinessPeriodId`),
  CONSTRAINT `FK_1A1D6E7E82DDB60497301DDFE2C0002034B61510` FOREIGN KEY (`BusinessPeriodId`) REFERENCES `BusinessPeriods` (`Id`),
  CONSTRAINT `FK_E54C512D54ACA2B4CFECC7C79B34C1E7C30172A8` FOREIGN KEY (`SectionGroupId`) REFERENCES `SectionGroups` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=4093 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Selectors definition

CREATE TABLE `Selectors` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `RefId` int NOT NULL,
  `Name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `SelectorGroupRefId` int NOT NULL,
  `RecStamp` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Selectors_OrganizationId` (`OrganizationId`),
  KEY `IX_Selectors_RefId` (`RefId`),
  CONSTRAINT `Selectors_ibfk_1` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=10921 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- SkyMasterDataDB.Settings definition

CREATE TABLE `Settings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Value` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `StoreId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_1CBD832F82BFC8A2BFF95BA3A4BFC66ACE9F0243` (`OrganizationId`),
  CONSTRAINT `FK_BAE511E60CA37B6DB042A50E00EF06144F807451` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3345 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.Stores definition

CREATE TABLE `Stores` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` int NOT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `RecStamp` varchar(36) DEFAULT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  `RegionId` int NOT NULL,
  `ConceptId` int NOT NULL,
  `MidServerId` int DEFAULT '0',
  `RefName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BannerId` int NOT NULL,
  `PhotoId` int NOT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `Website` varchar(100) DEFAULT NULL,
  `Description` text,
  `Content` text,
  `OpenTime` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CloseTime` varchar(20) DEFAULT NULL,
  `Latitude` double DEFAULT NULL,
  `Longitude` double DEFAULT NULL,
  `SyncPOS` tinyint(1) DEFAULT NULL,
  `StoreType` int DEFAULT '0',
  `IsMainStore` tinyint(1) NOT NULL DEFAULT '0',
  `MainStoreId` int NOT NULL DEFAULT '0',
  `HallPlanId` int NOT NULL DEFAULT '0',
  `Text` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_539B719BE8D8D876A6E8DE708CC0E657DB23C623` (`OrganizationId`),
  CONSTRAINT `FK_C51000688C36D0E3B35AF9C136BAA5E014113403` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19978 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.TaskSyncHistoryDetail definition

CREATE TABLE `TaskSyncHistoryDetail` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `TaskSyncHistoryId` int NOT NULL,
  `Level` int NOT NULL COMMENT '1=Case, 2=Task',
  `ParentTaskNumber` int DEFAULT NULL COMMENT '1-11, NULL if Level = "Task"',
  `TaskName` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'e.g., "SyncRegions", NULL if Level = "Case"',
  `Status` int NOT NULL COMMENT '0=Failed, 1=Success, 2=Processing, 3=Skipped',
  `StartedAt` datetime NOT NULL,
  `CompletedAt` datetime DEFAULT NULL,
  `DurationSeconds` int DEFAULT NULL,
  `Metadata` text COLLATE utf8mb4_unicode_ci COMMENT 'JSON format: {"inserted": 100, "updated": 50, "deleted": 10} or {"skip": "reason"} or {"error": "error message"}',
  `CreatedAt` datetime NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_TaskSyncHistoryDetail_TaskSyncHistoryId` (`TaskSyncHistoryId`),
  KEY `IX_TaskSyncHistoryDetail_ParentTaskNumber` (`ParentTaskNumber`),
  KEY `IX_TaskSyncHistoryDetail_TaskName` (`TaskName`),
  KEY `IX_TaskSyncHistoryDetail_Level` (`Level`),
  KEY `IX_TaskSyncHistoryDetail_Status` (`Status`),
  CONSTRAINT `TaskSyncHistoryDetail_ibfk_1` FOREIGN KEY (`TaskSyncHistoryId`) REFERENCES `TaskSyncHistory` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=881 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- SkyMasterDataDB.TimePeriods definition

CREATE TABLE `TimePeriods` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Status` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_77B4738AEA36EB9B3D5DA9AD4051BF6A99F45651` (`OrganizationId`),
  CONSTRAINT `FK_2B5CAC663ACEBE69741A0F83532968B505ECFE87` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1270 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.UserRole_Permission_Mappings definition

CREATE TABLE `UserRole_Permission_Mappings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `UserRoleId` int NOT NULL,
  `PermissionId` int NOT NULL,
  `ActionId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_5E59FFDFF44C14FD4DE518E066B4ACE34460D8FB` (`PermissionId`),
  KEY `IX_8B0F6212ED1E1DD1743EC65B7E35E8ED5D426F38` (`ActionId`),
  KEY `IX_F5191F9C124783CE8F28D6FDABE12005F8825275` (`UserRoleId`),
  CONSTRAINT `FK_22C0C7F2C1AA7B228E38051214BA36660211F34F` FOREIGN KEY (`PermissionId`) REFERENCES `Permissions` (`Id`),
  CONSTRAINT `FK_5433644B7EA52C17C314FF01AD15AE69423D359E` FOREIGN KEY (`UserRoleId`) REFERENCES `UserRoles` (`Id`),
  CONSTRAINT `FK_82202812BEC2C8307283E56AB84600D3771F7E12` FOREIGN KEY (`ActionId`) REFERENCES `Actions` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=110 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.User_Organization_Mappings definition

CREATE TABLE `User_Organization_Mappings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `UserId` int NOT NULL,
  `OrganizationId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_6BBD50D43BFA75FAA37E1756E45FC2AB87283428` (`OrganizationId`),
  KEY `IX_E19703AF3A63DD10A9564287459C33F27621B339` (`UserId`),
  CONSTRAINT `FK_5045CB0E52F61EA8DA03C1DF1276BC565C9F3786` FOREIGN KEY (`UserId`) REFERENCES `Users` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=90 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.User_UserRole_Mappings definition

CREATE TABLE `User_UserRole_Mappings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `UserId` int NOT NULL,
  `UserRoleId` int NOT NULL,
  `StoreId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_4100DF5BEBB2EF7B238E044450CE5194C5624F45` (`StoreId`),
  KEY `IX_7F85F71DACC9D16C830C355278F87E71CF74F81F` (`UserRoleId`),
  KEY `IX_59E985BD3855A3B2699B6B145784D81482B29FE9` (`UserId`),
  CONSTRAINT `FK_619BD1B574DE52D5C0A74A1AEFAC5CF0FAD619A7` FOREIGN KEY (`UserId`) REFERENCES `Users` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.AccProductUnitMappings definition

CREATE TABLE `AccProductUnitMappings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `AccProductId` int NOT NULL,
  `UnitId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_5D92C872F21C07DD33E9083D791EF9FE7666EDB1` (`AccProductId`),
  KEY `IX_65E4BDA309C5F9C42F07973511B48F06B401568E` (`UnitId`),
  CONSTRAINT `FK_3D0EE0F50D8346E2AF497128B5E52801A2CBC78E` FOREIGN KEY (`UnitId`) REFERENCES `Units` (`Id`),
  CONSTRAINT `FK_F870D505CDDB6DC557038E10C94FAF198A1C1C55` FOREIGN KEY (`AccProductId`) REFERENCES `AccProducts` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=1016 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.SectionDetails definition

CREATE TABLE `SectionDetails` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `SectionId` int NOT NULL,
  `ProductCategoryId` int NOT NULL,
  `DisplayOrder` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_EA9F603030C6AAFEF87F23663B60D2F948E9FC62` (`SectionId`),
  KEY `IX_567A13BA6FD09EA733858382FC0529A7ECBAC7EB` (`ProductCategoryId`),
  CONSTRAINT `FK_2329E0372F905B67ED873686E1C18B2472CE5574` FOREIGN KEY (`SectionId`) REFERENCES `Sections` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=9710 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.SelectorDetails definition

CREATE TABLE `SelectorDetails` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `RefId` int NOT NULL,
  `SelectorId` int NOT NULL,
  `ItemId` int NOT NULL,
  `ItemType` int NOT NULL,
  `GuidString` varchar(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `DisplayOrder` int DEFAULT NULL,
  `RecStamp` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_SelectorDetails_OrganizationId` (`OrganizationId`),
  KEY `IX_SelectorDetails_OrgId_ItemId_ItemType` (`OrganizationId`,`ItemId`,`ItemType`),
  KEY `SelectorId` (`SelectorId`),
  CONSTRAINT `SelectorDetails_ibfk_1` FOREIGN KEY (`SelectorId`) REFERENCES `Selectors` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=106211 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- SkyMasterDataDB.StoreMappings definition

CREATE TABLE `StoreMappings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `EntityName` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `StoreId` int NOT NULL,
  `EntityId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_55DE8F7BA5B57F109583DE1DC00F1DA3591421FD` (`StoreId`),
  CONSTRAINT `FK_F823A8A021A4940A3A59EF99F775AAE8B6886C3E` FOREIGN KEY (`StoreId`) REFERENCES `Stores` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyMasterDataDB.TimePeriodDetails definition

CREATE TABLE `TimePeriodDetails` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `TimePeriodId` int NOT NULL,
  `DayOfWeek` int NOT NULL,
  `StartTime` varchar(10) DEFAULT NULL,
  `EndTime` varchar(10) DEFAULT NULL,
  `TimePeriodType` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_9800D8520DD3E47B8F57B62054EAADB420FE6F61` (`TimePeriodId`),
  CONSTRAINT `FK_AF2BE4F618D7CEB00951BD3304EB1830B25EAA4F` FOREIGN KEY (`TimePeriodId`) REFERENCES `TimePeriods` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=3312 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;