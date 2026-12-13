import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第十四条（节选）　义乌试验区应当加强与长三角其他区域在资本、技术、人才、市场等方面的合作，鼓励知名企业在义乌试验区设立生产基地，引导优势产业在义乌试验区集聚，实现资源要素的优化配置，增强义乌试验区大众贸易自由化和便利化的辐射带动作用。
明确要求的主语或事项与履行记录
-/
def check_f257573178d3_14 : Rule :=
  ⟨"义乌试验区", .subject, "应当加强与长三角其他区域在资本、技术、人才、市场等方面的合作，鼓励知名企业在义乌试验区设立生产基地，引导优势产业在义乌试验区集聚，实现资源要素的优化配置，增强义乌试验区大众贸易自由化和便利化的辐射带动作用"⟩
theorem rule_f257573178d3_14 (e : Evidence) :
    review check_f257573178d3_14 e = .supports ↔ e.scope check_f257573178d3_14.lead = .yes ∧
      e.subject check_f257573178d3_14.lead = .yes ∧ frameMatches check_f257573178d3_14 e = .yes ∧ e.excepted = .no ∧
      found check_f257573178d3_14 e true = true ∧ found check_f257573178d3_14 e false = false :=
  support_iff check_f257573178d3_14 e
example : tests check_f257573178d3_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第二十六条（节选）　义乌试验区应当配合金融监管部门完善金融风险监测和评估机制，建立与金融业务发展相适应的风险防范机制。
明确要求的主语或事项与履行记录
-/
def check_f257573178d3_26 : Rule :=
  ⟨"义乌试验区", .subject, "应当配合金融监管部门完善金融风险监测和评估机制，建立与金融业务发展相适应的风险防范机制"⟩
theorem rule_f257573178d3_26 (e : Evidence) :
    review check_f257573178d3_26 e = .supports ↔ e.scope check_f257573178d3_26.lead = .yes ∧
      e.subject check_f257573178d3_26.lead = .yes ∧ frameMatches check_f257573178d3_26 e = .yes ∧ e.excepted = .no ∧
      found check_f257573178d3_26 e true = true ∧ found check_f257573178d3_26 e false = false :=
  support_iff check_f257573178d3_26 e
example : tests check_f257573178d3_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第十条（节选）　省应急管理部门应当会同省其他负有安全生产监督管理职责的部门与长三角地区及其他周边省份有关部门，建立安全生产工作协作机制，统筹协调安全生产重大问题，构建信息互通、资源共享、联勤联动的安全管理体系，推进应急救援体系一体化建设，强化重大安全风险联合管控、应急预案衔接与协同救援处置，开展跨区域安全生产执法联动。
明确要求的主语或事项与履行记录
-/
def check_b5167ffa0dff_10 : Rule :=
  ⟨"省应急管理部门", .subject, "应当会同省其他负有安全生产监督管理职责的部门与长三角地区及其他周边省份有关部门，建立安全生产工作协作机制，统筹协调安全生产重大问题，构建信息互通、资源共享、联勤联动的安全管理体系，推进应急救援体系一体化建设，强化重大安全风险联合管控、应急预案衔接与协同救援处置，开展跨区域安全生产执法联动"⟩
theorem rule_b5167ffa0dff_10 (e : Evidence) :
    review check_b5167ffa0dff_10 e = .supports ↔ e.scope check_b5167ffa0dff_10.lead = .yes ∧
      e.subject check_b5167ffa0dff_10.lead = .yes ∧ frameMatches check_b5167ffa0dff_10 e = .yes ∧ e.excepted = .no ∧
      found check_b5167ffa0dff_10 e true = true ∧ found check_b5167ffa0dff_10 e false = false :=
  support_iff check_b5167ffa0dff_10 e
set_option maxRecDepth 4096 in
example : tests check_b5167ffa0dff_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第六条（节选）　矿山企业新建、改建、扩建以及技术改造工程项目（以下统称矿山建设工程）必须有保障安全生产，防止事故、尘毒危害和其他有害因素的安全设施。
明确要求的主语或事项与履行记录
-/
def check_faaa796157c7_6 : Rule :=
  ⟨"矿山企业新建、改建、扩建以及技术改造工程项目（以下统称矿山建设工程）", .subject, "必须有保障安全生产，防止事故、尘毒危害和其他有害因素的安全设施"⟩
