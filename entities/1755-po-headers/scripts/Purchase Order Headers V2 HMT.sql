WITH Combined_OpenPO AS (
SELECT 'D2C' AS [ComanyDef], [PurchaseOrderNo], [PurchaseOrderDate], [VendorNo], [OrderType], [OrderStatus] FROM [MAS_D2C].[dbo].[PO_PurchaseOrderHeader] WHERE [OrderStatus] <> 'X'
UNION ALL
SELECT 'HNE' AS [ComanyDef], [PurchaseOrderNo], [PurchaseOrderDate], [VendorNo], [OrderType], [OrderStatus] FROM [MAS_HNE].[dbo].[PO_PurchaseOrderHeader] WHERE [OrderStatus] <> 'X'
UNION ALL
SELECT 'MET' AS [ComanyDef], [PurchaseOrderNo], [PurchaseOrderDate], [VendorNo], [OrderType], [OrderStatus] FROM [MAS_MET].[dbo].[PO_PurchaseOrderHeader] WHERE [OrderStatus] <> 'X'
UNION ALL
SELECT 'TEK' AS [ComanyDef], [PurchaseOrderNo], [PurchaseOrderDate], [VendorNo], [OrderType], [OrderStatus] FROM [MAS_TEK].[dbo].[PO_PurchaseOrderHeader] WHERE [OrderStatus] <> 'X'
)

