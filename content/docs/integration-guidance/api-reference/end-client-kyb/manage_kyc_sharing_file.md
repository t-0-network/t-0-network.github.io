---
weight: 347
title: "File"
description: ""
icon: "article"
date: "2025-06-16T12:09:09+02:00"
lastmod: "2025-06-16T12:09:09+02:00"
draft: false
toc: true
---

<a name="tzero-v1-manage-kyc_sharing-KycFileService"></a>

## KycFileService
File storage for KYB/KYC sharing forms: a Payout Requester uploads a file (a
PDF or image) for one of its customers against a Payout Provider's form and
receives a stable file id to reference it; both sides can download it later.

| Method | Description |
| ------ | ----------- |
| [UploadFile](#tzero-v1-manage-kyc_sharing-KycFileService-UploadFile) (client stream) | Client-streaming upload (first message Metadata, then Chunks) that stores the file and returns its id. A retry with the same optional Metadata.upload_id returns the originally stored file; without it, each call stores a new file. |
| [DownloadFile](#tzero-v1-manage-kyc_sharing-KycFileService-DownloadFile) (server stream) | Server-streaming download of a previously uploaded file: the first response message carries Metadata (content type, advisory original name), the rest are Chunks of the file bytes. The file's Payout Requester can download it at any time, and its Payout Provider once the matching application is past draft; any other caller gets the same error as for a missing file. |


<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycFileService-UploadFile"></a>

### UploadFile

Client-streaming upload (first message Metadata, then Chunks) that stores the
file and returns its id. A retry with the same optional Metadata.upload_id
returns the originally stored file; without it, each call stores a new file.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-UploadFileRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycFileService-UploadFile--tzero-v1-manage-kyc_sharing-UploadFileRequest"></a>

#### stream UploadFileRequest {#uploadfilerequest}


| Field | Type | Description |
| ----- | ---- | ----------- |
| metadata | [UploadFileRequest.Metadata](#tzero-v1-manage-kyc_sharing-KycFileService-UploadFile--tzero-v1-manage-kyc_sharing-UploadFileRequest-Metadata) | **One of `payload`.** Exactly the first stream message. |
| chunk | [UploadFileRequest.Chunk](#tzero-v1-manage-kyc_sharing-KycFileService-UploadFile--tzero-v1-manage-kyc_sharing-UploadFileRequest-Chunk) | **One of `payload`.** Every message after the first. |


<a name="tzero-v1-manage-kyc_sharing-UploadFileRequest-Metadata"></a><a name="tzero-v1-manage-kyc_sharing-KycFileService-UploadFile--tzero-v1-manage-kyc_sharing-UploadFileRequest-Metadata"></a>

##### UploadFileRequest.Metadata


| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_provider_id | [uint32](../../scalar/#uint32) | The Payout Provider that owns the form this file is uploaded against. |
| client_id | [string](../../scalar/#string) | The Payout Requester's own reference for the end client (applicant), the same value as the applicant's client_id. |
| file_name | optional [string](../../scalar/#string) | Original uploaded filename, advisory only. Optional — API clients may omit it. |
| declared_content_type | optional [string](../../scalar/#string) | Advisory only; the effective content type is determined server-side. |
| upload_id | optional [string](../../scalar/#string) | Optional client-generated idempotency key (e.g. a UUID). When set, a retry with the same key (scoped to the authenticated Payout Requester) returns the originally stored file instead of creating a new one. |


<a name="tzero-v1-manage-kyc_sharing-UploadFileRequest-Chunk"></a><a name="tzero-v1-manage-kyc_sharing-KycFileService-UploadFile--tzero-v1-manage-kyc_sharing-UploadFileRequest-Chunk"></a>

##### UploadFileRequest.Chunk


| Field | Type | Description |
| ----- | ---- | ----------- |
| data | [bytes](../../scalar/#bytes) |  |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-UploadFileResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycFileService-UploadFile--tzero-v1-manage-kyc_sharing-UploadFileResponse"></a>

#### UploadFileResponse


| Field | Type | Description |
| ----- | ---- | ----------- |
| file_id | [int64](../../scalar/#int64) | Stable identifier for the stored file. |


</div>

</div>

<div class="api-method">

<a name="tzero-v1-manage-kyc_sharing-KycFileService-DownloadFile"></a>

### DownloadFile

<div class="api-idempotency">

[NO_SIDE_EFFECTS](/docs/integration-guidance/idempotency/#request-categories)

</div>

Server-streaming download of a previously uploaded file: the first response
message carries Metadata (content type, advisory original name), the rest are
Chunks of the file bytes. The file's Payout Requester can download it at any
time, and its Payout Provider once the matching application is past draft; any
other caller gets the same error as for a missing file.

<div class="api-message api-request">

<a name="tzero-v1-manage-kyc_sharing-DownloadFileRequest"></a><a name="tzero-v1-manage-kyc_sharing-KycFileService-DownloadFile--tzero-v1-manage-kyc_sharing-DownloadFileRequest"></a>

#### DownloadFileRequest


| Field | Type | Description |
| ----- | ---- | ----------- |
| file_id | [int64](../../scalar/#int64) | Stable id of the file to download, as returned by UploadFile and carried in the applicant's FileValue fields. |


</div>

<div class="api-message api-response">

<a name="tzero-v1-manage-kyc_sharing-DownloadFileResponse"></a><a name="tzero-v1-manage-kyc_sharing-KycFileService-DownloadFile--tzero-v1-manage-kyc_sharing-DownloadFileResponse"></a>

#### stream DownloadFileResponse {#downloadfileresponse}


| Field | Type | Description |
| ----- | ---- | ----------- |
| metadata | [DownloadFileResponse.Metadata](#tzero-v1-manage-kyc_sharing-KycFileService-DownloadFile--tzero-v1-manage-kyc_sharing-DownloadFileResponse-Metadata) | **One of `payload`.** Exactly the first stream message. |
| chunk | [DownloadFileResponse.Chunk](#tzero-v1-manage-kyc_sharing-KycFileService-DownloadFile--tzero-v1-manage-kyc_sharing-DownloadFileResponse-Chunk) | **One of `payload`.** Every message after the first. |


<a name="tzero-v1-manage-kyc_sharing-DownloadFileResponse-Metadata"></a><a name="tzero-v1-manage-kyc_sharing-KycFileService-DownloadFile--tzero-v1-manage-kyc_sharing-DownloadFileResponse-Metadata"></a>

##### DownloadFileResponse.Metadata


| Field | Type | Description |
| ----- | ---- | ----------- |
| content_type | [string](../../scalar/#string) | The effective content type of the stored file, determined server-side at upload time (e.g. application/pdf, image/png, image/jpeg). |
| file_name | optional [string](../../scalar/#string) | The original uploaded filename, advisory only. Optional — may be absent. |


<a name="tzero-v1-manage-kyc_sharing-DownloadFileResponse-Chunk"></a><a name="tzero-v1-manage-kyc_sharing-KycFileService-DownloadFile--tzero-v1-manage-kyc_sharing-DownloadFileResponse-Chunk"></a>

##### DownloadFileResponse.Chunk


| Field | Type | Description |
| ----- | ---- | ----------- |
| data | [bytes](../../scalar/#bytes) |  |


</div>

</div>