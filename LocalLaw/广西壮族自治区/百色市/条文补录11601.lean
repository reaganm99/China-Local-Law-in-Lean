import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第六十三条（节选）　对地方性法规解释要求，需要进行解释的，由常务委员会法制工作机构会同有关的专门委员会研究拟订地方性法规解释草案，由主任会议决定提请常务委员会审议。
送交审议或审核与办理记录
-/
def check_a34a827487c2_63 : Rule :=
  ⟨"对地方性法规解释要求，需要进行解释的，由常务委员会法制工作机构会同有关的专门委员会研究拟订地方性法规解释草案，由主任会议决定", "提请", "常务委员会", "审议", .review⟩
theorem rule_a34a827487c2_63 (e : Evidence) :
    review check_a34a827487c2_63 e = .confirmed ↔ e.scope check_a34a827487c2_63.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_a34a827487c2_63.send = .yes ∧ e.recipient check_a34a827487c2_63.office = .yes ∧
      e.purpose check_a34a827487c2_63.act = .yes ∧ outcome check_a34a827487c2_63 e = .yes :=
  confirmed_iff check_a34a827487c2_63 e
example : tests check_a34a827487c2_63 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
