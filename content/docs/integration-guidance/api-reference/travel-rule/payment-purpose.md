---
weight: 343
title: "Payment Purpose"
description: ""
icon: "article"
date: "2025-06-16T12:09:09+02:00"
lastmod: "2025-06-16T12:09:09+02:00"
draft: false
toc: true
aliases: ["/docs/integration-guidance/api-reference/ivms_payment_purpose/"]
---

## Types

<a name="ivms101-PaymentPurpose"></a>

### PaymentPurpose
Why the payment is made, and the facts that support it: how the originator and the beneficiary are related,
the documents, the orders the payment pays for, and where the beneficiary sells.

| Field | Type | Description |
| ----- | ---- | ----------- |
| code | optional [PaymentPurpose.Purpose](#ivms101-PaymentPurpose-Purpose) | Why the payment is made. A value the API does not define yet is accepted. |
| relationship | optional [PaymentPurpose.BeneficiaryRelationship](#ivms101-PaymentPurpose-BeneficiaryRelationship) | How the beneficiary is related to the originator. A value the API does not define yet is accepted. |
| documents | repeated [PaymentPurpose.SupportingDocument](#ivms101-PaymentPurpose-SupportingDocument) | Documents that support the payment, one entry per document. Several entries can share a type. |
| orders | repeated [PaymentPurpose.Order](#ivms101-PaymentPurpose-Order) | The orders the payment pays for, one entry per order. |
| beneficiary_sales_platform | optional [string](../../scalar/#string) | Where the beneficiary sells, e.g. a marketplace, a shop system or its own online store. |
| beneficiary_website | optional [string](../../scalar/#string) | The beneficiary's website. |


<a name="ivms101-PaymentPurpose-Purpose"></a>

### PaymentPurpose.Purpose
Why a payment is made. Pick the narrowest value that fits. The ISO 20022 purpose code named on a value is the
closest code and can be broader than the value. A value never changes its meaning; a new meaning gets a new value.

| Name | Number | Description |
| ---- | ------ | ----------- |
| PURPOSE_UNSPECIFIED | 0 |  |
| PURPOSE_OWN_ACCOUNT | 10 | The beneficiary account belongs to the originator. |
| PURPOSE_ASSOCIATED_INDIVIDUAL_ACCOUNT | 20 | A transfer from a company to the account of a person associated with it, such as its legal representative, director or shareholder, that pays for no goods or services. |
| PURPOSE_INTRAGROUP_TRANSFER | 30 | A transfer to a company of the originator's group that pays for no goods or services. ISO 20022 purpose code: INTC. |
| PURPOSE_FAMILY_SUPPORT | 40 | Support for a member of the originator's family. |
| PURPOSE_GOODS | 50 | Payment for goods. ISO 20022 purpose code: GDDS. |
| PURPOSE_TECHNICAL_SERVICES | 60 | Payment for technical services, such as software development or IT services. ISO 20022 purpose code: SCVE. |
| PURPOSE_CLOUD_SERVICES | 70 | Payment for cloud services, such as hosting, storage or online software. ISO 20022 purpose code: SCVE. |
| PURPOSE_ADVERTISING | 80 | Payment for advertising services. ISO 20022 purpose code: SCVE. |
| PURPOSE_LOGISTICS | 90 | Payment for logistics, warehousing or freight transport. ISO 20022 purpose code: SCVE. |
| PURPOSE_HOTEL | 100 | Payment for hotel accommodation. ISO 20022 purpose code: TRVL. |
| PURPOSE_AIRFARE | 110 | Payment for air tickets. ISO 20022 purpose code: AIRB. |
| PURPOSE_TRAVEL | 120 | Payment for travel other than hotel stays and air tickets, such as rail or ferry tickets. ISO 20022 purpose code: TRVL. |
| PURPOSE_LEGAL_SERVICES | 130 | Payment for legal services. ISO 20022 purpose code: SCVE. |
| PURPOSE_CONSULTING | 140 | Payment for consulting or advisory services. ISO 20022 purpose code: ADCS. |
| PURPOSE_ACCOUNTING_SERVICES | 150 | Payment for accounting services. ISO 20022 purpose code: SCVE. |
| PURPOSE_TAX_SERVICES | 160 | Payment for tax services, such as tax filing. ISO 20022 purpose code: SCVE. |
| PURPOSE_TAX_PAYMENT | 170 | Payment of a tax. ISO 20022 purpose code: TAXS. |
| PURPOSE_INSURANCE | 180 | Payment of an insurance premium. ISO 20022 purpose code: INSU. |
| PURPOSE_SALARY | 190 | Pay to an employee, such as a salary or wages. ISO 20022 purpose code: SALA. |
| PURPOSE_LABOR_REMUNERATION | 200 | Pay for work by a person who is not an employee, such as a contractor. ISO 20022 purpose code: SCVE. |
| PURPOSE_COMMISSION | 210 | Payment of a commission. ISO 20022 purpose code: COMM. |
| PURPOSE_STORE_OPERATIONS | 220 | Payment for running an online store for the originator. ISO 20022 purpose code: SCVE. |
| PURPOSE_BUSINESS_OPERATIONS | 230 | Operating costs of a business that no narrower purpose covers. ISO 20022 purpose code: BEXP. |
| PURPOSE_RENT | 240 | Payment of rent. ISO 20022 purpose code: RENT. |
| PURPOSE_UTILITIES | 250 | Payment for utilities, such as electricity, water or telecommunications. |
| PURPOSE_STUDY_ABROAD | 260 | Payment for studying abroad, such as tuition. ISO 20022 purpose code: STDY. |
| PURPOSE_MEDICAL | 270 | Payment for medical treatment. ISO 20022 purpose code: MDCS. |
| PURPOSE_PROPERTY_PURCHASE | 280 | Payment for buying property. |
| PURPOSE_INVESTMENT | 290 | Payment into an investment or wealth management product. ISO 20022 purpose code: INVS. |
| PURPOSE_SPONSORSHIP | 300 | Payment of a sponsorship. ISO 20022 purpose code: ADCS. |
| PURPOSE_OTHER | 310 | A purpose that no other value covers. ISO 20022 purpose code: OTHR. |


<a name="ivms101-PaymentPurpose-BeneficiaryRelationship"></a>

### PaymentPurpose.BeneficiaryRelationship
How the beneficiary is related to the originator. A value never changes its meaning; a new meaning gets a new
value.

| Name | Number | Description |
| ---- | ------ | ----------- |
| BENEFICIARY_RELATIONSHIP_UNSPECIFIED | 0 |  |
| BENEFICIARY_RELATIONSHIP_SELF | 10 | The originator and the beneficiary are the same person or company. |
| BENEFICIARY_RELATIONSHIP_SPOUSE | 20 | The beneficiary is the originator's spouse. |
| BENEFICIARY_RELATIONSHIP_CHILD | 30 | The beneficiary is the originator's child. |
| BENEFICIARY_RELATIONSHIP_PARENT | 40 | The beneficiary is the originator's parent. |
| BENEFICIARY_RELATIONSHIP_SIBLING | 50 | The beneficiary is the originator's brother or sister. |
| BENEFICIARY_RELATIONSHIP_AFFILIATED_COMPANY | 60 | The beneficiary is a company of the originator's group. |
| BENEFICIARY_RELATIONSHIP_DIRECTOR_OR_SHAREHOLDER | 70 | The beneficiary is a person who is a director, legal representative or shareholder of the originator company, or a company in which the originator, a person, is one of those. |
| BENEFICIARY_RELATIONSHIP_EMPLOYEE | 80 | The beneficiary is the originator's employee. |
| BENEFICIARY_RELATIONSHIP_BUSINESS_COUNTERPARTY | 90 | The beneficiary sells goods or services to the originator or acts for it, such as a supplier, a service provider or an agent. |
| BENEFICIARY_RELATIONSHIP_OTHER | 100 | A relationship that no other value covers. |


<a name="ivms101-PaymentPurpose-SupportingDocument"></a>

### PaymentPurpose.SupportingDocument


| Field | Type | Description |
| ----- | ---- | ----------- |
| type | [PaymentPurpose.SupportingDocument.DocumentType](#ivms101-PaymentPurpose-SupportingDocument-DocumentType) | What the document is. A value the API does not define yet is accepted. |
| url | [string](../../scalar/#string) | Link to the document or page. It opens without signing in and stays reachable for at least 7 days after the payment is created. A payout provider that needs the document later keeps its own copy. |
| number | optional [string](../../scalar/#string) | Number of the document, e.g. the contract or invoice number. |
| date | optional [string](../../scalar/#string) | Date of the document, YYYY-MM-DD. |


<a name="ivms101-PaymentPurpose-SupportingDocument-DocumentType"></a>

### PaymentPurpose.SupportingDocument.DocumentType
What a supporting document is. A value never changes its meaning; a new meaning gets a new value.

| Name | Number | Description |
| ---- | ------ | ----------- |
| DOCUMENT_TYPE_UNSPECIFIED | 0 |  |
| DOCUMENT_TYPE_CONTRACT | 10 | A contract between the originator and the beneficiary. |
| DOCUMENT_TYPE_ORDER | 20 | An order or a booking, such as a purchase order or a travel booking. |
| DOCUMENT_TYPE_PROFORMA_INVOICE | 30 | A proforma invoice. |
| DOCUMENT_TYPE_INVOICE | 40 | An invoice, such as a commercial invoice or a service invoice. |
| DOCUMENT_TYPE_PROOF_OF_SHIPMENT | 50 | A logistics or customs document showing that the goods have shipped, such as a waybill. |
| DOCUMENT_TYPE_PROOF_OF_FULFILMENT | 60 | Evidence that the service was delivered, such as a delivery record or a customer confirmation. |
| DOCUMENT_TYPE_ORDER_COMMUNICATIONS | 70 | Communications from the first price inquiry to the order confirmation. |
| DOCUMENT_TYPE_SHIPPING_COMMUNICATIONS | 80 | Communications that arrange the shipment. |
| DOCUMENT_TYPE_PROOF_OF_AFFILIATION | 90 | A document showing that the originator and the beneficiary belong to one group, such as an ownership chart. |
| DOCUMENT_TYPE_PROOF_OF_RELATIONSHIP | 100 | A document showing a family relationship, such as a household register. |
| DOCUMENT_TYPE_INSURANCE_POLICY | 110 | An insurance policy. |
| DOCUMENT_TYPE_STORE_PAGE | 120 | The page of the online store that the beneficiary runs for the originator. |
| DOCUMENT_TYPE_OTHER | 130 | A document that no other type covers. |


<a name="ivms101-PaymentPurpose-Order"></a>

### PaymentPurpose.Order


| Field | Type | Description |
| ----- | ---- | ----------- |
| number | optional [string](../../scalar/#string) | Number of the order, e.g. the purchase order, contract or invoice number. |
| date | optional [string](../../scalar/#string) | Date of the order, YYYY-MM-DD. |
| amount | [tzero.v1.common.Decimal](../../common_common/#tzero-v1-common-Decimal) | Total value of the order. It can differ from the payment amount: a payment can pay part of an order, and an order can be priced in another currency. |
| currency | [string](../../scalar/#string) | ISO 4217 currency code of amount, e.g. USD. |
| product_category | optional [PaymentPurpose.Order.ProductCategory](#ivms101-PaymentPurpose-Order-ProductCategory) | What the order covers. A value the API does not define yet is accepted. |
| items | repeated [PaymentPurpose.Order.Item](#ivms101-PaymentPurpose-Order-Item) | What was ordered, one entry per product or service. |
| trade_terms | optional [PaymentPurpose.Order.TradeTerms](#ivms101-PaymentPurpose-Order-TradeTerms) | Agreed delivery terms. A value the API does not define yet is accepted. |
| shipments | repeated [PaymentPurpose.Order.Shipment](#ivms101-PaymentPurpose-Order-Shipment) | The shipments of the goods, one entry per parcel or partial shipment. Empty before the goods ship, and for services. |
| expected_shipment_date | optional [string](../../scalar/#string) | Date the goods, or the ones not shipped yet, are expected to ship, YYYY-MM-DD. |
| service_start_date | optional [string](../../scalar/#string) | First day of the service, e.g. of the travel, YYYY-MM-DD. |
| service_end_date | optional [string](../../scalar/#string) | Last day of the service, YYYY-MM-DD. |


<a name="ivms101-PaymentPurpose-Order-ProductCategory"></a>

### PaymentPurpose.Order.ProductCategory
What an order covers. A value never changes its meaning; a new meaning gets a new value.

| Name | Number | Description |
| ---- | ------ | ----------- |
| PRODUCT_CATEGORY_UNSPECIFIED | 0 |  |
| PRODUCT_CATEGORY_APPAREL | 10 |  |
| PRODUCT_CATEGORY_FOOD | 20 |  |
| PRODUCT_CATEGORY_ELECTRONICS | 30 |  |
| PRODUCT_CATEGORY_BAGS_AND_LUGGAGE | 40 |  |
| PRODUCT_CATEGORY_DAILY_NECESSITIES | 50 |  |
| PRODUCT_CATEGORY_HEALTH_SUPPLEMENTS | 60 |  |
| PRODUCT_CATEGORY_COSMETICS | 70 |  |
| PRODUCT_CATEGORY_HOME_APPLIANCES | 80 |  |
| PRODUCT_CATEGORY_SOFTWARE | 90 |  |
| PRODUCT_CATEGORY_GAMES | 100 |  |
| PRODUCT_CATEGORY_OTHER | 110 | A category that no other value covers. |


<a name="ivms101-PaymentPurpose-Order-Item"></a>

### PaymentPurpose.Order.Item


| Field | Type | Description |
| ----- | ---- | ----------- |
| name | [string](../../scalar/#string) | Name of the product or service. |
| quantity | optional [tzero.v1.common.Decimal](../../common_common/#tzero-v1-common-Decimal) | Number of units ordered. Unset for a service. |
| unit_price | optional [tzero.v1.common.Decimal](../../common_common/#tzero-v1-common-Decimal) | Price of one unit, in the order's currency. Unset for a service. |


<a name="ivms101-PaymentPurpose-Order-TradeTerms"></a>

### PaymentPurpose.Order.TradeTerms
Delivery terms of an order. A value never changes its meaning; a new meaning gets a new value.

| Name | Number | Description |
| ---- | ------ | ----------- |
| TRADE_TERMS_UNSPECIFIED | 0 |  |
| TRADE_TERMS_EXW | 10 | Ex Works. |
| TRADE_TERMS_FCA | 20 | Free Carrier. |
| TRADE_TERMS_CPT | 30 | Carriage Paid To. |
| TRADE_TERMS_CIP | 40 | Carriage and Insurance Paid To. |
| TRADE_TERMS_DAP | 50 | Delivered at Place. |
| TRADE_TERMS_DPU | 60 | Delivered at Place Unloaded. |
| TRADE_TERMS_DDP | 70 | Delivered Duty Paid. |
| TRADE_TERMS_FAS | 80 | Free Alongside Ship. |
| TRADE_TERMS_FOB | 90 | Free On Board. |
| TRADE_TERMS_CFR | 100 | Cost and Freight. |
| TRADE_TERMS_CIF | 110 | Cost, Insurance and Freight. |
| TRADE_TERMS_DAF | 120 | Delivered at Frontier, from Incoterms 2000. |
| TRADE_TERMS_DDU | 130 | Delivered Duty Unpaid, from Incoterms 2000. |
| TRADE_TERMS_DEQ | 140 | Delivered Ex Quay, from Incoterms 2000. |
| TRADE_TERMS_DES | 150 | Delivered Ex Ship, from Incoterms 2000. |
| TRADE_TERMS_OTHER | 160 | Terms that no other value covers. |


<a name="ivms101-PaymentPurpose-Order-Shipment"></a>

### PaymentPurpose.Order.Shipment


| Field | Type | Description |
| ----- | ---- | ----------- |
| method | optional [PaymentPurpose.Order.Shipment.ShippingMethod](#ivms101-PaymentPurpose-Order-Shipment-ShippingMethod) | How the goods were sent. A value the API does not define yet is accepted. |
| carrier | [string](../../scalar/#string) | Company that carries the goods. |
| tracking_number | [string](../../scalar/#string) | Tracking or waybill number from the carrier. |


<a name="ivms101-PaymentPurpose-Order-Shipment-ShippingMethod"></a>

### PaymentPurpose.Order.Shipment.ShippingMethod
How goods are sent. A value never changes its meaning; a new meaning gets a new value.

| Name | Number | Description |
| ---- | ------ | ----------- |
| SHIPPING_METHOD_UNSPECIFIED | 0 |  |
| SHIPPING_METHOD_AIR_FREIGHT | 10 |  |
| SHIPPING_METHOD_SEA_FREIGHT | 20 |  |
| SHIPPING_METHOD_EXPRESS_COURIER | 30 |  |
| SHIPPING_METHOD_LAND_TRANSPORT | 40 |  |
| SHIPPING_METHOD_POSTAL_SERVICE | 50 |  |
| SHIPPING_METHOD_OTHER | 60 | A method that no other value covers. |
