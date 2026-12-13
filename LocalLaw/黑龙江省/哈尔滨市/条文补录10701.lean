import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文节选
第二十条（节选）　在旧址保护范围和建设控制地带内进行建设项目，应当依法事先进行旧址文物调查、勘探，所需费用由建设单位列入建设工程预算。
主语或事项与履行记录
-/
def check_5b477d01b66e_20 : Rule :=
  ⟨"在旧址保护范围和建设控制地带内进行建设项目，", .subject, "应当依法事先进行旧址文物调查、勘探，所需费用由建设单位列入建设工程预算"⟩
theorem rule_5b477d01b66e_20 (e : Evidence) :
    review check_5b477d01b66e_20 e = .supports ↔ e.scope check_5b477d01b66e_20.lead = .yes ∧
      e.subject check_5b477d01b66e_20.lead = .yes ∧ frameMatches check_5b477d01b66e_20 e = .yes ∧ e.excepted = .no ∧
      found check_5b477d01b66e_20 e true = true ∧ found check_5b477d01b66e_20 e false = false :=
  support_iff check_5b477d01b66e_20 e
example : tests check_5b477d01b66e_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第七条（节选）　市、区县（市）人民政府及其有关部门应当将建设中国—上海合作组织冰雪体育示范区，作为冰雪运动及冰雪运动产业发展促进的重要措施，按照各自职责推进示范区赛事中心、人才中心、产业中心、文化中心、对外交流合作中心建设。
主语或事项与履行记录
-/
def check_f34730251f66_7 : Rule :=
  ⟨"市、区县（市）人民政府及其有关部门", .subject, "应当将建设中国—上海合作组织冰雪体育示范区，作为冰雪运动及冰雪运动产业发展促进的重要措施，按照各自职责推进示范区赛事中心、人才中心、产业中心、文化中心、对外交流合作中心建设"⟩
theorem rule_f34730251f66_7 (e : Evidence) :
    review check_f34730251f66_7 e = .supports ↔ e.scope check_f34730251f66_7.lead = .yes ∧
      e.subject check_f34730251f66_7.lead = .yes ∧ frameMatches check_f34730251f66_7 e = .yes ∧ e.excepted = .no ∧
      found check_f34730251f66_7 e true = true ∧ found check_f34730251f66_7 e false = false :=
  support_iff check_f34730251f66_7 e
example : tests check_f34730251f66_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第十七条（节选）　市、区县（市）人民政府应当科学布局冰雪运动竞技项目，巩固冰球、冰壶、花样滑冰等传统项目的优势地位，积极引进、培育和推广冰盘、冰上龙舟等项目，打造新兴项目引领示范地。
主语或事项与履行记录
-/
def check_f34730251f66_17 : Rule :=
  ⟨"市、区县（市）人民政府", .subject, "应当科学布局冰雪运动竞技项目，巩固冰球、冰壶、花样滑冰等传统项目的优势地位，积极引进、培育和推广冰盘、冰上龙舟等项目，打造新兴项目引领示范地"⟩
theorem rule_f34730251f66_17 (e : Evidence) :
    review check_f34730251f66_17 e = .supports ↔ e.scope check_f34730251f66_17.lead = .yes ∧
      e.subject check_f34730251f66_17.lead = .yes ∧ frameMatches check_f34730251f66_17 e = .yes ∧ e.excepted = .no ∧
      found check_f34730251f66_17 e true = true ∧ found check_f34730251f66_17 e false = false :=
  support_iff check_f34730251f66_17 e
example : tests check_f34730251f66_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第三十一条（节选）　特许经营期届满，应当重新选择项目的特许经营者。
主语或事项与履行记录
-/
def check_3dc8d3147aba_31 : Rule :=
  ⟨"特许经营期届满，", .subject, "应当重新选择项目的特许经营者"⟩
theorem rule_3dc8d3147aba_31 (e : Evidence) :
    review check_3dc8d3147aba_31 e = .supports ↔ e.scope check_3dc8d3147aba_31.lead = .yes ∧
      e.subject check_3dc8d3147aba_31.lead = .yes ∧ frameMatches check_3dc8d3147aba_31 e = .yes ∧ e.excepted = .no ∧
      found check_3dc8d3147aba_31 e true = true ∧ found check_3dc8d3147aba_31 e false = false :=
  support_iff check_3dc8d3147aba_31 e
example : tests check_3dc8d3147aba_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第三十八条（节选）　计量器具应当经法定的计量检定机构检定合格。
主语或事项与履行记录
-/
def check_5631913bfe46_38 : Rule :=
  ⟨"计量器具", .subject, "应当经法定的计量检定机构检定合格"⟩
