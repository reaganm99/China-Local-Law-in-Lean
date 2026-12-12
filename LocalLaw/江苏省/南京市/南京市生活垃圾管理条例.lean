import Std

/- 《南京市生活垃圾管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2020-08-07，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
-/

namespace LocalLaw.«江苏省».«南京市».«南京市生活垃圾管理条例»

/- 原文
第二十条　机关、国有企业事业单位以及使用财政资金的其他组织，应当优先采购有利于环境保护和资源循环利用的办公用品，推广电子化办公，节约使用和重复利用办公用品，会议室等内部办公场所不得使用一次性杯具。
鼓励其他企业、社会团体实行电子化办公，节约使用和重复利用办公用品。
-/

/- 内部办公场所一次性杯具。机关、国有企业事业单位及使用财政资金的其他组织，在会议室等内部办公场所不得使用一次性杯具。 -/
def disposableCupUseProhibited
    (governmentBody stateOwnedEnterpriseOrInstitution otherPubliclyFundedOrganization internalOffice disposableCupUse : Bool) : Bool :=
  (governmentBody || stateOwnedEnterpriseOrInstitution || otherPubliclyFundedOrganization) &&
    internalOffice && disposableCupUse

theorem publicly_funded_office_disposable_cup_use_prohibited (governmentBody stateOwned : Bool) :
    disposableCupUseProhibited governmentBody stateOwned true true true = true := by
  simp [disposableCupUseProhibited]

example : disposableCupUseProhibited false true false true true = true := by decide
example : disposableCupUseProhibited true false false false true = false := by decide

/- 原文
第四十条　本市实行生活垃圾处置生态补偿制度。产生生活垃圾的区需要跨区域处置生活垃圾的，应当按照谁受益、谁补偿的原则，根据跨区域处置的生活垃圾种类和数量，向接纳生活垃圾的区支付生活垃圾处置生态补偿费用。
-/

/- 跨区域生活垃圾处置的生态补偿。产生生活垃圾的区需要跨区域处置时，按垃圾种类和数量向接纳区支付生态补偿费用。 -/
def compensationBasis (generatingDistrict needsCrossRegionDisposal : Bool) (wasteType quantity : Nat) :
    Option (Nat × Nat) :=
  if generatingDistrict && needsCrossRegionDisposal then some (wasteType, quantity) else none

theorem cross_region_disposal_requires_type_and_quantity_based_compensation (wasteType quantity : Nat) :
    compensationBasis true true wasteType quantity = some (wasteType, quantity) := by
  rfl

example : compensationBasis true true 2 120 = some (2, 120) := by decide
example : compensationBasis true false 2 120 = none := by decide

end LocalLaw.«江苏省».«南京市».«南京市生活垃圾管理条例»
