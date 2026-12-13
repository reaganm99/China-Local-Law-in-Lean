import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第七条（节选）　市、县（市、区）水行政主管部门应根据城市总体规划和水长期供求规划，编制本地的节约用水规划，并根据节约用水规划制定节约用水年度计划，报同级人民政府批准。
报请批准或通过与结果记录
-/
def check_93431f97273a_7 : Rule :=
  ⟨"市、县（市、区）水行政主管部门应根据城市总体规划和水长期供求规划，编制本地的节约用水规划，并根据节约用水规划制定节约用水年度计划，", "报", "同级人民政府", "批准", .approval⟩
theorem rule_93431f97273a_7 (e : Evidence) :
    review check_93431f97273a_7 e = .confirmed ↔ e.scope check_93431f97273a_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_93431f97273a_7.send = .yes ∧ e.recipient check_93431f97273a_7.office = .yes ∧
      e.purpose check_93431f97273a_7.act = .yes ∧ outcome check_93431f97273a_7 e = .yes :=
  confirmed_iff check_93431f97273a_7 e
example : tests check_93431f97273a_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
