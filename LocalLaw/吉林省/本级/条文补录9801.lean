import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第十四条（节选）　收费办法由省人民政府另行制定。
办理事项与权限核对
-/
def check_812a4f9f750c_14 : Rule :=
  ⟨"收费办法", "省人民政府", none, "另行制定", false⟩
theorem rule_812a4f9f750c_14 (e : Evidence) :
    review check_812a4f9f750c_14 e = seen check_812a4f9f750c_14 ↔
    e.scope check_812a4f9f750c_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_812a4f9f750c_14.principal = .yes ∧ e.competent check_812a4f9f750c_14.principal check_812a4f9f750c_14.act = .yes ∧
    partnerStatus check_812a4f9f750c_14 e = .yes ∧ e.recorded check_812a4f9f750c_14.act = .yes :=
  seen_iff check_812a4f9f750c_14 e
example : tests check_812a4f9f750c_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第十三条（节选）　乡镇人民代表大会副主席，乡镇人民政府副职领导人员的候选人数应比应选人数多一人至三人，由乡镇人民代表大会根据应选人数在选举办法中规定具体差额数，进行差额选举。
办理事项与权限核对
-/
def check_337714c0de42_13 : Rule :=
  ⟨"乡镇人民代表大会副主席，乡镇人民政府副职领导人员的候选人数应比应选人数多一人至三人，", "乡镇人民代表大会", none, "根据应选人数在选举办法中规定具体差额数，进行差额选举", false⟩
theorem rule_337714c0de42_13 (e : Evidence) :
    review check_337714c0de42_13 e = seen check_337714c0de42_13 ↔
    e.scope check_337714c0de42_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_337714c0de42_13.principal = .yes ∧ e.competent check_337714c0de42_13.principal check_337714c0de42_13.act = .yes ∧
    partnerStatus check_337714c0de42_13 e = .yes ∧ e.recorded check_337714c0de42_13.act = .yes :=
  seen_iff check_337714c0de42_13 e
example : tests check_337714c0de42_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第五条（节选）　专门委员会与常务委员会办事机构之间的工作，由省人民代表大会常务委员会秘书长协调。
办理事项与权限核对
-/
def check_3f7a809d3a08_5 : Rule :=
  ⟨"专门委员会与常务委员会办事机构之间的工作，", "省人民代表大会常务委员会秘书长", none, "协调", false⟩
theorem rule_3f7a809d3a08_5 (e : Evidence) :
    review check_3f7a809d3a08_5 e = seen check_3f7a809d3a08_5 ↔
    e.scope check_3f7a809d3a08_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3f7a809d3a08_5.principal = .yes ∧ e.competent check_3f7a809d3a08_5.principal check_3f7a809d3a08_5.act = .yes ∧
    partnerStatus check_3f7a809d3a08_5 e = .yes ∧ e.recorded check_3f7a809d3a08_5.act = .yes :=
  seen_iff check_3f7a809d3a08_5 e
example : tests check_3f7a809d3a08_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第十三条（节选）　决定撤销由省人大常委会任命的省监察委员会副主任、委员的职务。
办理事项与权限核对
-/
def check_9dd387639822_13 : Rule :=
  ⟨"决定撤销", "省人大常委会", none, "任命的省监察委员会副主任、委员的职务", false⟩
theorem rule_9dd387639822_13 (e : Evidence) :
    review check_9dd387639822_13 e = seen check_9dd387639822_13 ↔
    e.scope check_9dd387639822_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9dd387639822_13.principal = .yes ∧ e.competent check_9dd387639822_13.principal check_9dd387639822_13.act = .yes ∧
    partnerStatus check_9dd387639822_13 e = .yes ∧ e.recorded check_9dd387639822_13.act = .yes :=
  seen_iff check_9dd387639822_13 e
