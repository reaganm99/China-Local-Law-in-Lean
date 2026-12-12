import Std

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
-/

namespace LocalLaw.«江苏省».«本级».«江苏省机动车和非道路移动机械排气污染防治条例»

/- 原文
第十四条　设区的市、县（市）人民政府可以根据大气环境质量状况，确定禁止高排放机动车行驶的区域、时段，制定绕行方案，划定绕行路线，并向社会公布。
采取前款规定的交通管理措施应当公开征求公众意见，并在实施三十日前向社会公告。
高排放机动车的范围由省人民政府结合大气污染防治工作需要，根据国家有关要求确定，并向社会公布。
-/

/- 第二款的公众参与程序。采取第一款措施时，应公开征求公众意见，并至少提前三十日向社会公告。 -/
def consultationProcedure (publicConsultation : Bool) (advanceNoticeDays : Nat) : Prop :=
  publicConsultation = true ∧ 30 ≤ advanceNoticeDays

theorem noticeBoundary :
    consultationProcedure true 30 ∧ ¬ consultationProcedure true 29 := by
  unfold consultationProcedure
  decide

example : consultationProcedure true 42 := by
  unfold consultationProcedure
  decide

example : ¬ consultationProcedure false 30 := by
  unfold consultationProcedure
  decide

/- 原文
第四十五条　依法行使监督管理职权的部门及其工作人员不得干涉机动车所有人、使用人选择排放检验检测机构、汽车排放性能维护（维修）站，不得推销或者指定使用机动车和非道路移动机械排气污染治理的产品，不得参与或者变相参与机动车排放检验经营、机动车维修经营。
-/

/- 选择机构的行政约束。部门及工作人员依法行使监督管理职权时，不得干涉机动车所有人或使用人选择排放检验检测机构或维护维修站。 -/
def prohibitedInterference (exercisesOversight interferesWithInspectionChoice
    interferesWithRepairChoice : Bool) : Prop :=
  exercisesOversight = true ∧
    (interferesWithInspectionChoice = true ∨ interferesWithRepairChoice = true)

theorem eitherInterferenceProhibited (inspection repair : Bool) :
    prohibitedInterference true inspection repair ↔
      inspection = true ∨ repair = true := by
  simp [prohibitedInterference]

example : prohibitedInterference true false true := by
  unfold prohibitedInterference
  decide

example : ¬ prohibitedInterference true false false := by
  unfold prohibitedInterference
  decide

end LocalLaw.«江苏省».«本级».«江苏省机动车和非道路移动机械排气污染防治条例»
