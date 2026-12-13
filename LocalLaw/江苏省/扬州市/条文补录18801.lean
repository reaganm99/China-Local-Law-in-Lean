import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第三十六条（节选）　违反本条例规定，被有关主管部门责令排除妨碍或者采取补救措施而拒不履行的，依法代履行，代履行的费用由违法的单位和个人承担。
事项与原文指定办理方
-/
def check_dbd6dfd775c8_36 : Rule :=
  ⟨"违反本条例规定，被有关主管部门责令排除妨碍或者采取补救措施而拒不履行的，依法代履行，代履行的费用", "由违法的单位和个人承担", .assignment⟩
theorem rule_dbd6dfd775c8_36 (e : Evidence) :
    applyRule check_dbd6dfd775c8_36 e = result check_dbd6dfd775c8_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dbd6dfd775c8_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dbd6dfd775c8_36.response = .yes :=
  triggered_iff check_dbd6dfd775c8_36 e
example : tests check_dbd6dfd775c8_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
