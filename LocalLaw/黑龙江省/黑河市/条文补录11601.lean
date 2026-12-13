import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第十条（节选）　建设工程开工前，建设单位或者施工单位应当向当地供热主管部门查询施工区域供热设施以及地下供热管网等相关情况，影响供热设施以及地下供热管网安全的，建设单位或者施工单位应当与供热单位商定并采取相应的保护措施，报当地供热主管部门备案。
备案报送与收件事实
-/
def check_1ea02266a5bf_10 : Rule :=
  ⟨"建设工程开工前，建设单位或者施工单位应当向当地供热主管部门查询施工区域供热设施以及地下供热管网等相关情况，影响供热设施以及地下供热管网安全的，建设单位或者施工单位应当与供热单位商定并采取相应的保护措施，", "报", "当地供热主管部门", "备案", .filing⟩
theorem rule_1ea02266a5bf_10 (e : Evidence) :
    review check_1ea02266a5bf_10 e = .confirmed ↔ e.scope check_1ea02266a5bf_10.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_1ea02266a5bf_10.send = .yes ∧ e.recipient check_1ea02266a5bf_10.office = .yes ∧
      e.purpose check_1ea02266a5bf_10.act = .yes ∧ outcome check_1ea02266a5bf_10 e = .yes :=
  confirmed_iff check_1ea02266a5bf_10 e
example : tests check_1ea02266a5bf_10 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
