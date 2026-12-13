import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第四十九条（节选）　市人民代表大会常务委员会组成人员，市人民代表大会各专门委员会成员，市长、副市长，市中级人民法院院长，市人民检察院检察长向市人民代表大会提出辞职的，由主席团将其辞职请求交各代表团审议后，提请大会会议决定。
提请决定与决定记录
-/
def check_04048ecbfdd0_49 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员，市人民代表大会各专门委员会成员，市长、副市长，市中级人民法院院长，市人民检察院检察长向市人民代表大会提出辞职的，由主席团将其辞职请求交各代表团审议后，", "提请", "大会会议", "决定", .decision⟩
theorem rule_04048ecbfdd0_49 (e : Evidence) :
    review check_04048ecbfdd0_49 e = .confirmed ↔ e.scope check_04048ecbfdd0_49.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_04048ecbfdd0_49.send = .yes ∧ e.recipient check_04048ecbfdd0_49.office = .yes ∧
      e.purpose check_04048ecbfdd0_49.act = .yes ∧ outcome check_04048ecbfdd0_49 e = .yes :=
  confirmed_iff check_04048ecbfdd0_49 e
example : tests check_04048ecbfdd0_49 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第二十七条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见作进一步审议，作出决定，并且将决定情况向市人民代表大会下次会议报告；也可以授权常务委员会根据代表的意见作进一步审议，提出修改方案，提请市人民代表大会下次会议审议决定。
提请决定与决定记录
-/
def check_3147a4f1ca12_27 : Rule :=
  ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见作进一步审议，作出决定，并且将决定情况向市人民代表大会下次会议报告；也可以授权常务委员会根据代表的意见作进一步审议，提出修改方案，", "提请", "市人民代表大会下次会议", "审议决定", .decision⟩
theorem rule_3147a4f1ca12_27 (e : Evidence) :
    review check_3147a4f1ca12_27 e = .confirmed ↔ e.scope check_3147a4f1ca12_27.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_3147a4f1ca12_27.send = .yes ∧ e.recipient check_3147a4f1ca12_27.office = .yes ∧
      e.purpose check_3147a4f1ca12_27.act = .yes ∧ outcome check_3147a4f1ca12_27 e = .yes :=
  confirmed_iff check_3147a4f1ca12_27 e
example : tests check_3147a4f1ca12_27 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第二十八条（节选）　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决。
交付表决与表决记录
-/
def check_3147a4f1ca12_28 : Rule :=
  ⟨"法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团", "提请", "大会全体会议", "表决", .vote⟩
theorem rule_3147a4f1ca12_28 (e : Evidence) :
    review check_3147a4f1ca12_28 e = .confirmed ↔ e.scope check_3147a4f1ca12_28.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_3147a4f1ca12_28.send = .yes ∧ e.recipient check_3147a4f1ca12_28.office = .yes ∧
      e.purpose check_3147a4f1ca12_28.act = .yes ∧ outcome check_3147a4f1ca12_28 e = .yes :=
  confirmed_iff check_3147a4f1ca12_28 e
example : tests check_3147a4f1ca12_28 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第七条（节选）　市、县（区）水行政主管部门应当会同有关部门根据市水土保持规划编制城市水土保持规划，经同级人民政府批准，并报上一级水行政主管部门备案。
备案报送与收件事实
-/
def check_57e9a59c4355_7 : Rule :=
  ⟨"市、县（区）水行政主管部门应当会同有关部门根据市水土保持规划编制城市水土保持规划，经同级人民政府批准，并", "报", "上一级水行政主管部门", "备案", .filing⟩
theorem rule_57e9a59c4355_7 (e : Evidence) :
    review check_57e9a59c4355_7 e = .confirmed ↔ e.scope check_57e9a59c4355_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_57e9a59c4355_7.send = .yes ∧ e.recipient check_57e9a59c4355_7.office = .yes ∧
      e.purpose check_57e9a59c4355_7.act = .yes ∧ outcome check_57e9a59c4355_7 e = .yes :=
  confirmed_iff check_57e9a59c4355_7 e
example : tests check_57e9a59c4355_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
