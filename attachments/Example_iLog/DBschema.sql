-- phpMyAdmin SQL Dump
-- version 3.3.7deb5build0.10.10.1
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Mar 26, 2012 at 04:45 PM
-- Server version: 5.1.61
-- PHP Version: 5.3.3-1ubuntu9.10

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `iLogDB`
--
CREATE DATABASE `iLogDB` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `iLogDB`;

-- --------------------------------------------------------

--
-- Table structure for table `ContainsITU`
--

CREATE TABLE IF NOT EXISTS `ContainsITU` (
  `requestForWorkID` int(11) NOT NULL,
  `ITUID` int(11) NOT NULL,
  PRIMARY KEY (`requestForWorkID`,`ITUID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ContainsITU`
--


-- --------------------------------------------------------

--
-- Table structure for table `Customer`
--

CREATE TABLE IF NOT EXISTS `Customer` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `customerName` varchar(30) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `Customer`
--


-- --------------------------------------------------------

--
-- Table structure for table `ITU`
--

CREATE TABLE IF NOT EXISTS `ITU` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `ITUNumber` int(11) NOT NULL,
  `beenLate` tinyint(1) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `ITU`
--


-- --------------------------------------------------------

--
-- Table structure for table `ITUEvent`
--

CREATE TABLE IF NOT EXISTS `ITUEvent` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `ITUEventNumber` int(11) NOT NULL,
  `eventTime` datetime NOT NULL,
  `terminalID` int(11) NOT NULL,
  `trainID` int(11) NOT NULL,
  `ITUID` int(11) NOT NULL,
  `ITUEventTypeID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `eventTime_ITU` (`ITUID`,`eventTime`) USING BTREE,
  KEY `ituid` (`ITUID`),
  KEY `query6` (`terminalID`,`ITUID`,`ITUEventTypeID`),
  KEY `query2` (`eventTime`,`terminalID`,`ITUID`,`ITUEventTypeID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `ITUEvent`
--


-- --------------------------------------------------------

--
-- Table structure for table `ITUEventType`
--

CREATE TABLE IF NOT EXISTS `ITUEventType` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(30) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `ITUEventType`
--


-- --------------------------------------------------------

--
-- Table structure for table `OperatesNearBy`
--

CREATE TABLE IF NOT EXISTS `OperatesNearBy` (
  `customerID` int(11) NOT NULL,
  `terminalID` int(11) NOT NULL,
  PRIMARY KEY (`customerID`,`terminalID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `OperatesNearBy`
--


-- --------------------------------------------------------

--
-- Table structure for table `RequestForWork`
--

CREATE TABLE IF NOT EXISTS `RequestForWork` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `requestForWorkNumber` int(11) NOT NULL,
  `CustomerID` int(11) NOT NULL,
  `requestDate` datetime NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `query1` (`ID`,`requestDate`),
  KEY `query6` (`ID`,`requestDate`,`CustomerID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `RequestForWork`
--


-- --------------------------------------------------------

--
-- Table structure for table `Route`
--

CREATE TABLE IF NOT EXISTS `Route` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `routeName` varchar(30) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `Route`
--


-- --------------------------------------------------------

--
-- Table structure for table `ScheduledStop`
--

CREATE TABLE IF NOT EXISTS `ScheduledStop` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `scheduledTime` datetime NOT NULL,
  `terminalID` int(11) NOT NULL,
  `scheduledStopTypeID` int(11) NOT NULL,
  `routeID` int(11) NOT NULL,
  `scheduledStopNumber` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `query3` (`terminalID`),
  KEY `query4` (`scheduledStopTypeID`,`routeID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `ScheduledStop`
--


-- --------------------------------------------------------

--
-- Table structure for table `ScheduledStopType`
--

CREATE TABLE IF NOT EXISTS `ScheduledStopType` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(30) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `ScheduledStopType`
--


-- --------------------------------------------------------

--
-- Table structure for table `Terminal`
--

CREATE TABLE IF NOT EXISTS `Terminal` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `terminalName` varchar(30) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `query7` (`ID`,`terminalName`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `Terminal`
--


-- --------------------------------------------------------

--
-- Table structure for table `Train`
--

CREATE TABLE IF NOT EXISTS `Train` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `capacity` int(11) NOT NULL,
  `trainNumber` int(11) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `Train`
--


-- --------------------------------------------------------

--
-- Table structure for table `TrainEvent`
--

CREATE TABLE IF NOT EXISTS `TrainEvent` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `trainEventNumber` int(11) NOT NULL,
  `eventTime` datetime NOT NULL,
  `terminalID` int(11) NOT NULL,
  `trainID` int(11) NOT NULL,
  `trainEventTypeID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `query4` (`eventTime`,`trainID`,`trainEventTypeID`),
  KEY `query5` (`eventTime`,`terminalID`,`trainEventTypeID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `TrainEvent`
--


-- --------------------------------------------------------

--
-- Table structure for table `TrainEventType`
--

CREATE TABLE IF NOT EXISTS `TrainEventType` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(30) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `TrainEventType`
--


-- --------------------------------------------------------

--
-- Table structure for table `TrainRoute`
--

CREATE TABLE IF NOT EXISTS `TrainRoute` (
  `trainID` int(11) NOT NULL,
  `routeID` int(11) NOT NULL,
  PRIMARY KEY (`trainID`,`routeID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `TrainRoute`
--


-- --------------------------------------------------------

--
-- Table structure for table `TransportOrder`
--

CREATE TABLE IF NOT EXISTS `TransportOrder` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `transportOrderNumber` int(11) NOT NULL,
  `terminalIDOrigin` int(11) NOT NULL,
  `terminalIDDestination` int(11) NOT NULL,
  `ITUID` int(11) NOT NULL,
  `RequestForWorkID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `ItuId` (`ITUID`) USING BTREE,
  KEY `query1` (`RequestForWorkID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 AUTO_INCREMENT=1 ;

--
-- Dumping data for table `TransportOrder`
--

