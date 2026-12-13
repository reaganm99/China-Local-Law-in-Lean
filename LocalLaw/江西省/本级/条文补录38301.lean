import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第二十五条（节选）　进行跨区作业的联合收割机、运输联合收割机（包括插秧机）的车辆，免交车辆通行费。
跨区收割机及运输车辆通行费
-/
-- 免交通行费。第一分支为作业机本身，第二分支为运输车辆。
def appliesTo_da1a1e9ed21e_25 (combine crossRegional transportVehicle carriesCombine carriesTransplanter : Bool) : Bool :=
  (combine && crossRegional) || (transportVehicle && (carriesCombine || carriesTransplanter))
theorem rule_da1a1e9ed21e_25 : appliesTo_da1a1e9ed21e_25 false false true false true = true ∧ appliesTo_da1a1e9ed21e_25 false true false false false = false := by decide
example : appliesTo_da1a1e9ed21e_25 false false true false true = true := by decide
example : appliesTo_da1a1e9ed21e_25 false false true true false = true := by decide
example : appliesTo_da1a1e9ed21e_25 true true false false false = true := by decide
example : appliesTo_da1a1e9ed21e_25 false true false false false = false := by decide
example : appliesTo_da1a1e9ed21e_25 true false false false false = false := by decide
example : appliesTo_da1a1e9ed21e_25 false false false false true = false := by decide
example : appliesTo_da1a1e9ed21e_25 false false true false false = false := by decide

end LocalLaw.Supplement
