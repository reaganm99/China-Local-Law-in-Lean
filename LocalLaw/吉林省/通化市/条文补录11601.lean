import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第十二条（节选）　拟订市人民代表大会会议召开的日期、会议议程草案和日程草案，提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_9b4706e3e2e7_12 : Rule :=
  ⟨"拟订市人民代表大会会议召开的日期、会议议程草案和日程草案，", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_9b4706e3e2e7_12 (e : Evidence) :
    review check_9b4706e3e2e7_12 e = .confirmed ↔ e.scope check_9b4706e3e2e7_12.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9b4706e3e2e7_12.send = .yes ∧ e.recipient check_9b4706e3e2e7_12.office = .yes ∧
      e.purpose check_9b4706e3e2e7_12.act = .yes ∧ outcome check_9b4706e3e2e7_12 e = .yes :=
  confirmed_iff check_9b4706e3e2e7_12 e
example : tests check_9b4706e3e2e7_12 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第十三条（节选）　拟订市人民代表大会会议主席团和秘书长名单草案，提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_9b4706e3e2e7_13 : Rule :=
  ⟨"拟订市人民代表大会会议主席团和秘书长名单草案，", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_9b4706e3e2e7_13 (e : Evidence) :
    review check_9b4706e3e2e7_13 e = .confirmed ↔ e.scope check_9b4706e3e2e7_13.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9b4706e3e2e7_13.send = .yes ∧ e.recipient check_9b4706e3e2e7_13.office = .yes ∧
      e.purpose check_9b4706e3e2e7_13.act = .yes ∧ outcome check_9b4706e3e2e7_13 e = .yes :=
  confirmed_iff check_9b4706e3e2e7_13 e
example : tests check_9b4706e3e2e7_13 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第十四条（节选）　提出常务委员会向市人民代表大会所作的工作报告草案，提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_9b4706e3e2e7_14 : Rule :=
  ⟨"提出常务委员会向市人民代表大会所作的工作报告草案，", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_9b4706e3e2e7_14 (e : Evidence) :
    review check_9b4706e3e2e7_14 e = .confirmed ↔ e.scope check_9b4706e3e2e7_14.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9b4706e3e2e7_14.send = .yes ∧ e.recipient check_9b4706e3e2e7_14.office = .yes ∧
      e.purpose check_9b4706e3e2e7_14.act = .yes ∧ outcome check_9b4706e3e2e7_14 e = .yes :=
  confirmed_iff check_9b4706e3e2e7_14 e
example : tests check_9b4706e3e2e7_14 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第十六条（节选）　拟订常务委员会会议议程草案，提请常务委员会全体会议决定。
提请决定与决定记录
-/
def check_9b4706e3e2e7_16 : Rule :=
  ⟨"拟订常务委员会会议议程草案，", "提请", "常务委员会全体会议", "决定", .decision⟩
theorem rule_9b4706e3e2e7_16 (e : Evidence) :
    review check_9b4706e3e2e7_16 e = .confirmed ↔ e.scope check_9b4706e3e2e7_16.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9b4706e3e2e7_16.send = .yes ∧ e.recipient check_9b4706e3e2e7_16.office = .yes ∧
      e.purpose check_9b4706e3e2e7_16.act = .yes ∧ outcome check_9b4706e3e2e7_16 e = .yes :=
  confirmed_iff check_9b4706e3e2e7_16 e
example : tests check_9b4706e3e2e7_16 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第十八条（节选）　必要时，提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_9b4706e3e2e7_18 : Rule :=
  ⟨"必要时，", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_9b4706e3e2e7_18 (e : Evidence) :
    review check_9b4706e3e2e7_18 e = .confirmed ↔ e.scope check_9b4706e3e2e7_18.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9b4706e3e2e7_18.send = .yes ∧ e.recipient check_9b4706e3e2e7_18.office = .yes ∧
      e.purpose check_9b4706e3e2e7_18.act = .yes ∧ outcome check_9b4706e3e2e7_18 e = .yes :=
  confirmed_iff check_9b4706e3e2e7_18 e
example : tests check_9b4706e3e2e7_18 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第十九条（节选）　听取市人民代表大会有关专门委员会提出的关于县（市、区）人民代表大会及其常务委员会不适当的决议和市人民政府不适当的决定、命令的审查意见，决定提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_9b4706e3e2e7_19 : Rule :=
  ⟨"听取市人民代表大会有关专门委员会提出的关于县（市、区）人民代表大会及其常务委员会不适当的决议和市人民政府不适当的决定、命令的审查意见，决定", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_9b4706e3e2e7_19 (e : Evidence) :
    review check_9b4706e3e2e7_19 e = .confirmed ↔ e.scope check_9b4706e3e2e7_19.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9b4706e3e2e7_19.send = .yes ∧ e.recipient check_9b4706e3e2e7_19.office = .yes ∧
      e.purpose check_9b4706e3e2e7_19.act = .yes ∧ outcome check_9b4706e3e2e7_19 e = .yes :=
  confirmed_iff check_9b4706e3e2e7_19 e
example : tests check_9b4706e3e2e7_19 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第二十四条（节选）　需要临时调整的会议议程，提请常务委员会全体会议决定。
提请决定与决定记录
-/
def check_9b4706e3e2e7_24 : Rule :=
  ⟨"需要临时调整的会议议程，", "提请", "常务委员会全体会议", "决定", .decision⟩
theorem rule_9b4706e3e2e7_24 (e : Evidence) :
    review check_9b4706e3e2e7_24 e = .confirmed ↔ e.scope check_9b4706e3e2e7_24.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9b4706e3e2e7_24.send = .yes ∧ e.recipient check_9b4706e3e2e7_24.office = .yes ∧
      e.purpose check_9b4706e3e2e7_24.act = .yes ∧ outcome check_9b4706e3e2e7_24 e = .yes :=
  confirmed_iff check_9b4706e3e2e7_24 e
example : tests check_9b4706e3e2e7_24 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