theorem rule_5631913bfe46_38 (e : Evidence) :
    review check_5631913bfe46_38 e = .supports ↔ e.scope check_5631913bfe46_38.lead = .yes ∧
      e.subject check_5631913bfe46_38.lead = .yes ∧ frameMatches check_5631913bfe46_38 e = .yes ∧ e.excepted = .no ∧
      found check_5631913bfe46_38 e true = true ∧ found check_5631913bfe46_38 e false = false :=
  support_iff check_5631913bfe46_38 e
example : tests check_5631913bfe46_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第四十二条（节选）　城市环卫、绿化、道桥等市政公共事业用水，应当到城市公共供水企业办理手续。
主语或事项与履行记录
-/
def check_5631913bfe46_42 : Rule :=
  ⟨"城市环卫、绿化、道桥等市政公共事业用水，", .subject, "应当到城市公共供水企业办理手续"⟩
theorem rule_5631913bfe46_42 (e : Evidence) :
    review check_5631913bfe46_42 e = .supports ↔ e.scope check_5631913bfe46_42.lead = .yes ∧
      e.subject check_5631913bfe46_42.lead = .yes ∧ frameMatches check_5631913bfe46_42 e = .yes ∧ e.excepted = .no ∧
      found check_5631913bfe46_42 e true = true ∧ found check_5631913bfe46_42 e false = false :=
  support_iff check_5631913bfe46_42 e
example : tests check_5631913bfe46_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第四十五条（节选）　公共汽车、电车站点，应当以所在区域地名、街路名、历史文化景点名称或者城市公共服务机构名称等命名，方便公众识别。
主语或事项与履行记录
-/
def check_b5fb1aad4ce3_45 : Rule :=
  ⟨"公共汽车、电车站点，", .subject, "应当以所在区域地名、街路名、历史文化景点名称或者城市公共服务机构名称等命名，方便公众识别"⟩
theorem rule_b5fb1aad4ce3_45 (e : Evidence) :
    review check_b5fb1aad4ce3_45 e = .supports ↔ e.scope check_b5fb1aad4ce3_45.lead = .yes ∧
      e.subject check_b5fb1aad4ce3_45.lead = .yes ∧ frameMatches check_b5fb1aad4ce3_45 e = .yes ∧ e.excepted = .no ∧
      found check_b5fb1aad4ce3_45 e true = true ∧ found check_b5fb1aad4ce3_45 e false = false :=
  support_iff check_b5fb1aad4ce3_45 e
example : tests check_b5fb1aad4ce3_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第十条（节选）　新建、改建、扩建市政基础设施工程应当配套建设雨水收集利用设施，增强绿地、砂石地面、可渗透路面和自然地面对雨水的滞渗能力，利用建筑物、停车场、广场、道路等建设雨水收集利用设施，削减雨水径流，提高城市内涝防治能力。
主语或事项与履行记录
-/
def check_36aa82c3d685_10 : Rule :=
  ⟨"新建、改建、扩建市政基础设施工程", .subject, "应当配套建设雨水收集利用设施，增强绿地、砂石地面、可渗透路面和自然地面对雨水的滞渗能力，利用建筑物、停车场、广场、道路等建设雨水收集利用设施，削减雨水径流，提高城市内涝防治能力"⟩
theorem rule_36aa82c3d685_10 (e : Evidence) :
    review check_36aa82c3d685_10 e = .supports ↔ e.scope check_36aa82c3d685_10.lead = .yes ∧
      e.subject check_36aa82c3d685_10.lead = .yes ∧ frameMatches check_36aa82c3d685_10 e = .yes ∧ e.excepted = .no ∧
      found check_36aa82c3d685_10 e true = true ∧ found check_36aa82c3d685_10 e false = false :=
  support_iff check_36aa82c3d685_10 e
example : tests check_36aa82c3d685_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第三十八条（节选）　家长应当为学生健康成长营造良好的家庭环境，支持学生参加学校劳动、文化体育活动和社会公益活动，引导学生树立崇德向善、自尊自信、理性平和、乐观向上的心理品质，培养学生良好的体育锻炼习惯、科学饮食习惯，形成文明健康的生活方式。
主语或事项与履行记录
-/
def check_a8eb9c3d8121_38 : Rule :=
  ⟨"家长", .subject, "应当为学生健康成长营造良好的家庭环境，支持学生参加学校劳动、文化体育活动和社会公益活动，引导学生树立崇德向善、自尊自信、理性平和、乐观向上的心理品质，培养学生良好的体育锻炼习惯、科学饮食习惯，形成文明健康的生活方式"⟩
