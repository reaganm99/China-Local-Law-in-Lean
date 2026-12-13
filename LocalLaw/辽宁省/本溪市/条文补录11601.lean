import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第十七条（节选）　分区规划，报市人民政府审批。
送交审议或审核与办理记录
-/
def check_2665932de1b0_17 : Rule :=
  ⟨"分区规划，", "报", "市人民政府", "审批", .review⟩
theorem rule_2665932de1b0_17 (e : Evidence) :
    review check_2665932de1b0_17 e = .confirmed ↔ e.scope check_2665932de1b0_17.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_2665932de1b0_17.send = .yes ∧ e.recipient check_2665932de1b0_17.office = .yes ∧
      e.purpose check_2665932de1b0_17.act = .yes ∧ outcome check_2665932de1b0_17 e = .yes :=
  confirmed_iff check_2665932de1b0_17 e
example : tests check_2665932de1b0_17 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
