import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第四十六条（节选）　用人单位招用人员，不得以是传染病病原携带者为由拒绝录用。但是经医学鉴定传染病病原携带者在治愈前或者排除传染嫌疑前，不得从事法律、行政法规和国务院卫生行政部门规定禁止从事的易使传染病扩散的工作。
招用人员时以携带状态拒录的禁止分支
-/
-- 限已核实不属第二句法定禁业范围的岗位，按拒绝理由判断是否触及首句禁令，医学鉴定和岗位认定均由外部给定。
def appliesTo_496d2491ef89_46 (recruiting rejectionOnCarrierStatus legallyRestrictedJob : Bool) : Bool :=
  recruiting && rejectionOnCarrierStatus && !legallyRestrictedJob
theorem rule_496d2491ef89_46 : appliesTo_496d2491ef89_46 true true false = true ∧ appliesTo_496d2491ef89_46 false true false = false := by decide
example : appliesTo_496d2491ef89_46 true true false = true := by decide
example : appliesTo_496d2491ef89_46 false true false = false := by decide
example : appliesTo_496d2491ef89_46 true false false = false := by decide
example : appliesTo_496d2491ef89_46 true true true = false := by decide

end LocalLaw.Supplement
