import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第十条（节选）　对列入上海口岸开放规划的港口、机场、车站等建设工程，口岸现场查验设施应当与主体工程统一规划、统一设计、统一投资和统一建设。
主语或事项与履行记录
-/
def check_762eb46939fe_10 : Rule :=
  ⟨"对列入上海口岸开放规划的港口、机场、车站等建设工程，口岸现场查验设施", .subject, "应当与主体工程统一规划、统一设计、统一投资和统一建设"⟩
theorem rule_762eb46939fe_10 (e : Evidence) :
    review check_762eb46939fe_10 e = .supports ↔ e.scope check_762eb46939fe_10.lead = .yes ∧
      e.subject check_762eb46939fe_10.lead = .yes ∧ frameMatches check_762eb46939fe_10 e = .yes ∧ e.excepted = .no ∧
      found check_762eb46939fe_10 e true = true ∧ found check_762eb46939fe_10 e false = false :=
  support_iff check_762eb46939fe_10 e
example : tests check_762eb46939fe_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第七条（节选）　本市应当加强与长江三角洲区域和其他省市校外实践教育工作交流合作，推进资源开发共享和信息互联互通，协同开展校外实践教育。
主语或事项与履行记录
-/
def check_528fa7c693c3_7 : Rule :=
  ⟨"本市", .subject, "应当加强与长江三角洲区域和其他省市校外实践教育工作交流合作，推进资源开发共享和信息互联互通，协同开展校外实践教育"⟩
theorem rule_528fa7c693c3_7 (e : Evidence) :
    review check_528fa7c693c3_7 e = .supports ↔ e.scope check_528fa7c693c3_7.lead = .yes ∧
      e.subject check_528fa7c693c3_7.lead = .yes ∧ frameMatches check_528fa7c693c3_7 e = .yes ∧ e.excepted = .no ∧
      found check_528fa7c693c3_7 e true = true ∧ found check_528fa7c693c3_7 e false = false :=
  support_iff check_528fa7c693c3_7 e
example : tests check_528fa7c693c3_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第四十二条（节选）　各级人民政府应当拓展新时代文明实践中心建设，丰富农民精神文化生活，支持开展文明村镇、文明家庭等群众性精神文明创建活动，推动移风易俗，提倡孝老爱亲、勤俭节约、诚实守信等，建设文明乡村。
主语或事项与履行记录
-/
def check_94f4eb59eabd_42 : Rule :=
  ⟨"各级人民政府", .subject, "应当拓展新时代文明实践中心建设，丰富农民精神文化生活，支持开展文明村镇、文明家庭等群众性精神文明创建活动，推动移风易俗，提倡孝老爱亲、勤俭节约、诚实守信等，建设文明乡村"⟩
theorem rule_94f4eb59eabd_42 (e : Evidence) :
    review check_94f4eb59eabd_42 e = .supports ↔ e.scope check_94f4eb59eabd_42.lead = .yes ∧
      e.subject check_94f4eb59eabd_42.lead = .yes ∧ frameMatches check_94f4eb59eabd_42 e = .yes ∧ e.excepted = .no ∧
      found check_94f4eb59eabd_42 e true = true ∧ found check_94f4eb59eabd_42 e false = false :=
  support_iff check_94f4eb59eabd_42 e
example : tests check_94f4eb59eabd_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第三条（节选）　生产者、销售者是产品质量的责任主体，应当依法从事产品生产、销售活动，诚信经营，对社会和公众负责，接受行政监督和社会监督。
主语或事项与履行记录
-/
def check_2515c7d45b79_3 : Rule :=
  ⟨"生产者、销售者是产品质量的责任主体，", .subject, "应当依法从事产品生产、销售活动，诚信经营，对社会和公众负责，接受行政监督和社会监督"⟩
theorem rule_2515c7d45b79_3 (e : Evidence) :
    review check_2515c7d45b79_3 e = .supports ↔ e.scope check_2515c7d45b79_3.lead = .yes ∧
      e.subject check_2515c7d45b79_3.lead = .yes ∧ frameMatches check_2515c7d45b79_3 e = .yes ∧ e.excepted = .no ∧
      found check_2515c7d45b79_3 e true = true ∧ found check_2515c7d45b79_3 e false = false :=
  support_iff check_2515c7d45b79_3 e
example : tests check_2515c7d45b79_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第十二条（节选）　机器设备、仪器仪表以及结构复杂的耐用消费品，应当根据产品特点附有安装、使用、维修、保养的说明书。
主语或事项与履行记录
-/
def check_2515c7d45b79_12 : Rule :=
  ⟨"机器设备、仪器仪表以及结构复杂的耐用消费品，", .subject, "应当根据产品特点附有安装、使用、维修、保养的说明书"⟩
theorem rule_2515c7d45b79_12 (e : Evidence) :
    review check_2515c7d45b79_12 e = .supports ↔ e.scope check_2515c7d45b79_12.lead = .yes ∧
      e.subject check_2515c7d45b79_12.lead = .yes ∧ frameMatches check_2515c7d45b79_12 e = .yes ∧ e.excepted = .no ∧
      found check_2515c7d45b79_12 e true = true ∧ found check_2515c7d45b79_12 e false = false :=
  support_iff check_2515c7d45b79_12 e
example : tests check_2515c7d45b79_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第十六条（节选）　本市制定、实施的生育调节、人口迁移、人口流动等制度和措施，应当有利于优化人口年龄结构，缓解人口老龄化。
主语或事项与履行记录
-/
def check_638d23623fa4_16 : Rule :=
  ⟨"本市制定、实施的生育调节、人口迁移、人口流动等制度和措施，", .subject, "应当有利于优化人口年龄结构，缓解人口老龄化"⟩
theorem rule_638d23623fa4_16 (e : Evidence) :
    review check_638d23623fa4_16 e = .supports ↔ e.scope check_638d23623fa4_16.lead = .yes ∧
      e.subject check_638d23623fa4_16.lead = .yes ∧ frameMatches check_638d23623fa4_16 e = .yes ∧ e.excepted = .no ∧
      found check_638d23623fa4_16 e true = true ∧ found check_638d23623fa4_16 e false = false :=
  support_iff check_638d23623fa4_16 e
example : tests check_638d23623fa4_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第二十二条（节选）　夫妻双方共同负有实行计划生育的责任,在作出生育决定时应当平等协商，相互尊重。
办理场合与履行记录
-/
def check_638d23623fa4_22 : Rule :=
  ⟨"夫妻双方共同负有实行计划生育的责任,在作出生育决定时", .event, "应当平等协商，相互尊重"⟩
theorem rule_638d23623fa4_22 (e : Evidence) :
    review check_638d23623fa4_22 e = .supports ↔ e.scope check_638d23623fa4_22.lead = .yes ∧
      e.subject check_638d23623fa4_22.lead = .yes ∧ frameMatches check_638d23623fa4_22 e = .yes ∧ e.excepted = .no ∧
      found check_638d23623fa4_22 e true = true ∧ found check_638d23623fa4_22 e false = false :=
  support_iff check_638d23623fa4_22 e
example : tests check_638d23623fa4_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第四条（节选）　主任会议审议和决定问题，应当充分发扬民主，实行民主集中制的原则。
主语或事项与履行记录
-/
def check_b6d160302ee2_4 : Rule :=
  ⟨"主任会议审议和决定问题，", .subject, "应当充分发扬民主，实行民主集中制的原则"⟩
theorem rule_b6d160302ee2_4 (e : Evidence) :
    review check_b6d160302ee2_4 e = .supports ↔ e.scope check_b6d160302ee2_4.lead = .yes ∧
      e.subject check_b6d160302ee2_4.lead = .yes ∧ frameMatches check_b6d160302ee2_4 e = .yes ∧ e.excepted = .no ∧
      found check_b6d160302ee2_4 e true = true ∧ found check_b6d160302ee2_4 e false = false :=
  support_iff check_b6d160302ee2_4 e
example : tests check_b6d160302ee2_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第三十九条（节选）　法工委起草备案审查工作情况的报告，应当征询各委员会、常委会办公厅的意见，报主任会议决定提请市人大常委会会议审议。
主语或事项与履行记录
-/
def check_5b5b877011dc_39 : Rule :=
  ⟨"法工委起草备案审查工作情况的报告，", .subject, "应当征询各委员会、常委会办公厅的意见，报主任会议决定提请市人大常委会会议审议"⟩
