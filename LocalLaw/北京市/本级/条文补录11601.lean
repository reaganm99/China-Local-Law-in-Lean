import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第十一条（节选）　市人大常委会主任会议提出的任免案，直接提请市人大常委会会议审议。
送交审议或审核与办理记录
-/
def check_95b0e28bf0f0_11 : Rule :=
  ⟨"市人大常委会主任会议提出的任免案，直接", "提请", "市人大常委会会议", "审议", .review⟩
theorem rule_95b0e28bf0f0_11 (e : Evidence) :
    review check_95b0e28bf0f0_11 e = .confirmed ↔ e.scope check_95b0e28bf0f0_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_95b0e28bf0f0_11.send = .yes ∧ e.recipient check_95b0e28bf0f0_11.office = .yes ∧
      e.purpose check_95b0e28bf0f0_11.act = .yes ∧ outcome check_95b0e28bf0f0_11 e = .yes :=
  confirmed_iff check_95b0e28bf0f0_11 e
example : tests check_95b0e28bf0f0_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第五十七条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出表决稿，由主任会议决定提请常务委员会全体会议表决。
交付表决与表决记录
-/
def check_8d2ac0144783_57 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出表决稿，由主任会议决定", "提请", "常务委员会全体会议", "表决", .vote⟩
theorem rule_8d2ac0144783_57 (e : Evidence) :
    review check_8d2ac0144783_57 e = .confirmed ↔ e.scope check_8d2ac0144783_57.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_8d2ac0144783_57.send = .yes ∧ e.recipient check_8d2ac0144783_57.office = .yes ∧
      e.purpose check_8d2ac0144783_57.act = .yes ∧ outcome check_8d2ac0144783_57 e = .yes :=
  confirmed_iff check_8d2ac0144783_57 e
example : tests check_8d2ac0144783_57 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第二十八条（节选）　符合本宗教规定可以主持宗教活动的其他人员，应当由市宗教团体报市宗教事务部门备案。
备案报送与收件事实
-/
def check_30bb351ee42a_28 : Rule :=
  ⟨"符合本宗教规定可以主持宗教活动的其他人员，应当由市宗教团体", "报", "市宗教事务部门", "备案", .filing⟩
theorem rule_30bb351ee42a_28 (e : Evidence) :
    review check_30bb351ee42a_28 e = .confirmed ↔ e.scope check_30bb351ee42a_28.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_30bb351ee42a_28.send = .yes ∧ e.recipient check_30bb351ee42a_28.office = .yes ∧
      e.purpose check_30bb351ee42a_28.act = .yes ∧ outcome check_30bb351ee42a_28 e = .yes :=
  confirmed_iff check_30bb351ee42a_28 e
example : tests check_30bb351ee42a_28 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第九条（节选）　公园、能源、电力、旅游、院校等单位管理的湖泊，由其负责建立健全管理制度，确定管理人员，落实河湖管护责任，并报水行政主管部门备案。
备案报送与收件事实
-/
def check_67ba9cb96090_9 : Rule :=
  ⟨"公园、能源、电力、旅游、院校等单位管理的湖泊，由其负责建立健全管理制度，确定管理人员，落实河湖管护责任，并", "报", "水行政主管部门", "备案", .filing⟩
theorem rule_67ba9cb96090_9 (e : Evidence) :
    review check_67ba9cb96090_9 e = .confirmed ↔ e.scope check_67ba9cb96090_9.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_67ba9cb96090_9.send = .yes ∧ e.recipient check_67ba9cb96090_9.office = .yes ∧
      e.purpose check_67ba9cb96090_9.act = .yes ∧ outcome check_67ba9cb96090_9 e = .yes :=
  confirmed_iff check_67ba9cb96090_9 e
example : tests check_67ba9cb96090_9 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
