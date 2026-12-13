import Std

/- 《安康市生态文明建设促进条例》
安康市人民代表大会常务委员会 · 索引公布日 2025-03-29，施行日 2025-03-29
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
-/

namespace LocalLaw.«陕西省».«安康市».«安康市生态文明建设促进条例»

/- 原文
第二十四条　市、县（市、区）人民政府健全林长制，开展植树造林，实施森林抚育，优化树种、林分结构，发挥群防作用，加强森林（草原）防灭火和林业有害生物防治工作，增加森林蓄积，增强森林生态功能。
-/

/- 市级和县级人民政府的林业建设职责。市、县（市、区）人民政府负责健全林长制、植树造林、森林抚育，优化树种和林分结构、增加森林蓄积及增强森林生态功能 -/
inductive GovernmentTier where
  | prefectureCity
  | county
  | countyLevelCity
  | district
  | township
  deriving DecidableEq

structure ForestryMeasures where
  forestChiefSystem : Bool
  afforestation : Bool
  forestTending : Bool
  optimizeSpecies : Bool
  optimizeStandStructure : Bool
  increaseGrowingStock : Bool
  strengthenEcologicalFunctions : Bool

def completesForestryMeasures (measures : ForestryMeasures) : Bool :=
  measures.forestChiefSystem && measures.afforestation && measures.forestTending &&
    measures.optimizeSpecies && measures.optimizeStandStructure &&
    measures.increaseGrowingStock && measures.strengthenEcologicalFunctions

def coveredForestryGovernment : GovernmentTier → Bool
  | .prefectureCity | .county | .countyLevelCity | .district => true
  | .township => false

theorem forestryStewardshipDuties (tier : GovernmentTier) :
    coveredForestryGovernment tier = true ↔
      tier = .prefectureCity ∨ tier = .county ∨ tier = .countyLevelCity ∨ tier = .district := by
  cases tier <;> decide

example : coveredForestryGovernment .countyLevelCity = true := by decide
example : coveredForestryGovernment .township = false := by decide
example : completesForestryMeasures ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : completesForestryMeasures ⟨true, true, true, true, false, true, true⟩ = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市生态文明建设促进条例»