theorem rule_5b5b877011dc_39 (e : Evidence) :
    review check_5b5b877011dc_39 e = .supports ↔ e.scope check_5b5b877011dc_39.lead = .yes ∧
      e.subject check_5b5b877011dc_39.lead = .yes ∧ frameMatches check_5b5b877011dc_39 e = .yes ∧ e.excepted = .no ∧
      found check_5b5b877011dc_39 e true = true ∧ found check_5b5b877011dc_39 e false = false :=
  support_iff check_5b5b877011dc_39 e
example : tests check_5b5b877011dc_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第四条（节选）　常务委员会审议议案、决定问题，应当充分发扬民主，实行民主集中制的原则，集体行使宪法和法律赋予的职权。
主语或事项与履行记录
-/
def check_38835c5162f5_4 : Rule :=
  ⟨"常务委员会审议议案、决定问题，", .subject, "应当充分发扬民主，实行民主集中制的原则，集体行使宪法和法律赋予的职权"⟩
theorem rule_38835c5162f5_4 (e : Evidence) :
    review check_38835c5162f5_4 e = .supports ↔ e.scope check_38835c5162f5_4.lead = .yes ∧
      e.subject check_38835c5162f5_4.lead = .yes ∧ frameMatches check_38835c5162f5_4 e = .yes ∧ e.excepted = .no ∧
      found check_38835c5162f5_4 e true = true ∧ found check_38835c5162f5_4 e false = false :=
  support_iff check_38835c5162f5_4 e
example : tests check_38835c5162f5_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第四十三条（节选）　常务委员会组成人员在常务委员会会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_38835c5162f5_43 : Rule :=
  ⟨"常务委员会组成人员在常务委员会会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_38835c5162f5_43 (e : Evidence) :
    review check_38835c5162f5_43 e = .supports ↔ e.scope check_38835c5162f5_43.lead = .yes ∧
      e.subject check_38835c5162f5_43.lead = .yes ∧ frameMatches check_38835c5162f5_43 e = .yes ∧ e.excepted = .no ∧
      found check_38835c5162f5_43 e true = true ∧ found check_38835c5162f5_43 e false = false :=
  support_iff check_38835c5162f5_43 e
example : tests check_38835c5162f5_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第七十一条（节选）　代表在市人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_7de648ef3620_71 : Rule :=
  ⟨"代表在市人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_7de648ef3620_71 (e : Evidence) :
    review check_7de648ef3620_71 e = .supports ↔ e.scope check_7de648ef3620_71.lead = .yes ∧
      e.subject check_7de648ef3620_71.lead = .yes ∧ frameMatches check_7de648ef3620_71 e = .yes ∧ e.excepted = .no ∧
      found check_7de648ef3620_71 e true = true ∧ found check_7de648ef3620_71 e false = false :=
  support_iff check_7de648ef3620_71 e
example : tests check_7de648ef3620_71 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第二十七条（节选）　价格监督检查人员执行公务，应当依法办事，文明执法，佩带识别标志，并出示证件。
主语或事项与履行记录
-/
def check_af5ba4684db7_27 : Rule :=
  ⟨"价格监督检查人员执行公务，", .subject, "应当依法办事，文明执法，佩带识别标志，并出示证件"⟩
theorem rule_af5ba4684db7_27 (e : Evidence) :
    review check_af5ba4684db7_27 e = .supports ↔ e.scope check_af5ba4684db7_27.lead = .yes ∧
      e.subject check_af5ba4684db7_27.lead = .yes ∧ frameMatches check_af5ba4684db7_27 e = .yes ∧ e.excepted = .no ∧
      found check_af5ba4684db7_27 e true = true ∧ found check_af5ba4684db7_27 e false = false :=
  support_iff check_af5ba4684db7_27 e
example : tests check_af5ba4684db7_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第七十八条（节选）　本市各级人民政府及其有关部门制定的与企业等经营主体生产经营活动密切相关的政策措施，应当简明清晰、通俗易懂。
主语或事项与履行记录
-/
def check_9f983cac7d49_78 : Rule :=
  ⟨"本市各级人民政府及其有关部门制定的与企业等经营主体生产经营活动密切相关的政策措施，", .subject, "应当简明清晰、通俗易懂"⟩
theorem rule_9f983cac7d49_78 (e : Evidence) :
    review check_9f983cac7d49_78 e = .supports ↔ e.scope check_9f983cac7d49_78.lead = .yes ∧
      e.subject check_9f983cac7d49_78.lead = .yes ∧ frameMatches check_9f983cac7d49_78 e = .yes ∧ e.excepted = .no ∧
      found check_9f983cac7d49_78 e true = true ∧ found check_9f983cac7d49_78 e false = false :=
  support_iff check_9f983cac7d49_78 e
example : tests check_9f983cac7d49_78 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第十九条（节选）　首次业主大会会议通过的议事规则，应当就业主大会的议事方式、表决程序，业主小组的设立，业主委员会的组成、任期、罢免和补选等事项作出约定。
主语或事项与履行记录
-/
def check_8951bc663b8b_19 : Rule :=
  ⟨"首次业主大会会议通过的议事规则，", .subject, "应当就业主大会的议事方式、表决程序，业主小组的设立，业主委员会的组成、任期、罢免和补选等事项作出约定"⟩
theorem rule_8951bc663b8b_19 (e : Evidence) :
    review check_8951bc663b8b_19 e = .supports ↔ e.scope check_8951bc663b8b_19.lead = .yes ∧
      e.subject check_8951bc663b8b_19.lead = .yes ∧ frameMatches check_8951bc663b8b_19 e = .yes ∧ e.excepted = .no ∧
      found check_8951bc663b8b_19 e true = true ∧ found check_8951bc663b8b_19 e false = false :=
  support_iff check_8951bc663b8b_19 e
example : tests check_8951bc663b8b_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第十四条（节选）　供水工程的新建、改建、扩建，应当按照本市供水发展规划及其年度建设计划进行。
主语或事项与履行记录
-/
def check_40a5d7374c2c_14 : Rule :=
  ⟨"供水工程的新建、改建、扩建，", .subject, "应当按照本市供水发展规划及其年度建设计划进行"⟩
theorem rule_40a5d7374c2c_14 (e : Evidence) :
    review check_40a5d7374c2c_14 e = .supports ↔ e.scope check_40a5d7374c2c_14.lead = .yes ∧
      e.subject check_40a5d7374c2c_14.lead = .yes ∧ frameMatches check_40a5d7374c2c_14 e = .yes ∧ e.excepted = .no ∧
      found check_40a5d7374c2c_14 e true = true ∧ found check_40a5d7374c2c_14 e false = false :=
  support_iff check_40a5d7374c2c_14 e
example : tests check_40a5d7374c2c_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第二十五条（节选）　市共享服务平台应当与长三角大型科学仪器设施的共享服务平台互联互通，为长三角区域其他省市提供大型科学仪器设施跨区域共享服务。
主语或事项与履行记录
-/
def check_3530722c2e52_25 : Rule :=
  ⟨"市共享服务平台", .subject, "应当与长三角大型科学仪器设施的共享服务平台互联互通，为长三角区域其他省市提供大型科学仪器设施跨区域共享服务"⟩
theorem rule_3530722c2e52_25 (e : Evidence) :
    review check_3530722c2e52_25 e = .supports ↔ e.scope check_3530722c2e52_25.lead = .yes ∧
      e.subject check_3530722c2e52_25.lead = .yes ∧ frameMatches check_3530722c2e52_25 e = .yes ∧ e.excepted = .no ∧
      found check_3530722c2e52_25 e true = true ∧ found check_3530722c2e52_25 e false = false :=
  support_iff check_3530722c2e52_25 e
example : tests check_3530722c2e52_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第九条（节选）　本市政府采购应当优先采用电子化方式，利用相关电子商务平台，开展信息发布和交易、支付、信用评估等活动。
主语或事项与履行记录
-/
def check_22cbefb63cac_9 : Rule :=
  ⟨"本市政府采购", .subject, "应当优先采用电子化方式，利用相关电子商务平台，开展信息发布和交易、支付、信用评估等活动"⟩
theorem rule_22cbefb63cac_9 (e : Evidence) :
    review check_22cbefb63cac_9 e = .supports ↔ e.scope check_22cbefb63cac_9.lead = .yes ∧
      e.subject check_22cbefb63cac_9.lead = .yes ∧ frameMatches check_22cbefb63cac_9 e = .yes ∧ e.excepted = .no ∧
      found check_22cbefb63cac_9 e true = true ∧ found check_22cbefb63cac_9 e false = false :=
  support_iff check_22cbefb63cac_9 e
