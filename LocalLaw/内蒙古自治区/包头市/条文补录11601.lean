import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第十一条（节选）　市人民代表大会常务委员会主任会议根据代表提出的意见，可以对会议议程草案、主席团和秘书长名单草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议决定。
提请决定与决定记录
-/
def check_d46332588422_11 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议根据代表提出的意见，可以对会议议程草案、主席团和秘书长名单草案以及关于会议的其他准备事项提出调整意见，", "提请", "预备会议", "审议决定", .decision⟩
theorem rule_d46332588422_11 (e : Evidence) :
    review check_d46332588422_11 e = .confirmed ↔ e.scope check_d46332588422_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d46332588422_11.send = .yes ∧ e.recipient check_d46332588422_11.office = .yes ∧
      e.purpose check_d46332588422_11.act = .yes ∧ outcome check_d46332588422_11 e = .yes :=
  confirmed_iff check_d46332588422_11 e
example : tests check_d46332588422_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
