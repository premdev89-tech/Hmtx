WITH Combined_PO_PurchaseOrder AS (
SELECT DISTINCT 'ASP' AS [CompanyDef], 'ABV' AS [Entity], h.[PurchaseOrderNo], d.[LineKey], d.[ItemCode], d.[CustomerPONo], d.[SalesOrderNo], d.[Reschedule], d.[AssetAccount], d.[ExtensionAmt], d.[ItemCodeDesc], d.[Weight], 
                d.[QuantityOrdered], d.[TaxClass], d.[QuantityBackordered], d.[UnitCost], d.[UnitOfMeasure], d.[WarehouseCode], d.[RequiredDate], h.[ShipToAddress1], h.[ShipToAddress2], h.[ShipToAddress3], h.[ShipToCity], h.[ShipToCode], 
				h.[ShipToCountryCode], h.[ShipToName], h.[ShipToState], h.[ShipToZipCode], d.[CommentText], d.[PurchasesAcctKey], h.[OrderStatus], h.[VendorNo], h.[APDivisionNo]
  FROM [MAS_ASP].[dbo].[PO_PurchaseOrderHeader] h LEFT JOIN [MAS_ASP].[dbo].[PO_PurchaseOrderDetail] d ON h.[PurchaseOrderNo] = d.[PurchaseOrderNo]
UNION ALL
SELECT DISTINCT 'D2C' AS [CompanyDef], 'HMT' AS [Entity], h.[PurchaseOrderNo], d.[LineKey], d.[ItemCode], d.[CustomerPONo], d.[SalesOrderNo], d.[Reschedule], d.[AssetAccount], d.[ExtensionAmt], d.[ItemCodeDesc], d.[Weight], 
                d.[QuantityOrdered], d.[TaxClass], d.[QuantityBackordered], d.[UnitCost], d.[UnitOfMeasure], d.[WarehouseCode], d.[RequiredDate], h.[ShipToAddress1], h.[ShipToAddress2], h.[ShipToAddress3], h.[ShipToCity], h.[ShipToCode], 
				h.[ShipToCountryCode], h.[ShipToName], h.[ShipToState], h.[ShipToZipCode], d.[CommentText], d.[PurchasesAcctKey], h.[OrderStatus], h.[VendorNo], h.[APDivisionNo]
    FROM [MAS_D2C].[dbo].[PO_PurchaseOrderHeader] h LEFT JOIN [MAS_D2C].[dbo].[PO_PurchaseOrderDetail] d ON h.[PurchaseOrderNo] = d.[PurchaseOrderNo]
UNION ALL
SELECT DISTINCT 'HNE' AS [CompanyDef], 'HMT' AS [Entity], h.[PurchaseOrderNo], d.[LineKey], d.[ItemCode], d.[CustomerPONo], d.[SalesOrderNo], d.[Reschedule], d.[AssetAccount], d.[ExtensionAmt], d.[ItemCodeDesc], d.[Weight], 
                d.[QuantityOrdered], d.[TaxClass], d.[QuantityBackordered], d.[UnitCost], d.[UnitOfMeasure], d.[WarehouseCode], d.[RequiredDate], h.[ShipToAddress1], h.[ShipToAddress2], h.[ShipToAddress3], h.[ShipToCity], h.[ShipToCode], 
				h.[ShipToCountryCode], h.[ShipToName], h.[ShipToState], h.[ShipToZipCode], d.[CommentText], d.[PurchasesAcctKey], h.[OrderStatus], h.[VendorNo], h.[APDivisionNo]
    FROM [MAS_HNE].[dbo].[PO_PurchaseOrderHeader] h LEFT JOIN [MAS_HNE].[dbo].[PO_PurchaseOrderDetail] d ON h.[PurchaseOrderNo] = d.[PurchaseOrderNo]
UNION ALL
SELECT DISTINCT 'HSB' AS [CompanyDef], 'HSB' AS [Entity], h.[PurchaseOrderNo], d.[LineKey], d.[ItemCode], d.[CustomerPONo], d.[SalesOrderNo], d.[Reschedule], d.[AssetAccount], d.[ExtensionAmt], d.[ItemCodeDesc], d.[Weight], 
                d.[QuantityOrdered], d.[TaxClass], d.[QuantityBackordered], d.[UnitCost], d.[UnitOfMeasure], d.[WarehouseCode], d.[RequiredDate], h.[ShipToAddress1], h.[ShipToAddress2], h.[ShipToAddress3], h.[ShipToCity], h.[ShipToCode], 
				h.[ShipToCountryCode], h.[ShipToName], h.[ShipToState], h.[ShipToZipCode], d.[CommentText], d.[PurchasesAcctKey], h.[OrderStatus], h.[VendorNo], h.[APDivisionNo]
    FROM [MAS_HSB].[dbo].[PO_PurchaseOrderHeader] h LEFT JOIN [MAS_HSB].[dbo].[PO_PurchaseOrderDetail] d ON h.[PurchaseOrderNo] = d.[PurchaseOrderNo]
UNION ALL
SELECT DISTINCT 'MET' AS [CompanyDef], 'HMT' AS [Entity], h.[PurchaseOrderNo], d.[LineKey], d.[ItemCode], d.[CustomerPONo], d.[SalesOrderNo], d.[Reschedule], d.[AssetAccount], d.[ExtensionAmt], d.[ItemCodeDesc], d.[Weight], 
                d.[QuantityOrdered], d.[TaxClass], d.[QuantityBackordered], d.[UnitCost], d.[UnitOfMeasure], d.[WarehouseCode], d.[RequiredDate], h.[ShipToAddress1], h.[ShipToAddress2], h.[ShipToAddress3], h.[ShipToCity], h.[ShipToCode], 
				h.[ShipToCountryCode], h.[ShipToName], h.[ShipToState], h.[ShipToZipCode], d.[CommentText], d.[PurchasesAcctKey], h.[OrderStatus], h.[VendorNo], h.[APDivisionNo]
    FROM [MAS_MET].[dbo].[PO_PurchaseOrderHeader] h LEFT JOIN [MAS_MET].[dbo].[PO_PurchaseOrderDetail] d ON h.[PurchaseOrderNo] = d.[PurchaseOrderNo]
UNION ALL
SELECT DISTINCT 'TEK' AS [CompanyDef], 'HMT' AS [Entity], h.[PurchaseOrderNo], d.[LineKey], d.[ItemCode], d.[CustomerPONo], d.[SalesOrderNo], d.[Reschedule], d.[AssetAccount], d.[ExtensionAmt], d.[ItemCodeDesc], d.[Weight], 
                d.[QuantityOrdered], d.[TaxClass], d.[QuantityBackordered], d.[UnitCost], d.[UnitOfMeasure], d.[WarehouseCode], d.[RequiredDate], h.[ShipToAddress1], h.[ShipToAddress2], h.[ShipToAddress3], h.[ShipToCity], h.[ShipToCode], 
				h.[ShipToCountryCode], h.[ShipToName], h.[ShipToState], h.[ShipToZipCode], d.[CommentText], d.[PurchasesAcctKey], h.[OrderStatus], h.[VendorNo], h.[APDivisionNo]
    FROM [MAS_TEK].[dbo].[PO_PurchaseOrderHeader] h LEFT JOIN [MAS_TEK].[dbo].[PO_PurchaseOrderDetail] d ON h.[PurchaseOrderNo] = d.[PurchaseOrderNo]
UNION ALL
SELECT DISTINCT 'VTC' AS [CompanyDef], 'VTC' AS [Entity], h.[PurchaseOrderNo], d.[LineKey], d.[ItemCode], d.[CustomerPONo], d.[SalesOrderNo], d.[Reschedule], d.[AssetAccount], d.[ExtensionAmt], d.[ItemCodeDesc], d.[Weight], 
                d.[QuantityOrdered], d.[TaxClass], d.[QuantityBackordered], d.[UnitCost], d.[UnitOfMeasure], d.[WarehouseCode], d.[RequiredDate], h.[ShipToAddress1], h.[ShipToAddress2], h.[ShipToAddress3], h.[ShipToCity], h.[ShipToCode], 
				h.[ShipToCountryCode], h.[ShipToName], h.[ShipToState], h.[ShipToZipCode], d.[CommentText], d.[PurchasesAcctKey], h.[OrderStatus], h.[VendorNo], h.[APDivisionNo]
    FROM [MAS_VTC].[dbo].[PO_PurchaseOrderHeader] h LEFT JOIN [MAS_VTC].[dbo].[PO_PurchaseOrderDetail] d ON h.[PurchaseOrderNo] = d.[PurchaseOrderNo]
),

