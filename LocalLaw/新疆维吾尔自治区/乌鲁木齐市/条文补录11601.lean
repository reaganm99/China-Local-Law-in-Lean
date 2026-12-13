import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第四十七条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由主任会议决定交付全体会议表决。
交付表决与表决记录
-/
def check_4fb05441b184_47 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由主任会议决定", "交付", "全体会议", "表决", .vote⟩
theorem rule_4fb05441b184_47 (e : Evidence) :
    review check_4fb05441b184_47 e = .confirmed ↔ e.scope check_4fb05441b184_47.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_4fb05441b184_47.send = .yes ∧ e.recipient check_4fb05441b184_47.office = .yes ∧
      e.purpose check_4fb05441b184_47.act = .yes ∧ outcome check_4fb05441b184_47 e = .yes :=
  confirmed_iff check_4fb05441b184_47 e
example : tests check_4fb05441b184_47 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

end LocalLaw.Supplement
