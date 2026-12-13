import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第四十四条（节选）　允许进城落户农村村民依法自愿有偿退出宅基地，退出的宅基地在符合国土空间规划的前提下，优先用于保障本农村集体经济组织成员的宅基地需求。
农村村民宅基地退出
-/
-- 只处理允许进城落户人员退出宅基地的条件，退出后利用另核。
def appliesTo_c35184502caf_44 (ruralVillager settledInCity lawful voluntary compensated : Bool) : Bool :=
  ruralVillager && settledInCity && lawful && voluntary && compensated
theorem rule_c35184502caf_44 : appliesTo_c35184502caf_44 true true true true true = true ∧ appliesTo_c35184502caf_44 false true true true true = false := by decide
example : appliesTo_c35184502caf_44 true true true true true = true := by decide
example : appliesTo_c35184502caf_44 false true true true true = false := by decide
example : appliesTo_c35184502caf_44 true false true true true = false := by decide
example : appliesTo_c35184502caf_44 true true false true true = false := by decide
example : appliesTo_c35184502caf_44 true true true false true = false := by decide
example : appliesTo_c35184502caf_44 true true true true false = false := by decide

end LocalLaw.Supplement
