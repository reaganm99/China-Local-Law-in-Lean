import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第四十九条（节选）　本条例所称治安防范重要部位是指对公共交通运营工作等起关键作用的下列部位和场所：
分项核对（重要部位定义的范围）
-/
-- 仅核对属于本条明列范围并对公共交通运营等工作起关键作用的条件，具体场所由外部认定。
def appliesTo_fc8eb89f6135_49 (listedSite essentialForTransit : Bool) : Bool :=
  listedSite && essentialForTransit
theorem rule_fc8eb89f6135_49 (listedSite essentialForTransit : Bool) :
    appliesTo_fc8eb89f6135_49 listedSite essentialForTransit = true ↔ listedSite = true ∧ essentialForTransit = true := by
  simp [appliesTo_fc8eb89f6135_49]
example : appliesTo_fc8eb89f6135_49 true true = true := by decide
example : appliesTo_fc8eb89f6135_49 true false = false := by decide
example : appliesTo_fc8eb89f6135_49 false true = false := by decide
example : appliesTo_fc8eb89f6135_49 false false = false := by decide

end LocalLaw.Supplement
