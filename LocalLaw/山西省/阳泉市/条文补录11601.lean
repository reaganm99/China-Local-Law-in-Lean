import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第五十九条（节选）　法规解释要求应当由常务委员会法制工作委员会进行审查，认为有必要解释的，应当拟订解释草案，经主任会议研究后，提请常务委员会审议。
送交审议或审核与办理记录
-/
def check_88a1a68cbcbc_59 : Rule :=
  ⟨"法规解释要求应当由常务委员会法制工作委员会进行审查，认为有必要解释的，应当拟订解释草案，经主任会议研究后，", "提请", "常务委员会", "审议", .review⟩
theorem rule_88a1a68cbcbc_59 (e : Evidence) :
    review check_88a1a68cbcbc_59 e = .confirmed ↔ e.scope check_88a1a68cbcbc_59.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_88a1a68cbcbc_59.send = .yes ∧ e.recipient check_88a1a68cbcbc_59.office = .yes ∧
      e.purpose check_88a1a68cbcbc_59.act = .yes ∧ outcome check_88a1a68cbcbc_59 e = .yes :=
  confirmed_iff check_88a1a68cbcbc_59 e
example : tests check_88a1a68cbcbc_59 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
