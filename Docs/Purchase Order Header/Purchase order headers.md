# Purchase Order Header — Consolidated Documentation

## Functional overview


### What is a purchase-order header?

A purchase-order header represents the overall agreement to buy goods or services from a supplier. It describes the order as a whole; the individual goods or services are recorded as purchase-order lines.

### How does the process flow?

1. Create or identify the purchase order.
2. Match it to the supplier and buyer.
3. Record the order date, currency, payment terms, delivery information, and status.
4. Link the header to its purchase-order lines.
5. Use the order for receiving, supplier invoicing, and payment processing.

### Main information captured

- Purchase-order number and order date.
- Supplier account and supplier reference.
- Buyer or responsible employee.
- Currency and payment terms.
- Delivery address, site, and warehouse information.
- Order status and direct-delivery indicators.
- Tax, charges, and financial dimensions.

### Business-unit variations

ABV, HMT, HSB, and VSE follow the same purchasing process but may use different supplier mappings, delivery locations, buyer mappings, currencies, statuses, and payment terms.

### End result

The purchase order header provides the commercial and operational context for receiving goods, matching invoices, and paying the supplier.

## Scope and field-count interpretation

- SQL scripts analyzed: 4.
- Business-unit variants: ABV, HMT, HSB, VSE.
- Documented target/output field universe: 119.
- Field counts combine explicit SQL aliases and documented output fields; template-only fields are marked for mapping review.

See [Purchase Order Header Data Dictionary](purchase_order_header_data_dictionary.md) for the full Markdown table.


## Business-unit variants

Business-unit variants are shown in one table so source scope, source objects, active filters, and review focus can be compared consistently.

| Business unit | SQL file | Source objects | Filter | Review focus |
|---|---|---|---|---|
| ABV | Purchase Order Headers V2 ABV.sql | • [HMTXReportsDev].[dbo].[CustomerMap]<br>• [HMTXReportsDev].[dbo].[EmployeeMap]<br>• [HMTXReportsDev].[dbo].[SY_User]<br>• [HMTXReportsDev].[dbo].[VendorMap]<br>• [HMTXTableau].[dbo].[AP_TermsCode]<br>• [HMTXTableau].[dbo].[AP_Vendor]<br>• [HMTXTableau].[dbo].[ForeignExchangeRate]<br>• [HMTXTableau].[dbo].[PO_PurchaseOrderHistoryDetail]<br>• [HMTXTableau].[dbo].[PO_PurchaseOrderHistoryHeader]<br>• [IHOPs].[dbo].[OrderAllowanceAdjustment]<br>• [IHOPs].[dbo].[Order]<br>• [MAS_ASP].[dbo].[PO_PurchaseOrderHeader] | <pre><code>op.[OrderStatus] &lt;&gt; 'X' AND h.[CompanyDef] IN ('ASP')</code></pre> | source-system scope, hardcoded values, mappings, filters, and target-field differences. |
| HMT | Purchase Order Headers V2 HMT.sql | • [HMTXReportsDev].[dbo].[CustomerMap]<br>• [HMTXReportsDev].[dbo].[EmployeeMap]<br>• [HMTXReportsDev].[dbo].[SY_User]<br>• [HMTXReportsDev].[dbo].[VendorMap]<br>• [HMTXTableau].[dbo].[AP_TermsCode]<br>• [HMTXTableau].[dbo].[AP_Vendor]<br>• [HMTXTableau].[dbo].[PO_PurchaseOrderHistoryDetail]<br>• [HMTXTableau].[dbo].[PO_PurchaseOrderHistoryHeader]<br>• [IHOPs].[dbo].[OrderAllowanceAdjustment]<br>• [IHOPs].[dbo].[Order]<br>• [MAS_D2C].[dbo].[PO_PurchaseOrderHeader]<br>• [MAS_HNE].[dbo].[PO_PurchaseOrderHeader]<br>• [MAS_MET].[dbo].[PO_PurchaseOrderHeader]<br>• [MAS_TEK].[dbo].[PO_PurchaseOrderHeader] | <pre><code>op.OrderStatus &lt;&gt; 'X' AND h.CompanyDef IN ('D2C', 'HNE', 'MET', 'TEK')</code></pre> | source-system scope, hardcoded values, mappings, filters, and target-field differences. |
| HSB | Purchase Order Headers V2 HSB.sql | • [HMTXReportsDev].[dbo].[CustomerMap]<br>• [HMTXReportsDev].[dbo].[EmployeeMap]<br>• [HMTXReportsDev].[dbo].[VendorMap]<br>• [HMTXTableau].[dbo].[AP_TermsCode]<br>• [HMTXTableau].[dbo].[AP_Vendor]<br>• [HMTXTableau].[dbo].[ForeignExchangeRate]<br>• [HMTXTableau].[dbo].[PO_PurchaseOrderHistoryDetail]<br>• [HMTXTableau].[dbo].[PO_PurchaseOrderHistoryHeader]<br>• [IHOPs].[dbo].[OrderAllowanceAdjustment]<br>• [IHOPs].[dbo].[Order]<br>• [MAS_HSB].[dbo].[PO_PurchaseOrderHeader] | <pre><code>op.[OrderStatus] &lt;&gt; 'X' AND h.[CompanyDef] IN ('HSB')</code></pre> | source-system scope, hardcoded values, mappings, filters, and target-field differences. |
| VSE | Purchase Order Headers V2 VSE.sql | • [HMTXReportsDev].[dbo].[CustomerMap]<br>• [HMTXReportsDev].[dbo].[EmployeeMap]<br>• [HMTXReportsDev].[dbo].[VendorMap]<br>• [IHOPs].[dbo].[OrderAllowanceAdjustment]<br>• [IHOPs].[dbo].[Order]<br>• [MAS_VSE].[dbo].[AP_Vendor]<br>• [MAS_VSE].[dbo].[AR_Customer]<br>• [iHOPS].[dbo].[Company]<br>• [iHOPS].[dbo].[CountryStateProvince]<br>• [iHOPS].[dbo].[Country]<br>• [iHOPS].[dbo].[FinalDestination]<br>• [iHOPS].[dbo].[OrderStatus]<br>• [iHOPS].[dbo].[PaymentTerm] | <pre><code>os.StatusName NOT IN ('Closed', 'Cancelled', 'Invoiced') AND hc.AccountingCode IN ('VSE')</code></pre> | source-system scope, hardcoded values, mappings, filters, and target-field differences. |

## Data dictionary and column descriptions

The table contains 119 documented target/output fields. Same means identical extracted expressions across variants; Different means variant-specific logic requires review.

### Zach's field-mapping comments

The following comments are attributed to Zachary Hetzel in the supplied meeting-transcript excerpt. Fields not mentioned in the excerpt are intentionally not inferred.

| Target field | Zach's comment |
| --- | --- |
| `INVOICEVENDORACCOUNTNUMBER` | Zach explained that records missing the vendor number are removed from the first upload tab and recorded separately for handling. Confirm the vendor-number mapping before upload. |
| `ORDERVENDORACCOUNTNUMBER` | Zach explained that records missing the vendor number are removed from the first upload tab and recorded separately for handling. Confirm the vendor-number mapping before upload. |
| `VendorNo` | Zach explained that records missing the vendor number are removed from the first upload tab and recorded separately for handling. Confirm the vendor-number mapping before upload. |
| `SHIPPINGCARRIERID` | Shipping-carrier information may exist in Ship Via. Use the D365-mapped value; confirm the carrier mapping before load. |
| `SHIPPINGCARRIERSERVICEGROUPID` | Shipping-service information may exist in Ship Via. Confirm whether a D365 service-group value is required and use the D365-mapped value. |
| `SHIPPINGCARRIERSERVICEID` | Shipping-service information may exist in Ship Via. Confirm whether a D365 service value is required and use the D365-mapped value. |
| `DELIVERYMODEID` | Shipping-related values may be available in Ship Via/vendor mapping. Zach indicated that the D365 value is needed rather than the legacy/source value. |
| `DELIVERYTERMSID` | Where a value is a name or description, Zach indicated that the D365 value should be used and that the corresponding ID and name convention must be confirmed in D365. |
| `PAYMENTTERMSNAME-Lookup` | Where a value is a name or description, Zach indicated that the D365 value should be used and that the corresponding ID and name convention must be confirmed in D365. |
| `VENDORPAYMENTMETHODNAME` | Where a value is a name or description, Zach indicated that the D365 value should be used and that the corresponding ID and name convention must be confirmed in D365. |

