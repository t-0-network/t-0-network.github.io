---
weight: 346
title: "Provider"
description: ""
icon: "article"
date: "2025-06-16T12:09:09+02:00"
lastmod: "2025-06-16T12:09:09+02:00"
draft: false
toc: true
---

<a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService"></a>

## KycApplicantProviderService
Payout-Provider-facing applicant review: read a submitted Applicant, decide on it
(approve/reject), and list submitted Applicants.

| Method | Description |
| ------ | ----------- |
| [GetProviderKybApplicant](#tzero-v1-manage-kyc_sharing-KycApplicantProviderService-GetProviderKybApplicant) | Returns a submitted KYB Applicant for review — the bound form, the submitted values and beneficial owners, the form version, and current lifecycle state. Fails with FailedPrecondition for a draft or missing Applicant, and with InvalidArgument when the `client_id` has a KYC applicant. |
| [GetProviderKycApplicant](#tzero-v1-manage-kyc_sharing-KycApplicantProviderService-GetProviderKycApplicant) | Returns a submitted KYC Applicant for review — the bound form, the submitted values, the form version, and current lifecycle state. Fails with FailedPrecondition for a draft or missing Applicant, and with InvalidArgument when the `client_id` has a KYB applicant. |
| [ApproveApplicant](#tzero-v1-manage-kyc_sharing-KycApplicantProviderService-ApproveApplicant) | Approves a `requested` or `rejected` Applicant, moving it to `approved` (approve-from-rejected reverses an earlier rejection and clears its reason). Approving an already-`approved` Applicant is the idempotent no-op; `draft` is rejected as a failed precondition, since it was never submitted. |
| [RejectApplicant](#tzero-v1-manage-kyc_sharing-KycApplicantProviderService-RejectApplicant) | Rejects a `requested`, `approved`, or already-`rejected` Applicant with a mandatory free-text reason, moving it to `rejected`. Re-rejecting an already-`rejected` Applicant overwrites the stored reason; `draft` is rejected as a failed precondition, since the Applicant was never submitted for review. |
| [ListProviderApplicants](#tzero-v1-manage-kyc_sharing-KycApplicantProviderService-ListProviderApplicants) | Lists applicants submitted to the calling Payout Provider (always past `draft`), optionally filtered by form type (KYB or KYC), Payout Requester, and/or lifecycle state. Paged: one page per call (default size 10), with `page_info.has_next` telling the caller whether to ask for the next one. |


<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-GetProviderKybApplicant"></a>

### GetProviderKybApplicant

<div class="api-idempotency">

[NO_SIDE_EFFECTS](/docs/integration-guidance/idempotency/#request-categories)

</div>

Returns a submitted KYB Applicant for review — the bound form, the submitted values and beneficial owners, the form version, and current lifecycle state. Fails with FailedPrecondition for a draft or missing Applicant, and with InvalidArgument when the `client_id` has a KYC applicant.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-GetProviderKybApplicantRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-GetProviderKybApplicant--tzero-v1-manage-kyc_sharing-GetProviderKybApplicantRequest"></a>

#### GetProviderKybApplicantRequest
Identifies the submitted Applicant the Payout Provider reads, by payout requester and end-client reference.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_requester_id | [uint32](../../scalar/#uint32) |  |
| client_id | [string](../../scalar/#string) |  |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-GetProviderKybApplicantResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-GetProviderKybApplicant--tzero-v1-manage-kyc_sharing-GetProviderKybApplicantResponse"></a>

#### GetProviderKybApplicantResponse
The submitted KYB Applicant: the bound form, the submitted main-form values and beneficial owners, the form version, and current lifecycle state.

| Field | Type | Description |
| ----- | ---- | ----------- |
| form | [KybForm](../../end-client-kyb/manage_kyc_sharing_form/#tzero-v1-manage-kyc_sharing-KybForm) |  |
| applicant | [KybApplicant](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-KybApplicant) | The submitted main-form values. |
| ubos | repeated [KybUbo](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-KybUbo) | The submitted beneficial owners, in submission order. |
| form_version | [uint32](../../scalar/#uint32) | The form version the Applicant is bound to. |
| state | [ApplicantState](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-ApplicantState) | Current lifecycle state. |
| reject_reason | optional [string](../../scalar/#string) | The rejection reason; absent unless the applicant is currently rejected. |
| version | [uint64](../../scalar/#uint64) | The Applicant's current version; send it back on a transition to act on exactly this revision (a stale version is rejected as a conflict). |


</div>

</div>

<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-GetProviderKycApplicant"></a>

### GetProviderKycApplicant

<div class="api-idempotency">

[NO_SIDE_EFFECTS](/docs/integration-guidance/idempotency/#request-categories)

</div>

Returns a submitted KYC Applicant for review — the bound form, the submitted values, the form version, and current lifecycle state. Fails with FailedPrecondition for a draft or missing Applicant, and with InvalidArgument when the `client_id` has a KYB applicant.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-GetProviderKycApplicantRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-GetProviderKycApplicant--tzero-v1-manage-kyc_sharing-GetProviderKycApplicantRequest"></a>

#### GetProviderKycApplicantRequest
Identifies the submitted Applicant the Payout Provider reads, by payout requester and end-client reference.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_requester_id | [uint32](../../scalar/#uint32) |  |
| client_id | [string](../../scalar/#string) |  |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-GetProviderKycApplicantResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-GetProviderKycApplicant--tzero-v1-manage-kyc_sharing-GetProviderKycApplicantResponse"></a>

#### GetProviderKycApplicantResponse
The submitted KYC Applicant: the bound form, the submitted values, the form version, and current lifecycle state.

| Field | Type | Description |
| ----- | ---- | ----------- |
| form | [KycForm](../../end-client-kyb/manage_kyc_sharing_form/#tzero-v1-manage-kyc_sharing-KycForm) |  |
| applicant | [KycApplicant](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-KycApplicant) | The submitted values. |
| form_version | [uint32](../../scalar/#uint32) | The form version the Applicant is bound to. |
| state | [ApplicantState](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-ApplicantState) | Current lifecycle state. |
| reject_reason | optional [string](../../scalar/#string) | The rejection reason; absent unless the applicant is currently rejected. |
| version | [uint64](../../scalar/#uint64) | The Applicant's current version; send it back on a transition to act on exactly this revision (a stale version is rejected as a conflict). |


</div>

</div>

<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-ApproveApplicant"></a>

### ApproveApplicant

<div class="api-idempotency">

[IDEMPOTENT](/docs/integration-guidance/idempotency/#request-categories)

</div>

Approves a `requested` or `rejected` Applicant, moving it to `approved` (approve-from-rejected
reverses an earlier rejection and clears its reason). Approving an already-`approved` Applicant
is the idempotent no-op; `draft` is rejected as a failed precondition, since it was never submitted.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-ApproveApplicantRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-ApproveApplicant--tzero-v1-manage-kyc_sharing-ApproveApplicantRequest"></a>

#### ApproveApplicantRequest
Identifies the Applicant the Payout Provider approves, by payout requester and end-client reference.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_requester_id | [uint32](../../scalar/#uint32) |  |
| client_id | [string](../../scalar/#string) |  |
| version | [uint64](../../scalar/#uint64) | The Applicant version being approved, from the Get*Applicant read the provider reviewed; a stale one is rejected as a conflict. no validation: any value is checked against the stored version. |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-ApproveApplicantResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-ApproveApplicant--tzero-v1-manage-kyc_sharing-ApproveApplicantResponse"></a>

#### ApproveApplicantResponse


This message has no fields defined.

</div>

</div>

<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-RejectApplicant"></a>

### RejectApplicant

Rejects a `requested`, `approved`, or already-`rejected` Applicant with a mandatory free-text
reason, moving it to `rejected`. Re-rejecting an already-`rejected` Applicant overwrites the
stored reason; `draft` is rejected as a failed precondition, since the Applicant was never
submitted for review.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-RejectApplicantRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-RejectApplicant--tzero-v1-manage-kyc_sharing-RejectApplicantRequest"></a>

#### RejectApplicantRequest
Identifies the Applicant the Payout Provider rejects (by payout requester and end-client reference), plus the mandatory free-text reason.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_requester_id | [uint32](../../scalar/#uint32) |  |
| client_id | [string](../../scalar/#string) |  |
| reason | [string](../../scalar/#string) | Mandatory free-text rejection reason (no predefined categories). |
| version | [uint64](../../scalar/#uint64) | The Applicant version being rejected, from the Get*Applicant read the provider reviewed; a stale one is rejected as a conflict. no validation: any value is checked against the stored version. |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-RejectApplicantResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-RejectApplicant--tzero-v1-manage-kyc_sharing-RejectApplicantResponse"></a>

#### RejectApplicantResponse


This message has no fields defined.

</div>

</div>

<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-ListProviderApplicants"></a>

### ListProviderApplicants

<div class="api-idempotency">

[NO_SIDE_EFFECTS](/docs/integration-guidance/idempotency/#request-categories)

</div>

Lists applicants submitted to the calling Payout Provider (always past `draft`), optionally filtered by form type (KYB or KYC), Payout Requester, and/or lifecycle state. Paged: one page per call (default size 10), with `page_info.has_next` telling the caller whether to ask for the next one.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-ListProviderApplicantsRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-ListProviderApplicants--tzero-v1-manage-kyc_sharing-ListProviderApplicantsRequest"></a>

#### ListProviderApplicantsRequest
Lists applicants submitted to the calling Payout Provider, optionally filtered by form type, Payout Requester, and/or lifecycle state, one page at a time.

| Field | Type | Description |
| ----- | ---- | ----------- |
| form_type | optional [FormType](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-FormType) | optional filter; unset lists applicants of every form type (KYB and KYC). |
| payout_requester_id | optional [uint32](../../scalar/#uint32) | optional filter; unset lists applicants from every Payout Requester. An explicit 0 matches no Payout Requester, so it is rejected — omit the field instead. |
| states | repeated [ApplicantState](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-ApplicantState) | filter; an empty list returns applicants in every (post-draft) state — pass [REQUESTED] for the review queue. DRAFT is never visible to a Payout Provider (an Applicant reaches it only once submitted), so it is not an accepted value. |
| page | optional [Page](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-Page) | no validation: absent = the first page at the default size. |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-ListProviderApplicantsResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-ListProviderApplicants--tzero-v1-manage-kyc_sharing-ListProviderApplicantsResponse"></a>

#### ListProviderApplicantsResponse
One page of the applicants of the requested form type submitted to the calling Payout Provider matching the filters.

| Field | Type | Description |
| ----- | ---- | ----------- |
| applicants | repeated [ListProviderApplicantsResponse.Applicant](#tzero-v1-manage-kyc_sharing-KycApplicantProviderService-ListProviderApplicants--tzero-v1-manage-kyc_sharing-ListProviderApplicantsResponse-Applicant) | The matching applicants on this page. |
| page_info | [PageInfo](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-PageInfo) | The page just read; has_next drives whether the caller asks for the next one. |


<a name="tzero-v1-manage-kyc_sharing-ListProviderApplicantsResponse-Applicant"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantProviderService-ListProviderApplicants--tzero-v1-manage-kyc_sharing-ListProviderApplicantsResponse-Applicant"></a>

##### ListProviderApplicantsResponse.Applicant
One applicant in the Payout Provider's listing: the owning Payout Requester, the end-client reference, plus form type, lifecycle state, and bound form version.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_requester_id | [uint32](../../scalar/#uint32) | The Payout Requester that owns the Applicant. |
| payout_requester_name | [string](../../scalar/#string) | The Payout Requester's display name. |
| client_id | [string](../../scalar/#string) | The end-client reference. |
| state | [ApplicantState](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-ApplicantState) | Current lifecycle state. |
| form_type | [FormType](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-FormType) | KYB or KYC. |
| form_version | [uint32](../../scalar/#uint32) | The form version the Applicant is bound to. |


</div>

</div>