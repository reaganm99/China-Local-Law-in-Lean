import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《河南省义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0149d896ae4
原文节选
第六条（节选）　凡居住在本省行政区域内的公民，男性十八至六十周岁，女性十八至五十五周岁，除丧失劳动能力者外，均应参加义务植树。
单字义务词与主语或事项与履行记录
-/
def check_cc9f9c34a959_6 : Rule :=
  ⟨"凡居住在本省行政区域内的公民，男性十八至六十周岁，女性十八至五十五周岁，除丧失劳动能力者外，均", .subject, "应参加义务植树"⟩
theorem rule_cc9f9c34a959_6 (e : Evidence) :
    review check_cc9f9c34a959_6 e = .supports ↔ e.scope check_cc9f9c34a959_6.lead = .yes ∧
      e.subject check_cc9f9c34a959_6.lead = .yes ∧ frameMatches check_cc9f9c34a959_6 e = .yes ∧ e.excepted = .no ∧
      found check_cc9f9c34a959_6 e true = true ∧ found check_cc9f9c34a959_6 e false = false :=
  support_iff check_cc9f9c34a959_6 e
example : tests check_cc9f9c34a959_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第五条（节选）　各级人民政府应加强对公路事业的领导，把公路事业纳入国民经济和社会发展计划，并采取扶持政策，鼓励和支持发展公路事业。
单字义务词与主语或事项与履行记录
-/
def check_23b4da955db5_5 : Rule :=
  ⟨"各级人民政府", .subject, "应加强对公路事业的领导，把公路事业纳入国民经济和社会发展计划，并采取扶持政策，鼓励和支持发展公路事业"⟩
theorem rule_23b4da955db5_5 (e : Evidence) :
    review check_23b4da955db5_5 e = .supports ↔ e.scope check_23b4da955db5_5.lead = .yes ∧
      e.subject check_23b4da955db5_5.lead = .yes ∧ frameMatches check_23b4da955db5_5 e = .yes ∧ e.excepted = .no ∧
      found check_23b4da955db5_5 e true = true ∧ found check_23b4da955db5_5 e false = false :=
  support_iff check_23b4da955db5_5 e
example : tests check_23b4da955db5_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第八条（节选）　集中视察之前，各级人民代表大会常务委员会和乡（镇）人民代表大会主席团应组织代表学习有关法律、法规和文件。
单字义务词与办理场合与履行记录
-/
def check_79487aff9e8d_8 : Rule :=
  ⟨"集中视察之前，各级人民代表大会常务委员会和乡（镇）人民代表大会主席团", .event, "应组织代表学习有关法律、法规和文件"⟩
theorem rule_79487aff9e8d_8 (e : Evidence) :
    review check_79487aff9e8d_8 e = .supports ↔ e.scope check_79487aff9e8d_8.lead = .yes ∧
      e.subject check_79487aff9e8d_8.lead = .yes ∧ frameMatches check_79487aff9e8d_8 e = .yes ∧ e.excepted = .no ∧
      found check_79487aff9e8d_8 e true = true ∧ found check_79487aff9e8d_8 e false = false :=
  support_iff check_79487aff9e8d_8 e
example : tests check_79487aff9e8d_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第九条（节选）　地方铁路运输企业应加强职工教育，提高职工业务素质，严格劳动纪律，关心职工生活，改善劳动条件，保障安全生产。
单字义务词与主语或事项与履行记录
-/
def check_0a94fb1f6351_9 : Rule :=
  ⟨"地方铁路运输企业", .subject, "应加强职工教育，提高职工业务素质，严格劳动纪律，关心职工生活，改善劳动条件，保障安全生产"⟩
theorem rule_0a94fb1f6351_9 (e : Evidence) :
    review check_0a94fb1f6351_9 e = .supports ↔ e.scope check_0a94fb1f6351_9.lead = .yes ∧
      e.subject check_0a94fb1f6351_9.lead = .yes ∧ frameMatches check_0a94fb1f6351_9 e = .yes ∧ e.excepted = .no ∧
      found check_0a94fb1f6351_9 e true = true ∧ found check_0a94fb1f6351_9 e false = false :=
  support_iff check_0a94fb1f6351_9 e
