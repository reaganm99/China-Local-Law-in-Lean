import Std

/- 《盐城市优化营商环境条例》
盐城市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市优化营商环境条例»

/- 原文
第十条　市、县（市、区）人民政府及其有关部门应当按照国家和省相关规定，落实“证照分离”改革措施；除法律、法规另有规定外，涉企经营许可事项不得作为企业登记的前置条件。
-/

/- 涉企经营许可作为企业登记前置条件的禁止及例外。涉企经营许可事项不得作为企业登记的前置条件，法律、法规另有规定的除外。 -/
def licencePrerequisiteProhibited
    (enterpriseOperatingLicence usedForRegistrationPrerequisite statutoryException : Bool) : Bool :=
  enterpriseOperatingLicence && usedForRegistrationPrerequisite && !statutoryException

theorem licencePrerequisiteProhibitedWithoutException (statutoryException : Bool) :
    licencePrerequisiteProhibited true true statutoryException = !statutoryException := by
  cases statutoryException <;> rfl

example : licencePrerequisiteProhibited true true false = true := rfl
example : licencePrerequisiteProhibited true true true = false := rfl

/- 原文
第二十八条　政务服务事项应当按照国家和省有关规定纳入一体化政务服务平台办理，实行“一网通办”，法律、法规另有规定的除外。
有多个办理渠道的政务服务事项，经营主体有权自主选择办理渠道，除法律、法规另有规定外，不得限定办理渠道。
-/

/- 第二款多个办理渠道时限制渠道的禁止。同一政务服务事项有多个办理渠道时，经营主体有权自主选择；法律、法规没有另作规定的，不得限定办理渠道。 -/
def channelRestrictionProhibited (multipleChannels statutoryException : Bool) : Bool :=
  multipleChannels && !statutoryException

theorem channelRestrictionProhibitedForMultipleChannels (statutoryException : Bool) :
    channelRestrictionProhibited true statutoryException = !statutoryException := by
  cases statutoryException <;> rfl

example : channelRestrictionProhibited true false = true := rfl
example : channelRestrictionProhibited true true = false := rfl

end LocalLaw.«江苏省».«盐城市».«盐城市优化营商环境条例»


/- 《盐城市优化营商环境条例》
盐城市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市优化营商环境条例».Extra42

/- 原文
第四十二条　传承盐商文化，践行盐商理念，拓展“盐商服务卡”功能，激发和弘扬新时代企业家精神，营造鼓励创新创业和亲商安商的社会氛围。
-/

/- 盐商文化与企业服务政策。传承盐商文化、拓展盐商服务卡功能、营造鼓励创新创业的环境 -/
def saltMerchantServicesPolicy (preservesSaltMerchantCulture expandsBusinessServiceCard supportsInnovationAndEntrepreneurship : Bool) : Bool :=
  preservesSaltMerchantCulture && expandsBusinessServiceCard && supportsInnovationAndEntrepreneurship

theorem saltMerchantServicesPolicyBoundary :
    saltMerchantServicesPolicy true true true = true ∧ saltMerchantServicesPolicy true true false = false := by decide

example : saltMerchantServicesPolicy true true true = true := by decide
example : saltMerchantServicesPolicy true true false = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市优化营商环境条例».Extra42