example : tests check_22cbefb63cac_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第二条（节选）　本市邮轮经济发展应当坚持市场主导、政府引导，优势集成、协同推进，安全至上、绿色发展的原则，强化创新驱动，推动区域联动和国际合作，构建由枢纽港、总部港、制造港组成的邮轮经济发展模式。
主语或事项与履行记录
-/
def check_233745c2c5d5_2 : Rule :=
  ⟨"本市邮轮经济发展", .subject, "应当坚持市场主导、政府引导，优势集成、协同推进，安全至上、绿色发展的原则，强化创新驱动，推动区域联动和国际合作，构建由枢纽港、总部港、制造港组成的邮轮经济发展模式"⟩
theorem rule_233745c2c5d5_2 (e : Evidence) :
    review check_233745c2c5d5_2 e = .supports ↔ e.scope check_233745c2c5d5_2.lead = .yes ∧
      e.subject check_233745c2c5d5_2.lead = .yes ∧ frameMatches check_233745c2c5d5_2 e = .yes ∧ e.excepted = .no ∧
      found check_233745c2c5d5_2 e true = true ∧ found check_233745c2c5d5_2 e false = false :=
  support_iff check_233745c2c5d5_2 e
example : tests check_233745c2c5d5_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第四十三条（节选）　公民、法人和其他组织对具体案件处理结果不服等申诉事项，应当通过诉讼等法定途径提出。
主语或事项与履行记录
-/
def check_aed97cad5d74_43 : Rule :=
  ⟨"公民、法人和其他组织对具体案件处理结果不服等申诉事项，", .subject, "应当通过诉讼等法定途径提出"⟩
theorem rule_aed97cad5d74_43 (e : Evidence) :
    review check_aed97cad5d74_43 e = .supports ↔ e.scope check_aed97cad5d74_43.lead = .yes ∧
      e.subject check_aed97cad5d74_43.lead = .yes ∧ frameMatches check_aed97cad5d74_43 e = .yes ∧ e.excepted = .no ∧
      found check_aed97cad5d74_43 e true = true ∧ found check_aed97cad5d74_43 e false = false :=
  support_iff check_aed97cad5d74_43 e
example : tests check_aed97cad5d74_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第十五条（节选）　公路的名称，应当在公路建设项目立项时确定。
主语或事项与履行记录
-/
def check_a738fb39af4d_15 : Rule :=
  ⟨"公路的名称，", .subject, "应当在公路建设项目立项时确定"⟩
theorem rule_a738fb39af4d_15 (e : Evidence) :
    review check_a738fb39af4d_15 e = .supports ↔ e.scope check_a738fb39af4d_15.lead = .yes ∧
      e.subject check_a738fb39af4d_15.lead = .yes ∧ frameMatches check_a738fb39af4d_15 e = .yes ∧ e.excepted = .no ∧
      found check_a738fb39af4d_15 e true = true ∧ found check_a738fb39af4d_15 e false = false :=
  support_iff check_a738fb39af4d_15 e
example : tests check_a738fb39af4d_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第六条（节选）　制定地方性法规应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
主语或事项与履行记录
-/
def check_46784262d050_6 : Rule :=
  ⟨"制定地方性法规", .subject, "应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_46784262d050_6 (e : Evidence) :
    review check_46784262d050_6 e = .supports ↔ e.scope check_46784262d050_6.lead = .yes ∧
      e.subject check_46784262d050_6.lead = .yes ∧ frameMatches check_46784262d050_6 e = .yes ∧ e.excepted = .no ∧
      found check_46784262d050_6 e true = true ∧ found check_46784262d050_6 e false = false :=
  support_iff check_46784262d050_6 e
example : tests check_46784262d050_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第二十一条（节选）　用人单位与劳动者建立劳动合同关系，应当向劳动保障行政部门指定的经办机构办理用工登记手续。
主语或事项与履行记录
-/
def check_0c5515efa38c_21 : Rule :=
  ⟨"用人单位与劳动者建立劳动合同关系，", .subject, "应当向劳动保障行政部门指定的经办机构办理用工登记手续"⟩
theorem rule_0c5515efa38c_21 (e : Evidence) :
    review check_0c5515efa38c_21 e = .supports ↔ e.scope check_0c5515efa38c_21.lead = .yes ∧
      e.subject check_0c5515efa38c_21.lead = .yes ∧ frameMatches check_0c5515efa38c_21 e = .yes ∧ e.excepted = .no ∧
      found check_0c5515efa38c_21 e true = true ∧ found check_0c5515efa38c_21 e false = false :=
  support_iff check_0c5515efa38c_21 e
example : tests check_0c5515efa38c_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第十四条（节选）　选区的划分，应当便于选民参加选举活动和选举的组织工作，便于选民了解代表，便于代表联系选民和接受选民监督。
主语或事项与履行记录
-/
def check_c4eb1675a11e_14 : Rule :=
  ⟨"选区的划分，", .subject, "应当便于选民参加选举活动和选举的组织工作，便于选民了解代表，便于代表联系选民和接受选民监督"⟩
theorem rule_c4eb1675a11e_14 (e : Evidence) :
    review check_c4eb1675a11e_14 e = .supports ↔ e.scope check_c4eb1675a11e_14.lead = .yes ∧
      e.subject check_c4eb1675a11e_14.lead = .yes ∧ frameMatches check_c4eb1675a11e_14 e = .yes ∧ e.excepted = .no ∧
      found check_c4eb1675a11e_14 e true = true ∧ found check_c4eb1675a11e_14 e false = false :=
  support_iff check_c4eb1675a11e_14 e
example : tests check_c4eb1675a11e_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第十八条（节选）　采用数字人民币钱包方式的，经营者和消费者均应当在数字人民币运营机构开设数字人民币钱包。
前件与履行记录
-/
def check_99fe222c87bb_18 : Rule :=
  ⟨"采用数字人民币钱包方式的，经营者和消费者均", .condition, "应当在数字人民币运营机构开设数字人民币钱包"⟩
theorem rule_99fe222c87bb_18 (e : Evidence) :
    review check_99fe222c87bb_18 e = .supports ↔ e.scope check_99fe222c87bb_18.lead = .yes ∧
      e.subject check_99fe222c87bb_18.lead = .yes ∧ frameMatches check_99fe222c87bb_18 e = .yes ∧ e.excepted = .no ∧
      found check_99fe222c87bb_18 e true = true ∧ found check_99fe222c87bb_18 e false = false :=
  support_iff check_99fe222c87bb_18 e
example : tests check_99fe222c87bb_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第六条（节选）　历史风貌区和优秀历史建筑的保护资金，应当多渠道筹集。
主语或事项与履行记录
-/
def check_2fb566997ab1_6 : Rule :=
  ⟨"历史风貌区和优秀历史建筑的保护资金，", .subject, "应当多渠道筹集"⟩
theorem rule_2fb566997ab1_6 (e : Evidence) :
    review check_2fb566997ab1_6 e = .supports ↔ e.scope check_2fb566997ab1_6.lead = .yes ∧
      e.subject check_2fb566997ab1_6.lead = .yes ∧ frameMatches check_2fb566997ab1_6 e = .yes ∧ e.excepted = .no ∧
      found check_2fb566997ab1_6 e true = true ∧ found check_2fb566997ab1_6 e false = false :=
  support_iff check_2fb566997ab1_6 e
example : tests check_2fb566997ab1_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第四十三条（节选）　经市规划资源管理部门许可的建筑修缮工程形成的文字、图纸、图片等档案资料，应当由优秀历史建筑的保护责任人及时报送市城市建设档案馆。
主语或事项与履行记录
-/
def check_2fb566997ab1_43 : Rule :=
  ⟨"经市规划资源管理部门许可的建筑修缮工程形成的文字、图纸、图片等档案资料，", .subject, "应当由优秀历史建筑的保护责任人及时报送市城市建设档案馆"⟩
theorem rule_2fb566997ab1_43 (e : Evidence) :
    review check_2fb566997ab1_43 e = .supports ↔ e.scope check_2fb566997ab1_43.lead = .yes ∧
      e.subject check_2fb566997ab1_43.lead = .yes ∧ frameMatches check_2fb566997ab1_43 e = .yes ∧ e.excepted = .no ∧
      found check_2fb566997ab1_43 e true = true ∧ found check_2fb566997ab1_43 e false = false :=
  support_iff check_2fb566997ab1_43 e
