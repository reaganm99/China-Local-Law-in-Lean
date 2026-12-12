import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《河南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128459f9104df
原文节选
第九条（节选）　乡镇人民代表大会主席、副主席，可以向本级人民代表大会提出辞职，
可选程序对象核对
-/
def check_5e05bcc8fbce_9 : Rule := ⟨"乡镇人民代表大会主席、副主席，", .permission, none, "本级人民代表大会", "提出", "辞职"⟩
theorem rule_5e05bcc8fbce_9 (e : Evidence) (c : Claim) :
    review check_5e05bcc8fbce_9 e c = .matched ↔ matchesRule check_5e05bcc8fbce_9 e c :=
  matches_iff check_5e05bcc8fbce_9 e c
example : tests check_5e05bcc8fbce_9 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第二十九条（节选）　省人民代表大会举行会议时，主席团、省人民代表大会常务委员会、省人民代表大会专门委员会、省人民政府，可以向省人民代表大会提出属于省人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_f58f26040028_29 : Rule := ⟨"省人民代表大会举行会议时，主席团、省人民代表大会常务委员会、省人民代表大会专门委员会、省人民政府，", .permission, none, "省人民代表大会", "提出", "属于省人民代表大会职权范围内的议案"⟩
theorem rule_f58f26040028_29 (e : Evidence) (c : Claim) :
    review check_f58f26040028_29 e c = .matched ↔ matchesRule check_f58f26040028_29 e c :=
  matches_iff check_f58f26040028_29 e c
example : tests check_f58f26040028_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第三十三条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_f58f26040028_33 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_f58f26040028_33 (e : Evidence) (c : Claim) :
    review check_f58f26040028_33 e c = .matched ↔ matchesRule check_f58f26040028_33 e c :=
  matches_iff check_f58f26040028_33 e c
example : tests check_f58f26040028_33 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第四十一条（节选）　省人民代表大会每年举行会议时，省人民政府应当向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_f58f26040028_41 : Rule := ⟨"省人民代表大会每年举行会议时，省人民政府", .obligation, none, "会议", "提出", "关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案"⟩
theorem rule_f58f26040028_41 (e : Evidence) (c : Claim) :
    review check_f58f26040028_41 e c = .matched ↔ matchesRule check_f58f26040028_41 e c :=
  matches_iff check_f58f26040028_41 e c
example : tests check_f58f26040028_41 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第七条（节选）　任何单位和个人对危害供用电设施、危及电网安全和违法用电的行为，有权向有关部门举报。
权利行使对象核对
-/
def check_257d9f1ff3e6_7 : Rule := ⟨"任何单位和个人对危害供用电设施、危及电网安全和违法用电的行为，", .right, none, "有关部门", "举报", ""⟩
theorem rule_257d9f1ff3e6_7 (e : Evidence) (c : Claim) :
    review check_257d9f1ff3e6_7 e c = .matched ↔ matchesRule check_257d9f1ff3e6_7 e c :=
  matches_iff check_257d9f1ff3e6_7 e c
example : tests check_257d9f1ff3e6_7 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第二十二条（节选）　省人民代表大会主席团可以向省人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_8f72b9c1c125_22 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "地方性法规案"⟩
theorem rule_8f72b9c1c125_22 (e : Evidence) (c : Claim) :
    review check_8f72b9c1c125_22 e c = .matched ↔ matchesRule check_8f72b9c1c125_22 e c :=
  matches_iff check_8f72b9c1c125_22 e c
example : tests check_8f72b9c1c125_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第三十六条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_8f72b9c1c125_36 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_8f72b9c1c125_36 (e : Evidence) (c : Claim) :
    review check_8f72b9c1c125_36 e c = .matched ↔ matchesRule check_8f72b9c1c125_36 e c :=
  matches_iff check_8f72b9c1c125_36 e c
example : tests check_8f72b9c1c125_36 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第十四条（节选）　县级以上人民政府财政、税务、乡镇企业行政管理等部门应当向乡镇企业公开国家和省有关财政、税收以及扶持企业发展的优惠政策，
义务接收对象核对
-/
def check_40d2b33f9872_14 : Rule := ⟨"县级以上人民政府财政、税务、乡镇企业行政管理等部门", .obligation, none, "乡镇企业", "公开", "国家和省有关财政、税收以及扶持企业发展的优惠政策"⟩
theorem rule_40d2b33f9872_14 (e : Evidence) (c : Claim) :
    review check_40d2b33f9872_14 e c = .matched ↔ matchesRule check_40d2b33f9872_14 e c :=
  matches_iff check_40d2b33f9872_14 e c
example : tests check_40d2b33f9872_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第七十条（节选）　县级以上人民政府、监察委员会、人民法院和人民检察院，可以向本级人民代表大会常务委员会提出对本办法第六十九条所列国家机关工作人员的撤职案。
可选程序对象核对
-/
def check_139da42093eb_70 : Rule := ⟨"县级以上人民政府、监察委员会、人民法院和人民检察院，", .permission, none, "本级人民代表大会常务委员会", "提出", "对本办法第六十九条所列国家机关工作人员的撤职案"⟩
theorem rule_139da42093eb_70 (e : Evidence) (c : Claim) :
    review check_139da42093eb_70 e c = .matched ↔ matchesRule check_139da42093eb_70 e c :=
  matches_iff check_139da42093eb_70 e c
