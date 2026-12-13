import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第六十四条（节选）　违反本条例规定的其他行为，法律、法规有规定的，从其规定。
完整前件与适用依据分支
-/
def check_4f9a76a581cd_64 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有规定的", "从其规定", .referral⟩
theorem rule_4f9a76a581cd_64 (e : Evidence) :
    applyRule check_4f9a76a581cd_64 e = result check_4f9a76a581cd_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4f9a76a581cd_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4f9a76a581cd_64.response = .yes :=
  triggered_iff check_4f9a76a581cd_64 e
example : tests check_4f9a76a581cd_64 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