example : tests check_2fb566997ab1_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第三十一条（节选）　区发展规划中期评估报告，应当报市发展改革部门。
主语或事项与履行记录
-/
def check_0cdb7b1f3301_31 : Rule :=
  ⟨"区发展规划中期评估报告，", .subject, "应当报市发展改革部门"⟩
theorem rule_0cdb7b1f3301_31 (e : Evidence) :
    review check_0cdb7b1f3301_31 e = .supports ↔ e.scope check_0cdb7b1f3301_31.lead = .yes ∧
      e.subject check_0cdb7b1f3301_31.lead = .yes ∧ frameMatches check_0cdb7b1f3301_31 e = .yes ∧ e.excepted = .no ∧
      found check_0cdb7b1f3301_31 e true = true ∧ found check_0cdb7b1f3301_31 e false = false :=
  support_iff check_0cdb7b1f3301_31 e
example : tests check_0cdb7b1f3301_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第三十二条（节选）　区发展规划总结评估报告，应当报市发展改革部门。
主语或事项与履行记录
-/
def check_0cdb7b1f3301_32 : Rule :=
  ⟨"区发展规划总结评估报告，", .subject, "应当报市发展改革部门"⟩
theorem rule_0cdb7b1f3301_32 (e : Evidence) :
    review check_0cdb7b1f3301_32 e = .supports ↔ e.scope check_0cdb7b1f3301_32.lead = .yes ∧
      e.subject check_0cdb7b1f3301_32.lead = .yes ∧ frameMatches check_0cdb7b1f3301_32 e = .yes ∧ e.excepted = .no ∧
      found check_0cdb7b1f3301_32 e true = true ∧ found check_0cdb7b1f3301_32 e false = false :=
  support_iff check_0cdb7b1f3301_32 e
example : tests check_0cdb7b1f3301_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第七条（节选）　城市总体规划和市人民政府审批的其他城乡规划在报送审批前，其草案和意见听取、采纳情况应当经市规划委员会审议。
主语或事项与履行记录
-/
def check_f9563f9fdfd6_7 : Rule :=
  ⟨"城市总体规划和市人民政府审批的其他城乡规划在报送审批前，其草案和意见听取、采纳情况", .subject, "应当经市规划委员会审议"⟩
theorem rule_f9563f9fdfd6_7 (e : Evidence) :
    review check_f9563f9fdfd6_7 e = .supports ↔ e.scope check_f9563f9fdfd6_7.lead = .yes ∧
      e.subject check_f9563f9fdfd6_7.lead = .yes ∧ frameMatches check_f9563f9fdfd6_7 e = .yes ∧ e.excepted = .no ∧
      found check_f9563f9fdfd6_7 e true = true ∧ found check_f9563f9fdfd6_7 e false = false :=
  support_iff check_f9563f9fdfd6_7 e
example : tests check_f9563f9fdfd6_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第十条（节选）　城市更新指引、更新行动计划、更新方案以及城市更新有关技术标准、政策措施等，应当同步通过城市更新信息系统向社会公布。
主语或事项与履行记录
-/
def check_6b4826a0ef79_10 : Rule :=
  ⟨"城市更新指引、更新行动计划、更新方案以及城市更新有关技术标准、政策措施等，", .subject, "应当同步通过城市更新信息系统向社会公布"⟩
theorem rule_6b4826a0ef79_10 (e : Evidence) :
    review check_6b4826a0ef79_10 e = .supports ↔ e.scope check_6b4826a0ef79_10.lead = .yes ∧
      e.subject check_6b4826a0ef79_10.lead = .yes ∧ frameMatches check_6b4826a0ef79_10 e = .yes ∧ e.excepted = .no ∧
      found check_6b4826a0ef79_10 e true = true ∧ found check_6b4826a0ef79_10 e false = false :=
  support_iff check_6b4826a0ef79_10 e
example : tests check_6b4826a0ef79_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第六十条（节选）　浦东新区应当创新存量产业用地盘活、低效用地退出机制。
主语或事项与履行记录
-/
def check_6b4826a0ef79_60 : Rule :=
  ⟨"浦东新区", .subject, "应当创新存量产业用地盘活、低效用地退出机制"⟩
theorem rule_6b4826a0ef79_60 (e : Evidence) :
    review check_6b4826a0ef79_60 e = .supports ↔ e.scope check_6b4826a0ef79_60.lead = .yes ∧
      e.subject check_6b4826a0ef79_60.lead = .yes ∧ frameMatches check_6b4826a0ef79_60 e = .yes ∧ e.excepted = .no ∧
      found check_6b4826a0ef79_60 e true = true ∧ found check_6b4826a0ef79_60 e false = false :=
  support_iff check_6b4826a0ef79_60 e
example : tests check_6b4826a0ef79_60 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第二十六条（节选）　市、区人民政府及有关部门实施政府资金安排、土地供应、税费减免、资质许可、标准制定、项目申报、职称评定、人力资源等支持企业发展的政策措施，应当依法平等对待外商投资企业。
主语或事项与履行记录
-/
def check_c9d2e14e3855_26 : Rule :=
  ⟨"市、区人民政府及有关部门实施政府资金安排、土地供应、税费减免、资质许可、标准制定、项目申报、职称评定、人力资源等支持企业发展的政策措施，", .subject, "应当依法平等对待外商投资企业"⟩
theorem rule_c9d2e14e3855_26 (e : Evidence) :
    review check_c9d2e14e3855_26 e = .supports ↔ e.scope check_c9d2e14e3855_26.lead = .yes ∧
      e.subject check_c9d2e14e3855_26.lead = .yes ∧ frameMatches check_c9d2e14e3855_26 e = .yes ∧ e.excepted = .no ∧
      found check_c9d2e14e3855_26 e true = true ∧ found check_c9d2e14e3855_26 e false = false :=
  support_iff check_c9d2e14e3855_26 e
example : tests check_c9d2e14e3855_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第十条（节选）　广播、电视、报刊、网络等媒体应当广泛开展公益宣传，倡导科学育儿理念，营造尊重、关心、爱护儿童的社会氛围，为儿童健康成长创造良好环境。
主语或事项与履行记录
-/
def check_c1af9d7fab8a_10 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", .subject, "应当广泛开展公益宣传，倡导科学育儿理念，营造尊重、关心、爱护儿童的社会氛围，为儿童健康成长创造良好环境"⟩
theorem rule_c1af9d7fab8a_10 (e : Evidence) :
    review check_c1af9d7fab8a_10 e = .supports ↔ e.scope check_c1af9d7fab8a_10.lead = .yes ∧
      e.subject check_c1af9d7fab8a_10.lead = .yes ∧ frameMatches check_c1af9d7fab8a_10 e = .yes ∧ e.excepted = .no ∧
      found check_c1af9d7fab8a_10 e true = true ∧ found check_c1af9d7fab8a_10 e false = false :=
  support_iff check_c1af9d7fab8a_10 e
example : tests check_c1af9d7fab8a_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第三十四条（节选）　托育机构与幼儿园、幼儿园与小学应当相互配合，建立科学衔接机制，共同帮助儿童适应集体生活，做好入园入学准备。
主语或事项与履行记录
-/
def check_c1af9d7fab8a_34 : Rule :=
  ⟨"托育机构与幼儿园、幼儿园与小学", .subject, "应当相互配合，建立科学衔接机制，共同帮助儿童适应集体生活，做好入园入学准备"⟩
theorem rule_c1af9d7fab8a_34 (e : Evidence) :
    review check_c1af9d7fab8a_34 e = .supports ↔ e.scope check_c1af9d7fab8a_34.lead = .yes ∧
      e.subject check_c1af9d7fab8a_34.lead = .yes ∧ frameMatches check_c1af9d7fab8a_34 e = .yes ∧ e.excepted = .no ∧
      found check_c1af9d7fab8a_34 e true = true ∧ found check_c1af9d7fab8a_34 e false = false :=
  support_iff check_c1af9d7fab8a_34 e
example : tests check_c1af9d7fab8a_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第三条（节选）　农民专业合作社应当为党组织的活动提供必要条件。
主语或事项与履行记录
-/
def check_e04cbaf9dbe2_3 : Rule :=
  ⟨"农民专业合作社", .subject, "应当为党组织的活动提供必要条件"⟩