example : tests check_9dd387639822_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第二十条（节选）　任免省监察委员会副主任、委员，由省监察委员会主任提请。
办理事项与权限核对
-/
def check_9dd387639822_20 : Rule :=
  ⟨"任免省监察委员会副主任、委员，", "省监察委员会主任", none, "提请", false⟩
theorem rule_9dd387639822_20 (e : Evidence) :
    review check_9dd387639822_20 e = seen check_9dd387639822_20 ↔
    e.scope check_9dd387639822_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9dd387639822_20.principal = .yes ∧ e.competent check_9dd387639822_20.principal check_9dd387639822_20.act = .yes ∧
    partnerStatus check_9dd387639822_20 e = .yes ∧ e.recorded check_9dd387639822_20.act = .yes :=
  seen_iff check_9dd387639822_20 e
example : tests check_9dd387639822_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第十三条（节选）　报请批准的自治条例、单行条例经省人大常委会会议分组审议后，由省人大民族侨务外事委员会向主任会议汇报审议情况。
办理事项与权限核对
-/
def check_43fe1e81f13c_13 : Rule :=
  ⟨"报请批准的自治条例、单行条例经省人大常委会会议分组审议后，", "省人大民族侨务外事委员会", none, "向主任会议汇报审议情况", false⟩
theorem rule_43fe1e81f13c_13 (e : Evidence) :
    review check_43fe1e81f13c_13 e = seen check_43fe1e81f13c_13 ↔
    e.scope check_43fe1e81f13c_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_43fe1e81f13c_13.principal = .yes ∧ e.competent check_43fe1e81f13c_13.principal check_43fe1e81f13c_13.act = .yes ∧
    partnerStatus check_43fe1e81f13c_13 e = .yes ∧ e.recorded check_43fe1e81f13c_13.act = .yes :=
  seen_iff check_43fe1e81f13c_13 e
example : tests check_43fe1e81f13c_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第十一条（节选）　提交省人民代表大会预备会议通过的有关决定草案，由省人民代表大会常务委员会提出。
办理事项与权限核对
-/
def check_d63fdf5fb53d_11 : Rule :=
  ⟨"提交省人民代表大会预备会议通过的有关决定草案，", "省人民代表大会常务委员会", none, "提出", false⟩
theorem rule_d63fdf5fb53d_11 (e : Evidence) :
    review check_d63fdf5fb53d_11 e = seen check_d63fdf5fb53d_11 ↔
    e.scope check_d63fdf5fb53d_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d63fdf5fb53d_11.principal = .yes ∧ e.competent check_d63fdf5fb53d_11.principal check_d63fdf5fb53d_11.act = .yes ∧
    partnerStatus check_d63fdf5fb53d_11 e = .yes ∧ e.recorded check_d63fdf5fb53d_11.act = .yes :=
  seen_iff check_d63fdf5fb53d_11 e
example : tests check_d63fdf5fb53d_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第五十条（节选）　宣誓仪式由主席团组织。
办理事项与权限核对
-/
def check_d63fdf5fb53d_50 : Rule :=
  ⟨"宣誓仪式", "主席团", none, "组织", false⟩
theorem rule_d63fdf5fb53d_50 (e : Evidence) :
    review check_d63fdf5fb53d_50 e = seen check_d63fdf5fb53d_50 ↔
    e.scope check_d63fdf5fb53d_50.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d63fdf5fb53d_50.principal = .yes ∧ e.competent check_d63fdf5fb53d_50.principal check_d63fdf5fb53d_50.act = .yes ∧
    partnerStatus check_d63fdf5fb53d_50 e = .yes ∧ e.recorded check_d63fdf5fb53d_50.act = .yes :=
  seen_iff check_d63fdf5fb53d_50 e
example : tests check_d63fdf5fb53d_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第十六条（节选）　入伍前是农业户口的义务兵荣立二等功以上者和入伍前是非农业户口的义务兵，退出现役后，由原征集地县级以上人民政府安排工作。
办理事项与权限核对
-/
def check_d11e8bc92dbf_16 : Rule :=
  ⟨"入伍前是农业户口的义务兵荣立二等功以上者和入伍前是非农业户口的义务兵，退出现役后，", "原征集地县级以上人民政府", none, "安排工作", false⟩
