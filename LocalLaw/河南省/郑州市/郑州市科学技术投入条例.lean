import Std

/- 《郑州市科学技术投入条例》
郑州市人民代表大会常务委员会 · 索引公布日 1997-10-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市科学技术投入条例»

/- 原文
第十七条　企业应逐步增加科学技术研究开发和技术创新的投入，使科学技术研究开发投入与企业经济发展相适应。企业研究与开发费用，高新技术企业应占年产品销售收入的百分之五以上。科技企业应占年产品销售收入的百分之三以上。其他企业应占年产品销售收入的百分之一以上。企业的技术开发费用按实际发生额计入成本。
科研机构应从年纯收入中提取一定比例的资金，作为科技发展基金，用于研究开发的再投入。
-/

/- 企业年产品销售收入与研究开发费用的最低比例。高新技术企业、科技企业及其他企业的最低比例分别为百分之五、百分之三和百分之一。分类由调用方提供，金额采用同一单位。 -/
inductive EnterpriseKind where
  | highTech | scienceTech | other

def rdMinimumPercent : EnterpriseKind → Nat
  | .highTech => 5
  | .scienceTech => 3
  | .other => 1

def meetsRdMinimum (kind : EnterpriseKind) (annualProductSales rdExpenses : Nat) : Prop :=
  rdMinimumPercent kind * annualProductSales ≤ 100 * rdExpenses

theorem rdMinimumIncludesEquality (kind : EnterpriseKind) (sales expenses : Nat)
    (h : rdMinimumPercent kind * sales = 100 * expenses) :
    meetsRdMinimum kind sales expenses := by
  unfold meetsRdMinimum
  exact h ▸ Nat.le_refl _

example : meetsRdMinimum .highTech 1000 50 := by
  unfold meetsRdMinimum rdMinimumPercent
  decide
example : ¬ meetsRdMinimum .highTech 1000 49 := by
  unfold meetsRdMinimum rdMinimumPercent
  decide
example : meetsRdMinimum .scienceTech 1000 30 := by
  unfold meetsRdMinimum rdMinimumPercent
  decide
example : meetsRdMinimum .other 1000 10 := by
  unfold meetsRdMinimum rdMinimumPercent
  decide

/- 原文
第十九条　企业科研技术开发机构凡当年上缴地方所得税超过二十万元的，由同级财政按其上缴地方所得税总额的一定比例返还企业，用于该企业技术开发机构的自身发展，具体比例由同级财政部门规定。
-/

/- 企业科研技术开发机构返还所涉地方所得税门槛。实行返还的税额门槛为当年上缴地方所得税严格超过二十万元。金额以元计，机构身份作为独立输入。 -/
def qualifiesForTaxRefund (enterpriseRdInstitution : Bool) (localIncomeTaxYuan : Nat) : Prop :=
  enterpriseRdInstitution = true ∧ 200000 < localIncomeTaxYuan

theorem taxRefundExcludesThreshold (enterpriseRdInstitution : Bool) :
    ¬ qualifiesForTaxRefund enterpriseRdInstitution 200000 := by
  intro h
  exact (Nat.lt_irrefl 200000) h.2

example : qualifiesForTaxRefund true 200001 := by
  unfold qualifiesForTaxRefund
  decide
example : ¬ qualifiesForTaxRefund false 200001 := by
  unfold qualifiesForTaxRefund
  decide
example : ¬ qualifiesForTaxRefund true 199999 := by
  unfold qualifiesForTaxRefund
  decide

end LocalLaw.«河南省».«郑州市».«郑州市科学技术投入条例»


/- 《郑州市科学技术投入条例》
郑州市人民代表大会常务委员会 · 索引公布日 1997-10-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市科学技术投入条例».Extra11

/- 原文
第十一条　市、县（市）、区人民政府应稳定增加农业科学技术投入并逐年提高，农业发展基金每年应安排百分之三十用于农业科技成果的转化、推广。
-/

/- 农业发展基金科技成果专项比例。农业发展基金每年安排百分之三十用于农业科技成果转化推广 -/
def agriculturalScienceAllocationMatches (annualFundBudget plannedExpense : Nat) : Bool :=
  decide (0 < annualFundBudget ∧ 10 * plannedExpense = 3 * annualFundBudget)

theorem agricultureScienceFundAllocation :
    agriculturalScienceAllocationMatches 100 30 = true ∧
    agriculturalScienceAllocationMatches 100 29 = false := by decide

example : agriculturalScienceAllocationMatches 200 60 = true := by decide
example : agriculturalScienceAllocationMatches 200 59 = false := by decide

/- 原文
第十三条　对国家和省属驻郑的科研机构、高等院校、企业事业组织，向本市转化科技成果，可按规定给予贷款贴息。
-/

/- 驻郑机构向本市成果转化的贴息。国家或省属驻郑且属所列类型机构向郑州转化成果，可按规定获得贷款贴息 -/
def scienceLoanSubsidyAllowed
    (nationalOrProvincial basedInZhengzhou coveredOrganization localTransfer statutoryConditions : Bool) : Bool :=
  nationalOrProvincial && basedInZhengzhou && coveredOrganization && localTransfer && statutoryConditions

theorem scienceLoanInterestSubsidyBoundary :
    scienceLoanSubsidyAllowed true true true false true = false := by decide

example : scienceLoanSubsidyAllowed true true true true true = true := by decide
example : scienceLoanSubsidyAllowed false true true true true = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市科学技术投入条例».Extra11
