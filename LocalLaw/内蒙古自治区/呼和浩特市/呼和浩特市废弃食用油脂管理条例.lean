import Std

/- 《呼和浩特市废弃食用油脂管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2021-08-24，施行日 2021-08-24
https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市废弃食用油脂管理条例»

/- 原文
第二条　本条例所称废弃食用油脂，是指餐饮业、食品加工业在生产经营活动中产生的不能再食用的动植物油脂，包括炸制老油、火锅油、泔水油、含油脂废水经油水分离器或者隔油设施分离出的不可再食用的油脂。
-/

/- 废弃食用油脂的定义。以餐饮业或食品加工业的生产经营活动所产生的动植物油脂为对象，核对其是否已不能再食用。 -/
inductive ProductionSector where
  | catering | foodProcessing | other

def isWasteOil : ProductionSector → Bool → Bool → Bool
  | .catering, animalOrVegetable, inedible
  | .foodProcessing, animalOrVegetable, inedible => animalOrVegetable && inedible
  | .other, _, _ => false

theorem wasteOilDefinition (sector : ProductionSector) (animalOrVegetable inedible : Bool) :
    isWasteOil sector animalOrVegetable inedible = true ↔
      (sector = .catering ∨ sector = .foodProcessing) ∧
        animalOrVegetable = true ∧ inedible = true := by
  cases sector <;> simp [isWasteOil]

example : isWasteOil .foodProcessing true true = true := rfl
example : isWasteOil .catering true false = false := rfl
example : isWasteOil .other true true = false := rfl

/- 原文
第三条　本市行政区域内从事餐饮、食品加工和其他产生排放废弃食用油脂的单位和个体经营者（以下简称产生排放单位）及从事收集、贮存、加工、处置、运输废弃食用油脂的单位和个人（以下简称收集加工单位），均应遵守本条例。
-/

/- 本市行政区域内的适用主体。核对产生排放单位和收集加工单位两个主体组别及地域条件。各组的输入表示已符合本条对经营活动和主体身份的规定。 -/
def mustComply (withinCity qualifyingDischarger qualifyingHandler : Bool) : Bool :=
  withinCity && (qualifyingDischarger || qualifyingHandler)

theorem localApplicability (withinCity qualifyingDischarger qualifyingHandler : Bool) :
    mustComply withinCity qualifyingDischarger qualifyingHandler = true ↔
      withinCity = true ∧ (qualifyingDischarger = true ∨ qualifyingHandler = true) := by
  simp [mustComply]

example : mustComply true true false = true := rfl
example : mustComply true false true = true := rfl
example : mustComply false true true = false := rfl
example : mustComply true false false = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市废弃食用油脂管理条例»
