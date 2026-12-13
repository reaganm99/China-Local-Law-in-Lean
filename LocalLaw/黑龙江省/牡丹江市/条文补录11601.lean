import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第四十七条（节选）　市人民代表大会常务委员会决定接受辞职后，报市人民代表大会下次会议备案。
备案报送与收件事实
-/
def check_4644d65bf309_47 : Rule :=
  ⟨"市人民代表大会常务委员会决定接受辞职后，", "报", "市人民代表大会下次会议", "备案", .filing⟩
theorem rule_4644d65bf309_47 (e : Evidence) :
    review check_4644d65bf309_47 e = .confirmed ↔ e.scope check_4644d65bf309_47.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_4644d65bf309_47.send = .yes ∧ e.recipient check_4644d65bf309_47.office = .yes ∧
      e.purpose check_4644d65bf309_47.act = .yes ∧ outcome check_4644d65bf309_47 e = .yes :=
  confirmed_iff check_4644d65bf309_47 e
example : tests check_4644d65bf309_47 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
