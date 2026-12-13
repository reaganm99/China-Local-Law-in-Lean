import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第二十三条（节选）　法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议的意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决。
交付表决与表决记录
-/
def check_f8464127ec6a_23 : Rule :=
  ⟨"法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议的意见进行修改，提出法规草案表决稿，由主席团", "提请", "大会全体会议", "表决", .vote⟩
theorem rule_f8464127ec6a_23 (e : Evidence) :
    review check_f8464127ec6a_23 e = .confirmed ↔ e.scope check_f8464127ec6a_23.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f8464127ec6a_23.send = .yes ∧ e.recipient check_f8464127ec6a_23.office = .yes ∧
      e.purpose check_f8464127ec6a_23.act = .yes ∧ outcome check_f8464127ec6a_23 e = .yes :=
  confirmed_iff check_f8464127ec6a_23 e
example : tests check_f8464127ec6a_23 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

end LocalLaw.Supplement