theorem rule_faaa796157c7_6 (e : Evidence) :
    review check_faaa796157c7_6 e = .supports ↔ e.scope check_faaa796157c7_6.lead = .yes ∧
      e.subject check_faaa796157c7_6.lead = .yes ∧ frameMatches check_faaa796157c7_6 e = .yes ∧ e.excepted = .no ∧
      found check_faaa796157c7_6 e true = true ∧ found check_faaa796157c7_6 e false = false :=
  support_iff check_faaa796157c7_6 e
example : tests check_faaa796157c7_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第五十五条（节选）　过往车辆驾乘人员、行人以及其他有关人员发现交通事故受伤人员，应当主动协助当事人实施救援，并及时报告医疗急救机构和公安机关交通管理部门。
明确要求的主语或事项与履行记录
-/
def check_8466f6c8c5a3_55 : Rule :=
  ⟨"过往车辆驾乘人员、行人以及其他有关人员发现交通事故受伤人员，", .subject, "应当主动协助当事人实施救援，并及时报告医疗急救机构和公安机关交通管理部门"⟩
theorem rule_8466f6c8c5a3_55 (e : Evidence) :
    review check_8466f6c8c5a3_55 e = .supports ↔ e.scope check_8466f6c8c5a3_55.lead = .yes ∧
      e.subject check_8466f6c8c5a3_55.lead = .yes ∧ frameMatches check_8466f6c8c5a3_55 e = .yes ∧ e.excepted = .no ∧
      found check_8466f6c8c5a3_55 e true = true ∧ found check_8466f6c8c5a3_55 e false = false :=
  support_iff check_8466f6c8c5a3_55 e
example : tests check_8466f6c8c5a3_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第六十六条（节选）　用人单位招用人员、人力资源服务机构从事人力资源服务活动，应当保护劳动者的隐私和个人信息。
明确要求的主语或事项与履行记录
-/
def check_14fe127ce9b8_66 : Rule :=
  ⟨"用人单位招用人员、人力资源服务机构从事人力资源服务活动，", .subject, "应当保护劳动者的隐私和个人信息"⟩
theorem rule_14fe127ce9b8_66 (e : Evidence) :
    review check_14fe127ce9b8_66 e = .supports ↔ e.scope check_14fe127ce9b8_66.lead = .yes ∧
      e.subject check_14fe127ce9b8_66.lead = .yes ∧ frameMatches check_14fe127ce9b8_66 e = .yes ∧ e.excepted = .no ∧
      found check_14fe127ce9b8_66 e true = true ∧ found check_14fe127ce9b8_66 e false = false :=
  support_iff check_14fe127ce9b8_66 e
example : tests check_14fe127ce9b8_66 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第八条（节选）　广播电视工作应当面向群众，经常听取人民群众的意见、批评和建议，自觉接受人民群众的监督。
明确要求的主语或事项与履行记录
-/
def check_572cf33c114c_8 : Rule :=
  ⟨"广播电视工作", .subject, "应当面向群众，经常听取人民群众的意见、批评和建议，自觉接受人民群众的监督"⟩
theorem rule_572cf33c114c_8 (e : Evidence) :
    review check_572cf33c114c_8 e = .supports ↔ e.scope check_572cf33c114c_8.lead = .yes ∧
      e.subject check_572cf33c114c_8.lead = .yes ∧ frameMatches check_572cf33c114c_8 e = .yes ∧ e.excepted = .no ∧
      found check_572cf33c114c_8 e true = true ∧ found check_572cf33c114c_8 e false = false :=
  support_iff check_572cf33c114c_8 e
example : tests check_572cf33c114c_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第二十条（节选）　各级森林消防指挥部（所）应当加强昼夜值班和应急力量，加大森林消防巡查密度，严格火源、火种和易燃易爆物品管理，检查落实森林火灾的预防和扑救措施，及时消除森林火灾隐患。
明确要求的主语或事项与履行记录
-/
def check_d5c92af4539d_20 : Rule :=
  ⟨"各级森林消防指挥部（所）", .subject, "应当加强昼夜值班和应急力量，加大森林消防巡查密度，严格火源、火种和易燃易爆物品管理，检查落实森林火灾的预防和扑救措施，及时消除森林火灾隐患"⟩
