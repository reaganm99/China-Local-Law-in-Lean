import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第三十八条（节选）　同一用户不同类别的用水应当分表计量。
主语或事项与履行记录
-/
def check_e6bc8387b3b0_38 : Rule :=
  ⟨"同一用户不同类别的用水", .subject, "应当分表计量"⟩
theorem rule_e6bc8387b3b0_38 (e : Evidence) :
    review check_e6bc8387b3b0_38 e = .supports ↔ e.scope check_e6bc8387b3b0_38.lead = .yes ∧
      e.subject check_e6bc8387b3b0_38.lead = .yes ∧ frameMatches check_e6bc8387b3b0_38 e = .yes ∧ e.excepted = .no ∧
      found check_e6bc8387b3b0_38 e true = true ∧ found check_e6bc8387b3b0_38 e false = false :=
  support_iff check_e6bc8387b3b0_38 e
example : tests check_e6bc8387b3b0_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第十六条（节选）　共同投资的供热工程建设资金和城市基础设施配套费用于供热的资金，应当用作供热的设施建设、设备更新改造及工艺技术改进。
主语或事项与履行记录
-/
def check_196f303b1151_16 : Rule :=
  ⟨"共同投资的供热工程建设资金和城市基础设施配套费用于供热的资金，", .subject, "应当用作供热的设施建设、设备更新改造及工艺技术改进"⟩
theorem rule_196f303b1151_16 (e : Evidence) :
    review check_196f303b1151_16 e = .supports ↔ e.scope check_196f303b1151_16.lead = .yes ∧
      e.subject check_196f303b1151_16.lead = .yes ∧ frameMatches check_196f303b1151_16 e = .yes ∧ e.excepted = .no ∧
      found check_196f303b1151_16 e true = true ∧ found check_196f303b1151_16 e false = false :=
  support_iff check_196f303b1151_16 e
example : tests check_196f303b1151_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第四条（节选）　对十一至十七周岁的青少年，应当根据他们的实际情况，就近安排植树或者参加力所能及的绿化活动。
主语或事项与履行记录
-/
def check_dfee331216e8_4 : Rule :=
  ⟨"对十一至十七周岁的青少年，", .subject, "应当根据他们的实际情况，就近安排植树或者参加力所能及的绿化活动"⟩
theorem rule_dfee331216e8_4 (e : Evidence) :
    review check_dfee331216e8_4 e = .supports ↔ e.scope check_dfee331216e8_4.lead = .yes ∧
      e.subject check_dfee331216e8_4.lead = .yes ∧ frameMatches check_dfee331216e8_4 e = .yes ∧ e.excepted = .no ∧
      found check_dfee331216e8_4 e true = true ∧ found check_dfee331216e8_4 e false = false :=
  support_iff check_dfee331216e8_4 e
example : tests check_dfee331216e8_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第六条（节选）　义务植树应当主要营造国有林、集体（单位）林和其他公共绿地。
主语或事项与履行记录
-/
def check_dfee331216e8_6 : Rule :=
  ⟨"义务植树", .subject, "应当主要营造国有林、集体（单位）林和其他公共绿地"⟩
theorem rule_dfee331216e8_6 (e : Evidence) :
    review check_dfee331216e8_6 e = .supports ↔ e.scope check_dfee331216e8_6.lead = .yes ∧
      e.subject check_dfee331216e8_6.lead = .yes ∧ frameMatches check_dfee331216e8_6 e = .yes ∧ e.excepted = .no ∧
      found check_dfee331216e8_6 e true = true ∧ found check_dfee331216e8_6 e false = false :=
  support_iff check_dfee331216e8_6 e
example : tests check_dfee331216e8_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第十七条（节选）　共同投资形成的林地林木、设施等权益应当分清资产所占比例和收益所占比例。
主语或事项与履行记录
-/
def check_c7b9dc5af577_17 : Rule :=
  ⟨"共同投资形成的林地林木、设施等权益", .subject, "应当分清资产所占比例和收益所占比例"⟩
