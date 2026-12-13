import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第六十条（节选）　法制工作委员会应当对依照本条例第五十九条规定提出的法规解释要求进行审查，认为有必要解释的，应当拟订解释草案，由主任会议提请市人民代表大会常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_f3155e3327e6_60 : Rule :=
  ⟨"法制工作委员会应当对依照本条例第五十九条规定提出的法规解释要求进行审查，认为有必要解释的，应当拟订解释草案，由主任会议", "提请", "市人民代表大会常务委员会会议", "审议", .review⟩
theorem rule_f3155e3327e6_60 (e : Evidence) :
    review check_f3155e3327e6_60 e = .confirmed ↔ e.scope check_f3155e3327e6_60.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f3155e3327e6_60.send = .yes ∧ e.recipient check_f3155e3327e6_60.office = .yes ∧
      e.purpose check_f3155e3327e6_60.act = .yes ∧ outcome check_f3155e3327e6_60 e = .yes :=
  confirmed_iff check_f3155e3327e6_60 e
example : tests check_f3155e3327e6_60 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