| Position | Target Column | Description | Same/Different | Source column name | Business Rule | ABV | HMT | HSB | VSE |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | BU | Business unit used for D365 processing. | Different | h.[CompanyDef], hc.AccountingCode | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>SELECT DISTINCT h.[CompanyDef]</code></pre> | <pre><code>SELECT DISTINCT h.[CompanyDef]</code></pre> | <pre><code>SELECT DISTINCT h.[CompanyDef]</code></pre> | <pre><code>SELECT DISTINCT hc.AccountingCode</code></pre> |
| 2 | Entity | D365 legal entity receiving the record. | Different | None identified (constant, blank, or requires review) | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>'ABV'</code></pre> | <pre><code>'HMT'</code></pre> | <pre><code>'HSB'</code></pre> | <pre><code>'VSE'</code></pre> |
| 3 | OrderID | Target field OrderID; business meaning requires confirmation. | Different | a.[OrderID], o.OrderID, o.[OrderID] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>COALESCE(a.[OrderID], '')</code></pre> | <pre><code>COALESCE(o.[OrderID], '')</code></pre> | <pre><code>COALESCE(o.[OrderID], '')</code></pre> | <pre><code>COALESCE(o.OrderID, '')</code></pre> |
| 4 | ARInvoiceNumber | Target field ARInvoiceNumber; business meaning requires confirmation. | Different | a.[ARInvoiceNumber], o.ARInvoiceNumber, o.[ARInvoiceNumber] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>COALESCE(a.[ARInvoiceNumber], '')</code></pre> | <pre><code>COALESCE(o.[ARInvoiceNumber], '')</code></pre> | <pre><code>COALESCE(o.[ARInvoiceNumber], '')</code></pre> | <pre><code>COALESCE(o.ARInvoiceNumber, '')</code></pre> |
| 5 | PURCHASEORDERNUMBER | Auto Geneated | Different | h.[PurchaseOrderNo], o.OrderID | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>h.[PurchaseOrderNo]</code></pre> | <pre><code>h.[PurchaseOrderNo]</code></pre> | <pre><code>h.[PurchaseOrderNo]</code></pre> | <pre><code>o.OrderID</code></pre> |
| 6 | ACCOUNTINGDATE | Date/timestamp associated with accountingdate. | Different | h.[PurchaseOrderDate], o.OrderDate | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>CAST(h.[PurchaseOrderDate] AS DATETIME)</code></pre> | <pre><code>CAST(h.[PurchaseOrderDate] AS DATETIME) AS [ACCOUNTINGDATE] -- PO CreateDate</code></pre> | <pre><code>CAST(h.[PurchaseOrderDate] AS DATETIME) AS [ACCOUNTINGDATE] -- PO CreateDate</code></pre> | <pre><code>CAST(o.OrderDate AS DATETIME)</code></pre> |
| 7 | ACCOUNTINGDISTRIBUTIONTEMPLATENAME | Target field ACCOUNTINGDISTRIBUTIONTEMPLATENAME; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 8 | AREPRICESINCLUDINGSALESTAX | D365 yes/no control flag for arepricesincludingsalestax. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>'No'</code></pre> | <pre><code>'No'</code></pre> | <pre><code>'No'</code></pre> | <pre><code>'No'</code></pre> |
| 9 | ATTENTIONINFORMATION | Target field ATTENTIONINFORMATION; business meaning requires confirmation. | Different | d.[CommentText], d.[LineKey], d.[PurchaseOrderNo], h.[Comment], o.NotePOBottom, o.NotePOTop, o.NotePreShipBottom, o.NotePreShipTop | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>COALESCE(STRING_AGG(NULLIF(CONCAT('Line: ', d.[LineKey], ' / Comment: ', d.[CommentText]), CONCAT('Line: ', d.[LineKey], ' / Comment: ', '')), ' / ') WITHIN GROUP (ORDER BY d.[PurchaseOrderNo]), '')</code></pre> | <pre><code>CONCAT(NULLIF(CONCAT('Header Comment: ', h.[Comment]), 'Header Comment: '), COALESCE(STRING_AGG(NULLIF(CONCAT(' / Line#: ', d.[LineKey], ' / Comment: ', d.[CommentText]), CONCAT(' / Line#: ', d.[LineKey], ' / Comment: ')), ' / ') WITHIN GROUP (ORDER BY d.[PurchaseOrderNo]), ''))</code></pre> | <pre><code>CONCAT(h.[Comment], ' ', COALESCE(STRING_AGG(NULLIF(CONCAT(d.[LineKey], ': ', d.[CommentText]), CONCAT(d.[LineKey], ': ', '')), ' / ') WITHIN GROUP (ORDER BY d.[PurchaseOrderNo]), ''))</code></pre> | <pre><code>o.NotePOBottom, o.NotePOTop, o.NotePreShipBottom, o.NotePreShipTop)</code></pre> |
| 10 | BANKDOCUMENTTYPE | Target field BANKDOCUMENTTYPE; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>'None'</code></pre> | <pre><code>'None'</code></pre> | <pre><code>'None'</code></pre> | <pre><code>'None'</code></pre> |
| 11 | BUYERGROUPID | Target field BUYERGROUPID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 12 | CASHDISCOUNTCODE | D365 cash-discount code from legacy payment terms. | Different | None identified (constant, blank, or requires review) | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>END AS [CASHDISCOUNTCODE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master</code></pre> | <pre><code>END AS [CASHDISCOUNTCODE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master</code></pre> | <pre><code>'' AS [CASHDISCOUNTCODE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master</code></pre> | <pre><code>END AS [CASHDISCOUNTCODE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master</code></pre> |
| 13 | CASHDISCOUNTPERCENTAGE | Target field CASHDISCOUNTPERCENTAGE; business meaning requires confirmation. | Different | t.[DiscountRate] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>t.[DiscountRate] AS [CASHDISCOUNTPERCENTAGE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master</code></pre> | <pre><code>t.[DiscountRate] AS [CASHDISCOUNTPERCENTAGE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master</code></pre> | <pre><code>0 AS [CASHDISCOUNTPERCENTAGE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master</code></pre> | <pre><code>END AS [CASHDISCOUNTPERCENTAGE] --any details from Sage/iHOPS will provide reference, data will be pulled from Customer Master</code></pre> |
| 14 | CHARGEVENDORGROUPID | Target field CHARGEVENDORGROUPID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 15 | CONFIRMEDDELIVERYDATE | Date/timestamp associated with confirmeddeliverydate. | Different | h.[CompletionDate] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME) AS [CONFIRMEDDELIVERYDATE] --important</code></pre> | <pre><code>CAST(COALESCE(h.[CompletionDate], '1900-01-01 00:00:00') AS DATETIME) AS [CONFIRMEDDELIVERYDATE] --important</code></pre> | <pre><code>CAST(COALESCE(NULLIF(h.[CompletionDate], '1753-01-01 00:00:00.000'), '1900-01-01 00:00:00') AS DATETIME) AS [CONFIRMEDDELIVERYDATE] --important</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME) AS [CONFIRMEDDELIVERYDATE] --important</code></pre> |
| 16 | CONFIRMEDSHIPDATE | Date/timestamp associated with confirmedshipdate. | Different | a.ActualShipDate, a.EstimatedShipDate, o.ACTUALSHIPDATE, o.EstimatedShipDate, o.[ACTUALSHIPDATE] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>CAST(COALESCE(a.ActualShipDate, a.EstimatedShipDate, '1900-01-01 00:00:00') AS DATETIME) AS [CONFIRMEDSHIPDATE] --important</code></pre> | <pre><code>CAST(COALESCE(o.[ACTUALSHIPDATE], '1900-01-01 00:00:00') AS DATETIME) AS [CONFIRMEDSHIPDATE] --important</code></pre> | <pre><code>CAST(COALESCE(o.[ACTUALSHIPDATE], '1900-01-01 00:00:00') AS DATETIME) AS [CONFIRMEDSHIPDATE] --important</code></pre> | <pre><code>CAST(COALESCE(o.ACTUALSHIPDATE, o.EstimatedShipDate, '1900-01-01 00:00:00') AS DATETIME) AS [CONFIRMEDSHIPDATE] --important</code></pre> |
| 17 | CONFIRMINGPURCHASEORDERCODE | Target field CONFIRMINGPURCHASEORDERCODE; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 18 | CONFIRMINGPURCHASEORDERCODELANGUAGEID | Target field CONFIRMINGPURCHASEORDERCODELANGUAGEID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 19 | CONTACTPERSONID | Target field CONTACTPERSONID; business meaning requires confirmation. | Different | None identified (constant, blank, or requires review) | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>'' AS [CONTACTPERSONID] --LEAVE BLANK</code></pre> | <pre><code>'' AS [CONTACTPERSONID] --leave blank</code></pre> | <pre><code>'' AS [CONTACTPERSONID] --leave blank</code></pre> | <pre><code>'' AS [CONTACTPERSONID] --LEAVE BLANK</code></pre> |
| 20 | CURRENCYCODE | Transaction Currency | Different | None identified (constant, blank, or requires review) | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>'EUR'</code></pre> | <pre><code>'USD'</code></pre> | <pre><code>'CAD'</code></pre> | <pre><code>'USD'</code></pre> |
| 21 | DEFAULTLEDGERDIMENSIONDISPLAYVALUE | Target field DEFAULTLEDGERDIMENSIONDISPLAYVALUE; business meaning requires confirmation. | Different | None identified (constant, blank, or requires review) | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>'' AS [DEFAULTLEDGERDIMENSIONDISPLAYVALUE] --LEAVE BLANK</code></pre> | <pre><code>'' AS [DEFAULTLEDGERDIMENSIONDISPLAYVALUE] --leave blank</code></pre> | <pre><code>'' AS [DEFAULTLEDGERDIMENSIONDISPLAYVALUE] --leave blank</code></pre> | <pre><code>'' AS [DEFAULTLEDGERDIMENSIONDISPLAYVALUE] -- LEAVE BLANK</code></pre> |
| 22 | DEFAULTRECEIVINGSITEID | Target field DEFAULTRECEIVINGSITEID; business meaning requires confirmation. | Different | None identified (constant, blank, or requires review) | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>'ABV'</code></pre> | <pre><code>END</code></pre> | <pre><code>''</code></pre> | <pre><code>'VSE'</code></pre> |
| 23 | DEFAULTRECEIVINGWAREHOUSEID | Target field DEFAULTRECEIVINGWAREHOUSEID; business meaning requires confirmation. | Different | h.[WarehouseCode] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>CASE WHEN h.[WarehouseCode] = '990' THEN 'DSW' ELSE 'ABV' END</code></pre> | <pre><code>END</code></pre> | <pre><code>''</code></pre> | <pre><code>'VSE_WH'</code></pre> |
| 24 | DELIVERYADDRESSCITY | Address component for deliveryaddresscity. | Different | f.City, h.[ShipToCity] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>h.[ShipToCity]</code></pre> | <pre><code>h.[ShipToCity]</code></pre> | <pre><code>h.[ShipToCity]</code></pre> | <pre><code>f.City</code></pre> |
| 25 | DELIVERYADDRESSCOUNTRYREGIONID | Address component for deliveryaddresscountryregionid. | Different | c.CountryCode3, h.[ShipToCountryCode] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>h.[ShipToCountryCode]</code></pre> | <pre><code>h.[ShipToCountryCode]</code></pre> | <pre><code>h.[ShipToCountryCode]</code></pre> | <pre><code>c.CountryCode3</code></pre> |
| 26 | DELIVERYADDRESSCOUNTRYREGIONISOCODE | Address component for deliveryaddresscountryregionisocode. | Different | c.CountryCode3, h.[ShipToCountryCode] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>h.[ShipToCountryCode]</code></pre> | <pre><code>h.[ShipToCountryCode]</code></pre> | <pre><code>h.[ShipToCountryCode]</code></pre> | <pre><code>c.CountryCode3</code></pre> |
| 27 | DELIVERYADDRESSCOUNTYID | Address component for deliveryaddresscountyid. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 28 | DELIVERYADDRESSDESCRIPTION | Address component for deliveryaddressdescription. | Different | f.LocationNo, h.[ShipToName] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>h.[ShipToName]</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>f.LocationNo</code></pre> |
| 29 | DELIVERYADDRESSDISTRICTNAME | Address component for deliveryaddressdistrictname. | Different | h.[ShipToState] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>''</code></pre> | <pre><code>h.[ShipToState]</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 30 | DELIVERYADDRESSDUNSNUMBER | Address component for deliveryaddressdunsnumber. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 31 | DELIVERYADDRESSLATITUDE | Address component for deliveryaddresslatitude. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 32 | DELIVERYADDRESSLOCATIONID | Address component for deliveryaddresslocationid. | Different | f.LocationNo, h.[ShipToCode] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>h.[ShipToCode] AS [DELIVERYADDRESSLOCATIONID] --keep for reference</code></pre> | <pre><code>h.[ShipToCode] AS [DELIVERYADDRESSLOCATIONID] --keep for reference</code></pre> | <pre><code>h.[ShipToCode] AS [DELIVERYADDRESSLOCATIONID] --keep for reference</code></pre> | <pre><code>f.LocationNo AS [DELIVERYADDRESSLOCATIONID] --keep for reference</code></pre> |
| 33 | DELIVERYADDRESSLONGITUDE | Address component for deliveryaddresslongitude. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 34 | DELIVERYADDRESSNAME | Address component for deliveryaddressname. | Different | f.LocationNo, h.[ShipToName] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>h.[ShipToName] AS [DELIVERYADDRESSNAME] --keep for reference</code></pre> | <pre><code>h.[ShipToName] AS [DELIVERYADDRESSNAME] --keep for reference</code></pre> | <pre><code>h.[ShipToName] AS [DELIVERYADDRESSNAME] --keep for reference</code></pre> | <pre><code>f.LocationNo AS [DELIVERYADDRESSNAME] --keep for reference</code></pre> |
| 35 | DELIVERYADDRESSPOSTBOX | Address component for deliveryaddresspostbox. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 36 | DELIVERYADDRESSSTATEID | Address component for deliveryaddressstateid. | Different | h.[ShipToState], s.Abbreviation | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>h.[ShipToState]</code></pre> | <pre><code>h.[ShipToState]</code></pre> | <pre><code>h.[ShipToState]</code></pre> | <pre><code>s.Abbreviation</code></pre> |
| 37 | DELIVERYADDRESSSTREET | Address component for deliveryaddressstreet. | Different | f.Address1, f.Address2, h.[ShipToAddress1], h.[ShipToAddress2], h.[ShipToAddress3] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>CONCAT(h.[ShipToAddress1], ' ', h.[ShipToAddress2], ' ', h.[ShipToAddress3])</code></pre> | <pre><code>CONCAT(h.[ShipToAddress1], ' ', h.[ShipToAddress2], ' ', h.[ShipToAddress3])</code></pre> | <pre><code>CONCAT(h.[ShipToAddress1], ' ', h.[ShipToAddress2], ' ', h.[ShipToAddress3])</code></pre> | <pre><code>CONCAT(f.Address1, ' ', f.Address2)</code></pre> |
| 38 | DELIVERYADDRESSSTREETNUMBER | Address component for deliveryaddressstreetnumber. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 39 | DELIVERYADDRESSTIMEZONE | Address component for deliveryaddresstimezone. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 40 | DELIVERYADDRESSZIPCODE | Address component for deliveryaddresszipcode. | Different | c.CountryCode3, f.PostalCode, h.[ShipToCountryCode], h.[ShipToZipCode] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>h.[ShipToZipCode]</code></pre> | <pre><code>CASE WHEN h.[ShipToCountryCode] IN ('USA', 'US') THEN LEFT(h.[ShipToZipCode], 5) ELSE h.[ShipToZipCode] END</code></pre> | <pre><code>CASE WHEN h.[ShipToCountryCode] IN ('USA', 'US') THEN LEFT(h.[ShipToZipCode], 5) ELSE h.[ShipToZipCode] END</code></pre> | <pre><code>CASE WHEN c.CountryCode3 = 'USA' THEN LEFT(f.PostalCode, 5) ELSE f.PostalCode END</code></pre> |
| 41 | DELIVERYBUILDINGCOMPLIMENT | Target field DELIVERYBUILDINGCOMPLIMENT; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 42 | DELIVERYMODEID | Target field DELIVERYMODEID; business meaning requires confirmation. | Different | vm.DEFAULTDELIVERYMODEID, vm.[DEFAULTDELIVERYMODEID] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>COALESCE(vm.[DEFAULTDELIVERYMODEID], '')</code></pre> | <pre><code>COALESCE(vm.DEFAULTDELIVERYMODEID, '') AS [DELIVERYMODEID] --CROSS REF VENDOR MASTER</code></pre> | <pre><code>COALESCE(vm.[DEFAULTDELIVERYMODEID], '') AS [DELIVERYMODEID] --CROSS REF VENDOR MASTER</code></pre> | <pre><code>COALESCE(vm.DEFAULTDELIVERYMODEID, '')</code></pre> |
| 43 | DELIVERYTERMSID | Target field DELIVERYTERMSID; business meaning requires confirmation. | Different | vm.DEFAULTDELIVERYTERMSCODE, vm.[DEFAULTDELIVERYTERMSCODE] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>COALESCE(vm.[DEFAULTDELIVERYTERMSCODE], '')</code></pre> | <pre><code>COALESCE(vm.DEFAULTDELIVERYTERMSCODE, '') AS [DELIVERYTERMSID] --CROSS REF VENDOR MASTER</code></pre> | <pre><code>COALESCE(vm.[DEFAULTDELIVERYTERMSCODE], '') AS [DELIVERYTERMSID] --CROSS REF VENDOR MASTER</code></pre> | <pre><code>COALESCE(vm.DEFAULTDELIVERYTERMSCODE, '')</code></pre> |
| 44 | DOCUMENTAPPROVALSTATUS | Target field DOCUMENTAPPROVALSTATUS; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>'Approved'</code></pre> | <pre><code>'Approved'</code></pre> | <pre><code>'Approved'</code></pre> | <pre><code>'Approved'</code></pre> |
| 45 | EMAIL | Target field EMAIL; business meaning requires confirmation. | Different | None identified (constant, blank, or requires review) | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>''</code></pre> | <pre><code>'' AS [EMAIL] --CROSS REF VENDOR MASTER</code></pre> | <pre><code>'' AS [EMAIL] --CROSS REF VENDOR MASTER</code></pre> | <pre><code>''</code></pre> |
| 46 | EUSALESLISTCODE | Target field EUSALESLISTCODE; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>'IncludeNot'</code></pre> | <pre><code>'IncludeNot'</code></pre> | <pre><code>'IncludeNot'</code></pre> | <pre><code>'IncludeNot'</code></pre> |
| 47 | EXPECTEDCROSSDOCKINGDATE | Date/timestamp associated with expectedcrossdockingdate. | Same | None identified (constant, blank, or requires review) | <pre><code>date transformation/default</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME)</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME)</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME)</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME)</code></pre> |
| 48 | EXPECTEDSTOREAVAILABLESALESDATE | Date/timestamp associated with expectedstoreavailablesalesdate. | Same | None identified (constant, blank, or requires review) | <pre><code>date transformation/default</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME)</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME)</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME)</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME)</code></pre> |
| 49 | EXPECTEDSTORERECEIPTDATE | Date/timestamp associated with expectedstorereceiptdate. | Different | a.RequestedArrivalDate, o.RequestedArrivalDate, o.[RequestedArrivalDate] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>CAST(COALESCE(a.RequestedArrivalDate, '1900-01-01 00:00:00') AS DATETIME)</code></pre> | <pre><code>CAST(COALESCE(o.RequestedArrivalDate, '1900-01-01 00:00:00') AS DATETIME)</code></pre> | <pre><code>CAST(COALESCE(o.[RequestedArrivalDate], '1900-01-01 00:00:00') AS DATETIME)</code></pre> | <pre><code>CAST(COALESCE(o.RequestedArrivalDate, '1900-01-01 00:00:00') AS DATETIME)</code></pre> |
| 50 | FINTAGDISPLAYVALUE | Target field FINTAGDISPLAYVALUE; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 51 | FIXEDDUEDATE | Date/timestamp associated with fixedduedate. | Different | h.RequiredExpireDate, h.[RequiredExpireDate], o.RequestedArrivalDate | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>h.[RequiredExpireDate]</code></pre> | <pre><code>CAST(h.RequiredExpireDate AS DATETIME) AS [FIXEDDUEDATE] --IF SAME AS ORDERDATE SHOULD NOT CAUSE ISSUE</code></pre> | <pre><code>h.[RequiredExpireDate] AS [FIXEDDUEDATE] --IF SAME AS ORDERDATE SHOULD NOT CAUSE ISSUE</code></pre> | <pre><code>o.RequestedArrivalDate</code></pre> |
| 52 | FORMATTEDDELIVERYADDRESS | Address component for formatteddeliveryaddress. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 53 | FORMATTEDINVOICEADDRESS | Address component for formattedinvoiceaddress. | Different | vm.FORMATTEDPRIMARYADDRESS, vm.[FORMATTEDPRIMARYADDRESS] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>COALESCE(vm.[FORMATTEDPRIMARYADDRESS], '')</code></pre> | <pre><code>COALESCE(vm.[FORMATTEDPRIMARYADDRESS], '')</code></pre> | <pre><code>COALESCE(vm.[FORMATTEDPRIMARYADDRESS], '')</code></pre> | <pre><code>COALESCE(vm.FORMATTEDPRIMARYADDRESS, '')</code></pre> |
| 54 | INTRASTATPORTID | Target field INTRASTATPORTID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 55 | INTRASTATSTATISTICSPROCEDURECODE | Target field INTRASTATSTATISTICSPROCEDURECODE; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 56 | INTRASTATTRANSACTIONCODE | Target field INTRASTATTRANSACTIONCODE; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 57 | INTRASTATTRANSPORTMODECODE | Target field INTRASTATTRANSPORTMODECODE; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 58 | INVOICEADDRESSCITY | Address component for invoiceaddresscity. | Same | vm.ADDRESSCITY | <pre><code>fallback/mapping rule</code></pre> | <pre><code>COALESCE(vm.ADDRESSCITY, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSCITY, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSCITY, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSCITY, '')</code></pre> |
| 59 | INVOICEADDRESSCOUNTRYREGIONID | Address component for invoiceaddresscountryregionid. | Same | vm.ADDRESSCOUNTRYREGIONID | <pre><code>fallback/mapping rule</code></pre> | <pre><code>COALESCE(vm.ADDRESSCOUNTRYREGIONID, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSCOUNTRYREGIONID, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSCOUNTRYREGIONID, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSCOUNTRYREGIONID, '')</code></pre> |
| 60 | INVOICEADDRESSCOUNTY | Address component for invoiceaddresscounty. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 61 | INVOICEADDRESSSTATE | Address component for invoiceaddressstate. | Same | vm.ADDRESSDISTRICTNAME | <pre><code>fallback/mapping rule</code></pre> | <pre><code>COALESCE(vm.ADDRESSDISTRICTNAME, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSDISTRICTNAME, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSDISTRICTNAME, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSDISTRICTNAME, '')</code></pre> |
| 62 | INVOICEADDRESSSTREET | Address component for invoiceaddressstreet. | Same | vm.ADDRESSSTREET | <pre><code>fallback/mapping rule</code></pre> | <pre><code>COALESCE(vm.ADDRESSSTREET, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSSTREET, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSSTREET, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSSTREET, '')</code></pre> |
| 63 | INVOICEADDRESSSTREETNUMBER | Address component for invoiceaddressstreetnumber. | Same | vm.ADDRESSSTREETNUMBER | <pre><code>fallback/mapping rule</code></pre> | <pre><code>COALESCE(vm.ADDRESSSTREETNUMBER, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSSTREETNUMBER, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSSTREETNUMBER, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSSTREETNUMBER, '')</code></pre> |
| 64 | INVOICEADDRESSZIPCODE | Address component for invoiceaddresszipcode. | Same | vm.ADDRESSZIPCODE | <pre><code>fallback/mapping rule</code></pre> | <pre><code>COALESCE(vm.ADDRESSZIPCODE, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSZIPCODE, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSZIPCODE, '')</code></pre> | <pre><code>COALESCE(vm.ADDRESSZIPCODE, '')</code></pre> |
| 65 | INVOICEVENDORACCOUNTNUMBER | D365 invoicing vendor account. | Different | vm.VENDORACCOUNTNUMBER, vm.[VENDORACCOUNTNUMBER] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>COALESCE(vm.[VENDORACCOUNTNUMBER], '') AS [INVOICEVENDORACCOUNTNUMBER] --LOOKUP IN EXCEL EXTRACT</code></pre> | <pre><code>COALESCE(vm.[VENDORACCOUNTNUMBER], '') AS [INVOICEVENDORACCOUNTNUMBER] --LOOKUP IN EXCEL EXTRACT</code></pre> | <pre><code>COALESCE(vm.VENDORACCOUNTNUMBER, '') AS [INVOICEVENDORACCOUNTNUMBER] --LOOKUP IN EXCEL EXTRACT</code></pre> | <pre><code>COALESCE(vm.[VENDORACCOUNTNUMBER], '') AS [INVOICEVENDORACCOUNTNUMBER] --LOOKUP IN EXCEL EXTRACT</code></pre> |
| 66 | ISCHANGEMANAGEMENTACTIVE | D365 yes/no control flag for ischangemanagementactive. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 67 | ISDELIVEREDDIRECTLY | D365 yes/no control flag for isdelivereddirectly. | Different | cc.IsAVertexCompany, h.[WarehouseCode] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>CASE WHEN h.[WarehouseCode] = 'DSW' THEN 'Yes' ELSE 'No' END AS [ISDELIVEREDDIRECTLY] --Drop Ship Orders 'YES' ELSE 'NO'</code></pre> | <pre><code>CASE WHEN h.[WarehouseCode] = 'DSW' THEN 'Yes' ELSE 'No' END AS [ISDELIVEREDDIRECTLY] --Drop Ship Orders 'YES' ELSE 'NO'</code></pre> | <pre><code>CASE WHEN h.[WarehouseCode] = 'DSW' THEN 'Yes' ELSE 'No' END AS [ISDELIVEREDDIRECTLY] --Drop Ship Orders 'YES' ELSE 'NO'</code></pre> | <pre><code>CASE WHEN cc.IsAVertexCompany &lt;&gt; 1 THEN 'Yes' ELSE 'No' END</code></pre> |
| 68 | ISDELIVERYADDRESSORDERSPECIFIC | D365 yes/no control flag for isdeliveryaddressorderspecific. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>'No'</code></pre> | <pre><code>'No'</code></pre> | <pre><code>'No'</code></pre> | <pre><code>'No'</code></pre> |
| 69 | ISDELIVERYADDRESSPRIVATE | D365 yes/no control flag for isdeliveryaddressprivate. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>'No'</code></pre> | <pre><code>'No'</code></pre> | <pre><code>'No'</code></pre> | <pre><code>'No'</code></pre> |
| 70 | ISONETIMEVENDOR | D365 yes/no control flag for isonetimevendor. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>'No'</code></pre> | <pre><code>'No'</code></pre> | <pre><code>'No'</code></pre> | <pre><code>'No'</code></pre> |
| 71 | LANGUAGEID | Target field LANGUAGEID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>'en-us'</code></pre> | <pre><code>'en-us'</code></pre> | <pre><code>'en-us'</code></pre> | <pre><code>'en-us'</code></pre> |
| 72 | LINEDISCOUNTVENDORGROUPCODE | Target field LINEDISCOUNTVENDORGROUPCODE; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 73 | MULTILINEDISCOUNTVENDORGROUPCODE | Target field MULTILINEDISCOUNTVENDORGROUPCODE; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 74 | NUMBERSEQUENCEGROUPID | Target field NUMBERSEQUENCEGROUPID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 75 | ORDERERPERSONNELNUMBER | Target field ORDERERPERSONNELNUMBER; business meaning requires confirmation. | Different | EM.[Personnel number] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>COALESCE(EM.[Personnel number], '000313') AS [ORDERERPERSONNELNUMBER] --PROVIDE NAMES FOR LOOKUP, default to Pascale Koning on NULL</code></pre> | <pre><code>COALESCE(EM.[Personnel number], '000274') AS [ORDERERPERSONNELNUMBER] --Default to Lukasz Serafin when NULL, MAYBE '000515' multiple employee records for Luke.</code></pre> | <pre><code>COALESCE(EM.[Personnel number], '000271') AS [ORDERERPERSONNELNUMBER] --NULL defaults to Tammy Abernathy</code></pre> | <pre><code>END AS [ORDERERPERSONNELNUMBER] --NULL defaults to Luke Serafin</code></pre> |
| 76 | OrderVendorSearch | Target field OrderVendorSearch; business meaning requires confirmation. | Different | h.[CompanyDef], h.[VendorNo], hc.[AccountingCode], vc.[AccountingCode], vm.VENDORACCOUNTNUMBER, vm.[VENDORSEARCHNAME] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>--,CONCAT(h.[CompanyDef], '-', h.[VendorNo])</code></pre> | <pre><code>--,CONCAT(h.[CompanyDef], '-', h.[VendorNo])</code></pre> | <pre><code>CONCAT(h.[CompanyDef], '-', h.[VendorNo])</code></pre> | <pre><code>--,CONCAT(vm.VENDORACCOUNTNUMBER], vm.[VENDORSEARCHNAME], hc.[AccountingCode], '-', vc.[AccountingCode])</code></pre> |
| 77 | ORDERVENDORACCOUNTNUMBER | Vendor Account | Different | vm.VENDORACCOUNTNUMBER, vm.[VENDORACCOUNTNUMBER] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>COALESCE(vm.[VENDORACCOUNTNUMBER], '') AS [ORDERVENDORACCOUNTNUMBER] --LOOKUP IN EXCEL EXTRACT</code></pre> | <pre><code>COALESCE(vm.[VENDORACCOUNTNUMBER], '') AS [ORDERVENDORACCOUNTNUMBER] --LOOKUP IN EXCEL EXTRACT</code></pre> | <pre><code>COALESCE(vm.[VENDORACCOUNTNUMBER], '') AS [ORDERVENDORACCOUNTNUMBER] --LOOKUP IN EXCEL EXTRACT</code></pre> | <pre><code>COALESCE(vm.VENDORACCOUNTNUMBER, '') AS [ORDERVENDORACCOUNTNUMBER] --LOOKUP IN EXCEL EXTRACT</code></pre> |
| 78 | OVERRIDESALESTAX | Target field OVERRIDESALESTAX; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>'No'</code></pre> | <pre><code>'No'</code></pre> | <pre><code>'No'</code></pre> | <pre><code>'No'</code></pre> |
| 79 | PAYMENTSCHEDULENAME | Target field PAYMENTSCHEDULENAME; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 80 | PAYMENTTERMSNAME-Lookup | Target field PAYMENTTERMSNAME; business meaning requires confirmation. | Different | None identified (constant, blank, or requires review) | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>END</code></pre> | <pre><code>END</code></pre> | <pre><code>END AS [PAYMENTTERMSNAME] --MUST BE MAPPED TO NET DAYS NOT DISCOUNT DAYS, NOT ALWAYS DEFAULT PAYMENT TERMS FROM VENDOR MASTER</code></pre> | <pre><code>END AS [PAYMENTTERMSNAME] --MUST BE MAPPED TO NET DAYS NOT DISCOUNT DAYS, NOT ALWAYS DEFAULT PAYMENT TERMS FROM VENDOR MASTER</code></pre> |
| 81 | PRICEVENDORGROUPCODE | Target field PRICEVENDORGROUPCODE; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 82 | PROJECTID | Target field PROJECTID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 83 | PURCHASEORDERHEADERCREATIONMETHOD | Target field PURCHASEORDERHEADERCREATIONMETHOD; business meaning requires confirmation. | Different | f.HNEWarehouseCode | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>END AS [PURCHASEORDERHEADERCREATIONMETHOD] --leave data as reference for import team</code></pre> | <pre><code>END AS [PURCHASEORDERHEADERCREATIONMETHOD] --leave data as reference for import team</code></pre> | <pre><code>END AS [PURCHASEORDERHEADERCREATIONMETHOD] --leave data as reference for import team</code></pre> | <pre><code>CASE WHEN NULLIF(f.HNEWarehouseCode, '') IS NULL THEN 'Drop Ship' ELSE 'Purchase' END AS [PURCHASEORDERHEADERCREATIONMETHOD] --leave data as reference for import team</code></pre> |
| 84 | PURCHASEORDERNAME | Target field PURCHASEORDERNAME; business meaning requires confirmation. | Different | h.PurchaseName, h.[PurchaseName], o.OrderID | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>h.[PurchaseName]</code></pre> | <pre><code>h.PurchaseName</code></pre> | <pre><code>h.[PurchaseName]</code></pre> | <pre><code>o.OrderID</code></pre> |
| 85 | PURCHASEORDERPOOLID | Target field PURCHASEORDERPOOLID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>'' AS [PURCHASEORDERPOOLID] -- EDI / Dropship - ADO 752 Purchase Pools - not required</code></pre> | <pre><code>'' AS [PURCHASEORDERPOOLID] -- EDI / Dropship - ADO 752 Purchase Pools - not required</code></pre> | <pre><code>'' AS [PURCHASEORDERPOOLID] -- EDI / Dropship - ADO 752 Purchase Pools - not required</code></pre> | <pre><code>'' AS [PURCHASEORDERPOOLID] -- EDI / Dropship - ADO 752 Purchase Pools - not required</code></pre> |
| 86 | PURCHASEORDERSTATUS | Target field PURCHASEORDERSTATUS; business meaning requires confirmation. | Different | os.StatusName | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>END</code></pre> | <pre><code>END AS [PURCHASEORDERSTATUS] --ALL VALUES SHOULD BE 'OPEN' ON OPEN PO HEADERS</code></pre> | <pre><code>END AS [PURCHASEORDERSTATUS] --ALL VALUES SHOULD BE 'OPEN' ON OPEN PO HEADERS</code></pre> | <pre><code>ELSE os.StatusName END</code></pre> |
| 87 | PURCHASEREBATEVENDORGROUPID | Target field PURCHASEREBATEVENDORGROUPID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 88 | REASONCODE | Target field REASONCODE; business meaning requires confirmation. | Different | None identified (constant, blank, or requires review) | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>''</code></pre> | <pre><code>'' AS [REASONCODE] --leave blank</code></pre> | <pre><code>'' AS [REASONCODE] --leave blank</code></pre> | <pre><code>''</code></pre> |
| 89 | REASONCOMMENT | Target field REASONCOMMENT; business meaning requires confirmation. | Different | None identified (constant, blank, or requires review) | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>''</code></pre> | <pre><code>'' AS [REASONCOMMENT] --move to [Notes] column, leave blank</code></pre> | <pre><code>'' AS [REASONCOMMENT] --move to [Notes] column, leave blank</code></pre> | <pre><code>'' AS [REASONCOMMENT] --LEAVE BLANK</code></pre> |
| 90 | REPLENISHMENTSERVICECATEGORYID | Target field REPLENISHMENTSERVICECATEGORYID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 91 | REPLENISHMENTWAREHOUSEID | Target field REPLENISHMENTWAREHOUSEID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 92 | REQUESTEDDELIVERYDATE | Requested Delivery Date | Different | a.RequestedArrivalDate, h.RequiredExpireDate, h.[RequiredExpireDate], o.RequestedArrivalDate, o.[RequestedArrivalDate] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>CAST(COALESCE(a.RequestedArrivalDate, h.RequiredExpireDate) AS DATETIME) AS [REQUESTEDDELIVERYDATE] --leave data as reference</code></pre> | <pre><code>CAST(COALESCE(o.RequestedArrivalDate, h.RequiredExpireDate) AS DATETIME) AS [REQUESTEDDELIVERYDATE] --leave data as reference</code></pre> | <pre><code>CAST(COALESCE(o.[RequestedArrivalDate], h.[RequiredExpireDate]) AS DATETIME) AS [REQUESTEDDELIVERYDATE] --leave data as reference</code></pre> | <pre><code>CAST(o.RequestedArrivalDate AS DATETIME) AS [REQUESTEDDELIVERYDATE] --leave data as reference</code></pre> |
| 93 | REQUESTEDSHIPDATE | Date/timestamp associated with requestedshipdate. | Different | a.RequestedShipDateFrom, h.RequiredExpireDate, h.[RequiredExpireDate], o.RequestedShipDateFrom, o.[RequestedShipDateFrom] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>CAST(COALESCE(a.RequestedShipDateFrom, h.RequiredExpireDate, '1900-01-01 00:00:00') AS DATETIME) AS [REQUESTEDSHIPDATE] --leave data as reference</code></pre> | <pre><code>CAST(COALESCE(o.RequestedShipDateFrom, h.RequiredExpireDate, '1900-01-01 00:00:00') AS DATETIME) AS [REQUESTEDSHIPDATE] --leave data as reference</code></pre> | <pre><code>CAST(COALESCE(o.[RequestedShipDateFrom], h.[RequiredExpireDate], '1900-01-01 00:00:00') AS DATETIME) AS [REQUESTEDSHIPDATE] --leave data as reference</code></pre> | <pre><code>CAST(o.RequestedShipDateFrom AS DATETIME) AS [REQUESTEDSHIPDATE] --leave data as reference</code></pre> |
| 94 | REQUESTERPERSONNELNUMBER | Target field REQUESTERPERSONNELNUMBER; business meaning requires confirmation. | Different | EM.[Personnel number] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>COALESCE(EM.[Personnel number], '000313') AS [REQUESTERPERSONNELNUMBER] --REQUIRED, map to PO creator, default to Pacale Koning 000313 on NULL</code></pre> | <pre><code>COALESCE(EM.[Personnel number], '000274') AS [REQUESTERPERSONNELNUMBER] --Default to Lukasz Serafin when NULL, MAYBE '000515' multiple employee records for Luke.</code></pre> | <pre><code>COALESCE(EM.[Personnel number], '000271') AS [REQUESTERPERSONNELNUMBER] --REQUIRED, map to PO creator. NULL defaults to Tammy Abernathy</code></pre> | <pre><code>COALESCE(EM.[Personnel number], '000274') AS [REQUESTERPERSONNELNUMBER] --REQUIRED, map to PO creator -Defaults to Luke Serafin on NULL</code></pre> |
| 95 | SALESTAXGROUPCODE | Target field SALESTAXGROUPCODE; business meaning requires confirmation. | Same | vm.SALESTAXGROUPCODE | <pre><code>fallback/mapping rule</code></pre> | <pre><code>COALESCE(vm.SALESTAXGROUPCODE, '')</code></pre> | <pre><code>COALESCE(vm.SALESTAXGROUPCODE, '')</code></pre> | <pre><code>COALESCE(vm.SALESTAXGROUPCODE, '')</code></pre> | <pre><code>COALESCE(vm.SALESTAXGROUPCODE, '')</code></pre> |
| 96 | SHIPCALENDARID | Target field SHIPCALENDARID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 97 | SHIPPINGCARRIERID | Target field SHIPPINGCARRIERID; business meaning requires confirmation. | Different | h.ShipVia, h.[ShipVia], vm.DEFAULTDELIVERYMODEID | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>h.ShipVia</code></pre> | <pre><code>h.ShipVia AS [SHIPPINGCARRIERID] --Assigned after confirmation, blank is ok</code></pre> | <pre><code>h.[ShipVia] AS [SHIPPINGCARRIERID] --Assigned after confirmation, blank is ok</code></pre> | <pre><code>COALESCE(vm.DEFAULTDELIVERYMODEID, '')</code></pre> |
| 98 | SHIPPINGCARRIERSERVICEGROUPID | Target field SHIPPINGCARRIERSERVICEGROUPID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 99 | SHIPPINGCARRIERSERVICEID | Target field SHIPPINGCARRIERSERVICEID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 100 | SPSACKDATE | Date/timestamp associated with spsackdate. | Different | None identified (constant, blank, or requires review) | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME)</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSACKDATE] --Blank is ok</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSACKDATE] --Blank is ok</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME)</code></pre> |
| 101 | SPSACKTYPE | Target field SPSACKTYPE; business meaning requires confirmation. | Different | None identified (constant, blank, or requires review) | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>''</code></pre> | <pre><code>'' AS [SPSACKTYPE] --Blank is ok</code></pre> | <pre><code>'' AS [SPSACKTYPE] --Blank is ok</code></pre> | <pre><code>''</code></pre> |
| 102 | SPSHEADERNOTE | Target field SPSHEADERNOTE; business meaning requires confirmation. | Different | None identified (constant, blank, or requires review) | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>''</code></pre> | <pre><code>'' AS [SPSHEADERNOTE] --Blank is ok</code></pre> | <pre><code>'' AS [SPSHEADERNOTE] --Blank is ok</code></pre> | <pre><code>''</code></pre> |
| 103 | SPSSCHEDDLVDATE | Date/timestamp associated with spsscheddlvdate. | Different | None identified (constant, blank, or requires review) | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME)</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSSCHEDDLVDATE] --Blank is ok</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSSCHEDDLVDATE] --Blank is ok</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME)</code></pre> |
| 104 | SPSSCHEDSHIPDATE | Date/timestamp associated with spsschedshipdate. | Different | None identified (constant, blank, or requires review) | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME)</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSSCHEDSHIPDATE] --Blank is ok</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME) AS [SPSSCHEDSHIPDATE] --Blank is ok</code></pre> | <pre><code>CAST('1900-01-01 00:00:00' AS DATETIME)</code></pre> |
| 105 | TAXEXEMPTNUMBER | Tax-exemption number. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 106 | TOTALDISCOUNTPERCENTAGE | Target field TOTALDISCOUNTPERCENTAGE; business meaning requires confirmation. | Different | a.[Percent], a.[TotalAllowances], pt.[DiscountPercent], t.[DiscountRate] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>COALESCE(a.[TotalAllowances] + t.[DiscountRate], 0)</code></pre> | <pre><code>'' AS [TOTALDISCOUNTPERCENTAGE] --system generated</code></pre> | <pre><code>'' AS [TOTALDISCOUNTPERCENTAGE] --system generated</code></pre> | <pre><code>COALESCE(pt.[DiscountPercent] + SUM(a.[Percent]), 0.000000)</code></pre> |
| 107 | TOTALDISCOUNTVENDORGROUPCODE | Target field TOTALDISCOUNTVENDORGROUPCODE; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 108 | TRADEENDCUSTOMERACCOUNT | Target field TRADEENDCUSTOMERACCOUNT; business meaning requires confirmation. | Different | cm.CUSTOMERACCOUNT, cm.[CUSTOMERACCOUNT], h.[ARDivisionNo], h.[CustomerNo] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>COALESCE(cm.[CUSTOMERACCOUNT], CONCAT(h.[ARDivisionNo], h.[CustomerNo]), '')</code></pre> | <pre><code>COALESCE(cm.[CUSTOMERACCOUNT], '')</code></pre> | <pre><code>COALESCE(cm.[CUSTOMERACCOUNT], '')</code></pre> | <pre><code>COALESCE(cm.CUSTOMERACCOUNT, '')</code></pre> |
| 109 | TRANSPORTATIONDOCUMENTLINEID | Target field TRANSPORTATIONDOCUMENTLINEID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 110 | TRANSPORTATIONMODEID | Target field TRANSPORTATIONMODEID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 111 | TRANSPORTATIONROUTEPLANID | Target field TRANSPORTATIONROUTEPLANID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 112 | TRANSPORTATIONTEMPLATEID | Target field TRANSPORTATIONTEMPLATEID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 113 | URL | Target field URL; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> | <pre><code>''</code></pre> |
| 114 | VENDORORDERREFERENCE | Target field VENDORORDERREFERENCE; business meaning requires confirmation. | Different | h.SalesOrderNo, h.[SalesOrderNo], o.[ARInvoiceNumber] | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>h.[SalesOrderNo]</code></pre> | <pre><code>h.SalesOrderNo</code></pre> | <pre><code>h.[SalesOrderNo]</code></pre> | <pre><code>COALESCE(o.[ARInvoiceNumber], '')</code></pre> |
| 115 | VENDORPAYMENTMETHODNAME | Target field VENDORPAYMENTMETHODNAME; business meaning requires confirmation. | Different | VM.DEFAULTVENDORPAYMENTMETHODNAME, vc.[OrderViaLC], vm.DEFAULTVENDORPAYMENTMETHODNAME | <pre><code>Variant-specific logic; see business-unit columns.</code></pre> | <pre><code>COALESCE(VM.DEFAULTVENDORPAYMENTMETHODNAME, '')</code></pre> | <pre><code>COALESCE(vm.DEFAULTVENDORPAYMENTMETHODNAME, '') AS [VENDORPAYMENTMETHODNAME] --from Vendor Master</code></pre> | <pre><code>COALESCE(vm.DEFAULTVENDORPAYMENTMETHODNAME, '') AS [VENDORPAYMENTMETHODNAME] --from Vendor Master</code></pre> | <pre><code>CASE WHEN vc.[OrderViaLC] = 1 THEN 'LC' ELSE 'Wire' END AS [VENDORPAYMENTMETHODNAME] --EXCEL EXPORT LOOKUP</code></pre> |
| 116 | VENDORPAYMENTMETHODSPECIFICATIONNAME | Target field VENDORPAYMENTMETHODSPECIFICATIONNAME; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>'' AS [VENDORPAYMENTMETHODSPECIFICATIONNAME] --EXCEL EXPORT LOOKUP</code></pre> | <pre><code>'' AS [VENDORPAYMENTMETHODSPECIFICATIONNAME] --EXCEL EXPORT LOOKUP</code></pre> | <pre><code>'' AS [VENDORPAYMENTMETHODSPECIFICATIONNAME] --EXCEL EXPORT LOOKUP</code></pre> | <pre><code>'' AS [VENDORPAYMENTMETHODSPECIFICATIONNAME] --EXCEL EXPORT LOOKUP</code></pre> |
| 117 | VENDORPOSTINGPROFILEID | Target field VENDORPOSTINGPROFILEID; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>'GEN'</code></pre> | <pre><code>'GEN'</code></pre> | <pre><code>'GEN'</code></pre> | <pre><code>'GEN'</code></pre> |
| 118 | VENDORTRANSACTIONSETTLEMENTTYPE | Target field VENDORTRANSACTIONSETTLEMENTTYPE; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>hardcoded constant/default</code></pre> | <pre><code>'None'</code></pre> | <pre><code>'None'</code></pre> | <pre><code>'None'</code></pre> | <pre><code>'None'</code></pre> |
| 119 | VendorNo | Target-template field not located in SQL aliases; business meaning requires confirmation. | Same | None identified (constant, blank, or requires review) | <pre><code>direct source or mapping value</code></pre> | <pre><code>NOT FOUND AS SQL ALIAS</code></pre> | <pre><code>NOT FOUND AS SQL ALIAS</code></pre> | <pre><code>NOT FOUND AS SQL ALIAS</code></pre> | <pre><code>NOT FOUND AS SQL ALIAS</code></pre> |

