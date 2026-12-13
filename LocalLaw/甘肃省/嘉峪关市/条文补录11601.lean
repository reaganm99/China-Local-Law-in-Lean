import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第四十七条（节选）　地方性法规解释草案由负责该法规初审的专门委员会或者常务委员会工作机构拟订，由主任会议决定提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_212ad163d4c3_47 : Rule :=
  ⟨"地方性法规解释草案由负责该法规初审的专门委员会或者常务委员会工作机构拟订，由主任会议决定", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_212ad163d4c3_47 (e : Evidence) :
    review check_212ad163d4c3_47 e = .confirmed ↔ e.scope check_212ad163d4c3_47.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_212ad163d4c3_47.send = .yes ∧ e.recipient check_212ad163d4c3_47.office = .yes ∧
      e.purpose check_212ad163d4c3_47.act = .yes ∧ outcome check_212ad163d4c3_47 e = .yes :=
  confirmed_iff check_212ad163d4c3_47 e
example : tests check_212ad163d4c3_47 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
