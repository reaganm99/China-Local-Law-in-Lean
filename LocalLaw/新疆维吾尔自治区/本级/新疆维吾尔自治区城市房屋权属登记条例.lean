import Std

/- 《新疆维吾尔自治区城市房屋权属登记条例》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 ff8080816f21a161016f287d15d911a6
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区城市房屋权属登记条例»

/- 原文
第十七条　登记机构自受理登记申请之日起，应当在下列时限内作出是否准予登记的决定，公告所需时间除外：
（一）异议登记、限制处分登记2个工作日；
（二）初始登记、变更登记、注销登记、预告登记、他项权登记10个工作日；
（三）转移登记30个工作日。
因特殊原因需要延长登记时限的，经登记机构负责人批准可以延长，但最长不得超过原时限的一倍。
-/

/- 登记决定时限。以登记种类确定基本工作日，扣除公告时间。因特殊原因经负责人批准可延长，增加的工作日不得超过基本时限。 -/
inductive RegistrationKind where
  | objection | dispositionRestriction | initial | change | cancellation | advance | otherRight | transfer

def baseWorkingDays : RegistrationKind → Nat
  | .objection | .dispositionRestriction => 2
  | .initial | .change | .cancellation | .advance | .otherRight => 10
  | .transfer => 30

def withinDecisionDeadline (kind : RegistrationKind) (elapsedWorkingDays noticeWorkingDays extension : Nat)
    (specialReason approved : Bool) : Bool :=
  (extension == 0 || (specialReason && approved && decide (extension ≤ baseWorkingDays kind))) &&
    decide (elapsedWorkingDays - noticeWorkingDays ≤ baseWorkingDays kind + extension)

theorem approvedTransferAtLimit : withinDecisionDeadline .transfer 67 7 30 true true = true := by decide

example : withinDecisionDeadline .objection 4 2 0 false false = true := by decide
example : withinDecisionDeadline .transfer 61 0 31 true true = false := by decide
example : withinDecisionDeadline .initial 11 0 1 true false = false := by decide

/- 原文
第二十一条　登记申请人要求撤回登记申请的，应当在登记机构作出登记决定前提出；登记申请事项需要发布公告的，应当在公告发布前提出。
-/

/- 撤回登记申请的提出时点。撤回应在登记决定作出前提出，应公告的事项还须在公告发布前提出。 -/
def withdrawalTimely (decisionMade noticeRequired noticePublished : Bool) : Bool :=
  !decisionMade && (!noticeRequired || !noticePublished)

theorem noticeAlreadyPublishedBarsWithdrawal :
    withdrawalTimely false true true = false := by decide

example : withdrawalTimely false true false = true := by decide
example : withdrawalTimely true false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区城市房屋权属登记条例»