## CASE blocks and mapping logic

CASE blocks are grouped by target field, with each business-unit implementation shown together.
### CASHDISCOUNTCODE

Logic comparison: Different across displayed variants.

#### HMT — SQL alias: CASHDISCOUNTCODE

```sql
CASE
    WHEN h.[TermsCode] IN ('09', '92') THEN 'DISC001'
    WHEN h.[TermsCode] IN ('02', '03') THEN 'DISC002'
    WHEN h.[TermsCode] IN ('33') THEN 'DISC005'
    ELSE '' END
```

#### VSE — SQL alias: CASHDISCOUNTCODE

```sql
CASE
    WHEN pt.PaymentTermID IN ('15', '1035') THEN 'DISC001'
    WHEN pt.PaymentTermID IN ('1085', '1078') THEN 'DISC017'
    ELSE '' END
```

### CASHDISCOUNTPERCENTAGE

Logic comparison: Same across displayed variants.

#### VSE — SQL alias: CASHDISCOUNTPERCENTAGE

```sql
CASE
    WHEN pt.PaymentTermID IN ('15', '1035', '1078', '1085') THEN pt.[DiscountPercent]
    ELSE 0 END
```

### DEFAULTRECEIVINGSITEID

Logic comparison: Same across displayed variants.

#### HMT — SQL alias: DEFAULTRECEIVINGSITEID

