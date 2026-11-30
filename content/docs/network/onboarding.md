---
weight: 210
title: "Onboarding"
description: ""
icon: "article"
date: "2025-06-16T12:09:09+02:00"
lastmod: "2025-06-16T12:09:09+02:00"
draft: false
toc: true
---

Payment providers join the T-0 Network through a comprehensive onboarding process designed to ensure both technical compatibility and regulatory compliance. The onboarding journey begins with Know Your Business (KYB) verification, currently handled through a manual review process in the initial network iteration. This process validates the provider's regulatory standing, operational capabilities, and financial stability.

Following successful KYB approval, providers must complete several technical integration steps. Each provider generates an ECDSA private key for cryptographic operations within the network, then registers these items with the network:

- Public key of that key pair
- Webhook URL
- Settlement wallets, at most one per [supported chain](../supported-chains/). Ethereum and Binance Smart Chain wallets use `0x` addresses, and a TRON wallet uses a TRON address that starts with `T`.

In the sandbox, the provider registers its wallets itself. In production, t-0 registers them. This registration establishes the provider's digital identity and enables secure communication and settlement operations.

For features outside the payment flows, such as [End-Client KYB](/docs/network/end-client-kyb-flow/), you use the same key pair. T-0 enables it for the Management API. See [Management API Key](/docs/integration-guidance/introduction/#management-api-key).

Credit relationships form the foundation of network liquidity, and providers must establish bilateral credit limits with counterparties before beginning payment operations. These credit limits define the maximum amount each provider is willing to extend to counterparties before requiring settlement, creating a distributed liquidity pool that enables efficient payment routing.

The onboarding process concludes with technical integration testing, where providers validate their API implementations and settlement procedures before going live on the network. This comprehensive approach ensures that all network participants meet both technical and operational standards required for reliable cross-border payment processing.
