import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第四十七条（节选）　市人民代表大会常务委员会法制工作机构应当对法规的解释要求进行审查，认为有必要作出解释的，应当会同有关专门委员会或者常务委员会有关工作机构研究拟订法规解释草案，由主任会议决定提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_c51bdda93d44_47 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构应当对法规的解释要求进行审查，认为有必要作出解释的，应当会同有关专门委员会或者常务委员会有关工作机构研究拟订法规解释草案，由主任会议决定", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_c51bdda93d44_47 (e : Evidence) :
    review check_c51bdda93d44_47 e = .confirmed ↔ e.scope check_c51bdda93d44_47.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_c51bdda93d44_47.send = .yes ∧ e.recipient check_c51bdda93d44_47.office = .yes ∧
      e.purpose check_c51bdda93d44_47.act = .yes ∧ outcome check_c51bdda93d44_47 e = .yes :=
  confirmed_iff check_c51bdda93d44_47 e
example : tests check_c51bdda93d44_47 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
