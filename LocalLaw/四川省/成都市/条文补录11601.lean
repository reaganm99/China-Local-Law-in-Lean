import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第十六条（节选）　市人大常委会主任会议提出的任免案，直接提请市人大常委会会议审议。
送交审议或审核与办理记录
-/
def check_fd803b1c39d5_16 : Rule :=
  ⟨"市人大常委会主任会议提出的任免案，直接", "提请", "市人大常委会会议", "审议", .review⟩
theorem rule_fd803b1c39d5_16 (e : Evidence) :
    review check_fd803b1c39d5_16 e = .confirmed ↔ e.scope check_fd803b1c39d5_16.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_fd803b1c39d5_16.send = .yes ∧ e.recipient check_fd803b1c39d5_16.office = .yes ∧
      e.purpose check_fd803b1c39d5_16.act = .yes ∧ outcome check_fd803b1c39d5_16 e = .yes :=
  confirmed_iff check_fd803b1c39d5_16 e
example : tests check_fd803b1c39d5_16 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第五十三条（节选）　因地质条件或者其他特殊情况，需要调整城市轨道交通控制保护区和特别保护区范围的，应当经市规划和自然资源主管部门审核后，报市人民政府批准。
报请批准或通过与结果记录
-/
def check_41d7b33bcc53_53 : Rule :=
  ⟨"因地质条件或者其他特殊情况，需要调整城市轨道交通控制保护区和特别保护区范围的，应当经市规划和自然资源主管部门审核后，", "报", "市人民政府", "批准", .approval⟩
theorem rule_41d7b33bcc53_53 (e : Evidence) :
    review check_41d7b33bcc53_53 e = .confirmed ↔ e.scope check_41d7b33bcc53_53.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_41d7b33bcc53_53.send = .yes ∧ e.recipient check_41d7b33bcc53_53.office = .yes ∧
      e.purpose check_41d7b33bcc53_53.act = .yes ∧ outcome check_41d7b33bcc53_53 e = .yes :=
  confirmed_iff check_41d7b33bcc53_53 e
example : tests check_41d7b33bcc53_53 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