theorem rule_d11e8bc92dbf_16 (e : Evidence) :
    review check_d11e8bc92dbf_16 e = seen check_d11e8bc92dbf_16 ↔
    e.scope check_d11e8bc92dbf_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d11e8bc92dbf_16.principal = .yes ∧ e.competent check_d11e8bc92dbf_16.principal check_d11e8bc92dbf_16.act = .yes ∧
    partnerStatus check_d11e8bc92dbf_16 e = .yes ∧ e.recorded check_d11e8bc92dbf_16.act = .yes :=
  seen_iff check_d11e8bc92dbf_16 e
example : tests check_d11e8bc92dbf_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第三十八条（节选）　定点帮扶资金由帮扶单位根据帮扶对象的实际需要确定用途。
办理事项与权限核对
-/
def check_60469e0e59da_38 : Rule :=
  ⟨"定点帮扶资金", "帮扶单位", none, "根据帮扶对象的实际需要确定用途", false⟩
theorem rule_60469e0e59da_38 (e : Evidence) :
    review check_60469e0e59da_38 e = seen check_60469e0e59da_38 ↔
    e.scope check_60469e0e59da_38.context = .yes ∧ e.linked = .yes ∧
    e.actor check_60469e0e59da_38.principal = .yes ∧ e.competent check_60469e0e59da_38.principal check_60469e0e59da_38.act = .yes ∧
    partnerStatus check_60469e0e59da_38 e = .yes ∧ e.recorded check_60469e0e59da_38.act = .yes :=
  seen_iff check_60469e0e59da_38 e
example : tests check_60469e0e59da_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第四十七条（节选）　承包合同的标准文本及发包方使用的帐簿凭证由省农村承包合同管理机关统一印制发放。
办理事项与权限核对
-/
def check_4d9ebb1a4ac5_47 : Rule :=
  ⟨"承包合同的标准文本及发包方使用的帐簿凭证", "省农村承包合同管理机关", none, "统一印制发放", false⟩
theorem rule_4d9ebb1a4ac5_47 (e : Evidence) :
    review check_4d9ebb1a4ac5_47 e = seen check_4d9ebb1a4ac5_47 ↔
    e.scope check_4d9ebb1a4ac5_47.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4d9ebb1a4ac5_47.principal = .yes ∧ e.competent check_4d9ebb1a4ac5_47.principal check_4d9ebb1a4ac5_47.act = .yes ∧
    partnerStatus check_4d9ebb1a4ac5_47 e = .yes ∧ e.recorded check_4d9ebb1a4ac5_47.act = .yes :=
  seen_iff check_4d9ebb1a4ac5_47 e
example : tests check_4d9ebb1a4ac5_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第三十一条（节选）　用户室外的供热设施故障，由热经营企业负责维修。
办理事项与权限核对
-/
def check_1e8b5130c80e_31 : Rule :=
  ⟨"用户室外的供热设施故障，", "热经营企业", none, "负责维修", false⟩
theorem rule_1e8b5130c80e_31 (e : Evidence) :
    review check_1e8b5130c80e_31 e = seen check_1e8b5130c80e_31 ↔
    e.scope check_1e8b5130c80e_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1e8b5130c80e_31.principal = .yes ∧ e.competent check_1e8b5130c80e_31.principal check_1e8b5130c80e_31.act = .yes ∧
    partnerStatus check_1e8b5130c80e_31 e = .yes ∧ e.recorded check_1e8b5130c80e_31.act = .yes :=
  seen_iff check_1e8b5130c80e_31 e
