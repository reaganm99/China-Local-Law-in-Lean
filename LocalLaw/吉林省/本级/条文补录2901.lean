import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第九条（节选）　乡镇人民代表大会举行会议时，主席团、本级人民政府，可以向代表大会提出属于本级人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_337714c0de42_9 : Rule := ⟨"乡镇人民代表大会举行会议时，主席团、本级人民政府，", .permission, none, "代表大会", "提出", "属于本级人民代表大会职权范围内的议案"⟩
theorem rule_337714c0de42_9 (e : Evidence) (c : Claim) :
    review check_337714c0de42_9 e c = .matched ↔ matchesRule check_337714c0de42_9 e c :=
  matches_iff check_337714c0de42_9 e c
example : tests check_337714c0de42_9 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第十八条（节选）　乡镇人民代表大会主席、副主席，乡镇人民政府领导人员，可以向乡镇人民代表大会提出辞职，
可选程序对象核对
-/
def check_337714c0de42_18 : Rule := ⟨"乡镇人民代表大会主席、副主席，乡镇人民政府领导人员，", .permission, none, "乡镇人民代表大会", "提出", "辞职"⟩
theorem rule_337714c0de42_18 (e : Evidence) (c : Claim) :
    review check_337714c0de42_18 e c = .matched ↔ matchesRule check_337714c0de42_18 e c :=
  matches_iff check_337714c0de42_18 e c
example : tests check_337714c0de42_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第二十五条（节选）　省人民代表大会举行会议的时候，主席团、省人民代表大会常务委员会、省人民代表大会各专门委员会、省人民政府可以向省人民代表大会提出属于省人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_d63fdf5fb53d_25 : Rule := ⟨"省人民代表大会举行会议的时候，主席团、省人民代表大会常务委员会、省人民代表大会各专门委员会、省人民政府", .permission, none, "省人民代表大会", "提出", "属于省人民代表大会职权范围内的议案"⟩
theorem rule_d63fdf5fb53d_25 (e : Evidence) (c : Claim) :
    review check_d63fdf5fb53d_25 e c = .matched ↔ matchesRule check_d63fdf5fb53d_25 e c :=
  matches_iff check_d63fdf5fb53d_25 e c
example : tests check_d63fdf5fb53d_25 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第三十条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_d63fdf5fb53d_30 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_d63fdf5fb53d_30 (e : Evidence) (c : Claim) :
    review check_d63fdf5fb53d_30 e c = .matched ↔ matchesRule check_d63fdf5fb53d_30 e c :=
  matches_iff check_d63fdf5fb53d_30 e c
example : tests check_d63fdf5fb53d_30 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第四十条（节选）　省人民代表大会每年举行会议的时候，省人民政府应当向会议提出关于上年度全省国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_d63fdf5fb53d_40 : Rule := ⟨"省人民代表大会每年举行会议的时候，省人民政府", .obligation, none, "会议", "提出", "关于上年度全省国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案"⟩
theorem rule_d63fdf5fb53d_40 (e : Evidence) (c : Claim) :
    review check_d63fdf5fb53d_40 e c = .matched ↔ matchesRule check_d63fdf5fb53d_40 e c :=
  matches_iff check_d63fdf5fb53d_40 e c
example : tests check_d63fdf5fb53d_40 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第十六条（节选）　符合条件而没有申报历史文化名镇、名村的，省人民政府住房城乡建设主管部门会同文物主管部门组织专家论证后，可以向县（市、区）人民政府提出申报建议；
可选程序对象核对
-/
def check_cb72b751a051_16 : Rule := ⟨"符合条件而没有申报历史文化名镇、名村的，省人民政府住房城乡建设主管部门会同文物主管部门组织专家论证后，", .permission, none, "县（市、区）人民政府", "提出", "申报建议"⟩
theorem rule_cb72b751a051_16 (e : Evidence) (c : Claim) :
    review check_cb72b751a051_16 e c = .matched ↔ matchesRule check_cb72b751a051_16 e c :=
  matches_iff check_cb72b751a051_16 e c
example : tests check_cb72b751a051_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第十三条（节选）　省人民代表大会主席团可以向省人民代表大会提出法规案，
可选程序对象核对
-/
def check_cd18224d19e5_13 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "法规案"⟩
theorem rule_cd18224d19e5_13 (e : Evidence) (c : Claim) :
    review check_cd18224d19e5_13 e c = .matched ↔ matchesRule check_cd18224d19e5_13 e c :=
  matches_iff check_cd18224d19e5_13 e c
