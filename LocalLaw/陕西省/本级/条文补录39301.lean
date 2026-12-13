import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第十九条（节选）　自贸试验区海关特殊监管区域与境外之间的管理为一线管理，自贸试验区海关特殊监管区域与境内海关特殊监管区域外之间的管理为二线管理，按照"一线放开、二线安全高效管住、区内流转自由"的原则，建立与国际贸易发展需求相适应的监管模式。
海关特殊监管区域管理类别
-/
-- 往来另一端和对应管理类别按各自单一分类输入，只判断两种地域关系。
def appliesTo_614625c854e5_19 (customsZone overseas lineOne domesticOutside lineTwo : Bool) : Bool :=
  customsZone && ((overseas && lineOne) || (domesticOutside && lineTwo))
theorem rule_614625c854e5_19 : appliesTo_614625c854e5_19 true false false true true = true ∧ appliesTo_614625c854e5_19 false false false true true = false := by decide
example : appliesTo_614625c854e5_19 true false false true true = true := by decide
example : appliesTo_614625c854e5_19 true true true false false = true := by decide
example : appliesTo_614625c854e5_19 false false false true true = false := by decide
example : appliesTo_614625c854e5_19 true false true false false = false := by decide
example : appliesTo_614625c854e5_19 true true false false false = false := by decide
example : appliesTo_614625c854e5_19 true false false false true = false := by decide
example : appliesTo_614625c854e5_19 true false false true false = false := by decide

end LocalLaw.Supplement
