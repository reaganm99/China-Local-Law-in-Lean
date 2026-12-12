import Std

/-!
《桂林市政务服务条例》 · 2026年2月28日通过，2026年5月28日广西壮族自治区人大常委会批准，2026年6月10日公布
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6

第13条　政务服务部门对非其主管的相关政策规定或审批监管信息有疑问的，可以函告有关部门。有关部门应自收到函告之日起三个工作日内作出明确书面回复。

限于有关部门收到本条所述函告的情形。自收函之日起计算的工作日数、回复是否明确及是否采用书面形式，均由外部核定。
-/

namespace LocalLaw.«广西壮族自治区».«桂林市».«政务服务»

/- 原文 · 第十三条（全文）
第十三条　政务服务部门对不属于本部门主管的行业规划、技术标准规范、工作规程等相关政策规定或者审批监管信息存在疑问的，可以采取函告方式与有关部门进行沟通。有关部门应当自收到函告之日起三个工作日内作出明确书面回复。
-/
def meetsResponseRequirement (elapsedWorkingDays : Nat) (clear written : Bool) : Prop :=
  elapsedWorkingDays ≤ 3 ∧ clear = true ∧ written = true

theorem fourth_working_day_exceeds_response_deadline (elapsedWorkingDays : Nat)
    (clear written : Bool) (h : 4 ≤ elapsedWorkingDays) :
    ¬ meetsResponseRequirement elapsedWorkingDays clear written := by
  intro response
  exact Nat.not_succ_le_self 3 (Nat.le_trans h response.1)

example : meetsResponseRequirement 3 true true := by unfold meetsResponseRequirement; decide
example : ¬ meetsResponseRequirement 4 true true := by unfold meetsResponseRequirement; decide
example : ¬ meetsResponseRequirement 3 false true := by unfold meetsResponseRequirement; decide
example : ¬ meetsResponseRequirement 3 true false := by unfold meetsResponseRequirement; decide

end LocalLaw.«广西壮族自治区».«桂林市».«政务服务»
