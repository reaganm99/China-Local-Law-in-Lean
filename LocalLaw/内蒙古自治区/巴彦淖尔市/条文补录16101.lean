import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第二十七条（节选）　有能力处置而不处置或者无能力处置又不委托的，由具有资质的单位代为处置，相关费用由相应的农药生产者、经营者承担。
分句明示条件·完整前件与指定办理分支
-/
def check_96e963d41a3b_27 : Rule :=
  ⟨"有能力处置而不处置或者无能力处置又不委托的", "由具有资质的单位代为处置，相关费用由相应的农药生产者、经营者承担", .assignment⟩
theorem rule_96e963d41a3b_27 (e : Evidence) :
    applyRule check_96e963d41a3b_27 e = result check_96e963d41a3b_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_96e963d41a3b_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_96e963d41a3b_27.response = .yes :=
  triggered_iff check_96e963d41a3b_27 e
example : tests check_96e963d41a3b_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
