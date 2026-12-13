import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第十三条（节选）　向省人民代表大会或者常务委员会提出属于省人民代表大会或者常务委员会职权范围内与本委员会有关的议案。
专门委员会议案范围
-/
-- 议案须属于省人大或其常委会职权范围，且与本委员会有关。
def appliesTo_0637f9d1bc83_13 (toProvincialCongress toStandingCommittee withinPowers relevantToCommittee : Bool) : Bool :=
  (toProvincialCongress || toStandingCommittee) && withinPowers && relevantToCommittee
theorem rule_0637f9d1bc83_13 : appliesTo_0637f9d1bc83_13 false true true true = true ∧ appliesTo_0637f9d1bc83_13 false false true true = false := by decide
example : appliesTo_0637f9d1bc83_13 false true true true = true := by decide
example : appliesTo_0637f9d1bc83_13 true false true true = true := by decide
example : appliesTo_0637f9d1bc83_13 false false true true = false := by decide
example : appliesTo_0637f9d1bc83_13 false true false true = false := by decide
example : appliesTo_0637f9d1bc83_13 false true true false = false := by decide

end LocalLaw.Supplement
