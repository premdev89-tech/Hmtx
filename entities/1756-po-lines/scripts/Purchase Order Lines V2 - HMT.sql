WITH Combined_PO_PurchaseOrder AS (
SELECT DISTINCT 'D2C' AS [CompanyDef], 'HMT' AS [Entity], h.[PurchaseOrderNo], d.[LineKey], d.[ItemCode], d.[CustomerPONo], d.[SalesOrderNo], d.[Reschedule], d.[AssetAccount], d.[ExtensionAmt], d.[ItemCodeDesc], h.[CompletionDate],
                d.[Weight], d.[QuantityOrdered], d.[TaxClass], d.[QuantityBackordered], d.[UnitCost], d.[UnitOfMeasure], d.[WarehouseCode], d.[RequiredDate], d.[CommentText], d.[PurchasesAcctKey], h.[OrderStatus], h.[VendorNo], 
				h.[APDivisionNo], h.[ShipToCode], h.[ShipToAddress1], h.[ShipToAddress2], h.[ShipToAddress3], h.[ShipToCity], h.[ShipToCountryCode], h.[ShipToName], h.[ShipToState], h.[ShipToZipCode]
    FROM [MAS_D2C].[dbo].[PO_PurchaseOrderHeader] h LEFT JOIN [MAS_D2C].[dbo].[PO_PurchaseOrderDetail] d ON h.[PurchaseOrderNo] = d.[PurchaseOrderNo]
UNION ALL
SELECT DISTINCT 'HNE' AS [CompanyDef], 'HMT' AS [Entity], h.[PurchaseOrderNo], d.[LineKey], d.[ItemCode], d.[CustomerPONo], d.[SalesOrderNo], d.[Reschedule], d.[AssetAccount], d.[ExtensionAmt], d.[ItemCodeDesc], h.[CompletionDate],
                d.[Weight], d.[QuantityOrdered], d.[TaxClass], d.[QuantityBackordered], d.[UnitCost], d.[UnitOfMeasure], d.[WarehouseCode], d.[RequiredDate], d.[CommentText], d.[PurchasesAcctKey], h.[OrderStatus], h.[VendorNo], 
				h.[APDivisionNo], h.[ShipToCode], h.[ShipToAddress1], h.[ShipToAddress2], h.[ShipToAddress3], h.[ShipToCity], h.[ShipToCountryCode], h.[ShipToName], h.[ShipToState], h.[ShipToZipCode]
    FROM [MAS_HNE].[dbo].[PO_PurchaseOrderHeader] h LEFT JOIN [MAS_HNE].[dbo].[PO_PurchaseOrderDetail] d ON h.[PurchaseOrderNo] = d.[PurchaseOrderNo]
UNION ALL
SELECT DISTINCT 'MET' AS [CompanyDef], 'HMT' AS [Entity], h.[PurchaseOrderNo], d.[LineKey], d.[ItemCode], d.[CustomerPONo], d.[SalesOrderNo], d.[Reschedule], d.[AssetAccount], d.[ExtensionAmt], d.[ItemCodeDesc], h.[CompletionDate], 
                d.[Weight], d.[QuantityOrdered], d.[TaxClass], d.[QuantityBackordered], d.[UnitCost], d.[UnitOfMeasure], d.[WarehouseCode], d.[RequiredDate], d.[CommentText], d.[PurchasesAcctKey], h.[OrderStatus], h.[VendorNo], 
				h.[APDivisionNo], h.[ShipToCode], h.[ShipToAddress1], h.[ShipToAddress2], h.[ShipToAddress3], h.[ShipToCity], h.[ShipToCountryCode], h.[ShipToName], h.[ShipToState], h.[ShipToZipCode]
    FROM [MAS_MET].[dbo].[PO_PurchaseOrderHeader] h LEFT JOIN [MAS_MET].[dbo].[PO_PurchaseOrderDetail] d ON h.[PurchaseOrderNo] = d.[PurchaseOrderNo]
UNION ALL
SELECT DISTINCT 'TEK' AS [CompanyDef], 'HMT' AS [Entity], h.[PurchaseOrderNo], d.[LineKey], d.[ItemCode], d.[CustomerPONo], d.[SalesOrderNo], d.[Reschedule], d.[AssetAccount], d.[ExtensionAmt], d.[ItemCodeDesc], h.[CompletionDate], 
                d.[Weight], d.[QuantityOrdered], d.[TaxClass], d.[QuantityBackordered], d.[UnitCost], d.[UnitOfMeasure], d.[WarehouseCode], d.[RequiredDate], d.[CommentText], d.[PurchasesAcctKey], h.[OrderStatus], h.[VendorNo], 
				h.[APDivisionNo], h.[ShipToCode], h.[ShipToAddress1], h.[ShipToAddress2], h.[ShipToAddress3], h.[ShipToCity], h.[ShipToCountryCode], h.[ShipToName], h.[ShipToState], h.[ShipToZipCode]
    FROM [MAS_TEK].[dbo].[PO_PurchaseOrderHeader] h LEFT JOIN [MAS_TEK].[dbo].[PO_PurchaseOrderDetail] d ON h.[PurchaseOrderNo] = d.[PurchaseOrderNo]
),

