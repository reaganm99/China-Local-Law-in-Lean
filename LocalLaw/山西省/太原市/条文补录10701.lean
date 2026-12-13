import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《太原市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5
原文节选
第三条（节选）　市人民代表大会常务委员会讨论、决定重大事项，应当充分发扬民主，集体行使职权。
主语或事项与履行记录
-/
def check_946038493011_3 : Rule :=
  ⟨"市人民代表大会常务委员会讨论、决定重大事项，", .subject, "应当充分发扬民主，集体行使职权"⟩
theorem rule_946038493011_3 (e : Evidence) :
    review check_946038493011_3 e = .supports ↔ e.scope check_946038493011_3.lead = .yes ∧
      e.subject check_946038493011_3.lead = .yes ∧ frameMatches check_946038493011_3 e = .yes ∧ e.excepted = .no ∧
      found check_946038493011_3 e true = true ∧ found check_946038493011_3 e false = false :=
  support_iff check_946038493011_3 e
example : tests check_946038493011_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第十五条（节选）　图书馆、博物馆、科技馆、文化馆、美术馆、体育馆（场）等社会公共文化体育设施，以及历史文化古迹和革命纪念馆（地），应当对教师、学生实行优待。
主语或事项与履行记录
-/
def check_4a7065597de8_15 : Rule :=
  ⟨"图书馆、博物馆、科技馆、文化馆、美术馆、体育馆（场）等社会公共文化体育设施，以及历史文化古迹和革命纪念馆（地），", .subject, "应当对教师、学生实行优待"⟩
theorem rule_4a7065597de8_15 (e : Evidence) :
    review check_4a7065597de8_15 e = .supports ↔ e.scope check_4a7065597de8_15.lead = .yes ∧
      e.subject check_4a7065597de8_15.lead = .yes ∧ frameMatches check_4a7065597de8_15 e = .yes ∧ e.excepted = .no ∧
      found check_4a7065597de8_15 e true = true ∧ found check_4a7065597de8_15 e false = false :=
  support_iff check_4a7065597de8_15 e
example : tests check_4a7065597de8_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第二十六条（节选）　家庭应当根据条件为学生创造适宜的学习、生活环境。
主语或事项与履行记录
-/
def check_4a7065597de8_26 : Rule :=
  ⟨"家庭", .subject, "应当根据条件为学生创造适宜的学习、生活环境"⟩
theorem rule_4a7065597de8_26 (e : Evidence) :
    review check_4a7065597de8_26 e = .supports ↔ e.scope check_4a7065597de8_26.lead = .yes ∧
      e.subject check_4a7065597de8_26.lead = .yes ∧ frameMatches check_4a7065597de8_26 e = .yes ∧ e.excepted = .no ∧
      found check_4a7065597de8_26 e true = true ∧ found check_4a7065597de8_26 e false = false :=
  support_iff check_4a7065597de8_26 e
example : tests check_4a7065597de8_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第十一条（节选）　市、县（市、区）民政部门应当会同发改、规划、国土等部门，依据国民经济和社会发展总体规划、城市总体规划和土地利用总体规划，根据辖区人口、公共服务资源、养老服务需求等因素，编制养老服务设施布局专项规划，合理布局养老机构，确定养老机构配套建设标准。
主语或事项与履行记录
-/
def check_b05487710c02_11 : Rule :=
  ⟨"市、县（市、区）民政部门", .subject, "应当会同发改、规划、国土等部门，依据国民经济和社会发展总体规划、城市总体规划和土地利用总体规划，根据辖区人口、公共服务资源、养老服务需求等因素，编制养老服务设施布局专项规划，合理布局养老机构，确定养老机构配套建设标准"⟩
theorem rule_b05487710c02_11 (e : Evidence) :
    review check_b05487710c02_11 e = .supports ↔ e.scope check_b05487710c02_11.lead = .yes ∧
      e.subject check_b05487710c02_11.lead = .yes ∧ frameMatches check_b05487710c02_11 e = .yes ∧ e.excepted = .no ∧
      found check_b05487710c02_11 e true = true ∧ found check_b05487710c02_11 e false = false :=
  support_iff check_b05487710c02_11 e
