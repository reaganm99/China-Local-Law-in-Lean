import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第十五条（节选）　常务委员会会议第一次审议后的法规案，由法制委员会根据常务委员会组成人员的审议意见和各方面提出的意见，对法规案进行统一审议，向主任会议提出审议结果报告和法规草案修改稿，由主任会议决定提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_008ac7551bd8_15 : Rule :=
  ⟨"常务委员会会议第一次审议后的法规案，由法制委员会根据常务委员会组成人员的审议意见和各方面提出的意见，对法规案进行统一审议，向主任会议提出审议结果报告和法规草案修改稿，由主任会议决定", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_008ac7551bd8_15 (e : Evidence) :
    review check_008ac7551bd8_15 e = .confirmed ↔ e.scope check_008ac7551bd8_15.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_008ac7551bd8_15.send = .yes ∧ e.recipient check_008ac7551bd8_15.office = .yes ∧
      e.purpose check_008ac7551bd8_15.act = .yes ∧ outcome check_008ac7551bd8_15 e = .yes :=
  confirmed_iff check_008ac7551bd8_15 e
example : tests check_008ac7551bd8_15 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《银川市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128131272539d
原文节选
第四条（节选）　（二）市人民政府办公厅、外事、侨务、台湾事务工作机构对推荐的荣誉市民人选进行审核并提出审查意见，报市人民政府讨论。
送交审议或审核与办理记录
-/
def check_a1a482f196f5_4 : Rule :=
  ⟨"（二）市人民政府办公厅、外事、侨务、台湾事务工作机构对推荐的荣誉市民人选进行审核并提出审查意见，", "报", "市人民政府", "讨论", .review⟩
theorem rule_a1a482f196f5_4 (e : Evidence) :
    review check_a1a482f196f5_4 e = .confirmed ↔ e.scope check_a1a482f196f5_4.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_a1a482f196f5_4.send = .yes ∧ e.recipient check_a1a482f196f5_4.office = .yes ∧
      e.purpose check_a1a482f196f5_4.act = .yes ∧ outcome check_a1a482f196f5_4 e = .yes :=
  confirmed_iff check_a1a482f196f5_4 e
example : tests check_a1a482f196f5_4 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
