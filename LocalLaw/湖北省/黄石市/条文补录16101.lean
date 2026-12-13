import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第四十条（节选）　因应急抢险拆除或者损坏相邻建筑物、构筑物的，由县（市、区）人民政府负责组织修复或者依法补偿。
分句明示条件·完整前件与指定办理分支
-/
def check_706422380809_40 : Rule :=
  ⟨"因应急抢险拆除或者损坏相邻建筑物、构筑物的", "由县（市、区）人民政府负责组织修复或者依法补偿", .assignment⟩
theorem rule_706422380809_40 (e : Evidence) :
    applyRule check_706422380809_40 e = result check_706422380809_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_706422380809_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_706422380809_40.response = .yes :=
  triggered_iff check_706422380809_40 e
example : tests check_706422380809_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第三十六条（节选）　违反本条例规定，电动自行车驾驶人拒绝接受罚款处罚的，公安机关交通管理部门可以依法扣留车辆，告知当事人在规定期限内接受处理。
分句明示条件·完整前件与可选分支
-/
def check_0f57e5f208ac_36 : Rule :=
  ⟨"违反本条例规定，电动自行车驾驶人拒绝接受罚款处罚的", "公安机关交通管理部门可以依法扣留车辆，告知当事人在规定期限内接受处理", .option⟩
theorem rule_0f57e5f208ac_36 (e : Evidence) :
    applyRule check_0f57e5f208ac_36 e = result check_0f57e5f208ac_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0f57e5f208ac_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0f57e5f208ac_36.response = .yes :=
  triggered_iff check_0f57e5f208ac_36 e
example : tests check_0f57e5f208ac_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
