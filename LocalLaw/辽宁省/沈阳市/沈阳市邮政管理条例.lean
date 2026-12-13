import Std

/- 《沈阳市邮政管理条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2013-11-08，施行日 2014-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市邮政管理条例»

/- 原文
第一条　根据《中华人民共和国邮政法》、《辽宁省邮政条例》及相关法律法规，结合本市实际，制定本条例。
-/

/- 制定依据。记录条文明列的两项制定依据。 -/
def namedBasesPresent (postalLaw provincialPostalRegulation : Bool) : Bool :=
  postalLaw && provincialPostalRegulation

theorem NamedBasesPresent : namedBasesPresent true true = true := by decide

example : namedBasesPresent true true = true := by decide
example : namedBasesPresent true false = false := by decide

/- 原文
第三十三条　违反本条例第二十一条第二项规定，冒领、私自开拆、隐匿、毁弃或者非法检查他人邮件，尚不构成犯罪的，依法给予治安管理处罚。
-/

/- 邮件违规行政处罚。违反所指条款且尚不构成犯罪时依法给予治安管理处罚。 -/
def postalPublicOrderPenaltyApplies (specifiedViolation isCrime : Bool) : Bool :=
  specifiedViolation && !isCrime

theorem PostalPublicOrderPenaltyApplies : postalPublicOrderPenaltyApplies true false = true := by decide

example : postalPublicOrderPenaltyApplies true false = true := by decide
example : postalPublicOrderPenaltyApplies true true = false := by decide

/- 原文
第三十五条　违反本条例第二十四条第一项、第二项、第六项规定，有下列行为之一，违反《中华人民共和国治安管理处罚法》的，由公安机关予以处罚；构成犯罪的，依法追究刑事责任：
（一）损坏邮政设施的；
（二）向邮筒（箱）内投易燃易爆危险品的；
（三）非法拦截、强登、扒乘运送邮件、快件的车辆的。
-/

/- 邮政管理行政处罚。指定行为违反治安管理处罚法时由公安机关予以处罚。 -/
def postalPolicePenaltyApplies (specifiedAct publicOrderViolation policeAuthority : Bool) : Bool :=
  specifiedAct && publicOrderViolation && policeAuthority

theorem PostalPolicePenaltyApplies : postalPolicePenaltyApplies true true true = true := by decide

example : postalPolicePenaltyApplies true true true = true := by decide
example : postalPolicePenaltyApplies true false true = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市邮政管理条例»
