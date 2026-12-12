import Std

/- 《苏州市古建筑保护条例》
苏州市人民代表大会常务委员会 · 索引公布日 2022-10-12，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市古建筑保护条例»

/- 原文
第三条　本条例所称古建筑，是指尚未公布为文物保护单位的不可移动文物中的下列建筑物、构筑物：
（一）建于1911年以前，具有历史、科学、艺术价值的民居、寺庙、祠堂、义庄、会馆、牌坊、桥梁、驳岸、城墙、古井等建筑物、构筑物；
（二）建于1949年以前，具有重要纪念意义、教育意义的优秀建筑和名人故居。
古建筑由文物行政主管部门组织专家鉴定、确认，报市或者县级市人民政府核定公布，列为控制保护建筑，并设立保护标志。
-/

/- 第一款的古建筑材料条件。在尚未公布为文物保护单位的不可移动文物中，分别核验建成年份、建筑类别与相应价值条件 -/
def ancientBuildingCandidate (unlistedImmovable : Bool) (year : Nat)
    (firstCategory historicScientificArtistic secondCategory commemorative educational : Bool) : Bool :=
  unlistedImmovable &&
    ((decide (year < 1911) && firstCategory && historicScientificArtistic) ||
     (decide (year < 1949) && secondCategory && commemorative && educational))

theorem residence1930NeedsBothSignificances (firstCategory historicScientificArtistic commemorative educational : Bool) :
    ancientBuildingCandidate true 1930 firstCategory historicScientificArtistic true commemorative educational =
      (commemorative && educational) := rfl

example : ancientBuildingCandidate true 1930 true true true true true = true := by decide
example : ancientBuildingCandidate true 1930 true true true true false = false := by decide
example : ancientBuildingCandidate true 1949 false false true true true = false := by decide
example : ancientBuildingCandidate false 1910 true true true true true = false := by decide

/- 原文
第十三条　修缮古建筑应当遵守不改变原状原则，不得任意改变和破坏原有建筑的布局、结构，不得任意改建、扩建。
除经常性保养维护和抢险加固工程外，古建筑的重点修缮，局部复原，建造保护性建筑物、构筑物等工程，应当经文物行政主管部门批准。
-/

/- 第二款列举工程的批准条件。对古建筑重点修缮、局部复原或建造保护性建筑物、构筑物，排除经常性保养维护和抢险加固工程后，须经文物行政主管部门批准 -/
def listedWorksNeedApproval (majorRepair partialRestoration protectiveConstruction
    routineMaintenance emergencyReinforcement : Bool) : Bool :=
  (majorRepair || partialRestoration || protectiveConstruction) &&
    !(routineMaintenance || emergencyReinforcement)

theorem urgentRestorationOutsideApprovalRule (majorRepair protectiveConstruction routineMaintenance : Bool) :
    listedWorksNeedApproval majorRepair true protectiveConstruction routineMaintenance true = false := by
  cases majorRepair <;> cases routineMaintenance <;> rfl

example : listedWorksNeedApproval false true false false false = true := by decide
example : listedWorksNeedApproval false true false false true = false := by decide
example : listedWorksNeedApproval true false false true false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市古建筑保护条例»
