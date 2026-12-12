import Std

/- 《江苏省邮政条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
-/

namespace LocalLaw.«江苏省».«本级».«江苏省邮政条例»

/- 原文
第二十三条　邮政企业从业人员投交包裹和给据印刷品时，收件人或者代收人确认包装完好、重量相符的，应当予以签收；发现外包装破损等异常情况时，有权要求当面开拆验视，对内件短少、损毁或者与运单不符的，可以拒绝签收，并在运单上注明原因、时间，签署姓名。邮政企业与寄件人另有约定的，从其约定。
-/

/- 包裹及给据印刷品的拒签。外包装异常时可要求当面开拆验视。验视发现内件短少、损毁或与运单不符时，可拒签并在运单记录原因、时间和姓名。另有约定的从约定。 -/
def defaultRefusalAllowed
    (inspected short damaged mismatch agreement : Bool) : Bool :=
  inspected && (short || damaged || mismatch) && !agreement

theorem waybillMismatchAllowsRefusal (short damaged : Bool) :
    defaultRefusalAllowed true short damaged true false = true := by
  simp [defaultRefusalAllowed]

example : defaultRefusalAllowed true true false false false = true := by decide
example : defaultRefusalAllowed true false false false false = false := by decide
example : defaultRefusalAllowed true false true false true = false := by decide

/- 原文
第二十八条　邮政企业设置提供邮政普遍服务的邮政营业场所，应当在正式营业前五日内书面报邮政管理部门备案。
邮政企业撤销提供邮政普遍服务的邮政营业场所或者停止办理、限制办理邮政普遍服务业务，应当经邮政管理部门批准后向社会公告。
邮政企业设置邮政普遍服务代办网点，或者将邮政普遍服务自办网点转为代办网点，应当报邮政管理部门备案。
-/

/- 邮政普遍服务的审批及公告。邮政企业撤销邮政普遍服务营业场所或者停止、限制办理邮政普遍服务业务，须获邮政管理部门批准后向社会公告。 -/
def approvalAndNoticeSatisfied (withdraw stop restrict approved announced : Bool)
    (approvalOrder announcementOrder : Nat) : Bool :=
  !(withdraw || stop || restrict) ||
    (approved && announced && decide (approvalOrder < announcementOrder))

theorem priorAnnouncementFails (approved announced : Bool)
    (approvalOrder announcementOrder : Nat) (h : announcementOrder ≤ approvalOrder) :
    approvalAndNoticeSatisfied true false false approved announced
      approvalOrder announcementOrder = false := by
  have notLater : ¬ approvalOrder < announcementOrder := Nat.not_lt.mpr h
  simp [approvalAndNoticeSatisfied, notLater]

example : approvalAndNoticeSatisfied false true false true true 1 2 = true := by decide
example : approvalAndNoticeSatisfied false false true false true 1 2 = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省邮政条例»
