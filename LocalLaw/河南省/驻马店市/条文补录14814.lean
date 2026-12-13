import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第十条（节选）　市、县（区）住房和城乡建设管理部门根据市政设施专项规划制定年度建设计划，报同级人民政府批准后实施。
报请批准或通过与结果记录
-/
def check_6bfc63f50cca_10 : Rule :=
  ⟨"市、县（区）住房和城乡建设管理部门根据市政设施专项规划制定年度建设计划，", "报", "同级人民政府", "批准", .approval⟩
theorem rule_6bfc63f50cca_10 (e : Evidence) :
    review check_6bfc63f50cca_10 e = .confirmed ↔ e.scope check_6bfc63f50cca_10.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_6bfc63f50cca_10.send = .yes ∧ e.recipient check_6bfc63f50cca_10.office = .yes ∧
      e.purpose check_6bfc63f50cca_10.act = .yes ∧ outcome check_6bfc63f50cca_10 e = .yes :=
  confirmed_iff check_6bfc63f50cca_10 e
example : tests check_6bfc63f50cca_10 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
