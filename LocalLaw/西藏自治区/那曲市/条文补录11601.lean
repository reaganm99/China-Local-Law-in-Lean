import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第六十三条（节选）　地方性法规解释草案经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据市人民代表大会常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由主任会议提请市人民代表大会常务委员会全体会议表决。
交付表决与表决记录
-/
def check_ad4a4313dbf9_63 : Rule :=
  ⟨"地方性法规解释草案经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据市人民代表大会常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由主任会议", "提请", "市人民代表大会常务委员会全体会议", "表决", .vote⟩
theorem rule_ad4a4313dbf9_63 (e : Evidence) :
    review check_ad4a4313dbf9_63 e = .confirmed ↔ e.scope check_ad4a4313dbf9_63.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_ad4a4313dbf9_63.send = .yes ∧ e.recipient check_ad4a4313dbf9_63.office = .yes ∧
      e.purpose check_ad4a4313dbf9_63.act = .yes ∧ outcome check_ad4a4313dbf9_63 e = .yes :=
  confirmed_iff check_ad4a4313dbf9_63 e
example : tests check_ad4a4313dbf9_63 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

end LocalLaw.Supplement
