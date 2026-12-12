import Std

/- 《天津市促进中小企业发展条例》
天津市人民代表大会常务委员会 · 索引公布日 2014-05-23
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
-/

namespace LocalLaw.«天津市».«天津市促进中小企业发展条例»

/- 原文
第十三条　小型微型企业在创办期和创业辅导期从事鼓励类行业需要贷款担保的，政府出资的中小企业融资性担保机构应当按照规定优先提供担保。
-/

/- 小型微型企业创业贷款担保。对政府出资的中小企业融资性担保机构，建模小微企业在规定创业阶段从事鼓励类行业并需要贷款担保时的优先担保条件。 -/
def priorityGuarantee (smallOrMicro startup guidance encouraged needsGuarantee : Bool) : Bool :=
  smallOrMicro && (startup || guidance) && encouraged && needsGuarantee

theorem priorityDuringStartupOrGuidance (startup guidance : Bool) :
    priorityGuarantee true startup guidance true true = (startup || guidance) := by
  cases startup <;> cases guidance <;> rfl

example : priorityGuarantee true false true true true = true := by decide
example : priorityGuarantee true true false false true = false := by decide

/- 原文
第五十条　任何单位和个人不得利用职权或者职权影响强制或者变相强制中小企业订购报刊图书或者参加考核、评比、达标、研讨、培训等活动。但法律法规规章另有规定的除外。
-/

/- 利用职权或职权影响强制中小企业订购或参加活动。将定向强制行为与法律法规规章另有规定的例外一并建模。 -/
def coercionProhibited (usesAuthority coerces ordering coveredActivity separateRule : Bool) : Bool :=
  usesAuthority && coerces && (ordering || coveredActivity) && !separateRule

theorem separateRuleOverridesGeneralProhibition (usesAuthority coerces ordering coveredActivity : Bool) :
    coercionProhibited usesAuthority coerces ordering coveredActivity true = false := by
  simp [coercionProhibited]

example : coercionProhibited true true false true false = true := by decide
example : coercionProhibited true true false true true = false := by decide

end LocalLaw.«天津市».«天津市促进中小企业发展条例»