example : tests check_1e8b5130c80e_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第四十六条（节选）　书面提出审查建议的，由常务委员会负责备案审查的工作机构接收、登记和研究。
办理事项与权限核对
-/
def check_8c311be551e7_46 : Rule :=
  ⟨"书面提出审查建议的，", "常务委员会", none, "负责备案审查的工作机构接收、登记和研究", false⟩
theorem rule_8c311be551e7_46 (e : Evidence) :
    review check_8c311be551e7_46 e = seen check_8c311be551e7_46 ↔
    e.scope check_8c311be551e7_46.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8c311be551e7_46.principal = .yes ∧ e.competent check_8c311be551e7_46.principal check_8c311be551e7_46.act = .yes ∧
    partnerStatus check_8c311be551e7_46 e = .yes ∧ e.recorded check_8c311be551e7_46.act = .yes :=
  seen_iff check_8c311be551e7_46 e
example : tests check_8c311be551e7_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第十二条（节选）　选举应设监票人和计票人，其人员由居民会议决定。
办理事项与权限核对
-/
def check_7c539404dc9a_12 : Rule :=
  ⟨"选举应设监票人和计票人，其人员", "居民会议", none, "决定", false⟩
theorem rule_7c539404dc9a_12 (e : Evidence) :
    review check_7c539404dc9a_12 e = seen check_7c539404dc9a_12 ↔
    e.scope check_7c539404dc9a_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7c539404dc9a_12.principal = .yes ∧ e.competent check_7c539404dc9a_12.principal check_7c539404dc9a_12.act = .yes ∧
    partnerStatus check_7c539404dc9a_12 e = .yes ∧ e.recorded check_7c539404dc9a_12.act = .yes :=
  seen_iff check_7c539404dc9a_12 e
example : tests check_7c539404dc9a_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第十三条（节选）　选举结果当场公布，报不设区的市或者市辖区、县民政部门备案，并颁发由省民政部门统一印制的《居民委员会成员当选证书》。
办理事项与权限核对
-/
def check_7c539404dc9a_13 : Rule :=
  ⟨"选举结果当场公布，报不设区的市或者市辖区、县民政部门备案，并颁发", "省民政部门", none, "统一印制的《居民委员会成员当选证书》", false⟩
theorem rule_7c539404dc9a_13 (e : Evidence) :
    review check_7c539404dc9a_13 e = seen check_7c539404dc9a_13 ↔
    e.scope check_7c539404dc9a_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7c539404dc9a_13.principal = .yes ∧ e.competent check_7c539404dc9a_13.principal check_7c539404dc9a_13.act = .yes ∧
    partnerStatus check_7c539404dc9a_13 e = .yes ∧ e.recorded check_7c539404dc9a_13.act = .yes :=
  seen_iff check_7c539404dc9a_13 e
example : tests check_7c539404dc9a_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第十四条（节选）　居民委员会的换届选举工作由省人民政府统一部署。
办理事项与权限核对
-/
def check_7c539404dc9a_14 : Rule :=
  ⟨"居民委员会的换届选举工作", "省人民政府", none, "统一部署", false⟩
theorem rule_7c539404dc9a_14 (e : Evidence) :
    review check_7c539404dc9a_14 e = seen check_7c539404dc9a_14 ↔
    e.scope check_7c539404dc9a_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7c539404dc9a_14.principal = .yes ∧ e.competent check_7c539404dc9a_14.principal check_7c539404dc9a_14.act = .yes ∧
    partnerStatus check_7c539404dc9a_14 e = .yes ∧ e.recorded check_7c539404dc9a_14.act = .yes :=
  seen_iff check_7c539404dc9a_14 e
example : tests check_7c539404dc9a_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第二十三条（节选）　居民委员会设若干居民小组，小组长由本组居民推选。
办理事项与权限核对
-/
def check_7c539404dc9a_23 : Rule :=
  ⟨"居民委员会设若干居民小组，小组长", "本组居民", none, "推选", false⟩