theorem rule_e04cbaf9dbe2_3 (e : Evidence) :
    review check_e04cbaf9dbe2_3 e = .supports ↔ e.scope check_e04cbaf9dbe2_3.lead = .yes ∧
      e.subject check_e04cbaf9dbe2_3.lead = .yes ∧ frameMatches check_e04cbaf9dbe2_3 e = .yes ∧ e.excepted = .no ∧
      found check_e04cbaf9dbe2_3 e true = true ∧ found check_e04cbaf9dbe2_3 e false = false :=
  support_iff check_e04cbaf9dbe2_3 e
example : tests check_e04cbaf9dbe2_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第十八条（节选）　科技、经济信息化、民政、财政等部门和残疾人联合会应当鼓励和扶持残疾人辅助器具产业发展，构建辅助器具的研发、生产、供应、评估、适配、训练服务体系，完善辅助器具综合信息服务平台，为有需求的残疾人提供系统性的辅助器具适配服务。
主语或事项与履行记录
-/
def check_017a46b6a220_18 : Rule :=
  ⟨"科技、经济信息化、民政、财政等部门和残疾人联合会", .subject, "应当鼓励和扶持残疾人辅助器具产业发展，构建辅助器具的研发、生产、供应、评估、适配、训练服务体系，完善辅助器具综合信息服务平台，为有需求的残疾人提供系统性的辅助器具适配服务"⟩
theorem rule_017a46b6a220_18 (e : Evidence) :
    review check_017a46b6a220_18 e = .supports ↔ e.scope check_017a46b6a220_18.lead = .yes ∧
      e.subject check_017a46b6a220_18.lead = .yes ∧ frameMatches check_017a46b6a220_18 e = .yes ∧ e.excepted = .no ∧
      found check_017a46b6a220_18 e true = true ∧ found check_017a46b6a220_18 e false = false :=
  support_iff check_017a46b6a220_18 e
example : tests check_017a46b6a220_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第七条（节选）　以国家机关、政党、社会团体、企业事业组织的名义组织或者参加集会、游行、示威，必须经本单位负责人批准。
主语或事项与履行记录
-/
def check_eb353d980f9d_7 : Rule :=
  ⟨"以国家机关、政党、社会团体、企业事业组织的名义组织或者参加集会、游行、示威，", .subject, "必须经本单位负责人批准"⟩
theorem rule_eb353d980f9d_7 (e : Evidence) :
    review check_eb353d980f9d_7 e = .supports ↔ e.scope check_eb353d980f9d_7.lead = .yes ∧
      e.subject check_eb353d980f9d_7.lead = .yes ∧ frameMatches check_eb353d980f9d_7 e = .yes ∧ e.excepted = .no ∧
      found check_eb353d980f9d_7 e true = true ∧ found check_eb353d980f9d_7 e false = false :=
  support_iff check_eb353d980f9d_7 e
example : tests check_eb353d980f9d_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第十八条（节选）　教育、发展改革、人力资源社会保障等部门应当根据就业状况和产业发展趋势，制定与人力资源市场需求相适应的教育政策和职业教育发展规划，定期开展高等学校、职业学校（含技工学校）就业状况评估，评估结果作为学校设置专业和确定招生规模的重要依据。
主语或事项与履行记录
-/
def check_cec54cbf2876_18 : Rule :=
  ⟨"教育、发展改革、人力资源社会保障等部门", .subject, "应当根据就业状况和产业发展趋势，制定与人力资源市场需求相适应的教育政策和职业教育发展规划，定期开展高等学校、职业学校（含技工学校）就业状况评估，评估结果作为学校设置专业和确定招生规模的重要依据"⟩
theorem rule_cec54cbf2876_18 (e : Evidence) :
    review check_cec54cbf2876_18 e = .supports ↔ e.scope check_cec54cbf2876_18.lead = .yes ∧
      e.subject check_cec54cbf2876_18.lead = .yes ∧ frameMatches check_cec54cbf2876_18 e = .yes ∧ e.excepted = .no ∧
      found check_cec54cbf2876_18 e true = true ∧ found check_cec54cbf2876_18 e false = false :=
  support_iff check_cec54cbf2876_18 e
example : tests check_cec54cbf2876_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第二十四条（节选）　用人单位单方面解除职工劳动合同时，应当事先将理由通知工会。
办理场合与履行记录
-/
def check_104aa92e6ec7_24 : Rule :=
  ⟨"用人单位单方面解除职工劳动合同时，", .event, "应当事先将理由通知工会"⟩
theorem rule_104aa92e6ec7_24 (e : Evidence) :
    review check_104aa92e6ec7_24 e = .supports ↔ e.scope check_104aa92e6ec7_24.lead = .yes ∧
      e.subject check_104aa92e6ec7_24.lead = .yes ∧ frameMatches check_104aa92e6ec7_24 e = .yes ∧ e.excepted = .no ∧
      found check_104aa92e6ec7_24 e true = true ∧ found check_104aa92e6ec7_24 e false = false :=
  support_iff check_104aa92e6ec7_24 e
example : tests check_104aa92e6ec7_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《上海市市级预算审查监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4ee163511
原文节选
第八条（节选）　严格控制不同预算科目之间的资金调剂，各部门、各单位的预算支出应当按照批准的预算科目执行。
主语或事项与履行记录
-/
def check_ac82bcee2ac5_8 : Rule :=
  ⟨"严格控制不同预算科目之间的资金调剂，各部门、各单位的预算支出", .subject, "应当按照批准的预算科目执行"⟩
theorem rule_ac82bcee2ac5_8 (e : Evidence) :
    review check_ac82bcee2ac5_8 e = .supports ↔ e.scope check_ac82bcee2ac5_8.lead = .yes ∧
      e.subject check_ac82bcee2ac5_8.lead = .yes ∧ frameMatches check_ac82bcee2ac5_8 e = .yes ∧ e.excepted = .no ∧
      found check_ac82bcee2ac5_8 e true = true ∧ found check_ac82bcee2ac5_8 e false = false :=
  support_iff check_ac82bcee2ac5_8 e
example : tests check_ac82bcee2ac5_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第九条（节选）　注册地在其他省市的单位进入本市从事建筑活动，应当向市建设行政管理部门报送国家或者省级相关行政管理部门颁发的资质证书、专业技术人员注册执业证书等相关信息。
主语或事项与履行记录
-/
def check_0520e5e1d2ae_9 : Rule :=
  ⟨"注册地在其他省市的单位进入本市从事建筑活动，", .subject, "应当向市建设行政管理部门报送国家或者省级相关行政管理部门颁发的资质证书、专业技术人员注册执业证书等相关信息"⟩
theorem rule_0520e5e1d2ae_9 (e : Evidence) :
    review check_0520e5e1d2ae_9 e = .supports ↔ e.scope check_0520e5e1d2ae_9.lead = .yes ∧
      e.subject check_0520e5e1d2ae_9.lead = .yes ∧ frameMatches check_0520e5e1d2ae_9 e = .yes ∧ e.excepted = .no ∧
      found check_0520e5e1d2ae_9 e true = true ∧ found check_0520e5e1d2ae_9 e false = false :=
  support_iff check_0520e5e1d2ae_9 e
example : tests check_0520e5e1d2ae_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第三十一条（节选）　设立慈善信托，应当有确定的信托财产，且该信托财产是委托人合法所有的财产。
主语或事项与履行记录
-/
def check_c72788648042_31 : Rule :=
  ⟨"设立慈善信托，", .subject, "应当有确定的信托财产，且该信托财产是委托人合法所有的财产"⟩
theorem rule_c72788648042_31 (e : Evidence) :
    review check_c72788648042_31 e = .supports ↔ e.scope check_c72788648042_31.lead = .yes ∧
      e.subject check_c72788648042_31.lead = .yes ∧ frameMatches check_c72788648042_31 e = .yes ∧ e.excepted = .no ∧
      found check_c72788648042_31 e true = true ∧ found check_c72788648042_31 e false = false :=
  support_iff check_c72788648042_31 e
example : tests check_c72788648042_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第七条（节选）　技术交易当事人转让技术，应当将该技术在实施过程中可能发生的技术风险的责任在合同中约定。
主语或事项与履行记录
-/
def check_2c0142faf49a_7 : Rule :=
  ⟨"技术交易当事人转让技术，", .subject, "应当将该技术在实施过程中可能发生的技术风险的责任在合同中约定"⟩
theorem rule_2c0142faf49a_7 (e : Evidence) :
    review check_2c0142faf49a_7 e = .supports ↔ e.scope check_2c0142faf49a_7.lead = .yes ∧
      e.subject check_2c0142faf49a_7.lead = .yes ∧ frameMatches check_2c0142faf49a_7 e = .yes ∧ e.excepted = .no ∧
      found check_2c0142faf49a_7 e true = true ∧ found check_2c0142faf49a_7 e false = false :=
  support_iff check_2c0142faf49a_7 e