example : tests check_139da42093eb_70 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第七条（节选）　各级妇女联合会及其团体会员，可以向国家机关、社会团体、企业事业单位推荐女干部。
可选程序对象核对
-/
def check_cdbfca7e26ee_7 : Rule := ⟨"各级妇女联合会及其团体会员，", .permission, none, "国家机关、社会团体、企业事业单位", "推荐", "女干部"⟩
theorem rule_cdbfca7e26ee_7 (e : Evidence) (c : Claim) :
    review check_cdbfca7e26ee_7 e c = .matched ↔ matchesRule check_cdbfca7e26ee_7 e c :=
  matches_iff check_cdbfca7e26ee_7 e c
example : tests check_cdbfca7e26ee_7 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第三十四条（节选）　使用水工程供应的水，应当向供水单位缴纳水费。
义务接收对象核对
-/
def check_3241d34b8d9a_34 : Rule := ⟨"使用水工程供应的水，", .obligation, none, "供水单位", "缴纳", "水费"⟩
theorem rule_3241d34b8d9a_34 (e : Evidence) (c : Claim) :
    review check_3241d34b8d9a_34 e c = .matched ↔ matchesRule check_3241d34b8d9a_34 e c :=
  matches_iff check_3241d34b8d9a_34 e c
example : tests check_3241d34b8d9a_34 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第四十二条（节选）　因工程建设需要搬迁、拆除广播电视设施时，应当向当地广播电视行政部门申请，
义务接收对象核对
-/
def check_ea0cb3dc4372_42 : Rule := ⟨"因工程建设需要搬迁、拆除广播电视设施时，", .obligation, none, "当地广播电视行政部门", "申请", ""⟩
theorem rule_ea0cb3dc4372_42 (e : Evidence) (c : Claim) :
    review check_ea0cb3dc4372_42 e c = .matched ↔ matchesRule check_ea0cb3dc4372_42 e c :=
  matches_iff check_ea0cb3dc4372_42 e c
example : tests check_ea0cb3dc4372_42 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第十三条（节选）　在潞简王墓保护范围和建设控制地带内进行文物调查、勘探和考古发掘工作，应当向新乡市文物行政管理部门提出申请，
义务接收对象核对
-/
def check_380f58847a3a_13 : Rule := ⟨"在潞简王墓保护范围和建设控制地带内进行文物调查、勘探和考古发掘工作，", .obligation, none, "新乡市文物行政管理部门", "提出", "申请"⟩
theorem rule_380f58847a3a_13 (e : Evidence) (c : Claim) :
    review check_380f58847a3a_13 e c = .matched ↔ matchesRule check_380f58847a3a_13 e c :=
  matches_iff check_380f58847a3a_13 e c
example : tests check_380f58847a3a_13 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第十三条（节选）　非省所属水文机构设立的水文测站，应当向当地水文机构提供水文信息。
义务接收对象核对
-/
def check_458597ad7836_13 : Rule := ⟨"非省所属水文机构设立的水文测站，", .obligation, none, "当地水文机构", "提供", "水文信息"⟩
theorem rule_458597ad7836_13 (e : Evidence) (c : Claim) :
    review check_458597ad7836_13 e c = .matched ↔ matchesRule check_458597ad7836_13 e c :=
  matches_iff check_458597ad7836_13 e c
example : tests check_458597ad7836_13 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第二十条（节选）　煤矿企业关闭煤矿、报废矿井的，应当依法向省煤炭管理部门提交申请报告，
义务接收对象核对
-/
def check_8ea8d7d183af_20 : Rule := ⟨"煤矿企业关闭煤矿、报废矿井的，", .obligation, some "依法", "省煤炭管理部门", "提交", "申请报告"⟩
theorem rule_8ea8d7d183af_20 (e : Evidence) (c : Claim) :
    review check_8ea8d7d183af_20 e c = .matched ↔ matchesRule check_8ea8d7d183af_20 e c :=
  matches_iff check_8ea8d7d183af_20 e c
example : tests check_8ea8d7d183af_20 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第二十八条（节选）　民用建筑开发者、所有者应当向电信业务经营者提供平等接入条件，
义务接收对象核对
-/
def check_c2668f00ea28_28 : Rule := ⟨"民用建筑开发者、所有者", .obligation, none, "电信业务经营者", "提供", "平等接入条件"⟩
theorem rule_c2668f00ea28_28 (e : Evidence) (c : Claim) :
    review check_c2668f00ea28_28 e c = .matched ↔ matchesRule check_c2668f00ea28_28 e c :=
  matches_iff check_c2668f00ea28_28 e c
example : tests check_c2668f00ea28_28 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第五十八条（节选）　市场主体可以向社会作出公开信用承诺，
可选程序对象核对
-/
def check_d26d6050f7b1_58 : Rule := ⟨"市场主体", .permission, none, "社会", "作出", "公开信用承诺"⟩
theorem rule_d26d6050f7b1_58 (e : Evidence) (c : Claim) :
    review check_d26d6050f7b1_58 e c = .matched ↔ matchesRule check_d26d6050f7b1_58 e c :=
  matches_iff check_d26d6050f7b1_58 e c
example : tests check_d26d6050f7b1_58 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
