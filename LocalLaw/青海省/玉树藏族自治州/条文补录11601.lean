import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第十一条（节选）　自治州人民代表大会及其常务委员会制定的地方性法规须报省人民代表大会常务委员会批准后施行。
报请批准或通过与结果记录
-/
def check_210033aa5c82_11 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会制定的地方性法规须", "报", "省人民代表大会常务委员会", "批准", .approval⟩
theorem rule_210033aa5c82_11 (e : Evidence) :
    review check_210033aa5c82_11 e = .confirmed ↔ e.scope check_210033aa5c82_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_210033aa5c82_11.send = .yes ∧ e.recipient check_210033aa5c82_11.office = .yes ∧
      e.purpose check_210033aa5c82_11.act = .yes ∧ outcome check_210033aa5c82_11 e = .yes :=
  confirmed_iff check_210033aa5c82_11 e
example : tests check_210033aa5c82_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
