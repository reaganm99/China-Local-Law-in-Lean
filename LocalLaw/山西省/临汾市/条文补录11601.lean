import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第五十一条（节选）　市人民代表大会常务委员会决定接受辞职后，报市人民代表大会下次会议备案。
备案报送与收件事实
-/
def check_b6a7b4277352_51 : Rule :=
  ⟨"市人民代表大会常务委员会决定接受辞职后，", "报", "市人民代表大会下次会议", "备案", .filing⟩
theorem rule_b6a7b4277352_51 (e : Evidence) :
    review check_b6a7b4277352_51 e = .confirmed ↔ e.scope check_b6a7b4277352_51.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_b6a7b4277352_51.send = .yes ∧ e.recipient check_b6a7b4277352_51.office = .yes ∧
      e.purpose check_b6a7b4277352_51.act = .yes ∧ outcome check_b6a7b4277352_51 e = .yes :=
  confirmed_iff check_b6a7b4277352_51 e
example : tests check_b6a7b4277352_51 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第六十四条（节选）　报请批准的法规，省人民代表大会常务委员会会议审议后决定退还修改的，法制委员会应当根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出审议结果的报告和草案修改稿，经主任会议决定，由市人民代表大会或者常务委员会审议通过后，再报请省人民代表大会常务委员会批准。
报请批准或通过与结果记录
-/
def check_832ca0ef4d41_64 : Rule :=
  ⟨"报请批准的法规，省人民代表大会常务委员会会议审议后决定退还修改的，法制委员会应当根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出审议结果的报告和草案修改稿，经主任会议决定，由市人民代表大会或者常务委员会审议通过后，再", "报请", "省人民代表大会常务委员会", "批准", .approval⟩
theorem rule_832ca0ef4d41_64 (e : Evidence) :
    review check_832ca0ef4d41_64 e = .confirmed ↔ e.scope check_832ca0ef4d41_64.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_832ca0ef4d41_64.send = .yes ∧ e.recipient check_832ca0ef4d41_64.office = .yes ∧
      e.purpose check_832ca0ef4d41_64.act = .yes ∧ outcome check_832ca0ef4d41_64 e = .yes :=
  confirmed_iff check_832ca0ef4d41_64 e
example : tests check_832ca0ef4d41_64 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第七十一条（节选）　常务委员会法制工作委员会应当对依照本条例第七十条规定提出的立法解释要求进行审查，认为有必要解释的，应当拟订解释草案，由主任会议提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_832ca0ef4d41_71 : Rule :=
  ⟨"常务委员会法制工作委员会应当对依照本条例第七十条规定提出的立法解释要求进行审查，认为有必要解释的，应当拟订解释草案，由主任会议", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_832ca0ef4d41_71 (e : Evidence) :
    review check_832ca0ef4d41_71 e = .confirmed ↔ e.scope check_832ca0ef4d41_71.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_832ca0ef4d41_71.send = .yes ∧ e.recipient check_832ca0ef4d41_71.office = .yes ∧
      e.purpose check_832ca0ef4d41_71.act = .yes ∧ outcome check_832ca0ef4d41_71 e = .yes :=
  confirmed_iff check_832ca0ef4d41_71 e
example : tests check_832ca0ef4d41_71 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