example : tests check_cd18224d19e5_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第二十六条（节选）　主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_cd18224d19e5_26 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_cd18224d19e5_26 (e : Evidence) (c : Claim) :
    review check_cd18224d19e5_26 e c = .matched ↔ matchesRule check_cd18224d19e5_26 e c :=
  matches_iff check_cd18224d19e5_26 e c
example : tests check_cd18224d19e5_26 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第七十八条（节选）　国家机关、社会团体、企业事业组织以及公民，可以向常务委员会提出法规清理的建议。
可选程序对象核对
-/
def check_cd18224d19e5_78 : Rule := ⟨"国家机关、社会团体、企业事业组织以及公民，", .permission, none, "常务委员会", "提出", "法规清理的建议"⟩
theorem rule_cd18224d19e5_78 (e : Evidence) (c : Claim) :
    review check_cd18224d19e5_78 e c = .matched ↔ matchesRule check_cd18224d19e5_78 e c :=
  matches_iff check_cd18224d19e5_78 e c
example : tests check_cd18224d19e5_78 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第三十九条（节选）　出租汽车运营许可有效期届满一个月前，经营者可以向城市交通运输主管部门申请运营许可延续；
可选程序对象核对
-/
def check_4f7b9d5e80c3_39 : Rule := ⟨"出租汽车运营许可有效期届满一个月前，经营者", .permission, none, "城市交通运输主管部门", "申请", "运营许可延续"⟩
theorem rule_4f7b9d5e80c3_39 (e : Evidence) (c : Claim) :
    review check_4f7b9d5e80c3_39 e c = .matched ↔ matchesRule check_4f7b9d5e80c3_39 e c :=
  matches_iff check_4f7b9d5e80c3_39 e c
example : tests check_4f7b9d5e80c3_39 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第十八条（节选）　房屋权属发生争议，当事人可以向房产行政主管部门申请处理，
可选程序对象核对
-/
def check_3c433f1e91c9_18 : Rule := ⟨"房屋权属发生争议，当事人", .permission, none, "房产行政主管部门", "申请", "处理"⟩
theorem rule_3c433f1e91c9_18 (e : Evidence) (c : Claim) :
    review check_3c433f1e91c9_18 e c = .matched ↔ matchesRule check_3c433f1e91c9_18 e c :=
  matches_iff check_3c433f1e91c9_18 e c
example : tests check_3c433f1e91c9_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第三十条（节选）　当事人认为具体行政行为侵犯其合法权益，可以依法向行政复议机关申请行政复议。
可选程序对象核对
-/
def check_7e9aa5386f95_30 : Rule := ⟨"当事人认为具体行政行为侵犯其合法权益，", .permission, some "依法", "行政复议机关", "申请", "行政复议"⟩
theorem rule_7e9aa5386f95_30 (e : Evidence) (c : Claim) :
    review check_7e9aa5386f95_30 e c = .matched ↔ matchesRule check_7e9aa5386f95_30 e c :=
  matches_iff check_7e9aa5386f95_30 e c
example : tests check_7e9aa5386f95_30 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第三十六条（节选）　对经人民调解委员会调解达成的调解协议，当事人可以依法向人民法院申请司法确认。
可选程序对象核对
-/
def check_7e9aa5386f95_36 : Rule := ⟨"对经人民调解委员会调解达成的调解协议，当事人", .permission, some "依法", "人民法院", "申请", "司法确认"⟩
theorem rule_7e9aa5386f95_36 (e : Evidence) (c : Claim) :
    review check_7e9aa5386f95_36 e c = .matched ↔ matchesRule check_7e9aa5386f95_36 e c :=
  matches_iff check_7e9aa5386f95_36 e c
example : tests check_7e9aa5386f95_36 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第四十二条（节选）　公民、法人和其他组织可以向生态环境主管部门和其他负有大气环境保护监督管理职责的部门申请获取大气环境质量信息，
可选程序对象核对
-/
def check_0ca52f429a69_42 : Rule := ⟨"公民、法人和其他组织", .permission, none, "生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "申请", "获取大气环境质量信息"⟩
theorem rule_0ca52f429a69_42 (e : Evidence) (c : Claim) :
    review check_0ca52f429a69_42 e c = .matched ↔ matchesRule check_0ca52f429a69_42 e c :=
  matches_iff check_0ca52f429a69_42 e c
example : tests check_0ca52f429a69_42 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第十三条（节选）　各级妇女联合会及其团体会员，可以向国家机关、社会团体、企业事业单位推荐女干部；
可选程序对象核对
-/
def check_f642563e0525_13 : Rule := ⟨"各级妇女联合会及其团体会员，", .permission, none, "国家机关、社会团体、企业事业单位", "推荐", "女干部"⟩
theorem rule_f642563e0525_13 (e : Evidence) (c : Claim) :
    review check_f642563e0525_13 e c = .matched ↔ matchesRule check_f642563e0525_13 e c :=
  matches_iff check_f642563e0525_13 e c
