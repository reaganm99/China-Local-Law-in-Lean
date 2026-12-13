import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第二十二条（节选）　城乡规划主管部门可以依据国家、省有关技术标准、规范，结合实际，制定城乡规划管理实施技术规定，报本级人民政府批准，向社会公布后实施。
报请批准或通过与结果记录
-/
def check_9565b474d907_22 : Rule :=
  ⟨"城乡规划主管部门可以依据国家、省有关技术标准、规范，结合实际，制定城乡规划管理实施技术规定，", "报", "本级人民政府", "批准", .approval⟩
theorem rule_9565b474d907_22 (e : Evidence) :
    review check_9565b474d907_22 e = .confirmed ↔ e.scope check_9565b474d907_22.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9565b474d907_22.send = .yes ∧ e.recipient check_9565b474d907_22.office = .yes ∧
      e.purpose check_9565b474d907_22.act = .yes ∧ outcome check_9565b474d907_22 e = .yes :=
  confirmed_iff check_9565b474d907_22 e
example : tests check_9565b474d907_22 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
