import Std

/- 《南昌市工业节约能源监察条例》
南昌市人民代表大会常务委员会 · 索引公布日 2014-09-28，施行日 2014-12-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市工业节约能源监察条例»

/- 原文
第一条　为了规范工业节约能源监察行为，推动合理用能和节约用能，保障节约能源法律、法规的实施，根据《中华人民共和国节约能源法》和《江西省实施\<中华人民共和国节约能源法\>办法》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。规范监察行为、推动合理和节约用能并保障节能法律法规实施 -/
def energyInspectionPurpose (regulatesInspection supportsRationalEnergyUse supportsConservation supportsImplementation : Bool) : Bool :=
  regulatesInspection && supportsRationalEnergyUse && supportsConservation && supportsImplementation
theorem energyInspectionPurposeCriterion : energyInspectionPurpose false true true true = false := by
  decide
example : energyInspectionPurpose true true true true = true := by decide
example : energyInspectionPurpose false true true true = false := by decide

/- 原文
第十四条　节能监察人员实施节能监察，有关单位和个人应当予以配合，如实说明情况，提供相关资料，不得隐瞒、虚构事实，不得伪造、隐匿、销毁、篡改有关资料，不得拒绝和阻挠节能监察。
-/

/- 配合节能监察。说明情况须真实，须提供相关资料，且不得隐瞒虚构、损害资料或拒绝阻挠 -/
def inspectionCooperation (truthfulAccount providesRecords preservesFacts preservesRecords doesNotObstruct : Bool) : Bool :=
  truthfulAccount && providesRecords && preservesFacts && preservesRecords && doesNotObstruct
theorem inspectionCooperationCriterion : inspectionCooperation false true true true true = false := by
  decide
example : inspectionCooperation true true true true true = true := by decide
example : inspectionCooperation false true true true true = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市工业节约能源监察条例»
