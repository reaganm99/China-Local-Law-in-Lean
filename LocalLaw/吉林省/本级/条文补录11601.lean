import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第十四条（节选）　拟订省人民代表大会会议召开的日期、会议议程草案和日程草案，提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_896b435b3e96_14 : Rule :=
  ⟨"拟订省人民代表大会会议召开的日期、会议议程草案和日程草案，", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_896b435b3e96_14 (e : Evidence) :
    review check_896b435b3e96_14 e = .confirmed ↔ e.scope check_896b435b3e96_14.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_896b435b3e96_14.send = .yes ∧ e.recipient check_896b435b3e96_14.office = .yes ∧
      e.purpose check_896b435b3e96_14.act = .yes ∧ outcome check_896b435b3e96_14 e = .yes :=
  confirmed_iff check_896b435b3e96_14 e
example : tests check_896b435b3e96_14 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第十五条（节选）　拟订省人民代表大会会议主席团和秘书长名单草案，提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_896b435b3e96_15 : Rule :=
  ⟨"拟订省人民代表大会会议主席团和秘书长名单草案，", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_896b435b3e96_15 (e : Evidence) :
    review check_896b435b3e96_15 e = .confirmed ↔ e.scope check_896b435b3e96_15.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_896b435b3e96_15.send = .yes ∧ e.recipient check_896b435b3e96_15.office = .yes ∧
      e.purpose check_896b435b3e96_15.act = .yes ∧ outcome check_896b435b3e96_15 e = .yes :=
  confirmed_iff check_896b435b3e96_15 e
example : tests check_896b435b3e96_15 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第十六条（节选）　提出常务委员会向省人民代表大会所作的工作报告草案，提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_896b435b3e96_16 : Rule :=
  ⟨"提出常务委员会向省人民代表大会所作的工作报告草案，", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_896b435b3e96_16 (e : Evidence) :
    review check_896b435b3e96_16 e = .confirmed ↔ e.scope check_896b435b3e96_16.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_896b435b3e96_16.send = .yes ∧ e.recipient check_896b435b3e96_16.office = .yes ∧
      e.purpose check_896b435b3e96_16.act = .yes ∧ outcome check_896b435b3e96_16 e = .yes :=
  confirmed_iff check_896b435b3e96_16 e
example : tests check_896b435b3e96_16 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第十八条（节选）　拟订常务委员会会议议程草案，提请常务委员会全体会议决定。
提请决定与决定记录
-/
def check_896b435b3e96_18 : Rule :=
  ⟨"拟订常务委员会会议议程草案，", "提请", "常务委员会全体会议", "决定", .decision⟩
theorem rule_896b435b3e96_18 (e : Evidence) :
    review check_896b435b3e96_18 e = .confirmed ↔ e.scope check_896b435b3e96_18.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_896b435b3e96_18.send = .yes ∧ e.recipient check_896b435b3e96_18.office = .yes ∧
      e.purpose check_896b435b3e96_18.act = .yes ∧ outcome check_896b435b3e96_18 e = .yes :=
  confirmed_iff check_896b435b3e96_18 e
example : tests check_896b435b3e96_18 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第二十条（节选）　必要时，提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_896b435b3e96_20 : Rule :=
  ⟨"必要时，", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_896b435b3e96_20 (e : Evidence) :
    review check_896b435b3e96_20 e = .confirmed ↔ e.scope check_896b435b3e96_20.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_896b435b3e96_20.send = .yes ∧ e.recipient check_896b435b3e96_20.office = .yes ∧
      e.purpose check_896b435b3e96_20.act = .yes ∧ outcome check_896b435b3e96_20 e = .yes :=
  confirmed_iff check_896b435b3e96_20 e
