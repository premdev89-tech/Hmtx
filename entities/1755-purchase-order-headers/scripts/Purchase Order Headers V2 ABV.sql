WITH Combined_OpenPO AS (
SELECT 'ASP' AS [ComanyDef], [PurchaseOrderNo], [PurchaseOrderDate], [VendorNo], [OrderType], [OrderStatus] FROM [MAS_ASP].[dbo].[PO_PurchaseOrderHeader] WHERE [OrderStatus] <> 'X'
), 

Combined_Allowances AS (
SELECT h.[CompanyDef], h.[PurchaseOrderNo], h.[PurchaseOrderDate], o.[OrderID], o.[ARInvoiceNumber], o.[ActualShipDate], o.[RequestedArrivalDate], o.[RequestedShipDateFrom], 
       o.[EstimatedShipDate], SUM(a.[Percent]) AS [TotalAllowances]
FROM [HMTXTableau].[dbo].[PO_PurchaseOrderHistoryHeader] h
  INNER JOIN [Combined_OpenPO] op ON h.[CompanyDef] = op.[ComanyDef] AND h.[PurchaseOrderNo] = op.[PurchaseOrderNo] AND h.[PurchaseOrderDate] = op.[PurchaseOrderDate] AND h.[VendorNo] = op.[VendorNo]
  INNER JOIN [IHOPs].[dbo].[Order] o ON  h.[PurchaseOrderNo] = o.[ARInvoiceNumber]  
  INNER JOIN [IHOPs].[dbo].[OrderAllowanceAdjustment] a ON  o.[OrderID] = a.[OrderID] AND a.[IsApplied] = 1 AND a.[AmountAppliesTo] = 'V'
 WHERE op.[OrderStatus] <> 'X' AND h.[CompanyDef] IN ('ASP')
 GROUP BY h.[CompanyDef], h.[PurchaseOrderNo], h.[PurchaseOrderDate], o.[OrderID], o.[ARInvoiceNumber], o.[ActualShipDate], o.[RequestedArrivalDate], o.[RequestedShipDateFrom], o.[EstimatedShipDate]
)

