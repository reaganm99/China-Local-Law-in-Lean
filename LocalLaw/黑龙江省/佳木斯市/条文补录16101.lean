import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第三十三条（节选）　违反本条例第三十条规定的，由城市管理综合执法部门或者公安机关交通管理部门，依照各自管理权限，通知驾驶人二十四小时内驶离。
分句明示条件·完整前件与指定办理分支
-/
def check_8f469c6285a3_33 : Rule :=
  ⟨"违反本条例第三十条规定的", "由城市管理综合执法部门或者公安机关交通管理部门，依照各自管理权限，通知驾驶人二十四小时内驶离", .assignment⟩
theorem rule_8f469c6285a3_33 (e : Evidence) :
    applyRule check_8f469c6285a3_33 e = result check_8f469c6285a3_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8f469c6285a3_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8f469c6285a3_33.response = .yes :=
  triggered_iff check_8f469c6285a3_33 e
example : tests check_8f469c6285a3_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