theorem rule_d5c92af4539d_20 (e : Evidence) :
    review check_d5c92af4539d_20 e = .supports ↔ e.scope check_d5c92af4539d_20.lead = .yes ∧
      e.subject check_d5c92af4539d_20.lead = .yes ∧ frameMatches check_d5c92af4539d_20 e = .yes ∧ e.excepted = .no ∧
      found check_d5c92af4539d_20 e true = true ∧ found check_d5c92af4539d_20 e false = false :=
  support_iff check_d5c92af4539d_20 e
example : tests check_d5c92af4539d_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第十条（节选）　各级卫生主管部门和残疾人联合会应当组织医疗机构建立残疾儿童早期报告制度，开展残疾儿童筛查、诊断、评估、监测和转介工作，建立健全残疾儿童康复档案和数据库。
明确要求的主语或事项与履行记录
-/
def check_b8ea50ba8504_10 : Rule :=
  ⟨"各级卫生主管部门和残疾人联合会", .subject, "应当组织医疗机构建立残疾儿童早期报告制度，开展残疾儿童筛查、诊断、评估、监测和转介工作，建立健全残疾儿童康复档案和数据库"⟩
theorem rule_b8ea50ba8504_10 (e : Evidence) :
    review check_b8ea50ba8504_10 e = .supports ↔ e.scope check_b8ea50ba8504_10.lead = .yes ∧
      e.subject check_b8ea50ba8504_10.lead = .yes ∧ frameMatches check_b8ea50ba8504_10 e = .yes ∧ e.excepted = .no ∧
      found check_b8ea50ba8504_10 e true = true ∧ found check_b8ea50ba8504_10 e false = false :=
  support_iff check_b8ea50ba8504_10 e
example : tests check_b8ea50ba8504_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第三十三条（节选）　使用有休药期规定的渔用兽药的，应当确保水产品在休药期内不被用于食品消费；
明确要求的前件与履行记录
-/
def check_1ff1733f35b3_33 : Rule :=
  ⟨"使用有休药期规定的渔用兽药的，", .condition, "应当确保水产品在休药期内不被用于食品消费"⟩
theorem rule_1ff1733f35b3_33 (e : Evidence) :
    review check_1ff1733f35b3_33 e = .supports ↔ e.scope check_1ff1733f35b3_33.lead = .yes ∧
      e.subject check_1ff1733f35b3_33.lead = .yes ∧ frameMatches check_1ff1733f35b3_33 e = .yes ∧ e.excepted = .no ∧
      found check_1ff1733f35b3_33 e true = true ∧ found check_1ff1733f35b3_33 e false = false :=
  support_iff check_1ff1733f35b3_33 e
example : tests check_1ff1733f35b3_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第五条（节选）　港口规划应当根据本省国民经济和社会发展的要求以及国防建设的需要编制，体现合理利用港口岸线资源的原则，符合国土空间规划，并与江河流域规划、防洪规划、产业布局规划、水路运输发展规划和其他运输方式发展规划以及法律、法规规定的其他有关规划相衔接、协调。
明确要求的主语或事项与履行记录
-/
def check_8c2858cb0fb8_5 : Rule :=
  ⟨"港口规划", .subject, "应当根据本省国民经济和社会发展的要求以及国防建设的需要编制，体现合理利用港口岸线资源的原则，符合国土空间规划，并与江河流域规划、防洪规划、产业布局规划、水路运输发展规划和其他运输方式发展规划以及法律、法规规定的其他有关规划相衔接、协调"⟩
theorem rule_8c2858cb0fb8_5 (e : Evidence) :
    review check_8c2858cb0fb8_5 e = .supports ↔ e.scope check_8c2858cb0fb8_5.lead = .yes ∧
      e.subject check_8c2858cb0fb8_5.lead = .yes ∧ frameMatches check_8c2858cb0fb8_5 e = .yes ∧ e.excepted = .no ∧
      found check_8c2858cb0fb8_5 e true = true ∧ found check_8c2858cb0fb8_5 e false = false :=
  support_iff check_8c2858cb0fb8_5 e
