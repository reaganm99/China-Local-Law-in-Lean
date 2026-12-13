import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第六十一条（节选）　列入常务委员会会议议程的地方性法规解释草案，由法制委员会在会议上作法规解释说明，由分组会议对法规解释草案进行审议。
地方性法规解释草案审议
-/
-- 列入常委会会议议程后由法制委员会作说明并由分组会议审议，两项分别核实。
def appliesTo_98337048664b_61 (onAgenda committeeExplanation groupReview : Bool) : Bool :=
  onAgenda && committeeExplanation && groupReview
theorem rule_98337048664b_61 : appliesTo_98337048664b_61 true true true = true ∧ appliesTo_98337048664b_61 false true true = false := by decide
example : appliesTo_98337048664b_61 true true true = true := by decide
example : appliesTo_98337048664b_61 false true true = false := by decide
example : appliesTo_98337048664b_61 true false true = false := by decide
example : appliesTo_98337048664b_61 true true false = false := by decide

end LocalLaw.Supplement
