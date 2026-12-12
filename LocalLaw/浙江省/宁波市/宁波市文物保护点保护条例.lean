import Std

/- 《宁波市文物保护点保护条例》
宁波市人民代表大会常务委员会 · 索引公布日 2007-12-05
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市文物保护点保护条例»

/- 原文
第十六条　国有文物保护点修缮经费由管理单位承担。非国有文物保护点的修缮经费由所有人承担。
非国有文物保护点有损毁危险，所有人难以承担修缮义务的，可以向市和县（市）、区人民政府申请修缮资助，市和县（市）、区人民政府应当给予资助；所有人有能力承担修缮义务但拒不履行的，当地人民政府应当组织抢救修缮，所需费用由所有人承担，也可以与所有人协商予以置换或者购买。
市和县（市）、区人民政府应当安排专项资金用于资助文物保护点的修缮。
-/

/- 第二款非国有文物保护点的修缮资助申请。非国有文物保护点有损毁危险且所有人难以承担修缮义务时，可申请修缮资助 -/
def mayApplyForRepairAid (stateOwned atRisk hardship : Bool) : Prop :=
  stateOwned = false ∧ atRisk = true ∧ hardship = true

theorem repairAidRequiresRisk :
    ¬ mayApplyForRepairAid false false true := by
  intro eligible
  exact Bool.noConfusion eligible.2.1

example : mayApplyForRepairAid false true true := by
  unfold mayApplyForRepairAid
  decide
example : ¬ mayApplyForRepairAid true true true := by
  unfold mayApplyForRepairAid
  decide

/- 原文
第十九条　建筑类文物保护点因利用需要，可以进行合理的可恢复性装修和装饰，但不得改变文物原状、建筑主体结构和外观，不得危害文物建筑及附属文物的安全。
-/

/- 建筑类文物保护点因利用需要进行装修和装饰。装修装饰须合理且可恢复，保持文物原状、建筑主体结构及外观，并保障文物建筑及附属文物安全 -/
def mayDecorateProtectedBuilding
    (neededForUse reasonable reversible preservesOriginal preservesStructure
      preservesAppearance buildingSafe ancillaryRelicsSafe : Bool) : Prop :=
  neededForUse = true ∧ reasonable = true ∧ reversible = true ∧
    preservesOriginal = true ∧ preservesStructure = true ∧
    preservesAppearance = true ∧ buildingSafe = true ∧ ancillaryRelicsSafe = true

theorem alteredAppearanceBarsDecoration {neededForUse reasonable reversible
    preservesOriginal preservesStructure buildingSafe ancillaryRelicsSafe : Bool} :
    ¬ mayDecorateProtectedBuilding neededForUse reasonable reversible
      preservesOriginal preservesStructure false buildingSafe ancillaryRelicsSafe := by
  intro permitted
  exact Bool.noConfusion permitted.2.2.2.2.2.1

example : mayDecorateProtectedBuilding true true true true true true true true := by
  unfold mayDecorateProtectedBuilding
  decide
example : ¬ mayDecorateProtectedBuilding true true true true true false true true := by
  unfold mayDecorateProtectedBuilding
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市文物保护点保护条例»