example : tests check_0a94fb1f6351_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第七条（节选）　土地使用权和地上建筑物、其他附着物出让、转让、抵押、补偿价格，须经具备中介服务资质的评估机构评估。
单字义务词与主语或事项与履行记录
-/
def check_169e13b00238_7 : Rule :=
  ⟨"土地使用权和地上建筑物、其他附着物出让、转让、抵押、补偿价格，", .subject, "须经具备中介服务资质的评估机构评估"⟩
theorem rule_169e13b00238_7 (e : Evidence) :
    review check_169e13b00238_7 e = .supports ↔ e.scope check_169e13b00238_7.lead = .yes ∧
      e.subject check_169e13b00238_7.lead = .yes ∧ frameMatches check_169e13b00238_7 e = .yes ∧ e.excepted = .no ∧
      found check_169e13b00238_7 e true = true ∧ found check_169e13b00238_7 e false = false :=
  support_iff check_169e13b00238_7 e
example : tests check_169e13b00238_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第二十七条（节选）　以共有的土地使用权进行转让，须事先经其他共有人书面同意；
单字义务词与主语或事项与履行记录
-/
def check_169e13b00238_27 : Rule :=
  ⟨"以共有的土地使用权进行转让，", .subject, "须事先经其他共有人书面同意"⟩
theorem rule_169e13b00238_27 (e : Evidence) :
    review check_169e13b00238_27 e = .supports ↔ e.scope check_169e13b00238_27.lead = .yes ∧
      e.subject check_169e13b00238_27.lead = .yes ∧ frameMatches check_169e13b00238_27 e = .yes ∧ e.excepted = .no ∧
      found check_169e13b00238_27 e true = true ∧ found check_169e13b00238_27 e false = false :=
  support_iff check_169e13b00238_27 e
example : tests check_169e13b00238_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第十六条（节选）　国家和省对农业的投资应优先用于基本农田保护区内农业的发展。
单字义务词与主语或事项与履行记录
-/
def check_f35c2731f1ab_16 : Rule :=
  ⟨"国家和省对农业的投资", .subject, "应优先用于基本农田保护区内农业的发展"⟩
theorem rule_f35c2731f1ab_16 (e : Evidence) :
    review check_f35c2731f1ab_16 e = .supports ↔ e.scope check_f35c2731f1ab_16.lead = .yes ∧
      e.subject check_f35c2731f1ab_16.lead = .yes ∧ frameMatches check_f35c2731f1ab_16 e = .yes ∧ e.excepted = .no ∧
      found check_f35c2731f1ab_16 e true = true ∧ found check_f35c2731f1ab_16 e false = false :=
  support_iff check_f35c2731f1ab_16 e
example : tests check_f35c2731f1ab_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第十四条（节选）　台湾同胞投资者所需土地、水、电、热、气，办理通讯、运输业务，有关部门或单位应优先安排，收费标准与本省同行业企业相同。
单字义务词与主语或事项与履行记录
-/
def check_2ff30bc3e53e_14 : Rule :=
  ⟨"台湾同胞投资者所需土地、水、电、热、气，办理通讯、运输业务，有关部门或单位", .subject, "应优先安排，收费标准与本省同行业企业相同"⟩
theorem rule_2ff30bc3e53e_14 (e : Evidence) :
    review check_2ff30bc3e53e_14 e = .supports ↔ e.scope check_2ff30bc3e53e_14.lead = .yes ∧
      e.subject check_2ff30bc3e53e_14.lead = .yes ∧ frameMatches check_2ff30bc3e53e_14 e = .yes ∧ e.excepted = .no ∧
      found check_2ff30bc3e53e_14 e true = true ∧ found check_2ff30bc3e53e_14 e false = false :=
  support_iff check_2ff30bc3e53e_14 e
example : tests check_2ff30bc3e53e_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第十五条（节选）　台湾同胞投资者兴办的水、电、热、气等公用事业项目，在具备生产条件后，有关主管部门应积极支持其产品进入市场。
单字义务词与办理场合与履行记录
-/
def check_2ff30bc3e53e_15 : Rule :=
  ⟨"台湾同胞投资者兴办的水、电、热、气等公用事业项目，在具备生产条件后，有关主管部门", .event, "应积极支持其产品进入市场"⟩
