import Std

/- 《宁波大榭开发区条例》
宁波市人民代表大会常务委员会 · 索引公布日 2013-06-14
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波大榭开发区条例»

/- 原文
第十一条　开发区内不得举办下列企业：
（一）技术落后或设备陈旧的；
（二）污染环境又缺乏有效治理措施的；
（三）中华人民共和国法律、行政法规不允许的。
-/

/- 开发区内禁止举办企业的条件。技术落后、设备陈旧、污染环境且缺乏有效治理措施、法律或行政法规不允许，任一条件成立即禁止在开发区内举办。 -/
def prohibitedEnterprise (outdatedTechnology agingEquipment pollutes
    effectiveControls prohibitedByNationalLawOrRegulation : Bool) : Bool :=
  outdatedTechnology || agingEquipment || (pollutes && !effectiveControls) ||
    prohibitedByNationalLawOrRegulation

theorem pollutionBranchRequiresLackOfEffectiveControls (effectiveControls : Bool) :
    prohibitedEnterprise false false true effectiveControls false = !effectiveControls := by
  cases effectiveControls <;> decide

example : prohibitedEnterprise false false true false false = true := by decide
example : prohibitedEnterprise false false true true false = false := by decide
example : prohibitedEnterprise false true false true false = true := by decide

/- 原文
第二十四条　开发区内的外商投资企业，可以依法以自有财产或以自有外汇作抵押，向银行或其他金融机构申请外汇抵押贷款。
-/

/- 开发区外商投资企业申请外汇抵押贷款。开发区内的外商投资企业可以依法以自有财产或自有外汇作抵押，向银行或其他金融机构申请贷款。 -/
def mayApplyForForeignCurrencyMortgage (foreignEnterpriseInZone lawfulApplication
    financialInstitution ownedProperty ownedForeignCurrency : Bool) : Bool :=
  foreignEnterpriseInZone && lawfulApplication && financialInstitution &&
    (ownedProperty || ownedForeignCurrency)

theorem eitherOwnedCollateralSufficesForApplication
    (ownedProperty ownedForeignCurrency : Bool)
    (collateral : ownedProperty = true ∨ ownedForeignCurrency = true) :
    mayApplyForForeignCurrencyMortgage true true true ownedProperty ownedForeignCurrency =
      true := by
  rcases collateral with property | currency
  · simp [mayApplyForForeignCurrencyMortgage, property]
  · simp [mayApplyForForeignCurrencyMortgage, currency]

example : mayApplyForForeignCurrencyMortgage true true true true false = true := by decide
example : mayApplyForForeignCurrencyMortgage true true true false true = true := by decide
example : mayApplyForForeignCurrencyMortgage true true true false false = false := by decide
example : mayApplyForForeignCurrencyMortgage true true false true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波大榭开发区条例»
