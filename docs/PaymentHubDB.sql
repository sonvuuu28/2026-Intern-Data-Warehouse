CREATE DATABASE `PaymentHubDB` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

-- PaymentHubDB.Application definition

CREATE TABLE `Application` (
  `Id` int NOT NULL,
  `Name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Status` smallint DEFAULT NULL,
  `AppType` int DEFAULT NULL,
  `AppId` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `AppSecret` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `SecretKey` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `AppValidationToken` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ServerAddress` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedAt` datetime(6) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `UpdatedAt` int DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.ApplicationRegister definition

CREATE TABLE `ApplicationRegister` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Status` smallint DEFAULT NULL,
  `CorpId` int DEFAULT NULL,
  `AppId` int DEFAULT NULL,
  `ObjectId` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `SecretKey` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `AccessToken` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `RefreshToken` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DefLoginType` int DEFAULT NULL,
  `TokenType` int DEFAULT NULL,
  `TokenExpiration` int DEFAULT NULL,
  `ServerCode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ServerAddress` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Deflogin` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DefPassword` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `AutoSync` smallint DEFAULT NULL,
  `CreatedAt` datetime(6) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IDX_ApplicationRegister_ObjectId` (`ObjectId`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.Concept definition

CREATE TABLE `Concept` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `CorpId` int DEFAULT NULL,
  `Ident` int DEFAULT NULL,
  `Name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Code` int DEFAULT NULL,
  `Status` smallint DEFAULT NULL,
  `GuidString` varchar(38) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedAt` datetime(6) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `RefId` int DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=1147 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.Corporation definition

CREATE TABLE `Corporation` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Status` smallint DEFAULT NULL,
  `EnterpriseCode` int DEFAULT NULL,
  `CreatedAt` datetime(6) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.Employee definition

CREATE TABLE `Employee` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `CorpId` int DEFAULT NULL,
  `Ident` int DEFAULT NULL,
  `Name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Code` int DEFAULT NULL,
  `Status` smallint DEFAULT NULL,
  `RoleId` int DEFAULT NULL,
  `CardCode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `FullName` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Password` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `GuidString` varchar(38) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedAt` datetime(6) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `RefId` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IDX_CorpId_Ident` (`CorpId`,`Ident`)
) ENGINE=InnoDB AUTO_INCREMENT=19926 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.EmployeeRole definition

CREATE TABLE `EmployeeRole` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `CorpId` int DEFAULT NULL,
  `RoleId` int DEFAULT NULL,
  `EmployeeId` int DEFAULT NULL,
  `CreatedAt` datetime(6) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IDX_CorpId_EmployeeId` (`CorpId`,`EmployeeId`)
) ENGINE=InnoDB AUTO_INCREMENT=914 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.LocalizedProperty definition