example : tests check_2c0142faf49a_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第二十五条（节选）　外省、自治区、直辖市表演队或者个人来本市从事文化娱乐经营活动，应当持所在地省、自治区、直辖市文化行政管理部门的批准文件，向市文化行政管理部门办理从事文化娱乐经营活动的手续。
主语或事项与履行记录
-/
def check_108575d75441_25 : Rule :=
  ⟨"外省、自治区、直辖市表演队或者个人来本市从事文化娱乐经营活动，", .subject, "应当持所在地省、自治区、直辖市文化行政管理部门的批准文件，向市文化行政管理部门办理从事文化娱乐经营活动的手续"⟩
theorem rule_108575d75441_25 (e : Evidence) :
    review check_108575d75441_25 e = .supports ↔ e.scope check_108575d75441_25.lead = .yes ∧
      e.subject check_108575d75441_25.lead = .yes ∧ frameMatches check_108575d75441_25 e = .yes ∧ e.excepted = .no ∧
      found check_108575d75441_25 e true = true ∧ found check_108575d75441_25 e false = false :=
  support_iff check_108575d75441_25 e
example : tests check_108575d75441_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第二十六条（节选）　外国或者香港特别行政区、澳门特别行政区、台湾地区表演团体和个人来本市营业性文化娱乐场所进行演出，应当向市文化行政管理部门办理相关许可手续。
主语或事项与履行记录
-/
def check_108575d75441_26 : Rule :=
  ⟨"外国或者香港特别行政区、澳门特别行政区、台湾地区表演团体和个人来本市营业性文化娱乐场所进行演出，", .subject, "应当向市文化行政管理部门办理相关许可手续"⟩
theorem rule_108575d75441_26 (e : Evidence) :
    review check_108575d75441_26 e = .supports ↔ e.scope check_108575d75441_26.lead = .yes ∧
      e.subject check_108575d75441_26.lead = .yes ∧ frameMatches check_108575d75441_26 e = .yes ∧ e.excepted = .no ∧
      found check_108575d75441_26 e true = true ∧ found check_108575d75441_26 e false = false :=
  support_iff check_108575d75441_26 e
example : tests check_108575d75441_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第三十八条（节选）　利用工业、农业、商业、体育、科技、文化、教育和卫生等社会资源开发旅游项目，应当保持其内容与景观、环境、设施的协调和统一。
主语或事项与履行记录
-/
def check_e522a675232f_38 : Rule :=
  ⟨"利用工业、农业、商业、体育、科技、文化、教育和卫生等社会资源开发旅游项目，", .subject, "应当保持其内容与景观、环境、设施的协调和统一"⟩
theorem rule_e522a675232f_38 (e : Evidence) :
    review check_e522a675232f_38 e = .supports ↔ e.scope check_e522a675232f_38.lead = .yes ∧
      e.subject check_e522a675232f_38.lead = .yes ∧ frameMatches check_e522a675232f_38 e = .yes ∧ e.excepted = .no ∧
      found check_e522a675232f_38 e true = true ∧ found check_e522a675232f_38 e false = false :=
  support_iff check_e522a675232f_38 e
example : tests check_e522a675232f_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第六十二条（节选）　旅馆、景区（点）和其他旅游经营场所，应当在醒目位置使用符合国家规定的公共信息图形符号。
主语或事项与履行记录
-/
def check_e522a675232f_62 : Rule :=
  ⟨"旅馆、景区（点）和其他旅游经营场所，", .subject, "应当在醒目位置使用符合国家规定的公共信息图形符号"⟩
theorem rule_e522a675232f_62 (e : Evidence) :
    review check_e522a675232f_62 e = .supports ↔ e.scope check_e522a675232f_62.lead = .yes ∧
      e.subject check_e522a675232f_62.lead = .yes ∧ frameMatches check_e522a675232f_62 e = .yes ∧ e.excepted = .no ∧
      found check_e522a675232f_62 e true = true ∧ found check_e522a675232f_62 e false = false :=
  support_iff check_e522a675232f_62 e
example : tests check_e522a675232f_62 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第三十八条（节选）　虹桥国际中央商务区及相关区应当发挥进口博览会承载功能，加快进口贸易促进创新示范区、进出口商品集散地等贸易载体建设，加强常年展示交易服务平台、保税物流中心（B型）等平台建设，提升虹桥国际会展产业园能级，提高在国际贸易、要素配置、产业发展等方面的核心竞争力。
主语或事项与履行记录
-/
def check_ef47906d77e0_38 : Rule :=
  ⟨"虹桥国际中央商务区及相关区", .subject, "应当发挥进口博览会承载功能，加快进口贸易促进创新示范区、进出口商品集散地等贸易载体建设，加强常年展示交易服务平台、保税物流中心（B型）等平台建设，提升虹桥国际会展产业园能级，提高在国际贸易、要素配置、产业发展等方面的核心竞争力"⟩
theorem rule_ef47906d77e0_38 (e : Evidence) :
    review check_ef47906d77e0_38 e = .supports ↔ e.scope check_ef47906d77e0_38.lead = .yes ∧
      e.subject check_ef47906d77e0_38.lead = .yes ∧ frameMatches check_ef47906d77e0_38 e = .yes ∧ e.excepted = .no ∧
      found check_ef47906d77e0_38 e true = true ∧ found check_ef47906d77e0_38 e false = false :=
  support_iff check_ef47906d77e0_38 e
set_option maxRecDepth 4096 in
example : tests check_ef47906d77e0_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第十二条（节选）　村民委员会主任、副主任的正式候选人应当分别比应选名额多一人。
主语或事项与履行记录
-/
def check_c9dfe2428413_12 : Rule :=
  ⟨"村民委员会主任、副主任的正式候选人", .subject, "应当分别比应选名额多一人"⟩
theorem rule_c9dfe2428413_12 (e : Evidence) :
    review check_c9dfe2428413_12 e = .supports ↔ e.scope check_c9dfe2428413_12.lead = .yes ∧
      e.subject check_c9dfe2428413_12.lead = .yes ∧ frameMatches check_c9dfe2428413_12 e = .yes ∧ e.excepted = .no ∧
      found check_c9dfe2428413_12 e true = true ∧ found check_c9dfe2428413_12 e false = false :=
  support_iff check_c9dfe2428413_12 e
example : tests check_c9dfe2428413_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第七条（节选）　制定标准应当有利于科学合理利用资源，推广科学技术成果，引导产业转型升级和模式创新，提升社会治理和公共服务水平，提高经济效益、社会效益、生态效益，做到安全上可行、技术上先进、经济上合理。
主语或事项与履行记录
-/
def check_d4b3f4024383_7 : Rule :=
  ⟨"制定标准", .subject, "应当有利于科学合理利用资源，推广科学技术成果，引导产业转型升级和模式创新，提升社会治理和公共服务水平，提高经济效益、社会效益、生态效益，做到安全上可行、技术上先进、经济上合理"⟩
theorem rule_d4b3f4024383_7 (e : Evidence) :
    review check_d4b3f4024383_7 e = .supports ↔ e.scope check_d4b3f4024383_7.lead = .yes ∧
      e.subject check_d4b3f4024383_7.lead = .yes ∧ frameMatches check_d4b3f4024383_7 e = .yes ∧ e.excepted = .no ∧
      found check_d4b3f4024383_7 e true = true ∧ found check_d4b3f4024383_7 e false = false :=
  support_iff check_d4b3f4024383_7 e
example : tests check_d4b3f4024383_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第三十七条（节选）　外来流动人员孕产妇应当住院分娩。
主语或事项与履行记录
-/
def check_014077948906_37 : Rule :=
  ⟨"外来流动人员孕产妇", .subject, "应当住院分娩"⟩
theorem rule_014077948906_37 (e : Evidence) :
    review check_014077948906_37 e = .supports ↔ e.scope check_014077948906_37.lead = .yes ∧
      e.subject check_014077948906_37.lead = .yes ∧ frameMatches check_014077948906_37 e = .yes ∧ e.excepted = .no ∧
      found check_014077948906_37 e true = true ∧ found check_014077948906_37 e false = false :=
  support_iff check_014077948906_37 e
