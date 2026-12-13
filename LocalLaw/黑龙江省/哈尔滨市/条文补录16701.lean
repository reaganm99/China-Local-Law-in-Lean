import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第十六条（节选）　专用库房不够用的，市和区、县（市）人民政府应当提供资金建设。
分句明示条件·完整前件与应办分支
-/
def check_b2d3751c88c0_16 : Rule :=
  ⟨"专用库房不够用的", "市和区、县（市）人民政府应当提供资金建设", .duty⟩
theorem rule_b2d3751c88c0_16 (e : Evidence) :
    applyRule check_b2d3751c88c0_16 e = result check_b2d3751c88c0_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b2d3751c88c0_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b2d3751c88c0_16.response = .yes :=
  triggered_iff check_b2d3751c88c0_16 e
example : tests check_b2d3751c88c0_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