theorem rule_a8eb9c3d8121_38 (e : Evidence) :
    review check_a8eb9c3d8121_38 e = .supports ↔ e.scope check_a8eb9c3d8121_38.lead = .yes ∧
      e.subject check_a8eb9c3d8121_38.lead = .yes ∧ frameMatches check_a8eb9c3d8121_38 e = .yes ∧ e.excepted = .no ∧
      found check_a8eb9c3d8121_38 e true = true ∧ found check_a8eb9c3d8121_38 e false = false :=
  support_iff check_a8eb9c3d8121_38 e
set_option maxRecDepth 4096 in
example : tests check_a8eb9c3d8121_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第十五条（节选）　全部或者部分使用国有资金投资或者国家融资的建设工程，应当按照国家发布的计价规则和标准编制招标文件、进行评标定标、确定工程承包合同价款。
主语或事项与履行记录
-/
def check_8b7cb6ae18ec_15 : Rule :=
  ⟨"全部或者部分使用国有资金投资或者国家融资的建设工程，", .subject, "应当按照国家发布的计价规则和标准编制招标文件、进行评标定标、确定工程承包合同价款"⟩
theorem rule_8b7cb6ae18ec_15 (e : Evidence) :
    review check_8b7cb6ae18ec_15 e = .supports ↔ e.scope check_8b7cb6ae18ec_15.lead = .yes ∧
      e.subject check_8b7cb6ae18ec_15.lead = .yes ∧ frameMatches check_8b7cb6ae18ec_15 e = .yes ∧ e.excepted = .no ∧
      found check_8b7cb6ae18ec_15 e true = true ∧ found check_8b7cb6ae18ec_15 e false = false :=
  support_iff check_8b7cb6ae18ec_15 e
example : tests check_8b7cb6ae18ec_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第十八条（节选）　工程竣工验收合格，施工单位已经全面实际履行合同，建设单位应当按照合同约定支付工程价款。
主语或事项与履行记录
-/
def check_8b7cb6ae18ec_18 : Rule :=
  ⟨"工程竣工验收合格，施工单位已经全面实际履行合同，建设单位", .subject, "应当按照合同约定支付工程价款"⟩
theorem rule_8b7cb6ae18ec_18 (e : Evidence) :
    review check_8b7cb6ae18ec_18 e = .supports ↔ e.scope check_8b7cb6ae18ec_18.lead = .yes ∧
      e.subject check_8b7cb6ae18ec_18.lead = .yes ∧ frameMatches check_8b7cb6ae18ec_18 e = .yes ∧ e.excepted = .no ∧
      found check_8b7cb6ae18ec_18 e true = true ∧ found check_8b7cb6ae18ec_18 e false = false :=
  support_iff check_8b7cb6ae18ec_18 e
example : tests check_8b7cb6ae18ec_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第十六条（节选）　商品经营者和服务提供者应当诚信经营，公平竞争，文明服务，履行法定和约定义务，保障消费者合法权益。
主语或事项与履行记录
-/
def check_0f638236db51_16 : Rule :=
  ⟨"商品经营者和服务提供者", .subject, "应当诚信经营，公平竞争，文明服务，履行法定和约定义务，保障消费者合法权益"⟩
theorem rule_0f638236db51_16 (e : Evidence) :
    review check_0f638236db51_16 e = .supports ↔ e.scope check_0f638236db51_16.lead = .yes ∧
      e.subject check_0f638236db51_16.lead = .yes ∧ frameMatches check_0f638236db51_16 e = .yes ∧ e.excepted = .no ∧
      found check_0f638236db51_16 e true = true ∧ found check_0f638236db51_16 e false = false :=
  support_iff check_0f638236db51_16 e
example : tests check_0f638236db51_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第二十九条（节选）　居住区内的停车位、停车场应当首先满足业主的停车需求。
主语或事项与履行记录
-/
def check_5bb1250bb6e6_29 : Rule :=
  ⟨"居住区内的停车位、停车场", .subject, "应当首先满足业主的停车需求"⟩
theorem rule_5bb1250bb6e6_29 (e : Evidence) :
    review check_5bb1250bb6e6_29 e = .supports ↔ e.scope check_5bb1250bb6e6_29.lead = .yes ∧
      e.subject check_5bb1250bb6e6_29.lead = .yes ∧ frameMatches check_5bb1250bb6e6_29 e = .yes ∧ e.excepted = .no ∧
      found check_5bb1250bb6e6_29 e true = true ∧ found check_5bb1250bb6e6_29 e false = false :=
  support_iff check_5bb1250bb6e6_29 e