set_option maxRecDepth 4096 in
example : tests check_b05487710c02_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第三十二条（节选）　在历史文化名镇、名村保护规划，传统村落保护发展规划和历史文化街区保护规划确定的建设控制地带和历史文化风貌区保护范围内，新建、改建、扩建建筑物、构筑物应当在高度、体量和色彩等方面与历史风貌相协调，符合保护规划确定的建设控制要求。
主语或事项与履行记录
-/
def check_0484d56bea63_32 : Rule :=
  ⟨"在历史文化名镇、名村保护规划，传统村落保护发展规划和历史文化街区保护规划确定的建设控制地带和历史文化风貌区保护范围内，新建、改建、扩建建筑物、构筑物", .subject, "应当在高度、体量和色彩等方面与历史风貌相协调，符合保护规划确定的建设控制要求"⟩
theorem rule_0484d56bea63_32 (e : Evidence) :
    review check_0484d56bea63_32 e = .supports ↔ e.scope check_0484d56bea63_32.lead = .yes ∧
      e.subject check_0484d56bea63_32.lead = .yes ∧ frameMatches check_0484d56bea63_32 e = .yes ∧ e.excepted = .no ∧
      found check_0484d56bea63_32 e true = true ∧ found check_0484d56bea63_32 e false = false :=
  support_iff check_0484d56bea63_32 e
example : tests check_0484d56bea63_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第九条（节选）　根据城市建设总体规划和商业网点发展规划，城市繁华地区的主要街道新建、改建临街楼房，其下层应当主要安排用于商业网点，现有临街非商业用房亦可逐步改做商业网点。
主语或事项与履行记录
-/
def check_8a78364c442b_9 : Rule :=
  ⟨"根据城市建设总体规划和商业网点发展规划，城市繁华地区的主要街道新建、改建临街楼房，其下层", .subject, "应当主要安排用于商业网点，现有临街非商业用房亦可逐步改做商业网点"⟩
theorem rule_8a78364c442b_9 (e : Evidence) :
    review check_8a78364c442b_9 e = .supports ↔ e.scope check_8a78364c442b_9.lead = .yes ∧
      e.subject check_8a78364c442b_9.lead = .yes ∧ frameMatches check_8a78364c442b_9 e = .yes ∧ e.excepted = .no ∧
      found check_8a78364c442b_9 e true = true ∧ found check_8a78364c442b_9 e false = false :=
  support_iff check_8a78364c442b_9 e
example : tests check_8a78364c442b_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第四十条（节选）　机关、团体、企业事业单位等驻社区单位应当利用自身条件，发挥各自优势，主动配合、支持所在居（村）民委员会开展工作，教育、引导和支持本单位职工积极参与社区治理。
主语或事项与履行记录
-/
def check_d8e921adfebe_40 : Rule :=
  ⟨"机关、团体、企业事业单位等驻社区单位", .subject, "应当利用自身条件，发挥各自优势，主动配合、支持所在居（村）民委员会开展工作，教育、引导和支持本单位职工积极参与社区治理"⟩
theorem rule_d8e921adfebe_40 (e : Evidence) :
    review check_d8e921adfebe_40 e = .supports ↔ e.scope check_d8e921adfebe_40.lead = .yes ∧
      e.subject check_d8e921adfebe_40.lead = .yes ∧ frameMatches check_d8e921adfebe_40 e = .yes ∧ e.excepted = .no ∧
      found check_d8e921adfebe_40 e true = true ∧ found check_d8e921adfebe_40 e false = false :=
  support_iff check_d8e921adfebe_40 e
example : tests check_d8e921adfebe_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第四十条（节选）　城市供水管道及其附属设施发生故障需要抢修时，可先行施工，并及时补办有关手续，有关部门应当给予配合，保证抢修及时进行。
办理场合与履行记录
-/
def check_ab59f7882512_40 : Rule :=
  ⟨"城市供水管道及其附属设施发生故障需要抢修时，可先行施工，并及时补办有关手续，有关部门", .event, "应当给予配合，保证抢修及时进行"⟩
theorem rule_ab59f7882512_40 (e : Evidence) :
    review check_ab59f7882512_40 e = .supports ↔ e.scope check_ab59f7882512_40.lead = .yes ∧
      e.subject check_ab59f7882512_40.lead = .yes ∧ frameMatches check_ab59f7882512_40 e = .yes ∧ e.excepted = .no ∧
      found check_ab59f7882512_40 e true = true ∧ found check_ab59f7882512_40 e false = false :=
  support_iff check_ab59f7882512_40 e
