import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第十条（节选）　列入立法规划和年度立法计划的立法项目，根据情况变化和实际需要进行调整的，由法工委提出调整意见，提请主任会议决定。
提请决定与决定记录
-/
def check_dfa8fd5d6c45_10 : Rule :=
  ⟨"列入立法规划和年度立法计划的立法项目，根据情况变化和实际需要进行调整的，由法工委提出调整意见，", "提请", "主任会议", "决定", .decision⟩
theorem rule_dfa8fd5d6c45_10 (e : Evidence) :
    review check_dfa8fd5d6c45_10 e = .confirmed ↔ e.scope check_dfa8fd5d6c45_10.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_dfa8fd5d6c45_10.send = .yes ∧ e.recipient check_dfa8fd5d6c45_10.office = .yes ∧
      e.purpose check_dfa8fd5d6c45_10.act = .yes ∧ outcome check_dfa8fd5d6c45_10 e = .yes :=
  confirmed_iff check_dfa8fd5d6c45_10 e
example : tests check_dfa8fd5d6c45_10 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
