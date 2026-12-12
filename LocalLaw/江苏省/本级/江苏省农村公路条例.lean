import Std

/- 《江苏省农村公路条例》
江苏省人民代表大会常务委员会 · 索引公布日 2020-03-03，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
-/

namespace LocalLaw.«江苏省».«本级».«江苏省农村公路条例»

/- 原文
第十二条　农村公路规划包括县道规划、乡道规划、村道规划。村道规划和乡道规划可以合并编制。
县道规划、乡道规划的编制和批准，按照有关法律、法规规定执行。
村道规划由乡镇人民政府编制，县（市、区）交通运输主管部门提供技术指导，报县（市、区）人民政府批准，并报设区的市交通运输主管部门备案。编制村道规划，应当征求村民委员会和村民意见。
经批准的村道规划需要修改的，由原编制机关提出修改方案，并按照原程序批准和备案。
-/

/- 经批准的村道规划修改。原编制机关提出修改方案，沿用原程序批准和备案。 -/
def VillageRoadPlanAmendment
    (proposedByOriginalBody approvedUnderOriginalProcedure
      filedUnderOriginalProcedure : Bool) : Prop :=
  proposedByOriginalBody = true ∧ approvedUnderOriginalProcedure = true ∧
    filedUnderOriginalProcedure = true

theorem villageRoadPlanAmendment_iff (proposed approved filed : Bool) :
    VillageRoadPlanAmendment proposed approved filed ↔
      (proposed && approved && filed) = true := by
  cases proposed <;> cases approved <;> cases filed <;>
    simp [VillageRoadPlanAmendment]

example : VillageRoadPlanAmendment true true true := by
  simp [VillageRoadPlanAmendment]

example : ¬ VillageRoadPlanAmendment true true false := by
  simp [VillageRoadPlanAmendment]

/- 原文
第十五条　县（市、区）人民政府应当确定农村公路两侧自边沟（截水沟、坡脚护坡道、隔离栅，下同）外缘起向外不少于一米范围的公路用地，并向社会公告。
村道的用地范围因客观原因不能符合前款规定标准的，由乡镇人民政府提出方案报县（市、区）人民政府确定，并向社会公告。
-/

/- 农村公路用地范围及公告。通常从边沟外缘向外不少于一米并公告。村道因客观原因达不到该标准时，由乡镇政府提出方案，报县级政府确定并公告。 -/
def RuralRoadLandScope (widthCm : Nat)
    (countyDetermined publiclyAnnounced villageRoad objectiveObstacle
      townshipProposed : Bool) : Prop :=
  countyDetermined = true ∧ publiclyAnnounced = true ∧
    (100 ≤ widthCm ∨
      (villageRoad = true ∧ objectiveObstacle = true ∧ townshipProposed = true))

theorem shortRuralRoadLand_iff (widthCm : Nat) (short : widthCm < 100)
    (villageRoad objectiveObstacle townshipProposed : Bool) :
    RuralRoadLandScope widthCm true true villageRoad objectiveObstacle townshipProposed ↔
      villageRoad = true ∧ objectiveObstacle = true ∧ townshipProposed = true := by
  simp [RuralRoadLandScope, Nat.not_le_of_lt short]

example : RuralRoadLandScope 100 true true false false false := by
  simp [RuralRoadLandScope]

example : ¬ RuralRoadLandScope 99 true true true true false := by
  simp [RuralRoadLandScope]

example : RuralRoadLandScope 99 true true true true true := by
  simp [RuralRoadLandScope]

end LocalLaw.«江苏省».«本级».«江苏省农村公路条例»