theorem rule_c7b9dc5af577_17 (e : Evidence) :
    review check_c7b9dc5af577_17 e = .supports ↔ e.scope check_c7b9dc5af577_17.lead = .yes ∧
      e.subject check_c7b9dc5af577_17.lead = .yes ∧ frameMatches check_c7b9dc5af577_17 e = .yes ∧ e.excepted = .no ∧
      found check_c7b9dc5af577_17 e true = true ∧ found check_c7b9dc5af577_17 e false = false :=
  support_iff check_c7b9dc5af577_17 e
example : tests check_c7b9dc5af577_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第二十条（节选）　市人民政府有关部门起草的法规草案中涉及两个以上部门行政管理权限或者其他重大问题有分歧意见的，市人民政府在提出法规案前应当负责做好协调工作。
前件与履行记录
-/
def check_e40e3e9871ba_20 : Rule :=
  ⟨"市人民政府有关部门起草的法规草案中涉及两个以上部门行政管理权限或者其他重大问题有分歧意见的，市人民政府在提出法规案前", .condition, "应当负责做好协调工作"⟩
theorem rule_e40e3e9871ba_20 (e : Evidence) :
    review check_e40e3e9871ba_20 e = .supports ↔ e.scope check_e40e3e9871ba_20.lead = .yes ∧
      e.subject check_e40e3e9871ba_20.lead = .yes ∧ frameMatches check_e40e3e9871ba_20 e = .yes ∧ e.excepted = .no ∧
      found check_e40e3e9871ba_20 e true = true ∧ found check_e40e3e9871ba_20 e false = false :=
  support_iff check_e40e3e9871ba_20 e
example : tests check_e40e3e9871ba_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第六十六条（节选）　市人民政府制定规章的立法规划和立法计划应当和市人民代表大会及其常务委员会制定地方性法规的立法规划和立法计划相衔接。
主语或事项与履行记录
-/
def check_e40e3e9871ba_66 : Rule :=
  ⟨"市人民政府制定规章的立法规划和立法计划", .subject, "应当和市人民代表大会及其常务委员会制定地方性法规的立法规划和立法计划相衔接"⟩
theorem rule_e40e3e9871ba_66 (e : Evidence) :
    review check_e40e3e9871ba_66 e = .supports ↔ e.scope check_e40e3e9871ba_66.lead = .yes ∧
      e.subject check_e40e3e9871ba_66.lead = .yes ∧ frameMatches check_e40e3e9871ba_66 e = .yes ∧ e.excepted = .no ∧
      found check_e40e3e9871ba_66 e true = true ∧ found check_e40e3e9871ba_66 e false = false :=
  support_iff check_e40e3e9871ba_66 e
example : tests check_e40e3e9871ba_66 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第十二条（节选）　市、县（区）市政设施行政主管部门应当根据本级国民经济和社会发展规划、国土空间规划，会同自然资源、发展改革、交通运输、林业、文化和旅游等部门，编制市政设施专项规划，报同级人民政府批准后组织实施，并向社会公布。
主语或事项与履行记录
-/
def check_2d08586e9de8_12 : Rule :=
  ⟨"市、县（区）市政设施行政主管部门", .subject, "应当根据本级国民经济和社会发展规划、国土空间规划，会同自然资源、发展改革、交通运输、林业、文化和旅游等部门，编制市政设施专项规划，报同级人民政府批准后组织实施，并向社会公布"⟩
theorem rule_2d08586e9de8_12 (e : Evidence) :
    review check_2d08586e9de8_12 e = .supports ↔ e.scope check_2d08586e9de8_12.lead = .yes ∧
      e.subject check_2d08586e9de8_12.lead = .yes ∧ frameMatches check_2d08586e9de8_12 e = .yes ∧ e.excepted = .no ∧
      found check_2d08586e9de8_12 e true = true ∧ found check_2d08586e9de8_12 e false = false :=
  support_iff check_2d08586e9de8_12 e
