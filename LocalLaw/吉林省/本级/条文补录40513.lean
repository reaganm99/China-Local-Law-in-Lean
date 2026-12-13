import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第二十一条（节选）　新建、改建、扩建水处理设备、设施、管网投产前，集中式供水单位或者二次供水单位应当严格冲洗、消毒，并经水质检测合格后方可供水。
新改扩供水项目的供水前提
-/
-- 限新改扩水处理设备设施管网投产前，两类单位均须严格冲洗消毒且水质合格。
def appliesTo_b95ea75c776f_21 (centralized secondary flushed disinfected waterPassed : Bool) : Bool :=
  (centralized || secondary) && flushed && disinfected && waterPassed
theorem rule_b95ea75c776f_21 : appliesTo_b95ea75c776f_21 false true true true true = true ∧ appliesTo_b95ea75c776f_21 false false true true true = false := by decide
example : appliesTo_b95ea75c776f_21 false true true true true = true := by decide
example : appliesTo_b95ea75c776f_21 true false true true true = true := by decide
example : appliesTo_b95ea75c776f_21 false false true true true = false := by decide
example : appliesTo_b95ea75c776f_21 false true false true true = false := by decide
example : appliesTo_b95ea75c776f_21 false true true false true = false := by decide
example : appliesTo_b95ea75c776f_21 false true true true false = false := by decide

end LocalLaw.Supplement