theorem rule_7c539404dc9a_23 (e : Evidence) :
    review check_7c539404dc9a_23 e = seen check_7c539404dc9a_23 ↔
    e.scope check_7c539404dc9a_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7c539404dc9a_23.principal = .yes ∧ e.competent check_7c539404dc9a_23.principal check_7c539404dc9a_23.act = .yes ∧
    partnerStatus check_7c539404dc9a_23 e = .yes ∧ e.recorded check_7c539404dc9a_23.act = .yes :=
  seen_iff check_7c539404dc9a_23 e
example : tests check_7c539404dc9a_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第十八条（节选）　村民小组组长由村民小组会议推选。
办理事项与权限核对
-/
def check_0b03233960e6_18 : Rule :=
  ⟨"村民小组组长", "村民小组会议", none, "推选", false⟩
theorem rule_0b03233960e6_18 (e : Evidence) :
    review check_0b03233960e6_18 e = seen check_0b03233960e6_18 ↔
    e.scope check_0b03233960e6_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0b03233960e6_18.principal = .yes ∧ e.competent check_0b03233960e6_18.principal check_0b03233960e6_18.act = .yes ∧
    partnerStatus check_0b03233960e6_18 e = .yes ∧ e.recorded check_0b03233960e6_18.act = .yes :=
  seen_iff check_0b03233960e6_18 e
example : tests check_0b03233960e6_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第六条（节选）　在开发、利用、节约、保护、管理水资源和防治水害等方面成绩显著的单位和个人，由人民政府给予表彰或者奖励。
办理事项与权限核对
-/
def check_417957edae3a_6 : Rule :=
  ⟨"在开发、利用、节约、保护、管理水资源和防治水害等方面成绩显著的单位和个人，", "人民政府", none, "给予表彰或者奖励", false⟩
theorem rule_417957edae3a_6 (e : Evidence) :
    review check_417957edae3a_6 e = seen check_417957edae3a_6 ↔
    e.scope check_417957edae3a_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_417957edae3a_6.principal = .yes ∧ e.competent check_417957edae3a_6.principal check_417957edae3a_6.act = .yes ∧
    partnerStatus check_417957edae3a_6 e = .yes ∧ e.recorded check_417957edae3a_6.act = .yes :=
  seen_iff check_417957edae3a_6 e
example : tests check_417957edae3a_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第三十二条（节选）　工程建设标准设计由省人民政府住房和城乡建设主管部门审查、批准。
办理事项与权限核对
-/
def check_35b941641280_32 : Rule :=
  ⟨"工程建设标准设计", "省人民政府住房和城乡建设主管部门", none, "审查、批准", false⟩
theorem rule_35b941641280_32 (e : Evidence) :
    review check_35b941641280_32 e = seen check_35b941641280_32 ↔
    e.scope check_35b941641280_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_35b941641280_32.principal = .yes ∧ e.competent check_35b941641280_32.principal check_35b941641280_32.act = .yes ∧
    partnerStatus check_35b941641280_32 e = .yes ∧ e.recorded check_35b941641280_32.act = .yes :=
  seen_iff check_35b941641280_32 e
example : tests check_35b941641280_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第十六条（节选）　参加选举的村民名单确定后，由村民选举委员会组织参加选举的村民推选村民代表会议的代表。
办理事项与权限核对
-/
def check_7844bf58a150_16 : Rule :=
  ⟨"参加选举的村民名单确定后，", "村民", none, "选举委员会组织参加选举的村民推选村民代表会议的代表", false⟩
theorem rule_7844bf58a150_16 (e : Evidence) :
    review check_7844bf58a150_16 e = seen check_7844bf58a150_16 ↔
    e.scope check_7844bf58a150_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7844bf58a150_16.principal = .yes ∧ e.competent check_7844bf58a150_16.principal check_7844bf58a150_16.act = .yes ∧
    partnerStatus check_7844bf58a150_16 e = .yes ∧ e.recorded check_7844bf58a150_16.act = .yes :=
  seen_iff check_7844bf58a150_16 e
