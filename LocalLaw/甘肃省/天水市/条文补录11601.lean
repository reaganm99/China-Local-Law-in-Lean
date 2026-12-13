import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第五十六条（节选）　地方性法规解释草案由常务委员会法制工作机构研究拟订，由主任会议决定提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_ff11cf0aafc1_56 : Rule :=
  ⟨"地方性法规解释草案由常务委员会法制工作机构研究拟订，由主任会议决定", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_ff11cf0aafc1_56 (e : Evidence) :
    review check_ff11cf0aafc1_56 e = .confirmed ↔ e.scope check_ff11cf0aafc1_56.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_ff11cf0aafc1_56.send = .yes ∧ e.recipient check_ff11cf0aafc1_56.office = .yes ∧
      e.purpose check_ff11cf0aafc1_56.act = .yes ∧ outcome check_ff11cf0aafc1_56 e = .yes :=
  confirmed_iff check_ff11cf0aafc1_56 e
example : tests check_ff11cf0aafc1_56 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
