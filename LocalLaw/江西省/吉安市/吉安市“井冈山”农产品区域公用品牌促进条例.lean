import Std

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
吉安市人民代表大会常务委员会 · 索引公布日 2026-06-08，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
-/

namespace LocalLaw.«江西省».«吉安市».«吉安市“井冈山”农产品区域公用品牌促进条例»

/- 原文
第三条　“井冈山”农产品区域公用品牌实行统一标识，标识由以下元素组合构成：
（一）黄色、毛体文字“井岡山”；
（二）水波纹轮廓背景；
（三）红色底色。
“井冈山”农产品区域公用品牌的名称、标识、宣传用语等应当规范使用。
-/

/- 统一标识的三项组成元素。标识须同时具备黄色毛体文字“井岡山”、水波纹轮廓背景及红色底色 -/
def hasRequiredMarkElements (yellowMaoText rippleOutline redBackground : Bool) : Bool :=
  yellowMaoText && rippleOutline && redBackground

theorem missingRedBackgroundFails (yellowMaoText rippleOutline : Bool) :
    hasRequiredMarkElements yellowMaoText rippleOutline false = false := by
  cases yellowMaoText <;> cases rippleOutline <;> decide

example : hasRequiredMarkElements true true true = true := by decide
example : hasRequiredMarkElements true true false = false := by decide

/- 原文
第五条　市、县（市、区）人民政府应当将“井冈山”农产品区域公用品牌建设、保护和发展工作纳入本级国民经济和社会发展规划，将品牌建设、保护和发展资金列入本级财政预算。
乡镇人民政府、街道办事处应当做好本辖区内的“井冈山”农产品区域公用品牌发展工作，协助有关部门做好品牌保护的相关工作。
-/

/- 第一款的市县政府规划和财政预算义务。市、县（市、区）人民政府须将品牌工作纳入本级发展规划，并将相关资金列入本级财政预算 -/
def fulfillsPlanningAndBudget (workInPlan fundsInBudget : Bool) : Bool :=
  workInPlan && fundsInBudget

theorem planningStillRequiresBudget (fundsInBudget : Bool) :
    fulfillsPlanningAndBudget true fundsInBudget = fundsInBudget := by
  cases fundsInBudget <;> decide

example : fulfillsPlanningAndBudget true true = true := by decide
example : fulfillsPlanningAndBudget true false = false := by decide

end LocalLaw.«江西省».«吉安市».«吉安市“井冈山”农产品区域公用品牌促进条例»
