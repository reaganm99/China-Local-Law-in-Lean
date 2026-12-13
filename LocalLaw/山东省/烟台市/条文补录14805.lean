import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第二十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告；也可以授权常务委员会根据代表的意见进一步审议，提出修改方案，提请市人民代表大会下次会议审议决定。
提请决定与决定记录
-/
def check_77fa3048e858_24 : Rule :=
  ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告；也可以授权常务委员会根据代表的意见进一步审议，提出修改方案，", "提请", "市人民代表大会下次会议", "审议决定", .decision⟩
theorem rule_77fa3048e858_24 (e : Evidence) :
    review check_77fa3048e858_24 e = .confirmed ↔ e.scope check_77fa3048e858_24.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_77fa3048e858_24.send = .yes ∧ e.recipient check_77fa3048e858_24.office = .yes ∧
      e.purpose check_77fa3048e858_24.act = .yes ∧ outcome check_77fa3048e858_24 e = .yes :=
  confirmed_iff check_77fa3048e858_24 e
example : tests check_77fa3048e858_24 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
