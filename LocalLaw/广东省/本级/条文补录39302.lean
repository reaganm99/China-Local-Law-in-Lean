import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第四条（节选）　公民发现有贪污、贿赂、侵犯公民民主权利等犯罪事实或者犯罪嫌疑人，以及尚未构成犯罪的贪污、贿赂、滥用职权等违纪、违法行为，均可向举报机构举报。
公民举报涉及的事实范围
-/
-- 只核对公民发现涉嫌明列犯罪事实或犯罪嫌疑人的分支，后续办理另核。
def appliesTo_faca61ffbb45_4 (citizen discoverFactsOrSuspect embezzlement bribery democraticRights : Bool) : Bool :=
  citizen && discoverFactsOrSuspect && (embezzlement || bribery || democraticRights)
theorem rule_faca61ffbb45_4 : appliesTo_faca61ffbb45_4 true true false false true = true ∧ appliesTo_faca61ffbb45_4 false true false false true = false := by decide
example : appliesTo_faca61ffbb45_4 true true false false true = true := by decide
example : appliesTo_faca61ffbb45_4 true true false true false = true := by decide
example : appliesTo_faca61ffbb45_4 true true true false false = true := by decide
example : appliesTo_faca61ffbb45_4 false true false false true = false := by decide
example : appliesTo_faca61ffbb45_4 true false false false true = false := by decide
example : appliesTo_faca61ffbb45_4 true true false false false = false := by decide

end LocalLaw.Supplement
