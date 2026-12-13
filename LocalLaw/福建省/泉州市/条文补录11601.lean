import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第十二条（节选）　因所有权人申请或者情况发生重大变化等需要退出保护名录的，由市侨务主管部门视情况会同其他华侨历史遗存管理部门提出意见，报市人民政府批准。
报请批准或通过与结果记录
-/
def check_498a603c3610_12 : Rule :=
  ⟨"因所有权人申请或者情况发生重大变化等需要退出保护名录的，由市侨务主管部门视情况会同其他华侨历史遗存管理部门提出意见，", "报", "市人民政府", "批准", .approval⟩
theorem rule_498a603c3610_12 (e : Evidence) :
    review check_498a603c3610_12 e = .confirmed ↔ e.scope check_498a603c3610_12.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_498a603c3610_12.send = .yes ∧ e.recipient check_498a603c3610_12.office = .yes ∧
      e.purpose check_498a603c3610_12.act = .yes ∧ outcome check_498a603c3610_12 e = .yes :=
  confirmed_iff check_498a603c3610_12 e
example : tests check_498a603c3610_12 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
