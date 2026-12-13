import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第五十九条（节选）　执法机关查处违法建设，符合法定代履行情形的，依照《中华人民共和国行政强制法》的规定执行。
完整前件与适用依据分支
-/
def check_e661935c6fa3_59 : Rule :=
  ⟨"执法机关查处违法建设，符合法定代履行情形的", "依照《中华人民共和国行政强制法》的规定执行", .referral⟩
theorem rule_e661935c6fa3_59 (e : Evidence) :
    applyRule check_e661935c6fa3_59 e = result check_e661935c6fa3_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e661935c6fa3_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e661935c6fa3_59.response = .yes :=
  triggered_iff check_e661935c6fa3_59 e
example : tests check_e661935c6fa3_59 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
