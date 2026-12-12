import Std

/- 《宁夏回族自治区法律援助条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-07-31
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区法律援助条例»

/- 原文
第四条　县级以上人民政府应当将法律援助工作纳入国民经济和社会发展规划、基本公共服务体系，将法律援助经费列入本级财政预算，建立动态调整机制，保障法律援助事业与本地区的经济社会协调发展。
自治区财政设立法律援助专项补贴资金，对市、县（市、区）给予补贴。鼓励社会组织和个人为法律援助提供捐助。
法律援助经费应当专款专用，接受财政、审计部门的监督。
-/

/- 县级以上人民政府的法律援助经费保障（第一款、第三款）。经费列入本级财政预算，建立动态调整机制，专款专用，并接受财政、审计监督。 -/
def aidFundingRequirements (inBudget hasAdjustment dedicated financeOversight auditOversight : Bool) : Bool :=
  inBudget && hasAdjustment && dedicated && financeOversight && auditOversight

theorem budgetDoesNotReplaceAdjustment (dedicated financeOversight auditOversight : Bool) :
    aidFundingRequirements true false dedicated financeOversight auditOversight = false := by
  rfl

example : aidFundingRequirements true true true true true = true := by decide
example : aidFundingRequirements true true true true false = false := by decide

/- 原文
第十七条　法律援助机构应当自收到法律援助申请之日起七日内进行审查，作出是否给予法律援助的决定。决定给予法律援助的，应当自作出决定之日起三日内指派法律援助人员为受援人提供法律援助；决定不给予法律援助的，应当书面告知申请人，并说明理由。
申请人提交的申请材料不齐全的，法律援助机构应当一次性告知申请人需要补充的材料或者要求申请人作出说明。申请人未按要求补充材料或者作出说明的，视为撤回申请。
-/

/- 法律援助机构审查、决定及后续办理时限（第一款）。自收到申请之日起七日内审查并作出决定。给予援助的，决定后三日内指派；不给予的，须书面告知并说明理由。 -/
inductive AidOutcome where
  | granted (daysFromDecisionToAssignment : Nat)
  | denied (writtenNotice reasonsGiven : Bool)

def aidDecisionRequirements (daysFromReceiptToDecision : Nat) (outcome : AidOutcome) : Bool :=
  decide (daysFromReceiptToDecision ≤ 7) &&
    match outcome with
    | .granted days => decide (days ≤ 3)
    | .denied written reasons => written && reasons

theorem lateDecisionFailsBothOutcomes (days : Nat) (outcome : AidOutcome)
    (late : 7 < days) : aidDecisionRequirements days outcome = false := by
  simp [aidDecisionRequirements, Nat.not_le.mpr late]

example : aidDecisionRequirements 7 (.granted 3) = true := by decide
example : aidDecisionRequirements 7 (.granted 4) = false := by decide
example : aidDecisionRequirements 7 (.denied true true) = true := by decide
example : aidDecisionRequirements 7 (.denied true false) = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区法律援助条例»
