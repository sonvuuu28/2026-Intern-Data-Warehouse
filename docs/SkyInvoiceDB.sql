CREATE DATABASE `SkyInvoiceDB` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;



-- SkyInvoiceDB.InvoiceEOD definition

CREATE TABLE `InvoiceEOD` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `Status` int NOT NULL,
  `RefMessage` longtext,
  `ReceiptCount` int NOT NULL,
  `InvoiceCount` int NOT NULL,
  `LastStart` datetime(6) DEFAULT NULL,
  `LastEnd` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyInvoiceDB.InvoiceRequests definition

CREATE TABLE `InvoiceRequests` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `OrderGuid` varchar(38) DEFAULT NULL,
  `BuyerTaxCode` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BuyerLegalName` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `BuyerAddress` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BuyerName` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BuyerIdentityNo` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ReceiverEmail` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ReceiverMobile` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `ReceiptNum` int NOT NULL,
  `IsGuest` tinyint(1) NOT NULL,
  `TotalAmount` decimal(18,4) NOT NULL,
  `Status` int NOT NULL,
  `InvoiceId` int NOT NULL,
  `RefMessage` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `LastUpdated` datetime(6) DEFAULT NULL,
  `RequestKey` varchar(40) DEFAULT NULL,
  `StoreCode` varchar(20) DEFAULT NULL,
  `TransactionDate` datetime DEFAULT NULL,
  `TransactionNumber` varchar(40) DEFAULT NULL,
  `ChannelId` varchar(20) DEFAULT NULL,
  `BuyerPassportNo` varchar(20) DEFAULT NULL,
  `BudgetaryUnitCode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=476 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyInvoiceDB.Invoices definition

CREATE TABLE `Invoices` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `InvoiceDate` datetime NOT NULL,
  `InvoiceTemplate` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `InvoiceSerial` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `InvoiceNumber` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BuyerTaxCode` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BuyerLegalName` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `BuyerAddress` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BuyerName` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BuyerIdentityNo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ReceiverEmail` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ReceiverMobile` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `CurrencyCode` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ExchangeRate` decimal(18,2) NOT NULL,
  `PriceAmount` decimal(18,2) NOT NULL,
  `DiscountAmount` decimal(18,2) NOT NULL,
  `ServiceCharge` decimal(18,2) NOT NULL,
  `AmountBeforeTax` decimal(18,2) NOT NULL,
  `TaxAmount` decimal(18,2) NOT NULL,
  `TotalAmount` decimal(18,2) NOT NULL,
  `AmountInWords` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Note` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `OriginalInvoiceNumber` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `InvoiceProviderSystemName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `InvoiceKey` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `RequestKey` varchar(40) COLLATE utf8mb4_croatian_ci DEFAULT NULL,
  `RefNo` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `RefId` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `CheckGuid` varchar(38) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `TaxAuthorityCode` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `VoidReason` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `RefDoc` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `OrderGuid` varchar(38) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `CheckSum` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `CreatedBy` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `UpdatedBy` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `ShiftDate` datetime(6) NOT NULL,
  `IsGuest` tinyint(1) NOT NULL,
  `InvoiceTypeId` int NOT NULL,
  `InvoiceStatusId` int NOT NULL,
  `TaxAuthorityStatusId` int NOT NULL,
  `PaymentMethodId` int NOT NULL,
  `OriginalInvoiceId` int NOT NULL,
  `ReceiptNum` int NOT NULL,
  `CreatedDate` datetime(6) NOT NULL,
  `LastUpdated` datetime(6) DEFAULT NULL,
  `PublishedDate` datetime(6) DEFAULT NULL,
  `SignedDate` datetime(6) DEFAULT NULL,
  `VoidDate` datetime(6) DEFAULT NULL,
  `RefMessage` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `BillDateTime` datetime(6) DEFAULT NULL,
  `BuyerPassportNo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `BudgetaryUnitCode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OrderCateCode` varchar(20) COLLATE utf8mb4_croatian_ci DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Invoice_CheckGuid` (`CheckGuid`),
  KEY `IX_Invoice_CheckGuid_InvoiceStatusId` (`CheckGuid`,`InvoiceStatusId`)
) ENGINE=InnoDB AUTO_INCREMENT=327407 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_croatian_ci;


-- SkyInvoiceDB.LocalizedProperty definition

CREATE TABLE `LocalizedProperty` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `LocaleKeyGroup` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `LocaleKey` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `LocaleValue` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `EntityId` int NOT NULL,
  `LanguageId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyInvoiceDB.MigrationVersionInfo definition

CREATE TABLE `MigrationVersionInfo` (
  `Version` bigint NOT NULL,
  `AppliedOn` datetime DEFAULT NULL,
  `Description` varchar(1024) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  UNIQUE KEY `UC_Version` (`Version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyInvoiceDB.Pages definition

CREATE TABLE `Pages` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `SystemName` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `OrganizationId` int NOT NULL,
  `Body` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `Status` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyInvoiceDB.RefTable definition

CREATE TABLE `RefTable` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyInvoiceDB.ScheduleTasks definition

CREATE TABLE `ScheduleTasks` (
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
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyInvoiceDB.Settings definition

CREATE TABLE `Settings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Value` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `StoreId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=31042 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- SkyInvoiceDB.InvoiceItems definition

CREATE TABLE `InvoiceItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `InvoiceId` int NOT NULL,
  `ItemCode` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ItemName` varchar(150) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `UnitName` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Quantity` decimal(18,2) NOT NULL,
  `Price` decimal(18,2) NOT NULL,
  `Amount` decimal(18,2) NOT NULL,
  `DiscountPercent` decimal(18,2) NOT NULL,
  `DiscountAmount` decimal(18,2) NOT NULL,
  `ServiceCharge` decimal(18,2) NOT NULL,
  `TaxRate` decimal(18,2) NOT NULL,
  `AmountBeforeTax` decimal(18,2) NOT NULL,
  `TaxAmount` decimal(18,2) NOT NULL,
  `TotalAmount` decimal(18,2) NOT NULL,
  `ComboPrice` decimal(18,2) NOT NULL,
  `ParentCode` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `SortOrder` int NOT NULL,
  `ItemType` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_E6A22B4DFB0BE841F4C14785D3A6851A954938F4` (`InvoiceId`),
  CONSTRAINT `FK_72CFF581250F3C73E2B5182C735FE349C1242BBE` FOREIGN KEY (`InvoiceId`) REFERENCES `Invoices` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=1055131 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;