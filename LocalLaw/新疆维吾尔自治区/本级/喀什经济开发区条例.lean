import Std

/- 《喀什经济开发区条例》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 2c90e5b96c128b4c016d804ede092ebd
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«喀什经济开发区条例»

/- 原文
第二十九条　开发区管委会，经自治区人民政府特殊授权，创新机制采取一事一议的方式，促进开发区与国内外园区联动发展。
本条前款所称一事一议，是指除本条例第八条由自治区人民政府明确授权的事项外，其他未经授权但属于开发区建设和产业发展的重大事项，开发区管委会可以与有关方面共同研究解决。
-/

/- 管委会对开发区建设和产业发展重大事项的一事一议。须有自治区政府特殊授权，且所议事项属于开发区建设和产业发展的重大事项，未获其他授权，包括第八条已明确授权的情形除外。 -/
def caseByCaseEligible (speciallyAuthorized majorDevelopmentMatter previouslyAuthorized : Bool) : Bool :=
  speciallyAuthorized && majorDevelopmentMatter && !previouslyAuthorized

theorem previousAuthorizationExcludesCaseReview :
    caseByCaseEligible true true true = false := rfl

example : caseByCaseEligible true true false = true := rfl
example : caseByCaseEligible false true false = false := rfl
example : caseByCaseEligible true false false = false := rfl

/- 原文
第三十五条　在开发区内投资的企业或个人享受下列优惠待遇：
(一)注册在开发区的属于重点鼓励发展产业目录范围内的企业，按有关规定减免企业所得税;
(二)开发区内的企业可以从境外借入人民币资金，用于园区内生产经营、项目建设以及与非居民之间的跨境交易。
(三)国家和自治区给予企业的其他优惠待遇。
-/

/- 开发区企业所得税减免的明示条件。对注册在开发区且属于重点鼓励发展产业目录范围内的企业，按有关规定减免企业所得税。 -/
def listedTaxReliefConditions (registeredInZone includedInEncouragedCatalog : Bool) : Bool :=
  registeredInZone && includedInEncouragedCatalog

theorem taxReliefConditionsForListedEnterprise (registeredInZone : Bool) :
    listedTaxReliefConditions registeredInZone true = registeredInZone := by
  cases registeredInZone <;> rfl

example : listedTaxReliefConditions true true = true := rfl
example : listedTaxReliefConditions true false = false := rfl
example : listedTaxReliefConditions false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«喀什经济开发区条例»
