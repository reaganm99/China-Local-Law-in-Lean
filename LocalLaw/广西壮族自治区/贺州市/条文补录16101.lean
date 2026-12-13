import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第四十九条（节选）　车辆停放者违反本条例第三十九条规定，占用道路停车泊位超时停车的，由市公安机关交通管理部门责令车辆所有人或者使用人立即驶离；
分句明示条件·完整前件与指定办理分支
-/
def check_ba7e7447f6be_49 : Rule :=
  ⟨"车辆停放者违反本条例第三十九条规定，占用道路停车泊位超时停车的", "由市公安机关交通管理部门责令车辆所有人或者使用人立即驶离", .assignment⟩
theorem rule_ba7e7447f6be_49 (e : Evidence) :
    applyRule check_ba7e7447f6be_49 e = result check_ba7e7447f6be_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba7e7447f6be_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba7e7447f6be_49.response = .yes :=
  triggered_iff check_ba7e7447f6be_49 e
example : tests check_ba7e7447f6be_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
