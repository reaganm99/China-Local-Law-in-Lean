import Std

/- 《重庆市船舶污染防治条例》
重庆市人民代表大会常务委员会 · 索引公布日 2024-09-26，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
-/

namespace LocalLaw.«重庆市».«本级».«重庆市船舶污染防治条例»

/- 原文
第十九条　载运散装液体危险货物的船舶卸货完毕后，除国家规定可以免于清洗的情形外，应当在符合国家标准的码头、专用锚地、洗舱站点等对货物处所进行清洗，洗舱水应当交付具备法定条件的单位接收处理。
-/

/- 卸货后行政合规。散装液态危险货船卸货后，无法定豁免时须在符合标准的地点清洗，并依法交付洗舱水。 -/
def hazardousCargoUnloadingCompliance (coveredShip unloaded nationallyExempt
    compliantFacility lawfulWashWaterRecipient : Bool) : Bool :=
  !(coveredShip && unloaded && !nationallyExempt) || (compliantFacility && lawfulWashWaterRecipient)
theorem shipWashWaterHandoverRequirements (compliantFacility lawfulWashWaterRecipient : Bool) :
    hazardousCargoUnloadingCompliance true true false compliantFacility lawfulWashWaterRecipient = true ↔
    compliantFacility = true ∧ lawfulWashWaterRecipient = true := by
  simp [hazardousCargoUnloadingCompliance, Bool.and_eq_true]
example : hazardousCargoUnloadingCompliance true true false true true = true := by decide
example : hazardousCargoUnloadingCompliance true true false true false = false := by decide
example : hazardousCargoUnloadingCompliance true true true false false = true := by decide

end LocalLaw.«重庆市».«本级».«重庆市船舶污染防治条例»
