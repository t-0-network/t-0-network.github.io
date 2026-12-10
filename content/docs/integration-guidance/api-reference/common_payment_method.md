---
weight: 337
title: "Payment Method"
description: ""
icon: "article"
date: "2025-06-16T12:09:09+02:00"
lastmod: "2025-06-16T12:09:09+02:00"
draft: false
toc: true
---
 <!-- end services -->


##  Requests And Response Types


<a name="tzero-v1-common-PaymentDetails"></a>

### PaymentDetails



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| sepa | [PaymentDetails.Sepa](#tzero-v1-common-PaymentDetails-Sepa) |  | SEPA (Single Euro Payments Area) - Euro bank transfers across European countries |
| swift | [PaymentDetails.Swift](#tzero-v1-common-PaymentDetails-Swift) |  | SWIFT (Society for Worldwide Interbank Financial Telecommunication) - International wire transfers Global (200+ countries) |
| ach | [PaymentDetails.Ach](#tzero-v1-common-PaymentDetails-Ach) |  | ACH (Automated Clearing House) - Electronic bank-to-bank transfers United States |
| domestic_wire | [PaymentDetails.DomesticWire](#tzero-v1-common-PaymentDetails-DomesticWire) |  | DomesticWire - US domestic wire transfer United States |
| fps | [PaymentDetails.Fps](#tzero-v1-common-PaymentDetails-Fps) |  | FPS (Faster Payments Service) United Kingdom |
| mpesa | [PaymentDetails.MPesa](#tzero-v1-common-PaymentDetails-MPesa) |  | **Deprecated.** M-Pesa - Mobile money transfer and payment service Kenya, Tanzania, Mozambique, DRC, Lesotho, Ghana, Egypt, South Africa  deprecated in favor of AfricanMobileMoney |
| gcash | [PaymentDetails.GCash](#tzero-v1-common-PaymentDetails-GCash) |  | GCash - Mobile wallet and payment platform Philippines |
| indian_bank_transfer | [PaymentDetails.IndianBankTransfer](#tzero-v1-common-PaymentDetails-IndianBankTransfer) |  | Indian Bank Transfer - Domestic electronic funds transfer (IMPS/NEFT/RTGS) India |
| pesonet | [PaymentDetails.Pesonet](#tzero-v1-common-PaymentDetails-Pesonet) |  | PESONet - Real-time domestic payments system Philippines |
| instapay | [PaymentDetails.Instapay](#tzero-v1-common-PaymentDetails-Instapay) |  | Instapay - Real-time domestic payments system Philippines |
| pakistan_bank_transfer | [PaymentDetails.PakistanBankTransfer](#tzero-v1-common-PaymentDetails-PakistanBankTransfer) |  | Pakistan Bank Transfer - Domestic bank transfers using Pakistani IBAN Pakistan |
| pakistan_mobile_wallet | [PaymentDetails.PakistanMobileWallet](#tzero-v1-common-PaymentDetails-PakistanMobileWallet) |  | Pakistan Mobile Wallet - JazzCash, Easypaisa, SadaPay, NayaPay and other wallets Pakistan |
| pix | [PaymentDetails.Pix](#tzero-v1-common-PaymentDetails-Pix) |  | PIX - Brazilian instant payment system Brazil |
| african_mobile_money | [PaymentDetails.AfricanMobileMoney](#tzero-v1-common-PaymentDetails-AfricanMobileMoney) |  | African Money - Kenya payment method |
| naps | [PaymentDetails.Cnaps](#tzero-v1-common-PaymentDetails-Cnaps) |  | The China National Advanced Payment System |
| nip | [PaymentDetails.Nip](#tzero-v1-common-PaymentDetails-Nip) |  | NIP - Nigeria Instant Payment system Nigeria |
| rtp | [PaymentDetails.Rtp](#tzero-v1-common-PaymentDetails-Rtp) |  | RTP - Real-Time Payments United States |
| chilean_bank_transfer | [PaymentDetails.ChileanBankTransfer](#tzero-v1-common-PaymentDetails-ChileanBankTransfer) |  | Chilean domestic bank transfer Chile |
| peru_bank_transfer | [PaymentDetails.PeruBankTransfer](#tzero-v1-common-PaymentDetails-PeruBankTransfer) |  | Peruvian domestic bank transfer Peru |
| argentinian_bank_transfer | [PaymentDetails.ArgentinianBankTransfer](#tzero-v1-common-PaymentDetails-ArgentinianBankTransfer) |  | Argentinian domestic bank transfer via CBU/CVU Argentina |
| mexican_bank_transfer | [PaymentDetails.MexicanBankTransfer](#tzero-v1-common-PaymentDetails-MexicanBankTransfer) |  | Mexican domestic bank transfer via SPEI/CLABE Mexico |
| colombian_ach | [PaymentDetails.ColombianAch](#tzero-v1-common-PaymentDetails-ColombianAch) |  | Colombian ACH bank transfer Colombia |
| colombian_breb | [PaymentDetails.ColombianBreb](#tzero-v1-common-PaymentDetails-ColombianBreb) |  | Colombian Bre-B high-speed payment rail Colombia |
| gip | [PaymentDetails.Gip](#tzero-v1-common-PaymentDetails-Gip) |  | GIP - Ghana Interbank Payment (GhIPSS) Ghana |
| uaefts | [PaymentDetails.Uaefts](#tzero-v1-common-PaymentDetails-Uaefts) |  | UAEFTS - UAE Funds Transfer System United Arab Emirates |
| vietqr | [PaymentDetails.VietQr](#tzero-v1-common-PaymentDetails-VietQr) |  | VietQR - QR-addressed bank transfer Vietnam |
| napas | [PaymentDetails.Napas](#tzero-v1-common-PaymentDetails-Napas) |  | NAPAS 247 - instant transfer by account or card Vietnam |
| fast | [PaymentDetails.Fast](#tzero-v1-common-PaymentDetails-Fast) |  | FAST - instant payment via IBAN or KOLAS proxy Turkey |
| promptpay | [PaymentDetails.PromptPay](#tzero-v1-common-PaymentDetails-PromptPay) |  | PromptPay - proxy-addressed instant transfer Thailand |
| thai_bank_transfer | [PaymentDetails.ThaiBankTransfer](#tzero-v1-common-PaymentDetails-ThaiBankTransfer) |  | Thai domestic bank transfer (ORFT/BAHTNET) Thailand |
| indonesian_bank_transfer | [PaymentDetails.IndonesianBankTransfer](#tzero-v1-common-PaymentDetails-IndonesianBankTransfer) |  | Indonesian domestic bank transfer (BI-FAST and other rails) Indonesia |
| indonesian_e_wallet | [PaymentDetails.IndonesianEWallet](#tzero-v1-common-PaymentDetails-IndonesianEWallet) |  | Indonesian e-wallet Indonesia |
| provider_defined | [PaymentDetails.ProviderDefined](#tzero-v1-common-PaymentDetails-ProviderDefined) |  | Provider-defined opaque envelope - format agreed off-network |
| sptr | [PaymentDetails.Sptr](#tzero-v1-common-PaymentDetails-Sptr) |  | SPTR - real-time gross settlement system Angola |







<a name="tzero-v1-common-PaymentDetails-Ach"></a>

### PaymentDetails.Ach



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| routing_number | [string](../scalar/#string) |  |  |
| account_number | [string](../scalar/#string) |  | The NACHA entry detail record defines the account number as alphanumeric; US account numbers containing letters are valid. |
| account_holder_name | [string](../scalar/#string) |  |  |
| account_type | [PaymentDetails.Ach.AchAccountType](#tzero-v1-common-PaymentDetails-Ach-AchAccountType) |  |  |
| payment_reference | [string](../scalar/#string) |  | Payment reference/description (optional) |







<a name="tzero-v1-common-PaymentDetails-AfricanMobileMoney"></a>

### PaymentDetails.AfricanMobileMoney



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| network | [PaymentDetails.AfricanMobileMoney.Network](#tzero-v1-common-PaymentDetails-AfricanMobileMoney-Network) |  | The phone network |
| beneficiary_phone | [string](../scalar/#string) |  | Phone number in international format without + sign Required: Yes |
| account_reference | [string](../scalar/#string) |  | Account reference (max 12 chars, alphanumeric) Required: Yes |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary name |







<a name="tzero-v1-common-PaymentDetails-ArgentinianBankTransfer"></a>

### PaymentDetails.ArgentinianBankTransfer
Argentinian domestic bank transfer via CBU or CVU.
CUIT/CUIL of the beneficiary is carried in Travel Rule Data, not here.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| account_number | [string](../scalar/#string) |  | CBU (traditional bank account) or CVU (virtual account, starts with "000"), exactly 22 digits. |







<a name="tzero-v1-common-PaymentDetails-ChileanBankTransfer"></a>

### PaymentDetails.ChileanBankTransfer
Chilean domestic bank transfer
Uses RUT (national taxpayer ID) as the beneficiary identifier.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| document_number | [string](../scalar/#string) |  | RUT of the beneficiary - 7-9 digits + check digit (K or 0-9). Example: "12345678-9", "1234567-K". |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary full name (max 45 chars). |
| bank_code | [string](../scalar/#string) |  | Destination bank code - 3 digits (e.g. "012" for BCI). |
| account_number | [string](../scalar/#string) |  | Destination account number - up to 18 digits (zero-padded by the provider if needed). |
| account_type | [PaymentDetails.ChileanBankTransfer.AccountType](#tzero-v1-common-PaymentDetails-ChileanBankTransfer-AccountType) | optional | Account type. Optional, but some payout routes require it; send it when known. |







<a name="tzero-v1-common-PaymentDetails-Cnaps"></a>

### PaymentDetails.Cnaps
The China National Advanced Payment System


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| account_number | [string](../scalar/#string) |  | 6-25 digits |
| cnaps_code | [string](../scalar/#string) |  | 12 digits (encodes the bank + branch) |
| beneficiary_name_local | [string](../scalar/#string) |  | Beneficiary name in Chinese characters |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary name in Latin characters |
| business | [PaymentDetails.Cnaps.Business](#tzero-v1-common-PaymentDetails-Cnaps-Business) |  |  |
| person | [PaymentDetails.Cnaps.Person](#tzero-v1-common-PaymentDetails-Cnaps-Person) |  |  |
| payment_reference | [string](../scalar/#string) |  | Payment reference/description (optional) |
| declarant | [PaymentDetails.Cnaps.Declarant](#tzero-v1-common-PaymentDetails-Cnaps-Declarant) | optional | Mainland China person in whose name the payment's balance-of-payments declaration is filed. Which party that person must represent is the payout provider's rule; a payout provider that needs a declarant refuses a payout without one. |







<a name="tzero-v1-common-PaymentDetails-Cnaps-Business"></a>

### PaymentDetails.Cnaps.Business



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| license_number | [string](../scalar/#string) |  | Business license number (Unified Social Credit Code) - 18 digits or uppercase letters |







<a name="tzero-v1-common-PaymentDetails-Cnaps-Declarant"></a>

### PaymentDetails.Cnaps.Declarant



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| name | [string](../scalar/#string) |  | Full name |
| id_number | [string](../scalar/#string) |  | ID number - 17 digits followed by a digit or X |
| mobile | [string](../scalar/#string) |  | Mobile number: digits, spaces, dashes and brackets, with an optional leading + |







<a name="tzero-v1-common-PaymentDetails-Cnaps-Person"></a>

### PaymentDetails.Cnaps.Person



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| id_number | [string](../scalar/#string) |  | ID number - 17 digits followed by a digit or X |







<a name="tzero-v1-common-PaymentDetails-ColombianAch"></a>

### PaymentDetails.ColombianAch
Colombian ACH (Automated Clearing House) bank transfer.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| document_number | [string](../scalar/#string) |  |  |
| document_type | [PaymentDetails.ColombianAch.DocumentType](#tzero-v1-common-PaymentDetails-ColombianAch-DocumentType) |  |  |
| bank_code | [string](../scalar/#string) |  |  |
| account_number | [string](../scalar/#string) |  |  |
| account_type | [PaymentDetails.ColombianAch.AccountType](#tzero-v1-common-PaymentDetails-ColombianAch-AccountType) |  |  |
| beneficiary_name | [string](../scalar/#string) |  |  |
| phone_number | [string](../scalar/#string) | optional | Beneficiary phone number. Optional, but some payout routes require it; send it when known. |







<a name="tzero-v1-common-PaymentDetails-ColombianBreb"></a>

### PaymentDetails.ColombianBreb
Colombian Bre-B high-speed payment rail from Banco de la Republica.
Same fields as ColombianAch except no phone_number.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| document_number | [string](../scalar/#string) |  |  |
| document_type | [PaymentDetails.ColombianBreb.DocumentType](#tzero-v1-common-PaymentDetails-ColombianBreb-DocumentType) |  |  |
| bank_code | [string](../scalar/#string) |  |  |
| account_number | [string](../scalar/#string) |  |  |
| account_type | [PaymentDetails.ColombianBreb.AccountType](#tzero-v1-common-PaymentDetails-ColombianBreb-AccountType) |  |  |
| beneficiary_name | [string](../scalar/#string) |  |  |







<a name="tzero-v1-common-PaymentDetails-DomesticWire"></a>

### PaymentDetails.DomesticWire



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| bank_name | [string](../scalar/#string) |  |  |
| bank_address | [string](../scalar/#string) |  |  |
| routing_number | [string](../scalar/#string) |  | ABA routing number (9 digits) |
| account_number | [string](../scalar/#string) |  |  |
| beneficiary_name | [string](../scalar/#string) |  | Capped at the width of the ISO 20022 creditor name element Fedwire carries. |
| beneficiary_address | [string](../scalar/#string) |  |  |
| wire_reference | [string](../scalar/#string) |  |  |







<a name="tzero-v1-common-PaymentDetails-Fast"></a>

### PaymentDetails.Fast
FAST - Turkish instant payment system. Addressed by IBAN or a KOLAS proxy.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| iban | [string](../scalar/#string) |  | Turkish IBAN (26 characters: TR + 2 check digits + 5-digit bank code + 1 reserved digit + 16-char alphanumeric account). |
| proxy | [PaymentDetails.Fast.Proxy](#tzero-v1-common-PaymentDetails-Fast-Proxy) |  | KOLAS proxy (mobile / email / national ID / passport). |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary's full name. |
| payment_reference | [string](../scalar/#string) | optional | Payment reference/description (optional). |







<a name="tzero-v1-common-PaymentDetails-Fast-Proxy"></a>

### PaymentDetails.Fast.Proxy



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| proxy_type | [PaymentDetails.Fast.Proxy.ProxyType](#tzero-v1-common-PaymentDetails-Fast-Proxy-ProxyType) |  | KOLAS proxy type - determines the format of value. |
| value | [string](../scalar/#string) |  | KOLAS proxy value; format depends on proxy_type: - MOBILE: international format (e.g. "+905XXXXXXXXX") - EMAIL: valid email address - NATIONAL_ID: Turkish national ID number - PASSPORT: passport number |







<a name="tzero-v1-common-PaymentDetails-Fps"></a>

### PaymentDetails.Fps



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| sort_code | [string](../scalar/#string) |  |  |
| account_number | [string](../scalar/#string) |  |  |
| beneficiary_name | [string](../scalar/#string) |  | Name registered on the destination account. Capped at the width of the FPS scheme's beneficiary account name field. |
| reference | [string](../scalar/#string) |  | Capped at the width of the FPS scheme's reference information field, which is narrower than the beneficiary name field. |







<a name="tzero-v1-common-PaymentDetails-GCash"></a>

### PaymentDetails.GCash



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| beneficiary_name | [string](../scalar/#string) |  |  |
| beneficiary_phone | [string](../scalar/#string) |  | Recipient phone |
| payment_reference | [string](../scalar/#string) |  |  |







<a name="tzero-v1-common-PaymentDetails-Gip"></a>

### PaymentDetails.Gip
GIP - Ghana Interbank Payment operated by GhIPSS.
Domestic bank transfers using a bank sort code and account number.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| sort_code | [string](../scalar/#string) |  | Destination bank sort code (6 numeric digits assigned by GhIPSS). |
| account_number | [string](../scalar/#string) |  | Destination account number. |
| account_name | [string](../scalar/#string) |  | Name registered on the destination account. |
| reference | [string](../scalar/#string) |  | Payment reference/description (optional). |







<a name="tzero-v1-common-PaymentDetails-IndianBankTransfer"></a>

### PaymentDetails.IndianBankTransfer



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| account_ifsc | [PaymentDetails.IndianBankTransfer.AccountIFSC](#tzero-v1-common-PaymentDetails-IndianBankTransfer-AccountIFSC) |  | 1) ACCOUNT + IFSC (NEFT/RTGS/IMPS P2A) |
| imps | [PaymentDetails.IndianBankTransfer.IMPS](#tzero-v1-common-PaymentDetails-IndianBankTransfer-IMPS) |  | 2) IMPS P2P (MOBILE + MMID) |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary name |
| beneficiary_type | [PaymentDetails.IndianBankTransfer.BeneficiaryType](#tzero-v1-common-PaymentDetails-IndianBankTransfer-BeneficiaryType) |  | Whether the beneficiary is an individual or a company. INR payout rails always require the distinction. |
| payment_reference | [string](../scalar/#string) |  |  |







<a name="tzero-v1-common-PaymentDetails-IndianBankTransfer-AccountIFSC"></a>

### PaymentDetails.IndianBankTransfer.AccountIFSC



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| account_number | [string](../scalar/#string) |  | Beneficiary bank account number |
| ifsc | [string](../scalar/#string) |  | IFSC code (11 characters: 4 letters + '0' + 6 alphanumeric). |







<a name="tzero-v1-common-PaymentDetails-IndianBankTransfer-IMPS"></a>

### PaymentDetails.IndianBankTransfer.IMPS
Method 2: IMPS P2P (Mobile + MMID)


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| beneficiary_phone | [string](../scalar/#string) |  | Indian mobile number (10 digits, starting from 6–9). |
| mmid | [string](../scalar/#string) |  | MMID: 7-digit Mobile Money Identifier. |







<a name="tzero-v1-common-PaymentDetails-IndonesianBankTransfer"></a>

### PaymentDetails.IndonesianBankTransfer
Indonesian domestic bank transfer (BI-FAST and other rails). Addressed by
account number, or by a BI-FAST proxy (mobile / email).


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| account | [PaymentDetails.IndonesianBankTransfer.Account](#tzero-v1-common-PaymentDetails-IndonesianBankTransfer-Account) |  | Bank account (Indonesian bank code + account number). |
| mobile | [string](../scalar/#string) |  | BI-FAST proxy: mobile number (international format). |
| email | [string](../scalar/#string) |  | BI-FAST proxy: email address. |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary's full name. |
| payment_reference | [string](../scalar/#string) | optional | Payment reference/description (optional). |







<a name="tzero-v1-common-PaymentDetails-IndonesianBankTransfer-Account"></a>

### PaymentDetails.IndonesianBankTransfer.Account



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| bank_code | [string](../scalar/#string) |  | Indonesian bank code. |
| account_number | [string](../scalar/#string) |  | Beneficiary account number. |







<a name="tzero-v1-common-PaymentDetails-IndonesianEWallet"></a>

### PaymentDetails.IndonesianEWallet
Indonesian e-wallet transfer (GoPay, OVO, DANA, ShopeePay, LinkAja, etc.).


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| provider | [string](../scalar/#string) |  | E-wallet provider name (e.g. GoPay, OVO, DANA, ShopeePay, LinkAja). |
| mobile_number | [string](../scalar/#string) |  | Indonesian mobile number linked to the wallet (international format). |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary's full name. |
| payment_reference | [string](../scalar/#string) | optional | Payment reference/description (optional). |







<a name="tzero-v1-common-PaymentDetails-Instapay"></a>

### PaymentDetails.Instapay



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| recipient_institution | [string](../scalar/#string) |  | Recipient institution: receiving bank or e‑money issuer selected from an InstaPay list. |
| recipient_identifier | [string](../scalar/#string) |  | Recipient identifier (one of): Account number, or Mobile number, or Email address, or QR code (scanned/uploaded “InstaPay QR”). |
| recipient_account_name | [string](../scalar/#string) |  | Recipient account name: the name as registered on the account or wallet. Capped at the width of the ISO 20022 creditor name element InstaPay carries. |
| purpose_of_transfer | [string](../scalar/#string) | optional | Purpose of Transfer (Optional/Mandatory depending on bank) |







<a name="tzero-v1-common-PaymentDetails-MPesa"></a>

### PaymentDetails.MPesa



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| beneficiary_phone | [string](../scalar/#string) |  | Phone number in international format without + sign Examples: 254708374149 (Kenya), 255712345678 (Tanzania), 256712345678 (Uganda) Required: Yes |
| account_reference | [string](../scalar/#string) |  | Account reference (max 12 chars, alphanumeric) Required: Yes |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary name |







<a name="tzero-v1-common-PaymentDetails-MexicanBankTransfer"></a>

### PaymentDetails.MexicanBankTransfer
Mexican domestic bank transfer via SPEI using a CLABE account number.
RFC of the beneficiary is carried in Travel Rule Data, not here.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary full name. |
| bank_code | [string](../scalar/#string) |  | Bank institution code. |
| account_number | [string](../scalar/#string) |  | CLABE (Clave Bancaria Estandarizada) - exactly 18 digits. Format: 3 digits bank code + 3 digits plaza code + 11 digits account + 1 check digit. |







<a name="tzero-v1-common-PaymentDetails-Napas"></a>

### PaymentDetails.Napas
NAPAS 247 - Vietnamese instant transfer addressed by account number or card number.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| bank_bin | [string](../scalar/#string) |  | NAPAS bank identifier (6 digits). |
| account_number | [string](../scalar/#string) |  | Account number (up to 19 digits). |
| card_number | [string](../scalar/#string) |  | Card number (16-19 digits). |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary's full name. |
| payment_reference | [string](../scalar/#string) | optional | Payment reference/description (optional). |







<a name="tzero-v1-common-PaymentDetails-Nip"></a>

### PaymentDetails.Nip
NIP - Nigeria Instant Payment system
Transfers are made using bank code and account number (NUBAN)


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| bank_code | [string](../scalar/#string) |  | Bank code (e.g., "00001") |
| account_number | [string](../scalar/#string) |  | Account number (NUBAN format) |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary's full name |
| payment_reference | [string](../scalar/#string) |  | Payment reference/description (optional) |







<a name="tzero-v1-common-PaymentDetails-PakistanBankTransfer"></a>

### PaymentDetails.PakistanBankTransfer
Pakistan Bank Transfer - Domestic transfers using Pakistani IBAN


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| iban | [string](../scalar/#string) |  | Pakistani IBAN (24 characters: PK + 2 check digits + 4-letter bank identifier + 16-char alphanumeric account) Example: PK36SCBL0000001123456702 |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary's full name |
| beneficiary_cnic | [string](../scalar/#string) | optional | (Optional) Beneficiary CNIC (13 digits, no dashes) — sometimes required by receiving banks |
| payment_reference | [string](../scalar/#string) |  | Payment reference/description |







<a name="tzero-v1-common-PaymentDetails-PakistanMobileWallet"></a>

### PaymentDetails.PakistanMobileWallet
Pakistan Mobile Wallet - JazzCash, Easypaisa, SadaPay, NayaPay and other wallets
Transfers are made using the mobile number linked to the wallet account; CNIC is required for verification


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| wallet_provider | [PaymentDetails.PakistanMobileWallet.PakistanWalletProvider](#tzero-v1-common-PaymentDetails-PakistanMobileWallet-PakistanWalletProvider) |  | Wallet provider |
| mobile_number | [string](../scalar/#string) |  | Mobile number linked to the wallet (Pak local 03XXXXXXXXX or international 923XXXXXXXXX) |
| cnic | [string](../scalar/#string) |  | CNIC (Computerized National Identity Card) - 13 digits without dashes |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary's full name as registered with the wallet |
| payment_reference | [string](../scalar/#string) | optional | Payment reference/description (optional) |







<a name="tzero-v1-common-PaymentDetails-PeruBankTransfer"></a>

### PaymentDetails.PeruBankTransfer
Peruvian domestic bank transfer (PEN, USD-PE)


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| document_number | [string](../scalar/#string) |  | Document number of the beneficiary. Per document_type: DNI up to 8 digits; CE and RUC may be longer. |
| document_type | [PaymentDetails.PeruBankTransfer.DocumentType](#tzero-v1-common-PaymentDetails-PeruBankTransfer-DocumentType) | optional | Document type. Optional - defaults to DNI on the provider side if unset. |
| bank_code | [string](../scalar/#string) |  | Destination bank code (mapped to provider-specific bank codes internally). |
| account_number | [string](../scalar/#string) |  | Destination account number. |
| account_type | [PaymentDetails.PeruBankTransfer.AccountType](#tzero-v1-common-PaymentDetails-PeruBankTransfer-AccountType) |  |  |







<a name="tzero-v1-common-PaymentDetails-Pesonet"></a>

### PaymentDetails.Pesonet



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| recipient_financial_institution | [string](../scalar/#string) |  | Recipient institution: receiving bank or participating non‑bank chosen from a PESONet list. |
| recipient_identifier | [string](../scalar/#string) |  | Recipient identifier: Account number (some banks also allow email/mobile). |
| recipient_account_name | [string](../scalar/#string) |  | Recipient account name: the name as registered on the account. Capped at the width of the ISO 20022 creditor name element PESONet carries. |
| purpose_of_transfer | [string](../scalar/#string) | optional | Purpose of Transfer (Optional/Mandatory depending on bank) |
| recipient_address_email | [string](../scalar/#string) | optional | Recipient's Address/Email (Optional/Mandatory depending on bank) |







<a name="tzero-v1-common-PaymentDetails-Pix"></a>

### PaymentDetails.Pix
Pix payment instructions using a key pair, a BR Code, or both.
When br_code is present, it is the payment instruction to present to the payer.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| key_type | [PaymentDetails.Pix.KeyType](#tzero-v1-common-PaymentDetails-Pix-KeyType) |  | Pix key type; supplied together with key_value when a separate key is available. no validation: key presence is constrained by the message-level key-pair rule. |
| key_value | [string](../scalar/#string) |  | Pix key value; its format is determined by key_type. CPF: 11 digits; CNPJ: 14 digits; EMAIL: email address. PHONE: international format (e.g., "+5511999999999"). EVP: UUID with hyphens (e.g., "123e4567-e89b-12d3-a456-426614174000"). |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary's full name |
| beneficiary_tax_id | [string](../scalar/#string) | optional | (Optional) Beneficiary's CPF (11 digits) or CNPJ (14 digits) for verification |
| payment_reference | [string](../scalar/#string) | optional | Payment reference; for QR-based payments, carries the Pix txid used for reconciliation, distinct from the payment's end-to-end ID. |
| br_code | [string](../scalar/#string) | optional | Complete Pix Copia e Cola payload. Present it unchanged as copyable text or encode it unchanged into a QR image; do not substitute a transfer by key. |
| br_code_expires_at | [google.protobuf.Timestamp](../scalar/#google-protobuf-Timestamp) |  | Provider-reported validity deadline for receipt of funds associated with br_code. Late-payment handling is agreed with the provider; absence means unspecified. no validation: historical expiry is valid; br_code presence is constrained at message level. |







<a name="tzero-v1-common-PaymentDetails-PromptPay"></a>

### PaymentDetails.PromptPay
PromptPay - Thai instant transfer addressed by a registered proxy.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| proxy_type | [PaymentDetails.PromptPay.ProxyType](#tzero-v1-common-PaymentDetails-PromptPay-ProxyType) |  | Proxy type - determines the format of identifier. |
| identifier | [string](../scalar/#string) |  | Proxy value; format depends on proxy_type: - MOBILE: Thai mobile number - NATIONAL_ID: 13-digit Thai national ID - TAX_ID: Thai tax identification number |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary's full name. |
| payment_reference | [string](../scalar/#string) | optional | Payment reference/description (optional). |







<a name="tzero-v1-common-PaymentDetails-ProviderDefined"></a>

### PaymentDetails.ProviderDefined
Provider-defined envelope for payment details that intentionally stay outside
the Network protocol. The provider and requester agree the payload format
off-network (JSON, protobuf bytes, YAML, XML, a barcode/auth-code instruction
format, or any other provider-specific encoding). The payload is opaque and
forwarded to the provider without interpretation.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payload | [bytes](../scalar/#bytes) |  | Opaque provider-defined payload; maximum 10 KiB. Format agreed off-network. |







<a name="tzero-v1-common-PaymentDetails-Rtp"></a>

### PaymentDetails.Rtp
RTP - Real-Time Payments (USA)
Real-time bank-to-bank transfers using routing and account numbers


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| routing_number | [string](../scalar/#string) |  | ABA routing number (9 digits) |
| account_number | [string](../scalar/#string) |  |  |
| account_type | [PaymentDetails.Rtp.RtpAccountType](#tzero-v1-common-PaymentDetails-Rtp-RtpAccountType) |  |  |
| bank_name | [string](../scalar/#string) |  |  |
| payment_reference | [string](../scalar/#string) |  | Payment reference/description (optional) |







<a name="tzero-v1-common-PaymentDetails-Sepa"></a>

### PaymentDetails.Sepa



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| iban | [string](../scalar/#string) |  |  |
| beneficiary_name | [string](../scalar/#string) |  |  |
| payment_reference | [string](../scalar/#string) |  |  |







<a name="tzero-v1-common-PaymentDetails-Sptr"></a>

### PaymentDetails.Sptr
SPTR - Angolan real-time gross settlement system. Kwanza (AOA) transfers
addressed by IBAN.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| iban | [string](../scalar/#string) |  | Angolan IBAN without spaces (25 characters: AO + 2 check digits + the 21-digit NBA account number). |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary's full name. |
| bank_name | [string](../scalar/#string) |  | Name of the bank that holds the beneficiary account. |
| payment_reference | [string](../scalar/#string) | optional | Payment reference/description (optional). |







<a name="tzero-v1-common-PaymentDetails-Swift"></a>

### PaymentDetails.Swift



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| swift_code | [string](../scalar/#string) |  | Beneficiary's bank SWIFT/BIC code (8 or 11 characters). The party prefix is alphanumeric. |
| account_number | [string](../scalar/#string) |  | Beneficiary's account number (format varies by country) Could be IBAN, account number, or other format |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary's full name |
| beneficiary_address | [string](../scalar/#string) |  | Beneficiary's address |
| payment_reference | [string](../scalar/#string) |  |  |
| bank_name | [string](../scalar/#string) |  | Beneficiary's bank name |
| bank_country | [string](../scalar/#string) |  | Beneficiary's bank country (ISO 3166-1 alpha-2) |
| intermediary_bank | [PaymentDetails.Swift.IntermediaryBank](#tzero-v1-common-PaymentDetails-Swift-IntermediaryBank) |  |  |







<a name="tzero-v1-common-PaymentDetails-Swift-IntermediaryBank"></a>

### PaymentDetails.Swift.IntermediaryBank
Intermediary bank details (optional)


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| swift_code | [string](../scalar/#string) |  |  |
| bank_name | [string](../scalar/#string) |  |  |
| account_number | [string](../scalar/#string) |  |  |







<a name="tzero-v1-common-PaymentDetails-ThaiBankTransfer"></a>

### PaymentDetails.ThaiBankTransfer
Thai domestic bank transfer (ORFT online transfer, BAHTNET RTGS).


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| bank_code | [string](../scalar/#string) |  | Thai bank code. |
| account_number | [string](../scalar/#string) |  | Beneficiary account number (up to 15 digits). |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary's full name. |
| payment_reference | [string](../scalar/#string) | optional | Payment reference/description (optional). |







<a name="tzero-v1-common-PaymentDetails-Uaefts"></a>

### PaymentDetails.Uaefts
UAEFTS - UAE Funds Transfer System operated by the Central Bank of the UAE.
Domestic transfers addressed by IBAN.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| iban | [string](../scalar/#string) |  | UAE IBAN (23 characters: AE + 2 check digits + 19 digits). |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary's full name. |
| purpose_code | [string](../scalar/#string) |  | CBUAE purpose-of-payment code (3 uppercase letters). Format-checked only; the code list changes regularly and is intentionally not validated here. |
| payment_reference | [string](../scalar/#string) | optional | Payment reference/description (optional). |







<a name="tzero-v1-common-PaymentDetails-VietQr"></a>

### PaymentDetails.VietQr
VietQR - Vietnamese bank transfer addressed by a resolved QR code.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| bank_bin | [string](../scalar/#string) |  | NAPAS bank identifier (6 digits). |
| account_number | [string](../scalar/#string) |  | Beneficiary account number (up to 19 digits). |
| beneficiary_name | [string](../scalar/#string) |  | Beneficiary's full name. |
| payment_reference | [string](../scalar/#string) | optional | Payment reference/description (optional). |






 <!-- end messages -->


<a name="tzero-v1-common-PaymentDetails-Ach-AchAccountType"></a>

### PaymentDetails.Ach.AchAccountType


| Name | Number | Description |
| ---- | ------ | ----------- |
| ACH_ACCOUNT_TYPE_UNSPECIFIED | 0 |  |
| ACH_ACCOUNT_TYPE_CHECKING | 10 |  |
| ACH_ACCOUNT_TYPE_SAVINGS | 20 |  |



<a name="tzero-v1-common-PaymentDetails-AfricanMobileMoney-Network"></a>

### PaymentDetails.AfricanMobileMoney.Network


| Name | Number | Description |
| ---- | ------ | ----------- |
| NETWORK_UNDEFINED | 0 |  |
| NETWORK_M_PESA | 10 |  |
| NETWORK_AIRTEL | 20 |  |
| NETWORK_MTN | 30 |  |
| NETWORK_VODACOM | 40 |  |
| NETWORK_ORANGE | 50 |  |
| NETWORK_VODAFONE | 60 |  |
| NETWORK_FREE | 70 |  |
| NETWORK_ZAMTEL | 80 |  |



<a name="tzero-v1-common-PaymentDetails-ChileanBankTransfer-AccountType"></a>

### PaymentDetails.ChileanBankTransfer.AccountType


| Name | Number | Description |
| ---- | ------ | ----------- |
| ACCOUNT_TYPE_UNSPECIFIED | 0 |  |
| ACCOUNT_TYPE_CHECKING | 10 | Cuenta Corriente |
| ACCOUNT_TYPE_VISTA | 20 | Cuenta Vista / Cuenta RUT |
| ACCOUNT_TYPE_SAVINGS | 40 | Cuenta de Ahorro |



<a name="tzero-v1-common-PaymentDetails-ColombianAch-AccountType"></a>

### PaymentDetails.ColombianAch.AccountType


| Name | Number | Description |
| ---- | ------ | ----------- |
| ACCOUNT_TYPE_UNSPECIFIED | 0 |  |
| ACCOUNT_TYPE_SAVINGS | 10 | Cuenta de Ahorros |
| ACCOUNT_TYPE_CHECKING | 20 | Cuenta Corriente |



<a name="tzero-v1-common-PaymentDetails-ColombianAch-DocumentType"></a>

### PaymentDetails.ColombianAch.DocumentType


| Name | Number | Description |
| ---- | ------ | ----------- |
| DOCUMENT_TYPE_UNSPECIFIED | 0 |  |
| DOCUMENT_TYPE_CC | 10 | CC - Cedula de Ciudadania |
| DOCUMENT_TYPE_CE | 20 | CE - Cedula de Extranjeria |
| DOCUMENT_TYPE_NIT | 30 | NIT - Numero de Identificacion Tributaria (business tax ID) |
| DOCUMENT_TYPE_TI | 40 | TI - Tarjeta de Identidad |
| DOCUMENT_TYPE_PP | 50 | PP - Pasaporte |



<a name="tzero-v1-common-PaymentDetails-ColombianBreb-AccountType"></a>

### PaymentDetails.ColombianBreb.AccountType


| Name | Number | Description |
| ---- | ------ | ----------- |
| ACCOUNT_TYPE_UNSPECIFIED | 0 |  |
| ACCOUNT_TYPE_SAVINGS | 10 | Cuenta de Ahorros |
| ACCOUNT_TYPE_CHECKING | 20 | Cuenta Corriente |



<a name="tzero-v1-common-PaymentDetails-ColombianBreb-DocumentType"></a>

### PaymentDetails.ColombianBreb.DocumentType


| Name | Number | Description |
| ---- | ------ | ----------- |
| DOCUMENT_TYPE_UNSPECIFIED | 0 |  |
| DOCUMENT_TYPE_CC | 10 | CC - Cedula de Ciudadania |
| DOCUMENT_TYPE_CE | 20 | CE - Cedula de Extranjeria |
| DOCUMENT_TYPE_NIT | 30 | NIT - Numero de Identificacion Tributaria (business tax ID) |
| DOCUMENT_TYPE_TI | 40 | TI - Tarjeta de Identidad |
| DOCUMENT_TYPE_PP | 50 | PP - Pasaporte |



<a name="tzero-v1-common-PaymentDetails-Fast-Proxy-ProxyType"></a>

### PaymentDetails.Fast.Proxy.ProxyType


| Name | Number | Description |
| ---- | ------ | ----------- |
| PROXY_TYPE_UNSPECIFIED | 0 |  |
| PROXY_TYPE_MOBILE | 10 | Mobile phone number |
| PROXY_TYPE_EMAIL | 20 | Email address |
| PROXY_TYPE_NATIONAL_ID | 30 | National ID number |
| PROXY_TYPE_PASSPORT | 40 | Passport number |



<a name="tzero-v1-common-PaymentDetails-IndianBankTransfer-BeneficiaryType"></a>

### PaymentDetails.IndianBankTransfer.BeneficiaryType


| Name | Number | Description |
| ---- | ------ | ----------- |
| BENEFICIARY_TYPE_UNSPECIFIED | 0 |  |
| BENEFICIARY_TYPE_INDIVIDUAL | 10 | Natural person. |
| BENEFICIARY_TYPE_COMPANY | 20 | Business entity. |



<a name="tzero-v1-common-PaymentDetails-PakistanMobileWallet-PakistanWalletProvider"></a>

### PaymentDetails.PakistanMobileWallet.PakistanWalletProvider


| Name | Number | Description |
| ---- | ------ | ----------- |
| PAKISTAN_WALLET_PROVIDER_UNSPECIFIED | 0 |  |
| PAKISTAN_WALLET_PROVIDER_JAZZCASH | 10 |  |
| PAKISTAN_WALLET_PROVIDER_EASYPAISA | 20 |  |
| PAKISTAN_WALLET_PROVIDER_SADAPAY | 30 |  |
| PAKISTAN_WALLET_PROVIDER_NAYAPAY | 40 |  |
| PAKISTAN_WALLET_PROVIDER_OTHER | 100 |  |



<a name="tzero-v1-common-PaymentDetails-PeruBankTransfer-AccountType"></a>

### PaymentDetails.PeruBankTransfer.AccountType


| Name | Number | Description |
| ---- | ------ | ----------- |
| ACCOUNT_TYPE_UNSPECIFIED | 0 |  |
| ACCOUNT_TYPE_CHECKING | 10 |  |
| ACCOUNT_TYPE_SAVINGS | 20 |  |



<a name="tzero-v1-common-PaymentDetails-PeruBankTransfer-DocumentType"></a>

### PaymentDetails.PeruBankTransfer.DocumentType


| Name | Number | Description |
| ---- | ------ | ----------- |
| DOCUMENT_TYPE_UNSPECIFIED | 0 |  |
| DOCUMENT_TYPE_DNI | 10 | DNI - Documento Nacional de Identidad (max 8 digits) |
| DOCUMENT_TYPE_CE | 20 | CE - Carnet de Extranjeria (foreigner ID) |
| DOCUMENT_TYPE_RUC | 30 | RUC - Registro Unico de Contribuyentes (business tax ID) |



<a name="tzero-v1-common-PaymentDetails-Pix-KeyType"></a>

### PaymentDetails.Pix.KeyType


| Name | Number | Description |
| ---- | ------ | ----------- |
| KEY_TYPE_UNSPECIFIED | 0 |  |
| KEY_TYPE_CPF | 10 | CPF - Cadastro de Pessoas Físicas (Individual Taxpayer Registry) - 11 digits |
| KEY_TYPE_CNPJ | 20 | CNPJ - Cadastro Nacional da Pessoa Jurídica (Business Tax ID) - 14 digits |
| KEY_TYPE_EMAIL | 30 | Email address |
| KEY_TYPE_PHONE | 40 | Phone number in international format |
| KEY_TYPE_EVP | 50 | EVP - Random key (UUID format) |



<a name="tzero-v1-common-PaymentDetails-PromptPay-ProxyType"></a>

### PaymentDetails.PromptPay.ProxyType


| Name | Number | Description |
| ---- | ------ | ----------- |
| PROXY_TYPE_UNSPECIFIED | 0 |  |
| PROXY_TYPE_MOBILE | 10 | Mobile phone number |
| PROXY_TYPE_NATIONAL_ID | 20 | National ID number (13 digits) |
| PROXY_TYPE_TAX_ID | 30 | Tax identification number |



<a name="tzero-v1-common-PaymentDetails-Rtp-RtpAccountType"></a>

### PaymentDetails.Rtp.RtpAccountType


| Name | Number | Description |
| ---- | ------ | ----------- |
| RTP_ACCOUNT_TYPE_UNSPECIFIED | 0 |  |
| RTP_ACCOUNT_TYPE_CHECKING | 10 |  |
| RTP_ACCOUNT_TYPE_SAVINGS | 20 |  |



<a name="tzero-v1-common-PaymentMethodType"></a>

### PaymentMethodType


| Name | Number | Description |
| ---- | ------ | ----------- |
| PAYMENT_METHOD_TYPE_UNSPECIFIED | 0 |  |
| PAYMENT_METHOD_TYPE_SEPA | 10 |  |
| PAYMENT_METHOD_TYPE_SWIFT | 20 |  |
| PAYMENT_METHOD_TYPE_ACH | 50 |  |
| PAYMENT_METHOD_TYPE_DOMESTIC_WIRE | 60 |  |
| PAYMENT_METHOD_TYPE_FPS | 70 |  |
| PAYMENT_METHOD_TYPE_M_PESA | 80 | deprecated in favor of PAYMENT_METHOD_TYPE_AFRICAN_MOBILE_MONEY |
| PAYMENT_METHOD_TYPE_G_CASH | 90 |  |
| PAYMENT_METHOD_TYPE_INDIAN_BANK_TRANSFER | 100 |  |
| PAYMENT_METHOD_TYPE_PESONET | 110 |  |
| PAYMENT_METHOD_TYPE_INSTAPAY | 120 |  |
| PAYMENT_METHOD_TYPE_PAKISTAN_BANK_TRANSFER | 130 | Pakistan domestic bank transfer via IBAN |
| PAYMENT_METHOD_TYPE_PAKISTAN_MOBILE_WALLET | 140 | Pakistan mobile wallet (JazzCash, Easypaisa, etc.) - sometimes also called ID Wallet |
| PAYMENT_METHOD_TYPE_PIX | 150 | PIX - Brazilian instant payment system |
| PAYMENT_METHOD_TYPE_AFRICAN_MOBILE_MONEY | 160 | African Mobile Money  - Mobile money system across multiple countries: Kenya (Mpesa, Airtel), Tanzania, Mozambique, DRC, Lesotho, Ghana, Egypt, South Africa etc. |
| PAYMENT_METHOD_TYPE_CNAPS | 170 | The China National Advanced Payment System |
| PAYMENT_METHOD_TYPE_NIP | 180 | NIP - Nigeria Instant Payment system |
| PAYMENT_METHOD_TYPE_RTP | 190 | RTP - Real-Time Payments (USA) |
| PAYMENT_METHOD_TYPE_CHILEAN_BANK_TRANSFER | 200 | Chilean domestic bank transfer (CLP) |
| PAYMENT_METHOD_TYPE_PERU_BANK_TRANSFER | 210 | Peruvian domestic bank transfer (PEN, USD-PE) |
| PAYMENT_METHOD_TYPE_ARGENTINIAN_BANK_TRANSFER | 220 | Argentinian domestic bank transfer via CBU/CVU (ARS) |
| PAYMENT_METHOD_TYPE_MEXICAN_BANK_TRANSFER | 230 | Mexican domestic bank transfer via SPEI/CLABE (MXN) |
| PAYMENT_METHOD_TYPE_COLOMBIAN_ACH | 240 | Colombian ACH bank transfer (COP) |
| PAYMENT_METHOD_TYPE_COLOMBIAN_BREB | 250 | Colombian Bre-B high-speed payment rail (COP) |
| PAYMENT_METHOD_TYPE_GIP | 260 | GIP - Ghana Interbank Payment (GhIPSS) |
| PAYMENT_METHOD_TYPE_UAEFTS | 270 | UAEFTS - UAE Funds Transfer System (United Arab Emirates) |
| PAYMENT_METHOD_TYPE_VIETQR | 280 | VietQR - Vietnamese QR-addressed bank transfer |
| PAYMENT_METHOD_TYPE_NAPAS | 290 | NAPAS 247 - Vietnamese instant transfer by account or card |
| PAYMENT_METHOD_TYPE_FAST | 300 | FAST - Turkish instant payment system (Turkey) |
| PAYMENT_METHOD_TYPE_PROMPTPAY | 310 | PromptPay - Thai proxy-addressed instant transfer (Thailand) |
| PAYMENT_METHOD_TYPE_THAI_BANK_TRANSFER | 320 | Thai domestic bank transfer - ORFT/BAHTNET (Thailand) |
| PAYMENT_METHOD_TYPE_INDONESIAN_BANK_TRANSFER | 330 | Indonesian domestic bank transfer - BI-FAST and other rails (Indonesia) |
| PAYMENT_METHOD_TYPE_INDONESIAN_E_WALLET | 340 | Indonesian e-wallet - GoPay, OVO, DANA, ShopeePay, LinkAja, etc. (Indonesia) |
| PAYMENT_METHOD_TYPE_PROVIDER_DEFINED | 350 | Provider-defined envelope: payment details whose structure is defined by the provider and agreed with the requester off-network. The payload is opaque and forwarded to the provider without interpretation. |
| PAYMENT_METHOD_TYPE_SPTR | 360 | SPTR - Angolan real-time gross settlement system (Angola) |


 <!-- end enums -->


