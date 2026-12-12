import Std

/- 《宁波保税区条例》
宁波市人民代表大会常务委员会 · 索引公布日 2006-04-06
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波保税区条例»

/- 原文
第十二条　在保税区设立公司，可以依法分期缴付注册资本。
投资人可以用货币出资，也可以用实物、知识产权、土地使用权等可以用货币估价并可以依法转让的非货币财产作价出资，但法律、行政法规规定不得作为出资的财产除外。对作为出资的非货币财产，应当依法评估作价，核实财产。涉及国有资产的，按照国家有关规定办理。
-/

/- 第二款非货币出资资格。非货币财产须可货币估价且可依法转让，并受法律、行政法规规定的禁止性例外限制 -/
def nonMonetaryContributionEligible (valuable transferable legallyBarred : Bool) : Bool :=
  valuable && transferable && !legallyBarred

theorem statutoryBarOverridesContributionEligibility :
    nonMonetaryContributionEligible true true true = false := by decide

example : nonMonetaryContributionEligible true true false = true := by decide
example : nonMonetaryContributionEligible true false false = false := by decide

/- 原文
第十六条　有关行政管理部门依法需要对保税区内的企业实施行政执法检查的，除依照规定需要保密等特殊情况外，应当预先告知保税区管委会，保税区管委会应当予以配合。
-/

/- 行政执法检查预先告知。依法需要检查区内企业时应预先告知保税区管委会，依照规定需要保密等特殊情形除外 -/
def advanceNoticeRequired (lawfulNeed withinZone statutoryException : Bool) : Bool :=
  lawfulNeed && withinZone && !statutoryException

theorem lawfulZoneInspectionNotice (statutoryException : Bool) :
    advanceNoticeRequired true true statutoryException = !statutoryException := by
  rfl

example : advanceNoticeRequired true true false = true := by decide
example : advanceNoticeRequired true true true = false := by decide
example : advanceNoticeRequired true false false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波保税区条例»
