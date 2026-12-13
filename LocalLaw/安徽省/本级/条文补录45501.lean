import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第三十五条（节选）　机动车通过没有交通信号的交叉路口，除遵守《中华人民共和国道路交通安全法实施条例》第五十二条的规定外，还应当遵守下列规定：（一）机动车让已经进入路口的非机动车、行人先行；
无信号交叉路口的首项让行义务
-/
-- 仅译机动车须让已经进入路口的非机动车或行人先行，保留所引条文另行适用，链接仅取显示文字。
def appliesTo_aef7a980b8d3_35 (motorVehicle unsignalizedIntersection alreadyEntered nonMotorVehicle pedestrian : Bool) : Bool :=
  motorVehicle && unsignalizedIntersection && alreadyEntered && (nonMotorVehicle || pedestrian)
theorem rule_aef7a980b8d3_35 : appliesTo_aef7a980b8d3_35 true true true false true = true ∧ appliesTo_aef7a980b8d3_35 false true true false true = false := by decide
example : appliesTo_aef7a980b8d3_35 true true true false true = true := by decide
example : appliesTo_aef7a980b8d3_35 true true true true false = true := by decide
example : appliesTo_aef7a980b8d3_35 false true true false true = false := by decide
example : appliesTo_aef7a980b8d3_35 true false true false true = false := by decide
example : appliesTo_aef7a980b8d3_35 true true false false true = false := by decide
example : appliesTo_aef7a980b8d3_35 true true true false false = false := by decide

end LocalLaw.Supplement