example : tests check_7844bf58a150_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第二十二条（节选）　在近湖区内设置旅游景点、开辟旅游线路，须经保护局依照保护区总体规划审查同意后，由有关主管部门办理批准手续。
办理事项与权限核对
-/
def check_bed2be018281_22 : Rule :=
  ⟨"在近湖区内设置旅游景点、开辟旅游线路，须经保护局依照保护区总体规划审查同意后，", "有关主管部门", none, "办理批准手续", false⟩
theorem rule_bed2be018281_22 (e : Evidence) :
    review check_bed2be018281_22 e = seen check_bed2be018281_22 ↔
    e.scope check_bed2be018281_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_bed2be018281_22.principal = .yes ∧ e.competent check_bed2be018281_22.principal check_bed2be018281_22.act = .yes ∧
    partnerStatus check_bed2be018281_22 e = .yes ∧ e.recorded check_bed2be018281_22.act = .yes :=
  seen_iff check_bed2be018281_22 e
example : tests check_bed2be018281_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第二十二条（节选）　气候可行性论证项目的指导目录，由省气象主管机构会同省发展和改革等有关部门确定。
会同办理事项与权限核对
-/
def check_fa80754e2ce7_22 : Rule :=
  ⟨"气候可行性论证项目的指导目录，", "省气象主管机构", some "省发展和改革等有关部门", "确定", false⟩
theorem rule_fa80754e2ce7_22 (e : Evidence) :
    review check_fa80754e2ce7_22 e = seen check_fa80754e2ce7_22 ↔
    e.scope check_fa80754e2ce7_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fa80754e2ce7_22.principal = .yes ∧ e.competent check_fa80754e2ce7_22.principal check_fa80754e2ce7_22.act = .yes ∧
    partnerStatus check_fa80754e2ce7_22 e = .yes ∧ e.recorded check_fa80754e2ce7_22.act = .yes :=
  seen_iff check_fa80754e2ce7_22 e
example : tests check_fa80754e2ce7_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第二十三条（节选）　法律援助一般由申请人向其住所地或者经常居住地的县级司法行政机关所属的法律援助机构申请。
办理事项与权限核对
-/
def check_b04da6b8ebff_23 : Rule :=
  ⟨"法律援助一般", "申请人", none, "向其住所地或者经常居住地的县级司法行政机关所属的法律援助机构申请", false⟩
theorem rule_b04da6b8ebff_23 (e : Evidence) :
    review check_b04da6b8ebff_23 e = seen check_b04da6b8ebff_23 ↔
    e.scope check_b04da6b8ebff_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b04da6b8ebff_23.principal = .yes ∧ e.competent check_b04da6b8ebff_23.principal check_b04da6b8ebff_23.act = .yes ∧
    partnerStatus check_b04da6b8ebff_23 e = .yes ∧ e.recorded check_b04da6b8ebff_23.act = .yes :=
  seen_iff check_b04da6b8ebff_23 e
example : tests check_b04da6b8ebff_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第三十一条（节选）　超标粮食的定点收购主体由所在地的县级以上人民政府粮食和储备主管部门指定，并向社会公布。
办理事项与权限核对
-/
def check_48e77c1b2f4f_31 : Rule :=
  ⟨"超标粮食的定点收购主体", "所在地的县级以上人民政府粮食和储备主管部门", none, "指定，并向社会公布", false⟩
theorem rule_48e77c1b2f4f_31 (e : Evidence) :
    review check_48e77c1b2f4f_31 e = seen check_48e77c1b2f4f_31 ↔
    e.scope check_48e77c1b2f4f_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_48e77c1b2f4f_31.principal = .yes ∧ e.competent check_48e77c1b2f4f_31.principal check_48e77c1b2f4f_31.act = .yes ∧
    partnerStatus check_48e77c1b2f4f_31 e = .yes ∧ e.recorded check_48e77c1b2f4f_31.act = .yes :=
  seen_iff check_48e77c1b2f4f_31 e