example : tests check_ab59f7882512_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第五十条（节选）　市地下管网综合信息管理系统应当与市数字化城市管理系统、智慧城市融合，实现互联互通，信息共享，提高城市综合管理水平。
主语或事项与履行记录
-/
def check_95e8e9156565_50 : Rule :=
  ⟨"市地下管网综合信息管理系统", .subject, "应当与市数字化城市管理系统、智慧城市融合，实现互联互通，信息共享，提高城市综合管理水平"⟩
theorem rule_95e8e9156565_50 (e : Evidence) :
    review check_95e8e9156565_50 e = .supports ↔ e.scope check_95e8e9156565_50.lead = .yes ∧
      e.subject check_95e8e9156565_50.lead = .yes ∧ frameMatches check_95e8e9156565_50 e = .yes ∧ e.excepted = .no ∧
      found check_95e8e9156565_50 e true = true ∧ found check_95e8e9156565_50 e false = false :=
  support_iff check_95e8e9156565_50 e
example : tests check_95e8e9156565_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第十条（节选）　编制城市总体规划和进行城市建设，应当控制和预留城市排水设施的规划用地。
主语或事项与履行记录
-/
def check_67c417e9b154_10 : Rule :=
  ⟨"编制城市总体规划和进行城市建设，", .subject, "应当控制和预留城市排水设施的规划用地"⟩
theorem rule_67c417e9b154_10 (e : Evidence) :
    review check_67c417e9b154_10 e = .supports ↔ e.scope check_67c417e9b154_10.lead = .yes ∧
      e.subject check_67c417e9b154_10.lead = .yes ∧ frameMatches check_67c417e9b154_10 e = .yes ∧ e.excepted = .no ∧
      found check_67c417e9b154_10 e true = true ∧ found check_67c417e9b154_10 e false = false :=
  support_iff check_67c417e9b154_10 e
example : tests check_67c417e9b154_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第十九条（节选）　建筑施工及其他临时用水，应当到城市节约用水主管部门办理用水许可手续。
主语或事项与履行记录
-/
def check_eb9b05a7743c_19 : Rule :=
  ⟨"建筑施工及其他临时用水，", .subject, "应当到城市节约用水主管部门办理用水许可手续"⟩
theorem rule_eb9b05a7743c_19 (e : Evidence) :
    review check_eb9b05a7743c_19 e = .supports ↔ e.scope check_eb9b05a7743c_19.lead = .yes ∧
      e.subject check_eb9b05a7743c_19.lead = .yes ∧ frameMatches check_eb9b05a7743c_19 e = .yes ∧ e.excepted = .no ∧
      found check_eb9b05a7743c_19 e true = true ∧ found check_eb9b05a7743c_19 e false = false :=
  support_iff check_eb9b05a7743c_19 e
example : tests check_eb9b05a7743c_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第十八条（节选）　城市新区开发和旧区改建应当有利于改善生态环境，有利于保护城市历史文化特色和文物古迹。
主语或事项与履行记录
-/
def check_177735afc76c_18 : Rule :=
  ⟨"城市新区开发和旧区改建", .subject, "应当有利于改善生态环境，有利于保护城市历史文化特色和文物古迹"⟩
theorem rule_177735afc76c_18 (e : Evidence) :
    review check_177735afc76c_18 e = .supports ↔ e.scope check_177735afc76c_18.lead = .yes ∧
      e.subject check_177735afc76c_18.lead = .yes ∧ frameMatches check_177735afc76c_18 e = .yes ∧ e.excepted = .no ∧
      found check_177735afc76c_18 e true = true ∧ found check_177735afc76c_18 e false = false :=
  support_iff check_177735afc76c_18 e
example : tests check_177735afc76c_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第五条（节选）　发展学前教育是政府、社会、家庭、学前教育机构的共同责任，应当坚持政府主导，社会参与，公办民办并举的原则。
主语或事项与履行记录
-/
def check_b700a3725558_5 : Rule :=
  ⟨"发展学前教育是政府、社会、家庭、学前教育机构的共同责任，", .subject, "应当坚持政府主导，社会参与，公办民办并举的原则"⟩
theorem rule_b700a3725558_5 (e : Evidence) :
    review check_b700a3725558_5 e = .supports ↔ e.scope check_b700a3725558_5.lead = .yes ∧
      e.subject check_b700a3725558_5.lead = .yes ∧ frameMatches check_b700a3725558_5 e = .yes ∧ e.excepted = .no ∧
      found check_b700a3725558_5 e true = true ∧ found check_b700a3725558_5 e false = false :=
  support_iff check_b700a3725558_5 e