set_option maxRecDepth 4096 in
example : tests check_8c2858cb0fb8_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第二十六条（节选）　港口经营人应当根据县级以上人民政府的指令优先安排抢险物资、救灾物资、国防建设等急需物资的作业。
明确要求的主语或事项与履行记录
-/
def check_8c2858cb0fb8_26 : Rule :=
  ⟨"港口经营人", .subject, "应当根据县级以上人民政府的指令优先安排抢险物资、救灾物资、国防建设等急需物资的作业"⟩
theorem rule_8c2858cb0fb8_26 (e : Evidence) :
    review check_8c2858cb0fb8_26 e = .supports ↔ e.scope check_8c2858cb0fb8_26.lead = .yes ∧
      e.subject check_8c2858cb0fb8_26.lead = .yes ∧ frameMatches check_8c2858cb0fb8_26 e = .yes ∧ e.excepted = .no ∧
      found check_8c2858cb0fb8_26 e true = true ∧ found check_8c2858cb0fb8_26 e false = false :=
  support_iff check_8c2858cb0fb8_26 e
example : tests check_8c2858cb0fb8_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第二十八条（节选）　医院、学校、宾馆、饭店、单位食堂、公园等人员聚集场所，粮库、食品生产经营场所、农贸市场、建筑工地、废品收购站、公共厕所、下水道、垃圾中转站、垃圾处理场等容易招致或者孳生病媒生物的场所，应当建立健全病媒生物预防控制制度，设置病媒生物防范、杀灭设施，落实专人负责病媒生物预防控制工作。
明确要求的主语或事项与履行记录
-/
def check_798d0aa54709_28 : Rule :=
  ⟨"医院、学校、宾馆、饭店、单位食堂、公园等人员聚集场所，粮库、食品生产经营场所、农贸市场、建筑工地、废品收购站、公共厕所、下水道、垃圾中转站、垃圾处理场等容易招致或者孳生病媒生物的场所，", .subject, "应当建立健全病媒生物预防控制制度，设置病媒生物防范、杀灭设施，落实专人负责病媒生物预防控制工作"⟩
theorem rule_798d0aa54709_28 (e : Evidence) :
    review check_798d0aa54709_28 e = .supports ↔ e.scope check_798d0aa54709_28.lead = .yes ∧
      e.subject check_798d0aa54709_28.lead = .yes ∧ frameMatches check_798d0aa54709_28 e = .yes ∧ e.excepted = .no ∧
      found check_798d0aa54709_28 e true = true ∧ found check_798d0aa54709_28 e false = false :=
  support_iff check_798d0aa54709_28 e
example : tests check_798d0aa54709_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第三十八条（节选）　发生管道事故的，事故发生地县级以上人民政府应当组织发展改革（能源）、公安、应急管理等部门立即启动相应的管道事故应急预案，进行事故应急处置与救援。
明确要求的前件与履行记录
-/
def check_2076f8be197a_38 : Rule :=
  ⟨"发生管道事故的，事故发生地县级以上人民政府", .condition, "应当组织发展改革（能源）、公安、应急管理等部门立即启动相应的管道事故应急预案，进行事故应急处置与救援"⟩
theorem rule_2076f8be197a_38 (e : Evidence) :
    review check_2076f8be197a_38 e = .supports ↔ e.scope check_2076f8be197a_38.lead = .yes ∧
      e.subject check_2076f8be197a_38.lead = .yes ∧ frameMatches check_2076f8be197a_38 e = .yes ∧ e.excepted = .no ∧
      found check_2076f8be197a_38 e true = true ∧ found check_2076f8be197a_38 e false = false :=
  support_iff check_2076f8be197a_38 e
example : tests check_2076f8be197a_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第二十二条（节选）　物业服务企业和出租房屋所有人、实际管理人发现涉毒可疑情况的，应当立即向公安机关报告并协助调查。
明确要求的前件与履行记录
-/
def check_45cded9256a2_22 : Rule :=
  ⟨"物业服务企业和出租房屋所有人、实际管理人发现涉毒可疑情况的，", .condition, "应当立即向公安机关报告并协助调查"⟩
theorem rule_45cded9256a2_22 (e : Evidence) :
    review check_45cded9256a2_22 e = .supports ↔ e.scope check_45cded9256a2_22.lead = .yes ∧
      e.subject check_45cded9256a2_22.lead = .yes ∧ frameMatches check_45cded9256a2_22 e = .yes ∧ e.excepted = .no ∧
      found check_45cded9256a2_22 e true = true ∧ found check_45cded9256a2_22 e false = false :=
  support_iff check_45cded9256a2_22 e
