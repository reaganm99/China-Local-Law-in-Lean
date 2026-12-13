import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第二十九条（节选）　市人民代表大会对各项报告，经过审议，按照多数代表的意见，形成大会决议草案，交代表团讨论修改，经主席团通过后，提交大会全体会议表决。
交付表决与表决记录
-/
def check_f5f90def05f0_29 : Rule :=
  ⟨"市人民代表大会对各项报告，经过审议，按照多数代表的意见，形成大会决议草案，交代表团讨论修改，经主席团通过后，", "提交", "大会全体会议", "表决", .vote⟩
theorem rule_f5f90def05f0_29 (e : Evidence) :
    review check_f5f90def05f0_29 e = .confirmed ↔ e.scope check_f5f90def05f0_29.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f5f90def05f0_29.send = .yes ∧ e.recipient check_f5f90def05f0_29.office = .yes ∧
      e.purpose check_f5f90def05f0_29.act = .yes ∧ outcome check_f5f90def05f0_29 e = .yes :=
  confirmed_iff check_f5f90def05f0_29 e
example : tests check_f5f90def05f0_29 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第十四条（节选）　从事学历教育的民办学校应当在取得办学许可证后3个月内成立教职工代表大会，涉及教职工利益的重要事项应当提请教职工代表大会审议。
送交审议或审核与办理记录
-/
def check_a3f4c0a03ef0_14 : Rule :=
  ⟨"从事学历教育的民办学校应当在取得办学许可证后3个月内成立教职工代表大会，涉及教职工利益的重要事项应当", "提请", "教职工代表大会", "审议", .review⟩
theorem rule_a3f4c0a03ef0_14 (e : Evidence) :
    review check_a3f4c0a03ef0_14 e = .confirmed ↔ e.scope check_a3f4c0a03ef0_14.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_a3f4c0a03ef0_14.send = .yes ∧ e.recipient check_a3f4c0a03ef0_14.office = .yes ∧
      e.purpose check_a3f4c0a03ef0_14.act = .yes ∧ outcome check_a3f4c0a03ef0_14 e = .yes :=
  confirmed_iff check_a3f4c0a03ef0_14 e
example : tests check_a3f4c0a03ef0_14 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