example : tests check_48e77c1b2f4f_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016395966bbd4206
原文节选
第七条（节选）　宣誓仪式由地方各级监察委员会、人民法院、人民检察院分别组织。
办理事项与权限核对
-/
def check_8510047262ae_7 : Rule :=
  ⟨"宣誓仪式", "地方各级监察委员会、人民法院、人民检察院", none, "分别组织", false⟩
theorem rule_8510047262ae_7 (e : Evidence) :
    review check_8510047262ae_7 e = seen check_8510047262ae_7 ↔
    e.scope check_8510047262ae_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8510047262ae_7.principal = .yes ∧ e.competent check_8510047262ae_7.principal check_8510047262ae_7.act = .yes ∧
    partnerStatus check_8510047262ae_7 e = .yes ∧ e.recorded check_8510047262ae_7.act = .yes :=
  seen_iff check_8510047262ae_7 e
example : tests check_8510047262ae_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第七条（节选）　对绿化工作成绩显著的部门、单位和个人，由县级以上人民政府给予表彰和奖励。
办理事项与权限核对
-/
def check_7d0bac280339_7 : Rule :=
  ⟨"对绿化工作成绩显著的部门、单位和个人，", "县级以上人民政府", none, "给予表彰和奖励", false⟩
theorem rule_7d0bac280339_7 (e : Evidence) :
    review check_7d0bac280339_7 e = seen check_7d0bac280339_7 ↔
    e.scope check_7d0bac280339_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7d0bac280339_7.principal = .yes ∧ e.competent check_7d0bac280339_7.principal check_7d0bac280339_7.act = .yes ∧
    partnerStatus check_7d0bac280339_7 e = .yes ∧ e.recorded check_7d0bac280339_7.act = .yes :=
  seen_iff check_7d0bac280339_7 e
example : tests check_7d0bac280339_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第二十二条（节选）　绿化资金由财政部门和绿化委员会监督使用。
办理事项与权限核对
-/
def check_7d0bac280339_22 : Rule :=
  ⟨"绿化资金", "财政部门和绿化委员会", none, "监督使用", false⟩
theorem rule_7d0bac280339_22 (e : Evidence) :
    review check_7d0bac280339_22 e = seen check_7d0bac280339_22 ↔
    e.scope check_7d0bac280339_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7d0bac280339_22.principal = .yes ∧ e.competent check_7d0bac280339_22.principal check_7d0bac280339_22.act = .yes ∧
    partnerStatus check_7d0bac280339_22 e = .yes ∧ e.recorded check_7d0bac280339_22.act = .yes :=
  seen_iff check_7d0bac280339_22 e
example : tests check_7d0bac280339_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第四十三条（节选）　年综合能源消费总量三千吨标准煤以上五千吨标准煤以下的用能单位，由县级以上人民政府节能主管部门参照重点用能单位进行管理。
办理事项与权限核对
-/
def check_208942c30fe6_43 : Rule :=
  ⟨"年综合能源消费总量三千吨标准煤以上五千吨标准煤以下的用能单位，", "县级以上人民政府节能主管部门参照重点用能单位", none, "进行管理", false⟩
theorem rule_208942c30fe6_43 (e : Evidence) :
    review check_208942c30fe6_43 e = seen check_208942c30fe6_43 ↔
    e.scope check_208942c30fe6_43.context = .yes ∧ e.linked = .yes ∧
    e.actor check_208942c30fe6_43.principal = .yes ∧ e.competent check_208942c30fe6_43.principal check_208942c30fe6_43.act = .yes ∧
    partnerStatus check_208942c30fe6_43 e = .yes ∧ e.recorded check_208942c30fe6_43.act = .yes :=
  seen_iff check_208942c30fe6_43 e
example : tests check_208942c30fe6_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
