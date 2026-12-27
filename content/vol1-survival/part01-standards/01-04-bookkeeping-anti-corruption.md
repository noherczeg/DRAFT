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

[METHOD] Require independent authorization and review for every public-stock movement.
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

### Set Up the Accounts

[METHOD] Start with a short list and add an account only when a decision needs it.

| Number | Account | Class | Normal balance |
|---:|---|---|---|
| 110 | Public Grain Stock | Asset | Debit |
| 120 | Workshop Stock | Asset | Debit |
| 210 | Labor Owed to Members | Liability | Credit |
| 310 | Common Fund | Equity | Credit |
| 410 | Trade Income | Income | Credit |
| 510 | Food Used | Expense | Debit |

[FACT] After every balanced entry, assets plus expenses equal liabilities plus equity plus income.
<!-- source: Pacioli, Summa de arithmetica, 1494; algebraic identity of double entry -->

### Declare the Accounting Unit

[METHOD] Choose one accounting unit and publish what it represents.
A village may use one hour of ordinary labor or a fixed mass of stored grain.
Record the valuation of each good and the date it was approved.
Do not change old entries when a valuation changes; post a dated adjustment.

> **Why This Rule Exists:** A hidden valuation change moves wealth between people without any visible transfer.

## Separation of Duties

[METHOD] Assign three different roles:

1. Custodian stores and releases material against authorization.
2. Recorder issues the ledger entry from evidence.
3. Reviewer independently reconciles the count and entry.

A person outside these three roles authorizes each withdrawal.
The custodian cannot authorize a withdrawal from the stock they hold.
The recorder cannot control the stock.
The reviewer cannot perform either role being reviewed.

> **Why This Rule Exists:** Theft or error then needs cooperation between people instead of one unobserved action.

### Work with Few People

[METHOD] Never merge custody and review, even in a very small group.
Exchange reviewers with a neighboring village when only two people are available.
Declare family, debt, or business ties before each review.
Replace any reviewer who has a personal interest in the result.

### Hand Over a Store

1. Stop all issues from the store.
2. Count every item with the outgoing and incoming custodians present.
3. Let the reviewer count a sample separately.
4. Record shortages, damage, and surplus before anyone signs.
5. Change the locks or transfer every key.
6. Sign the count with the date and time.
7. Restart issues only after all three people sign.

> **Why This Rule Exists:** Without a joint count, nobody can show which custodian held a missing item.

[METHOD] Rotate role assignments at planned intervals without allowing rotation to erase accountability.
Document transfers, shortages, and corrections during each handoff.
Two signatures do not establish independence when both people performed the same work or copied the same unchecked value.

## Transaction Procedure

[METHOD] Complete one transaction before starting the next.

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

### Post the Journal

The workshop later uses 4 kg of the grain to feed its workers.
At 2 accounting units per kg, that use costs 8 units.

| Entry | Date | Account | Debit | Credit |
|---:|---|---|---:|---:|
| 1 | 2027-03-01 | Public Grain Stock | 1,000 | |
| 1 | 2027-03-01 | Common Fund | | 1,000 |
| 2 | 2027-03-04 | Workshop Stock | 20 | |
| 2 | 2027-03-04 | Public Grain Stock | | 20 |
| 3 | 2027-03-05 | Food Used | 8 | |
| 3 | 2027-03-05 | Workshop Stock | | 8 |

### Prepare a Trial Balance

[METHOD] List every account balance at each close, and total both columns.

| Account | Debit balance | Credit balance |
|---|---:|---:|
| Public Grain Stock | 980 | |
| Workshop Stock | 12 | |
| Food Used | 8 | |
| Common Fund | | 1,000 |
| **Total** | **1,000** | **1,000** |

If totals differ, stop and search in this order:

1. Add both columns again.
2. Look for one missing amount equal to the difference.
3. Look for an amount equal to half the difference, posted on the wrong side.
4. Test whether the difference divides by 9, which suggests swapped digits.
5. Trace every entry since the last correct close.

> **Why This Rule Exists:** Forcing the totals to match hides the error and destroys the evidence needed to find it.

### Correct an Error

[METHOD] Keep the wrong entry readable.