example : tests check_5bb1250bb6e6_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第三十条（节选）　机关、团体、事业单位办公场所的专用停车场，在有空余车位的前提下，应当允许在工作时间来办理事务的人员免费停车。
主语或事项与履行记录
-/
def check_5bb1250bb6e6_30 : Rule :=
  ⟨"机关、团体、事业单位办公场所的专用停车场，在有空余车位的前提下，", .subject, "应当允许在工作时间来办理事务的人员免费停车"⟩
theorem rule_5bb1250bb6e6_30 (e : Evidence) :
    review check_5bb1250bb6e6_30 e = .supports ↔ e.scope check_5bb1250bb6e6_30.lead = .yes ∧
      e.subject check_5bb1250bb6e6_30.lead = .yes ∧ frameMatches check_5bb1250bb6e6_30 e = .yes ∧ e.excepted = .no ∧
      found check_5bb1250bb6e6_30 e true = true ∧ found check_5bb1250bb6e6_30 e false = false :=
  support_iff check_5bb1250bb6e6_30 e
example : tests check_5bb1250bb6e6_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第三条（节选）　殡葬管理，应当积极地、有步骤地实行火葬，改革土葬，节约殡葬用地，革除丧葬陋俗，提倡文明节俭办丧事。
主语或事项与履行记录
-/
def check_1b7ca53c8619_3 : Rule :=
  ⟨"殡葬管理，", .subject, "应当积极地、有步骤地实行火葬，改革土葬，节约殡葬用地，革除丧葬陋俗，提倡文明节俭办丧事"⟩
theorem rule_1b7ca53c8619_3 (e : Evidence) :
    review check_1b7ca53c8619_3 e = .supports ↔ e.scope check_1b7ca53c8619_3.lead = .yes ∧
      e.subject check_1b7ca53c8619_3.lead = .yes ∧ frameMatches check_1b7ca53c8619_3 e = .yes ∧ e.excepted = .no ∧
      found check_1b7ca53c8619_3 e true = true ∧ found check_1b7ca53c8619_3 e false = false :=
  support_iff check_1b7ca53c8619_3 e
example : tests check_1b7ca53c8619_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第七条（节选）　本市公民死亡和外地公民在本市死亡，遗体应当就近火化。
主语或事项与履行记录
-/
def check_1b7ca53c8619_7 : Rule :=
  ⟨"本市公民死亡和外地公民在本市死亡，遗体", .subject, "应当就近火化"⟩
theorem rule_1b7ca53c8619_7 (e : Evidence) :
    review check_1b7ca53c8619_7 e = .supports ↔ e.scope check_1b7ca53c8619_7.lead = .yes ∧
      e.subject check_1b7ca53c8619_7.lead = .yes ∧ frameMatches check_1b7ca53c8619_7 e = .yes ∧ e.excepted = .no ∧
      found check_1b7ca53c8619_7 e true = true ∧ found check_1b7ca53c8619_7 e false = false :=
  support_iff check_1b7ca53c8619_7 e
example : tests check_1b7ca53c8619_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第十四条（节选）　信教群众办理丧事举行的宗教仪式，应当在经批准的宗教活动场所内进行。
主语或事项与履行记录
-/
def check_1b7ca53c8619_14 : Rule :=
  ⟨"信教群众办理丧事举行的宗教仪式，", .subject, "应当在经批准的宗教活动场所内进行"⟩
theorem rule_1b7ca53c8619_14 (e : Evidence) :
    review check_1b7ca53c8619_14 e = .supports ↔ e.scope check_1b7ca53c8619_14.lead = .yes ∧
      e.subject check_1b7ca53c8619_14.lead = .yes ∧ frameMatches check_1b7ca53c8619_14 e = .yes ∧ e.excepted = .no ∧
      found check_1b7ca53c8619_14 e true = true ∧ found check_1b7ca53c8619_14 e false = false :=
  support_iff check_1b7ca53c8619_14 e
example : tests check_1b7ca53c8619_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第二十条（节选）　建立公墓，应当经市民政部门审核同意，报省民政部门审批。
主语或事项与履行记录
-/
def check_1b7ca53c8619_20 : Rule :=
  ⟨"建立公墓，", .subject, "应当经市民政部门审核同意，报省民政部门审批"⟩
