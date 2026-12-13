import Std

/- 《深圳市涉案物品价格鉴证条例》
深圳市人民代表大会常务委员会 · 索引公布日 2002-08-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市涉案物品价格鉴证条例»

/- 原文
第五条　市政府价格主管部门（以下简称主管部门）对价格鉴证工作进行监督、管理和指导。
-/

/- 价格鉴证主管机关。市政府价格主管部门承担监督、管理和指导职责。 -/
inductive Article5Duty where
  | supervision | administration | guidance | certification
def municipalPriceAuthorityAssigned : Article5Duty → Bool
  | .supervision | .administration | .guidance => true
  | .certification => false
theorem priceAuthorityAllDuties :
    municipalPriceAuthorityAssigned .supervision &&
    municipalPriceAuthorityAssigned .administration &&
    municipalPriceAuthorityAssigned .guidance = true := by decide
example : municipalPriceAuthorityAssigned .guidance = true := by decide
example : municipalPriceAuthorityAssigned .certification = false := by decide

/- 原文
第十七条　下列物品不予价格鉴证：
（一）毒品、淫秽物品、枪支弹药、管制刀具等违禁品；
（二）馆藏三级以上珍贵文物；
（三）国家规定的重点保护动植物及其制品；
（四）国家规定的其他不需要进行价格鉴证的物品。
-/

/- 馆藏珍贵文物。馆藏三级以上珍贵文物不予价格鉴证。 -/
def excludedCollection (heldInCollection : Bool) (grade : Nat) : Bool :=
  heldInCollection && decide (1 ≤ grade ∧ grade ≤ 3)
theorem gradeThreeCollectionExcluded : excludedCollection true 3 = true := by decide
example : excludedCollection true 1 = true := by decide
example : excludedCollection false 3 = false := by decide
example : excludedCollection true 4 = false := by decide

/- 原文
第三十二条　原鉴证结论与复核鉴证结论相抵触的无效。
-/

/- 鉴证结论冲突。与复核鉴证结论相抵触的原鉴证结论无效。 -/
def originalValidityAfterReview (otherwiseValid conflicts : Bool) : Bool :=
  otherwiseValid && !conflicts
theorem conflictOverridesOriginalValidity (otherwiseValid : Bool) :
    originalValidityAfterReview otherwiseValid true = false := by cases otherwiseValid <;> decide
example : originalValidityAfterReview true false = true := by decide
example : originalValidityAfterReview false false = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市涉案物品价格鉴证条例»