example : tests check_b700a3725558_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文节选
第十五条（节选）　新建过境晋祠重点保护区的通讯、输电线路应当铺设地下管线。
主语或事项与履行记录
-/
def check_b1be7eda5f05_15 : Rule :=
  ⟨"新建过境晋祠重点保护区的通讯、输电线路", .subject, "应当铺设地下管线"⟩
theorem rule_b1be7eda5f05_15 (e : Evidence) :
    review check_b1be7eda5f05_15 e = .supports ↔ e.scope check_b1be7eda5f05_15.lead = .yes ∧
      e.subject check_b1be7eda5f05_15.lead = .yes ∧ frameMatches check_b1be7eda5f05_15 e = .yes ∧ e.excepted = .no ∧
      found check_b1be7eda5f05_15 e true = true ∧ found check_b1be7eda5f05_15 e false = false :=
  support_iff check_b1be7eda5f05_15 e
example : tests check_b1be7eda5f05_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第十一条（节选）　市、县（市、区）人民政府应当根据本行政区域内残疾人康复计划，按照省人民政府确定的标准安排日常康复经费。
主语或事项与履行记录
-/
def check_5adcd3d18e69_11 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当根据本行政区域内残疾人康复计划，按照省人民政府确定的标准安排日常康复经费"⟩
theorem rule_5adcd3d18e69_11 (e : Evidence) :
    review check_5adcd3d18e69_11 e = .supports ↔ e.scope check_5adcd3d18e69_11.lead = .yes ∧
      e.subject check_5adcd3d18e69_11.lead = .yes ∧ frameMatches check_5adcd3d18e69_11 e = .yes ∧ e.excepted = .no ∧
      found check_5adcd3d18e69_11 e true = true ∧ found check_5adcd3d18e69_11 e false = false :=
  support_iff check_5adcd3d18e69_11 e
example : tests check_5adcd3d18e69_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第八条（节选）　各级财政用于科技经费的增长幅度应当高于财政经常性收入的增长幅度。
主语或事项与履行记录
-/
def check_7aa0757f96b2_8 : Rule :=
  ⟨"各级财政用于科技经费的增长幅度", .subject, "应当高于财政经常性收入的增长幅度"⟩
theorem rule_7aa0757f96b2_8 (e : Evidence) :
    review check_7aa0757f96b2_8 e = .supports ↔ e.scope check_7aa0757f96b2_8.lead = .yes ∧
      e.subject check_7aa0757f96b2_8.lead = .yes ∧ frameMatches check_7aa0757f96b2_8 e = .yes ∧ e.excepted = .no ∧
      found check_7aa0757f96b2_8 e true = true ∧ found check_7aa0757f96b2_8 e false = false :=
  support_iff check_7aa0757f96b2_8 e
example : tests check_7aa0757f96b2_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第十九条（节选）　企事业单位从事技术转让、技术开发、技术咨询、技术服务以及新产品开发、中间试验和高新技术进口业务等，按国家有关规定减免的税金，应当全部用于科技投入。
主语或事项与履行记录
-/
def check_7aa0757f96b2_19 : Rule :=
  ⟨"企事业单位从事技术转让、技术开发、技术咨询、技术服务以及新产品开发、中间试验和高新技术进口业务等，按国家有关规定减免的税金，", .subject, "应当全部用于科技投入"⟩
theorem rule_7aa0757f96b2_19 (e : Evidence) :
    review check_7aa0757f96b2_19 e = .supports ↔ e.scope check_7aa0757f96b2_19.lead = .yes ∧
      e.subject check_7aa0757f96b2_19.lead = .yes ∧ frameMatches check_7aa0757f96b2_19 e = .yes ∧ e.excepted = .no ∧
      found check_7aa0757f96b2_19 e true = true ∧ found check_7aa0757f96b2_19 e false = false :=
  support_iff check_7aa0757f96b2_19 e
example : tests check_7aa0757f96b2_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第二十一条（节选）　承担重大科技项目的单位需要向社会集资，应当报经有关部门批准。
主语或事项与履行记录
-/
def check_7aa0757f96b2_21 : Rule :=
  ⟨"承担重大科技项目的单位需要向社会集资，", .subject, "应当报经有关部门批准"⟩
