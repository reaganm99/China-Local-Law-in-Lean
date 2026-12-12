import Std

/- 《南京市国土空间规划条例》
南京市人民代表大会常务委员会 · 索引公布日 2022-12-02，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
-/

namespace LocalLaw.«江苏省».«南京市».«南京市国土空间规划条例»

/- 原文
第二十五条　在城镇开发边界外进行企业、设施以及村民住宅的建设，应当符合镇（街）国土空间总体规划和村庄规划。
规划发展类村庄优先使用原有宅基地和村内空闲土地，可以新增建设用地，优化建设用地布局，但不得超过国土空间总体规划确定的建设用地规模。
非规划发展类村庄应当进行建设控制。属于搬迁撤并类村庄的，纳入搬迁复垦范围，除改善环境和满足基本生活服务外，不得新建建设项目。
-/

/- 城镇开发边界外规划发展类村庄新增建设用地。新增建设用地受总体规划确定的规模约束。 -/
def developmentVillageLandCheck (townPlan villagePlan : Bool)
    (resultingArea plannedLimit : Nat) : Bool :=
  townPlan && villagePlan && decide (resultingArea ≤ plannedLimit)

theorem developmentVillageWithinPlan (resultingArea plannedLimit : Nat)
    (h : resultingArea ≤ plannedLimit) :
    developmentVillageLandCheck true true resultingArea plannedLimit = true := by
  simp [developmentVillageLandCheck, h]

example : developmentVillageLandCheck true true 10 10 = true := by decide
example : developmentVillageLandCheck true true 11 10 = false := by decide
example : developmentVillageLandCheck true false 9 10 = false := by decide

/- 原文
第五十二条　区人民政府、江北新区管理机构、镇人民政府、街道办事处负责辖区内违法用地管控工作，及时发现、制止并依法处置各类违反国土空间规划的违法用地行为；对符合国土空间规划，但未取得合法用地手续动工建设的违法用地行为，应当责令当事人停止建设。
规划和自然资源、农业农村等行政主管部门依法负责违法用地的查处工作。
-/

/- 符合国土空间规划但未依法办理用地手续的建设。在符合规划、欠缺合法用地手续且已动工的情形，应当责令停止建设。 -/
def mustOrderConstructionStopped
    (conformsToPlan hasLawfulLandProcedures startedBuilding : Bool) : Bool :=
  conformsToPlan && !hasLawfulLandProcedures && startedBuilding

theorem stopForUnauthorizedCommencement :
    mustOrderConstructionStopped true false true = true := by decide

example : mustOrderConstructionStopped true false true = true := by decide
example : mustOrderConstructionStopped true true true = false := by decide
example : mustOrderConstructionStopped true false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市国土空间规划条例»
