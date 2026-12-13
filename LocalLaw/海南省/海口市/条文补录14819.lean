import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第十七条（节选）　市人民政府提出生活饮用水水源保护区划定方案，报省人民政府批准后公布。
报请批准或通过与结果记录
-/
def check_e7d249ff2f7c_17 : Rule :=
  ⟨"市人民政府提出生活饮用水水源保护区划定方案，", "报", "省人民政府", "批准", .approval⟩
theorem rule_e7d249ff2f7c_17 (e : Evidence) :
    review check_e7d249ff2f7c_17 e = .confirmed ↔ e.scope check_e7d249ff2f7c_17.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_e7d249ff2f7c_17.send = .yes ∧ e.recipient check_e7d249ff2f7c_17.office = .yes ∧
      e.purpose check_e7d249ff2f7c_17.act = .yes ∧ outcome check_e7d249ff2f7c_17 e = .yes :=
  confirmed_iff check_e7d249ff2f7c_17 e
example : tests check_e7d249ff2f7c_17 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
