import Std

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 2007-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法»

/- 原文
第二十三条　城市人民政府可以根据道路交通情况，对进入城市中心区域的大型货车、摩托车、人力和机动三轮车的总量或者时间进行限制，限制内容应当经过听证后决定并公布。
-/

/- 城市人民政府决定并公布进入中心区域的车辆总量或时段限制。限制内容应先经听证再决定并公布。以同一时间轴上的序号表示程序顺序。 -/
def vehicleRestrictionProcedure (hearingAt decisionAt publicationAt : Nat) : Prop :=
  hearingAt < decisionAt ∧ decisionAt ≤ publicationAt

theorem vehicleRestrictionRejectsLateHearing (hearingAt decisionAt publicationAt : Nat)
    (late : decisionAt ≤ hearingAt) :
    ¬ vehicleRestrictionProcedure hearingAt decisionAt publicationAt := by
  intro procedure
  exact Nat.not_lt_of_ge late procedure.1

example : vehicleRestrictionProcedure 1 2 2 := by unfold vehicleRestrictionProcedure; decide
example : ¬ vehicleRestrictionProcedure 3 2 4 := by unfold vehicleRestrictionProcedure; decide

/- 原文
第五十四条　当事人共同请求公安机关交通管理部门对损害赔偿调解的，应当提出书面申请，并提供相应的证明。申请书应当载明具体的赔偿请求、理由。
公安机关交通管理部门应当自收到当事人的申请之日起3个工作日内，作出是否受理的决定，并书面告知申请人。
-/

/- 共同申请交通事故损害赔偿调解的材料及受理决定程序。申请须为书面并附相应证明，载明具体赔偿请求和理由；收到申请后应在三工作日内决定是否受理，并书面告知。 -/
def mediationApplicationComplete (written evidence specificClaim reasons : Bool) : Bool :=
  written && evidence && specificClaim && reasons

def mediationDecisionCompliant (workdaysToDecision : Nat) (writtenNotice : Bool) : Prop :=
  workdaysToDecision ≤ 3 ∧ writtenNotice = true

theorem mediationDecisionRejectsFourthWorkday (writtenNotice : Bool) :
    ¬ mediationDecisionCompliant 4 writtenNotice := by
  intro decision
  exact (by decide : ¬ (4 ≤ 3)) decision.1

example : mediationApplicationComplete true true true true = true := by decide
example : mediationApplicationComplete true true false true = false := by decide
example : mediationDecisionCompliant 3 true := by unfold mediationDecisionCompliant; decide
example : ¬ mediationDecisionCompliant 2 false := by unfold mediationDecisionCompliant; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法»
