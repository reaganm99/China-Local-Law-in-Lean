import Std

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-09-24，施行日 2026-09-24
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国水土保持法》办法»

/- 原文
第七条　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设等方面的规划，以及重大产业和工程布局等实施方案，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见。
-/

/- 实施过程中可能造成水土流失的有关规划和实施方案。编制机关须在规划中提出水土流失预防和治理对策措施，并在报请审批前征求本级人民政府水行政主管部门意见。 -/
def erosionPlanningRequirements (measuresInPlan priorConsultation : Bool) : Bool :=
  measuresInPlan && priorConsultation

theorem priorConsultationRequiredWithMeasures (priorConsultation : Bool) :
    erosionPlanningRequirements true priorConsultation = priorConsultation := rfl

example : erosionPlanningRequirements true true = true := by decide
example : erosionPlanningRequirements true false = false := by decide
example : erosionPlanningRequirements false true = false := by decide

/- 原文
第十八条　在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办生产建设项目或者从事其他生产建设活动，损坏地貌植被或者水土保持设施，不能恢复原有水土保持功能的，应当缴纳水土保持补偿费。
-/

/- 指定区域内的生产建设项目或其他生产建设活动的水土保持补偿费。位于法定区域，损坏地貌植被或水土保持设施且原有水土保持功能不能恢复时，应当缴费。 -/
def erosionCompensationFeeDue
    (coveredArea landformOrVegetationDamage facilityDamage functionRestorable : Bool) : Bool :=
  coveredArea && (landformOrVegetationDamage || facilityDamage) && !functionRestorable

theorem restorableFunctionPrecludesFeeTrigger
    (coveredArea landformOrVegetationDamage facilityDamage : Bool) :
    erosionCompensationFeeDue coveredArea landformOrVegetationDamage facilityDamage true = false := by
  simp [erosionCompensationFeeDue]

example : erosionCompensationFeeDue true false true false = true := by decide
example : erosionCompensationFeeDue true true false true = false := by decide
example : erosionCompensationFeeDue false true true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国水土保持法》办法»