example : tests check_45cded9256a2_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第十二条（节选）　红十字会基层组织应当发展会员、志愿者，发挥红十字“博爱家园”、生命教育体验场所、应急救护培训基地以及站点等服务载体和平台作用，结合实际开展符合红十字宗旨的活动，联系和服务基层群众。
明确要求的主语或事项与履行记录
-/
def check_2f95ac4c9517_12 : Rule :=
  ⟨"红十字会基层组织", .subject, "应当发展会员、志愿者，发挥红十字“博爱家园”、生命教育体验场所、应急救护培训基地以及站点等服务载体和平台作用，结合实际开展符合红十字宗旨的活动，联系和服务基层群众"⟩
theorem rule_2f95ac4c9517_12 (e : Evidence) :
    review check_2f95ac4c9517_12 e = .supports ↔ e.scope check_2f95ac4c9517_12.lead = .yes ∧
      e.subject check_2f95ac4c9517_12.lead = .yes ∧ frameMatches check_2f95ac4c9517_12 e = .yes ∧ e.excepted = .no ∧
      found check_2f95ac4c9517_12 e true = true ∧ found check_2f95ac4c9517_12 e false = false :=
  support_iff check_2f95ac4c9517_12 e
example : tests check_2f95ac4c9517_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第二十五条（节选）　在吸毒人员较为集中的地区，经省人民政府卫生健康主管部门批准，市、县（市、区）人民政府卫生健康主管部门应当指定医疗卫生机构组织开展清洁针具免费交换工作。
明确要求的主语或事项与履行记录
-/
def check_c27d52a2c860_25 : Rule :=
  ⟨"在吸毒人员较为集中的地区，经省人民政府卫生健康主管部门批准，市、县（市、区）人民政府卫生健康主管部门", .subject, "应当指定医疗卫生机构组织开展清洁针具免费交换工作"⟩
theorem rule_c27d52a2c860_25 (e : Evidence) :
    review check_c27d52a2c860_25 e = .supports ↔ e.scope check_c27d52a2c860_25.lead = .yes ∧
      e.subject check_c27d52a2c860_25.lead = .yes ∧ frameMatches check_c27d52a2c860_25 e = .yes ∧ e.excepted = .no ∧
      found check_c27d52a2c860_25 e true = true ∧ found check_c27d52a2c860_25 e false = false :=
  support_iff check_c27d52a2c860_25 e
example : tests check_c27d52a2c860_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第三十四条（节选）　县（市、区）人民政府卫生健康主管部门应当指定具备条件的医疗机构作为艾滋病诊治医疗机构。
明确要求的主语或事项与履行记录
-/
def check_c27d52a2c860_34 : Rule :=
  ⟨"县（市、区）人民政府卫生健康主管部门", .subject, "应当指定具备条件的医疗机构作为艾滋病诊治医疗机构"⟩
theorem rule_c27d52a2c860_34 (e : Evidence) :
    review check_c27d52a2c860_34 e = .supports ↔ e.scope check_c27d52a2c860_34.lead = .yes ∧
      e.subject check_c27d52a2c860_34.lead = .yes ∧ frameMatches check_c27d52a2c860_34 e = .yes ∧ e.excepted = .no ∧
      found check_c27d52a2c860_34 e true = true ∧ found check_c27d52a2c860_34 e false = false :=
  support_iff check_c27d52a2c860_34 e
example : tests check_c27d52a2c860_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第五十条（节选）　机动车维修经营者对营运车辆进行整车修理、总成修理、二级维护的，作业完成后应当对车辆进行维修质量竣工检验检测，保证营运车辆符合规定的机动车安全技术标准。
明确要求的前件与履行记录
-/
def check_d5b278273081_50 : Rule :=
  ⟨"机动车维修经营者对营运车辆进行整车修理、总成修理、二级维护的，作业完成后", .condition, "应当对车辆进行维修质量竣工检验检测，保证营运车辆符合规定的机动车安全技术标准"⟩
