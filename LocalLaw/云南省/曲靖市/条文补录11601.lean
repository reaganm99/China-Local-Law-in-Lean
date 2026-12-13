import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第六十四条（节选）　地方性法规解释草案经市人大常委会会议审议，由法制委员会根据市人大常委会会议的审议意见进行审议、修改，提出法规解释草案表决稿，由主任会议提请市人大常委会会议表决通过。
报请批准或通过与结果记录
-/
def check_79d7e9ae22cb_64 : Rule :=
  ⟨"地方性法规解释草案经市人大常委会会议审议，由法制委员会根据市人大常委会会议的审议意见进行审议、修改，提出法规解释草案表决稿，由主任会议", "提请", "市人大常委会会议", "表决通过", .approval⟩
theorem rule_79d7e9ae22cb_64 (e : Evidence) :
    review check_79d7e9ae22cb_64 e = .confirmed ↔ e.scope check_79d7e9ae22cb_64.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_79d7e9ae22cb_64.send = .yes ∧ e.recipient check_79d7e9ae22cb_64.office = .yes ∧
      e.purpose check_79d7e9ae22cb_64.act = .yes ∧ outcome check_79d7e9ae22cb_64 e = .yes :=
  confirmed_iff check_79d7e9ae22cb_64 e
example : tests check_79d7e9ae22cb_64 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
