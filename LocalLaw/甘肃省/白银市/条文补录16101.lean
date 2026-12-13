import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第四十条（节选）　城市管理综合执法部门安排协管人员从事行政处罚、行政强制工作，或者不制止城市管理执法协管人员从事行政处罚、行政强制工作的，由同级人民政府或者上级行政管理部门责令改正，通报批评；
分句明示条件·完整前件与指定办理分支
-/
def check_8915c30b0427_40 : Rule :=
  ⟨"城市管理综合执法部门安排协管人员从事行政处罚、行政强制工作，或者不制止城市管理执法协管人员从事行政处罚、行政强制工作的", "由同级人民政府或者上级行政管理部门责令改正，通报批评", .assignment⟩
theorem rule_8915c30b0427_40 (e : Evidence) :
    applyRule check_8915c30b0427_40 e = result check_8915c30b0427_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8915c30b0427_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8915c30b0427_40.response = .yes :=
  triggered_iff check_8915c30b0427_40 e
example : tests check_8915c30b0427_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
