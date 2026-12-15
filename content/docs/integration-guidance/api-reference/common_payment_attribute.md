---
weight: 336
title: "Payment Attribute"
description: ""
icon: "article"
date: "2025-06-16T12:09:09+02:00"
lastmod: "2025-06-16T12:09:09+02:00"
draft: false
toc: true
---
 <!-- end services -->


##  Requests And Response Types

 <!-- end messages -->


<a name="tzero-v1-common-FlowType"></a>

### FlowType
The originator type and then the beneficiary type of a payment. Each is a business (B) or a consumer (C);
a consumer is a private person.
A value never changes its meaning; a new meaning gets a new value.

| Name | Number | Description |
| ---- | ------ | ----------- |
| FLOW_TYPE_UNSPECIFIED | 0 |  |
| FLOW_TYPE_B2B | 10 | The originator is a business and the beneficiary is a business. |
| FLOW_TYPE_B2C | 20 | The originator is a business and the beneficiary is a consumer. |
| FLOW_TYPE_C2B | 30 | The originator is a consumer and the beneficiary is a business. |
| FLOW_TYPE_C2C | 40 | The originator is a consumer and the beneficiary is a consumer. |



<a name="tzero-v1-common-PartyRelationship"></a>

### PartyRelationship
Whether the originator and the beneficiary of a payment are the same entity.
A value never changes its meaning; a new meaning gets a new value.

| Name | Number | Description |
| ---- | ------ | ----------- |
| PARTY_RELATIONSHIP_UNSPECIFIED | 0 |  |
| PARTY_RELATIONSHIP_FIRST_PARTY | 10 | The originator and the beneficiary are the same entity. |
| PARTY_RELATIONSHIP_THIRD_PARTY | 20 | The originator and the beneficiary are different entities. |


 <!-- end enums -->


