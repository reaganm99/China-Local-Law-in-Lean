import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第三十一条（节选）　逾期不采取补救措施或者造成严重后果的，按照下列规定处罚，并依法赔偿损失。
按条内指引核对完整前件与适用依据分支
-/
def check_cf90b48eede3_31 : Rule :=
  ⟨"逾期不采取补救措施或者造成严重后果的", "按照下列规定处罚，并依法赔偿损失", .referral⟩
theorem rule_cf90b48eede3_31 (e : Evidence) :
    applyRule check_cf90b48eede3_31 e = result check_cf90b48eede3_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cf90b48eede3_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cf90b48eede3_31.response = .yes :=
  triggered_iff check_cf90b48eede3_31 e
example : tests check_cf90b48eede3_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