example : tests check_896b435b3e96_20 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第二十一条（节选）　听取省人民代表大会有关专门委员会、常务委员会法制工作委员会提出的关于下一级人民代表大会及其常务委员会不适当的决议和省人民政府不适当的决定、命令的审查意见，决定提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_896b435b3e96_21 : Rule :=
  ⟨"听取省人民代表大会有关专门委员会、常务委员会法制工作委员会提出的关于下一级人民代表大会及其常务委员会不适当的决议和省人民政府不适当的决定、命令的审查意见，决定", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_896b435b3e96_21 (e : Evidence) :
    review check_896b435b3e96_21 e = .confirmed ↔ e.scope check_896b435b3e96_21.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_896b435b3e96_21.send = .yes ∧ e.recipient check_896b435b3e96_21.office = .yes ∧
      e.purpose check_896b435b3e96_21.act = .yes ∧ outcome check_896b435b3e96_21 e = .yes :=
  confirmed_iff check_896b435b3e96_21 e
example : tests check_896b435b3e96_21 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第二十三条（节选）　可以在常务委员会组成人员中提出常务委员会代表资格审查委员会主任委员、副主任委员和委员人选名单草案，提请常务委员会会议通过。
报请批准或通过与结果记录
-/
def check_896b435b3e96_23 : Rule :=
  ⟨"可以在常务委员会组成人员中提出常务委员会代表资格审查委员会主任委员、副主任委员和委员人选名单草案，", "提请", "常务委员会会议", "通过", .approval⟩
theorem rule_896b435b3e96_23 (e : Evidence) :
    review check_896b435b3e96_23 e = .confirmed ↔ e.scope check_896b435b3e96_23.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_896b435b3e96_23.send = .yes ∧ e.recipient check_896b435b3e96_23.office = .yes ∧
      e.purpose check_896b435b3e96_23.act = .yes ∧ outcome check_896b435b3e96_23 e = .yes :=
  confirmed_iff check_896b435b3e96_23 e
example : tests check_896b435b3e96_23 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第二十五条（节选）　对需要临时调整的会议议程，提请常务委员会全体会议决定。
提请决定与决定记录
-/
def check_896b435b3e96_25 : Rule :=
  ⟨"对需要临时调整的会议议程，", "提请", "常务委员会全体会议", "决定", .decision⟩
theorem rule_896b435b3e96_25 (e : Evidence) :
    review check_896b435b3e96_25 e = .confirmed ↔ e.scope check_896b435b3e96_25.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_896b435b3e96_25.send = .yes ∧ e.recipient check_896b435b3e96_25.office = .yes ∧
      e.purpose check_896b435b3e96_25.act = .yes ∧ outcome check_896b435b3e96_25 e = .yes :=
  confirmed_iff check_896b435b3e96_25 e
example : tests check_896b435b3e96_25 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第二十四条（节选）　省人民代表大会选举产生和表决通过的国家机关工作人员，在省人民代表大会闭会期间，本人向省人大常委会提出辞职请求的，省人大常委会决定接受辞职后，报省人民代表大会备案。
备案报送与收件事实
-/
def check_9dd387639822_24 : Rule :=
  ⟨"省人民代表大会选举产生和表决通过的国家机关工作人员，在省人民代表大会闭会期间，本人向省人大常委会提出辞职请求的，省人大常委会决定接受辞职后，", "报", "省人民代表大会", "备案", .filing⟩
theorem rule_9dd387639822_24 (e : Evidence) :
    review check_9dd387639822_24 e = .confirmed ↔ e.scope check_9dd387639822_24.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9dd387639822_24.send = .yes ∧ e.recipient check_9dd387639822_24.office = .yes ∧
      e.purpose check_9dd387639822_24.act = .yes ∧ outcome check_9dd387639822_24 e = .yes :=
  confirmed_iff check_9dd387639822_24 e