```sql
CASE
    WHEN h.[CompanyDef] ='D2C' THEN
CASE
    WHEN h.[WarehouseCode] IN ('TMP') THEN 'CGA'
    WHEN h.[WarehouseCode] = 'DSW' THEN 'DSO'
    ELSE h.[WarehouseCode]
END ELSE
CASE
    WHEN h.[WarehouseCode] IN ('000', 'AIM', 'MIL') THEN 'CGA'
    WHEN h.[WarehouseCode] IN ('RET', 'TMP', 'GAR') THEN 'SAV'
    WHEN h.[WarehouseCode] IN ('BEL', 'TRI', 'DSW') THEN 'DSO'
    ELSE h.[WarehouseCode]
END END
```

### DEFAULTRECEIVINGWAREHOUSEID

Logic comparison: Same across displayed variants.

#### HMT — SQL alias: DEFAULTRECEIVINGWAREHOUSEID

```sql
CASE
    WHEN h.[CompanyDef] = 'D2C' THEN
CASE
    WHEN h.[WarehouseCode] = 'TMP' THEN 'CGA'
    ELSE h.[WarehouseCode]
END ELSE
CASE
    WHEN h.[WarehouseCode] IN ('TMP', 'RET', 'GAR') THEN 'SAV'
    WHEN h.[WarehouseCode] IN ('000', 'AIM', 'MIL') THEN 'CGA'
    WHEN h.[WarehouseCode] IN ('BEL', 'TRI') THEN 'DSW'
    ELSE h.[WarehouseCode]
END END
```

