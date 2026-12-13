import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第二十八条（节选）　民族文化生态保护区的专项保护规划由县（市）文化主管部门制定，经征求相关部门意见和专家评审，报县（市）人民政府批准后组织实施。
报请批准或通过与结果记录
-/
def check_5ec0b2def8e8_28 : Rule :=
  ⟨"民族文化生态保护区的专项保护规划由县（市）文化主管部门制定，经征求相关部门意见和专家评审，", "报", "县（市）人民政府", "批准", .approval⟩
theorem rule_5ec0b2def8e8_28 (e : Evidence) :
    review check_5ec0b2def8e8_28 e = .confirmed ↔ e.scope check_5ec0b2def8e8_28.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_5ec0b2def8e8_28.send = .yes ∧ e.recipient check_5ec0b2def8e8_28.office = .yes ∧
      e.purpose check_5ec0b2def8e8_28.act = .yes ∧ outcome check_5ec0b2def8e8_28 e = .yes :=
  confirmed_iff check_5ec0b2def8e8_28 e
example : tests check_5ec0b2def8e8_28 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