Combined_IM_AliasItem AS (
SELECT 'ASP' AS [CompanyDef], a.[ItemCode], a.[APDivisionNo], a.[VendorNo], a.[AliasItemNo], a.[AliasItemDesc] FROM [MAS_ASP].[dbo].[IM_AliasItem] a 
LEFT JOIN [MAS_ASP].[dbo].[CI_Item] i ON a.[ItemCode] = i.[ItemCode] WHERE a.[Type] = 'V' AND i.[InactiveItem] = 'N'
UNION ALL
SELECT 'D2C' AS [CompanyDef], a.[ItemCode], a.[APDivisionNo], a.[VendorNo], a.[AliasItemNo], a.[AliasItemDesc] FROM [MAS_D2C].[dbo].[IM_AliasItem] a 
LEFT JOIN [MAS_D2C].[dbo].[CI_Item] i ON a.[ItemCode] = i.[ItemCode] WHERE a.[Type] = 'V' AND i.[InactiveItem] = 'N'
UNION ALL
SELECT 'HNE' AS [CompanyDef], a.[ItemCode], a.[APDivisionNo], a.[VendorNo], a.[AliasItemNo], a.[AliasItemDesc] FROM [MAS_HNE].[dbo].[IM_AliasItem] a 
LEFT JOIN [MAS_HNE].[dbo].[CI_Item] i ON a.[ItemCode] = i.[ItemCode] WHERE a.[Type] = 'V' AND i.[InactiveItem] = 'N'
UNION ALL
SELECT 'MET' AS [CompanyDef], a.[ItemCode], a.[APDivisionNo], a.[VendorNo], a.[AliasItemNo], a.[AliasItemDesc] FROM [MAS_MET].[dbo].[IM_AliasItem] a 
LEFT JOIN [MAS_MET].[dbo].[CI_Item] i ON a.[ItemCode] = i.[ItemCode] WHERE a.[Type] = 'V' AND i.[InactiveItem] = 'N'
UNION ALL
SELECT 'TEK' AS [CompanyDef], a.[ItemCode], a.[APDivisionNo], a.[VendorNo], a.[AliasItemNo], a.[AliasItemDesc] FROM [MAS_TEK].[dbo].[IM_AliasItem] a 
LEFT JOIN [MAS_TEK].[dbo].[CI_Item] i ON a.[ItemCode] = i.[ItemCode] WHERE a.[Type] = 'V' AND i.[InactiveItem] = 'N'
UNION ALL
SELECT 'VTC' AS [CompanyDef], a.[ItemCode], a.[APDivisionNo], a.[VendorNo], a.[AliasItemNo], a.[AliasItemDesc] FROM [MAS_VTC].[dbo].[IM_AliasItem] a 
LEFT JOIN [MAS_VTC].[dbo].[CI_Item] i ON a.[ItemCode] = i.[ItemCode] WHERE a.[Type] = 'V' AND i.[InactiveItem] = 'N'
)

