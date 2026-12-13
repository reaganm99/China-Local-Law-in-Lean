import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第二十条（节选）　为防范饮用水源二级保护区上游高危项目或者污染源较集中区域的污染风险，有效控制污染，并保证足够的采取紧急措施的时间和缓冲地带，市人民政府可以在饮用水源二级保护区外围，划定一定范围的水域和陆域，报省人民政府批准，作为饮用水源准保护区，并向社会公开。
报请批准或通过与结果记录
-/
def check_9e981f3d65a4_20 : Rule :=
  ⟨"为防范饮用水源二级保护区上游高危项目或者污染源较集中区域的污染风险，有效控制污染，并保证足够的采取紧急措施的时间和缓冲地带，市人民政府可以在饮用水源二级保护区外围，划定一定范围的水域和陆域，", "报", "省人民政府", "批准", .approval⟩
theorem rule_9e981f3d65a4_20 (e : Evidence) :
    review check_9e981f3d65a4_20 e = .confirmed ↔ e.scope check_9e981f3d65a4_20.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9e981f3d65a4_20.send = .yes ∧ e.recipient check_9e981f3d65a4_20.office = .yes ∧
      e.purpose check_9e981f3d65a4_20.act = .yes ∧ outcome check_9e981f3d65a4_20 e = .yes :=
  confirmed_iff check_9e981f3d65a4_20 e
example : tests check_9e981f3d65a4_20 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
