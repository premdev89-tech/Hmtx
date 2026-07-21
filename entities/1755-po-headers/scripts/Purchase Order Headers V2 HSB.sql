WITH Combined_OpenPO AS (
SELECT 'HSB' AS [ComanyDef], [PurchaseOrderNo], [PurchaseOrderDate], [VendorNo], [OrderType], [OrderStatus] FROM [MAS_HSB].[dbo].[PO_PurchaseOrderHeader] WHERE [OrderStatus] <> 'X'
)

SELECT DISTINCT h.[CompanyDef] AS [BU]
      ,'HSB' AS [Entity]
	  ,h.[VendorNo]
	  ,COALESCE(o.[OrderID], '') AS [OrderID]
	  ,COALESCE(o.[ARInvoiceNumber], '') AS [ARInvoiceNumber]
	  ,h.[PurchaseOrderNo] AS [PURCHASEORDERNUMBER]
      ,CAST(h.[PurchaseOrderDate] AS DATETIME) AS [ACCOUNTINGDATE] -- PO CreateDate
	  ,'' AS [ACCOUNTINGDISTRIBUTIONTEMPLATENAME]
	  ,'No' AS [AREPRICESINCLUDINGSALESTAX]
	  ,CONCAT(h.[Comment], ' ', COALESCE(STRING_AGG(NULLIF(CONCAT(d.[LineKey], ': ', d.[CommentText]), CONCAT(d.[LineKey], ': ', '')), ' | ') WITHIN GROUP (ORDER BY d.[PurchaseOrderNo]), '')) AS [ATTENTIONINFORMATION]
	  ,'None' AS [BANKDOCUMENTTYPE]
	  ,'' AS [BUYERGROUPID]
	  ,'' AS [CASHDISCOUNTCODE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master
	  ,0 AS [CASHDISCOUNTPERCENTAGE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master
	  ,'' AS [CHARGEVENDORGROUPID]
	  ,CAST(COALESCE(NULLIF(h.[CompletionDate], '1753-01-01 00:00:00.000'), '1900-01-01 00:00:00') AS DATETIME) AS [CONFIRMEDDELIVERYDATE]  --important
	  ,CAST(COALESCE(o.[ACTUALSHIPDATE], '1900-01-01 00:00:00') AS DATETIME) AS [CONFIRMEDSHIPDATE]  --important
	  ,'' AS [CONFIRMINGPURCHASEORDERCODE]
	  ,'' AS [CONFIRMINGPURCHASEORDERCODELANGUAGEID]
	  ,'' AS [CONTACTPERSONID] --leave blank
	  ,'CAD' AS [CURRENCYCODE]
	  ,'' AS [DEFAULTLEDGERDIMENSIONDISPLAYVALUE] --leave blank
	  ,'' AS [DEFAULTRECEIVINGSITEID]
	  ,'' AS [DEFAULTRECEIVINGWAREHOUSEID]
	  ,h.[ShipToCity] AS [DELIVERYADDRESSCITY]
      ,h.[ShipToCountryCode] AS [DELIVERYADDRESSCOUNTRYREGIONID]
	  ,h.[ShipToCountryCode] AS [DELIVERYADDRESSCOUNTRYREGIONISOCODE]
	  ,'' AS [DELIVERYADDRESSCOUNTYID]
	  ,'' AS [DELIVERYADDRESSDESCRIPTION]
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
	  ,CASE WHEN h.[ShipToCountryCode] IN ('USA', 'US') THEN LEFT(h.[ShipToZipCode], 5) ELSE h.[ShipToZipCode] END AS [DELIVERYADDRESSZIPCODE] 
	  ,'' AS [DELIVERYBUILDINGCOMPLIMENT]
	  ,COALESCE(vm.[DEFAULTDELIVERYMODEID], '') AS [DELIVERYMODEID] --CROSS REF VENDOR MASTER
	  ,COALESCE(vm.[DEFAULTDELIVERYTERMSCODE], '') AS [DELIVERYTERMSID] --CROSS REF VENDOR MASTER
	  ,'Approved' AS [DOCUMENTAPPROVALSTATUS]
	  ,'' AS [EMAIL] --CROSS REF VENDOR MASTER
	  ,'IncludeNot' AS [EUSALESLISTCODE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [EXPECTEDCROSSDOCKINGDATE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [EXPECTEDSTOREAVAILABLESALESDATE]
	  ,CAST(COALESCE(o.[RequestedArrivalDate], '1900-01-01 00:00:00') AS DATETIME) AS [EXPECTEDSTORERECEIPTDATE]
	  ,'' AS [FINTAGDISPLAYVALUE]
	  ,h.[RequiredExpireDate] AS [FIXEDDUEDATE] --IF SAME AS ORDERDATE SHOULD NOT CAUSE ISSUE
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
	  ,COALESCE(vm.VENDORACCOUNTNUMBER, '') AS [INVOICEVENDORACCOUNTNUMBER] --LOOKUP IN EXCEL EXTRACT
	  ,'' AS [ISCHANGEMANAGEMENTACTIVE]
	  ,CASE WHEN h.[WarehouseCode] = 'DSW' THEN 'Yes' ELSE 'No' END AS [ISDELIVEREDDIRECTLY] --Drop Ship Orders 'YES' ELSE 'NO'
	  ,'No' AS [ISDELIVERYADDRESSORDERSPECIFIC]
	  ,'No' AS [ISDELIVERYADDRESSPRIVATE]
	  ,'No' AS [ISONETIMEVENDOR]
	  ,'en-us' AS [LANGUAGEID]
	  ,'' AS [LINEDISCOUNTVENDORGROUPCODE]
	  ,'' AS [MULTILINEDISCOUNTVENDORGROUPCODE]
	  ,'' AS [NUMBERSEQUENCEGROUPID]
	  ,COALESCE(EM.[Personnel number], '000271') AS [ORDERERPERSONNELNUMBER]  --NULL defaults to Tammy Abernathy
	  ,CONCAT(h.[CompanyDef], '-', h.[VendorNo]) AS [OrderVendorSearch]
	  ,COALESCE(vm.[VENDORACCOUNTNUMBER], '') AS [ORDERVENDORACCOUNTNUMBER] --LOOKUP IN EXCEL EXTRACT 
	  ,'No' AS [OVERRIDESALESTAX]
	  ,'' AS [PAYMENTSCHEDULENAME]
	  ,CONCAT(t.[TermsCode], ' - ', t.[TermsCodeDesc]) AS [PAYMENTTERMSNAME-Lookup]
	  ,CASE WHEN h.[TermsCode] IN ('00', '01') THEN '01'  --DON'T ASSUME AND CHANGE, GET MAPPED TERMS FROM SAGE TO D365 FOR DISSIMILAR VALUES
			WHEN h.[TermsCode] IN ('30', '31') THEN '30'
			WHEN h.[TermsCode] = '60' THEN '60'
			ELSE h.[TermsCode] 
	   END  AS [PAYMENTTERMSNAME]  --MUST BE MAPPED TO NET DAYS NOT DISCOUNT DAYS, NOT ALWAYS DEFAULT PAYMENT TERMS FROM VENDOR MASTER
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
	  ,CASE WHEN op.[OrderStatus] = 'N' THEN 'Open'
	        WHEN op.[OrderStatus] = 'O' THEN 'Open'
			WHEN op.[OrderStatus] = 'B' THEN 'Open'
			WHEN op.[OrderStatus] = 'C' THEN 'Change'
			WHEN op.[OrderStatus] = 'X' THEN 'Complete'
	   END AS [PURCHASEORDERSTATUS] --ALL VALUES SHOULD BE 'OPEN' ON OPEN PO HEADERS
	  ,'' AS [PURCHASEREBATEVENDORGROUPID]
	  ,'' AS [REASONCODE] --leave blank
	  ,'' AS [REASONCOMMENT] --move to [Notes] column, leave blank
	  ,'' AS [REPLENISHMENTSERVICECATEGORYID]
	  ,'' AS [REPLENISHMENTWAREHOUSEID]
	  ,CAST(COALESCE(o.[RequestedArrivalDate], h.[RequiredExpireDate]) AS DATETIME) AS [REQUESTEDDELIVERYDATE]  --leave data as reference
	  ,CAST(COALESCE(o.[RequestedShipDateFrom], h.[RequiredExpireDate], '1900-01-01 00:00:00') AS DATETIME) AS [REQUESTEDSHIPDATE] --leave data as reference
	  ,COALESCE(EM.[Personnel number], '000271') AS [REQUESTERPERSONNELNUMBER] --REQUIRED, map to PO creator. NULL defaults to Tammy Abernathy
	  ,COALESCE(vm.SALESTAXGROUPCODE, '') AS [SALESTAXGROUPCODE]
	  ,'' AS [SHIPCALENDARID]
	  ,h.[ShipVia] AS [SHIPPINGCARRIERID] --Assigned after confirmation, blank is ok
	  ,'' AS [SHIPPINGCARRIERSERVICEGROUPID]
	  ,'' AS [SHIPPINGCARRIERSERVICEID]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSACKDATE]  --Blank is ok
	  ,'' AS [SPSACKTYPE] --Blank is ok
	  ,'' AS [SPSHEADERNOTE] --Blank is ok
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSSCHEDDLVDATE] --Blank is ok
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSSCHEDSHIPDATE] --Blank is ok
	  ,'' AS [TAXEXEMPTNUMBER]
      ,'' AS [TOTALDISCOUNTPERCENTAGE] --system generated
	  ,'' AS [TOTALDISCOUNTVENDORGROUPCODE]
	  ,COALESCE(cm.[CUSTOMERACCOUNT], '') AS [TRADEENDCUSTOMERACCOUNT]
	  ,'' AS [TRANSPORTATIONDOCUMENTLINEID]
	  ,'' AS [TRANSPORTATIONMODEID]
	  ,'' AS [TRANSPORTATIONROUTEPLANID]
	  ,'' AS [TRANSPORTATIONTEMPLATEID]
	  ,'' AS [URL]
	  ,h.[SalesOrderNo] AS [VENDORORDERREFERENCE]
	  ,COALESCE(vm.DEFAULTVENDORPAYMENTMETHODNAME, '') AS [VENDORPAYMENTMETHODNAME] --from Vendor Master
	  ,'' AS [VENDORPAYMENTMETHODSPECIFICATIONNAME]  --EXCEL EXPORT LOOKUP
	  ,'GEN' AS [VENDORPOSTINGPROFILEID]
	  ,'None' AS [VENDORTRANSACTIONSETTLEMENTTYPE]

  FROM [HMTXTableau].[dbo].[PO_PurchaseOrderHistoryHeader] h
  
  INNER JOIN [Combined_OpenPO] op 
      ON  h.[CompanyDef] = op.[ComanyDef] 
	  AND h.[PurchaseOrderNo] = op.[PurchaseOrderNo] 
	  AND h.[PurchaseOrderDate] = op.[PurchaseOrderDate] 
	  AND h.[VendorNo] = op.[VendorNo]
  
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
  
  LEFT JOIN [IHOPs].[dbo].[Order] o 
      ON h.[PurchaseOrderNo] = o.[ARInvoiceNumber]
  
  LEFT JOIN [IHOPs].[dbo].[OrderAllowanceAdjustment] a 
      ON  o.[OrderID] = a.[OrderID] 
	  AND a.[IsApplied] = 1 
	  AND a.[AmountAppliesTo] = 'V'
  
  LEFT JOIN [HMTXReportsDev].[dbo].[VendorMap] vm 
      ON  CONCAT(h.[CompanyDef], '-', h.[VendorNo]) = vm.[SageVendor]
  
  LEFT JOIN [HMTXReportsDev].[dbo].[CustomerMap] cm 
	  ON  CONCAT(h.[ARDivisionNo], h.[CustomerNo]) = cm.[Sage CustomerNo] 
	  OR  h.[CustomerNo] = cm.[Sage CustomerNo]
  
--  LEFT JOIN [HMTXReportsDev].[dbo].[SY_User] u 
--      ON  h.[UserCreatedKey] = u.[UserKey]
  
  LEFT JOIN [HMTXReportsDev].[dbo].[EmployeeMap] EM
	  ON  h.UserCreatedKey = EM.SageUserKey

  LEFT OUTER JOIN [HMTXTableau].[dbo].[ForeignExchangeRate] FXR 
      ON  FXR.FiscalMonth = MONTH(h.PurchaseOrderDate) 
	  AND FXR.FiscalYear = YEAR(h.PurchaseOrderDate) 
	  AND FXR.FromCurrencyCode = CASE WHEN h.CompanyDef = 'ASP' THEN 'EUR' WHEN h.CompanyDef = 'HSB' THEN 'CAD' END 
  
  WHERE op.[OrderStatus] <> 'X'
    AND h.[CompanyDef] IN ('HSB') --HMT
	
  GROUP BY h.CompanyDef, o.OrderID, o.ARInvoiceNumber, h.PurchaseOrderNo, h.PurchaseOrderDate, h.CompletionDate, o.ActualShipDate, h.ConfirmTo, h.WarehouseCode, h.ShipToCity, 
           h.ShipToCountryCode, h.ShipToName, h.ShipToState, h.ShipToZipCode, t.TermsCode, h.RequiredExpireDate, vm.VENDORACCOUNTNUMBER, h.VendorNo, v.VendorName, h.RequisitorName, 
		   h.TermsCode, h.OrderType, h.PurchaseName, h.OrderStatus, op.OrderType, op.OrderStatus, h.Comment, o.RequestedArrivalDate, o.RequestedShipDateFrom, h.ShipVia, h.UseTax,  
		   h.SalesOrderNo, h.ShipToCode, t.TermsCodeDesc, h.ShipToAddress1, h.ShipToAddress2, h.ShipToAddress3, t.DaysDiscountAllowed, t.DaysBeforeDue, t.DiscountRate, vm.ADDRESSCITY,
		   vm.DEFAULTDELIVERYMODEID, vm.DEFAULTDELIVERYTERMSCODE, cm.CUSTOMERACCOUNT, vm.ADDRESSCOUNTRYREGIONID, vm.ADDRESSDISTRICTNAME, vm.ADDRESSSTREET, vm.ADDRESSZIPCODE, 
		   vm.ADDRESSSTREETNUMBER, EM.[Personnel number], vm.DEFAULTVENDORPAYMENTMETHODNAME, vm.SALESTAXGROUPCODE, vm.FORMATTEDPRIMARYADDRESS

  
ORDER BY [BU] ASC, [ACCOUNTINGDATE] ASC, [PURCHASEORDERNUMBER] ASC
