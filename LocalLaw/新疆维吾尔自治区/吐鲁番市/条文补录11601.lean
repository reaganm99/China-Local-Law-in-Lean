import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第三十九条（节选）　市人民代表大会会议选举常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，市出席自治区人民代表大会代表，通过专门委员会组成人员，每次会议选举的具体办法由主席团提出草案，交各代表团审议后，提请大会全体会议通过。
报请批准或通过与结果记录
-/
def check_e0cec71978f7_39 : Rule :=
  ⟨"市人民代表大会会议选举常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，市出席自治区人民代表大会代表，通过专门委员会组成人员，每次会议选举的具体办法由主席团提出草案，交各代表团审议后，", "提请", "大会全体会议", "通过", .approval⟩
theorem rule_e0cec71978f7_39 (e : Evidence) :
    review check_e0cec71978f7_39 e = .confirmed ↔ e.scope check_e0cec71978f7_39.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_e0cec71978f7_39.send = .yes ∧ e.recipient check_e0cec71978f7_39.office = .yes ∧
      e.purpose check_e0cec71978f7_39.act = .yes ∧ outcome check_e0cec71978f7_39 e = .yes :=
  confirmed_iff check_e0cec71978f7_39 e
example : tests check_e0cec71978f7_39 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第四十六条（节选）　地方性法规草案修改稿经常务委员会会议审议，主任会议决定交付表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议决定提请常务委员会全体会议表决。
交付表决与表决记录
-/
def check_6a70113aa015_46 : Rule :=
  ⟨"地方性法规草案修改稿经常务委员会会议审议，主任会议决定交付表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议决定", "提请", "常务委员会全体会议", "表决", .vote⟩
theorem rule_6a70113aa015_46 (e : Evidence) :
    review check_6a70113aa015_46 e = .confirmed ↔ e.scope check_6a70113aa015_46.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_6a70113aa015_46.send = .yes ∧ e.recipient check_6a70113aa015_46.office = .yes ∧
      e.purpose check_6a70113aa015_46.act = .yes ∧ outcome check_6a70113aa015_46 e = .yes :=
  confirmed_iff check_6a70113aa015_46 e
example : tests check_6a70113aa015_46 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

end LocalLaw.Supplement