example : tests check_2d08586e9de8_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第三条（节选）　文明城市建设促进工作应当坚持以人民为中心的发展思想，以提升人民群众获得感、幸福感、安全感为目标，符合省会城市的发展战略定位，贯穿本市经济、政治、文化、社会和生态文明建设各方面和全过程，完善全面、协调、常态和长效的推动机制，建设信仰坚定、崇德向善、文化厚重、和谐宜居、人民满意的城市。
主语或事项与履行记录
-/
def check_24ab4220355f_3 : Rule :=
  ⟨"文明城市建设促进工作", .subject, "应当坚持以人民为中心的发展思想，以提升人民群众获得感、幸福感、安全感为目标，符合省会城市的发展战略定位，贯穿本市经济、政治、文化、社会和生态文明建设各方面和全过程，完善全面、协调、常态和长效的推动机制，建设信仰坚定、崇德向善、文化厚重、和谐宜居、人民满意的城市"⟩
theorem rule_24ab4220355f_3 (e : Evidence) :
    review check_24ab4220355f_3 e = .supports ↔ e.scope check_24ab4220355f_3.lead = .yes ∧
      e.subject check_24ab4220355f_3.lead = .yes ∧ frameMatches check_24ab4220355f_3 e = .yes ∧ e.excepted = .no ∧
      found check_24ab4220355f_3 e true = true ∧ found check_24ab4220355f_3 e false = false :=
  support_iff check_24ab4220355f_3 e
set_option maxRecDepth 4096 in
example : tests check_24ab4220355f_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第七条（节选）　国家机关工作人员、人大代表、政协委员、先进模范人物、社会公众人物、窗口行业工作人员、文明引导员等，应当在文明城市建设促进工作中发挥示范带头作用。
主语或事项与履行记录
-/
def check_24ab4220355f_7 : Rule :=
  ⟨"国家机关工作人员、人大代表、政协委员、先进模范人物、社会公众人物、窗口行业工作人员、文明引导员等，", .subject, "应当在文明城市建设促进工作中发挥示范带头作用"⟩
theorem rule_24ab4220355f_7 (e : Evidence) :
    review check_24ab4220355f_7 e = .supports ↔ e.scope check_24ab4220355f_7.lead = .yes ∧
      e.subject check_24ab4220355f_7.lead = .yes ∧ frameMatches check_24ab4220355f_7 e = .yes ∧ e.excepted = .no ∧
      found check_24ab4220355f_7 e true = true ∧ found check_24ab4220355f_7 e false = false :=
  support_iff check_24ab4220355f_7 e
example : tests check_24ab4220355f_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第七条（节选）　市、县（区）农业行政主管部门应当会同相关部门和单位，建立无公害蔬菜的市场信息体系，为无公害蔬菜生产者、经营者和消费者提供技术指导和信息咨询，并根据需要开展其它相关服务活动。
主语或事项与履行记录
-/
def check_903d833d992e_7 : Rule :=
  ⟨"市、县（区）农业行政主管部门", .subject, "应当会同相关部门和单位，建立无公害蔬菜的市场信息体系，为无公害蔬菜生产者、经营者和消费者提供技术指导和信息咨询，并根据需要开展其它相关服务活动"⟩
theorem rule_903d833d992e_7 (e : Evidence) :
    review check_903d833d992e_7 e = .supports ↔ e.scope check_903d833d992e_7.lead = .yes ∧
      e.subject check_903d833d992e_7.lead = .yes ∧ frameMatches check_903d833d992e_7 e = .yes ∧ e.excepted = .no ∧
      found check_903d833d992e_7 e true = true ∧ found check_903d833d992e_7 e false = false :=
  support_iff check_903d833d992e_7 e
example : tests check_903d833d992e_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第二十七条（节选）　本市无公害蔬菜销往外地，应当有无公害农产品标识和市、县（区）农产品质量监督管理机构出具的无公害蔬菜质量合格证明。
主语或事项与履行记录
-/
def check_903d833d992e_27 : Rule :=
  ⟨"本市无公害蔬菜销往外地，", .subject, "应当有无公害农产品标识和市、县（区）农产品质量监督管理机构出具的无公害蔬菜质量合格证明"⟩