theorem rule_1b7ca53c8619_20 (e : Evidence) :
    review check_1b7ca53c8619_20 e = .supports ↔ e.scope check_1b7ca53c8619_20.lead = .yes ∧
      e.subject check_1b7ca53c8619_20.lead = .yes ∧ frameMatches check_1b7ca53c8619_20 e = .yes ∧ e.excepted = .no ∧
      found check_1b7ca53c8619_20 e true = true ∧ found check_1b7ca53c8619_20 e false = false :=
  support_iff check_1b7ca53c8619_20 e
example : tests check_1b7ca53c8619_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第二十一条（节选）　建设单位对在堤身及护堤地内修建的涵闸、泵站，埋设的穿堤管线、缆线等构造物及设施，应当定期检查，发现问题及时处理。
主语或事项与履行记录
-/
def check_1011717703fe_21 : Rule :=
  ⟨"建设单位对在堤身及护堤地内修建的涵闸、泵站，埋设的穿堤管线、缆线等构造物及设施，", .subject, "应当定期检查，发现问题及时处理"⟩
theorem rule_1011717703fe_21 (e : Evidence) :
    review check_1011717703fe_21 e = .supports ↔ e.scope check_1011717703fe_21.lead = .yes ∧
      e.subject check_1011717703fe_21.lead = .yes ∧ frameMatches check_1011717703fe_21 e = .yes ∧ e.excepted = .no ∧
      found check_1011717703fe_21 e true = true ∧ found check_1011717703fe_21 e false = false :=
  support_iff check_1011717703fe_21 e
example : tests check_1011717703fe_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第二十三条（节选）　市、区县（市）人民政府应当把全生命周期健康管理理念贯穿爱国卫生工作的各个环节，制定和实施健康教育与健康促进规划，推进健康城市、健康村镇、健康社区、健康单位、健康学校、健康家庭等建设，加强健康教育与健康促进机构和人才队伍建设。
主语或事项与履行记录
-/
def check_1f3345a79058_23 : Rule :=
  ⟨"市、区县（市）人民政府", .subject, "应当把全生命周期健康管理理念贯穿爱国卫生工作的各个环节，制定和实施健康教育与健康促进规划，推进健康城市、健康村镇、健康社区、健康单位、健康学校、健康家庭等建设，加强健康教育与健康促进机构和人才队伍建设"⟩
theorem rule_1f3345a79058_23 (e : Evidence) :
    review check_1f3345a79058_23 e = .supports ↔ e.scope check_1f3345a79058_23.lead = .yes ∧
      e.subject check_1f3345a79058_23.lead = .yes ∧ frameMatches check_1f3345a79058_23 e = .yes ∧ e.excepted = .no ∧
      found check_1f3345a79058_23 e true = true ∧ found check_1f3345a79058_23 e false = false :=
  support_iff check_1f3345a79058_23 e
example : tests check_1f3345a79058_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第十六条（节选）　体积大、整体性强或者需要拆分再处理的家具、家电等大件可回收物，应当预约回收单位上门收集。
主语或事项与履行记录
-/
def check_c24cfc0948b1_16 : Rule :=
  ⟨"体积大、整体性强或者需要拆分再处理的家具、家电等大件可回收物，", .subject, "应当预约回收单位上门收集"⟩
theorem rule_c24cfc0948b1_16 (e : Evidence) :
    review check_c24cfc0948b1_16 e = .supports ↔ e.scope check_c24cfc0948b1_16.lead = .yes ∧
      e.subject check_c24cfc0948b1_16.lead = .yes ∧ frameMatches check_c24cfc0948b1_16 e = .yes ∧ e.excepted = .no ∧
      found check_c24cfc0948b1_16 e true = true ∧ found check_c24cfc0948b1_16 e false = false :=
  support_iff check_c24cfc0948b1_16 e
example : tests check_c24cfc0948b1_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第九条（节选）　准保护区的水质应当能满足二级保护区的水质标准。
主语或事项与履行记录
-/
def check_11efe21df3fe_9 : Rule :=
  ⟨"准保护区的水质", .subject, "应当能满足二级保护区的水质标准"⟩
theorem rule_11efe21df3fe_9 (e : Evidence) :
    review check_11efe21df3fe_9 e = .supports ↔ e.scope check_11efe21df3fe_9.lead = .yes ∧
      e.subject check_11efe21df3fe_9.lead = .yes ∧ frameMatches check_11efe21df3fe_9 e = .yes ∧ e.excepted = .no ∧
      found check_11efe21df3fe_9 e true = true ∧ found check_11efe21df3fe_9 e false = false :=
  support_iff check_11efe21df3fe_9 e
example : tests check_11efe21df3fe_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