theorem rule_2ff30bc3e53e_15 (e : Evidence) :
    review check_2ff30bc3e53e_15 e = .supports ↔ e.scope check_2ff30bc3e53e_15.lead = .yes ∧
      e.subject check_2ff30bc3e53e_15.lead = .yes ∧ frameMatches check_2ff30bc3e53e_15 e = .yes ∧ e.excepted = .no ∧
      found check_2ff30bc3e53e_15 e true = true ∧ found check_2ff30bc3e53e_15 e false = false :=
  support_iff check_2ff30bc3e53e_15 e
example : tests check_2ff30bc3e53e_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第十六条（节选）　台湾同胞投资企业在生产和经营过程中所需的资金，在同等条件下银行应优先贷款。
单字义务词与办理场合与履行记录
-/
def check_2ff30bc3e53e_16 : Rule :=
  ⟨"台湾同胞投资企业在生产和经营过程中所需的资金，在同等条件下银行", .event, "应优先贷款"⟩
theorem rule_2ff30bc3e53e_16 (e : Evidence) :
    review check_2ff30bc3e53e_16 e = .supports ↔ e.scope check_2ff30bc3e53e_16.lead = .yes ∧
      e.subject check_2ff30bc3e53e_16.lead = .yes ∧ frameMatches check_2ff30bc3e53e_16 e = .yes ∧ e.excepted = .no ∧
      found check_2ff30bc3e53e_16 e true = true ∧ found check_2ff30bc3e53e_16 e false = false :=
  support_iff check_2ff30bc3e53e_16 e
example : tests check_2ff30bc3e53e_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第十二条（节选）　本省境内的机关、团体、企业事业单位及其他组织和公民均应遵守本办法。
单字义务词与主语或事项与履行记录
-/
def check_69a281abd2c7_12 : Rule :=
  ⟨"本省境内的机关、团体、企业事业单位及其他组织和公民均", .subject, "应遵守本办法"⟩
theorem rule_69a281abd2c7_12 (e : Evidence) :
    review check_69a281abd2c7_12 e = .supports ↔ e.scope check_69a281abd2c7_12.lead = .yes ∧
      e.subject check_69a281abd2c7_12.lead = .yes ∧ frameMatches check_69a281abd2c7_12 e = .yes ∧ e.excepted = .no ∧
      found check_69a281abd2c7_12 e true = true ∧ found check_69a281abd2c7_12 e false = false :=
  support_iff check_69a281abd2c7_12 e
example : tests check_69a281abd2c7_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第九条（节选）　修改规划，应经原批准机关批准。
单字义务词与主语或事项与履行记录
-/
def check_3241d34b8d9a_9 : Rule :=
  ⟨"修改规划，", .subject, "应经原批准机关批准"⟩
theorem rule_3241d34b8d9a_9 (e : Evidence) :
    review check_3241d34b8d9a_9 e = .supports ↔ e.scope check_3241d34b8d9a_9.lead = .yes ∧
      e.subject check_3241d34b8d9a_9.lead = .yes ∧ frameMatches check_3241d34b8d9a_9 e = .yes ∧ e.excepted = .no ∧
      found check_3241d34b8d9a_9 e true = true ∧ found check_3241d34b8d9a_9 e false = false :=
  support_iff check_3241d34b8d9a_9 e
example : tests check_3241d34b8d9a_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第十一条（节选）　矿山建设工程验收投产前两个月，应向参加设计审查的劳动行政主管部门报送矿山安全设施完成情况、矿山建设工程施工和试生产期间对有害物质的检测数据、地质变化情况、矿山安全设施的质量和可靠性综合评价等资料。
单字义务词与主语或事项与履行记录
-/
def check_6ecc53321c72_11 : Rule :=
  ⟨"矿山建设工程验收投产前两个月，", .subject, "应向参加设计审查的劳动行政主管部门报送矿山安全设施完成情况、矿山建设工程施工和试生产期间对有害物质的检测数据、地质变化情况、矿山安全设施的质量和可靠性综合评价等资料"⟩