### DELIVERYADDRESSZIPCODE

Logic comparison: Different across displayed variants.

#### HMT — SQL alias: DELIVERYADDRESSZIPCODE

```sql
CASE
    WHEN h.[ShipToCountryCode] IN ('USA', 'US') THEN LEFT(h.[ShipToZipCode], 5)
    ELSE h.[ShipToZipCode] END
```

#### HSB — SQL alias: DELIVERYADDRESSZIPCODE

```sql
CASE
    WHEN h.[ShipToCountryCode] IN ('USA', 'US') THEN LEFT(h.[ShipToZipCode], 5)
    ELSE h.[ShipToZipCode] END
```

#### VSE — SQL alias: DELIVERYADDRESSZIPCODE

```sql
CASE
    WHEN c.CountryCode3 = 'USA' THEN LEFT(f.PostalCode, 5)
    ELSE f.PostalCode END
```

### ISDELIVEREDDIRECTLY

Logic comparison: Different across displayed variants.

#### HMT — SQL alias: ISDELIVEREDDIRECTLY

```sql
CASE
    WHEN h.[WarehouseCode] = 'DSW' THEN 'Yes'
    ELSE 'No' END
```

#### HSB — SQL alias: ISDELIVEREDDIRECTLY

```sql
CASE
    WHEN h.[WarehouseCode] = 'DSW' THEN 'Yes'
    ELSE 'No' END
```

#### VSE — SQL alias: ISDELIVEREDDIRECTLY

```sql
CASE
    WHEN cc.IsAVertexCompany <> 1 THEN 'Yes'
    ELSE 'No' END
```

### ORDERERPERSONNELNUMBER

Logic comparison: Same across displayed variants.

#### VSE — SQL alias: ORDERERPERSONNELNUMBER

```sql
CASE
    WHEN o.[CreatedBy] = 'Magellan' THEN '000274'
    WHEN o.[CreatedBy] = 'SPSOrderImport' THEN '000460'
    ELSE COALESCE(EM.[Personnel number], '000274') END
```

### OrderVendorSearch

Logic comparison: Same across displayed variants.

#### VSE — SQL alias: OrderVendorSearch

```sql
CASE
    WHEN o.[CreatedBy] = 'Magellan' THEN '000274'
    WHEN o.[CreatedBy] = 'SPSOrderImport' THEN '000460'
    ELSE COALESCE(EM.[Personnel number], '000274')
END AS [ORDERERPERSONNELNUMBER] --NULL defaults to Luke Serafin --,CONCAT(vm.VENDORACCOUNTNUMBER], vm.[VENDORSEARCHNAME], hc.[AccountingCode], '-', vc.[AccountingCode])
```

### PAYMENTTERMSNAME-Lookup

Logic comparison: Different across displayed variants.

#### HMT — SQL alias: PAYMENTTERMSNAME

```sql
CASE
    WHEN h.CompanyDef = 'D2C' THEN
CASE
    WHEN h.TermsCode IN ('00', '01', '20') THEN '01'
    WHEN h.TermsCode IN ('99') THEN '02'
    WHEN h.TermsCode IN ('07') THEN '07'
    WHEN h.TermsCode IN ('10') THEN '10'
    WHEN h.TermsCode IN ('15') THEN '15'
    WHEN h.TermsCode IN ('30') THEN '30'
    WHEN h.TermsCode IN ('60') THEN '60' END
    WHEN h.CompanyDef = 'HNE' THEN
CASE
    WHEN h.TermsCode IN ('01') THEN '01'
    WHEN h.TermsCode IN ('99') THEN '02'
    WHEN h.TermsCode IN ('07', '09') THEN '07'
    WHEN h.TermsCode IN ('10') THEN '10'
    WHEN h.TermsCode IN ('15') THEN '15'
    WHEN h.TermsCode IN ('20') THEN '21'
    WHEN h.TermsCode IN ('00', '30', '33') THEN '30'
    WHEN h.TermsCode IN ('60') THEN '60'
    WHEN h.TermsCode IN ('90') THEN '90' END
    WHEN h.CompanyDef = 'MET' THEN
CASE
    WHEN h.TermsCode IN ('00', '01', '04') THEN '01'
    WHEN h.TermsCode IN ('37', '98', '99') THEN '02'
    WHEN h.TermsCode IN ('07', '92') THEN '07'
    WHEN h.TermsCode IN ('02', '10') THEN '10'
    WHEN h.TermsCode IN ('15') THEN '15'
    WHEN h.TermsCode IN ('20') THEN '21'
    WHEN h.TermsCode IN ('30', '31') THEN '30'
    WHEN h.TermsCode IN ('45') THEN '45'
    WHEN h.TermsCode IN ('03', '60', '61') THEN '60'
    WHEN h.TermsCode IN ('90') THEN '90' END
    WHEN h.CompanyDef = 'TEK' THEN
CASE
    WHEN h.TermsCode IN ('00', '98') THEN '01'
    WHEN h.TermsCode IN ('07', '92') THEN '07'
    WHEN h.TermsCode IN ('10') THEN '10'
    WHEN h.TermsCode IN ('15') THEN '15'
    WHEN h.TermsCode IN ('20') THEN '21'
    WHEN h.TermsCode IN ('30') THEN '30'
    WHEN h.TermsCode IN ('45') THEN '45'
    WHEN h.TermsCode IN ('60', '61', '99') THEN '60'
    WHEN h.TermsCode IN ('90') THEN '90' END
    ELSE '' END
```

