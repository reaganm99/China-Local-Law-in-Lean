import Std

/- 《湛江经济技术开发区条例》
广东省人民代表大会常务委员会 · 索引公布日 1993-06-02
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
-/

namespace LocalLaw.«广东省».«本级».«湛江经济技术开发区条例»

/- 原文
第二十条　开发区内企业出口开发区生产的产品，免征出口关税。使用内地料件或半成品，在开发区内加工出口应征出口关税的产品，凡经实质性加工，增值２０％以上的，可视为开发区产品，海关凭有关主管部门的证明文件，免征出口关税。
-/

/- 使用内地料件或半成品的应税加工出口产品。在开发区内实质性加工、增值达到百分之二十且有主管部门证明时，可按开发区产品免征出口关税。 -/
def processedExportExemption
    (exportingZoneEnterprise mainlandInputs otherwiseDutiable processedInZone
      substantialProcessing authorityCertificate : Bool) (valueAddedPercent : Rat) : Prop :=
  exportingZoneEnterprise = true ∧ mainlandInputs = true ∧ otherwiseDutiable = true ∧
    processedInZone = true ∧ substantialProcessing = true ∧ authorityCertificate = true ∧
    (20 : Rat) ≤ valueAddedPercent

theorem processedExportExemption_threshold (p : Rat) :
    processedExportExemption true true true true true true p ↔ (20 : Rat) ≤ p := by
  simp [processedExportExemption]

example : processedExportExemption true true true true true true 20 := by
  unfold processedExportExemption
  decide

example : ¬ processedExportExemption true true true true true true 19 := by
  unfold processedExportExemption
  decide

example : ¬ processedExportExemption true true true true true false 20 := by
  unfold processedExportExemption
  decide

/- 原文
第二十五条　外商从其投资的企业中分得的税后利润再投资于本企业或开发区其他企业，期限在５年以上的，可退还再投资部分已缴纳所得税税款的４０％；如再投资举办、扩建产品出口企业或者先进技术企业，可以全部退还再投资部分已缴纳所得税税款。经营期不足５年撤出该项投资的，应当缴回已退企业所得税税款。
-/

/- 外商将分得的税后利润在开发区再投资。符合再投资用途和五年期限的，通常退还再投资部分已缴所得税的百分之四十；用于举办、扩建产品出口企业或先进技术企业的，可以全退。 -/
def reinvestmentRefundPercent
    (foreignInvestorProfitAfterTax reinvestedInOwnOrOtherZoneEnterprise
      establishesOrExpandsExportOrAdvancedTechEnterprise : Bool) (termYears : Rat) : Nat :=
  if foreignInvestorProfitAfterTax && reinvestedInOwnOrOtherZoneEnterprise &&
      decide ((5 : Rat) ≤ termYears) then
    if establishesOrExpandsExportOrAdvancedTechEnterprise then 100 else 40
  else 0

def mustReturnRefund (refundReceived withdrawn : Bool) (operatingYears : Rat) : Prop :=
  refundReceived = true ∧ withdrawn = true ∧ operatingYears < (5 : Rat)

theorem reinvestmentRefund_fullRate (years : Rat) (h : (5 : Rat) ≤ years) :
    reinvestmentRefundPercent true true true years = 100 := by
  simp [reinvestmentRefundPercent, h]

example : reinvestmentRefundPercent true true false 5 = 40 := by decide
example : reinvestmentRefundPercent true true true 4 = 0 := by decide

example : mustReturnRefund true true 4 := by
  unfold mustReturnRefund
  decide

example : ¬ mustReturnRefund true true 5 := by
  unfold mustReturnRefund
  decide

end LocalLaw.«广东省».«本级».«湛江经济技术开发区条例»
