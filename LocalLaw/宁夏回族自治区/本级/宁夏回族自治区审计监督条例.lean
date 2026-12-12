import Std

/- 《宁夏回族自治区审计监督条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2023-11-30
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区审计监督条例»

/- 原文
第十条　县级以上人民政府审计机关对本级人民政府和上一级审计机关负责并报告工作，审计业务以上级审计机关领导为主。
审计机关根据工作需要，经本级人民政府批准，可以在其审计管辖范围内设立派出机构。派出机构根据审计机关的授权，依法进行审计工作。
-/

/- 第二款设立派出机构。派出机构设立须有工作需要、经本级政府批准并位于审计管辖范围内。 -/
def canEstablishAuditBranch (needed approved inJurisdiction : Bool) : Prop :=
  needed = true ∧ approved = true ∧ inJurisdiction = true

theorem auditBranchApprovedInJurisdiction (needed approved inJurisdiction : Bool)
    (eligible : canEstablishAuditBranch needed approved inJurisdiction) :
    approved = true ∧ inJurisdiction = true :=
  eligible.2

example : canEstablishAuditBranch true true true := by unfold canEstablishAuditBranch; decide
example : ¬canEstablishAuditBranch true false true := by unfold canEstablishAuditBranch; decide

/- 原文
第三十四条　审计机关应当根据审计项目计划确定的审计事项组成审计组，并在实施审计三日前，向被审计对象送达审计通知书。因特殊情况，经县级以上人民政府审计机关负责人批准，审计机关可以直接持审计通知书进行审计。
被审计单位应当配合审计机关的工作，并提供必要的工作条件。
-/

/- 第一款审计通知期限及特别程序。通常至少提前三日向被审计对象送达通知书。特殊情况经县级以上人民政府审计机关负责人批准后，可以直接持通知书进行审计。 -/
def auditNoticeCompliant (delivered carried special approved : Bool) (leadDays : Nat) : Prop :=
  (delivered = true ∧ 3 ≤ leadDays) ∨
  (carried = true ∧ special = true ∧ approved = true)

theorem shortAuditNoticeRequiresExceptionApproval (delivered carried special approved : Bool)
    (leadDays : Nat) (short : leadDays < 3)
    (compliant : auditNoticeCompliant delivered carried special approved leadDays) :
    special = true ∧ approved = true := by
  rcases compliant with regular | exceptional
  · exact False.elim (Nat.not_le_of_lt short regular.2)
  · exact exceptional.2

example : auditNoticeCompliant true false false false 3 := by unfold auditNoticeCompliant; decide
example : auditNoticeCompliant false true true true 0 := by unfold auditNoticeCompliant; decide
example : ¬auditNoticeCompliant false true true false 0 := by unfold auditNoticeCompliant; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区审计监督条例»
