import Std

/- 《南京市城乡居民最低生活保障条例》
南京市人民代表大会常务委员会 · 索引公布日 2010-12-09
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
-/

namespace LocalLaw.«江苏省».«南京市».«南京市城乡居民最低生活保障条例»

/- 原文
第十四条　最低生活保障金数额应当按照其家庭人均收入低于当地最低生活保障标准之间的差额确定。对高龄老人、残疾人、大重病患者等有特殊困难的最低生活保障对象，应当适当上浮其保障标准或者给予特殊照顾。
-/

/- 低保基础金额。以标准减去家庭人均收入确定基础金额。 -/
def baseAllowance (standard income : Nat) : Nat :=
  standard - income

theorem income_add_base_allowance {standard income : Nat} (h : income ≤ standard) :
    income + baseAllowance standard income = standard := by
  unfold baseAllowance
  omega

example : baseAllowance 800 600 = 200 := by decide
example : baseAllowance 800 600 ≠ 201 := by decide

/- 原文
第十五条　享受最低生活保障待遇的家庭，家庭成员中有在法定就业年龄段内有劳动能力但尚未就业的人员，应当参加劳动和社会保障部门举办的就业培训，接受推荐就业或者自谋就业；参加所在社区组织的公益性劳动。
-/

/- 低保家庭成员的就业义务。家庭享受低保且成员处于法定就业年龄、有劳动能力、尚未就业时，适用本条的义务。 -/
def employmentDutiesApply (householdCovered workingAge able unemployed : Bool) : Prop :=
  householdCovered = true ∧ workingAge = true ∧ able = true ∧ unemployed = true

theorem employed_member_excluded {covered age able : Bool} :
    ¬ employmentDutiesApply covered age able false := by
  simp [employmentDutiesApply]

example : employmentDutiesApply true true true true := by
  unfold employmentDutiesApply
  decide
example : ¬ employmentDutiesApply true true true false := by
  unfold employmentDutiesApply
  decide

end LocalLaw.«江苏省».«南京市».«南京市城乡居民最低生活保障条例»
