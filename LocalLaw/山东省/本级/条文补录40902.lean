import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第三十二条（节选）　按照套内建筑面积或者按套计价的，商品房买卖合同中载明的套内建筑面积与交付使用面积误差在国家规定的施工误差和面积测量误差以内的，商品房总价款不变。
商品房总价不变分支
-/
-- 限合同载明套内面积与交付面积之差同时符合两项国家误差范围。
def appliesTo_7ee3cbba4920_32 (byInteriorArea byUnit withinConstructionTolerance withinSurveyTolerance : Bool) : Bool :=
  (byInteriorArea || byUnit) && withinConstructionTolerance && withinSurveyTolerance
theorem rule_7ee3cbba4920_32 : appliesTo_7ee3cbba4920_32 false true true true = true ∧ appliesTo_7ee3cbba4920_32 false false true true = false := by decide
example : appliesTo_7ee3cbba4920_32 false true true true = true := by decide
example : appliesTo_7ee3cbba4920_32 true false true true = true := by decide
example : appliesTo_7ee3cbba4920_32 false false true true = false := by decide
example : appliesTo_7ee3cbba4920_32 false true false true = false := by decide
example : appliesTo_7ee3cbba4920_32 false true true false = false := by decide

end LocalLaw.Supplement
