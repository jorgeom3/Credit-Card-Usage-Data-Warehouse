USE [master]
GO

/****** Object:  Database [Cards_transactions]    Script Date: 14/01/2026 17:15:01 ******/
CREATE DATABASE [Cards_transactions]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'Cards_transactions', FILENAME = N'C:\Users\jorge\Cards_transactions.mdf' , SIZE = 6823936KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'Cards_transactions_log', FILENAME = N'C:\Users\jorge\Cards_transactions_log.ldf' , SIZE = 12263424KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT
GO

IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [Cards_transactions].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO

ALTER DATABASE [Cards_transactions] SET ANSI_NULL_DEFAULT OFF 
GO

ALTER DATABASE [Cards_transactions] SET ANSI_NULLS OFF 
GO

ALTER DATABASE [Cards_transactions] SET ANSI_PADDING OFF 
GO

ALTER DATABASE [Cards_transactions] SET ANSI_WARNINGS OFF 
GO

ALTER DATABASE [Cards_transactions] SET ARITHABORT OFF 
GO

ALTER DATABASE [Cards_transactions] SET AUTO_CLOSE OFF 
GO

ALTER DATABASE [Cards_transactions] SET AUTO_SHRINK OFF 
GO

ALTER DATABASE [Cards_transactions] SET AUTO_UPDATE_STATISTICS ON 
GO

ALTER DATABASE [Cards_transactions] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO

ALTER DATABASE [Cards_transactions] SET CURSOR_DEFAULT  GLOBAL 
GO

ALTER DATABASE [Cards_transactions] SET CONCAT_NULL_YIELDS_NULL OFF 
GO

ALTER DATABASE [Cards_transactions] SET NUMERIC_ROUNDABORT OFF 
GO

ALTER DATABASE [Cards_transactions] SET QUOTED_IDENTIFIER OFF 
GO

ALTER DATABASE [Cards_transactions] SET RECURSIVE_TRIGGERS OFF 
GO

ALTER DATABASE [Cards_transactions] SET  DISABLE_BROKER 
GO

ALTER DATABASE [Cards_transactions] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO

ALTER DATABASE [Cards_transactions] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO

ALTER DATABASE [Cards_transactions] SET TRUSTWORTHY OFF 
GO

ALTER DATABASE [Cards_transactions] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO

ALTER DATABASE [Cards_transactions] SET PARAMETERIZATION SIMPLE 
GO

ALTER DATABASE [Cards_transactions] SET READ_COMMITTED_SNAPSHOT OFF 
GO

ALTER DATABASE [Cards_transactions] SET HONOR_BROKER_PRIORITY OFF 
GO

ALTER DATABASE [Cards_transactions] SET RECOVERY SIMPLE 
GO

ALTER DATABASE [Cards_transactions] SET  MULTI_USER 
GO

ALTER DATABASE [Cards_transactions] SET PAGE_VERIFY CHECKSUM  
GO

ALTER DATABASE [Cards_transactions] SET DB_CHAINING OFF 
GO

ALTER DATABASE [Cards_transactions] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO

ALTER DATABASE [Cards_transactions] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO

ALTER DATABASE [Cards_transactions] SET DELAYED_DURABILITY = DISABLED 
GO

ALTER DATABASE [Cards_transactions] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO

ALTER DATABASE [Cards_transactions] SET QUERY_STORE = OFF
GO

ALTER DATABASE [Cards_transactions] SET  READ_WRITE 
GO


