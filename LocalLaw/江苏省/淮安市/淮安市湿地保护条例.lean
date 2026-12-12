import Std

/- 《淮安市湿地保护条例》
淮安市人民代表大会常务委员会 · 索引公布日 2025-08-08，施行日 2025-08-08
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市湿地保护条例»

/- 原文
第十九条　对生态区位重要、生态功能明显，尚不适宜设立自然保护区和自然公园的湿地，县（区）人民政府可以因地制宜，建立湿地保护小区。
湿地保护小区保护方案，由县（区）自然资源主管部门会同有关部门以及镇人民政府（街道办事处）确定。
-/

/- 湿地保护小区的设立条件。生态区位重要、生态功能明显且尚不适宜设立自然保护区和自然公园时，县（区）人民政府可以因地制宜建立湿地保护小区。 -/
def protectionZoneEligible
    (importantLocation evidentFunction suitableReserve suitablePark : Bool) : Bool :=
  importantLocation && evidentFunction && !suitableReserve && !suitablePark

theorem protectionZoneConditions (importantLocation evidentFunction suitableReserve suitablePark : Bool) :
    protectionZoneEligible importantLocation evidentFunction suitableReserve suitablePark = true ↔
    importantLocation = true ∧ evidentFunction = true ∧ suitableReserve = false ∧ suitablePark = false := by
  cases importantLocation <;> cases evidentFunction <;>
    cases suitableReserve <;> cases suitablePark <;> decide

example : protectionZoneEligible true true false false = true := by decide
example : protectionZoneEligible true true true false = false := by decide

/- 原文
第二十四条　市、县（区）人民政府应当建立湿地生态保护补偿制度，对因湿地保护致使合法权益受到损害的湿地所有者或者使用者依法给予补偿。
-/

/- 湿地生态保护补偿对象。湿地所有者或者使用者因湿地保护致使合法权益受到损害的，依法给予补偿。 -/
def compensationEligible (owner user lawfulInterestHarmed causedByProtection : Bool) : Bool :=
  (owner || user) && lawfulInterestHarmed && causedByProtection

theorem compensationConditions (owner user lawfulInterestHarmed causedByProtection : Bool) :
    compensationEligible owner user lawfulInterestHarmed causedByProtection = true ↔
    (owner = true ∨ user = true) ∧ lawfulInterestHarmed = true ∧ causedByProtection = true := by
  cases owner <;> cases user <;>
    cases lawfulInterestHarmed <;> cases causedByProtection <;> decide

example : compensationEligible false true true true = true := by decide
example : compensationEligible true false true false = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市湿地保护条例»