CREATE TABLE `LocalizedProperty` (
  `Id` int NOT NULL,
  `LocaleKeyGroup` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `LocaleKey` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `LocaleValue` varchar(0) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `EntityId` int NOT NULL,
  `LanguageId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.MigrationVersionInfo definition

CREATE TABLE `MigrationVersionInfo` (
  `Version` bigint NOT NULL,
  `AppliedOn` datetime(6) DEFAULT NULL,
  `Description` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  UNIQUE KEY `UC_Version` (`Version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.`Order` definition

CREATE TABLE `Order` (
  `Id` bigint NOT NULL AUTO_INCREMENT,
  `OrderDate` datetime(6) DEFAULT NULL,
  `RestId` int NOT NULL,
  `AppId` int NOT NULL,
  `UnitNo` int DEFAULT NULL,
  `OrderId` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `PaymentCode` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Amount` decimal(18,2) DEFAULT NULL,
  `Created` datetime(6) NOT NULL,
  `Updated` datetime(6) DEFAULT NULL,
  `PaymentMethodSystemName` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Remarks` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `PaymentStatusId` int DEFAULT NULL,
  `PaymentMethodTypeId` int DEFAULT NULL,
  `CorpId` int DEFAULT NULL,
  `PayUrl` longtext,
  PRIMARY KEY (`Id`),
  KEY `IDX_Order_AppId` (`AppId`)
) ENGINE=InnoDB AUTO_INCREMENT=831 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.Organizations definition

CREATE TABLE `Organizations` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Code` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Description` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Status` int NOT NULL,
  `ParentId` int NOT NULL,
  `BusinessType` int NOT NULL,
  `IsSupplier` tinyint(1) NOT NULL,
  `IsClient` tinyint(1) NOT NULL,
  `IsPartner` tinyint(1) NOT NULL,
  `IsVirtual` tinyint(1) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.PartnerInfo definition

CREATE TABLE `PartnerInfo` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ObjectTypeId` int DEFAULT NULL,
  `ObjectId` int DEFAULT NULL,
  `AppId` int DEFAULT NULL,
  `ModuleCode` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ModuleName` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ModuleType` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Key1` text,
  `Key2` text,
  `Key3` text,
  `Key4` text,
  `Key5` text,
  `Key6` text,
  PRIMARY KEY (`Id`),
  KEY `IDX_PartnerInfo_ObjectId_ObjectTypeId_AppId` (`ObjectId`,`ObjectTypeId`,`AppId`)
) ENGINE=InnoDB AUTO_INCREMENT=72 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.ReconciliationReports definition

CREATE TABLE `ReconciliationReports` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `PaymentCode` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `TransStatus` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Amount` decimal(18,2) NOT NULL,
  `PaymentMethodSystemName` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ReportId` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `StartDate` datetime(6) DEFAULT NULL,
  `EndDate` datetime(6) DEFAULT NULL,
  `GeneratedAt` datetime(6) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `CreationDateTime` datetime(6) DEFAULT NULL,
  `TransDate` datetime(6) DEFAULT NULL,
  `IssueBank` varchar(40) DEFAULT NULL,
  `BeneficiaryBank` varchar(40) DEFAULT NULL,
  `MerchantAccount` varchar(40) DEFAULT NULL,
  `SettlementDate` datetime DEFAULT NULL,
  `SettlementCode` int DEFAULT NULL,
  `TranxType` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2382 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.Region definition

CREATE TABLE `Region` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `CorpId` int DEFAULT NULL,
  `Ident` int DEFAULT NULL,
  `Name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Code` int DEFAULT NULL,
  `Status` smallint DEFAULT NULL,
  `GuidString` varchar(38) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedAt` datetime(6) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `RefId` int DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=113 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.Restaurant definition

CREATE TABLE `Restaurant` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `CorpId` int DEFAULT NULL,
  `Ident` int DEFAULT NULL,
  `Name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Code` int DEFAULT NULL,
  `Status` smallint DEFAULT NULL,
  `RegionId` int DEFAULT NULL,
  `ConceptId` int DEFAULT NULL,
  `Address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `EditRight` int DEFAULT NULL,
  `LocationLat` double DEFAULT NULL,
  `LocationLong` double DEFAULT NULL,
  `GuidString` varchar(38) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `HttpServer` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `HttpLogin` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `HttpPassword` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedAt` datetime(6) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `RefId` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IDX_Restaurant_CorpId_Ident_Status` (`CorpId`,`Ident`,`Status`),
  KEY `IDX_Restaurant_CorpId_Code_Status` (`CorpId`,`Code`,`Status`)
) ENGINE=InnoDB AUTO_INCREMENT=1026 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.`Role` definition

CREATE TABLE `Role` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `CorpId` int DEFAULT NULL,
  `Ident` int DEFAULT NULL,
  `Name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Code` int DEFAULT NULL,
  `Status` smallint DEFAULT NULL,
  `RestId` int DEFAULT NULL,
  `EditRight` int DEFAULT NULL,
  `Rights` longblob,
  `OpRight` longblob,
  `ReportRight` longblob,
  `Privileges` longblob,
  `GuidString` varchar(38) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedAt` datetime(6) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `RefId` int DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=223 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.Settings definition

CREATE TABLE `Settings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Value` text NOT NULL,
  `StoreId` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=182 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.Terminal definition

CREATE TABLE `Terminal` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Code` int DEFAULT NULL,
  `Status` smallint DEFAULT NULL,
  `RestId` int DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.`Transaction` definition

CREATE TABLE `Transaction` (
  `Id` bigint NOT NULL AUTO_INCREMENT,
  `TransDate` datetime(6) DEFAULT NULL,
  `RestId` int NOT NULL,
  `TransId` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `AppId` int NOT NULL,
  `Amount` decimal(18,2) DEFAULT NULL,
  `PaymentCode` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Status` smallint DEFAULT NULL,
  `CorpId` int DEFAULT NULL,
  `TerminalId` int DEFAULT NULL,
  `ClientId` int DEFAULT NULL,
  `RefId` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `RefStatus` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `RefMessage` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Created` datetime(6) NOT NULL,
  `Updated` datetime(6) DEFAULT NULL,
  `TransTypeId` int DEFAULT NULL,
  `TransStatusId` int DEFAULT NULL,
  `PaymentMethodSystemName` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `TransType` int DEFAULT NULL,
  `DiscountAmount` decimal(18,2) DEFAULT NULL,
  `CardNum` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `PaymentMethodTypeId` int DEFAULT NULL,
  `AuthorizationCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `SettlementDate` datetime DEFAULT NULL,
  `SettlementCode` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `UIX_Trans_Id_Type_Code` (`TransId`,`TransTypeId`,`PaymentCode`),
  KEY `IX_Trans_Corp_Date` (`CorpId`,`TransDate`),
  KEY `IX_Trans_Id_Type` (`TransId`,`TransTypeId`),
  KEY `IX_Trans_Id_Code` (`TransId`,`PaymentCode`)
) ENGINE=InnoDB AUTO_INCREMENT=650191 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.UserToken definition

