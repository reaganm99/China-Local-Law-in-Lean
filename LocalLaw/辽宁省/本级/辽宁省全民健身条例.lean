import Std

/- 《辽宁省全民健身条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2017-07-27，施行日 2017-07-27
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省全民健身条例»

/- 原文
第十七条　公民参加全民健身活动，应当遵守公共秩序和健身场所的规章制度，爱护健身设施，维护健身环境，不得影响其他公民正常的工作和生活。
全民健身设施
-/

/- 公民参加全民健身活动。并列记录遵守秩序与场所制度、爱护设施、维护环境及避免影响他人工作生活的要求。 -/
def followsFitnessRules (publicOrder venueRules protectsFacilities maintainsEnvironment
    respectsWork respectsLife : Bool) : Bool :=
  publicOrder && venueRules && protectsFacilities && maintainsEnvironment &&
    respectsWork && respectsLife

theorem participationRequiresUninterruptedWork (order rules facilities environment life : Bool) :
    followsFitnessRules order rules facilities environment false life = false := by
  simp [followsFitnessRules]

example : followsFitnessRules true true true true true true = true := by decide
example : followsFitnessRules true false true true true true = false := by decide

/- 原文
第二十六条　全民健身设施开放时间应当便于公众使用。
全民健身设施具体开放时间、收费标准和优惠条件等应当向公众公示。
全民健身服务保障
-/

/- 全民健身设施开放与公示。以公众使用便利及列明的三类信息公示作为判断维度。 -/
def followsOpeningAndDisclosureRules (convenient hoursPosted feesPosted discountsPosted : Bool) :
    Bool :=
  convenient && hoursPosted && feesPosted && discountsPosted

theorem disclosureRequiresDiscountTerms (convenient hours fees : Bool) :
    followsOpeningAndDisclosureRules convenient hours fees false = false := by
  simp [followsOpeningAndDisclosureRules]

example : followsOpeningAndDisclosureRules true true true true = true := by decide
example : followsOpeningAndDisclosureRules false true true true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省全民健身条例»