#### HSB — SQL alias: PAYMENTTERMSNAME

```sql
CASE
    WHEN h.[TermsCode] IN ('00', '01') THEN '01'  --DON'T ASSUME AND CHANGE, GET MAPPED TERMS FROM SAGE TO D365 FOR DISSIMILAR VALUES
    WHEN h.[TermsCode] IN ('30', '31') THEN '30'
    WHEN h.[TermsCode] = '60' THEN '60'
    ELSE h.[TermsCode] END
```

#### VSE — SQL alias: PAYMENTTERMSNAME

```sql
CASE
    WHEN pt.PaymentTermID = '1094' THEN '15'  --DON'T ASSUME AND CHANGE, GET MAPPED TERMS FROM SAGE TO D365 FOR DISSIMILAR VALUES
    WHEN pt.PaymentTermID = '1042' THEN '60'
    WHEN pt.PaymentTermID = '9' THEN '01'
    ELSE '' END
```

### PURCHASEORDERHEADERCREATIONMETHOD

Logic comparison: Different across displayed variants.

#### HMT — SQL alias: PURCHASEORDERHEADERCREATIONMETHOD

```sql
CASE
    WHEN op.OrderType = 'S' THEN 'Purchase'
    WHEN op.OrderType = 'D' THEN 'Drop Ship'
    WHEN op.OrderType = 'M' THEN 'Master'
    WHEN op.OrderType = 'R' THEN 'Repeating'
    WHEN op.OrderType = 'X' THEN 'Material Requisition' END
```

#### HSB — SQL alias: PURCHASEORDERHEADERCREATIONMETHOD

```sql
CASE
    WHEN op.[OrderType] = 'S' THEN 'Purchase'
    WHEN op.[OrderType] = 'D' THEN 'Drop Ship'
    WHEN op.[OrderType] = 'M' THEN 'Master'
    WHEN op.[OrderType] = 'R' THEN 'Repeating'
    WHEN op.[OrderType] = 'X' THEN 'Material Requisition' END
```

#### VSE — SQL alias: PURCHASEORDERHEADERCREATIONMETHOD

```sql
CASE
    WHEN NULLIF(f.HNEWarehouseCode, '') IS NULL THEN 'Drop Ship'
    ELSE 'Purchase' END
```

### PURCHASEORDERSTATUS

Logic comparison: Different across displayed variants.

#### HMT — SQL alias: PURCHASEORDERSTATUS

```sql
CASE
    WHEN op.OrderStatus = 'N' THEN 'Open'
    WHEN op.OrderStatus = 'O' THEN 'Open'
    WHEN op.OrderStatus = 'B' THEN 'Open'
    WHEN op.OrderStatus = 'C' THEN 'Change'
    WHEN op.OrderStatus = 'X' THEN 'Complete' END
```

#### HSB — SQL alias: PURCHASEORDERSTATUS

```sql
CASE
    WHEN op.[OrderStatus] = 'N' THEN 'Open'
    WHEN op.[OrderStatus] = 'O' THEN 'Open'
    WHEN op.[OrderStatus] = 'B' THEN 'Open'
    WHEN op.[OrderStatus] = 'C' THEN 'Change'
    WHEN op.[OrderStatus] = 'X' THEN 'Complete' END
```

#### VSE — SQL alias: PURCHASEORDERSTATUS

```sql
CASE
    WHEN os.StatusName IN ('Draft', 'Pending Approval') THEN 'New'
    WHEN os.StatusName IN ('Approved', 'Vendor Notified', 'In Production', 'Cargo-Ready', 'Shipped') THEN 'Open'
    WHEN os.StatusName IN ('On Hold') THEN 'Hold'
    ELSE os.StatusName END
```

### VENDORPAYMENTMETHODNAME

Logic comparison: Same across displayed variants.

#### VSE — SQL alias: VENDORPAYMENTMETHODNAME

```sql
CASE
    WHEN vc.[OrderViaLC] = 1 THEN 'LC'
    ELSE 'Wire' END
```


## Joins

### Mermaid ER diagrams

The ER model is split into focused views to keep the relationships readable. Business-unit differences and exact join conditions remain in the Join evidence table below.

#### Core transaction relationships

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontSize":"14px"},"er":{"layoutDirection":"TB","minEntityWidth":170,"minEntityHeight":80,"entityPadding":12,"diagramPadding":25,"useMaxWidth":true}}}%%
erDiagram
    IHOPs_dbo_Order }o--o| IHOPs_dbo_OrderAllowanceAdjustment : "LEFT JOIN"
    IHOPs_dbo_Order }o--o| iHOPS_OrderStatus : "LEFT JOIN"
    ASP_PO_PurchaseOrderHeader }o--o| Tableau_PO_PurchaseOrderHistoryDetail : "LEFT JOIN"
    ASP_PO_PurchaseOrderHeader ||--o{ IHOPs_dbo_Order : "INNER JOIN"
    ASP_PO_PurchaseOrderHeader ||--o{ IHOPs_dbo_OrderAllowanceAdjustment : "INNER JOIN"
    D2C_PO_PurchaseOrderHeader }o--o| Tableau_PO_PurchaseOrderHistoryDetail : "LEFT JOIN"
    D2C_PO_PurchaseOrderHeader }o--o| IHOPs_dbo_Order : "LEFT JOIN"
    D2C_PO_PurchaseOrderHeader }o--o| IHOPs_dbo_OrderAllowanceAdjustment : "LEFT JOIN"
    HSB_PO_PurchaseOrderHeader }o--o| Tableau_PO_PurchaseOrderHistoryDetail : "LEFT JOIN"
    HSB_PO_PurchaseOrderHeader }o--o| IHOPs_dbo_Order : "LEFT JOIN"
    HSB_PO_PurchaseOrderHeader }o--o| IHOPs_dbo_OrderAllowanceAdjustment : "LEFT JOIN"

    Tableau_PO_PurchaseOrderHistoryDetail {
        string alias_d
    }
    IHOPs_dbo_Order {
        string alias_o
    }
    IHOPs_dbo_OrderAllowanceAdjustment {
        string alias_a
    }
    ASP_PO_PurchaseOrderHeader {
        string alias_WHERE
    }
    D2C_PO_PurchaseOrderHeader {
        string alias_WHERE
    }
    HSB_PO_PurchaseOrderHeader {
        string alias_WHERE
    }
    iHOPS_OrderStatus {
        string alias_os
    }
```

#### Mapping and reference relationships

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontSize":"14px"},"er":{"layoutDirection":"TB","minEntityWidth":170,"minEntityHeight":80,"entityPadding":12,"diagramPadding":25,"useMaxWidth":true}}}%%
erDiagram
    IHOPs_dbo_Order }o--o| Reports_CustomerMap : "LEFT JOIN"
    IHOPs_dbo_Order }o--o| Reports_EmployeeMap : "LEFT JOIN"
    IHOPs_dbo_Order }o--o| Reports_VendorMap : "LEFT JOIN"
    IHOPs_dbo_Order }o--o| MAS_VSE_dbo_AP_Vendor : "LEFT JOIN"
    IHOPs_dbo_Order }o--o| MAS_VSE_dbo_AR_Customer : "LEFT JOIN"
    IHOPs_dbo_Order }o--o| iHOPS_Company : "LEFT JOIN"
    IHOPs_dbo_Order }o--o| iHOPS_Country : "LEFT JOIN"
    IHOPs_dbo_Order }o--o| iHOPS_CountryStateProvince : "LEFT JOIN"
    IHOPs_dbo_Order }o--o| iHOPS_FinalDestination : "LEFT JOIN"
    IHOPs_dbo_Order }o--o| iHOPS_PaymentTerm : "LEFT JOIN"

    Reports_CustomerMap {
        string alias_cm
    }
    Reports_EmployeeMap {
        string alias_EM
    }
    Reports_VendorMap {
        string alias_vm
    }
    IHOPs_dbo_Order {
        string alias_o
    }
    MAS_VSE_dbo_AP_Vendor {
        string alias_apv
    }
    MAS_VSE_dbo_AR_Customer {
        string alias_arc
    }
    iHOPS_Company {
        string alias_cc
    }
    iHOPS_Country {
        string alias_vy
    }
    iHOPS_CountryStateProvince {
        string alias_vs
    }
    iHOPS_FinalDestination {
        string alias_f
    }
    iHOPS_PaymentTerm {
        string alias_pt
    }
```

#### Additional mapping and reference relationships (1)

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontSize":"14px"},"er":{"layoutDirection":"TB","minEntityWidth":170,"minEntityHeight":80,"entityPadding":12,"diagramPadding":25,"useMaxWidth":true}}}%%
erDiagram
    ASP_PO_PurchaseOrderHeader }o--o| Reports_CustomerMap : "LEFT JOIN"
    ASP_PO_PurchaseOrderHeader }o--o| Reports_EmployeeMap : "LEFT JOIN"
    ASP_PO_PurchaseOrderHeader }o--o| Reports_SY_User : "LEFT JOIN"
    ASP_PO_PurchaseOrderHeader }o--o| Reports_VendorMap : "LEFT JOIN"
    ASP_PO_PurchaseOrderHeader }o--o| Tableau_AP_TermsCode : "LEFT JOIN"
    ASP_PO_PurchaseOrderHeader }o--o| Tableau_AP_Vendor : "LEFT JOIN"
    ASP_PO_PurchaseOrderHeader }o--o| Tableau_ForeignExchangeRate : "LEFT OUTER JOIN"
    D2C_PO_PurchaseOrderHeader }o--o| Reports_CustomerMap : "LEFT JOIN"
    D2C_PO_PurchaseOrderHeader }o--o| Reports_EmployeeMap : "LEFT JOIN"
    D2C_PO_PurchaseOrderHeader }o--o| Reports_SY_User : "LEFT JOIN"

    Reports_CustomerMap {
        string alias_cm
    }
    Reports_EmployeeMap {
        string alias_EM
    }
    Reports_SY_User {
        string alias_u
    }
    Reports_VendorMap {
        string alias_vm
    }
    Tableau_AP_TermsCode {
        string alias_t
    }
    Tableau_AP_Vendor {
        string alias_v
    }
    Tableau_ForeignExchangeRate {
        string alias_FXR
    }
    ASP_PO_PurchaseOrderHeader {
        string alias_WHERE
    }
    D2C_PO_PurchaseOrderHeader {
        string alias_WHERE
    }
```

#### Additional mapping and reference relationships (2)

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontSize":"14px"},"er":{"layoutDirection":"TB","minEntityWidth":170,"minEntityHeight":80,"entityPadding":12,"diagramPadding":25,"useMaxWidth":true}}}%%
erDiagram
    D2C_PO_PurchaseOrderHeader }o--o| Reports_VendorMap : "LEFT JOIN"
    D2C_PO_PurchaseOrderHeader }o--o| Tableau_AP_TermsCode : "LEFT JOIN"
    D2C_PO_PurchaseOrderHeader }o--o| Tableau_AP_Vendor : "LEFT JOIN"
    HSB_PO_PurchaseOrderHeader }o--o| Reports_CustomerMap : "LEFT JOIN"
    HSB_PO_PurchaseOrderHeader }o--o| Reports_EmployeeMap : "LEFT JOIN"
    HSB_PO_PurchaseOrderHeader }o--o| Reports_VendorMap : "LEFT JOIN"
    HSB_PO_PurchaseOrderHeader }o--o| Tableau_AP_TermsCode : "LEFT JOIN"
    HSB_PO_PurchaseOrderHeader }o--o| Tableau_AP_Vendor : "LEFT JOIN"
    HSB_PO_PurchaseOrderHeader }o--o| Tableau_ForeignExchangeRate : "LEFT OUTER JOIN"

    Reports_CustomerMap {
        string alias_cm
    }
    Reports_EmployeeMap {
        string alias_EM
    }
    Reports_VendorMap {
        string alias_vm
    }
    Tableau_AP_TermsCode {
        string alias_t
    }
    Tableau_AP_Vendor {
        string alias_v
    }
    Tableau_ForeignExchangeRate {
        string alias_FXR
    }
    D2C_PO_PurchaseOrderHeader {
        string alias_WHERE
    }
    HSB_PO_PurchaseOrderHeader {
        string alias_WHERE
    }
```
### ER relationship column details