theorem rule_903d833d992e_27 (e : Evidence) :
    review check_903d833d992e_27 e = .supports ↔ e.scope check_903d833d992e_27.lead = .yes ∧
      e.subject check_903d833d992e_27.lead = .yes ∧ frameMatches check_903d833d992e_27 e = .yes ∧ e.excepted = .no ∧
      found check_903d833d992e_27 e true = true ∧ found check_903d833d992e_27 e false = false :=
  support_iff check_903d833d992e_27 e
example : tests check_903d833d992e_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第十六条（节选）　公墓、农村公益性墓地应当建设在荒山、荒沟或不宜开发耕种的瘠地上。
主语或事项与履行记录
-/
def check_1bbf353f357e_16 : Rule :=
  ⟨"公墓、农村公益性墓地", .subject, "应当建设在荒山、荒沟或不宜开发耕种的瘠地上"⟩
theorem rule_1bbf353f357e_16 (e : Evidence) :
    review check_1bbf353f357e_16 e = .supports ↔ e.scope check_1bbf353f357e_16.lead = .yes ∧
      e.subject check_1bbf353f357e_16.lead = .yes ∧ frameMatches check_1bbf353f357e_16 e = .yes ∧ e.excepted = .no ∧
      found check_1bbf353f357e_16 e true = true ∧ found check_1bbf353f357e_16 e false = false :=
  support_iff check_1bbf353f357e_16 e
example : tests check_1bbf353f357e_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第七条（节选）　每年四月为爱国卫生活动月，全市应当集中宣传爱国卫生知识，组织开展爱国卫生活动。
主语或事项与履行记录
-/
def check_8633607682b5_7 : Rule :=
  ⟨"每年四月为爱国卫生活动月，全市", .subject, "应当集中宣传爱国卫生知识，组织开展爱国卫生活动"⟩
theorem rule_8633607682b5_7 (e : Evidence) :
    review check_8633607682b5_7 e = .supports ↔ e.scope check_8633607682b5_7.lead = .yes ∧
      e.subject check_8633607682b5_7.lead = .yes ∧ frameMatches check_8633607682b5_7 e = .yes ∧ e.excepted = .no ∧
      found check_8633607682b5_7 e true = true ∧ found check_8633607682b5_7 e false = false :=
  support_iff check_8633607682b5_7 e
example : tests check_8633607682b5_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第六十四条（节选）　业主或者物业使用人装饰装修房屋，应当事先告知物业服务人，遵守房屋装饰装修和房屋安全使用的有关规定和管理规约。
主语或事项与履行记录
-/
def check_1688784fbd3c_64 : Rule :=
  ⟨"业主或者物业使用人装饰装修房屋，", .subject, "应当事先告知物业服务人，遵守房屋装饰装修和房屋安全使用的有关规定和管理规约"⟩
theorem rule_1688784fbd3c_64 (e : Evidence) :
    review check_1688784fbd3c_64 e = .supports ↔ e.scope check_1688784fbd3c_64.lead = .yes ∧
      e.subject check_1688784fbd3c_64.lead = .yes ∧ frameMatches check_1688784fbd3c_64 e = .yes ∧ e.excepted = .no ∧
      found check_1688784fbd3c_64 e true = true ∧ found check_1688784fbd3c_64 e false = false :=
  support_iff check_1688784fbd3c_64 e
example : tests check_1688784fbd3c_64 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第二十二条（节选）　村（居）民委员会应当发挥基层群众性自治组织的作用，开展多种形式的精神文明建设活动，弘扬尊老爱幼、勤俭节约、诚实守信等传统美德，倡导厚养薄葬，抵制高额彩礼，摒弃婚丧陋习。
主语或事项与履行记录
-/
def check_a6cc13ee45bf_22 : Rule :=
  ⟨"村（居）民委员会", .subject, "应当发挥基层群众性自治组织的作用，开展多种形式的精神文明建设活动，弘扬尊老爱幼、勤俭节约、诚实守信等传统美德，倡导厚养薄葬，抵制高额彩礼，摒弃婚丧陋习"⟩