theorem rule_6ecc53321c72_11 (e : Evidence) :
    review check_6ecc53321c72_11 e = .supports ↔ e.scope check_6ecc53321c72_11.lead = .yes ∧
      e.subject check_6ecc53321c72_11.lead = .yes ∧ frameMatches check_6ecc53321c72_11 e = .yes ∧ e.excepted = .no ∧
      found check_6ecc53321c72_11 e true = true ∧ found check_6ecc53321c72_11 e false = false :=
  support_iff check_6ecc53321c72_11 e
example : tests check_6ecc53321c72_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第三十二条（节选）　采矿权申请人办理采矿登记手续，应按国家规定缴纳登记费。
单字义务词与主语或事项与履行记录
-/
def check_82a48a07c49f_32 : Rule :=
  ⟨"采矿权申请人办理采矿登记手续，", .subject, "应按国家规定缴纳登记费"⟩
theorem rule_82a48a07c49f_32 (e : Evidence) :
    review check_82a48a07c49f_32 e = .supports ↔ e.scope check_82a48a07c49f_32.lead = .yes ∧
      e.subject check_82a48a07c49f_32.lead = .yes ∧ frameMatches check_82a48a07c49f_32 e = .yes ∧ e.excepted = .no ∧
      found check_82a48a07c49f_32 e true = true ∧ found check_82a48a07c49f_32 e false = false :=
  support_iff check_82a48a07c49f_32 e
example : tests check_82a48a07c49f_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第二条（节选）　在本省行政区域内从事技术贸易活动的公民、法人和其他组织，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_d08c58887238_2 : Rule :=
  ⟨"在本省行政区域内从事技术贸易活动的公民、法人和其他组织，均", .subject, "应遵守本条例"⟩
theorem rule_d08c58887238_2 (e : Evidence) :
    review check_d08c58887238_2 e = .supports ↔ e.scope check_d08c58887238_2.lead = .yes ∧
      e.subject check_d08c58887238_2.lead = .yes ∧ frameMatches check_d08c58887238_2 e = .yes ∧ e.excepted = .no ∧
      found check_d08c58887238_2 e true = true ∧ found check_d08c58887238_2 e false = false :=
  support_iff check_d08c58887238_2 e
example : tests check_d08c58887238_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第二十一条（节选）　公民、法人和其他组织获得技术贸易收入，应向税务部门进行纳税申报，依法纳税。
单字义务词与主语或事项与履行记录
-/
def check_d08c58887238_21 : Rule :=
  ⟨"公民、法人和其他组织获得技术贸易收入，", .subject, "应向税务部门进行纳税申报，依法纳税"⟩
theorem rule_d08c58887238_21 (e : Evidence) :
    review check_d08c58887238_21 e = .supports ↔ e.scope check_d08c58887238_21.lead = .yes ∧
      e.subject check_d08c58887238_21.lead = .yes ∧ frameMatches check_d08c58887238_21 e = .yes ∧ e.excepted = .no ∧
      found check_d08c58887238_21 e true = true ∧ found check_d08c58887238_21 e false = false :=
  support_iff check_d08c58887238_21 e
example : tests check_d08c58887238_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第四条（节选）　有关行政管理部门、社会团体、部队、企业、事业单位、居（村）民委员会应协助公安机关做好暂住人口治安管理工作。
单字义务词与主语或事项与履行记录
-/
def check_97a24fc89460_4 : Rule :=
  ⟨"有关行政管理部门、社会团体、部队、企业、事业单位、居（村）民委员会", .subject, "应协助公安机关做好暂住人口治安管理工作"⟩
theorem rule_97a24fc89460_4 (e : Evidence) :
    review check_97a24fc89460_4 e = .supports ↔ e.scope check_97a24fc89460_4.lead = .yes ∧
      e.subject check_97a24fc89460_4.lead = .yes ∧ frameMatches check_97a24fc89460_4 e = .yes ∧ e.excepted = .no ∧
      found check_97a24fc89460_4 e true = true ∧ found check_97a24fc89460_4 e false = false :=
  support_iff check_97a24fc89460_4 e
