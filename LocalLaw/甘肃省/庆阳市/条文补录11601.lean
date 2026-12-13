import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第五十八条（节选）　主任会议认为应当撤销的，提请常务委员会会议决定。
提请决定与决定记录
-/
def check_ccda66aa0b63_58 : Rule :=
  ⟨"主任会议认为应当撤销的，", "提请", "常务委员会会议", "决定", .decision⟩
theorem rule_ccda66aa0b63_58 (e : Evidence) :
    review check_ccda66aa0b63_58 e = .confirmed ↔ e.scope check_ccda66aa0b63_58.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_ccda66aa0b63_58.send = .yes ∧ e.recipient check_ccda66aa0b63_58.office = .yes ∧
      e.purpose check_ccda66aa0b63_58.act = .yes ∧ outcome check_ccda66aa0b63_58 e = .yes :=
  confirmed_iff check_ccda66aa0b63_58 e
example : tests check_ccda66aa0b63_58 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
