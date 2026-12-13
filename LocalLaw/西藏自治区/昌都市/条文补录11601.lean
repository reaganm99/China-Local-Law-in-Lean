import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第十六条（节选）　分散式饮用水水源保护范围的划定，由饮用水源所在地的乡（镇）人民政府、街道办事处征求相关村（居）民委员会、村民小组意见后，依照国家相关技术规范提出划定方案，经县（区）人民政府水行政主管部门审定后，报县（区）人民政府批准。
报请批准或通过与结果记录
-/
def check_a12d7e6b2700_16 : Rule :=
  ⟨"分散式饮用水水源保护范围的划定，由饮用水源所在地的乡（镇）人民政府、街道办事处征求相关村（居）民委员会、村民小组意见后，依照国家相关技术规范提出划定方案，经县（区）人民政府水行政主管部门审定后，", "报", "县（区）人民政府", "批准", .approval⟩
theorem rule_a12d7e6b2700_16 (e : Evidence) :
    review check_a12d7e6b2700_16 e = .confirmed ↔ e.scope check_a12d7e6b2700_16.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_a12d7e6b2700_16.send = .yes ∧ e.recipient check_a12d7e6b2700_16.office = .yes ∧
      e.purpose check_a12d7e6b2700_16.act = .yes ∧ outcome check_a12d7e6b2700_16 e = .yes :=
  confirmed_iff check_a12d7e6b2700_16 e
example : tests check_a12d7e6b2700_16 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