CREATE TABLE `UserToken` (
  `Id` int NOT NULL,
  `CorpId` int DEFAULT NULL,
  `AppId` int DEFAULT NULL,
  `UserId` int DEFAULT NULL,
  `UserGuid` varchar(38) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `UserName` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `AccessToken` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `IssueAt` double DEFAULT NULL,
  `ExpiresAt` double DEFAULT NULL,
  `RefreshToken` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.Stores definition

CREATE TABLE `Stores` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `RefName` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Phone` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Website` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Latitude` double NOT NULL,
  `Longitude` double NOT NULL,
  `Code` int NOT NULL,
  `Status` int NOT NULL,
  `RefId` int NOT NULL,
  `RegionId` int NOT NULL,
  `ConceptId` int NOT NULL,
  `MidServerId` int NOT NULL,
  `BannerId` int NOT NULL,
  `PhotoId` int NOT NULL,
  `Description` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `Content` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `OpenTime` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  `CloseTime` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci,
  PRIMARY KEY (`Id`),
  KEY `IX_539B719BE8D8D876A6E8DE708CC0E657DB23C623` (`OrganizationId`),
  CONSTRAINT `FK_C51000688C36D0E3B35AF9C136BAA5E014113403` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.Agents definition

CREATE TABLE `Agents` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrganizationId` int NOT NULL,
  `StoreId` int NOT NULL,
  `Name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Status` int NOT NULL,
  `GuidString` varchar(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_0807C73EB08759DB5DEEE89A28BD22BA5584BE11` (`OrganizationId`),
  KEY `IX_21B3B3FA01972F7E7A9BA2FE2D9073423864C8B6` (`StoreId`),
  CONSTRAINT `FK_0414C499337D624904B4830C98CE8A7377F1417B` FOREIGN KEY (`StoreId`) REFERENCES `Stores` (`Id`),
  CONSTRAINT `FK_D0DB0D8B631989B106DE0B2917C182A870271950` FOREIGN KEY (`OrganizationId`) REFERENCES `Organizations` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- PaymentHubDB.StoreMappings definition

CREATE TABLE `StoreMappings` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `EntityName` varchar(400) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `StoreId` int NOT NULL,
  `EntityId` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_55DE8F7BA5B57F109583DE1DC00F1DA3591421FD` (`StoreId`),
  CONSTRAINT `FK_F823A8A021A4940A3A59EF99F775AAE8B6886C3E` FOREIGN KEY (`StoreId`) REFERENCES `Stores` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;