theorem rule_d5b278273081_50 (e : Evidence) :
    review check_d5b278273081_50 e = .supports ↔ e.scope check_d5b278273081_50.lead = .yes ∧
      e.subject check_d5b278273081_50.lead = .yes ∧ frameMatches check_d5b278273081_50 e = .yes ∧ e.excepted = .no ∧
      found check_d5b278273081_50 e true = true ∧ found check_d5b278273081_50 e false = false :=
  support_iff check_d5b278273081_50 e
example : tests check_d5b278273081_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第三十条（节选）　地震灾害发生后，地震发生地县级以上人民政府应当根据地震灾害级别，组织有关部门立即启动相应地震应急预案，依照《中华人民共和国防震减灾法》等法律、法规规定做好地震应急救援工作，并及时将地震震情、灾情和抗震救灾等信息向上级人民政府报告。
明确要求的办理场合与履行记录
-/
def check_3c5f1e60fb23_30 : Rule :=
  ⟨"地震灾害发生后，地震发生地县级以上人民政府", .event, "应当根据地震灾害级别，组织有关部门立即启动相应地震应急预案，依照《中华人民共和国防震减灾法》等法律、法规规定做好地震应急救援工作，并及时将地震震情、灾情和抗震救灾等信息向上级人民政府报告"⟩
theorem rule_3c5f1e60fb23_30 (e : Evidence) :
    review check_3c5f1e60fb23_30 e = .supports ↔ e.scope check_3c5f1e60fb23_30.lead = .yes ∧
      e.subject check_3c5f1e60fb23_30.lead = .yes ∧ frameMatches check_3c5f1e60fb23_30 e = .yes ∧ e.excepted = .no ∧
      found check_3c5f1e60fb23_30 e true = true ∧ found check_3c5f1e60fb23_30 e false = false :=
  support_iff check_3c5f1e60fb23_30 e
example : tests check_3c5f1e60fb23_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第六条（节选）　省卫生健康主管部门应当依托一体化智能化公共数据平台，建立健全全省统一的“浙里急救”院前医疗急救信息系统，实现省、设区的市、县（市、区）院前医疗急救数据互联互通，并与公安、交通运输、应急管理、消防救援、红十字会等部门和单位数据共享、业务协同，提高院前医疗急救管理和服务的数字化、智能化水平。
明确要求的主语或事项与履行记录
-/
def check_eadb481e1c82_6 : Rule :=
  ⟨"省卫生健康主管部门", .subject, "应当依托一体化智能化公共数据平台，建立健全全省统一的“浙里急救”院前医疗急救信息系统，实现省、设区的市、县（市、区）院前医疗急救数据互联互通，并与公安、交通运输、应急管理、消防救援、红十字会等部门和单位数据共享、业务协同，提高院前医疗急救管理和服务的数字化、智能化水平"⟩
theorem rule_eadb481e1c82_6 (e : Evidence) :
    review check_eadb481e1c82_6 e = .supports ↔ e.scope check_eadb481e1c82_6.lead = .yes ∧
      e.subject check_eadb481e1c82_6.lead = .yes ∧ frameMatches check_eadb481e1c82_6 e = .yes ∧ e.excepted = .no ∧
      found check_eadb481e1c82_6 e true = true ∧ found check_eadb481e1c82_6 e false = false :=
  support_iff check_eadb481e1c82_6 e
set_option maxRecDepth 4096 in
example : tests check_eadb481e1c82_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第二十二条（节选）　急救中心、急救站应当根据服务人口、呼叫业务量和应急处置等情况，合理配置相应数量的呼叫线路、调度席位和调度人员。
明确要求的主语或事项与履行记录
-/
def check_eadb481e1c82_22 : Rule :=
  ⟨"急救中心、急救站", .subject, "应当根据服务人口、呼叫业务量和应急处置等情况，合理配置相应数量的呼叫线路、调度席位和调度人员"⟩
theorem rule_eadb481e1c82_22 (e : Evidence) :
    review check_eadb481e1c82_22 e = .supports ↔ e.scope check_eadb481e1c82_22.lead = .yes ∧
      e.subject check_eadb481e1c82_22.lead = .yes ∧ frameMatches check_eadb481e1c82_22 e = .yes ∧ e.excepted = .no ∧
      found check_eadb481e1c82_22 e true = true ∧ found check_eadb481e1c82_22 e false = false :=
  support_iff check_eadb481e1c82_22 e
example : tests check_eadb481e1c82_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
