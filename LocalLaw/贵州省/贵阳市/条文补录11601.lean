import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第十一条（节选）　乡规划、村寨规划由所在乡、镇人民政府组织编制，报上一级人民政府审批。
送交审议或审核与办理记录
-/
def check_134f0ac6503e_11 : Rule :=
  ⟨"乡规划、村寨规划由所在乡、镇人民政府组织编制，", "报", "上一级人民政府", "审批", .review⟩
theorem rule_134f0ac6503e_11 (e : Evidence) :
    review check_134f0ac6503e_11 e = .confirmed ↔ e.scope check_134f0ac6503e_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_134f0ac6503e_11.send = .yes ∧ e.recipient check_134f0ac6503e_11.office = .yes ∧
      e.purpose check_134f0ac6503e_11.act = .yes ∧ outcome check_134f0ac6503e_11 e = .yes :=
  confirmed_iff check_134f0ac6503e_11 e
example : tests check_134f0ac6503e_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