SELECT DISTINCT h.[CompanyDef] AS [BU]
      ,'HMT' AS [Entity]
	  ,h.[VendorNo]
	  ,COALESCE(o.[OrderID], '') AS [OrderID]
	  ,COALESCE(o.[ARInvoiceNumber], '') AS [ARInvoiceNumber]
	  ,h.[PurchaseOrderNo] AS [PURCHASEORDERNUMBER]
      ,CAST(h.[PurchaseOrderDate] AS DATETIME) AS [ACCOUNTINGDATE] -- PO CreateDate
	  ,'' AS [ACCOUNTINGDISTRIBUTIONTEMPLATENAME]
	  ,'No' AS [AREPRICESINCLUDINGSALESTAX]
	  ,CONCAT(NULLIF(CONCAT('Header Comment: ', h.[Comment]), 'Header Comment: '), COALESCE(STRING_AGG(NULLIF(CONCAT(' | Line#: ', d.[LineKey], ' | Comment: ', d.[CommentText]), CONCAT(' | Line#: ', d.[LineKey], ' | Comment: ')), ' | ') WITHIN GROUP (ORDER BY d.[PurchaseOrderNo]), '')) AS [ATTENTIONINFORMATION]
	  ,'None' AS [BANKDOCUMENTTYPE]
	  ,'' AS [BUYERGROUPID]
	  ,CASE WHEN h.[TermsCode] IN ('09', '92') THEN 'DISC001'
	        WHEN h.[TermsCode] IN ('02', '03') THEN 'DISC002'
			WHEN h.[TermsCode] IN ('33') THEN 'DISC005'
			ELSE ''
	   END AS [CASHDISCOUNTCODE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master
	  ,t.[DiscountRate] AS [CASHDISCOUNTPERCENTAGE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master
	  ,'' AS [CHARGEVENDORGROUPID]
	  ,CAST(COALESCE(h.[CompletionDate], '1900-01-01 00:00:00') AS DATETIME) AS [CONFIRMEDDELIVERYDATE]  --important
	  ,CAST(COALESCE(o.[ACTUALSHIPDATE], '1900-01-01 00:00:00') AS DATETIME) AS [CONFIRMEDSHIPDATE]  --important
	  ,'' AS [CONFIRMINGPURCHASEORDERCODE]
	  ,'' AS [CONFIRMINGPURCHASEORDERCODELANGUAGEID]
	  ,'' AS [CONTACTPERSONID] --leave blank
	  ,'USD' AS [CURRENCYCODE]
	  ,'' AS [DEFAULTLEDGERDIMENSIONDISPLAYVALUE] --leave blank
	  ,CASE WHEN h.[CompanyDef] ='D2C' THEN CASE
				WHEN h.[WarehouseCode] IN ('TMP') THEN 'CGA'
				WHEN h.[WarehouseCode] = 'DSW' THEN 'DSO'
				ELSE h.[WarehouseCode] END
			ELSE CASE
					WHEN h.[WarehouseCode] IN ('000', 'AIM', 'MIL') THEN 'CGA'
					WHEN h.[WarehouseCode] IN ('RET', 'TMP', 'GAR') THEN 'SAV'
					WHEN h.[WarehouseCode] IN ('BEL', 'TRI', 'DSW') THEN 'DSO'
					ELSE h.[WarehouseCode] END
       END AS [DEFAULTRECEIVINGSITEID]
	  ,CASE WHEN h.[CompanyDef] = 'D2C' THEN CASE
				WHEN h.[WarehouseCode] = 'TMP' THEN 'CGA'
				ELSE h.[WarehouseCode] END
			ELSE CASE
				WHEN h.[WarehouseCode] IN ('TMP', 'RET', 'GAR') THEN 'SAV'
				WHEN h.[WarehouseCode] IN ('000', 'AIM', 'MIL') THEN 'CGA'
				WHEN h.[WarehouseCode] IN ('BEL', 'TRI') THEN 'DSW'
				ELSE h.[WarehouseCode] END
       END AS [DEFAULTRECEIVINGWAREHOUSEID]
	  ,h.[ShipToCity] AS [DELIVERYADDRESSCITY]
      ,h.[ShipToCountryCode] AS [DELIVERYADDRESSCOUNTRYREGIONID]
	  ,h.[ShipToCountryCode] AS [DELIVERYADDRESSCOUNTRYREGIONISOCODE]
	  ,'' AS [DELIVERYADDRESSCOUNTYID]
	  ,'' AS [DELIVERYADDRESSDESCRIPTION]
	  ,h.[ShipToState] AS [DELIVERYADDRESSDISTRICTNAME]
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
	  ,COALESCE(vm.DEFAULTDELIVERYMODEID, '') AS [DELIVERYMODEID] --CROSS REF VENDOR MASTER
	  ,COALESCE(vm.DEFAULTDELIVERYTERMSCODE, '') AS [DELIVERYTERMSID] --CROSS REF VENDOR MASTER
	  ,'Approved' AS [DOCUMENTAPPROVALSTATUS]
	  ,'' AS [EMAIL] --CROSS REF VENDOR MASTER
	  ,'IncludeNot' AS [EUSALESLISTCODE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [EXPECTEDCROSSDOCKINGDATE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [EXPECTEDSTOREAVAILABLESALESDATE]
	  ,CAST(COALESCE(o.RequestedArrivalDate, '1900-01-01 00:00:00') AS DATETIME) AS [EXPECTEDSTORERECEIPTDATE]
	  ,'' AS [FINTAGDISPLAYVALUE]
	  ,CAST(h.RequiredExpireDate AS DATETIME) AS [FIXEDDUEDATE] --IF SAME AS ORDERDATE SHOULD NOT CAUSE ISSUE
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
	  ,COALESCE(EM.[Personnel number], '000274') AS [ORDERERPERSONNELNUMBER]  --Default to Lukasz Serafin when NULL,  MAYBE '000515' multiple employee records for Luke.
	  --,CONCAT(h.[CompanyDef], '-', h.[VendorNo]) AS [OrderVendorSearch]
	  ,COALESCE(vm.[VENDORACCOUNTNUMBER], '') AS [ORDERVENDORACCOUNTNUMBER] --LOOKUP IN EXCEL EXTRACT
	  ,'No' AS [OVERRIDESALESTAX]
	  ,'' AS [PAYMENTSCHEDULENAME]
	  --,CONCAT(t.[TermsCode], ' - ', t.[TermsCodeDesc]) AS [PAYMENTTERMSNAME-Lookup]
	  ,CASE WHEN h.CompanyDef = 'D2C' THEN CASE WHEN h.TermsCode IN ('00', '01', '20') THEN '01'
	                                              WHEN h.TermsCode IN ('99') THEN '02'
												  WHEN h.TermsCode IN ('07') THEN '07'
												  WHEN h.TermsCode IN ('10') THEN '10'
												  WHEN h.TermsCode IN ('15') THEN '15'
												  WHEN h.TermsCode IN ('30') THEN '30'
												  WHEN h.TermsCode IN ('60') THEN '60' END
			WHEN h.CompanyDef = 'HNE' THEN CASE WHEN h.TermsCode IN ('01') THEN '01'
	                                              WHEN h.TermsCode IN ('99') THEN '02'
												  WHEN h.TermsCode IN ('07', '09') THEN '07'
												  WHEN h.TermsCode IN ('10') THEN '10'
												  WHEN h.TermsCode IN ('15') THEN '15'
												  WHEN h.TermsCode IN ('20') THEN '21'
												  WHEN h.TermsCode IN ('00', '30', '33') THEN '30'
												  WHEN h.TermsCode IN ('60') THEN '60' 
												  WHEN h.TermsCode IN ('90') THEN '90' END
			WHEN h.CompanyDef = 'MET' THEN CASE WHEN h.TermsCode IN ('00', '01', '04') THEN '01'
	                                              WHEN h.TermsCode IN ('37', '98', '99') THEN '02'
												  WHEN h.TermsCode IN ('07', '92') THEN '07'
												  WHEN h.TermsCode IN ('02', '10') THEN '10'
												  WHEN h.TermsCode IN ('15') THEN '15'
												  WHEN h.TermsCode IN ('20') THEN '21'
												  WHEN h.TermsCode IN ('30', '31') THEN '30'
												  WHEN h.TermsCode IN ('45') THEN '45' 
												  WHEN h.TermsCode IN ('03', '60', '61') THEN '60' 
												  WHEN h.TermsCode IN ('90') THEN '90' END
			WHEN h.CompanyDef = 'TEK' THEN CASE WHEN h.TermsCode IN ('00', '98') THEN '01'
	                                              WHEN h.TermsCode IN ('07', '92') THEN '07'
												  WHEN h.TermsCode IN ('10') THEN '10'
												  WHEN h.TermsCode IN ('15') THEN '15'
												  WHEN h.TermsCode IN ('20') THEN '21'
												  WHEN h.TermsCode IN ('30') THEN '30'
												  WHEN h.TermsCode IN ('45') THEN '45' 
												  WHEN h.TermsCode IN ('60', '61', '99') THEN '60' 
												  WHEN h.TermsCode IN ('90') THEN '90' END
	        ELSE ''
	   END AS [PAYMENTTERMSNAME]
	  ,'' AS [PRICEVENDORGROUPCODE]
	  ,'' AS [PROJECTID]
	  ,CASE WHEN op.OrderType = 'S' THEN 'Purchase'
	        WHEN op.OrderType = 'D' THEN 'Drop Ship'
			WHEN op.OrderType = 'M' THEN 'Master'
			WHEN op.OrderType = 'R' THEN 'Repeating'
			WHEN op.OrderType = 'X' THEN 'Material Requisition'
	   END AS [PURCHASEORDERHEADERCREATIONMETHOD]   --leave data as reference for import team
	  ,h.PurchaseName AS [PURCHASEORDERNAME]
	  ,'' AS [PURCHASEORDERPOOLID] --  EDI / Dropship - ADO 752 Purchase Pools - not required
	  ,CASE WHEN op.OrderStatus = 'N' THEN 'Open'
	        WHEN op.OrderStatus = 'O' THEN 'Open'
			WHEN op.OrderStatus = 'B' THEN 'Open'
			WHEN op.OrderStatus = 'C' THEN 'Change'
			WHEN op.OrderStatus = 'X' THEN 'Complete'
	   END AS [PURCHASEORDERSTATUS] --ALL VALUES SHOULD BE 'OPEN' ON OPEN PO HEADERS
	  ,'' AS [PURCHASEREBATEVENDORGROUPID]
	  ,'' AS [REASONCODE] --leave blank
	  ,'' AS [REASONCOMMENT] --move to [Notes] column, leave blank
	  ,'' AS [REPLENISHMENTSERVICECATEGORYID]
	  ,'' AS [REPLENISHMENTWAREHOUSEID]
	  ,CAST(COALESCE(o.RequestedArrivalDate, h.RequiredExpireDate) AS DATETIME) AS [REQUESTEDDELIVERYDATE]  --leave data as reference
	  ,CAST(COALESCE(o.RequestedShipDateFrom, h.RequiredExpireDate, '1900-01-01 00:00:00') AS DATETIME) AS [REQUESTEDSHIPDATE] --leave data as reference
	  ,COALESCE(EM.[Personnel number], '000274') AS [REQUESTERPERSONNELNUMBER] --Default to Lukasz Serafin when NULL,  MAYBE '000515' multiple employee records for Luke.
	  ,COALESCE(vm.SALESTAXGROUPCODE, '') AS [SALESTAXGROUPCODE]
	  ,'' AS [SHIPCALENDARID]
	  ,h.ShipVia AS [SHIPPINGCARRIERID] --Assigned after confirmation, blank is ok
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
	  ,h.SalesOrderNo AS [VENDORORDERREFERENCE]
	  ,COALESCE(vm.DEFAULTVENDORPAYMENTMETHODNAME, '') AS [VENDORPAYMENTMETHODNAME] --from Vendor Master
	  ,'' AS [VENDORPAYMENTMETHODSPECIFICATIONNAME]  --EXCEL EXPORT LOOKUP
	  ,'GEN' AS [VENDORPOSTINGPROFILEID]
	  ,'None' AS [VENDORTRANSACTIONSETTLEMENTTYPE]

  FROM [HMTXTableau].[dbo].[PO_PurchaseOrderHistoryHeader] h
  
  INNER JOIN [Combined_OpenPO] op 
	  ON  h.CompanyDef = op.ComanyDef 
	  AND h.PurchaseOrderNo = op.PurchaseOrderNo 
	  AND h.PurchaseOrderDate = op.PurchaseOrderDate 
	  AND h.VendorNo = op.VendorNo
  
  LEFT JOIN [HMTXTableau].[dbo].[PO_PurchaseOrderHistoryDetail] d 
	  ON  h.CompanyDef = d.CompanyDef
	  AND h.PurchaseOrderNo = d.PurchaseOrderNo
  
  LEFT JOIN [HMTXTableau].[dbo].[AP_TermsCode] t 
	  ON  h.CompanyDef = t.CompanyDef 
	  AND h.TermsCode = t.TermsCode
  
  LEFT JOIN [HMTXTableau].[dbo].[AP_Vendor] v 
	  ON  h.CompanyDef = v.CompanyDef 
	  AND h.APDivisionNo = v.APDivisionNo 
	  AND h.VendorNo = v.VendorNo
  
  LEFT JOIN [IHOPs].[dbo].[Order] o 
	  ON  h.PurchaseOrderNo = o.ARInvoiceNumber
  
  LEFT JOIN [IHOPs].[dbo].[OrderAllowanceAdjustment] a 
	  ON  o.OrderID = a.OrderID 
	  AND a.IsApplied = 1 
	  AND a.AmountAppliesTo = 'V'
  
  LEFT JOIN [HMTXReportsDev].[dbo].[VendorMap] vm 
	  ON  CONCAT(h.CompanyDef, '-', h.VendorNo) = vm.SageVendor
  
  LEFT JOIN [HMTXReportsDev].[dbo].[CustomerMap] cm 
	  ON  CONCAT(h.ARDivisionNo, h.CustomerNo) = cm.[Sage CustomerNo] 
	  OR  h.CustomerNo = cm.[Sage CustomerNo]
  
  LEFT JOIN [HMTXReportsDev].[dbo].[SY_User] u 
	  ON  h.UserCreatedKey = u.UserKey

  LEFT JOIN [HMTXReportsDev].[dbo].[EmployeeMap] EM
	  ON  h.UserCreatedKey = EM.SageUserKey
  
  WHERE op.OrderStatus <> 'X'
    AND h.CompanyDef IN ('D2C', 'HNE', 'MET', 'TEK') --HMT
	
  GROUP BY h.CompanyDef, o.OrderID, o.ARInvoiceNumber, h.PurchaseOrderNo, h.PurchaseOrderDate, h.CompletionDate, o.ActualShipDate, h.ConfirmTo, h.WarehouseCode, h.ShipToCity, h.UseTax, 
           h.ShipToCountryCode, h.ShipToName, h.ShipToState, h.ShipToZipCode, h.FOB, t.TermsCode, h.EmailAddress, h.RequiredExpireDate, vm.VENDORACCOUNTNUMBER, h.RequisitorName, 
		   h.TermsCode, h.OrderType, h.PurchaseName, h.OrderStatus, op.OrderType, op.OrderStatus, h.Comment, o.RequestedArrivalDate, o.RequestedShipDateFrom, h.ShipVia, h.VendorNo, 
		   h.ARDivisionNo, h.CustomerNo, h.SalesOrderNo, o.OrderID, h.ShipToCode, t.TermsCodeDesc, h.ShipToAddress1, h.ShipToAddress2, h.ShipToAddress3, t.DaysDiscountAllowed, 
		   t.DaysBeforeDue, t.DiscountRate, vm.DEFAULTDELIVERYMODEID, vm.DEFAULTDELIVERYTERMSCODE, cm.CUSTOMERACCOUNT, vm.FORMATTEDPRIMARYADDRESS, vm.ADDRESSCITY, vm.ADDRESSDISTRICTNAME, 
		   vm.ADDRESSCOUNTRYREGIONID, EM.[Personnel number], vm.ADDRESSSTREET, vm.ADDRESSSTREETNUMBER, vm.ADDRESSZIPCODE, vm.DEFAULTVENDORPAYMENTMETHODNAME, vm.SALESTAXGROUPCODE
  
ORDER BY [BU] ASC, [ACCOUNTINGDATE] ASC, [PURCHASEORDERNUMBER] ASC