example : tests check_9dd387639822_24 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第十四条（节选）　省人大民族侨务外事委员会根据主任会议意见，代省人大常委会起草批准决定草案，交付省人大常委会会议审议，并就审议修改情况进行反馈。
送交审议或审核与办理记录
-/
def check_43fe1e81f13c_14 : Rule :=
  ⟨"省人大民族侨务外事委员会根据主任会议意见，代省人大常委会起草批准决定草案，", "交付", "省人大常委会会议", "审议", .review⟩
theorem rule_43fe1e81f13c_14 (e : Evidence) :
    review check_43fe1e81f13c_14 e = .confirmed ↔ e.scope check_43fe1e81f13c_14.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_43fe1e81f13c_14.send = .yes ∧ e.recipient check_43fe1e81f13c_14.office = .yes ∧
      e.purpose check_43fe1e81f13c_14.act = .yes ∧ outcome check_43fe1e81f13c_14 e = .yes :=
  confirmed_iff check_43fe1e81f13c_14 e
example : tests check_43fe1e81f13c_14 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第二十八条（节选）　文物拍卖企业拍卖文物应当在文物拍卖公告发布三十日前，将文物拍卖资料报省人民政府文物行政部门审核。
送交审议或审核与办理记录
-/
def check_79b0a8d5c013_28 : Rule :=
  ⟨"文物拍卖企业拍卖文物应当在文物拍卖公告发布三十日前，将文物拍卖资料", "报", "省人民政府文物行政部门", "审核", .review⟩
theorem rule_79b0a8d5c013_28 (e : Evidence) :
    review check_79b0a8d5c013_28 e = .confirmed ↔ e.scope check_79b0a8d5c013_28.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_79b0a8d5c013_28.send = .yes ∧ e.recipient check_79b0a8d5c013_28.office = .yes ∧
      e.purpose check_79b0a8d5c013_28.act = .yes ∧ outcome check_79b0a8d5c013_28 e = .yes :=
  confirmed_iff check_79b0a8d5c013_28 e
example : tests check_79b0a8d5c013_28 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第七条（节选）　自然保护区的建设规划经同级环境保护行政主管部门同意后，报同级人民政府批准，并纳入本级人民政府和部门的投资计划。
报请批准或通过与结果记录
-/
def check_28637dc7c46c_7 : Rule :=
  ⟨"自然保护区的建设规划经同级环境保护行政主管部门同意后，", "报", "同级人民政府", "批准", .approval⟩
theorem rule_28637dc7c46c_7 (e : Evidence) :
    review check_28637dc7c46c_7 e = .confirmed ↔ e.scope check_28637dc7c46c_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_28637dc7c46c_7.send = .yes ∧ e.recipient check_28637dc7c46c_7.office = .yes ∧
      e.purpose check_28637dc7c46c_7.act = .yes ∧ outcome check_28637dc7c46c_7 e = .yes :=
  confirmed_iff check_28637dc7c46c_7 e
example : tests check_28637dc7c46c_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第十五条（节选）　有防汛抗洪任务的单位应根据所在流域或者地区的防御洪水方案，制定本单位防污抗洪措施，在征得当地水行政主管部门同意后，报其上级主管部门批准。
报请批准或通过与结果记录
-/
def check_b7f3355d82a7_15 : Rule :=
  ⟨"有防汛抗洪任务的单位应根据所在流域或者地区的防御洪水方案，制定本单位防污抗洪措施，在征得当地水行政主管部门同意后，", "报", "其上级主管部门", "批准", .approval⟩
theorem rule_b7f3355d82a7_15 (e : Evidence) :
    review check_b7f3355d82a7_15 e = .confirmed ↔ e.scope check_b7f3355d82a7_15.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_b7f3355d82a7_15.send = .yes ∧ e.recipient check_b7f3355d82a7_15.office = .yes ∧
      e.purpose check_b7f3355d82a7_15.act = .yes ∧ outcome check_b7f3355d82a7_15 e = .yes :=
  confirmed_iff check_b7f3355d82a7_15 e
example : tests check_b7f3355d82a7_15 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