example : tests check_97a24fc89460_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第十一条（节选）　暂住人口离开暂住地，应到发证机关办理注销手续。
单字义务词与主语或事项与履行记录
-/
def check_97a24fc89460_11 : Rule :=
  ⟨"暂住人口离开暂住地，", .subject, "应到发证机关办理注销手续"⟩
theorem rule_97a24fc89460_11 (e : Evidence) :
    review check_97a24fc89460_11 e = .supports ↔ e.scope check_97a24fc89460_11.lead = .yes ∧
      e.subject check_97a24fc89460_11.lead = .yes ∧ frameMatches check_97a24fc89460_11 e = .yes ∧ e.excepted = .no ∧
      found check_97a24fc89460_11 e true = true ∧ found check_97a24fc89460_11 e false = false :=
  support_iff check_97a24fc89460_11 e
example : tests check_97a24fc89460_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第十五条（节选）　划为火葬区而未建火葬场的县（市），应将火葬场的建设纳入基本建设计划，限期建成。
单字义务词与主语或事项与履行记录
-/
def check_64bafba1d763_15 : Rule :=
  ⟨"划为火葬区而未建火葬场的县（市），", .subject, "应将火葬场的建设纳入基本建设计划，限期建成"⟩
theorem rule_64bafba1d763_15 (e : Evidence) :
    review check_64bafba1d763_15 e = .supports ↔ e.scope check_64bafba1d763_15.lead = .yes ∧
      e.subject check_64bafba1d763_15.lead = .yes ∧ frameMatches check_64bafba1d763_15 e = .yes ∧ e.excepted = .no ∧
      found check_64bafba1d763_15 e true = true ∧ found check_64bafba1d763_15 e false = false :=
  support_iff check_64bafba1d763_15 e
example : tests check_64bafba1d763_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第二十条（节选）　遗体火化后，殡仪馆应向丧事承办人出具火化证明。
单字义务词与办理场合与履行记录
-/
def check_64bafba1d763_20 : Rule :=
  ⟨"遗体火化后，殡仪馆", .event, "应向丧事承办人出具火化证明"⟩
theorem rule_64bafba1d763_20 (e : Evidence) :
    review check_64bafba1d763_20 e = .supports ↔ e.scope check_64bafba1d763_20.lead = .yes ∧
      e.subject check_64bafba1d763_20.lead = .yes ∧ frameMatches check_64bafba1d763_20 e = .yes ∧ e.excepted = .no ∧
      found check_64bafba1d763_20 e true = true ∧ found check_64bafba1d763_20 e false = false :=
  support_iff check_64bafba1d763_20 e
example : tests check_64bafba1d763_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第二十九条（节选）　土葬区的人民政府应制定推行火葬的具体规划，创造条件，逐步推行火葬。
单字义务词与主语或事项与履行记录
-/
def check_64bafba1d763_29 : Rule :=
  ⟨"土葬区的人民政府", .subject, "应制定推行火葬的具体规划，创造条件，逐步推行火葬"⟩
theorem rule_64bafba1d763_29 (e : Evidence) :
    review check_64bafba1d763_29 e = .supports ↔ e.scope check_64bafba1d763_29.lead = .yes ∧
      e.subject check_64bafba1d763_29.lead = .yes ∧ frameMatches check_64bafba1d763_29 e = .yes ∧ e.excepted = .no ∧
      found check_64bafba1d763_29 e true = true ∧ found check_64bafba1d763_29 e false = false :=
  support_iff check_64bafba1d763_29 e
example : tests check_64bafba1d763_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第五条（节选）　凡在本省行政区域内的国家机关、社会团体、部队、企业事业单位以及其他组织和公民，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_e2026acef7d8_5 : Rule :=
  ⟨"凡在本省行政区域内的国家机关、社会团体、部队、企业事业单位以及其他组织和公民，均", .subject, "应遵守本条例"⟩
theorem rule_e2026acef7d8_5 (e : Evidence) :
    review check_e2026acef7d8_5 e = .supports ↔ e.scope check_e2026acef7d8_5.lead = .yes ∧
      e.subject check_e2026acef7d8_5.lead = .yes ∧ frameMatches check_e2026acef7d8_5 e = .yes ∧ e.excepted = .no ∧
      found check_e2026acef7d8_5 e true = true ∧ found check_e2026acef7d8_5 e false = false :=
  support_iff check_e2026acef7d8_5 e
