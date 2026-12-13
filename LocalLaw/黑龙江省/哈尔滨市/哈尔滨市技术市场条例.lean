import Std

/- 《哈尔滨市技术市场条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2020-10-23，施行日 2020-10-23
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市技术市场条例»

/- 原文
第一条　为维护技术市场秩序，保障技术交易当事人合法权益，促进技术进步和经济发展，根据有关法律、法规，结合本市情况，制定本条例。
-/

/- 立法目的。区分本条载明的直接目的与未列入本条的目的。 -/
def technicalMarketStatedPurpose (purpose : Nat) : Bool :=
  decide (purpose < 3)

theorem technicalMarketStatedPurposePositive : technicalMarketStatedPurpose 2 = true := by decide

example : technicalMarketStatedPurpose 2 = true := by decide
example : technicalMarketStatedPurpose 3 = false := by decide

/- 原文
第十二条　自然人、法人和其他组织设立技术贸易机构，应当有明确的专业技术领域和与其相适应的专业技术人员；有与业务范围相适应的场所、设施和独立支配的资金。
-/

/- 设立技术贸易机构的条件。机构须有明确技术领域、适配的技术人员和配套场所设施及可独立支配的资金。 -/
def technicalTradeInstitutionConditions (definedField qualifiedPersonnel suitablePremises suitableFacilities independentlyControlledFunds : Bool) : Bool :=
  definedField && qualifiedPersonnel && suitablePremises && suitableFacilities && independentlyControlledFunds

theorem technicalTradeInstitutionConditionsPositive : technicalTradeInstitutionConditions true true true true true = true := by decide

example : technicalTradeInstitutionConditions true true true true true = true := by decide
example : technicalTradeInstitutionConditions true true true true false = false := by decide

/- 原文
第二十二条　市科学技术行政部门设立的技术合同认定登记机构，具体负责技术合同的认定登记工作。
-/

/- 技术合同认定登记机构。由市科技行政部门设立的技术合同认定登记机构负责认定登记。 -/
def municipalContractRegistrationAssigned (registrationBody establishedByMunicipalScienceAuthority : Bool) : Bool :=
  registrationBody && establishedByMunicipalScienceAuthority

theorem municipalContractRegistrationAssignedPositive : municipalContractRegistrationAssigned true true = true := by decide

example : municipalContractRegistrationAssigned true true = true := by decide
example : municipalContractRegistrationAssigned true false = false := by decide

/- 原文
第三十二条　违反本条例规定技术交易会的举办者作虚假宣传的，由县级以上科学技术行政部门予以警告；通过虚假宣传非法牟利的，没收违法所得，可以按照违法所得1倍以上3倍以下处以罚款。给当事人造成损失的，依法承担民事责任。
-/

/- 虚假宣传非法获利的罚款。技术交易会举办者通过虚假宣传非法获利的，裁量罚款为违法所得的一至三倍。 -/
def tradeFairFineWithinRange (falsePublicity illicitGain : Bool) (proceeds amount : Nat) : Bool :=
  falsePublicity && illicitGain && decide (proceeds ≤ amount ∧ amount ≤ 3 * proceeds)

theorem tradeFairFineWithinRangePositive : tradeFairFineWithinRange true true 100 300 = true := by decide

example : tradeFairFineWithinRange true true 100 300 = true := by decide
example : tradeFairFineWithinRange true true 100 301 = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市技术市场条例»
