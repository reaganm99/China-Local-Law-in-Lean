import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第四十五条（节选）　因保护不力致使传统村落、民族村寨被警示或者除名的，由上级人民政府、主管部门或者监察机关对直接负责的主管人员和其他直接责任人员，依法给予处分。
分句明示条件·完整前件与指定办理分支
-/
def check_d877b82cdf5d_45 : Rule :=
  ⟨"因保护不力致使传统村落、民族村寨被警示或者除名的", "由上级人民政府、主管部门或者监察机关对直接负责的主管人员和其他直接责任人员，依法给予处分", .assignment⟩
theorem rule_d877b82cdf5d_45 (e : Evidence) :
    applyRule check_d877b82cdf5d_45 e = result check_d877b82cdf5d_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d877b82cdf5d_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d877b82cdf5d_45.response = .yes :=
  triggered_iff check_d877b82cdf5d_45 e
example : tests check_d877b82cdf5d_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