theorem rule_a6cc13ee45bf_22 (e : Evidence) :
    review check_a6cc13ee45bf_22 e = .supports ↔ e.scope check_a6cc13ee45bf_22.lead = .yes ∧
      e.subject check_a6cc13ee45bf_22.lead = .yes ∧ frameMatches check_a6cc13ee45bf_22 e = .yes ∧ e.excepted = .no ∧
      found check_a6cc13ee45bf_22 e true = true ∧ found check_a6cc13ee45bf_22 e false = false :=
  support_iff check_a6cc13ee45bf_22 e
example : tests check_a6cc13ee45bf_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第十二条（节选）　大景区规划经批准后应当向社会公布。
主语或事项与履行记录
-/
def check_02bf2fd9aeaf_12 : Rule :=
  ⟨"大景区规划经批准后", .subject, "应当向社会公布"⟩
theorem rule_02bf2fd9aeaf_12 (e : Evidence) :
    review check_02bf2fd9aeaf_12 e = .supports ↔ e.scope check_02bf2fd9aeaf_12.lead = .yes ∧
      e.subject check_02bf2fd9aeaf_12.lead = .yes ∧ frameMatches check_02bf2fd9aeaf_12 e = .yes ∧ e.excepted = .no ∧
      found check_02bf2fd9aeaf_12 e true = true ∧ found check_02bf2fd9aeaf_12 e false = false :=
  support_iff check_02bf2fd9aeaf_12 e
example : tests check_02bf2fd9aeaf_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第十三条（节选）　开发区土地开发和基础设施建设，应当根据批准的发展规划和土地用途有计划地组织实施。
主语或事项与履行记录
-/
def check_b0d80e4bd7f5_13 : Rule :=
  ⟨"开发区土地开发和基础设施建设，", .subject, "应当根据批准的发展规划和土地用途有计划地组织实施"⟩
theorem rule_b0d80e4bd7f5_13 (e : Evidence) :
    review check_b0d80e4bd7f5_13 e = .supports ↔ e.scope check_b0d80e4bd7f5_13.lead = .yes ∧
      e.subject check_b0d80e4bd7f5_13.lead = .yes ∧ frameMatches check_b0d80e4bd7f5_13 e = .yes ∧ e.excepted = .no ∧
      found check_b0d80e4bd7f5_13 e true = true ∧ found check_b0d80e4bd7f5_13 e false = false :=
  support_iff check_b0d80e4bd7f5_13 e
example : tests check_b0d80e4bd7f5_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第十五条（节选）　开发区管委会根据市人民政府授权，负责开发区土地的储备、出让等有关工作，土地出让收益应当主要用于开发区的基础设施建设和土地开发。
主语或事项与履行记录
-/
def check_b0d80e4bd7f5_15 : Rule :=
  ⟨"开发区管委会根据市人民政府授权，负责开发区土地的储备、出让等有关工作，土地出让收益", .subject, "应当主要用于开发区的基础设施建设和土地开发"⟩
theorem rule_b0d80e4bd7f5_15 (e : Evidence) :
    review check_b0d80e4bd7f5_15 e = .supports ↔ e.scope check_b0d80e4bd7f5_15.lead = .yes ∧
      e.subject check_b0d80e4bd7f5_15.lead = .yes ∧ frameMatches check_b0d80e4bd7f5_15 e = .yes ∧ e.excepted = .no ∧
      found check_b0d80e4bd7f5_15 e true = true ∧ found check_b0d80e4bd7f5_15 e false = false :=
  support_iff check_b0d80e4bd7f5_15 e
example : tests check_b0d80e4bd7f5_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