example : tests check_014077948906_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第二十二条（节选）　经营者提供商品或者服务，应当用清晰明白的语言或者文字向消费者作出真实的介绍和说明，并就消费者的询问作出真实、明确的答复。
主语或事项与履行记录
-/
def check_f4f5dee5a30b_22 : Rule :=
  ⟨"经营者提供商品或者服务，", .subject, "应当用清晰明白的语言或者文字向消费者作出真实的介绍和说明，并就消费者的询问作出真实、明确的答复"⟩
theorem rule_f4f5dee5a30b_22 (e : Evidence) :
    review check_f4f5dee5a30b_22 e = .supports ↔ e.scope check_f4f5dee5a30b_22.lead = .yes ∧
      e.subject check_f4f5dee5a30b_22.lead = .yes ∧ frameMatches check_f4f5dee5a30b_22 e = .yes ∧ e.excepted = .no ∧
      found check_f4f5dee5a30b_22 e true = true ∧ found check_f4f5dee5a30b_22 e false = false :=
  support_iff check_f4f5dee5a30b_22 e
example : tests check_f4f5dee5a30b_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第二十五条（节选）　在拆迁安置过渡期间，拆迁人应当为临时设立清真食品供应点提供条件，并给予必要的经济补偿。
办理场合与履行记录
-/
def check_75d74e810280_25 : Rule :=
  ⟨"在拆迁安置过渡期间，拆迁人", .event, "应当为临时设立清真食品供应点提供条件，并给予必要的经济补偿"⟩
theorem rule_75d74e810280_25 (e : Evidence) :
    review check_75d74e810280_25 e = .supports ↔ e.scope check_75d74e810280_25.lead = .yes ∧
      e.subject check_75d74e810280_25.lead = .yes ∧ frameMatches check_75d74e810280_25 e = .yes ∧ e.excepted = .no ∧
      found check_75d74e810280_25 e true = true ∧ found check_75d74e810280_25 e false = false :=
  support_iff check_75d74e810280_25 e
example : tests check_75d74e810280_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第三条（节选）　保障粮食安全应当树立大食物观，发挥农业科技创新优势，发展都市现代农业，拓展粮食生产空间，构建多元化食物供给体系，全方位、多途径开发食物资源，满足人民群众对食物品种丰富多样、品质营养健康的消费需求。
主语或事项与履行记录
-/
def check_184b7bdb6999_3 : Rule :=
  ⟨"保障粮食安全", .subject, "应当树立大食物观，发挥农业科技创新优势，发展都市现代农业，拓展粮食生产空间，构建多元化食物供给体系，全方位、多途径开发食物资源，满足人民群众对食物品种丰富多样、品质营养健康的消费需求"⟩
theorem rule_184b7bdb6999_3 (e : Evidence) :
    review check_184b7bdb6999_3 e = .supports ↔ e.scope check_184b7bdb6999_3.lead = .yes ∧
      e.subject check_184b7bdb6999_3.lead = .yes ∧ frameMatches check_184b7bdb6999_3 e = .yes ∧ e.excepted = .no ∧
      found check_184b7bdb6999_3 e true = true ∧ found check_184b7bdb6999_3 e false = false :=
  support_iff check_184b7bdb6999_3 e
example : tests check_184b7bdb6999_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第五十四条（节选）　个人和家庭应当树立文明、健康、理性、绿色的消费理念，增强爱粮节粮意识，养成健康、节约的粮食消费习惯。
主语或事项与履行记录
-/
def check_184b7bdb6999_54 : Rule :=
  ⟨"个人和家庭", .subject, "应当树立文明、健康、理性、绿色的消费理念，增强爱粮节粮意识，养成健康、节约的粮食消费习惯"⟩
theorem rule_184b7bdb6999_54 (e : Evidence) :
    review check_184b7bdb6999_54 e = .supports ↔ e.scope check_184b7bdb6999_54.lead = .yes ∧
      e.subject check_184b7bdb6999_54.lead = .yes ∧ frameMatches check_184b7bdb6999_54 e = .yes ∧ e.excepted = .no ∧
      found check_184b7bdb6999_54 e true = true ∧ found check_184b7bdb6999_54 e false = false :=
  support_iff check_184b7bdb6999_54 e
example : tests check_184b7bdb6999_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第十八条（节选）　各级妇女联合会应当会同教育等部门与社区密切合作，指导和推进家庭教育，通过社区学校、家长学校、家庭文明建设指导中心等，开展家庭教育宣传，普及家庭教育知识，推广家庭教育经验。
主语或事项与履行记录
-/
def check_8d9c19d30985_18 : Rule :=
  ⟨"各级妇女联合会", .subject, "应当会同教育等部门与社区密切合作，指导和推进家庭教育，通过社区学校、家长学校、家庭文明建设指导中心等，开展家庭教育宣传，普及家庭教育知识，推广家庭教育经验"⟩
theorem rule_8d9c19d30985_18 (e : Evidence) :
    review check_8d9c19d30985_18 e = .supports ↔ e.scope check_8d9c19d30985_18.lead = .yes ∧
      e.subject check_8d9c19d30985_18.lead = .yes ∧ frameMatches check_8d9c19d30985_18 e = .yes ∧ e.excepted = .no ∧
      found check_8d9c19d30985_18 e true = true ∧ found check_8d9c19d30985_18 e false = false :=
  support_iff check_8d9c19d30985_18 e
example : tests check_8d9c19d30985_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第十二条（节选）　重要地区和主要景观道路两侧新建建设项目，应当在建设项目沿道路一侧设置一定比例和宽度的集中绿地。
主语或事项与履行记录
-/
def check_56ed3d6c96c9_12 : Rule :=
  ⟨"重要地区和主要景观道路两侧新建建设项目，", .subject, "应当在建设项目沿道路一侧设置一定比例和宽度的集中绿地"⟩
theorem rule_56ed3d6c96c9_12 (e : Evidence) :
    review check_56ed3d6c96c9_12 e = .supports ↔ e.scope check_56ed3d6c96c9_12.lead = .yes ∧
      e.subject check_56ed3d6c96c9_12.lead = .yes ∧ frameMatches check_56ed3d6c96c9_12 e = .yes ∧ e.excepted = .no ∧
      found check_56ed3d6c96c9_12 e true = true ∧ found check_56ed3d6c96c9_12 e false = false :=
  support_iff check_56ed3d6c96c9_12 e
example : tests check_56ed3d6c96c9_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第十三条（节选）　居住区绿化应当合理布局，选用适宜的植物种类，综合考虑居住环境与采光、通风、安全等要求。
主语或事项与履行记录
-/
def check_56ed3d6c96c9_13 : Rule :=
  ⟨"居住区绿化", .subject, "应当合理布局，选用适宜的植物种类，综合考虑居住环境与采光、通风、安全等要求"⟩
theorem rule_56ed3d6c96c9_13 (e : Evidence) :
    review check_56ed3d6c96c9_13 e = .supports ↔ e.scope check_56ed3d6c96c9_13.lead = .yes ∧
      e.subject check_56ed3d6c96c9_13.lead = .yes ∧ frameMatches check_56ed3d6c96c9_13 e = .yes ∧ e.excepted = .no ∧
      found check_56ed3d6c96c9_13 e true = true ∧ found check_56ed3d6c96c9_13 e false = false :=
  support_iff check_56ed3d6c96c9_13 e
example : tests check_56ed3d6c96c9_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第六十七条（节选）　国家规定实行就业准入控制的职业（工种），用人单位应当从取得相应职业资格证书的人员中录用。
主语或事项与履行记录
-/
def check_e2b9ecad8a81_67 : Rule :=
  ⟨"国家规定实行就业准入控制的职业（工种），用人单位", .subject, "应当从取得相应职业资格证书的人员中录用"⟩
theorem rule_e2b9ecad8a81_67 (e : Evidence) :
    review check_e2b9ecad8a81_67 e = .supports ↔ e.scope check_e2b9ecad8a81_67.lead = .yes ∧
      e.subject check_e2b9ecad8a81_67.lead = .yes ∧ frameMatches check_e2b9ecad8a81_67 e = .yes ∧ e.excepted = .no ∧
      found check_e2b9ecad8a81_67 e true = true ∧ found check_e2b9ecad8a81_67 e false = false :=
  support_iff check_e2b9ecad8a81_67 e
example : tests check_e2b9ecad8a81_67 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第十三条（节选）　船舶在绿色航运示范区航行、停泊和作业，其船型、船龄、防污染结构设备、载运货物种类、污染物排放与碳排放水平、岸电使用应当同时符合绿色航运示范区的有关要求。
主语或事项与履行记录
-/
def check_9a97b3fe4cc8_13 : Rule :=
  ⟨"船舶在绿色航运示范区航行、停泊和作业，其船型、船龄、防污染结构设备、载运货物种类、污染物排放与碳排放水平、岸电使用", .subject, "应当同时符合绿色航运示范区的有关要求"⟩
