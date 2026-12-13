import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第五十一条（节选）　本条例规定的行政处罚，依照法律法规规定或者经省人民政府决定交由街道办事处、乡（镇）人民政府实施的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_2aaf9b5d74ea_51 : Rule :=
  ⟨"本条例规定的行政处罚，依照法律法规规定或者经省人民政府决定交由街道办事处、乡（镇）人民政府实施的", "从其规定", .referral⟩
theorem rule_2aaf9b5d74ea_51 (e : Evidence) :
    applyRule check_2aaf9b5d74ea_51 e = result check_2aaf9b5d74ea_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2aaf9b5d74ea_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2aaf9b5d74ea_51.response = .yes :=
  triggered_iff check_2aaf9b5d74ea_51 e
example : tests check_2aaf9b5d74ea_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
