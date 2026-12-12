import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第十二条（节选）　乡、镇人民代表大会举行会议的时候，主席团、本级人民政府可以向本级人民代表大会提出属于本级人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_645dd113abd4_12 : Rule := ⟨"乡、镇人民代表大会举行会议的时候，主席团、本级人民政府", .permission, none, "本级人民代表大会", "提出", "属于本级人民代表大会职权范围内的议案"⟩
theorem rule_645dd113abd4_12 (e : Evidence) (c : Claim) :
    review check_645dd113abd4_12 e c = .matched ↔ matchesRule check_645dd113abd4_12 e c :=
  matches_iff check_645dd113abd4_12 e c
example : tests check_645dd113abd4_12 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第二十条（节选）　乡、镇人民代表大会审议议案的时候，代表可以向本级人民政府提出询问，
可选程序对象核对
-/
def check_645dd113abd4_20 : Rule := ⟨"乡、镇人民代表大会审议议案的时候，代表", .permission, none, "本级人民政府", "提出", "询问"⟩
theorem rule_645dd113abd4_20 (e : Evidence) (c : Claim) :
    review check_645dd113abd4_20 e c = .matched ↔ matchesRule check_645dd113abd4_20 e c :=
  matches_iff check_645dd113abd4_20 e c
example : tests check_645dd113abd4_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第十一条（节选）　主席团决定列入本次代表大会会议议程的代表议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_a0b54798f6c9_11 : Rule := ⟨"主席团决定列入本次代表大会会议议程的代表议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_a0b54798f6c9_11 (e : Evidence) (c : Claim) :
    review check_a0b54798f6c9_11 e c = .matched ↔ matchesRule check_a0b54798f6c9_11 e c :=
  matches_iff check_a0b54798f6c9_11 e c
example : tests check_a0b54798f6c9_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第十二条（节选）　省人民代表大会主席团可以向省人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_98337048664b_12 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "地方性法规案"⟩
theorem rule_98337048664b_12 (e : Evidence) (c : Claim) :
    review check_98337048664b_12 e c = .matched ↔ matchesRule check_98337048664b_12 e c :=
  matches_iff check_98337048664b_12 e c
example : tests check_98337048664b_12 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第二十七条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院可以向常务委员会提出对本办法第二十六条所列国家机关工作人员的撤职案，
可选程序对象核对
-/
def check_8b1f4985a375_27 : Rule := ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院", .permission, none, "常务委员会", "提出", "对本办法第二十六条所列国家机关工作人员的撤职案"⟩
theorem rule_8b1f4985a375_27 (e : Evidence) (c : Claim) :
    review check_8b1f4985a375_27 e c = .matched ↔ matchesRule check_8b1f4985a375_27 e c :=
  matches_iff check_8b1f4985a375_27 e c
example : tests check_8b1f4985a375_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第十九条（节选）　主任会议可以向常务委员会提出属于常务委员会职权范围内的议案，
可选程序对象核对
-/
def check_fce6857bffaa_19 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_fce6857bffaa_19 (e : Evidence) (c : Claim) :
    review check_fce6857bffaa_19 e c = .matched ↔ matchesRule check_fce6857bffaa_19 e c :=
  matches_iff check_fce6857bffaa_19 e c
example : tests check_fce6857bffaa_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第二十九条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_43e1d2b81e64_29 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_43e1d2b81e64_29 (e : Evidence) (c : Claim) :
    review check_43e1d2b81e64_29 e c = .matched ↔ matchesRule check_43e1d2b81e64_29 e c :=
  matches_iff check_43e1d2b81e64_29 e c
example : tests check_43e1d2b81e64_29 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第二十六条（节选）　对排放大气污染物损害社会公共利益的行为，符合法律规定的机关和社会组织可以向人民法院提起环境公益诉讼。
可选程序对象核对
-/
def check_c35d5f74b45e_26 : Rule := ⟨"对排放大气污染物损害社会公共利益的行为，符合法律规定的机关和社会组织", .permission, none, "人民法院", "提起", "环境公益诉讼"⟩
theorem rule_c35d5f74b45e_26 (e : Evidence) (c : Claim) :
    review check_c35d5f74b45e_26 e c = .matched ↔ matchesRule check_c35d5f74b45e_26 e c :=
  matches_iff check_c35d5f74b45e_26 e c
example : tests check_c35d5f74b45e_26 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第二十三条（节选）　当事人因土地承包经营发生纠纷，可以依法向农村土地承包仲裁委员会申请仲裁，
可选程序对象核对
-/
def check_06a8b8388e5b_23 : Rule := ⟨"当事人因土地承包经营发生纠纷，", .permission, some "依法", "农村土地承包仲裁委员会", "申请", "仲裁"⟩
theorem rule_06a8b8388e5b_23 (e : Evidence) (c : Claim) :
    review check_06a8b8388e5b_23 e c = .matched ↔ matchesRule check_06a8b8388e5b_23 e c :=
  matches_iff check_06a8b8388e5b_23 e c
example : tests check_06a8b8388e5b_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第十一条（节选）　流动人口从事医疗活动，必须向暂住地县级以上人民政府卫生行政主管部门申请医师执业注册，
义务接收对象核对
-/
def check_b3c01b660b25_11 : Rule := ⟨"流动人口从事医疗活动，", .obligation, none, "暂住地县级以上人民政府卫生行政主管部门", "申请", "医师执业注册"⟩
theorem rule_b3c01b660b25_11 (e : Evidence) (c : Claim) :
    review check_b3c01b660b25_11 e c = .matched ↔ matchesRule check_b3c01b660b25_11 e c :=
  matches_iff check_b3c01b660b25_11 e c
example : tests check_b3c01b660b25_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第四十七条（节选）　经人民调解、行政调解等调解达成的协议，双方当事人可以向有管辖权的人民法院申请司法确认，
可选程序对象核对
-/
def check_6eb7027b236e_47 : Rule := ⟨"经人民调解、行政调解等调解达成的协议，双方当事人", .permission, none, "有管辖权的人民法院", "申请", "司法确认"⟩
theorem rule_6eb7027b236e_47 (e : Evidence) (c : Claim) :
    review check_6eb7027b236e_47 e c = .matched ↔ matchesRule check_6eb7027b236e_47 e c :=
  matches_iff check_6eb7027b236e_47 e c
example : tests check_6eb7027b236e_47 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第二十六条（节选）　被委托人应当向委托人报告治沙情况。
义务接收对象核对
-/
def check_d260a09f575a_26 : Rule := ⟨"被委托人", .obligation, none, "委托人", "报告", "治沙情况"⟩
theorem rule_d260a09f575a_26 (e : Evidence) (c : Claim) :
    review check_d260a09f575a_26 e c = .matched ↔ matchesRule check_d260a09f575a_26 e c :=
  matches_iff check_d260a09f575a_26 e c
example : tests check_d260a09f575a_26 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第十五条（节选）　任何单位和个人观测到与地震可能有关的异常现象和提出地震预测意见，均可以向地震工作主管部门报告，
可选程序对象核对
-/
def check_9b485d3d8e26_15 : Rule := ⟨"任何单位和个人观测到与地震可能有关的异常现象和提出地震预测意见，均", .permission, none, "地震工作主管部门", "报告", ""⟩
theorem rule_9b485d3d8e26_15 (e : Evidence) (c : Claim) :
    review check_9b485d3d8e26_15 e c = .matched ↔ matchesRule check_9b485d3d8e26_15 e c :=
  matches_iff check_9b485d3d8e26_15 e c
example : tests check_9b485d3d8e26_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