| Relationship | Join columns or expression | Variants | Join type |
|---|---|---|---|
| `[IHOPs].[dbo].[Order]` → `[HMTXReportsDev].[dbo].[CustomerMap]` | `CONCAT(cc.[MASDivisionCode], cc.[AccountingCode]) = cm.[Sage CustomerNo] OR cc.[AccountingCode] = cm.[Sage CustomerNo]` | VSE | `LEFT JOIN` |
| `[IHOPs].[dbo].[Order]` → `[HMTXReportsDev].[dbo].[EmployeeMap]` | `o.CreatedBy = EM.iHOPSUserKey` | VSE | `LEFT JOIN` |
| `[IHOPs].[dbo].[Order]` → `[HMTXReportsDev].[dbo].[VendorMap]` | `CONCAT(hc.[AccountingCode], '-', vc.[AccountingCode]) = vm.[SageVendor]` | VSE | `LEFT JOIN` |
| `[IHOPs].[dbo].[Order]` → `[IHOPs].[dbo].[OrderAllowanceAdjustment]` | `o.[OrderID] = a.[OrderID] AND a.[IsApplied] = 1 AND a.[AmountAppliesTo] = 'V'` | VSE | `LEFT JOIN` |
| `[IHOPs].[dbo].[Order]` → `[MAS_VSE].[dbo].[AP_Vendor]` | `vc.AccountingCode = apv.VendorNo` | VSE | `LEFT JOIN` |
| `[IHOPs].[dbo].[Order]` → `[MAS_VSE].[dbo].[AR_Customer]` | `cc.AccountingCode = arc.CustomerNo` | VSE | `LEFT JOIN` |
| `[IHOPs].[dbo].[Order]` → `[iHOPS].[dbo].[Company]` | `o.VertexCompanyID = hc.CompanyID`<br>`o.VendorID = vc.CompanyID`<br>`o.CustomerID = cc.CompanyID` | VSE | `LEFT JOIN` |
| `[IHOPs].[dbo].[Order]` → `[iHOPS].[dbo].[CountryStateProvince]` | `f.[StateProvinceID] = s.[StateProvinceID]`<br>`vc.[StateProvinceID] = vs.[StateProvinceID]` | VSE | `LEFT JOIN` |
| `[IHOPs].[dbo].[Order]` → `[iHOPS].[dbo].[Country]` | `f.[CountryID] = c.[CountryID]`<br>`vc.[CountryID] = vy.[CountryID]` | VSE | `LEFT JOIN` |
| `[IHOPs].[dbo].[Order]` → `[iHOPS].[dbo].[FinalDestination]` | `o.[FinalDestinationID] = f.[FinalDestinationID]` | VSE | `LEFT JOIN` |
| `[IHOPs].[dbo].[Order]` → `[iHOPS].[dbo].[OrderStatus]` | `o.[OrderStatusID] = os.[OrderStatusID]` | VSE | `LEFT JOIN` |
| `[IHOPs].[dbo].[Order]` → `[iHOPS].[dbo].[PaymentTerm]` | `o.[PaymentTermID] = pt.[PaymentTermID]` | VSE | `LEFT JOIN` |
| `[MAS_ASP].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXReportsDev].[dbo].[CustomerMap]` | `CONCAT(h.[ARDivisionNo], h.[CustomerNo]) = cm.[Sage CustomerNo] OR h.[CustomerNo] = cm.[Sage CustomerNo]` | ABV | `LEFT JOIN` |
| `[MAS_ASP].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXReportsDev].[dbo].[EmployeeMap]` | `h.UserCreatedKey = EM.SageUserKey` | ABV | `LEFT JOIN` |
| `[MAS_ASP].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXReportsDev].[dbo].[SY_User]` | `h.[UserCreatedKey] = u.[UserKey]` | ABV | `LEFT JOIN` |
| `[MAS_ASP].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXReportsDev].[dbo].[VendorMap]` | `CONCAT(h.[CompanyDef], '-', h.[VendorNo]) = vm.[SageVendor]` | ABV | `LEFT JOIN` |
| `[MAS_ASP].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXTableau].[dbo].[AP_TermsCode]` | `h.[CompanyDef] = t.[CompanyDef] AND h.[TermsCode] = t.[TermsCode]` | ABV | `LEFT JOIN` |
| `[MAS_ASP].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXTableau].[dbo].[AP_Vendor]` | `h.[CompanyDef] = v.[CompanyDef] AND h.[APDivisionNo] = v.[APDivisionNo] AND h.[VendorNo] = v.[VendorNo]` | ABV | `LEFT JOIN` |
| `[MAS_ASP].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXTableau].[dbo].[ForeignExchangeRate]` | `FXR.FiscalMonth = MONTH(h.PurchaseOrderDate) AND FXR.FiscalYear = YEAR(h.PurchaseOrderDate) AND FXR.FromCurrencyCode = CASE WHEN h.CompanyDef = 'ASP' THEN 'EUR' WHEN h.CompanyDef = 'HSB' THEN 'CAD' END` | ABV | `LEFT OUTER JOIN` |
| `[MAS_ASP].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXTableau].[dbo].[PO_PurchaseOrderHistoryDetail]` | `h.[CompanyDef] = d.[CompanyDef] AND h.[PurchaseOrderNo] = d.[PurchaseOrderNo]` | ABV | `LEFT JOIN` |
| `[MAS_ASP].[dbo].[PO_PurchaseOrderHeader]` → `[IHOPs].[dbo].[OrderAllowanceAdjustment]` | `o.[OrderID] = a.[OrderID] AND a.[IsApplied] = 1 AND a.[AmountAppliesTo] = 'V'` | ABV | `INNER JOIN` |
| `[MAS_ASP].[dbo].[PO_PurchaseOrderHeader]` → `[IHOPs].[dbo].[Order]` | `h.[PurchaseOrderNo] = o.[ARInvoiceNumber]` | ABV | `INNER JOIN` |
| `[MAS_D2C].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXReportsDev].[dbo].[CustomerMap]` | `CONCAT(h.ARDivisionNo, h.CustomerNo) = cm.[Sage CustomerNo] OR h.CustomerNo = cm.[Sage CustomerNo]` | HMT | `LEFT JOIN` |
| `[MAS_D2C].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXReportsDev].[dbo].[EmployeeMap]` | `h.UserCreatedKey = EM.SageUserKey` | HMT | `LEFT JOIN` |
| `[MAS_D2C].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXReportsDev].[dbo].[SY_User]` | `h.UserCreatedKey = u.UserKey` | HMT | `LEFT JOIN` |
| `[MAS_D2C].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXReportsDev].[dbo].[VendorMap]` | `CONCAT(h.CompanyDef, '-', h.VendorNo) = vm.SageVendor` | HMT | `LEFT JOIN` |
| `[MAS_D2C].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXTableau].[dbo].[AP_TermsCode]` | `h.CompanyDef = t.CompanyDef AND h.TermsCode = t.TermsCode` | HMT | `LEFT JOIN` |
| `[MAS_D2C].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXTableau].[dbo].[AP_Vendor]` | `h.CompanyDef = v.CompanyDef AND h.APDivisionNo = v.APDivisionNo AND h.VendorNo = v.VendorNo` | HMT | `LEFT JOIN` |
| `[MAS_D2C].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXTableau].[dbo].[PO_PurchaseOrderHistoryDetail]` | `h.CompanyDef = d.CompanyDef AND h.PurchaseOrderNo = d.PurchaseOrderNo` | HMT | `LEFT JOIN` |
| `[MAS_D2C].[dbo].[PO_PurchaseOrderHeader]` → `[IHOPs].[dbo].[OrderAllowanceAdjustment]` | `o.OrderID = a.OrderID AND a.IsApplied = 1 AND a.AmountAppliesTo = 'V'` | HMT | `LEFT JOIN` |
| `[MAS_D2C].[dbo].[PO_PurchaseOrderHeader]` → `[IHOPs].[dbo].[Order]` | `h.PurchaseOrderNo = o.ARInvoiceNumber` | HMT | `LEFT JOIN` |
| `[MAS_HSB].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXReportsDev].[dbo].[CustomerMap]` | `CONCAT(h.[ARDivisionNo], h.[CustomerNo]) = cm.[Sage CustomerNo] OR h.[CustomerNo] = cm.[Sage CustomerNo]` | HSB | `LEFT JOIN` |
| `[MAS_HSB].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXReportsDev].[dbo].[EmployeeMap]` | `h.UserCreatedKey = EM.SageUserKey` | HSB | `LEFT JOIN` |
| `[MAS_HSB].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXReportsDev].[dbo].[VendorMap]` | `CONCAT(h.[CompanyDef], '-', h.[VendorNo]) = vm.[SageVendor]` | HSB | `LEFT JOIN` |
| `[MAS_HSB].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXTableau].[dbo].[AP_TermsCode]` | `h.[CompanyDef] = t.[CompanyDef] AND h.[TermsCode] = t.[TermsCode]` | HSB | `LEFT JOIN` |
| `[MAS_HSB].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXTableau].[dbo].[AP_Vendor]` | `h.[CompanyDef] = v.[CompanyDef] AND h.[APDivisionNo] = v.[APDivisionNo] AND h.[VendorNo] = v.[VendorNo]` | HSB | `LEFT JOIN` |
| `[MAS_HSB].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXTableau].[dbo].[ForeignExchangeRate]` | `FXR.FiscalMonth = MONTH(h.PurchaseOrderDate) AND FXR.FiscalYear = YEAR(h.PurchaseOrderDate) AND FXR.FromCurrencyCode = CASE WHEN h.CompanyDef = 'ASP' THEN 'EUR' WHEN h.CompanyDef = 'HSB' THEN 'CAD' END` | HSB | `LEFT OUTER JOIN` |
| `[MAS_HSB].[dbo].[PO_PurchaseOrderHeader]` → `[HMTXTableau].[dbo].[PO_PurchaseOrderHistoryDetail]` | `h.[CompanyDef] = d.[CompanyDef] AND h.[PurchaseOrderNo] = d.[PurchaseOrderNo]` | HSB | `LEFT JOIN` |
| `[MAS_HSB].[dbo].[PO_PurchaseOrderHeader]` → `[IHOPs].[dbo].[OrderAllowanceAdjustment]` | `o.[OrderID] = a.[OrderID] AND a.[IsApplied] = 1 AND a.[AmountAppliesTo] = 'V'` | HSB | `LEFT JOIN` |
| `[MAS_HSB].[dbo].[PO_PurchaseOrderHeader]` → `[IHOPs].[dbo].[Order]` | `h.[PurchaseOrderNo] = o.[ARInvoiceNumber]` | HSB | `LEFT JOIN` |

### Join evidence by business unit

This table is the detailed SQL evidence behind the Mermaid relationships. Conditions are shown as SQL; source objects and aliases are taken from each business-unit script.