SELECT h.[CompanyDef] AS [BU]
      ,h.[Entity]
	  ,i.[UDF_MODELNO] AS [VertexSKU]
	  ,i.[ItemCode]
	  ,i.[ItemCodeDesc]
	  ,COALESCE(im.[ProductSearchName], '') AS [ProductSearchName]
      ,h.[PurchaseOrderNo] AS [PURCHASEORDERNUMBER]
      ,CAST(h.[LineKey] AS INT) AS [LINENUMBER]
	  ,'' AS [ACCOUNTINGDISTRIBUTIONTEMPLATENAME]
      ,'.000000' AS [ALLOWEDOVERDELIVERYPERCENTAGE]
	  ,'.000000' AS [ALLOWEDUNDERDELIVERYPERCENTAGE]
	  ,h.[ItemCode] AS [BARCODE] -- Update to new Item Master ItemNumber when available through Azure SQL
      ,'EAN-13' AS [BARCODESETUPID]
      ,'' AS [BOMID]
	  ,'' AS [BUDGETRESERVATIONDOCUMENTNUMBER]
	  ,'0' AS [BUDGETRESERVATIONLINENUMBER]
	  ,'Yes' AS [CALCULATELINEAMOUNT]
	  ,'' AS [CATCHWEIGHTUNITSYMBOL]
	  ,'1900-01-01 00:00:00' AS [CONFIRMEDDELIVERYDATE]
	  ,'1900-01-01 00:00:00' AS [CONFIRMEDSHIPPINGDATE]
	  ,h.[CustomerPONo] AS [CUSTOMERREFERENCE]
	  ,h.[SalesOrderNo] AS [CUSTOMERREQUISITIONNUMBER]
	  ,COALESCE(gm.[D365 Main Account Number], '') AS [DEFAULTLEDGERDIMENSIONDISPLAYVALUE] --Update to new GL Account# translation table
	  ,h.[ShipToCity] AS [DELIVERYADDRESSCITY]
	  ,'' AS [DELIVERYADDRESSCOUNTRYREGIONID]
	  ,h.[ShipToCountryCode] AS [DELIVERYADDRESSCOUNTRYREGIONISOCODE]
	  ,'' AS [DELIVERYADDRESSCOUNTYID]
	  ,'' AS [DELIVERYADDRESSDESCRIPTION]
	  ,'' AS [DELIVERYADDRESSDISTRICTNAME]
	  ,'' AS [DELIVERYADDRESSDUNSNUMBER]
	  ,'' AS [DELIVERYADDRESSLATITUDE]
	  ,h.[ShipToCode] AS [DELIVERYADDRESSLOCATIONID]
	  ,'' AS [DELIVERYADDRESSLONGITUDE]
	  ,h.[ShipToName] AS [DELIVERYADDRESSNAME]
	  ,'' AS [DELIVERYADDRESSPOSTBOX]
	  ,h.[ShipToState] AS [DELIVERYADDRESSSTATEID]
	  ,CONCAT(h.[ShipToAddress1], ' ', h.[ShipToAddress2], ' ', h.[ShipToAddress3]) AS [DELIVERYADDRESSSTREET]
	  ,'' AS [DELIVERYADDRESSSTREETNUMBER]
	  ,'' AS [DELIVERYADDRESSTIMEZONE]
	  ,h.[ShipToZipCode] AS [DELIVERYADDRESSZIPCODE]
	  ,'' AS [DELIVERYBUILDINGCOMPLIMENT]
	  ,'' AS [DLVMODE]
	  ,'' AS [DLVTERM]
	  --,COALESCE(a.[AliasItemNo], '') AS [EXTERNALITEMNUMBER] -- HomeDepot SKU/Customer Alias
	  ,'' AS [EXTERNALITEMNUMBER]
	  ,'' AS [FINTAGDISPLAYVALUE]
	  ,'' AS [FIXEDASSETGROUPID]
	  ,'' AS [FIXEDASSETNUMBER]
	  ,'Acquisition' AS [FIXEDASSETTRANSACTIONTYPE]
	  ,'' AS [FIXEDASSETVALUEMODELID]
	  ,.000000 AS [FIXEDPRICECHARGES]
	  ,'' AS [FORMATTEDDELVERYADDRESS]
	  ,'' AS [INTRASTATCOMMODITYCODE]
	  ,'' AS [INTRASTATPORTID]
	  ,'' AS [INTRASTATSTATISTICSPROCEDURECODE]
	  ,'' AS [INTRASTATTRANSACTIONCODE]
	  ,'' AS [INTRASTATTRANSPORTMODECODE]
	  ,'' AS [INVENTORYLOTID]
	  ,'No' AS [ISADDEDBYCHANNEL]
	  ,'No' AS [ISDELETED]
	  ,'No' AS [ISDELIVERYADDRESSORDERSPECIFIC]
	  ,'No' AS [ISDELIVERYADDRESSPRIVATE]
	  ,'No' AS [ISINTRASTATTRIANGULARDEAL]
	  ,'' AS [ISLINESTOPPED] -- Validation Needed
	  ,CASE WHEN h.[AssetAccount] = 'N' THEN 'No' ELSE 'Yes' END AS [ISNEWFIXEDASSET]
	  ,'No' AS [ISPARTIALDELIVERYPREVENTED]
	  ,'No' AS [ISPROJECTPAYWHENPAID]
	  ,'' AS [ITEMBATCHNUMBER]
	  ,COALESCE(im.[ItemNumber], '') AS [ITEMNUMBER]
	  ,'' AS [ITEMSERIALNUMBER]
	  ,'' AS [ITEMWITHHOLDINGTAXGROUPCODE]
	  ,h.[ExtensionAmt] AS [LINEAMOUNT]
	  ,h.[ItemCodeDesc] AS [LINEDESCRIPTION]
	  ,.000000 AS [LINEDISCOUNTAMOUNT]
	  ,.000000 AS [LINEDISCOUNTPERCENTAGE]
	  ,COALESCE(gm.[D365 Main Account Number], '') AS [MAINACCOUNTIDDISPLAYVALUE]
	  ,.000000 AS [MULTILINEDISCOUNTAMOUNT]
	  ,.000000 AS [MULTILINEDISCOUNTPERCENTAGE]
	  ,(h.[Weight] * h.[QuantityOrdered]) AS [ORDEREDCATCHWEIGHTQUANTITY]
	  ,'Available' AS [ORDEREDINVENTORYSTATUSID]
	  ,h.[QuantityOrdered] AS [ORDEREDPURCHASEQUANTITY]
	  ,'' AS [ORIGINCOUNTRYREGIONID]
	  ,'' AS [ORIGINSTATEID]
	  ,CASE WHEN h.[TaxClass] = 'NT' THEN 'Yes' ELSE 'No' END AS [OVERRIDESALESTAX]
	  ,'.00' AS [PLANNINGPRIORITY]
	  ,'' AS [PROCUREMENTPRODUCTCATEGORYNAME] -- Ignore, ProductLine will be passed down from Item record
	  ,'' AS [PRODUCTCOLORID]
	  ,'' AS [PRODUCTCONFIGURATIONID]
	  ,'' AS [PRODUCTSIZEID]
	  ,'' AS [PRODUCTSTYLEID]
	  ,'' AS [PRODUCTVERSIONID]
	  ,'' AS [PROJECTACTIVITYNUMBER]
	  ,'' AS [PROJECTCATEGORYID]
	  ,'' AS [PROJECTID]
	  ,'' AS [PROJECTLINEPROPERTYID]
	  ,'' AS [PROJECTSALESCURRENCYCODE]
	  ,'.000000' AS [PROJECTSALESPRICE]
	  ,'' AS [PROJECTSALESUNITSYMBOL]
	  ,'' AS [PROJECTTAXGROUPCODE]
	  ,'' AS [PROJECTTAXITEMGROUPCODE]
	  ,'' AS [PROJECTh.WORKERPERSONNELNUMBER]
	  ,'Purchase' AS [PURCHASEORDERLINECREATIONMETHOD]
	  ,CASE WHEN h.[QuantityBackordered] > 0 THEN 'Backorder' ELSE '' END AS [PURCHASEORDERLINESTATUS] -- Validation Needed
	  ,h.[UnitCost] AS [PURCHASEPRICE]
	  ,1.000000000000 AS [PURCHASEPRICEQUANTITY]
	  ,'' AS [PURCHASEREBATEVENDORGROUPID]
	  ,'' AS [PURCHASEREQUISITIONID]
	  ,'CTN' AS [PURCHASEUNITSYMBOL] --Update with new Master Data translation
	  ,h.[WarehouseCode] AS [RECEIVINGSITEID]
	  ,h.[WarehouseCode] AS [RECEIVINGWAREHOUSEID]
	  ,CASE WHEN h.[WarehouseCode] IN ('990', 'DSW') THEN '' ELSE h.[WarehouseCode] END AS [RECEIVINGWAREHOUSELOCATIONID]
	  ,h.[RequiredDate] AS [REQUESTEDDELIVERYDATE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [REQUESTEDSHIPPINGDATE]
	  ,'' AS [REQUESTERPERSONNELNUMBER]
	  ,'' AS [RETAILPRODUCTVARIANTNUMBER] -- Ignore (VendorAliasItemNo not used)
	  ,'' AS [ROUTEID]
	  ,h.[TaxClass] AS [SALESTAXGROUPCODE]
	  ,'' AS [SALESTAXITEMGROUPCODE]
	  ,'' AS [SHIPCALENDARID]
	  ,'Yes' AS [SKIPCREATEAUTOCHARGES]
	  ,'' AS [SPSITEMSTATUSCODE]
	  ,.000000 AS [SPSPURCHPRICE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSSCHEDDATE]
	  ,.000000 AS [SPSSCHEDQTY]
	  ,'' AS [TAX1099GVENDORSTATEID]
	  ,COALESCE(im.[NetProductWeight (kg)], 0) AS [UNITWEIGHT]
	  ,'ThreeWayMatch' AS [VENDORINVOICEMATCHINGPOLICY]
	  ,'' AS [VENDORRETENTIONTERMRULEDESCRIPTION]
	  ,'' AS [VENDORRETENTIONTERMRULEID]
	  ,'' AS [WILLPRODUCTRECEIVINGCROSSDOCKPRODUCTS]
	  ,'' AS [WITHHOLDINGTAXGROUPCODE]
	  ,'NotSubmitted' AS [WORKFLOWSTATE]
	  ,h.[CommentText] AS [ATTENTIONINFORMATION]
  FROM [Combined_PO_PurchaseOrder] h
    LEFT JOIN [HMTXTableau].[dbo].[CI_Item] i ON h.[CompanyDef] = i.[CompanyDef] AND h.[ItemCode] = i.[ItemCode]
	LEFT JOIN [HMTXReportsDev].[dbo].[ItemMap] im ON CONCAT('VTC-', i.[UDF_MODELNO]) = im.[Entity-SKU]
	LEFT JOIN [HMTXTableau].[dbo].[GL_Account] g ON h.[CompanyDef] = g.[CompanyDef] AND h.[PurchasesAcctKey] = g.[AccountKey]
	LEFT JOIN [HMTXReportsDev].[dbo].[GLMapSAGE] gm ON g.[CompanyDef] = gm.[Company] AND g.[Account] = gm.[Sage Account]
	LEFT JOIN [Combined_IM_AliasItem] a ON h.[CompanyDef] = a.[CompanyDef] AND h.[ItemCode] = a.[ItemCode] AND h.[APDivisionNo] = a.[APDivisionNo] AND h.[VendorNo] = a.[VendorNo]
  WHERE h.[CompanyDef] IN ('VTC')
    AND h.[OrderStatus] <> 'X'
	AND i.[InactiveItem] = 'N'
ORDER BY h.[CompanyDef], [PurchaseOrderNo], [LineKey]