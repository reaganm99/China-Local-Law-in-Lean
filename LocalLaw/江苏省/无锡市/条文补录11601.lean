import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第十四条（节选）　（二）人大常委会主任会议听取司法机关对案件办理情况的专题汇报；组织调查小组调查；向司法机关提出建议和意见；责成司法机关限期办理并报告结果；必要时，提请人大常委会会议审议。
送交审议或审核与办理记录
-/
def check_1a3fe46da0c2_14 : Rule :=
  ⟨"（二）人大常委会主任会议听取司法机关对案件办理情况的专题汇报；组织调查小组调查；向司法机关提出建议和意见；责成司法机关限期办理并报告结果；必要时，", "提请", "人大常委会会议", "审议", .review⟩
theorem rule_1a3fe46da0c2_14 (e : Evidence) :
    review check_1a3fe46da0c2_14 e = .confirmed ↔ e.scope check_1a3fe46da0c2_14.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_1a3fe46da0c2_14.send = .yes ∧ e.recipient check_1a3fe46da0c2_14.office = .yes ∧
      e.purpose check_1a3fe46da0c2_14.act = .yes ∧ outcome check_1a3fe46da0c2_14 e = .yes :=
  confirmed_iff check_1a3fe46da0c2_14 e
example : tests check_1a3fe46da0c2_14 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
