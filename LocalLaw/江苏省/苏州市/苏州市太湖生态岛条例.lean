import Std

/- 《苏州市太湖生态岛条例》
苏州市人民代表大会常务委员会 · 索引公布日 2021-06-04，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市太湖生态岛条例»

/- 原文
第八条　新建、改建、扩建的建（构）筑物，应当严格按照法定规划控制高度，其体量、色彩、形式、空间尺度等要素，应当与环境和自然景观相协调，体现江南文化特色和水乡韵味。
-/

/- 太湖生态岛新建、改建、扩建建（构）筑物的高度与风貌。在适用工程中，高度须符合法定规划，风貌要素须与环境和自然景观相协调，并体现江南文化特色和水乡韵味。 -/
def buildingMeetsArticle8 (newBuild renovation expansion plannedHeight
    environmentalHarmony landscapeHarmony jiangnanCharacter watersideCharacter : Bool) : Bool :=
  !(newBuild || renovation || expansion) ||
    (plannedHeight && environmentalHarmony && landscapeHarmony &&
      jiangnanCharacter && watersideCharacter)

theorem applicableBuildingMeetsEachRequirement (n r x h e l j w : Bool)
    (applicable : (n || r || x) = true) :
    buildingMeetsArticle8 n r x h e l j w = true ↔
      h = true ∧ e = true ∧ l = true ∧ j = true ∧ w = true := by
  simp [buildingMeetsArticle8, applicable, Bool.and_eq_true, and_assoc]

example : buildingMeetsArticle8 true false false true true true true true = true := by decide
example : buildingMeetsArticle8 false false true false true true true true = false := by decide
example : buildingMeetsArticle8 false true false true true false true true = false := by decide

/- 原文
第十一条　太湖生态岛应当按照《江苏省太湖水污染防治条例》确定的一级保护区的要求进行水污染防治，逐步优化全域水质。
太湖生态岛内污水应当经处理达标后方可排放。全面提升污水收集、厂网运行、尾水处理能力，逐步达到太湖流域污水处理的领先水平。
-/

/- 太湖生态岛内污水排放的前置条件。岛内污水排放前，须已处理并达到排放标准。 -/
def passesIslandDischargePrecondition (onIsland discharge treated meetsStandard : Bool) : Bool :=
  !(onIsland && discharge) || (treated && meetsStandard)

theorem islandDischargeRequiresTreatmentAndCompliance (treated meetsStandard : Bool) :
    passesIslandDischargePrecondition true true treated meetsStandard = true ↔
      treated = true ∧ meetsStandard = true := by
  simp [passesIslandDischargePrecondition, Bool.and_eq_true]

example : passesIslandDischargePrecondition true true true true = true := by decide
example : passesIslandDischargePrecondition true true true false = false := by decide
example : passesIslandDischargePrecondition true true false true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市太湖生态岛条例»
