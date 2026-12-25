---
id: "1.4"
title: "Double-Entry Bookkeeping, Separation of Duties & Dispute-Resolution Primitives"
volume: 1
part: 1
version: "1.1"
scaffolding: false
tier: "village"
depends_on: ["1.1", "1.2", "1.3"]
page_budget: 20
diagram_ratio_target: 0.41
fact_audit_status: "unverified"
fact_verified_by: []
---

# 1.4 Bookkeeping and Dispute Resolution

## Double-Entry Ledger

[STD-05] Record every transaction in debit and credit columns.
Record immutable ink entries.
Cross out errors with a single line.
Keep the original entry visible.
Never erase or conceal a correction.

Require two sign-offs for high-value or public stock.

| Field | Required entry |
|---|---|
| Date | ISO 8601 date from [1.2] |
| Account | Approved account name |
| Debit | Positive debit amount |
| Credit | Equal credit amount |
| Evidence | Receipt or issue chit |
| Operator | Person entering record |
| Reviewer | Independent person |

[FACT] A valid double-entry transaction leaves total debits equal to total credits.
<!-- source: Primary Reference: STD-05 -->

> **Why This Rule Exists:** Equal totals expose omissions and concealment before inventory or trust fails.

```diagram-spec
id: fig-1-4-01
type: schematic
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Transaction source
  - Debit account
  - Credit account
  - Receipt
  - Review signature
labels_exact:
  - "SOURCE"
  - "DEBIT"
  - "CREDIT"
  - "EVIDENCE"
  - "REVIEW"
```

## Separation of Duties

Assign three different roles:

1. Custodian stores the material.
2. Recorder issues the ledger entry.
3. Reviewer reconciles the count and entry.

The custodian cannot approve the same withdrawal.
The recorder cannot control the stock.
The reviewer cannot perform both roles.

[METHOD] Rotate role assignments at planned intervals.
Document transfers, shortages, and corrections during each handoff.

## Transaction Procedure

1. Identify buyer, seller, or internal user.
2. Count and inspect the goods.
3. Issue a numbered receipt.
4. Record debit and credit.
5. Obtain independent review.
6. Archive evidence.
7. Reconcile the stock count.
8. Sign the closure.

```diagram-spec
id: fig-1-4-02
type: flowchart
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Request
  - Stock check
  - Ledger entry
  - Independent review
  - Archive
labels_exact:
  - "REQUEST"
  - "COUNT"
  - "RECORD"
  - "CHECK"
  - "ARCHIVE"
```

## Dispute Resolution

Use a written fact sheet:

* What was agreed.
* What changed.
* What evidence exists.
* Who held custody.
* What independent check applies.
* What remedy is reversible.

Use separate roles for advocate, recorder, and decision reviewer.
Keep the dispute log out of the personal ledger.

[METHOD] Begin with a reversible remedy.
Pause irreversible allocation until evidence is reconciled.
Escalate only after the fact sheet is complete.

## Public Audit

Publish account totals and stock counts in a public reference room.
Protect individual privacy while exposing public custody.
Audit a sample of transactions and full public high-value transactions.

> **Why This Rule Exists:** Public totals deter hidden transfers while role separation catches ordinary errors.

```diagram-spec
id: fig-1-4-03
type: flowchart
scale: schematic-nts
projection: none
dimensions_mm: 170x110
elements:
  - Ledger
  - Inventory
  - Evidence
  - Public summary
  - Reconciliation
labels_exact:
  - "LEDGER"
  - "STOCK"
  - "PROOF"
  - "POST"
  - "RECONCILE"
```

# Preventive Maintenance & Failure Modes

> **Why This Rule Exists:** Regular reconciliation prevents small omission or custody errors from becoming irreversible financial loss.

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Ledger balance | Weekly | Debits do not equal credits | Freeze posting and reconcile from the last close |
| Public stock count | Monthly | Physical stock differs from ledger | Investigate evidence and corrected entries |
| Role assignment | Quarterly | One person holds custody and review | Reassign duties and recheck prior records |
| Dispute log | Monthly | Missing evidence or unsigned remedy | Suspend allocation until the record is complete |
