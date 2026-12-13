import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第五十八条（节选）　地方性法规的修改和废止程序，适用本条例关于地方性法规制定程序的有关规定，并报送省人大常委会批准。
报请批准或通过与结果记录
-/
def check_31c058ae6067_58 : Rule :=
  ⟨"地方性法规的修改和废止程序，适用本条例关于地方性法规制定程序的有关规定，并", "报送", "省人大常委会", "批准", .approval⟩
theorem rule_31c058ae6067_58 (e : Evidence) :
    review check_31c058ae6067_58 e = .confirmed ↔ e.scope check_31c058ae6067_58.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_31c058ae6067_58.send = .yes ∧ e.recipient check_31c058ae6067_58.office = .yes ∧
      e.purpose check_31c058ae6067_58.act = .yes ∧ outcome check_31c058ae6067_58 e = .yes :=
  confirmed_iff check_31c058ae6067_58 e
example : tests check_31c058ae6067_58 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
