import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第十条（节选）　决定任免市人民政府个别副市长和市人民政府秘书长、局长、委（办）主任，由市人民政府市长提名，市人民政府提出任免案，由市人大常委会主任会议决定提请市人大常委会会议审议通过。
报请批准或通过与结果记录
-/
def check_bf5276af94bf_10 : Rule :=
  ⟨"决定任免市人民政府个别副市长和市人民政府秘书长、局长、委（办）主任，由市人民政府市长提名，市人民政府提出任免案，由市人大常委会主任会议决定", "提请", "市人大常委会会议", "审议通过", .approval⟩
theorem rule_bf5276af94bf_10 (e : Evidence) :
    review check_bf5276af94bf_10 e = .confirmed ↔ e.scope check_bf5276af94bf_10.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_bf5276af94bf_10.send = .yes ∧ e.recipient check_bf5276af94bf_10.office = .yes ∧
      e.purpose check_bf5276af94bf_10.act = .yes ∧ outcome check_bf5276af94bf_10 e = .yes :=
  confirmed_iff check_bf5276af94bf_10 e
example : tests check_bf5276af94bf_10 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第十一条（节选）　任免市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员，由市中级人民法院院长提请，由市人大常委会主任会议决定提请市人大常委会会议审议通过。
报请批准或通过与结果记录
-/
def check_bf5276af94bf_11 : Rule :=
  ⟨"任免市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员，由市中级人民法院院长提请，由市人大常委会主任会议决定", "提请", "市人大常委会会议", "审议通过", .approval⟩
theorem rule_bf5276af94bf_11 (e : Evidence) :
    review check_bf5276af94bf_11 e = .confirmed ↔ e.scope check_bf5276af94bf_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_bf5276af94bf_11.send = .yes ∧ e.recipient check_bf5276af94bf_11.office = .yes ∧
      e.purpose check_bf5276af94bf_11.act = .yes ∧ outcome check_bf5276af94bf_11 e = .yes :=
  confirmed_iff check_bf5276af94bf_11 e
example : tests check_bf5276af94bf_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第十二条（节选）　任免市人民检察院副检察长、检察委员会委员、检察员，由市人民检察院检察长提请，由市人大常委会主任会议决定提请市人大常委会会议审议通过。
报请批准或通过与结果记录
-/
def check_bf5276af94bf_12 : Rule :=
  ⟨"任免市人民检察院副检察长、检察委员会委员、检察员，由市人民检察院检察长提请，由市人大常委会主任会议决定", "提请", "市人大常委会会议", "审议通过", .approval⟩
theorem rule_bf5276af94bf_12 (e : Evidence) :
    review check_bf5276af94bf_12 e = .confirmed ↔ e.scope check_bf5276af94bf_12.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_bf5276af94bf_12.send = .yes ∧ e.recipient check_bf5276af94bf_12.office = .yes ∧
      e.purpose check_bf5276af94bf_12.act = .yes ∧ outcome check_bf5276af94bf_12 e = .yes :=
  confirmed_iff check_bf5276af94bf_12 e
example : tests check_bf5276af94bf_12 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第五十五条（节选）　地方性法规解释草案经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据市人民代表大会常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由市人民代表大会常务委员会主任会议提请市人民代表大会常务委员会全体会议表决。
交付表决与表决记录
-/
def check_44fe35306cd6_55 : Rule :=
  ⟨"地方性法规解释草案经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据市人民代表大会常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由市人民代表大会常务委员会主任会议", "提请", "市人民代表大会常务委员会全体会议", "表决", .vote⟩
theorem rule_44fe35306cd6_55 (e : Evidence) :
    review check_44fe35306cd6_55 e = .confirmed ↔ e.scope check_44fe35306cd6_55.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_44fe35306cd6_55.send = .yes ∧ e.recipient check_44fe35306cd6_55.office = .yes ∧
      e.purpose check_44fe35306cd6_55.act = .yes ∧ outcome check_44fe35306cd6_55 e = .yes :=
  confirmed_iff check_44fe35306cd6_55 e
example : tests check_44fe35306cd6_55 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

/- 《拉萨市拉鲁湿地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498
原文节选
第九条（节选）　因科学研究需要，必须进入核心区从事科学研究，观察、调查活动的，应当事先向保护区管理机构提交书面申请和活动计划，并经自治区人民政府有关自然保护区主管部门审核；报国务院有关自然保护区主管部门批准后方可进入。
报请批准或通过与结果记录
-/
def check_49b6eea29375_9 : Rule :=
  ⟨"因科学研究需要，必须进入核心区从事科学研究，观察、调查活动的，应当事先向保护区管理机构提交书面申请和活动计划，并经自治区人民政府有关自然保护区主管部门审核；", "报", "国务院有关自然保护区主管部门", "批准", .approval⟩
theorem rule_49b6eea29375_9 (e : Evidence) :
    review check_49b6eea29375_9 e = .confirmed ↔ e.scope check_49b6eea29375_9.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_49b6eea29375_9.send = .yes ∧ e.recipient check_49b6eea29375_9.office = .yes ∧
      e.purpose check_49b6eea29375_9.act = .yes ∧ outcome check_49b6eea29375_9 e = .yes :=
  confirmed_iff check_49b6eea29375_9 e
example : tests check_49b6eea29375_9 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
