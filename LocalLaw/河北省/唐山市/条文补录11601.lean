import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第四十五条（节选）　报请批准的法规，省人大常委会会议审议后退回要求修改的，应当由法制委员会根据省人大常委会提出的修改意见进行审议，提出修改意见，由主任会议决定再报请省人大常委会批准。
报请批准或通过与结果记录
-/
def check_f42f8f9dbd44_45 : Rule :=
  ⟨"报请批准的法规，省人大常委会会议审议后退回要求修改的，应当由法制委员会根据省人大常委会提出的修改意见进行审议，提出修改意见，由主任会议决定再", "报请", "省人大常委会", "批准", .approval⟩
theorem rule_f42f8f9dbd44_45 (e : Evidence) :
    review check_f42f8f9dbd44_45 e = .confirmed ↔ e.scope check_f42f8f9dbd44_45.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f42f8f9dbd44_45.send = .yes ∧ e.recipient check_f42f8f9dbd44_45.office = .yes ∧
      e.purpose check_f42f8f9dbd44_45.act = .yes ∧ outcome check_f42f8f9dbd44_45 e = .yes :=
  confirmed_iff check_f42f8f9dbd44_45 e
example : tests check_f42f8f9dbd44_45 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
