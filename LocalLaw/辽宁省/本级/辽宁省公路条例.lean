import Std

/- 《辽宁省公路条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-05-27
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省公路条例»

/- 原文
第十条　公路用地由县以上人民政府按照下列标准确定：公路两侧边沟（截水沟、坡脚护坡道）外缘起不少于1米范围内的土地，具体用地范围按公路工程技术标准执行。
-/

/- 公路用地最小外扩范围。从公路两侧规定边沟等设施外缘起，范围均不少于一米，具体范围按公路工程技术标准执行。 -/
def roadLandBoundaryMeetsConditions
    (leftCentimeters rightCentimeters : Nat) (compliesWithEngineeringStandards : Bool) : Prop :=
  100 ≤ leftCentimeters ∧ 100 ≤ rightCentimeters ∧ compliesWithEngineeringStandards = true

theorem second_side_requires_one_meter (rightCentimeters : Nat) :
    roadLandBoundaryMeetsConditions 100 rightCentimeters true ↔ 100 ≤ rightCentimeters := by
  simp [roadLandBoundaryMeetsConditions]

example : roadLandBoundaryMeetsConditions 100 100 true := by
  unfold roadLandBoundaryMeetsConditions
  decide

example : ¬ roadLandBoundaryMeetsConditions 110 99 true := by
  unfold roadLandBoundaryMeetsConditions
  decide

example : ¬ roadLandBoundaryMeetsConditions 100 100 false := by
  unfold roadLandBoundaryMeetsConditions
  decide

/- 原文
第二十八条　经省人民政府批准，省交通运输主管部门可以在公路上设置超限运输检测装置，对运输车辆进行超限检测。
公路管理机构对超高、超宽、超长以及未经批准超载的车辆应当按照有关规定消除超限行为后方可准许继续行驶。公路管理机构应当为超限车辆提供消除超限行为的场地。
公安机关交通管理部门应当支持、配合公路管理机构做好消除超限行为的工作。
公路路政监督检查人员检测超限运输车辆不得影响其他车辆正常通行。
-/

/- 超限车辆继续行驶前的消除要求。车辆超高、超宽、超长或未经批准超载时，须按照有关规定消除超限行为后方可准许继续行驶。 -/
def satisfiesRectificationCondition
    (tooHigh tooWide tooLong overloaded loadApproved rectifiedAsRequired : Bool) : Prop :=
  (tooHigh = true ∨ tooWide = true ∨ tooLong = true ∨
    (overloaded = true ∧ loadApproved = false)) → rectifiedAsRequired = true

theorem approved_load_does_not_remove_width_condition (rectifiedAsRequired : Bool) :
    satisfiesRectificationCondition false true false true true rectifiedAsRequired ↔
      rectifiedAsRequired = true := by
  simp [satisfiesRectificationCondition]

example : satisfiesRectificationCondition false true false true true true := by
  unfold satisfiesRectificationCondition
  decide

example : ¬ satisfiesRectificationCondition false true false true true false := by
  unfold satisfiesRectificationCondition
  decide

example : ¬ satisfiesRectificationCondition false false false true false false := by
  unfold satisfiesRectificationCondition
  decide

example : satisfiesRectificationCondition false false false true true false := by
  unfold satisfiesRectificationCondition
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省公路条例»
