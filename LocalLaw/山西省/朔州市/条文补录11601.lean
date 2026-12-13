import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文节选
第十二条（节选）　议案审查委员会由主任委员、副主任委员一至二人和委员若干人组成，其人选由市人大常委会主任会议从代表中提名，市人大常委会会议通过后，提请代表大会预备会议通过。
报请批准或通过与结果记录
-/
def check_14f0b318237e_12 : Rule :=
  ⟨"议案审查委员会由主任委员、副主任委员一至二人和委员若干人组成，其人选由市人大常委会主任会议从代表中提名，市人大常委会会议通过后，", "提请", "代表大会预备会议", "通过", .approval⟩
theorem rule_14f0b318237e_12 (e : Evidence) :
    review check_14f0b318237e_12 e = .confirmed ↔ e.scope check_14f0b318237e_12.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_14f0b318237e_12.send = .yes ∧ e.recipient check_14f0b318237e_12.office = .yes ∧
      e.purpose check_14f0b318237e_12.act = .yes ∧ outcome check_14f0b318237e_12 e = .yes :=
  confirmed_iff check_14f0b318237e_12 e
example : tests check_14f0b318237e_12 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第六十四条（节选）　省人民代表大会常务委员会审查认为报请批准的法规需要修改的，由市人民代表大会法制委员会按照要求提出修改意见，经市人民代表大会主席团，提请市人民代表大会全体会议，或者经主任会议提请常务委员会审议决定后，重新报请批准。
提请决定与决定记录
-/
def check_c616770fb9e7_64 : Rule :=
  ⟨"省人民代表大会常务委员会审查认为报请批准的法规需要修改的，由市人民代表大会法制委员会按照要求提出修改意见，经市人民代表大会主席团，提请市人民代表大会全体会议，或者经主任会议", "提请", "常务委员会", "审议决定", .decision⟩
theorem rule_c616770fb9e7_64 (e : Evidence) :
    review check_c616770fb9e7_64 e = .confirmed ↔ e.scope check_c616770fb9e7_64.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_c616770fb9e7_64.send = .yes ∧ e.recipient check_c616770fb9e7_64.office = .yes ∧
      e.purpose check_c616770fb9e7_64.act = .yes ∧ outcome check_c616770fb9e7_64 e = .yes :=
  confirmed_iff check_c616770fb9e7_64 e
example : tests check_c616770fb9e7_64 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
