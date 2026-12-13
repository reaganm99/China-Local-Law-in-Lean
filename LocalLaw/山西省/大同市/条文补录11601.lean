import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第十条（节选）　市城市节约用水行政主管部门根据市水行政主管部门和发展计划主管部门制定的水资源统筹规划和年度用水计划，制定本城市节约用水发展规划和节约用水年度计划，报市人民政府批准后实行。
报请批准或通过与结果记录
-/
def check_f0669015943f_10 : Rule :=
  ⟨"市城市节约用水行政主管部门根据市水行政主管部门和发展计划主管部门制定的水资源统筹规划和年度用水计划，制定本城市节约用水发展规划和节约用水年度计划，", "报", "市人民政府", "批准", .approval⟩
theorem rule_f0669015943f_10 (e : Evidence) :
    review check_f0669015943f_10 e = .confirmed ↔ e.scope check_f0669015943f_10.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f0669015943f_10.send = .yes ∧ e.recipient check_f0669015943f_10.office = .yes ∧
      e.purpose check_f0669015943f_10.act = .yes ∧ outcome check_f0669015943f_10 e = .yes :=
  confirmed_iff check_f0669015943f_10 e
example : tests check_f0669015943f_10 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
