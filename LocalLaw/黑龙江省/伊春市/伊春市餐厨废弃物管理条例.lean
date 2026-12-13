import Std

/- 《伊春市餐厨废弃物管理条例》
伊春市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
-/

namespace LocalLaw.«黑龙江省».«伊春市».«伊春市餐厨废弃物管理条例»

/- 原文
第三条　本条例所称餐厨废弃物，是指居民日常生活以外的单位和其他生产经营者在食品生产加工、餐饮服务等活动中产生的食物残余和废弃食用油脂等废弃物。
-/

/- 条例适用的餐厨废弃物定义。将在食品生产加工、餐饮服务等经营活动中产生的同类废弃物纳入，排除居民日常生活所产生的废弃物 -/
def isKitchenWaste
    (householdDailyLife fromBusinessOperator fromQualifyingActivity qualifyingWaste : Bool) :
    Bool :=
  !householdDailyLife && fromBusinessOperator && fromQualifyingActivity && qualifyingWaste

theorem household_daily_waste_is_outside_definition
    (fromBusinessOperator fromQualifyingActivity qualifyingWaste : Bool) :
    isKitchenWaste true fromBusinessOperator fromQualifyingActivity qualifyingWaste = false := by
  simp [isKitchenWaste]

example : isKitchenWaste false true true true = true := by decide
example : isKitchenWaste true false false true = false := by decide
example : isKitchenWaste false true false true = false := by decide

end LocalLaw.«黑龙江省».«伊春市».«伊春市餐厨废弃物管理条例»
