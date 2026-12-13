import Std

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2016-11-24，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
-/

namespace LocalLaw.«重庆市».«本级».«重庆市食品生产加工小作坊和食品摊贩管理条例»

/- 原文
第二十二条　食品小作坊在其生产经营场所销售其生产加工的食品，不需要取得食品经营许可。
-/

/- 经营许可豁免的适用条件。食品小作坊在其生产经营场所出售自产加工食品时无需食品经营许可。 -/
def smallWorkshopFoodLicenseExemption (smallFoodWorkshop ownProductionAndBusinessLocation foodProcessedByWorkshop : Bool) : Bool :=
  smallFoodWorkshop && ownProductionAndBusinessLocation && foodProcessedByWorkshop

theorem smallWorkshopFoodLicenseExemptionIff (smallFoodWorkshop ownProductionAndBusinessLocation foodProcessedByWorkshop : Bool) :
    smallWorkshopFoodLicenseExemption smallFoodWorkshop ownProductionAndBusinessLocation foodProcessedByWorkshop = true ↔ smallFoodWorkshop = true ∧ ownProductionAndBusinessLocation = true ∧ foodProcessedByWorkshop = true := by
  simp [smallWorkshopFoodLicenseExemption, Bool.and_eq_true, and_assoc]

example : smallWorkshopFoodLicenseExemption true true true = true := by decide
example : smallWorkshopFoodLicenseExemption false true true = false := by decide
example : smallWorkshopFoodLicenseExemption true false true = false := by decide
example : smallWorkshopFoodLicenseExemption true true false = false := by decide

/- 原文
第五十八条　食品小作坊、食品摊贩已经履行本条例规定的进货查验等义务，有充分证据证明其不知道所采购的食品不符合食品安全标准，并能如实说明其进货来源的，可以免予处罚，但应当依法没收其不符合食品安全标准的食品。
-/

/- 处罚裁量及食品没收。小作坊、摊贩已依法查验，并充分证明不知不合格且如实说明来源时可免处罚；不合格食品仍须没收。 -/
def foodPenaltyMitigation (coveredOperator noncompliantFood fulfilledPurchaseChecks sufficientProofOfIgnorance
    truthfullyIdentifiesSource : Bool) : Bool × Bool :=
  (coveredOperator && noncompliantFood && fulfilledPurchaseChecks && sufficientProofOfIgnorance &&
    truthfullyIdentifiesSource, coveredOperator && noncompliantFood)
theorem foodForfeiturePersistsDespiteMitigation (fulfilledPurchaseChecks sufficientProofOfIgnorance
    truthfullyIdentifiesSource : Bool) :
    (foodPenaltyMitigation true true fulfilledPurchaseChecks sufficientProofOfIgnorance truthfullyIdentifiesSource).2 = true := by rfl
example : foodPenaltyMitigation true true true true true = (true, true) := by decide
example : foodPenaltyMitigation true true true false true = (false, true) := by decide

end LocalLaw.«重庆市».«本级».«重庆市食品生产加工小作坊和食品摊贩管理条例»