| Business unit | Source object | Alias | Join type | Join condition |
|---|---|---|---|---|
| ABV | [IHOPs].[dbo].[Order] | o | INNER JOIN | <pre><code class="language-sql">h.[PurchaseOrderNo] = o.[ARInvoiceNumber]</code></pre> |
| ABV | [IHOPs].[dbo].[OrderAllowanceAdjustment] | a | INNER JOIN | <pre><code class="language-sql">o.[OrderID] = a.[OrderID] AND a.[IsApplied] = 1 AND a.[AmountAppliesTo] = 'V'</code></pre> |
| ABV | [HMTXTableau].[dbo].[PO_PurchaseOrderHistoryDetail] | d | LEFT JOIN | <pre><code class="language-sql">h.[CompanyDef] = d.[CompanyDef] AND h.[PurchaseOrderNo] = d.[PurchaseOrderNo]</code></pre> |
| ABV | [HMTXTableau].[dbo].[AP_TermsCode] | t | LEFT JOIN | <pre><code class="language-sql">h.[CompanyDef] = t.[CompanyDef] AND h.[TermsCode] = t.[TermsCode]</code></pre> |
| ABV | [HMTXTableau].[dbo].[AP_Vendor] | v | LEFT JOIN | <pre><code class="language-sql">h.[CompanyDef] = v.[CompanyDef] AND h.[APDivisionNo] = v.[APDivisionNo] AND h.[VendorNo] = v.[VendorNo]</code></pre> |
| ABV | [HMTXReportsDev].[dbo].[VendorMap] | vm | LEFT JOIN | <pre><code class="language-sql">CONCAT(h.[CompanyDef], '-', h.[VendorNo]) = vm.[SageVendor]</code></pre> |
| ABV | [HMTXReportsDev].[dbo].[CustomerMap] | cm | LEFT JOIN | <pre><code class="language-sql">CONCAT(h.[ARDivisionNo], h.[CustomerNo]) = cm.[Sage CustomerNo] OR h.[CustomerNo] = cm.[Sage CustomerNo]</code></pre> |
| ABV | [HMTXReportsDev].[dbo].[SY_User] | u | LEFT JOIN | <pre><code class="language-sql">h.[UserCreatedKey] = u.[UserKey]</code></pre> |
| ABV | [HMTXReportsDev].[dbo].[EmployeeMap] | EM | LEFT JOIN | <pre><code class="language-sql">h.UserCreatedKey = EM.SageUserKey</code></pre> |
| ABV | [HMTXTableau].[dbo].[ForeignExchangeRate] | FXR | LEFT OUTER JOIN | <pre><code class="language-sql">FXR.FiscalMonth = MONTH(h.PurchaseOrderDate) AND FXR.FiscalYear = YEAR(h.PurchaseOrderDate) AND FXR.FromCurrencyCode = CASE WHEN h.CompanyDef = 'ASP' THEN 'EUR' WHEN h.CompanyDef = 'HSB' THEN 'CAD' END</code></pre> |
| HMT | [HMTXTableau].[dbo].[PO_PurchaseOrderHistoryDetail] | d | LEFT JOIN | <pre><code class="language-sql">h.CompanyDef = d.CompanyDef AND h.PurchaseOrderNo = d.PurchaseOrderNo</code></pre> |
| HMT | [HMTXTableau].[dbo].[AP_TermsCode] | t | LEFT JOIN | <pre><code class="language-sql">h.CompanyDef = t.CompanyDef AND h.TermsCode = t.TermsCode</code></pre> |
| HMT | [HMTXTableau].[dbo].[AP_Vendor] | v | LEFT JOIN | <pre><code class="language-sql">h.CompanyDef = v.CompanyDef AND h.APDivisionNo = v.APDivisionNo AND h.VendorNo = v.VendorNo</code></pre> |
| HMT | [IHOPs].[dbo].[Order] | o | LEFT JOIN | <pre><code class="language-sql">h.PurchaseOrderNo = o.ARInvoiceNumber</code></pre> |
| HMT | [IHOPs].[dbo].[OrderAllowanceAdjustment] | a | LEFT JOIN | <pre><code class="language-sql">o.OrderID = a.OrderID AND a.IsApplied = 1 AND a.AmountAppliesTo = 'V'</code></pre> |
| HMT | [HMTXReportsDev].[dbo].[VendorMap] | vm | LEFT JOIN | <pre><code class="language-sql">CONCAT(h.CompanyDef, '-', h.VendorNo) = vm.SageVendor</code></pre> |
| HMT | [HMTXReportsDev].[dbo].[CustomerMap] | cm | LEFT JOIN | <pre><code class="language-sql">CONCAT(h.ARDivisionNo, h.CustomerNo) = cm.[Sage CustomerNo] OR h.CustomerNo = cm.[Sage CustomerNo]</code></pre> |
| HMT | [HMTXReportsDev].[dbo].[SY_User] | u | LEFT JOIN | <pre><code class="language-sql">h.UserCreatedKey = u.UserKey</code></pre> |
| HMT | [HMTXReportsDev].[dbo].[EmployeeMap] | EM | LEFT JOIN | <pre><code class="language-sql">h.UserCreatedKey = EM.SageUserKey</code></pre> |
| HSB | [HMTXTableau].[dbo].[PO_PurchaseOrderHistoryDetail] | d | LEFT JOIN | <pre><code class="language-sql">h.[CompanyDef] = d.[CompanyDef] AND h.[PurchaseOrderNo] = d.[PurchaseOrderNo]</code></pre> |
| HSB | [HMTXTableau].[dbo].[AP_TermsCode] | t | LEFT JOIN | <pre><code class="language-sql">h.[CompanyDef] = t.[CompanyDef] AND h.[TermsCode] = t.[TermsCode]</code></pre> |
| HSB | [HMTXTableau].[dbo].[AP_Vendor] | v | LEFT JOIN | <pre><code class="language-sql">h.[CompanyDef] = v.[CompanyDef] AND h.[APDivisionNo] = v.[APDivisionNo] AND h.[VendorNo] = v.[VendorNo]</code></pre> |
| HSB | [IHOPs].[dbo].[Order] | o | LEFT JOIN | <pre><code class="language-sql">h.[PurchaseOrderNo] = o.[ARInvoiceNumber]</code></pre> |
| HSB | [IHOPs].[dbo].[OrderAllowanceAdjustment] | a | LEFT JOIN | <pre><code class="language-sql">o.[OrderID] = a.[OrderID] AND a.[IsApplied] = 1 AND a.[AmountAppliesTo] = 'V'</code></pre> |
| HSB | [HMTXReportsDev].[dbo].[VendorMap] | vm | LEFT JOIN | <pre><code class="language-sql">CONCAT(h.[CompanyDef], '-', h.[VendorNo]) = vm.[SageVendor]</code></pre> |
| HSB | [HMTXReportsDev].[dbo].[CustomerMap] | cm | LEFT JOIN | <pre><code class="language-sql">CONCAT(h.[ARDivisionNo], h.[CustomerNo]) = cm.[Sage CustomerNo] OR h.[CustomerNo] = cm.[Sage CustomerNo]</code></pre> |
| HSB | [HMTXReportsDev].[dbo].[EmployeeMap] | EM | LEFT JOIN | <pre><code class="language-sql">h.UserCreatedKey = EM.SageUserKey</code></pre> |
| HSB | [HMTXTableau].[dbo].[ForeignExchangeRate] | FXR | LEFT OUTER JOIN | <pre><code class="language-sql">FXR.FiscalMonth = MONTH(h.PurchaseOrderDate) AND FXR.FiscalYear = YEAR(h.PurchaseOrderDate) AND FXR.FromCurrencyCode = CASE WHEN h.CompanyDef = 'ASP' THEN 'EUR' WHEN h.CompanyDef = 'HSB' THEN 'CAD' END</code></pre> |
| VSE | [iHOPS].[dbo].[Company] | hc | LEFT JOIN | <pre><code class="language-sql">o.VertexCompanyID = hc.CompanyID</code></pre> |
| VSE | [iHOPS].[dbo].[Company] | vc | LEFT JOIN | <pre><code class="language-sql">o.VendorID = vc.CompanyID</code></pre> |
| VSE | [iHOPS].[dbo].[Company] | cc | LEFT JOIN | <pre><code class="language-sql">o.CustomerID = cc.CompanyID</code></pre> |
| VSE | [MAS_VSE].[dbo].[AR_Customer] | arc | LEFT JOIN | <pre><code class="language-sql">cc.AccountingCode = arc.CustomerNo</code></pre> |
| VSE | [MAS_VSE].[dbo].[AP_Vendor] | apv | LEFT JOIN | <pre><code class="language-sql">vc.AccountingCode = apv.VendorNo</code></pre> |
| VSE | [iHOPS].[dbo].[PaymentTerm] | pt | LEFT JOIN | <pre><code class="language-sql">o.[PaymentTermID] = pt.[PaymentTermID]</code></pre> |
| VSE | [iHOPS].[dbo].[FinalDestination] | f | LEFT JOIN | <pre><code class="language-sql">o.[FinalDestinationID] = f.[FinalDestinationID]</code></pre> |
| VSE | [iHOPS].[dbo].[CountryStateProvince] | s | LEFT JOIN | <pre><code class="language-sql">f.[StateProvinceID] = s.[StateProvinceID]</code></pre> |
| VSE | [iHOPS].[dbo].[CountryStateProvince] | vs | LEFT JOIN | <pre><code class="language-sql">vc.[StateProvinceID] = vs.[StateProvinceID]</code></pre> |
| VSE | [iHOPS].[dbo].[Country] | c | LEFT JOIN | <pre><code class="language-sql">f.[CountryID] = c.[CountryID]</code></pre> |
| VSE | [iHOPS].[dbo].[Country] | vy | LEFT JOIN | <pre><code class="language-sql">vc.[CountryID] = vy.[CountryID]</code></pre> |
| VSE | [iHOPS].[dbo].[OrderStatus] | os | LEFT JOIN | <pre><code class="language-sql">o.[OrderStatusID] = os.[OrderStatusID]</code></pre> |
| VSE | [IHOPs].[dbo].[OrderAllowanceAdjustment] | a | LEFT JOIN | <pre><code class="language-sql">o.[OrderID] = a.[OrderID] AND a.[IsApplied] = 1 AND a.[AmountAppliesTo] = 'V'</code></pre> |
| VSE | [HMTXReportsDev].[dbo].[VendorMap] | vm | LEFT JOIN | <pre><code class="language-sql">CONCAT(hc.[AccountingCode], '-', vc.[AccountingCode]) = vm.[SageVendor]</code></pre> |
| VSE | [HMTXReportsDev].[dbo].[CustomerMap] | cm | LEFT JOIN | <pre><code class="language-sql">CONCAT(cc.[MASDivisionCode], cc.[AccountingCode]) = cm.[Sage CustomerNo] OR cc.[AccountingCode] = cm.[Sage CustomerNo]</code></pre> |
| VSE | [HMTXReportsDev].[dbo].[EmployeeMap] | EM | LEFT JOIN | <pre><code class="language-sql">o.CreatedBy = EM.iHOPSUserKey</code></pre> |

## Filters

| Business unit | Active filter |
|---|---|
| ABV | op.[OrderStatus] <> 'X' AND h.[CompanyDef] IN ('ASP') |
| HMT | op.OrderStatus <> 'X' AND h.CompanyDef IN ('D2C', 'HNE', 'MET', 'TEK') |
| HSB | op.[OrderStatus] <> 'X' AND h.[CompanyDef] IN ('HSB') |
| VSE | os.StatusName NOT IN ('Closed', 'Cancelled', 'Invoiced') AND hc.AccountingCode IN ('VSE') |

## Open questions and clarifications

| ID | Priority | Question | Evidence or discrepancy |
|---|---|---|---|
| PURCHASE_ORDER_HEADER-001 | CRITICAL | What is the approved purchase-order header grain and unique key? | Several source order/header and reference tables are joined together. |
| PURCHASE_ORDER_HEADER-002 | HIGH | Should orders with status `X` be excluded for every business unit? | The exclusion and status rules vary by source and variant. |
| PURCHASE_ORDER_HEADER-003 | HIGH | Are purchase-order header joins to vendor, order history, and external order sources unique? | Duplicate matches could duplicate headers or inflate order-level values. |
| PURCHASE_ORDER_HEADER-004 | HIGH | Which purchase orders are direct delivery, and how should they be represented? | Direct-delivery logic and delivery-party fields vary by variant. |
| PURCHASE_ORDER_HEADER-005 | HIGH | Are vendor, buyer, payment-term, currency, site, warehouse, and address mappings approved? | These values are sourced from several mapping and reference objects. |
| PURCHASE_ORDER_HEADER-006 | HIGH | Are purchase-order status values mapped consistently across business units? | Source statuses and CASE mappings differ between variants. |
| PURCHASE_ORDER_HEADER-007 | HIGH | Are order totals, charges, allowances, and tax values reconciled to the purchase-order lines? | Header-level calculations depend on line and allowance information. |
| PURCHASE_ORDER_HEADER-008 | HIGH | Do `UNION ALL` branches represent mutually exclusive order populations? | Multiple source branches are used in the extracts. |
| PURCHASE_ORDER_HEADER-009 | MEDIUM | Should sentinel dates and missing delivery dates become blank values? | Date fallbacks are present in the SQL. |
| PURCHASE_ORDER_HEADER-010 | MEDIUM | Is `SELECT DISTINCT` masking duplicate supplier, address, or status joins? | `DISTINCT` appears in the source logic. |

## Internal fields and review notes

- Source-only fields, helper columns, template-only fields, duplicate aliases, and system-generated values must be distinguished from load fields.
- Runtime row counts, key uniqueness, mapping completeness, and financial reconciliation require database execution.
- Hardcoded currencies, accounts, tax groups, dimensions, dates, statuses, warehouses, and personnel values require functional-owner approval.
