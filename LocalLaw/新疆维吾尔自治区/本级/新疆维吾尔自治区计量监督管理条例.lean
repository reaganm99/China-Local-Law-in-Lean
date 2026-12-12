import Std

/- 《新疆维吾尔自治区计量监督管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区计量监督管理条例»

/- 原文
第七条　计量检定机构自接到送检计量器具之日起，应当在15个工作日内完成检定、校准工作，确需延长时间的，应当与受检单位协商确定。
-/

/- 计量检定、校准办理期限。收到送检器具后按工作日计时；超过十五个工作日须确需延长并与受检单位协商确定。 -/
def article7DeadlineSatisfied (workingDays : Nat)
    (extensionNecessary extensionAgreed : Bool) : Bool :=
  decide (workingDays ≤ 15) || (extensionNecessary && extensionAgreed)

theorem over_limit_requires_agreed_extension (days : Nat)
    (necessary agreed : Bool) (late : 15 < days) :
    article7DeadlineSatisfied days necessary agreed = (necessary && agreed) := by
  simp [article7DeadlineSatisfied, Nat.not_le_of_lt late]

example : article7DeadlineSatisfied 15 false false = true := by decide
example : article7DeadlineSatisfied 16 true true = true := by decide
example : article7DeadlineSatisfied 16 true false = false := by decide

/- 原文
第十五条　任何单位和个人有权对计量违法行为举报、投诉。市场监督管理部门和其他有关部门应当在接到举报、投诉之日起七个工作日内作出是否受理的决定，通知举报、投诉者；不予受理的，应向举报、投诉者说明原因，并为举报、投诉者保密。
-/

/- 计量违法举报、投诉的办理。有关部门须在收到举报或投诉之日起七个工作日内作出是否受理的决定并通知；拒绝受理须说明原因，并对举报、投诉者保密。 -/
def article15ResponseSatisfied (decisionDays : Nat)
    (accepted notified reasonGiven confidential : Bool) : Bool :=
  decide (decisionDays ≤ 7) && notified && (accepted || reasonGiven) && confidential

theorem rejection_requires_explanation (days : Nat) (notified reason confidential : Bool)
    (compliant : article15ResponseSatisfied days false notified reason confidential = true) :
    reason = true := by
  cases reason <;> simp_all [article15ResponseSatisfied]

example : article15ResponseSatisfied 7 false true true true = true := by decide
example : article15ResponseSatisfied 7 false true false true = false := by decide
example : article15ResponseSatisfied 8 true true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区计量监督管理条例»