Combined_IM_AliasItem AS (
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
)

SELECT h.[CompanyDef] AS [BU]
      ,h.[Entity]
	  ,i.[UDF_MODELNO] AS [VertexSKU]
	  ,h.[ItemCode] AS [UPCUnit]
	  ,h.[ItemCodeDesc]
	  ,h.[CommentText]
      ,h.[PurchaseOrderNo] AS [PURCHASEORDERNUMBER]
      ,CAST(h.[LineKey] AS INT) AS [LINENUMBER]
	  ,'' AS [ACCOUNTINGDISTRIBUTIONTEMPLATENAME]
      ,.000000 AS [ALLOWEDOVERDELIVERYPERCENTAGE]
	  ,.000000 AS [ALLOWEDUNDERDELIVERYPERCENTAGE]
	  ,im.UPCUnit AS [BARCODE] --leave as reference for HCL validation during upload
      ,'EAN-13' AS [BARCODESETUPID]
      ,'' AS [BOMID]
	  ,'' AS [BUDGETRESERVATIONDOCUMENTNUMBER]
	  ,'0' AS [BUDGETRESERVATIONLINENUMBER]
	  ,'Yes' AS [CALCULATELINEAMOUNT]
	  ,'' AS [CATCHWEIGHTUNITSYMBOL]
	  ,CAST(COALESCE(h.[CompletionDate], '1900-01-01 00:00:00') AS DATETIME) AS [CONFIRMEDDELIVERYDATE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [CONFIRMEDSHIPPINGDATE]
	  ,h.[CustomerPONo] AS [CUSTOMERREFERENCE]
	  ,h.[SalesOrderNo] AS [CUSTOMERREQUISITIONNUMBER]
	  ,COALESCE(gm.[D365 Main Account Number], '') AS [DEFAULTLEDGERDIMENSIONDISPLAYVALUE] --Update to new GL Account# translation table
	  ,h.[ShipToCity] AS [DELIVERYADDRESSCITY]
	  ,'' AS [DELIVERYADDRESSCOUNTRYREGIONID]
	  ,h.[ShipToCountryCode] AS [DELIVERYADDRESSCOUNTRYREGIONISOCODE]
	  ,'' AS [DELIVERYADDRESSCOUNTYID]
	  ,h.[ShipToName] AS [DELIVERYADDRESSDESCRIPTION]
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
	  ,CASE WHEN h.[ShipToCountryCode] IN ('US', 'USA') THEN LEFT(h.[ShipToZipCode], 5) ELSE h.[ShipToZipCode] END AS [DELIVERYADDRESSZIPCODE]
	  ,'' AS [DELIVERYBUILDINGCOMPLIMENT]
	  ,'' AS [DLVMODE]
	  ,'' AS [DLVTERM]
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
	  ,CASE WHEN h.[Reschedule] = 'N' THEN 'No' ELSE 'Yes' END AS [ISLINESTOPPED] -- Validation Needed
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
	  ,'' AS [ORDEREDCATCHWEIGHTQUANTITY]
	  ,'Available' AS [ORDEREDINVENTORYSTATUSID]
	  ,CASE WHEN p.[ProductCollectionID] IN ('12390') THEN h.[QuantityOrdered] / 47.84
		    WHEN p.[ProductCollectionID] IN ('14110') THEN h.[QuantityOrdered] / 48.08
			WHEN p.[ProductCollectionID] IN ( '7531') THEN h.[QuantityOrdered] / 49.30
		    WHEN p.[ProductCollectionID] IN ('7532', '7533', '15295', '15296', '3443', '6505', '7534', '15644') THEN h.[QuantityOrdered] / 50.00
		    WHEN p.[ProductCollectionID] IN ('13636', '13637') THEN h.[QuantityOrdered] / 54.72
		    WHEN p.[ProductCollectionID] IN ('15288') THEN h.[QuantityOrdered] / 55.00
	   ELSE h.[QuantityOrdered] END AS [ORDEREDPURCHASEQUANTITY]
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
	  ,.000000 AS [PROJECTSALESPRICE]
	  ,'' AS [PROJECTSALESUNITSYMBOL]
	  ,'' AS [PROJECTTAXGROUPCODE]
	  ,'' AS [PROJECTTAXITEMGROUPCODE]
	  ,'' AS [PROJECTh.WORKERPERSONNELNUMBER]
	  ,'Purchase' AS [PURCHASEORDERLINECREATIONMETHOD]
	  ,CASE WHEN h.[QuantityBackordered] > 0 THEN 'Backorder' ELSE '' END AS [PURCHASEORDERLINESTATUS] -- Validation Needed
	  ,CASE WHEN p.[ProductCollectionID] IN ('12390') THEN h.[UnitCost] * 47.84
		    WHEN p.[ProductCollectionID] IN ('14110') THEN h.[UnitCost] * 48.08
			WHEN p.[ProductCollectionID] IN ( '7531') THEN h.[UnitCost] * 49.30
		    WHEN p.[ProductCollectionID] IN ('7532', '7533', '15295', '15296', '3443', '6505', '7534', '15644') THEN h.[UnitCost] * 50.00
		    WHEN p.[ProductCollectionID] IN ('13636', '13637') THEN h.[UnitCost] * 54.72
		    WHEN p.[ProductCollectionID] IN ('15288') THEN h.[UnitCost] * 55.00
	   ELSE h.[UnitCost] END AS [PURCHASEPRICE]
	  ,1.000000000000 AS [PURCHASEPRICEQUANTITY]
	  ,'' AS [PURCHASEREBATEVENDORGROUPID]
	  ,'' AS [PURCHASEREQUISITIONID]
	  ,CASE WHEN p.[ProductCollectionID] IN ('12390','14110','7531','7532','7533','15295','15296','3443','6505','7534','15644','13636','13637','15288') THEN 'ROLL'
	        ELSE CASE WHEN h.[UnitOfMeasure] IN ('CART', 'CASE', 'CRTN', 'CT', 'CTN', 'EACH', 'EA') THEN 'CTN' END
	   END AS [PURCHASEUNITSYMBOL] --Update with new Master Data translation  'CTN' OR 'ROLL'
	  ,CASE WHEN h.[CompanyDef] = 'D2C' THEN CASE
				WHEN h.[WarehouseCode] IN ('000', 'TMP') THEN 'CGA'
				ELSE h.[WarehouseCode] END
			ELSE CASE
					WHEN h.[WarehouseCode] IN ('000', 'AIM', 'MIL') THEN 'CGA'
					WHEN h.[WarehouseCode] IN ('RET', 'TMP', '000', 'GAR') THEN 'SAV'
					ELSE h.[WarehouseCode] END
       END AS [RECEIVINGSITEID]
	  ,CASE WHEN h.[CompanyDef] = 'D2C' THEN CASE
				WHEN h.[WarehouseCode] IN ('000', 'TMP') THEN 'CGA'
				ELSE h.[WarehouseCode] END
			ELSE CASE
				WHEN h.[WarehouseCode] IN ('TMP', 'RET', 'GAR') THEN 'SAV'
				WHEN h.[WarehouseCode] IN ('000', 'AIM', 'MIL') THEN 'CGA'
				ELSE h.[WarehouseCode] END
       END AS [RECEIVINGWAREHOUSEID]
	  ,'' AS [RECEIVINGWAREHOUSELOCATIONID]
	  ,h.[RequiredDate] AS [REQUESTEDDELIVERYDATE]
	  ,CAST('1900-01-01 00:00:00' AS DATETIME) AS [REQUESTEDSHIPPINGDATE]
	  ,'' AS [REQUESTERPERSONNELNUMBER]
	  ,'' AS [RETAILPRODUCTVARIANTNUMBER] -- Ignore (VendorAliasItemNo not used)
	  ,'' AS [ROUTEID]
	  ,'' AS [SALESTAXGROUPCODE]
	  ,'' AS [SALESTAXITEMGROUPCODE]
	  ,'' AS [SHIPCALENDARID]
	  ,'Yes' AS [SKIPCREATEAUTOCHARGES]
	  ,'' AS [SPSITEMSTATUSCODE]
	  ,.000000 AS [SPSPURCHPRICE]
	  ,'' AS [SPSSCHEDDATE]
	  ,.000000 AS [SPSSCHEDQTY]
	  ,'' AS [TAX1099GVENDORSTATEID]
	  --,COALESCE(im.[NetProductWeight (kg)], 0) AS [UNITWEIGHT]  --REMOVE PER BUG 5755
	  ,'' AS [UNITWEIGHT]
	  ,'ThreeWayMatch' AS [VENDORINVOICEMATCHINGPOLICY]
	  ,'' AS [VENDORRETENTIONTERMRULEDESCRIPTION]
	  ,'' AS [VENDORRETENTIONTERMRULEID]
	  ,'' AS [WILLPRODUCTRECEIVINGCROSSDOCKPRODUCTS]
	  ,'' AS [WITHHOLDINGTAXGROUPCODE]
	  ,'NotSubmitted' AS [WORKFLOWSTATE]
	  ,h.[CommentText] AS [ATTENTIONINFORMATION]
  FROM [Combined_PO_PurchaseOrder] h
    LEFT JOIN [HMTXTableau].[dbo].[CI_Item] i ON h.[CompanyDef] = i.[CompanyDef] AND h.[ItemCode] = i.[ItemCode]
	LEFT JOIN [HMTXTableau].[dbo].[Product] p ON i.[UDF_MODELNO] = p.[VertexSKU]
	LEFT JOIN [HMTXTableau].[dbo].[GL_Account] g ON h.[CompanyDef] = g.[CompanyDef] AND h.[PurchasesAcctKey] = g.[AccountKey]
	LEFT JOIN [Combined_IM_AliasItem] a ON h.[CompanyDef] = a.[CompanyDef] AND h.[ItemCode] = a.[ItemCode] AND h.[APDivisionNo] = a.[APDivisionNo] AND h.[VendorNo] = a.[VendorNo]
	LEFT JOIN [HMTXReportsDev].[dbo].[ItemMap] im ON CONCAT('HMT-', i.[UDF_MODELNO]) = im.[Entity-SKU]
	LEFT JOIN [HMTXReportsDev].[dbo].[GLMapSAGE] gm ON g.[CompanyDef] = gm.[Legacy Company] AND g.[Account] = gm.[Sage Account]
  WHERE h.[CompanyDef] IN ('D2C', 'HNE', 'MET', 'TEK')
    AND h.[OrderStatus] <> 'X'

ORDER BY h.[CompanyDef], [PurchaseOrderNo], [LineKey]