example : tests check_f642563e0525_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第三十二条（节选）　受害妇女有权向有关单位和机关投诉。
权利行使对象核对
-/
def check_f642563e0525_32 : Rule := ⟨"受害妇女", .right, none, "有关单位和机关", "投诉", ""⟩
theorem rule_f642563e0525_32 (e : Evidence) (c : Claim) :
    review check_f642563e0525_32 e c = .matched ↔ matchesRule check_f642563e0525_32 e c :=
  matches_iff check_f642563e0525_32 e c
example : tests check_f642563e0525_32 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第五十二条（节选）　就业困难人员和零就业家庭可以向所在地街道（乡、镇）和社区居民委员会人力资源和社会保障机构申请就业援助，
可选程序对象核对
-/
def check_e90f7417c287_52 : Rule := ⟨"就业困难人员和零就业家庭", .permission, none, "所在地街道（乡、镇）和社区居民委员会人力资源和社会保障机构", "申请", "就业援助"⟩
theorem rule_e90f7417c287_52 (e : Evidence) (c : Claim) :
    review check_e90f7417c287_52 e c = .matched ↔ matchesRule check_e90f7417c287_52 e c :=
  matches_iff check_e90f7417c287_52 e c
example : tests check_e90f7417c287_52 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第十八条（节选）　需要志愿服务的单位和个人可以向志愿服务组织提出申请，
可选程序对象核对
-/
def check_00447b73b3b8_18 : Rule := ⟨"需要志愿服务的单位和个人", .permission, none, "志愿服务组织", "提出", "申请"⟩
theorem rule_00447b73b3b8_18 (e : Evidence) (c : Claim) :
    review check_00447b73b3b8_18 e c = .matched ↔ matchesRule check_00447b73b3b8_18 e c :=
  matches_iff check_00447b73b3b8_18 e c
example : tests check_00447b73b3b8_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第二十六条（节选）　进口无线电发射设备（含成套散件），应当向省无线电管理机构提出申请，
义务接收对象核对
-/
def check_f7d5f7ad694b_26 : Rule := ⟨"进口无线电发射设备（含成套散件），", .obligation, none, "省无线电管理机构", "提出", "申请"⟩
theorem rule_f7d5f7ad694b_26 (e : Evidence) (c : Claim) :
    review check_f7d5f7ad694b_26 e c = .matched ↔ matchesRule check_f7d5f7ad694b_26 e c :=
  matches_iff check_f7d5f7ad694b_26 e c
example : tests check_f7d5f7ad694b_26 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第六条（节选）　使用船舶从事营业性水路运输的单位和个人，应当依法向市级以上人民政府交通运输主管部门申请办理水路运输许可，
义务接收对象核对
-/
def check_b768892dad70_6 : Rule := ⟨"使用船舶从事营业性水路运输的单位和个人，", .obligation, some "依法", "市级以上人民政府交通运输主管部门", "申请", "办理水路运输许可"⟩
theorem rule_b768892dad70_6 (e : Evidence) (c : Claim) :
    review check_b768892dad70_6 e c = .matched ↔ matchesRule check_b768892dad70_6 e c :=
  matches_iff check_b768892dad70_6 e c
example : tests check_b768892dad70_6 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第五十九条（节选）　消费者通过其他途径维权的，网络交易平台提供者应当向消费者提供经营者真实名称、地址以及有效联系方式。
义务接收对象核对
-/
def check_e9cd50e8c94a_59 : Rule := ⟨"消费者通过其他途径维权的，网络交易平台提供者", .obligation, none, "消费者", "提供", "经营者真实名称、地址以及有效联系方式"⟩
theorem rule_e9cd50e8c94a_59 (e : Evidence) (c : Claim) :
    review check_e9cd50e8c94a_59 e c = .matched ↔ matchesRule check_e9cd50e8c94a_59 e c :=
  matches_iff check_e9cd50e8c94a_59 e c
example : tests check_e9cd50e8c94a_59 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第十四条（节选）　企业停工应当向劳动者支付生活补贴。
义务接收对象核对
-/
def check_c55ebd8bb030_14 : Rule := ⟨"企业停工", .obligation, none, "劳动者", "支付", "生活补贴"⟩
theorem rule_c55ebd8bb030_14 (e : Evidence) (c : Claim) :
    review check_c55ebd8bb030_14 e c = .matched ↔ matchesRule check_c55ebd8bb030_14 e c :=
  matches_iff check_c55ebd8bb030_14 e c
example : tests check_c55ebd8bb030_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
