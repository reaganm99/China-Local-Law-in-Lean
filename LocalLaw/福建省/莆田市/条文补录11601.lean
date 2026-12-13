import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第二十五条（节选）　市人民政府可以根据文明行为促进工作的需要，对列入重点治理清单的不文明行为进行部分调整，报市人民代表大会常务委员会批准后，适用本条例有关规定。
报请批准或通过与结果记录
-/
def check_cbbd90c03a4a_25 : Rule :=
  ⟨"市人民政府可以根据文明行为促进工作的需要，对列入重点治理清单的不文明行为进行部分调整，", "报", "市人民代表大会常务委员会", "批准", .approval⟩
theorem rule_cbbd90c03a4a_25 (e : Evidence) :
    review check_cbbd90c03a4a_25 e = .confirmed ↔ e.scope check_cbbd90c03a4a_25.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_cbbd90c03a4a_25.send = .yes ∧ e.recipient check_cbbd90c03a4a_25.office = .yes ∧
      e.purpose check_cbbd90c03a4a_25.act = .yes ∧ outcome check_cbbd90c03a4a_25 e = .yes :=
  confirmed_iff check_cbbd90c03a4a_25 e
example : tests check_cbbd90c03a4a_25 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