SELECT DISTINCT h.[CompanyDef] AS [BU]
      ,'ABV' AS [Entity]
	  ,h.[VendorNo]
	  ,COALESCE(a.[OrderID], '') AS [OrderID]
	  ,COALESCE(a.[ARInvoiceNumber], '') AS [ARInvoiceNumber]
	  ,h.[PurchaseOrderNo] AS [PURCHASEORDERNUMBER]
      ,CAST(h.[PurchaseOrderDate] AS DATETIME) AS [ACCOUNTINGDATE]
	  ,'' AS [ACCOUNTINGDISTRIBUTIONTEMPLATENAME]
	  ,'No' AS [AREPRICESINCLUDINGSALESTAX]
	  ,COALESCE(STRING_AGG(NULLIF(CONCAT('Line: ', d.[LineKey], ' | Comment: ', d.[CommentText]), CONCAT('Line: ', d.[LineKey], ' | Comment: ', '')), ' | ') WITHIN GROUP (ORDER BY d.[PurchaseOrderNo]), '') AS [ATTENTIONINFORMATION]
	  ,'None' AS [BANKDOCUMENTTYPE]
	  ,'' AS [BUYERGROUPID]
	  ,CASE WHEN h.[TermsCode] IN ('02', '62', '91') THEN 'DISC002'
	        WHEN h.[TermsCode] IN ('61') THEN 'DISC003'
			ELSE ''
	   END AS [CASHDISCOUNTCODE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master
	  ,t.[DiscountRate] AS [CASHDISCOUNTPERCENTAGE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master
	  ,'' AS [CHARGEVENDORGROUPID]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [CONFIRMEDDELIVERYDATE]  --important
	  ,CAST(COALESCE(a.ActualShipDate, a.EstimatedShipDate, '1900-01-01 00:00:00') AS DATETIME) AS [CONFIRMEDSHIPDATE]  --important
	  ,'' AS [CONFIRMINGPURCHASEORDERCODE]
	  ,'' AS [CONFIRMINGPURCHASEORDERCODELANGUAGEID]
	  ,'' AS [CONTACTPERSONID] --LEAVE BLANK
	  ,'EUR' AS [CURRENCYCODE]
	  ,'' AS [DEFAULTLEDGERDIMENSIONDISPLAYVALUE] --LEAVE BLANK
	  ,'ABV' AS [DEFAULTRECEIVINGSITEID]
	  ,CASE WHEN h.[WarehouseCode] = '990' THEN 'DSW'	ELSE 'ABV' END AS [DEFAULTRECEIVINGWAREHOUSEID]
	  ,h.[ShipToCity] AS [DELIVERYADDRESSCITY]
      ,h.[ShipToCountryCode] AS [DELIVERYADDRESSCOUNTRYREGIONID]
	  ,h.[ShipToCountryCode] AS [DELIVERYADDRESSCOUNTRYREGIONISOCODE]
	  ,'' AS [DELIVERYADDRESSCOUNTYID]
	  ,h.[ShipToName] AS [DELIVERYADDRESSDESCRIPTION]
	  ,'' AS [DELIVERYADDRESSDISTRICTNAME]
	  ,'' AS [DELIVERYADDRESSDUNSNUMBER]
	  ,'' AS [DELIVERYADDRESSLATITUDE]
	  ,h.[ShipToCode] AS [DELIVERYADDRESSLOCATIONID] --keep for reference
	  ,'' AS [DELIVERYADDRESSLONGITUDE]
	  ,h.[ShipToName] AS [DELIVERYADDRESSNAME]  --keep for reference
	  ,'' AS [DELIVERYADDRESSPOSTBOX]
	  ,h.[ShipToState] AS [DELIVERYADDRESSSTATEID]
	  ,CONCAT(h.[ShipToAddress1], ' ', h.[ShipToAddress2], ' ', h.[ShipToAddress3]) AS [DELIVERYADDRESSSTREET]
	  ,'' AS [DELIVERYADDRESSSTREETNUMBER]
	  ,'' AS [DELIVERYADDRESSTIMEZONE]
	  ,h.[ShipToZipCode] AS [DELIVERYADDRESSZIPCODE] 
	  ,'' AS [DELIVERYBUILDINGCOMPLIMENT]
	  ,COALESCE(vm.[DEFAULTDELIVERYMODEID], '') AS [DELIVERYMODEID]
	  ,COALESCE(vm.[DEFAULTDELIVERYTERMSCODE], '') AS [DELIVERYTERMSID]
	  ,'Approved' AS [DOCUMENTAPPROVALSTATUS]
	  ,'' AS [EMAIL]
	  ,'IncludeNot' AS [EUSALESLISTCODE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [EXPECTEDCROSSDOCKINGDATE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [EXPECTEDSTOREAVAILABLESALESDATE]
	  ,CAST(COALESCE(a.RequestedArrivalDate, '1900-01-01 00:00:00') AS DATETIME) AS [EXPECTEDSTORERECEIPTDATE]
	  ,'' AS [FINTAGDISPLAYVALUE]
	  ,h.[RequiredExpireDate] AS [FIXEDDUEDATE]
	  ,'' AS [FORMATTEDDELIVERYADDRESS]
	  ,COALESCE(vm.[FORMATTEDPRIMARYADDRESS], '') AS [FORMATTEDINVOICEADDRESS]
	  ,'' AS [INTRASTATPORTID]
	  ,'' AS [INTRASTATSTATISTICSPROCEDURECODE]
	  ,'' AS [INTRASTATTRANSACTIONCODE]
	  ,'' AS [INTRASTATTRANSPORTMODECODE]
	  ,COALESCE(vm.ADDRESSCITY, '') AS [INVOICEADDRESSCITY]
	  ,COALESCE(vm.ADDRESSCOUNTRYREGIONID, '') AS [INVOICEADDRESSCOUNTRYREGIONID]
	  ,'' AS [INVOICEADDRESSCOUNTY]
	  ,COALESCE(vm.ADDRESSDISTRICTNAME, '') AS [INVOICEADDRESSSTATE]
	  ,COALESCE(vm.ADDRESSSTREET, '') AS [INVOICEADDRESSSTREET]
	  ,COALESCE(vm.ADDRESSSTREETNUMBER, '') AS [INVOICEADDRESSSTREETNUMBER]
	  ,COALESCE(vm.ADDRESSZIPCODE, '') AS [INVOICEADDRESSZIPCODE]
	  ,COALESCE(vm.[VENDORACCOUNTNUMBER], '') AS [INVOICEVENDORACCOUNTNUMBER] --LOOKUP IN EXCEL EXTRACT
	  ,'' AS [ISCHANGEMANAGEMENTACTIVE]
	  ,CASE WHEN h.[WarehouseCode] = 'DSW' THEN 'Yes' ELSE 'No' END AS [ISDELIVEREDDIRECTLY] --Drop Ship Orders 'YES' ELSE 'NO'
	  ,'No' AS [ISDELIVERYADDRESSORDERSPECIFIC]
	  ,'No' AS [ISDELIVERYADDRESSPRIVATE]
	  ,'No' AS [ISONETIMEVENDOR]
	  ,'en-us' AS [LANGUAGEID]
	  ,'' AS [LINEDISCOUNTVENDORGROUPCODE]
	  ,'' AS [MULTILINEDISCOUNTVENDORGROUPCODE]
	  ,'' AS [NUMBERSEQUENCEGROUPID]
	  ,COALESCE(EM.[Personnel number], '000313') AS [ORDERERPERSONNELNUMBER]  --PROVIDE NAMES FOR LOOKUP, default to Pascale Koning on NULL
	  --,CONCAT(h.[CompanyDef], '-', h.[VendorNo]) AS [OrderVendorSearch]
	  ,COALESCE(vm.[VENDORACCOUNTNUMBER], '') AS [ORDERVENDORACCOUNTNUMBER] --LOOKUP IN EXCEL EXTRACT
	  ,'No' AS [OVERRIDESALESTAX]
	  ,'' AS [PAYMENTSCHEDULENAME]
	  --,CONCAT(t.[TermsCode], ' - ', t.[TermsCodeDesc]) AS [PAYMENTTERMSNAME-Lookup]
	  ,CASE WHEN h.[TermsCode] IN ('00', '03') THEN '01'
	        WHEN h.[TermsCode] IN ('01') THEN '02'
			WHEN h.[TermsCode] IN ('07') THEN '07'
			WHEN h.[TermsCode] IN ('10') THEN '10'
			WHEN h.[TermsCode] IN ('14') THEN '14'
			WHEN h.[TermsCode] IN ('21') THEN '21'
			WHEN h.[TermsCode] IN ('02', '30') THEN '30'
			WHEN h.[TermsCode] IN ('45') THEN '45'
			WHEN h.[TermsCode] IN ('55', '60', '61', '62') THEN '60' 
			WHEN h.[TermsCode] IN ('90', '91') THEN '90' 
			WHEN h.[TermsCode] IN ('12') THEN '120'
			ELSE ''
	   END AS [PAYMENTTERMSNAME]
	  ,'' AS [PRICEVENDORGROUPCODE]
	  ,'' AS [PROJECTID]
	  ,CASE WHEN op.[OrderType] = 'S' THEN 'Purchase'
	        WHEN op.[OrderType] = 'D' THEN 'Drop Ship'
			WHEN op.[OrderType] = 'M' THEN 'Master'
			WHEN op.[OrderType] = 'R' THEN 'Repeating'
			WHEN op.[OrderType] = 'X' THEN 'Material Requisition'
	   END AS [PURCHASEORDERHEADERCREATIONMETHOD]   --leave data as reference for import team
	  ,h.[PurchaseName] AS [PURCHASEORDERNAME]
	  ,'' AS [PURCHASEORDERPOOLID] --  EDI / Dropship - ADO 752 Purchase Pools - not required
	  ,CASE WHEN op.[OrderStatus] = 'N' THEN 'New'
	        WHEN op.[OrderStatus] = 'O' THEN 'Open'
			WHEN op.[OrderStatus] = 'B' THEN 'Backordered'
			WHEN op.[OrderStatus] = 'C' THEN 'Change'
			WHEN op.[OrderStatus] = 'X' THEN 'Complete'
	   END AS [PURCHASEORDERSTATUS]
	  ,'' AS [PURCHASEREBATEVENDORGROUPID]
	  ,'' AS [REASONCODE]
	  --,h.[Comment] AS [REASONCOMMENT]
	  ,'' AS [REASONCOMMENT]
	  ,'' AS [REPLENISHMENTSERVICECATEGORYID]
	  ,'' AS [REPLENISHMENTWAREHOUSEID]
	  ,CAST(COALESCE(a.RequestedArrivalDate, h.RequiredExpireDate) AS DATETIME) AS [REQUESTEDDELIVERYDATE]  --leave data as reference
	  ,CAST(COALESCE(a.RequestedShipDateFrom, h.RequiredExpireDate, '1900-01-01 00:00:00') AS DATETIME) AS [REQUESTEDSHIPDATE] --leave data as reference
	  ,COALESCE(EM.[Personnel number], '000313') AS [REQUESTERPERSONNELNUMBER] --REQUIRED, map to PO creator, default to Pacale Koning 000313 on NULL
	  ,COALESCE(vm.SALESTAXGROUPCODE, '') AS [SALESTAXGROUPCODE]
	  ,'' AS [SHIPCALENDARID]
	  ,h.ShipVia AS [SHIPPINGCARRIERID]
	  ,'' AS [SHIPPINGCARRIERSERVICEGROUPID]
	  ,'' AS [SHIPPINGCARRIERSERVICEID]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSACKDATE]
	  ,'' AS [SPSACKTYPE]
	  ,'' AS [SPSHEADERNOTE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSSCHEDDLVDATE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSSCHEDSHIPDATE]
	  ,'' AS [TAXEXEMPTNUMBER]
      ,COALESCE(a.[TotalAllowances] + t.[DiscountRate], 0) AS [TOTALDISCOUNTPERCENTAGE]
	  ,'' AS [TOTALDISCOUNTVENDORGROUPCODE]
	  ,COALESCE(cm.[CUSTOMERACCOUNT], CONCAT(h.[ARDivisionNo], h.[CustomerNo]), '') AS [TRADEENDCUSTOMERACCOUNT]
	  ,'' AS [TRANSPORTATIONDOCUMENTLINEID]
	  ,'' AS [TRANSPORTATIONMODEID]
	  ,'' AS [TRANSPORTATIONROUTEPLANID]
	  ,'' AS [TRANSPORTATIONTEMPLATEID]
	  ,'' AS [URL]
	  ,h.[SalesOrderNo] AS [VENDORORDERREFERENCE]
	  /*,CASE WHEN v.[Sort] = 'ACHACCTG' THEN 'ACH'
	        WHEN v.[Sort] = 'ACH' THEN 'ACH'
			WHEN v.[Sort] = '' THEN 'ACH'
			WHEN v.[Sort] = 'WIRE' THEN 'Wire'
			WHEN v.[Sort] = 'IHOPS' THEN 'Portal'
			WHEN v.[Sort] = 'AUTO' THEN 'Autodraft'
			WHEN v.[Sort] = 'CHECK' THEN 'Check'
	   END AS [VENDORPAYMENTMETHODNAME] --EXCEL EXPORT LOOKUP*/
	  ,COALESCE(VM.DEFAULTVENDORPAYMENTMETHODNAME, '') AS [VENDORPAYMENTMETHODNAME]
	  ,'' AS [VENDORPAYMENTMETHODSPECIFICATIONNAME]  --EXCEL EXPORT LOOKUP
	  ,'GEN' AS [VENDORPOSTINGPROFILEID]
	  ,'None' AS [VENDORTRANSACTIONSETTLEMENTTYPE]

  FROM [HMTXTableau].[dbo].[PO_PurchaseOrderHistoryHeader] h
  
  INNER JOIN [Combined_OpenPO] op 
      ON h.[CompanyDef] = op.[ComanyDef] AND h.[PurchaseOrderNo] = op.[PurchaseOrderNo] AND h.[PurchaseOrderDate] = op.[PurchaseOrderDate] AND h.[VendorNo] = op.[VendorNo]
  
  LEFT JOIN [HMTXTableau].[dbo].[PO_PurchaseOrderHistoryDetail] d 
      ON  h.[CompanyDef] = d.[CompanyDef] 
	  AND h.[PurchaseOrderNo] = d.[PurchaseOrderNo]
  
  LEFT JOIN [HMTXTableau].[dbo].[AP_TermsCode] t 
      ON  h.[CompanyDef] = t.[CompanyDef] 
	  AND h.[TermsCode] = t.[TermsCode]
  
  LEFT JOIN [HMTXTableau].[dbo].[AP_Vendor] v 
      ON  h.[CompanyDef] = v.[CompanyDef] 
	  AND h.[APDivisionNo] = v.[APDivisionNo] 
	  AND h.[VendorNo] = v.[VendorNo]

  LEFT JOIN [Combined_Allowances] a 
	  ON  h.[CompanyDef] = a.[CompanyDef] 
	  AND h.[PurchaseOrderNo] = a.[PurchaseOrderNo] 
	  AND h.[PurchaseOrderDate] = a.[PurchaseOrderDate]
  
  LEFT JOIN [HMTXReportsDev].[dbo].[VendorMap] vm 
      ON  CONCAT(h.[CompanyDef], '-', h.[VendorNo]) = vm.[SageVendor]
  
  LEFT JOIN [HMTXReportsDev].[dbo].[CustomerMap] cm 
      ON  CONCAT(h.[ARDivisionNo], h.[CustomerNo]) = cm.[Sage CustomerNo] 
	  OR  h.[CustomerNo] = cm.[Sage CustomerNo]
   
  LEFT JOIN [HMTXReportsDev].[dbo].[SY_User] u 
      ON h.[UserCreatedKey] = u.[UserKey]

  LEFT JOIN [HMTXReportsDev].[dbo].[EmployeeMap] EM
	  ON  h.UserCreatedKey = EM.SageUserKey

  LEFT OUTER JOIN [HMTXTableau].[dbo].[ForeignExchangeRate] FXR 
      ON  FXR.FiscalMonth = MONTH(h.PurchaseOrderDate) 
	  AND FXR.FiscalYear = YEAR(h.PurchaseOrderDate) 
	  AND FXR.FromCurrencyCode = CASE WHEN h.CompanyDef = 'ASP' THEN 'EUR' WHEN h.CompanyDef = 'HSB' THEN 'CAD' END 
  
  WHERE op.[OrderStatus] <> 'X'
    AND h.[CompanyDef] IN ('ASP')
	
  GROUP BY h.CompanyDef, a.OrderID, a.ARInvoiceNumber, h.PurchaseOrderNo, h.PurchaseOrderDate, h.CompletionDate, a.ActualShipDate, h.ConfirmTo, h.WarehouseCode, h.ShipToCity, 
           h.ShipToCountryCode, h.ShipToName, h.ShipToState, h.ShipToZipCode, t.TermsCode, h.RequiredExpireDate, vm.ADDRESSCITY, vm.ADDRESSCOUNTRYREGIONID, vm.ADDRESSDISTRICTNAME, 
		   vm.ADDRESSZIPCODE, vm.VENDORACCOUNTNUMBER, h.VendorNo, v.VendorName, h.RequisitorName, h.TermsCode, h.OrderType, h.PurchaseName, op.OrderType, op.OrderStatus, h.Comment, 
		   a.RequestedArrivalDate, a.RequestedShipDateFrom, h.ShipVia, h.ARDivisionNo, cm.CUSTOMERACCOUNT, h.CustomerNo, h.SalesOrderNo, a.OrderID, h.ShipToCode, t.TermsCodeDesc, 
		   h.ShipToAddress1, h.ShipToAddress2, h.ShipToAddress3, vm.ADDRESSSTREET, vm.ADDRESSSTREETNUMBER, t.DaysDiscountAllowed, EM.[Personnel number], t.DaysBeforeDue, t.DiscountRate, 
		   t.MinimumDaysAllowedDisc, a.EstimatedShipDate, vm.DEFAULTDELIVERYMODEID, vm.DEFAULTDELIVERYTERMSCODE, vm.DEFAULTVENDORPAYMENTMETHODNAME, vm.FORMATTEDPRIMARYADDRESS, 
		   vm.SALESTAXGROUPCODE, a.TotalAllowances
		   --u.[FirstName], u.[LastName]
  
ORDER BY [BU] ASC, [ACCOUNTINGDATE] ASC, [PURCHASEORDERNUMBER] ASC
