import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第三十五条（节选）　经营漂流、冰雪、滑索、滑道、潜水、洞穴、高空秋千、高山滑草、玻璃栈道（桥）等具有一定风险性的旅游项目，法律、法规已明确安全监督管理部门的，从其规定；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_3a90b009dca9_35 : Rule :=
  ⟨"经营漂流、冰雪、滑索、滑道、潜水、洞穴、高空秋千、高山滑草、玻璃栈道（桥）等具有一定风险性的旅游项目，法律、法规已明确安全监督管理部门的", "从其规定", .referral⟩
theorem rule_3a90b009dca9_35 (e : Evidence) :
    applyRule check_3a90b009dca9_35 e = result check_3a90b009dca9_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a90b009dca9_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a90b009dca9_35.response = .yes :=
  triggered_iff check_3a90b009dca9_35 e
example : tests check_3a90b009dca9_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