theorem rule_9a97b3fe4cc8_13 (e : Evidence) :
    review check_9a97b3fe4cc8_13 e = .supports ↔ e.scope check_9a97b3fe4cc8_13.lead = .yes ∧
      e.subject check_9a97b3fe4cc8_13.lead = .yes ∧ frameMatches check_9a97b3fe4cc8_13 e = .yes ∧ e.excepted = .no ∧
      found check_9a97b3fe4cc8_13 e true = true ∧ found check_9a97b3fe4cc8_13 e false = false :=
  support_iff check_9a97b3fe4cc8_13 e
example : tests check_9a97b3fe4cc8_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第四条（节选）　经市政府批准由区政府代编的乡、镇本级预算草案、预算调整方案、决算草案，应当报乡、镇人民代表大会审查和批准。
主语或事项与履行记录
-/
def check_9b22b1f1488f_4 : Rule :=
  ⟨"经市政府批准由区政府代编的乡、镇本级预算草案、预算调整方案、决算草案，", .subject, "应当报乡、镇人民代表大会审查和批准"⟩
theorem rule_9b22b1f1488f_4 (e : Evidence) :
    review check_9b22b1f1488f_4 e = .supports ↔ e.scope check_9b22b1f1488f_4.lead = .yes ∧
      e.subject check_9b22b1f1488f_4.lead = .yes ∧ frameMatches check_9b22b1f1488f_4 e = .yes ∧ e.excepted = .no ∧
      found check_9b22b1f1488f_4 e true = true ∧ found check_9b22b1f1488f_4 e false = false :=
  support_iff check_9b22b1f1488f_4 e
example : tests check_9b22b1f1488f_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第八十三条（节选）　取得食品、食品添加剂、食品相关产品生产许可的生产企业、取得准许生产证的食品生产加工小作坊以及取得食品经营许可的经营企业，在相关许可有效期内连续停止生产经营一年以上的，在恢复生产经营之前，应当向所在地的区市场监督管理部门报告。
前件与履行记录
-/
def check_aabc3adf7d85_83 : Rule :=
  ⟨"取得食品、食品添加剂、食品相关产品生产许可的生产企业、取得准许生产证的食品生产加工小作坊以及取得食品经营许可的经营企业，在相关许可有效期内连续停止生产经营一年以上的，在恢复生产经营之前，", .condition, "应当向所在地的区市场监督管理部门报告"⟩
theorem rule_aabc3adf7d85_83 (e : Evidence) :
    review check_aabc3adf7d85_83 e = .supports ↔ e.scope check_aabc3adf7d85_83.lead = .yes ∧
      e.subject check_aabc3adf7d85_83.lead = .yes ∧ frameMatches check_aabc3adf7d85_83 e = .yes ∧ e.excepted = .no ∧
      found check_aabc3adf7d85_83 e true = true ∧ found check_aabc3adf7d85_83 e false = false :=
  support_iff check_aabc3adf7d85_83 e
example : tests check_aabc3adf7d85_83 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第四条（节选）　高等教育应当以立德树人为根本任务，加强理想信念教育，培育和践行社会主义核心价值观，将思想价值引领贯穿于教育教学全过程，培养具有社会责任感、创新精神和实践能力，德、智、体、美全面发展的社会主义建设者和接班人。
主语或事项与履行记录
-/
def check_5afeaa5b644d_4 : Rule :=
  ⟨"高等教育", .subject, "应当以立德树人为根本任务，加强理想信念教育，培育和践行社会主义核心价值观，将思想价值引领贯穿于教育教学全过程，培养具有社会责任感、创新精神和实践能力，德、智、体、美全面发展的社会主义建设者和接班人"⟩
theorem rule_5afeaa5b644d_4 (e : Evidence) :
    review check_5afeaa5b644d_4 e = .supports ↔ e.scope check_5afeaa5b644d_4.lead = .yes ∧
      e.subject check_5afeaa5b644d_4.lead = .yes ∧ frameMatches check_5afeaa5b644d_4 e = .yes ∧ e.excepted = .no ∧
      found check_5afeaa5b644d_4 e true = true ∧ found check_5afeaa5b644d_4 e false = false :=
  support_iff check_5afeaa5b644d_4 e
example : tests check_5afeaa5b644d_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第四十一条（节选）　市和沿岸区人民政府在滨水公共空间规划、建设、开放和管理工作中，应当坚持把最好的资源留给人民、把更多的公共空间留给人民的开放共享理念，向社会公众提供高品质的滨水公共空间。
主语或事项与履行记录
-/
def check_4eb9d9312d05_41 : Rule :=
  ⟨"市和沿岸区人民政府在滨水公共空间规划、建设、开放和管理工作中，", .subject, "应当坚持把最好的资源留给人民、把更多的公共空间留给人民的开放共享理念，向社会公众提供高品质的滨水公共空间"⟩
theorem rule_4eb9d9312d05_41 (e : Evidence) :
    review check_4eb9d9312d05_41 e = .supports ↔ e.scope check_4eb9d9312d05_41.lead = .yes ∧
      e.subject check_4eb9d9312d05_41.lead = .yes ∧ frameMatches check_4eb9d9312d05_41 e = .yes ∧ e.excepted = .no ∧
      found check_4eb9d9312d05_41 e true = true ∧ found check_4eb9d9312d05_41 e false = false :=
  support_iff check_4eb9d9312d05_41 e
example : tests check_4eb9d9312d05_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第三条（节选）　推进自贸试验区建设，应当坚持党的全面领导，坚持以高水平开放为引领、以制度创新为核心，坚持统筹发展和安全，稳步扩大规则、规制、管理、标准等制度型开放，加强改革整体谋划和系统集成，推动全产业链创新发展，为全面深化改革和扩大开放探索新路径、积累新经验。
主语或事项与履行记录
-/
def check_61edc11408c6_3 : Rule :=
  ⟨"推进自贸试验区建设，", .subject, "应当坚持党的全面领导，坚持以高水平开放为引领、以制度创新为核心，坚持统筹发展和安全，稳步扩大规则、规制、管理、标准等制度型开放，加强改革整体谋划和系统集成，推动全产业链创新发展，为全面深化改革和扩大开放探索新路径、积累新经验"⟩
theorem rule_61edc11408c6_3 (e : Evidence) :
    review check_61edc11408c6_3 e = .supports ↔ e.scope check_61edc11408c6_3.lead = .yes ∧
      e.subject check_61edc11408c6_3.lead = .yes ∧ frameMatches check_61edc11408c6_3 e = .yes ∧ e.excepted = .no ∧
      found check_61edc11408c6_3 e true = true ∧ found check_61edc11408c6_3 e false = false :=
  support_iff check_61edc11408c6_3 e
set_option maxRecDepth 4096 in
example : tests check_61edc11408c6_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第六条（节选）　自贸试验区营商环境建设应当对标最高标准、最高水平，打造贸易投资便利、行政效率高效、政务服务规范、法治体系完善的国际一流营商环境，以企业等经营主体获得感为评价标准，以政府职能转变为核心，以形成可复制、可推广的制度成果为着力点，为企业等经营主体投资兴业营造稳定、公平、透明、可预期的发展环境。
主语或事项与履行记录
-/
def check_61edc11408c6_6 : Rule :=
  ⟨"自贸试验区营商环境建设", .subject, "应当对标最高标准、最高水平，打造贸易投资便利、行政效率高效、政务服务规范、法治体系完善的国际一流营商环境，以企业等经营主体获得感为评价标准，以政府职能转变为核心，以形成可复制、可推广的制度成果为着力点，为企业等经营主体投资兴业营造稳定、公平、透明、可预期的发展环境"⟩
theorem rule_61edc11408c6_6 (e : Evidence) :
    review check_61edc11408c6_6 e = .supports ↔ e.scope check_61edc11408c6_6.lead = .yes ∧
      e.subject check_61edc11408c6_6.lead = .yes ∧ frameMatches check_61edc11408c6_6 e = .yes ∧ e.excepted = .no ∧
      found check_61edc11408c6_6 e true = true ∧ found check_61edc11408c6_6 e false = false :=
  support_iff check_61edc11408c6_6 e
set_option maxRecDepth 4096 in
example : tests check_61edc11408c6_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
