import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第六十七条（节选）　主任会议认为应当撤销的，提请常务委员会会议决定。
提请决定与决定记录
-/
def check_2655412843ea_67 : Rule :=
  ⟨"主任会议认为应当撤销的，", "提请", "常务委员会会议", "决定", .decision⟩
theorem rule_2655412843ea_67 (e : Evidence) :
    review check_2655412843ea_67 e = .confirmed ↔ e.scope check_2655412843ea_67.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_2655412843ea_67.send = .yes ∧ e.recipient check_2655412843ea_67.office = .yes ∧
      e.purpose check_2655412843ea_67.act = .yes ∧ outcome check_2655412843ea_67 e = .yes :=
  confirmed_iff check_2655412843ea_67 e
example : tests check_2655412843ea_67 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
