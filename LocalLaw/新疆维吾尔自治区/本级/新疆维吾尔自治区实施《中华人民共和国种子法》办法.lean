import Std

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2026-03-25，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国种子法》办法»

/- 原文
第十七条　列入国家公布的非主要农作物登记目录的品种，推广前应当按照国家有关规定进行登记。未经登记的，不得发布广告、推广，不得以登记品种的名义销售。
-/

/- 登记目录品种的市场行为。列入非主要农作物登记目录且未经登记，限制发布广告、推广以及以登记品种名义销售。 -/
inductive Article17Activity where
  | advertise | promote | sellUnderRegisteredName | otherSale

def article17Restricted (listed registered : Bool) (activity : Article17Activity) : Bool :=
  listed && !registered && (match activity with
    | .advertise | .promote | .sellUnderRegisteredName => true
    | .otherSale => false)

theorem unregisteredListedSaleUnderRegisteredNameIsRestricted :
    article17Restricted true false .sellUnderRegisteredName = true := by
  decide

example : article17Restricted true false .advertise = true := by decide
example : article17Restricted true true .promote = false := by decide
example : article17Restricted true false .otherSale = false := by decide

/- 原文
第二十九条　种子广告的内容应当符合法律、法规的规定，主要性状描述等内容应当与品种审定、认定、登记、引种备案信息一致。
发布虚假种子广告，欺骗和误导购种者，致使其合法权益受到损害的，广告主、广告经营者、广告发布者依法承担相关责任。
-/

/- 种子广告损害责任。虚假广告欺骗和误导购种者，并致使其合法权益受损时，三类广告主体依法承担相应责任。 -/
def article29LiabilityTriggered (falseAd deceivedAndMisled causedRightsHarm : Bool) : Bool :=
  falseAd && deceivedAndMisled && causedRightsHarm

theorem misleadingFalseAdvertisementWithHarmTriggersLiability :
    article29LiabilityTriggered true true true = true := by
  decide

example : article29LiabilityTriggered true true false = false := by decide
example : article29LiabilityTriggered true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国种子法》办法»
