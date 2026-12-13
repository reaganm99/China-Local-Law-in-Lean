import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第五十条（节选）　车辆遇到障碍、发生故障等原因停车的，驾驶人应当立即开启危险报警闪光灯，在行驶方向的后方一百五十米以外设置故障车警告标志，夜间、雨、雪、雾天还应当同时开启示廓灯、前后位灯和雾灯，并采取安全措施，组织车上人员迅速疏散至安全地点。
停车时附加灯光义务的情形
-/
-- 限遇到障碍或发生故障等原因停车时，列举触发附加灯光要求的四种情形，不涉及其他驾驶义务。
def appliesTo_3e52f676acb8_50 (stoppedForListedCause night rain snow fog : Bool) : Bool :=
  stoppedForListedCause && (night || rain || snow || fog)
theorem rule_3e52f676acb8_50 : appliesTo_3e52f676acb8_50 true false false false true = true ∧ appliesTo_3e52f676acb8_50 false false false false true = false := by decide
example : appliesTo_3e52f676acb8_50 true false false false true = true := by decide
example : appliesTo_3e52f676acb8_50 true false false true false = true := by decide
example : appliesTo_3e52f676acb8_50 true false true false false = true := by decide
example : appliesTo_3e52f676acb8_50 true true false false false = true := by decide
example : appliesTo_3e52f676acb8_50 false false false false true = false := by decide
example : appliesTo_3e52f676acb8_50 true false false false false = false := by decide

end LocalLaw.Supplement