example : tests check_e2026acef7d8_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第三十一条（节选）　从事婚前医学检查的医疗保健机构和人员，须经县级卫生行政部门许可。
单字义务词与主语或事项与履行记录
-/
def check_e2026acef7d8_31 : Rule :=
  ⟨"从事婚前医学检查的医疗保健机构和人员，", .subject, "须经县级卫生行政部门许可"⟩
theorem rule_e2026acef7d8_31 (e : Evidence) :
    review check_e2026acef7d8_31 e = .supports ↔ e.scope check_e2026acef7d8_31.lead = .yes ∧
      e.subject check_e2026acef7d8_31.lead = .yes ∧ frameMatches check_e2026acef7d8_31 e = .yes ∧ e.excepted = .no ∧
      found check_e2026acef7d8_31 e true = true ∧ found check_e2026acef7d8_31 e false = false :=
  support_iff check_e2026acef7d8_31 e
example : tests check_e2026acef7d8_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第八条（节选）　本省行政区域内的单位和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_7c426a115fcb_8 : Rule :=
  ⟨"本省行政区域内的单位和个人，均", .subject, "应遵守本条例"⟩
theorem rule_7c426a115fcb_8 (e : Evidence) :
    review check_7c426a115fcb_8 e = .supports ↔ e.scope check_7c426a115fcb_8.lead = .yes ∧
      e.subject check_7c426a115fcb_8.lead = .yes ∧ frameMatches check_7c426a115fcb_8 e = .yes ∧ e.excepted = .no ∧
      found check_7c426a115fcb_8 e true = true ∧ found check_7c426a115fcb_8 e false = false :=
  support_iff check_7c426a115fcb_8 e
example : tests check_7c426a115fcb_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第十六条（节选）　国家工作人员参与赌博的，公安机关查处后应通知其所在单位。
单字义务词与前件与履行记录
-/
def check_0c0869e07a9b_16 : Rule :=
  ⟨"国家工作人员参与赌博的，公安机关查处后", .condition, "应通知其所在单位"⟩
theorem rule_0c0869e07a9b_16 (e : Evidence) :
    review check_0c0869e07a9b_16 e = .supports ↔ e.scope check_0c0869e07a9b_16.lead = .yes ∧
      e.subject check_0c0869e07a9b_16.lead = .yes ∧ frameMatches check_0c0869e07a9b_16 e = .yes ∧ e.excepted = .no ∧
      found check_0c0869e07a9b_16 e true = true ∧ found check_0c0869e07a9b_16 e false = false :=
  support_iff check_0c0869e07a9b_16 e
example : tests check_0c0869e07a9b_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第四十六条（节选）　经省人民政府授权部门审定的农作物新品种，销售单位应在一定年限内从销售总额中逐年提取一定比例的金额返还给完成科学技术成果的单位，主要用于研究开发的再投入，并从中提取适当比例用于奖励对研究选育新品种做出贡献的科学技术工作者。
单字义务词与主语或事项与履行记录
-/
def check_5f8c0b41b568_46 : Rule :=
  ⟨"经省人民政府授权部门审定的农作物新品种，销售单位", .subject, "应在一定年限内从销售总额中逐年提取一定比例的金额返还给完成科学技术成果的单位，主要用于研究开发的再投入，并从中提取适当比例用于奖励对研究选育新品种做出贡献的科学技术工作者"⟩
theorem rule_5f8c0b41b568_46 (e : Evidence) :
    review check_5f8c0b41b568_46 e = .supports ↔ e.scope check_5f8c0b41b568_46.lead = .yes ∧
      e.subject check_5f8c0b41b568_46.lead = .yes ∧ frameMatches check_5f8c0b41b568_46 e = .yes ∧ e.excepted = .no ∧
      found check_5f8c0b41b568_46 e true = true ∧ found check_5f8c0b41b568_46 e false = false :=
  support_iff check_5f8c0b41b568_46 e
example : tests check_5f8c0b41b568_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
