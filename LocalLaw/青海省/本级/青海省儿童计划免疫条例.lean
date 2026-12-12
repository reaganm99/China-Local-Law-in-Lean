import Std

/- 《青海省儿童计划免疫条例》
青海省人民代表大会常务委员会 · 索引公布日 2020-07-22，施行日 2020-07-22
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
-/

namespace LocalLaw.«青海省».«本级».«青海省儿童计划免疫条例»

/- 原文
第五条　各级人民政府领导儿童计划免疫工作，开展宣传教育，制定儿童计划免疫规划，并负责组织实施。\
一切单位、组织和个人，都应当配合当地人民政府做好儿童计划免疫工作。
-/

/- 政府领导与社会配合。各级政府负责规划、宣传教育与组织工作，单位、组织和个人应配合当地政府。 -/
def administrativeDuties (plan education implementation : Bool) : Prop :=
  plan = true ∧ education = true ∧ implementation = true

theorem administrativeDuties_hasPlan (plan education implementation : Bool)
    (duties : administrativeDuties plan education implementation) : plan = true :=
  duties.1

example : administrativeDuties true true true := by unfold administrativeDuties; decide
example : ¬ administrativeDuties true false true := by unfold administrativeDuties; decide

/- 原文
第二十五条　各级各类医疗保健机构拒绝承担儿童计划免疫任务或者未完成责任范围内儿童计划免疫任务的，由县级以上卫生健康行政部门责令改正，并处以200元以上500元以下罚款。\
-/

/- 行政罚款。机构拒绝承担任务或者未完成责任范围内的任务时，主管部门责令改正，并处二百元至五百元罚款。 -/
def administrativeFine (refused incompleteWithinMandate : Bool) (amountYuan : Nat) : Prop :=
  (refused = true ∨ incompleteWithinMandate = true) ∧
    200 ≤ amountYuan ∧ amountYuan ≤ 500

theorem administrativeFine_floor (refused incomplete : Bool) (amount : Nat)
    (fine : administrativeFine refused incomplete amount) : 200 ≤ amount :=
  fine.2.1

example : administrativeFine false true 500 := by unfold administrativeFine; decide
example : ¬ administrativeFine true false 501 := by unfold administrativeFine; decide

end LocalLaw.«青海省».«本级».«青海省儿童计划免疫条例»