1. Draw one ink line through a wrong figure before posting.
2. Write the correct figure beside it, with initials, date, and reason.
3. After posting, reverse the wrong entry with an equal opposite entry.
4. Post the correct entry under a new number.
5. Link all three entry numbers.
6. Obtain reviewer approval.

### Keep a Stock Card

| Date | Document | Quantity received | Issued | Balance |
|---|---|---:|---:|---:|
| 2027-03-01 | Count 001 | 500 kg | | 500 kg |
| 2027-03-04 | Chit 014 | | 10 kg | 490 kg |

The 490 kg balance at 2 units per kg equals the 980-unit ledger balance.
Weigh or count the stock without first showing the counter this figure.

> **Why This Rule Exists:** A person who knows the expected answer tends to find it.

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

[METHOD] Use a written fact sheet:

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

### Resolve in Order

[METHOD] Follow the same steps for every person, whatever their status.

1. Record the claim in the claimant's words within one day.
2. Protect disputed goods, records, and samples.
3. Give the other party the claim and time to answer.
4. List the facts that both parties accept.
5. Assign an independent check for each disputed fact.
6. Offer a voluntary settlement before a decision.
7. Let the decision maker state the evidence, reason, and remedy in writing.
8. Allow one review by a person who took no part in the decision.
9. Record completion of the remedy.

> **Why This Rule Exists:** A fixed order protects the weaker party and stops evidence from disappearing.

Worked case: a buyer receives 92 kg of grain against a receipt for 100 kg.

| Question | Finding |
|---|---|
| Agreed fact | Receipt states 100 kg; sacks remained sealed |
| Independent check | Seller's scale reads 100 kg for a true load of 92 kg |
| Reversible remedy | Seller supplies 8 kg, and both sign a new receipt |
| System correction | Scale removed from service; earlier sales reviewed |

These steps address trade and stock disputes only.
Criminal law and government remain local decisions outside this manual.

## Public Audit

[METHOD] Publish account totals and stock counts in a public reference room.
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

### Run a Surprise Count

1. Let the reviewer choose the store and time without notice.
2. Stop issues and seal the store.
3. Select all high-value items and at least ten other items by lot.
4. Count items to records, then trace other items from shelf to records.
5. Record every difference before asking for an explanation.
6. Recount any difference with a second person.
7. Publish the result and the correction.

> **Why This Rule Exists:** Counting in both directions finds missing goods and goods that were never recorded.

### Watch for Warning Signs

| Sign | First check |
|---|---|
| Missing or repeated receipt numbers | Account for every number in the book |
| Custodian never takes leave | Rotate the role and perform a full count |
| Many entries just below the review limit | Combine related entries and review them together |
| Frequent corrections by one person | Check training, then source evidence |
| Records always agree perfectly | Repeat the count without showing the balance |

A warning sign starts a check; it does not prove theft.
Protect people who report concerns in good faith.

> **Why This Rule Exists:** False accusation silences honest reporting as effectively as punishment does.

### Protect the Records

Store ledger copies in two buildings above the flood level [2.5].
Copy each closed month by hand, and let another person compare the totals.
Keep ledgers and evidence for at least ten years.

## Preventive Maintenance & Failure Modes

[METHOD] Use provisional intervals until transaction volume and local loss history support a reviewed revision.
Reconcile after every suspected loss or custody breach even between scheduled counts.

> **Why This Rule Exists:** Frequent independent reconciliation limits the time an omission or custody error can remain hidden.

| Component / Step | Interval | Failure Symptom | Corrective Action |
|---|---|---|---|
| Ledger balance | Before every close | Debits differ from credits, or balanced entries lack evidence | Freeze posting; trace source records and independently review accounts |
| Public stock count | Monthly and after suspected loss | Physical quantity differs from the supporting stock record | Secure stock, preserve evidence, investigate, and post a reviewed correction |
| Role assignment | Before each handoff and monthly | One person controls incompatible custody and review tasks | Separate duties and independently recheck affected transactions |
| Dispute log | Before remedy and monthly | Missing evidence, conflicting facts, or unsigned remedy | Suspend irreversible allocation until the record is complete |
