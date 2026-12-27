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

Require independent authorization and review for every public-stock movement.
Define any high-value threshold before using it to select review intensity.

| Field | Required entry |
|---|---|
| Date | ISO 8601 date from [1.2] |
| Transaction | Sequential identifier |
| Account | Approved account name and normal balance class |
| Debit | Left-side posting; its effect depends on the account class |
| Credit | Right-side posting; its effect depends on the account class |
| Evidence | Receipt, issue chit, or count record |
| Operator | Person entering record |
| Reviewer | Independent person |

[STD-05] Post equal total debits and credits for every transaction.
Balanced totals are necessary but do not prove correct accounts, amounts, ownership, or custody.

[METHOD] Classify accounts before posting.
Assets and expenses normally increase with debits and decrease with credits.
Liabilities, equity, and income normally increase with credits and decrease with debits.
Record quantities in supporting stock records; post their approved accounting value in the ledger.

> **Why This Rule Exists:** Equal totals can hide omitted transactions, wrong accounts, and offsetting errors, so independent evidence and reconciliation remain necessary.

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

1. Custodian stores and releases material against authorization.
2. Recorder issues the ledger entry from evidence.
3. Reviewer independently reconciles the count and entry.

A person outside these three roles authorizes each withdrawal.
The custodian cannot authorize a withdrawal from the stock they hold.
The recorder cannot control the stock.
The reviewer cannot perform either role being reviewed.

[METHOD] Rotate role assignments at planned intervals without allowing rotation to erase accountability.
Document transfers, shortages, and corrections during each handoff.
Two signatures do not establish independence when both people performed the same work or copied the same unchecked value.

## Transaction Procedure

1. Identify buyer, seller, or internal user and the authorizing record.
2. Count and inspect the goods independently of the custodian when practical.
3. Issue a sequentially numbered receipt or issue chit.
4. Select the affected accounts from their normal balance classes.
5. Record equal debit and credit amounts in the declared accounting unit.
   Keep physical quantities only in linked supporting quantity records.
6. Obtain independent review of accounts, amounts, evidence, and custody.
7. Archive the evidence with the transaction identifier.
8. Reconcile physical stock to its supporting quantity record.
9. Investigate differences before signing closure.

Worked stock issue:

* Issue 10 kg of grain from public stock to a workshop.
* Decrease Public Grain Stock by 10 kg and increase Workshop Stock by 10 kg in quantity records.
* If the approved valuation is 2 accounting units per kg, debit Workshop Stock Asset 20 accounting units.
* Credit Public Grain Stock Asset 20 accounting units in the financial ledger.
* Retain the issue chit, valuation basis, and both quantity balances.
* Do not record the transfer as an expense merely because public stock decreased; expense recognition depends on use or consumption.

A balanced entry can still use the wrong accounts.
Reconcile account balances, source evidence, and physical quantities independently.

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

Assign different people as advocate for each party, recorder, and decision maker.
Keep the dispute log separate from the financial ledger; link them by transaction identifier.

[METHOD] Begin with a reversible remedy.
Pause irreversible allocation until evidence is reconciled.
Escalate an unresolved dispute only after the fact sheet is complete.

## Public Audit

Publish account totals and stock counts in a public reference room.
Protect individual privacy while exposing public custody.
Audit every high-value public transaction and a sample of the rest.

> **Why This Rule Exists:** Published totals let people outside the three roles detect errors or collusion within them.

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
  - "EVIDENCE"
  - "PUBLISH"
  - "RECONCILE"
```

## Preventive Maintenance & Failure Modes

[METHOD] Use provisional intervals until transaction volume and local loss history support a reviewed revision.
Reconcile after every suspected loss or custody breach even between scheduled counts.

> **Why This Rule Exists:** Frequent independent reconciliation limits the time an omission or custody error can remain hidden.

| Component / Step | Interval and trigger | Failure Symptom | Corrective Action |
|---|---|---|---|
| Ledger balance | Before every close | Debits differ from credits, or balanced entries lack evidence | Freeze posting; trace source records and independently review accounts |
| Public stock count | Monthly and after suspected loss | Physical quantity differs from the supporting stock record | Secure stock, preserve evidence, investigate, and post a reviewed correction |
| Role assignment | Before each handoff and monthly | One person controls incompatible custody and review tasks | Separate duties and independently recheck affected transactions |
| Dispute log | Before remedy and monthly | Missing evidence, conflicting facts, or unsigned remedy | Suspend irreversible allocation until the record is complete |