theorem rule_7aa0757f96b2_21 (e : Evidence) :
    review check_7aa0757f96b2_21 e = .supports ↔ e.scope check_7aa0757f96b2_21.lead = .yes ∧
      e.subject check_7aa0757f96b2_21.lead = .yes ∧ frameMatches check_7aa0757f96b2_21 e = .yes ∧ e.excepted = .no ∧
      found check_7aa0757f96b2_21 e true = true ∧ found check_7aa0757f96b2_21 e false = false :=
  support_iff check_7aa0757f96b2_21 e
example : tests check_7aa0757f96b2_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第二十五条（节选）　科技经费应当集中使用，保证重点，充分发挥资金效益。
主语或事项与履行记录
-/
def check_7aa0757f96b2_25 : Rule :=
  ⟨"科技经费", .subject, "应当集中使用，保证重点，充分发挥资金效益"⟩
theorem rule_7aa0757f96b2_25 (e : Evidence) :
    review check_7aa0757f96b2_25 e = .supports ↔ e.scope check_7aa0757f96b2_25.lead = .yes ∧
      e.subject check_7aa0757f96b2_25.lead = .yes ∧ frameMatches check_7aa0757f96b2_25 e = .yes ∧ e.excepted = .no ∧
      found check_7aa0757f96b2_25 e true = true ∧ found check_7aa0757f96b2_25 e false = false :=
  support_iff check_7aa0757f96b2_25 e
example : tests check_7aa0757f96b2_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第二十八条（节选）　重大科技项目的立项应当引入竞争机制，实行公开招标。
主语或事项与履行记录
-/
def check_7aa0757f96b2_28 : Rule :=
  ⟨"重大科技项目的立项", .subject, "应当引入竞争机制，实行公开招标"⟩
theorem rule_7aa0757f96b2_28 (e : Evidence) :
    review check_7aa0757f96b2_28 e = .supports ↔ e.scope check_7aa0757f96b2_28.lead = .yes ∧
      e.subject check_7aa0757f96b2_28.lead = .yes ∧ frameMatches check_7aa0757f96b2_28 e = .yes ∧ e.excepted = .no ∧
      found check_7aa0757f96b2_28 e true = true ∧ found check_7aa0757f96b2_28 e false = false :=
  support_iff check_7aa0757f96b2_28 e
example : tests check_7aa0757f96b2_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第三十七条（节选）　市、县（市、区）人民政府每年应当向同级人民代表大会或者常务委员会报告科技经费投入与使用管理的情况。
主语或事项与履行记录
-/
def check_7aa0757f96b2_37 : Rule :=
  ⟨"市、县（市、区）人民政府每年", .subject, "应当向同级人民代表大会或者常务委员会报告科技经费投入与使用管理的情况"⟩
theorem rule_7aa0757f96b2_37 (e : Evidence) :
    review check_7aa0757f96b2_37 e = .supports ↔ e.scope check_7aa0757f96b2_37.lead = .yes ∧
      e.subject check_7aa0757f96b2_37.lead = .yes ∧ frameMatches check_7aa0757f96b2_37 e = .yes ∧ e.excepted = .no ∧
      found check_7aa0757f96b2_37 e true = true ∧ found check_7aa0757f96b2_37 e false = false :=
  support_iff check_7aa0757f96b2_37 e
example : tests check_7aa0757f96b2_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第十八条（节选）　起草法规草案，应当针对问题深入调查研究，广泛听取意见，遵循立法技术规范，提高法规草案质量。
主语或事项与履行记录
-/
def check_ed9f88aacf0d_18 : Rule :=
  ⟨"起草法规草案，", .subject, "应当针对问题深入调查研究，广泛听取意见，遵循立法技术规范，提高法规草案质量"⟩
theorem rule_ed9f88aacf0d_18 (e : Evidence) :
    review check_ed9f88aacf0d_18 e = .supports ↔ e.scope check_ed9f88aacf0d_18.lead = .yes ∧
      e.subject check_ed9f88aacf0d_18.lead = .yes ∧ frameMatches check_ed9f88aacf0d_18 e = .yes ∧ e.excepted = .no ∧
      found check_ed9f88aacf0d_18 e true = true ∧ found check_ed9f88aacf0d_18 e false = false :=
  support_iff check_ed9f88aacf0d_18 e
example : tests check_ed9f88aacf0d_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
