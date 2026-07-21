SELECT DISTINCT hc.AccountingCode AS [BU]
      ,'VSE' AS [Entity]
	  ,vc.AccountingCode
	  ,COALESCE(o.OrderID, '') AS [OrderID]
	  ,COALESCE(o.ARInvoiceNumber, '') AS [ARInvoiceNumber]
	  ,o.OrderID AS [PURCHASEORDERNUMBER]
      ,CAST(o.OrderDate AS DATETIME) AS [ACCOUNTINGDATE]
	  ,'' AS [ACCOUNTINGDISTRIBUTIONTEMPLATENAME]
	  ,'No' AS [AREPRICESINCLUDINGSALESTAX]
	  ,CONCAT(o.NoteInternal, ' ', o.ShippingNotes, ' ', o.NotePackingListBottom, ' ', o.NotePackingListTop, ' ', o.NoteCommercialBottom, ' ', o.NoteCommercialTop, o.FXGainNote,
	          o.NotePOBottom, o.NotePOTop, o.NotePreShipBottom, o.NotePreShipTop) AS [ATTENTIONINFORMATION]
	  ,'None' AS [BANKDOCUMENTTYPE]
	  ,'' AS [BUYERGROUPID]
	  ,CASE WHEN pt.PaymentTermID IN ('15', '1035') THEN 'DISC001' 
	        WHEN pt.PaymentTermID IN ('1085', '1078') THEN 'DISC017' 
			ELSE '' 
	   END AS [CASHDISCOUNTCODE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master
	  ,CASE WHEN pt.PaymentTermID IN ('15', '1035', '1078', '1085') THEN pt.[DiscountPercent] 
	        ELSE 0 
       END AS [CASHDISCOUNTPERCENTAGE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master
	  ,'' AS [CHARGEVENDORGROUPID]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [CONFIRMEDDELIVERYDATE]  --important
	  ,CAST(COALESCE(o.ACTUALSHIPDATE, o.EstimatedShipDate, '1900-01-01 00:00:00') AS DATETIME) AS [CONFIRMEDSHIPDATE]  --important
	  ,'' AS [CONFIRMINGPURCHASEORDERCODE]
	  ,'' AS [CONFIRMINGPURCHASEORDERCODELANGUAGEID]
	  ,'' AS [CONTACTPERSONID] --LEAVE BLANK
	  ,'USD' AS [CURRENCYCODE]
	  ,'' AS [DEFAULTLEDGERDIMENSIONDISPLAYVALUE] -- LEAVE BLANK
	  ,'VSE' AS [DEFAULTRECEIVINGSITEID]
	  ,'VSE_WH' AS [DEFAULTRECEIVINGWAREHOUSEID]
	  ,f.City AS [DELIVERYADDRESSCITY]
      ,c.CountryCode3 AS [DELIVERYADDRESSCOUNTRYREGIONID]
	  ,c.CountryCode3 AS [DELIVERYADDRESSCOUNTRYREGIONISOCODE]
	  ,'' AS [DELIVERYADDRESSCOUNTYID]
	  ,f.LocationNo AS [DELIVERYADDRESSDESCRIPTION]
	  ,'' AS [DELIVERYADDRESSDISTRICTNAME]
	  ,'' AS [DELIVERYADDRESSDUNSNUMBER]
	  ,'' AS [DELIVERYADDRESSLATITUDE]
	  ,f.LocationNo AS [DELIVERYADDRESSLOCATIONID] --keep for reference
	  ,'' AS [DELIVERYADDRESSLONGITUDE]
	  ,f.LocationNo AS [DELIVERYADDRESSNAME]  --keep for reference
	  ,'' AS [DELIVERYADDRESSPOSTBOX]
	  ,s.Abbreviation AS [DELIVERYADDRESSSTATEID]
	  ,CONCAT(f.Address1, ' ', f.Address2) AS [DELIVERYADDRESSSTREET]
	  ,'' AS [DELIVERYADDRESSSTREETNUMBER]
	  ,'' AS [DELIVERYADDRESSTIMEZONE]
	  ,CASE WHEN c.CountryCode3 = 'USA' THEN LEFT(f.PostalCode, 5) ELSE f.PostalCode END AS [DELIVERYADDRESSZIPCODE] 
	  ,'' AS [DELIVERYBUILDINGCOMPLIMENT]
	  ,COALESCE(vm.DEFAULTDELIVERYMODEID, '') AS [DELIVERYMODEID]
	  ,COALESCE(vm.DEFAULTDELIVERYTERMSCODE, '') AS [DELIVERYTERMSID]
	  ,'Approved' AS [DOCUMENTAPPROVALSTATUS]
	  ,'' AS [EMAIL]
	  ,'IncludeNot' AS [EUSALESLISTCODE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [EXPECTEDCROSSDOCKINGDATE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [EXPECTEDSTOREAVAILABLESALESDATE]
	  ,CAST(COALESCE(o.RequestedArrivalDate, '1900-01-01 00:00:00') AS DATETIME) AS [EXPECTEDSTORERECEIPTDATE]
	  ,'' AS [FINTAGDISPLAYVALUE]
	  ,o.RequestedArrivalDate AS [FIXEDDUEDATE]
	  ,'' AS [FORMATTEDDELIVERYADDRESS]
	  ,COALESCE(vm.FORMATTEDPRIMARYADDRESS, '') AS [FORMATTEDINVOICEADDRESS]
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
	  ,CASE WHEN cc.IsAVertexCompany <> 1 THEN 'Yes' ELSE 'No' END AS [ISDELIVEREDDIRECTLY]
	  ,'No' AS [ISDELIVERYADDRESSORDERSPECIFIC]
	  ,'No' AS [ISDELIVERYADDRESSPRIVATE]
	  ,'No' AS [ISONETIMEVENDOR]
	  ,'en-us' AS [LANGUAGEID]
	  ,'' AS [LINEDISCOUNTVENDORGROUPCODE]
	  ,'' AS [MULTILINEDISCOUNTVENDORGROUPCODE]
	  ,'' AS [NUMBERSEQUENCEGROUPID]
	  --,o.[CreatedBy] --Order Creator Search
	  ,CASE WHEN o.[CreatedBy] = 'Magellan' THEN '000274'
	        WHEN o.[CreatedBy] = 'SPSOrderImport' THEN '000460'
			ELSE COALESCE(EM.[Personnel number], '000274') 
	   END AS [ORDERERPERSONNELNUMBER] --NULL defaults to Luke Serafin
	  --,CONCAT(vm.VENDORACCOUNTNUMBER], vm.[VENDORSEARCHNAME], hc.[AccountingCode], '-', vc.[AccountingCode]) AS [OrderVendorSearch]
	  ,COALESCE(vm.VENDORACCOUNTNUMBER, '') AS [ORDERVENDORACCOUNTNUMBER] --LOOKUP IN EXCEL EXTRACT
	  ,'No' AS [OVERRIDESALESTAX]
	  ,'' AS [PAYMENTSCHEDULENAME]
	  ,CONCAT(pt.PaymentTermID, ' - ', pt.[Description], ' - ', pt.Breakdown) AS [PAYMENTTERMSNAME-Lookup]
	  ,CASE WHEN pt.PaymentTermID = '1094' THEN '15'  --DON'T ASSUME AND CHANGE, GET MAPPED TERMS FROM SAGE TO D365 FOR DISSIMILAR VALUES
			WHEN pt.PaymentTermID = '1042' THEN '60'
			WHEN pt.PaymentTermID = '9' THEN '01'
			ELSE ''
	   END AS [PAYMENTTERMSNAME]  --MUST BE MAPPED TO NET DAYS NOT DISCOUNT DAYS, NOT ALWAYS DEFAULT PAYMENT TERMS FROM VENDOR MASTER
	  ,'' AS [PRICEVENDORGROUPCODE]
	  ,'' AS [PROJECTID]
	  ,CASE WHEN NULLIF(f.HNEWarehouseCode, '') IS NULL THEN 'Drop Ship' ELSE 'Purchase' END AS [PURCHASEORDERHEADERCREATIONMETHOD]   --leave data as reference for import team
	  ,o.OrderID AS [PURCHASEORDERNAME]
	  ,'' AS [PURCHASEORDERPOOLID] --  EDI / Dropship - ADO 752 Purchase Pools - not required
	  ,CASE WHEN os.StatusName IN ('Draft', 'Pending Approval') THEN 'New'
	        WHEN os.StatusName IN ('Approved', 'Vendor Notified', 'In Production', 'Cargo-Ready', 'Shipped') THEN 'Open'
			WHEN os.StatusName IN ('On Hold') THEN 'Hold'
			ELSE os.StatusName END AS [PURCHASEORDERSTATUS]
	  ,'' AS [PURCHASEREBATEVENDORGROUPID]
	  ,'' AS [REASONCODE]
	  ,'' AS [REASONCOMMENT] --LEAVE BLANK
	  ,'' AS [REPLENISHMENTSERVICECATEGORYID]
	  ,'' AS [REPLENISHMENTWAREHOUSEID]
	  ,CAST(o.RequestedArrivalDate AS DATETIME) AS [REQUESTEDDELIVERYDATE]  --leave data as reference
	  ,CAST(o.RequestedShipDateFrom AS DATETIME) AS [REQUESTEDSHIPDATE] --leave data as reference
	  ,COALESCE(EM.[Personnel number], '000274') AS [REQUESTERPERSONNELNUMBER] --REQUIRED, map to PO creator -Defaults to Luke Serafin on NULL
	  ,COALESCE(vm.SALESTAXGROUPCODE, '') AS [SALESTAXGROUPCODE]
	  ,'' AS [SHIPCALENDARID]
	  ,COALESCE(vm.DEFAULTDELIVERYMODEID, '') AS [SHIPPINGCARRIERID]
	  ,'' AS [SHIPPINGCARRIERSERVICEGROUPID]
	  ,'' AS [SHIPPINGCARRIERSERVICEID]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSACKDATE]
	  ,'' AS [SPSACKTYPE]
	  ,'' AS [SPSHEADERNOTE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSSCHEDDLVDATE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSSCHEDSHIPDATE]
	  ,'' AS [TAXEXEMPTNUMBER]
      ,COALESCE(pt.[DiscountPercent] + SUM(a.[Percent]), 0.000000) AS [TOTALDISCOUNTPERCENTAGE]
	  ,'' AS [TOTALDISCOUNTVENDORGROUPCODE]
	  ,COALESCE(cm.CUSTOMERACCOUNT, '') AS [TRADEENDCUSTOMERACCOUNT]
	  ,'' AS [TRANSPORTATIONDOCUMENTLINEID]
	  ,'' AS [TRANSPORTATIONMODEID]
	  ,'' AS [TRANSPORTATIONROUTEPLANID]
	  ,'' AS [TRANSPORTATIONTEMPLATEID]
	  ,'' AS [URL]
	  ,COALESCE(o.[ARInvoiceNumber], '') AS [VENDORORDERREFERENCE]
	  ,CASE WHEN vc.[OrderViaLC] = 1 THEN 'LC' ELSE 'Wire' END AS [VENDORPAYMENTMETHODNAME] --EXCEL EXPORT LOOKUP
	  ,'' AS [VENDORPAYMENTMETHODSPECIFICATIONNAME]  --EXCEL EXPORT LOOKUP
	  ,'GEN' AS [VENDORPOSTINGPROFILEID]
	  ,'None' AS [VENDORTRANSACTIONSETTLEMENTTYPE]

  FROM [IHOPs].[dbo].[Order] o
  
  LEFT JOIN [iHOPS].[dbo].[Company] hc 
      ON o.VertexCompanyID = hc.CompanyID
  
  LEFT JOIN [iHOPS].[dbo].[Company] vc 
      ON o.VendorID = vc.CompanyID
  
  LEFT JOIN [iHOPS].[dbo].[Company] cc 
      ON  o.CustomerID = cc.CompanyID
  
  LEFT JOIN [MAS_VSE].[dbo].[AR_Customer] arc 
      ON  cc.AccountingCode = arc.CustomerNo
  
  LEFT JOIN [MAS_VSE].[dbo].[AP_Vendor] apv 
      ON  vc.AccountingCode = apv.VendorNo
  
  LEFT JOIN [iHOPS].[dbo].[PaymentTerm] pt 
      ON  o.[PaymentTermID] = pt.[PaymentTermID]
  
  LEFT JOIN [iHOPS].[dbo].[FinalDestination] f 
      ON  o.[FinalDestinationID] = f.[FinalDestinationID]
  
  LEFT JOIN [iHOPS].[dbo].[CountryStateProvince] s 
      ON  f.[StateProvinceID] = s.[StateProvinceID]
  
  LEFT JOIN [iHOPS].[dbo].[CountryStateProvince] vs 
      ON  vc.[StateProvinceID] = vs.[StateProvinceID]
  
  LEFT JOIN [iHOPS].[dbo].[Country] c 
      ON  f.[CountryID] = c.[CountryID]
  
  LEFT JOIN [iHOPS].[dbo].[Country] vy 
      ON  vc.[CountryID] = vy.[CountryID]
  
  LEFT JOIN [iHOPS].[dbo].[OrderStatus] os 
      ON  o.[OrderStatusID] = os.[OrderStatusID]
  
  LEFT JOIN [IHOPs].[dbo].[OrderAllowanceAdjustment] a 
      ON  o.[OrderID] = a.[OrderID] 
      AND a.[IsApplied] = 1 
      AND a.[AmountAppliesTo] = 'V'
  
  LEFT JOIN [HMTXReportsDev].[dbo].[VendorMap] vm 
      ON  CONCAT(hc.[AccountingCode], '-', vc.[AccountingCode]) = vm.[SageVendor]
  
  LEFT JOIN [HMTXReportsDev].[dbo].[CustomerMap] cm 
      ON  CONCAT(cc.[MASDivisionCode], cc.[AccountingCode]) = cm.[Sage CustomerNo]
	  OR  cc.[AccountingCode] = cm.[Sage CustomerNo]
  
  LEFT JOIN [HMTXReportsDev].[dbo].[EmployeeMap] EM
	  ON  o.CreatedBy = EM.iHOPSUserKey
  
  WHERE os.StatusName NOT IN ('Closed', 'Cancelled', 'Invoiced')
    AND hc.AccountingCode IN ('VSE')
	
	
  GROUP BY hc.AccountingCode, o.OrderID, o.ARInvoiceNumber, o.OrderDate, o.ExportedDateAR, o.ActualShipDate, o.EstimatedShipDate, f.HNEWarehouseCode, f.City, f.LocationNo, 
           s.Abbreviation, f.PostalCode, o.ShippingTerms, pt.PaymentTermID, pt.[Description], vy.CountryCode3, vs.Abbreviation, vm.VENDORACCOUNTNUMBER, vc.AccountingCode, 
		   vc.CompanyName, os.StatusName, o.NoteCommercialTop, o.RequestedArrivalDate, vy.ISOCountryNo, o.RequestedShipDateFrom, o.ShippingTerms, cm.NAMEALIAS, cc.AccountingCode, 
		   o.OrderID, f.LocationNo, f.Address1, f.Address2, EM.[Personnel number], vm.ADDRESSSTREET, vm.ADDRESSSTREETNUMBER, pt.DiscountDays, pt.BalanceDaysDue, pt.DiscountPercent, 
		   pt.Breakdown, o.EstimatedArrivalDate, vc.OrderViaLC, o.FreightForwarder, arc.DefaultPaymentType, vm.VENDORSEARCHNAME, vm.VENDORACCOUNTNUMBER, o.NoteInternal, o.ShippingNotes, 
		   o.NotePackingListBottom, o.NotePackingListTop, o.NoteCommercialBottom, o.NoteCommercialTop, o.FXGainNote, o.NotePOBottom, o.NotePOTop, o.NotePreShipBottom, o.NotePreShipTop, 
		   vm.DEFAULTDELIVERYMODEID, vm.DEFAULTDELIVERYTERMSCODE, cc.IsAVertexCompany, vm.ADDRESSCITY, vm.ADDRESSCOUNTRYREGIONID, vm.ADDRESSDISTRICTNAME, vm.ADDRESSZIPCODE, 
		   vm.SALESTAXGROUPCODE, cm.CUSTOMERACCOUNT, c.CountryCode3, vm.FORMATTEDPRIMARYADDRESS, o.CreatedBy
  
ORDER BY [BU] ASC, [ACCOUNTINGDATE] ASC, [PURCHASEORDERNUMBER] ASC
