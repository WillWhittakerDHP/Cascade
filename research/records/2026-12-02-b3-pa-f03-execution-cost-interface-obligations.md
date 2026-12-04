---
id: 2026-12-02-b3-pa-f03-execution-cost-interface-obligations
kind: obligation
version: N
state: open
author: Book III preparation (row PA-F03)
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-b3-pa-f03-execution-cost-interface-obligations.md'
books: [III]
concepts: [verification, execution, cost, conservativity, correctness]
migrated: true
---

# Execution, cost and interface obligations triggered by an executable construction (Book III PA-F03)

**Original row:** Book III register `PA-F03` · Execution, cost and interface obligations triggered by an executable construction. **Standing in the source:** downstream.

**Question.** For an executable procedure or a new semantic class, which correctness and cost obligations arise?

**Remaining obligation.** Conditional: these apply only to a proposed procedure or extension. Then: an independent denotational meaning and an end-to-end correctness theorem on a stated supported fragment; unsupported, exhausted, no-admissible and underdetermined kept distinguishable; total cost accounted, not only the solver phase; locality claims with a global-consistency guard; conservativity proved, not assumed, for added vocabulary. A reopening of Book I needs an exact failing example, a missing theorem or a proved obstruction.

**Discriminator.** A procedure that returns a definite answer on an input outside its proved fragment, or a local answer when a remote constraint makes the family empty.

**Source IDs (as given).** Later Book Obligations: OC-01, OC-02, OC-03, RT-1, RT-2, RT-3, RT-4, RT-5, RT-6; Formal obligations: OC.1, OC.2, B3, CONS, S6; Foundation Register §4: CONS; Attachment review: E, Q5

Evidence: the source's 'Evidence and scope' list for this row (Lean anchors, generality labels, reported results) is not copied; read it in the original identified above. Not a new result.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-b3-pa-f03-execution-cost-interface-obligations.md), where it was `obligation`, status `deferred`.
Its disposition there: Downstream in the Book III register: presupposes state and process or lies outside Book III; carried, not worked in Book III.
Aliases: `BookIII:PA-F03`.

Sources recorded there:
- Book III pre-Phase-A OPPORTUNITIES_AND_OBLIGATIONS.md (sha256 7cfe5b1c…100a; supplied by the Owner, CL04_Register_Sources.zip, 2026-12-02), entry PA-F03

*Migration note:* Version N: this is the pre-Phase-A Book III register row copied as it stood, not reconciled with any B3-A0x/A1x return, so its vocabulary predates the N-r2 lock; 1.0.0 is the alternative if the preparation register is read as part of the 1.0.0 account. Earlier status deferred (downstream) carried as open; the deferral's reason is in the text.
