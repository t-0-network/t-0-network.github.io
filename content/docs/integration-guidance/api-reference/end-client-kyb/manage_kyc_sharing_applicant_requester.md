---
weight: 345
title: "Requester"
description: ""
icon: "article"
date: "2025-06-16T12:09:09+02:00"
lastmod: "2025-06-16T12:09:09+02:00"
draft: false
toc: true
---

<a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService"></a>

## KycApplicantRequesterService
Payout-Requester-facing applicant RPCs: create an applicant, read its form pre-filled for editing, save values, submit for review, withdraw, and delete a draft.

| Method | Description |
| ------ | ----------- |
| [CreateRequesterKybApplicant](#tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-CreateRequesterKybApplicant) | Initiates a KYB applicant by binding a fresh draft to the payout provider's current form version. A repeat call for an already-created applicant returns AlreadyExists, and FailedPrecondition when the provider has no published KYB form. |
| [GetRequesterKybApplicant](#tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-GetRequesterKybApplicant) | Returns the KYB form at the version the applicant is bound to plus their stored values, for editing. Read-only: FailedPrecondition when the applicant does not exist — create it first — and InvalidArgument when the `client_id` has a KYC applicant. |
| [CreateRequesterKycApplicant](#tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-CreateRequesterKycApplicant) | Initiates a KYC applicant by binding a fresh draft to the payout provider's current form version. A repeat call for an already-created applicant returns AlreadyExists, and FailedPrecondition when the provider has no published KYC form. |
| [GetRequesterKycApplicant](#tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-GetRequesterKycApplicant) | Returns the KYC form at the version the applicant is bound to plus their stored values, for editing. Read-only: FailedPrecondition when the applicant does not exist — create it first — and InvalidArgument when the `client_id` has a KYB applicant. |
| [ListRequesterApplicants](#tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-ListRequesterApplicants) | Lists the calling Payout Requester's own applicants, optionally filtered by form type (KYB or KYC), Payout Provider, and/or lifecycle state. Paged: one page per call (default size 10), with `page_info.has_next` telling the caller whether to ask for the next one. |
| [ListProviderForms](#tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-ListProviderForms) | Lists the Payout Providers the calling Payout Requester has mutual granted consent with, each with the FormType values the provider has published. Only providers with at least one published KYB or KYC form appear. |
| [SaveKybApplicant](#tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-SaveKybApplicant) | Stores the applicant's KYB values against the form version the client is bound to (the provider's current version on the first save), echoing the stored values for the edit UI. While the applicant is rejected, the values must fill every field its form requires; to save partial progress, withdraw it to draft first. |
| [SaveKycApplicant](#tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-SaveKycApplicant) | Stores the applicant's KYC values against the form version the client is bound to (the provider's current version on the first save). While the applicant is rejected, the values must fill every field its form requires; to save partial progress, withdraw it to draft first. |
| [SubmitApplicant](#tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-SubmitApplicant) | Submits a draft Applicant — or resubmits a rejected one — for review, moving it to `requested`. A no-op when the Applicant is already `requested`. |
| [WithdrawApplicant](#tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-WithdrawApplicant) | Withdraws an Applicant back to `draft` from `requested`, `approved`, or `rejected`, retaining its field values. A no-op when already `draft`. |
| [DeleteApplicant](#tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-DeleteApplicant) | Deletes a `draft` or `rejected` Applicant, freeing its identity for a fresh Applicant for the same customer and provider; from `requested` or `approved`, withdraw to `draft` first. Provider-side review transitions (approve/reject) live on KycApplicantProviderService. |


<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-CreateRequesterKybApplicant"></a>

### CreateRequesterKybApplicant

Initiates a KYB applicant by binding a fresh draft to the payout provider's current form version. A repeat call for an already-created applicant returns AlreadyExists, and FailedPrecondition when the provider has no published KYB form.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-CreateRequesterKybApplicantRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-CreateRequesterKybApplicant--tzero-v1-manage-kyc_sharing-CreateRequesterKybApplicantRequest"></a>

#### CreateRequesterKybApplicantRequest
Identifies the applicant to create: the payout provider (whose KYB form is filled) plus the end-client reference.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_provider_id | [uint32](../../scalar/#uint32) |  |
| client_id | [string](../../scalar/#string) | The end-client reference. At most 50 characters, so the same reference fits a payment's travel-rule customer number (`ivms101.LegalPerson.customer_number`, `ivms101.NaturalPerson.customer_identification`). |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-CreateRequesterKybApplicantResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-CreateRequesterKybApplicant--tzero-v1-manage-kyc_sharing-CreateRequesterKybApplicantResponse"></a>

#### CreateRequesterKybApplicantResponse
The bound form version and lifecycle state of the freshly created applicant.

| Field | Type | Description |
| ----- | ---- | ----------- |
| form_version | [uint32](../../scalar/#uint32) | The form version the new draft is bound to. |
| state | [ApplicantState](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-ApplicantState) | The new applicant's lifecycle state (draft). |


</div>

</div>

<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-GetRequesterKybApplicant"></a>

### GetRequesterKybApplicant

<div class="api-idempotency">

[NO_SIDE_EFFECTS](/docs/integration-guidance/idempotency/#request-categories)

</div>

Returns the KYB form at the version the applicant is bound to plus their stored values, for editing. Read-only: FailedPrecondition when the applicant does not exist — create it first — and InvalidArgument when the `client_id` has a KYC applicant.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-GetRequesterKybApplicantRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-GetRequesterKybApplicant--tzero-v1-manage-kyc_sharing-GetRequesterKybApplicantRequest"></a>

#### GetRequesterKybApplicantRequest
Identifies the applicant: the payout provider (whose KYB form is filled) plus the end-client reference.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_provider_id | [uint32](../../scalar/#uint32) |  |
| client_id | [string](../../scalar/#string) |  |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-GetRequesterKybApplicantResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-GetRequesterKybApplicant--tzero-v1-manage-kyc_sharing-GetRequesterKybApplicantResponse"></a>

#### GetRequesterKybApplicantResponse
The KYB form at the version the applicant is bound to plus the applicant's stored values, so the client can render and edit it in one call.

| Field | Type | Description |
| ----- | ---- | ----------- |
| form | [KybForm](../../end-client-kyb/manage_kyc_sharing_form/#tzero-v1-manage-kyc_sharing-KybForm) |  |
| applicant | [KybApplicant](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-KybApplicant) | Stored main-form values, absent until any values are saved. |
| ubos | repeated [KybUbo](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-KybUbo) | Stored beneficial owners, in submission order. |
| form_version | [uint32](../../scalar/#uint32) | The form version these values are bound to. |
| state | [ApplicantState](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-ApplicantState) | Current lifecycle state. |
| reject_reason | optional [string](../../scalar/#string) | The rejection reason; absent unless the applicant is currently rejected. |
| version | [uint64](../../scalar/#uint64) | The Applicant's current version; send it back on a transition to act on exactly this revision (a stale version is rejected as a conflict). |


</div>

</div>

<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-CreateRequesterKycApplicant"></a>

### CreateRequesterKycApplicant

Initiates a KYC applicant by binding a fresh draft to the payout provider's current form version. A repeat call for an already-created applicant returns AlreadyExists, and FailedPrecondition when the provider has no published KYC form.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-CreateRequesterKycApplicantRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-CreateRequesterKycApplicant--tzero-v1-manage-kyc_sharing-CreateRequesterKycApplicantRequest"></a>

#### CreateRequesterKycApplicantRequest
Identifies the applicant to create: the payout provider (whose KYC form is filled) plus the end-client reference.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_provider_id | [uint32](../../scalar/#uint32) |  |
| client_id | [string](../../scalar/#string) | The end-client reference. At most 50 characters, so the same reference fits a payment's travel-rule customer number (`ivms101.LegalPerson.customer_number`, `ivms101.NaturalPerson.customer_identification`). |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-CreateRequesterKycApplicantResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-CreateRequesterKycApplicant--tzero-v1-manage-kyc_sharing-CreateRequesterKycApplicantResponse"></a>

#### CreateRequesterKycApplicantResponse
The bound form version and lifecycle state of the freshly created applicant.

| Field | Type | Description |
| ----- | ---- | ----------- |
| form_version | [uint32](../../scalar/#uint32) | The form version the new draft is bound to. |
| state | [ApplicantState](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-ApplicantState) | The new applicant's lifecycle state (draft). |


</div>

</div>

<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-GetRequesterKycApplicant"></a>

### GetRequesterKycApplicant

<div class="api-idempotency">

[NO_SIDE_EFFECTS](/docs/integration-guidance/idempotency/#request-categories)

</div>

Returns the KYC form at the version the applicant is bound to plus their stored values, for editing. Read-only: FailedPrecondition when the applicant does not exist — create it first — and InvalidArgument when the `client_id` has a KYB applicant.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-GetRequesterKycApplicantRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-GetRequesterKycApplicant--tzero-v1-manage-kyc_sharing-GetRequesterKycApplicantRequest"></a>

#### GetRequesterKycApplicantRequest
Identifies the applicant: the payout provider (whose KYC form is filled) plus the end-client reference.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_provider_id | [uint32](../../scalar/#uint32) |  |
| client_id | [string](../../scalar/#string) |  |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-GetRequesterKycApplicantResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-GetRequesterKycApplicant--tzero-v1-manage-kyc_sharing-GetRequesterKycApplicantResponse"></a>

#### GetRequesterKycApplicantResponse
The KYC form at the version the applicant is bound to plus the applicant's stored values.

| Field | Type | Description |
| ----- | ---- | ----------- |
| form | [KycForm](../../end-client-kyb/manage_kyc_sharing_form/#tzero-v1-manage-kyc_sharing-KycForm) |  |
| applicant | [KycApplicant](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-KycApplicant) | Stored values, absent until any values are saved. |
| form_version | [uint32](../../scalar/#uint32) | The form version these values are bound to. |
| state | [ApplicantState](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-ApplicantState) | Current lifecycle state. |
| reject_reason | optional [string](../../scalar/#string) | The rejection reason; absent unless the applicant is currently rejected. |
| version | [uint64](../../scalar/#uint64) | The Applicant's current version; send it back on a transition to act on exactly this revision (a stale version is rejected as a conflict). |


</div>

</div>

<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-ListRequesterApplicants"></a>

### ListRequesterApplicants

<div class="api-idempotency">

[NO_SIDE_EFFECTS](/docs/integration-guidance/idempotency/#request-categories)

</div>

Lists the calling Payout Requester's own applicants, optionally filtered by form type (KYB or KYC), Payout Provider, and/or lifecycle state. Paged: one page per call (default size 10), with `page_info.has_next` telling the caller whether to ask for the next one.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-ListRequesterApplicantsRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-ListRequesterApplicants--tzero-v1-manage-kyc_sharing-ListRequesterApplicantsRequest"></a>

#### ListRequesterApplicantsRequest
Lists the calling Payout Requester's own applicants, optionally filtered by form type, Payout Provider, and/or lifecycle state, one page at a time.

| Field | Type | Description |
| ----- | ---- | ----------- |
| form_type | optional [FormType](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-FormType) | optional filter; unset lists applicants of every form type (KYB and KYC). |
| payout_provider_id | optional [uint32](../../scalar/#uint32) | optional filter; unset lists applicants across every Payout Provider. An explicit 0 matches no Payout Provider, so it is rejected — omit the field instead. |
| states | repeated [ApplicantState](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-ApplicantState) | filter; an empty list returns applicants in every state. |
| page | optional [Page](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-Page) | no validation: absent = the first page at the default size. |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-ListRequesterApplicantsResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-ListRequesterApplicants--tzero-v1-manage-kyc_sharing-ListRequesterApplicantsResponse"></a>

#### ListRequesterApplicantsResponse
One page of the calling Payout Requester's applicants of the requested form type matching the filters.

| Field | Type | Description |
| ----- | ---- | ----------- |
| applicants | repeated [ListRequesterApplicantsResponse.Applicant](#tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-ListRequesterApplicants--tzero-v1-manage-kyc_sharing-ListRequesterApplicantsResponse-Applicant) | The matching applicants on this page. |
| page_info | [PageInfo](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-PageInfo) | The page just read; has_next drives whether the caller asks for the next one. |


<a name="tzero-v1-manage-kyc_sharing-ListRequesterApplicantsResponse-Applicant"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-ListRequesterApplicants--tzero-v1-manage-kyc_sharing-ListRequesterApplicantsResponse-Applicant"></a>

##### ListRequesterApplicantsResponse.Applicant
One applicant in the Payout Requester's listing: the target Payout Provider, the end-client reference, plus form type, lifecycle state, and bound form version.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_provider_id | [uint32](../../scalar/#uint32) | The Payout Provider the Applicant targets. |
| payout_provider_name | [string](../../scalar/#string) | The Payout Provider's display name. |
| client_id | [string](../../scalar/#string) | The end-client reference. |
| state | [ApplicantState](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-ApplicantState) | Current lifecycle state. |
| form_type | [FormType](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-FormType) | KYB or KYC. |
| form_version | [uint32](../../scalar/#uint32) | The form version the Applicant is bound to. |


</div>

</div>

<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-ListProviderForms"></a>

### ListProviderForms

<div class="api-idempotency">

[NO_SIDE_EFFECTS](/docs/integration-guidance/idempotency/#request-categories)

</div>

Lists the Payout Providers the calling Payout Requester has mutual granted consent with, each with the FormType values the provider has published. Only providers with at least one published KYB or KYC form appear.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-ListProviderFormsRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-ListProviderForms--tzero-v1-manage-kyc_sharing-ListProviderFormsRequest"></a>

#### ListProviderFormsRequest


This message has no fields defined.

</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-ListProviderFormsResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-ListProviderForms--tzero-v1-manage-kyc_sharing-ListProviderFormsResponse"></a>

#### ListProviderFormsResponse
The Payout Providers the calling Payout Requester has mutual consent with, each with the form types it publishes.

| Field | Type | Description |
| ----- | ---- | ----------- |
| provider_forms | repeated [ListProviderFormsResponse.ProviderForms](#tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-ListProviderForms--tzero-v1-manage-kyc_sharing-ListProviderFormsResponse-ProviderForms) | The consented providers, each with ≥1 published form type. |


<a name="tzero-v1-manage-kyc_sharing-ListProviderFormsResponse-ProviderForms"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-ListProviderForms--tzero-v1-manage-kyc_sharing-ListProviderFormsResponse-ProviderForms"></a>

##### ListProviderFormsResponse.ProviderForms
One consented Payout Provider: its id, display name, and the form types it has published (KYB and/or KYC).

| Field | Type | Description |
| ----- | ---- | ----------- |
| form_types | repeated [FormType](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-FormType) | The form types this provider publishes (KYB and/or KYC), at least one. |
| payout_provider_id | [uint32](../../scalar/#uint32) | The consented Payout Provider's id. |
| payout_provider_name | [string](../../scalar/#string) | The Payout Provider's display name. |


</div>

</div>

<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-SaveKybApplicant"></a>

### SaveKybApplicant

<div class="api-idempotency">

[IDEMPOTENT](/docs/integration-guidance/idempotency/#request-categories)

</div>

Stores the applicant's KYB values against the form version the client is bound to (the provider's current version on the first save), echoing the stored values for the edit UI. While the applicant is rejected, the values must fill every field its form requires; to save partial progress, withdraw it to draft first.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-SaveKybApplicantRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-SaveKybApplicant--tzero-v1-manage-kyc_sharing-SaveKybApplicantRequest"></a>

#### SaveKybApplicantRequest
Stores an applicant's KYB values against the client's bound form version (the provider's current version on the
first save).

| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_provider_id | [uint32](../../scalar/#uint32) |  |
| client_id | [string](../../scalar/#string) |  |
| applicant | [KybApplicant](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-KybApplicant) | The complete main-form snapshot, sent on every save; an empty applicant clears all stored main-form values (same snapshot rule as `ubos`). |
| ubos | repeated [KybUbo](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-KybUbo) | The full ordered UBO set (snapshot), at most 100 owners — position is the owner's index; a later save replaces the stored owners, and an omitted or empty list clears all stored owners. |
| form_version | optional [uint32](../../scalar/#uint32) | The form version the values were filled against. When the client is bound to a different version (on the first save, the provider's current version), the save fails with FailedPrecondition and stores nothing: read the form again (Create, then Get, for a new applicant) and refill the values. Unset skips this check. |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-SaveKybApplicantResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-SaveKybApplicant--tzero-v1-manage-kyc_sharing-SaveKybApplicantResponse"></a>

#### SaveKybApplicantResponse
Stored values echoed back with the payout provider's form definition and the bound form_version, ready for the edit UI.

| Field | Type | Description |
| ----- | ---- | ----------- |
| form | [KybForm](../../end-client-kyb/manage_kyc_sharing_form/#tzero-v1-manage-kyc_sharing-KybForm) |  |
| applicant | [KybApplicant](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-KybApplicant) | The stored main-form values echoed back. |
| ubos | repeated [KybUbo](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-KybUbo) | The stored beneficial owners, in submission order. |
| form_version | [uint32](../../scalar/#uint32) | The form version these values are bound to. |
| version | [uint64](../../scalar/#uint64) | The Applicant's version after this save; send it back on a transition (submit/withdraw) to act on exactly this revision without re-reading (a stale version is rejected as a conflict). |


</div>

</div>

<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-SaveKycApplicant"></a>

### SaveKycApplicant

<div class="api-idempotency">

[IDEMPOTENT](/docs/integration-guidance/idempotency/#request-categories)

</div>

Stores the applicant's KYC values against the form version the client is bound to (the provider's current version on the first save). While the applicant is rejected, the values must fill every field its form requires; to save partial progress, withdraw it to draft first.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-SaveKycApplicantRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-SaveKycApplicant--tzero-v1-manage-kyc_sharing-SaveKycApplicantRequest"></a>

#### SaveKycApplicantRequest
Stores an applicant's KYC values against the client's bound form version (the provider's current version on the first save).

| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_provider_id | [uint32](../../scalar/#uint32) |  |
| client_id | [string](../../scalar/#string) |  |
| applicant | [KycApplicant](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-KycApplicant) | The complete snapshot, sent on every save; an empty applicant clears all stored values. |
| form_version | optional [uint32](../../scalar/#uint32) | The form version the values were filled against. When the client is bound to a different version (on the first save, the provider's current version), the save fails with FailedPrecondition and stores nothing: read the form again (Create, then Get, for a new applicant) and refill the values. Unset skips this check. |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-SaveKycApplicantResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-SaveKycApplicant--tzero-v1-manage-kyc_sharing-SaveKycApplicantResponse"></a>

#### SaveKycApplicantResponse
Stored KYC values echoed back with the payout provider's form definition and the bound form_version.

| Field | Type | Description |
| ----- | ---- | ----------- |
| form | [KycForm](../../end-client-kyb/manage_kyc_sharing_form/#tzero-v1-manage-kyc_sharing-KycForm) |  |
| applicant | [KycApplicant](../../end-client-kyb/manage_kyc_sharing_common/#tzero-v1-manage-kyc_sharing-KycApplicant) | The stored values echoed back. |
| form_version | [uint32](../../scalar/#uint32) | The form version these values are bound to. |
| version | [uint64](../../scalar/#uint64) | The Applicant's version after this save; send it back on a transition (submit/withdraw) to act on exactly this revision without re-reading (a stale version is rejected as a conflict). |


</div>

</div>

<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-SubmitApplicant"></a>

### SubmitApplicant

<div class="api-idempotency">

[IDEMPOTENT](/docs/integration-guidance/idempotency/#request-categories)

</div>

Submits a draft Applicant — or resubmits a rejected one — for review, moving it to
`requested`. A no-op when the Applicant is already `requested`.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-SubmitApplicantRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-SubmitApplicant--tzero-v1-manage-kyc_sharing-SubmitApplicantRequest"></a>

#### SubmitApplicantRequest
Identifies the Applicant the Payout Requester submits for review, by payout provider and end-client reference.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_provider_id | [uint32](../../scalar/#uint32) |  |
| client_id | [string](../../scalar/#string) |  |
| version | [uint64](../../scalar/#uint64) | The Applicant version being submitted, from the last Get*Applicant read or save (0 is the initial version); a stale one is rejected as a conflict. no validation: any value is checked against the stored version. |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-SubmitApplicantResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-SubmitApplicant--tzero-v1-manage-kyc_sharing-SubmitApplicantResponse"></a>

#### SubmitApplicantResponse


This message has no fields defined.

</div>

</div>

<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-WithdrawApplicant"></a>

### WithdrawApplicant

<div class="api-idempotency">

[IDEMPOTENT](/docs/integration-guidance/idempotency/#request-categories)

</div>

Withdraws an Applicant back to `draft` from `requested`, `approved`, or `rejected`,
retaining its field values. A no-op when already `draft`.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-WithdrawApplicantRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-WithdrawApplicant--tzero-v1-manage-kyc_sharing-WithdrawApplicantRequest"></a>

#### WithdrawApplicantRequest
Identifies the Applicant the Payout Requester withdraws to `draft`, by payout provider and end-client reference.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_provider_id | [uint32](../../scalar/#uint32) |  |
| client_id | [string](../../scalar/#string) |  |
| version | [uint64](../../scalar/#uint64) | The Applicant version being withdrawn, from the last Get*Applicant read or save; a stale one is rejected as a conflict. no validation: any value is checked against the stored version. |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-WithdrawApplicantResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-WithdrawApplicant--tzero-v1-manage-kyc_sharing-WithdrawApplicantResponse"></a>

#### WithdrawApplicantResponse


This message has no fields defined.

</div>

</div>

<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-DeleteApplicant"></a>

### DeleteApplicant

<div class="api-idempotency">

[IDEMPOTENT](/docs/integration-guidance/idempotency/#request-categories)

</div>

Deletes a `draft` or `rejected` Applicant, freeing its identity for a fresh Applicant for the same
customer and provider; from `requested` or `approved`, withdraw to `draft` first.
Provider-side review transitions (approve/reject) live on KycApplicantProviderService.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-DeleteApplicantRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-DeleteApplicant--tzero-v1-manage-kyc_sharing-DeleteApplicantRequest"></a>

#### DeleteApplicantRequest
Identifies the `draft` or `rejected` Applicant the Payout Requester deletes, by payout provider and end-client reference.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_provider_id | [uint32](../../scalar/#uint32) |  |
| client_id | [string](../../scalar/#string) |  |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-DeleteApplicantResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycApplicantRequesterService-DeleteApplicant--tzero-v1-manage-kyc_sharing-DeleteApplicantResponse"></a>

#### DeleteApplicantResponse


This message has no fields defined.

</div>

</div>