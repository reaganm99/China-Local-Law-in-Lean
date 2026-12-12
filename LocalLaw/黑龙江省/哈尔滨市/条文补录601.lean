import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第二十二条（节选）　在东北抗联不可移动革命文物保护范围内进行有损革命文物纪念环境和氛围的活动的，文物保护责任人应当及时劝阻；
分句条件义务
-/
def check_99afa30fb275_22 : Branch := ⟨.d, "在东北抗联不可移动革命文物保护范围内进行有损革命文物纪念环境和氛围的活动的", "文物保护责任人", "及时劝阻", ""⟩
theorem rule_99afa30fb275_22 (e) :
    evaluate check_99afa30fb275_22 e = .opposed ↔ Violated check_99afa30fb275_22 e :=
  conflict_iff _ _
example : tests check_99afa30fb275_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第十九条（节选）　企事业单位依法举办的中小学校移交区县（市）人民政府的，应当同步移交学校用地和校舍，并及时提出不动产变更登记申请。
条件下的两项义务
-/
def check_88fd3e1c00e3_19 : Branch := ⟨.dd, "企事业单位依法举办的中小学校移交区县（市）人民政府的", "", "同步移交学校用地和校舍", "及时提出不动产变更登记申请"⟩
theorem rule_88fd3e1c00e3_19 (e) :
    evaluate check_88fd3e1c00e3_19 e = .opposed ↔ Violated check_88fd3e1c00e3_19 e :=
  conflict_iff _ _
example : tests check_88fd3e1c00e3_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第十八条（节选）　人工影响天气作业期前，市气象主管机构应当组织对高射炮、火箭发射装置进行检修；
分句条件义务
-/
def check_b2d3751c88c0_18 : Branch := ⟨.d, "人工影响天气作业期前", "市气象主管机构", "组织对高射炮、火箭发射装置进行检修", ""⟩
theorem rule_b2d3751c88c0_18 (e) :
    evaluate check_b2d3751c88c0_18 e = .opposed ↔ Violated check_b2d3751c88c0_18 e :=
  conflict_iff _ _
example : tests check_b2d3751c88c0_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第十九条（节选）　每年人工影响天气作业结束后，作业单位应当对高射炮、火箭发射装置进行全面检修，并按照要求油封入库。
条件下的两项义务
-/
def check_b2d3751c88c0_19 : Branch := ⟨.dd, "每年人工影响天气作业结束后", "作业单位", "对高射炮、火箭发射装置进行全面检修", "按照要求油封入库"⟩
theorem rule_b2d3751c88c0_19 (e) :
    evaluate check_b2d3751c88c0_19 e = .opposed ↔ Violated check_b2d3751c88c0_19 e :=
  conflict_iff _ _
example : tests check_b2d3751c88c0_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第四十三条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
分句条件义务
-/
def check_bfd4409ecff7_43 : Branch := ⟨.d, "对有关专门委员会的重要审议意见没有采纳的", "", "向有关专门委员会反馈", ""⟩
theorem rule_bfd4409ecff7_43 (e) :
    evaluate check_bfd4409ecff7_43 e = .opposed ↔ Violated check_bfd4409ecff7_43 e :=
  conflict_iff _ _
example : tests check_bfd4409ecff7_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第三十八条（节选）　犬只伤害他人的，犬只饲养人或者管理人应当立即将受害人送到医疗卫生机构进行诊治，并先行垫付医疗费用。
条件下的两项义务
-/
def check_fe3a14d16910_38 : Branch := ⟨.dd, "犬只伤害他人的", "犬只饲养人或者管理人", "立即将受害人送到医疗卫生机构进行诊治", "先行垫付医疗费用"⟩
theorem rule_fe3a14d16910_38 (e) :
    evaluate check_fe3a14d16910_38 e = .opposed ↔ Violated check_fe3a14d16910_38 e :=
  conflict_iff _ _
example : tests check_fe3a14d16910_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第四十条（节选）　携带外地犬只进入哈尔滨市城市建成区、县(市)人民政府所在地镇的，应当携带养犬登记证书；
分句条件义务
-/
def check_fe3a14d16910_40 : Branch := ⟨.d, "携带外地犬只进入哈尔滨市城市建成区、县(市)人民政府所在地镇的", "", "携带养犬登记证书", ""⟩
theorem rule_fe3a14d16910_40 (e) :
    evaluate check_fe3a14d16910_40 e = .opposed ↔ Violated check_fe3a14d16910_40 e :=
  conflict_iff _ _
example : tests check_fe3a14d16910_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第十八条（节选）　存在安全隐患的，应当及时加固或者拆除。
分句条件义务
-/
def check_88a5f9195744_18 : Branch := ⟨.d, "存在安全隐患的", "", "及时加固或者拆除", ""⟩
theorem rule_88a5f9195744_18 (e) :
    evaluate check_88a5f9195744_18 e = .opposed ↔ Violated check_88a5f9195744_18 e :=
  conflict_iff _ _
example : tests check_88a5f9195744_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第十三条（节选）　校园冰场等冰雪运动场地在寒假期间，应当有序向本校学生开放，并探索向社会开放办法。
条件下的两项义务
-/
def check_f34730251f66_13 : Branch := ⟨.dd, "校园冰场等冰雪运动场地在寒假期间", "", "有序向本校学生开放", "探索向社会开放办法"⟩
theorem rule_f34730251f66_13 (e) :
    evaluate check_f34730251f66_13 e = .opposed ↔ Violated check_f34730251f66_13 e :=
  conflict_iff _ _
example : tests check_f34730251f66_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第二十四条（节选）　涉嫌犯罪的，应当依法移送司法机关。
分句条件义务
-/
def check_0827004afcca_24 : Branch := ⟨.d, "涉嫌犯罪的", "", "依法移送司法机关", ""⟩
theorem rule_0827004afcca_24 (e) :
    evaluate check_0827004afcca_24 e = .opposed ↔ Violated check_0827004afcca_24 e :=
  conflict_iff _ _
example : tests check_0827004afcca_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第四十八条（节选）　可能影响历史建筑和不可移动文物中的建筑物、构筑物房屋安全的，应当提供房屋安全鉴定。
分句条件义务
-/
def check_826390397154_48 : Branch := ⟨.d, "可能影响历史建筑和不可移动文物中的建筑物、构筑物房屋安全的", "", "提供房屋安全鉴定", ""⟩
theorem rule_826390397154_48 (e) :
    evaluate check_826390397154_48 e = .opposed ↔ Violated check_826390397154_48 e :=
  conflict_iff _ _
example : tests check_826390397154_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第十四条（节选）　需要改变城市、镇总体规划的强制性内容的，应当按照程序先修改城市、镇总体规划。
分句条件义务
-/
def check_74a9f6ad62ef_14 : Branch := ⟨.d, "需要改变城市、镇总体规划的强制性内容的", "", "按照程序先修改城市、镇总体规划", ""⟩
theorem rule_74a9f6ad62ef_14 (e) :
    evaluate check_74a9f6ad62ef_14 e = .opposed ↔ Violated check_74a9f6ad62ef_14 e :=
  conflict_iff _ _
example : tests check_74a9f6ad62ef_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第四十九条（节选）　在建设工程竣工规划核实前，建设单位应当保持公示内容的完整，不得遮挡、污损。
条件下的义务与禁止
-/
def check_74a9f6ad62ef_49 : Branch := ⟨.db, "在建设工程竣工规划核实前", "建设单位", "保持公示内容的完整", "遮挡、污损"⟩
theorem rule_74a9f6ad62ef_49 (e) :
    evaluate check_74a9f6ad62ef_49 e = .opposed ↔ Violated check_74a9f6ad62ef_49 e :=
  conflict_iff _ _
example : tests check_74a9f6ad62ef_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第十八条（节选）　供水设施发生故障需要紧急抢修时，供水设施维护单位应当采取必要措施先行组织抢修，并按照规定补办相关手续。
条件下的两项义务
-/
def check_5631913bfe46_18 : Branch := ⟨.dd, "供水设施发生故障需要紧急抢修时", "供水设施维护单位", "采取必要措施先行组织抢修", "按照规定补办相关手续"⟩
theorem rule_5631913bfe46_18 (e) :
    evaluate check_5631913bfe46_18 e = .opposed ↔ Violated check_5631913bfe46_18 e :=
  conflict_iff _ _
example : tests check_5631913bfe46_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第二十条（节选）　因工程施工可能影响供水设施安全的，建设单位应当在施工前与城市公共供水企业等供水设施维护单位商定保护措施，签订保护协议。
分句条件义务
-/
def check_5631913bfe46_20 : Branch := ⟨.d, "因工程施工可能影响供水设施安全的", "建设单位", "在施工前与城市公共供水企业等供水设施维护单位商定保护措施，签订保护协议", ""⟩
theorem rule_5631913bfe46_20 (e) :
    evaluate check_5631913bfe46_20 e = .opposed ↔ Violated check_5631913bfe46_20 e :=
  conflict_iff _ _
example : tests check_5631913bfe46_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第四十一条（节选）　发生损坏的，应当及时通知维护单位进行修复；
分句条件义务
-/
def check_b5fb1aad4ce3_41 : Branch := ⟨.d, "发生损坏的", "", "及时通知维护单位进行修复", ""⟩
theorem rule_b5fb1aad4ce3_41 (e) :
    evaluate check_b5fb1aad4ce3_41 e = .opposed ↔ Violated check_b5fb1aad4ce3_41 e :=
  conflict_iff _ _
example : tests check_b5fb1aad4ce3_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第八条（节选）　需要拆除或者闲置的，应当事先向环保部门申报；
分句条件义务
-/
def check_bc0254bd9d34_8 : Branch := ⟨.d, "需要拆除或者闲置的", "", "事先向环保部门申报", ""⟩
theorem rule_bc0254bd9d34_8 (e) :
    evaluate check_bc0254bd9d34_8 e = .opposed ↔ Violated check_bc0254bd9d34_8 e :=
  conflict_iff _ _
example : tests check_bc0254bd9d34_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第二十七条（节选）　在高架路、轻轨道路、快速路两侧建设住宅楼等噪声敏感建设项目的，城乡规划部门应当按照国家规定留有相应间距；
分句条件义务
-/
def check_bc0254bd9d34_27 : Branch := ⟨.d, "在高架路、轻轨道路、快速路两侧建设住宅楼等噪声敏感建设项目的", "城乡规划部门", "按照国家规定留有相应间距", ""⟩
theorem rule_bc0254bd9d34_27 (e) :
    evaluate check_bc0254bd9d34_27 e = .opposed ↔ Violated check_bc0254bd9d34_27 e :=
  conflict_iff _ _
example : tests check_bc0254bd9d34_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第四十二条（节选）　环保等有关行政管理部门作出相应行政处罚决定之前，应当按照《中华人民共和国行政处罚法》和国家、省有关听证程序的规定，告知当事人有要求举行听证的权利；
分句条件义务
-/
def check_bc0254bd9d34_42 : Branch := ⟨.d, "环保等有关行政管理部门作出相应行政处罚决定之前", "", "按照《中华人民共和国行政处罚法》和国家、省有关听证程序的规定，告知当事人有要求举行听证的权利", ""⟩
theorem rule_bc0254bd9d34_42 (e) :
    evaluate check_bc0254bd9d34_42 e = .opposed ↔ Violated check_bc0254bd9d34_42 e :=
  conflict_iff _ _
example : tests check_bc0254bd9d34_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第八条（节选）　旧城区具备条件的，应当按照城市总体规划和城市排水与污水处理规划要求，有计划地实施雨水、污水分流改造。
分句条件义务
-/
def check_36aa82c3d685_8 : Branch := ⟨.d, "旧城区具备条件的", "", "按照城市总体规划和城市排水与污水处理规划要求，有计划地实施雨水、污水分流改造", ""⟩
theorem rule_36aa82c3d685_8 (e) :
    evaluate check_36aa82c3d685_8 e = .opposed ↔ Violated check_36aa82c3d685_8 e :=
  conflict_iff _ _
example : tests check_36aa82c3d685_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第十八条（节选）　公共排水设施发生管道破裂冒水、堵塞、塌陷等故障需要抢修的，城市公共排水设施维护运营单位应当在挖掘道路、移植树木前，及时告知公安机关交通管理、道路、园林绿化等部门。
分句条件义务
-/
def check_36aa82c3d685_18 : Branch := ⟨.d, "公共排水设施发生管道破裂冒水、堵塞、塌陷等故障需要抢修的", "城市公共排水设施维护运营单位", "在挖掘道路、移植树木前，及时告知公安机关交通管理、道路、园林绿化等部门", ""⟩
theorem rule_36aa82c3d685_18 (e) :
    evaluate check_36aa82c3d685_18 e = .opposed ↔ Violated check_36aa82c3d685_18 e :=
  conflict_iff _ _
example : tests check_36aa82c3d685_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第二十三条（节选）　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下称排水户）向城市排水设施直接或者间接排放污水的，应当依法向城市排水主管部门申请领取污水排入排水管网许可证，并按照要求排放污水。
条件下的两项义务
-/
def check_36aa82c3d685_23 : Branch := ⟨.dd, "从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下称排水户）向城市排水设施直接或者间接排放污水的", "", "依法向城市排水主管部门申请领取污水排入排水管网许可证", "按照要求排放污水"⟩
theorem rule_36aa82c3d685_23 (e) :
    evaluate check_36aa82c3d685_23 e = .opposed ↔ Violated check_36aa82c3d685_23 e :=
  conflict_iff _ _
example : tests check_36aa82c3d685_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第二十五条（节选）　环卫部门和其他有关行政管理部门及其工作人员应当依法履行环卫安全职责，不得玩忽职守、滥用职权、徇私舞弊。
义务与禁止
-/
def check_9f4c47e96ee3_25 : Branch := ⟨.db, "", "环卫部门和其他有关行政管理部门及其工作人员", "依法履行环卫安全职责", "玩忽职守、滥用职权、徇私舞弊"⟩
theorem rule_9f4c47e96ee3_25 (e) :
    evaluate check_9f4c47e96ee3_25 e = .opposed ↔ Violated check_9f4c47e96ee3_25 e :=
  conflict_iff _ _
example : tests check_9f4c47e96ee3_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第二十八条（节选）　其他单位组织建设的绿化工程竣工时，应当通知城市绿化主管部门参加验收。
分句条件义务
-/
def check_89070957948b_28 : Branch := ⟨.d, "其他单位组织建设的绿化工程竣工时", "", "通知城市绿化主管部门参加验收", ""⟩
theorem rule_89070957948b_28 (e) :
    evaluate check_89070957948b_28 e = .opposed ↔ Violated check_89070957948b_28 e :=
  conflict_iff _ _
example : tests check_89070957948b_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第十条（节选）　确需变更的，应当按照规定审批程序办理。
分句条件义务
-/
def check_8bb90a4ad258_10 : Branch := ⟨.d, "确需变更的", "", "按照规定审批程序办理", ""⟩
theorem rule_8bb90a4ad258_10 (e) :
    evaluate check_8bb90a4ad258_10 e = .opposed ↔ Violated check_8bb90a4ad258_10 e :=
  conflict_iff _ _
example : tests check_8bb90a4ad258_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第十三条（节选）　造成损害的，城市轨道交通经营单位应当依法补偿或者赔偿。
分句条件义务
-/
def check_8bb90a4ad258_13 : Branch := ⟨.d, "造成损害的", "城市轨道交通经营单位", "依法补偿或者赔偿", ""⟩
theorem rule_8bb90a4ad258_13 (e) :
    evaluate check_8bb90a4ad258_13 e = .opposed ↔ Violated check_8bb90a4ad258_13 e :=
  conflict_iff _ _
example : tests check_8bb90a4ad258_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第二十三条（节选）　评估结果认定影响轨道交通安全的，作业单位应当立即采取措施限期消除影响，并将评估结果报市住房和城乡建设、交通运输主管部门备案。
条件下的两项义务
-/
def check_8bb90a4ad258_23 : Branch := ⟨.dd, "评估结果认定影响轨道交通安全的", "作业单位", "立即采取措施限期消除影响", "将评估结果报市住房和城乡建设、交通运输主管部门备案"⟩
theorem rule_8bb90a4ad258_23 (e) :
    evaluate check_8bb90a4ad258_23 e = .opposed ↔ Violated check_8bb90a4ad258_23 e :=
  conflict_iff _ _
example : tests check_8bb90a4ad258_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第二十四条（节选）　逾期未消除妨害的，应当及时向住房和城乡建设或者交通运输等主管部门报告。
分句条件义务
-/
def check_8bb90a4ad258_24 : Branch := ⟨.d, "逾期未消除妨害的", "", "及时向住房和城乡建设或者交通运输等主管部门报告", ""⟩
theorem rule_8bb90a4ad258_24 (e) :
    evaluate check_8bb90a4ad258_24 e = .opposed ↔ Violated check_8bb90a4ad258_24 e :=
  conflict_iff _ _
example : tests check_8bb90a4ad258_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第四十五条（节选）　遇有恶劣气象条件、生产安全事故或者突发事件时，城市轨道交通经营单位应当立即启动应急预案；
分句条件义务
-/
def check_8bb90a4ad258_45 : Branch := ⟨.d, "遇有恶劣气象条件、生产安全事故或者突发事件时", "城市轨道交通经营单位", "立即启动应急预案", ""⟩
theorem rule_8bb90a4ad258_45 (e) :
    evaluate check_8bb90a4ad258_45 e = .opposed ↔ Violated check_8bb90a4ad258_45 e :=
  conflict_iff _ _
example : tests check_8bb90a4ad258_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第二十七条（节选）　检查井盖丢失的，应当在六个小时内补齐；
分句条件义务
-/
def check_764f5b15458f_27 : Branch := ⟨.d, "检查井盖丢失的", "", "在六个小时内补齐", ""⟩
theorem rule_764f5b15458f_27 (e) :
    evaluate check_764f5b15458f_27 e = .opposed ↔ Violated check_764f5b15458f_27 e :=
  conflict_iff _ _
example : tests check_764f5b15458f_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第五十七条（节选）　在桥梁扩建、改建、维修时，管线所属单位应当按照规定时限自行拆除；
分句条件义务
-/
def check_764f5b15458f_57 : Branch := ⟨.d, "在桥梁扩建、改建、维修时", "管线所属单位", "按照规定时限自行拆除", ""⟩
theorem rule_764f5b15458f_57 (e) :
    evaluate check_764f5b15458f_57 e = .opposed ↔ Violated check_764f5b15458f_57 e :=
  conflict_iff _ _
example : tests check_764f5b15458f_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第六十五条（节选）　对城管部门在书面抄告事项中载明已作出责令限期改正、自行清除、补办手续而当事人逾期拒不执行的，应当直接作出处罚。
分句条件义务
-/
def check_764f5b15458f_65 : Branch := ⟨.d, "对城管部门在书面抄告事项中载明已作出责令限期改正、自行清除、补办手续而当事人逾期拒不执行的", "", "直接作出处罚", ""⟩
theorem rule_764f5b15458f_65 (e) :
    evaluate check_764f5b15458f_65 e = .opposed ↔ Violated check_764f5b15458f_65 e :=
  conflict_iff _ _
example : tests check_764f5b15458f_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第十五条（节选）　工业企业新建、扩建、改建生产工作用房时，应当根据女职工的需要和国家有关工业企业设计卫生标准的规定，设计、配备保护女职工的设施。
分句条件义务
-/
def check_7cb2c352e524_15 : Branch := ⟨.d, "工业企业新建、扩建、改建生产工作用房时", "", "根据女职工的需要和国家有关工业企业设计卫生标准的规定，设计、配备保护女职工的设施", ""⟩
theorem rule_7cb2c352e524_15 (e) :
    evaluate check_7cb2c352e524_15 e = .opposed ↔ Violated check_7cb2c352e524_15 e :=
  conflict_iff _ _
example : tests check_7cb2c352e524_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第二十一条（节选）　两个以上资质类别相同但资质等级不同的承包单位实行联合共同承包的，应当按照资质等级低的单位的业务许可范围承揽工程；
分句条件义务
-/
def check_8b7cb6ae18ec_21 : Branch := ⟨.d, "两个以上资质类别相同但资质等级不同的承包单位实行联合共同承包的", "", "按照资质等级低的单位的业务许可范围承揽工程", ""⟩
theorem rule_8b7cb6ae18ec_21 (e) :
    evaluate check_8b7cb6ae18ec_21 e = .opposed ↔ Violated check_8b7cb6ae18ec_21 e :=
  conflict_iff _ _
example : tests check_8b7cb6ae18ec_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第二十二条（节选）　分包工程承包单位应当自行完成所承包的工程，不得将其承包的工程再行分包。
义务与禁止
-/
def check_8b7cb6ae18ec_22 : Branch := ⟨.db, "", "分包工程承包单位", "自行完成所承包的工程", "将其承包的工程再行分包"⟩
theorem rule_8b7cb6ae18ec_22 (e) :
    evaluate check_8b7cb6ae18ec_22 e = .opposed ↔ Violated check_8b7cb6ae18ec_22 e :=
  conflict_iff _ _
example : tests check_8b7cb6ae18ec_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第二十三条（节选）　经鉴定为危险房屋的，房屋安全鉴定机构应当将鉴定报告及时送达委托人，并报送房屋所在地区县（市）住房和城乡建设主管部门。
条件下的两项义务
-/
def check_5c720787244a_23 : Branch := ⟨.dd, "经鉴定为危险房屋的", "房屋安全鉴定机构", "将鉴定报告及时送达委托人", "报送房屋所在地区县（市）住房和城乡建设主管部门"⟩
theorem rule_5c720787244a_23 (e) :
    evaluate check_5c720787244a_23 e = .opposed ↔ Violated check_5c720787244a_23 e :=
  conflict_iff _ _
example : tests check_5c720787244a_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第二十九条（节选）　因治理危险房屋需要合理利用房屋共有部分、共用设施设备的，相关权利人或者使用人应当提供便利，不得拒绝或者阻挠。
条件下的义务与禁止
-/
def check_5c720787244a_29 : Branch := ⟨.db, "因治理危险房屋需要合理利用房屋共有部分、共用设施设备的", "相关权利人或者使用人", "提供便利", "拒绝或者阻挠"⟩
theorem rule_5c720787244a_29 (e) :
    evaluate check_5c720787244a_29 e = .opposed ↔ Violated check_5c720787244a_29 e :=
  conflict_iff _ _
example : tests check_5c720787244a_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第十七条（节选）　自然资源和规划管理部门在审查停车场设计方案时，应当征求市公安机关交通管理部门意见；
分句条件义务
-/
def check_5bb1250bb6e6_17 : Branch := ⟨.d, "自然资源和规划管理部门在审查停车场设计方案时", "", "征求市公安机关交通管理部门意见", ""⟩
theorem rule_5bb1250bb6e6_17 (e) :
    evaluate check_5bb1250bb6e6_17 e = .opposed ↔ Violated check_5bb1250bb6e6_17 e :=
  conflict_iff _ _
example : tests check_5bb1250bb6e6_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第十八条（节选）　停车场建设单位应当按照停车场设计图纸组织施工，不得擅自改动；
义务与禁止
-/
def check_5bb1250bb6e6_18 : Branch := ⟨.db, "", "停车场建设单位", "按照停车场设计图纸组织施工", "擅自改动"⟩
theorem rule_5bb1250bb6e6_18 (e) :
    evaluate check_5bb1250bb6e6_18 e = .opposed ↔ Violated check_5bb1250bb6e6_18 e :=
  conflict_iff _ _
example : tests check_5bb1250bb6e6_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第三十九条（节选）　任何单位和个人不得擅自设置或者撤除道路停车泊位，不得设置挡车器、铁链等障碍物妨碍道路停车泊位的使用。
两项禁止
-/
def check_5bb1250bb6e6_39 : Branch := ⟨.bb, "", "任何单位和个人", "擅自设置或者撤除道路停车泊位", "设置挡车器、铁链等障碍物妨碍道路停车泊位的使用"⟩
theorem rule_5bb1250bb6e6_39 (e) :
    evaluate check_5bb1250bb6e6_39 e = .opposed ↔ Violated check_5bb1250bb6e6_39 e :=
  conflict_iff _ _
example : tests check_5bb1250bb6e6_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第四十条（节选）　对不听劝阻的，应当报告市公安机关交通管理部门处理。
分句条件义务
-/
def check_5bb1250bb6e6_40 : Branch := ⟨.d, "对不听劝阻的", "", "报告市公安机关交通管理部门处理", ""⟩
theorem rule_5bb1250bb6e6_40 (e) :
    evaluate check_5bb1250bb6e6_40 e = .opposed ↔ Violated check_5bb1250bb6e6_40 e :=
  conflict_iff _ _
example : tests check_5bb1250bb6e6_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第二十二条（节选）　不听劝阻的，应当向有关部门报告。
分句条件义务
-/
def check_56d712278cb2_22 : Branch := ⟨.d, "不听劝阻的", "", "向有关部门报告", ""⟩
theorem rule_56d712278cb2_22 (e) :
    evaluate check_56d712278cb2_22 e = .opposed ↔ Violated check_56d712278cb2_22 e :=
  conflict_iff _ _
example : tests check_56d712278cb2_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第二十三条（节选）　上游跨界断面水质未达到国家规定水质标准的，双城区、五常市人民政府应当立即采取措施处置，并报告市人民政府、通报下游的区人民政府。
条件下的两项义务
-/
def check_56d712278cb2_23 : Branch := ⟨.dd, "上游跨界断面水质未达到国家规定水质标准的", "双城区、五常市人民政府", "立即采取措施处置", "报告市人民政府、通报下游的区人民政府"⟩
theorem rule_56d712278cb2_23 (e) :
    evaluate check_56d712278cb2_23 e = .opposed ↔ Violated check_56d712278cb2_23 e :=
  conflict_iff _ _
example : tests check_56d712278cb2_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市查处假冒巡游出租汽车若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168273e5ef20132
原文节选
第七条（节选）　巡游出租汽车经营者在办理车辆更新手续时，应当向交通运输行政主管部门提交原车辆处理情况及流向证明材料；
分句条件义务
-/
def check_274815285f86_7 : Branch := ⟨.d, "巡游出租汽车经营者在办理车辆更新手续时", "", "向交通运输行政主管部门提交原车辆处理情况及流向证明材料", ""⟩
theorem rule_274815285f86_7 (e) :
    evaluate check_274815285f86_7 e = .opposed ↔ Violated check_274815285f86_7 e :=
  conflict_iff _ _
example : tests check_274815285f86_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第十条（节选）　确需变更的，应当按照规定办理校车使用许可变更手续。
分句条件义务
-/
def check_ed2472ebe6fb_10 : Branch := ⟨.d, "确需变更的", "", "按照规定办理校车使用许可变更手续", ""⟩
theorem rule_ed2472ebe6fb_10 (e) :
    evaluate check_ed2472ebe6fb_10 e = .opposed ↔ Violated check_ed2472ebe6fb_10 e :=
  conflict_iff _ _
example : tests check_ed2472ebe6fb_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第三十七条（节选）　公安机关应当规范涉及民营企业及其经营者、管理者案件的法律处置程序，不得使用刑事措施处理未涉嫌犯罪的经济纠纷。
义务与禁止
-/
def check_afde33c0db01_37 : Branch := ⟨.db, "", "公安机关", "规范涉及民营企业及其经营者、管理者案件的法律处置程序", "使用刑事措施处理未涉嫌犯罪的经济纠纷"⟩
theorem rule_afde33c0db01_37 (e) :
    evaluate check_afde33c0db01_37 e = .opposed ↔ Violated check_afde33c0db01_37 e :=
  conflict_iff _ _
example : tests check_afde33c0db01_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第十条（节选）　水行政主管部门整治河道时涉及航道的，应当兼顾航运需要，并事先征求海事管理部门和航务管理部门的意见。
条件下的两项义务
-/
def check_1011717703fe_10 : Branch := ⟨.dd, "水行政主管部门整治河道时涉及航道的", "", "兼顾航运需要", "事先征求海事管理部门和航务管理部门的意见"⟩
theorem rule_1011717703fe_10 (e) :
    evaluate check_1011717703fe_10 e = .opposed ↔ Violated check_1011717703fe_10 e :=
  conflict_iff _ _
example : tests check_1011717703fe_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第十六条（节选）　建设单位到水行政主管部门办理审查手续时，应当按照《中华人民共和国防洪法》等法律法规的规定，提交相关材料。
分句条件义务
-/
def check_1011717703fe_16 : Branch := ⟨.d, "建设单位到水行政主管部门办理审查手续时", "", "按照《中华人民共和国防洪法》等法律法规的规定，提交相关材料", ""⟩
theorem rule_1011717703fe_16 (e) :
    evaluate check_1011717703fe_16 e = .opposed ↔ Violated check_1011717703fe_16 e :=
  conflict_iff _ _
example : tests check_1011717703fe_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第十条（节选）　接到投诉举报后，应当及时调查处理，并将处理情况反馈投诉举报人。
条件下的两项义务
-/
def check_c24cfc0948b1_10 : Branch := ⟨.dd, "接到投诉举报后", "", "及时调查处理", "将处理情况反馈投诉举报人"⟩
theorem rule_c24cfc0948b1_10 (e) :
    evaluate check_c24cfc0948b1_10 e = .opposed ↔ Violated check_c24cfc0948b1_10 e :=
  conflict_iff _ _
example : tests check_c24cfc0948b1_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第十二条（节选）　未经监督检验或者监督检验不合格的，不得交付使用。
分句条件禁止
-/
def check_7772e4cc1411_12 : Branch := ⟨.b, "未经监督检验或者监督检验不合格的", "", "交付使用", ""⟩
theorem rule_7772e4cc1411_12 (e) :
    evaluate check_7772e4cc1411_12 e = .opposed ↔ Violated check_7772e4cc1411_12 e :=
  conflict_iff _ _
example : tests check_7772e4cc1411_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第三十九条（节选）　电梯检验机构及其检验人员在检验中发现电梯存在事故隐患的，应当及时书面告知电梯使用管理单位；
分句条件义务
-/
def check_7772e4cc1411_39 : Branch := ⟨.d, "电梯检验机构及其检验人员在检验中发现电梯存在事故隐患的", "", "及时书面告知电梯使用管理单位", ""⟩
theorem rule_7772e4cc1411_39 (e) :
    evaluate check_7772e4cc1411_39 e = .opposed ↔ Violated check_7772e4cc1411_39 e :=
  conflict_iff _ _
example : tests check_7772e4cc1411_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第二十七条（节选）　需要延长或者补充发言的，应当经听证主持人同意。
分句条件义务
-/
def check_38db80434386_27 : Branch := ⟨.d, "需要延长或者补充发言的", "", "经听证主持人同意", ""⟩
theorem rule_38db80434386_27 (e) :
    evaluate check_38db80434386_27 e = .opposed ↔ Violated check_38db80434386_27 e :=
  conflict_iff _ _
example : tests check_38db80434386_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第三十八条（节选）　听证会结束后，听证会组织机构应当依据听证记录，公正、客观地制作听证报告。
分句条件义务
-/
def check_38db80434386_38 : Branch := ⟨.d, "听证会结束后", "听证会组织机构", "依据听证记录，公正、客观地制作听证报告", ""⟩
theorem rule_38db80434386_38 (e) :
    evaluate check_38db80434386_38 e = .opposed ↔ Violated check_38db80434386_38 e :=
  conflict_iff _ _
example : tests check_38db80434386_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第四十八条（节选）　对情节严重、拒不改正的，应当责令其退场。
分句条件义务
-/
def check_38db80434386_48 : Branch := ⟨.d, "对情节严重、拒不改正的", "", "责令其退场", ""⟩
theorem rule_38db80434386_48 (e) :
    evaluate check_38db80434386_48 e = .opposed ↔ Violated check_38db80434386_48 e :=
  conflict_iff _ _
example : tests check_38db80434386_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第十一条（节选）　物业服务企业在其管理区域内发现违法建设的，应当予以劝阻、制止；
分句条件义务
-/
def check_348b32b5451e_11 : Branch := ⟨.d, "物业服务企业在其管理区域内发现违法建设的", "", "予以劝阻、制止", ""⟩
theorem rule_348b32b5451e_11 (e) :
    evaluate check_348b32b5451e_11 e = .opposed ↔ Violated check_348b32b5451e_11 e :=
  conflict_iff _ _
example : tests check_348b32b5451e_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第十九条（节选）　需要送往医疗机构救治的，急救人员应当按照就近、就急、满足专业需要、兼顾患者及其家属意愿的原则，将患者送往医疗机构救治。
分句条件义务
-/
def check_f83d7fcb1036_19 : Branch := ⟨.d, "需要送往医疗机构救治的", "急救人员", "按照就近、就急、满足专业需要、兼顾患者及其家属意愿的原则，将患者送往医疗机构救治", ""⟩
theorem rule_f83d7fcb1036_19 (e) :
    evaluate check_f83d7fcb1036_19 e = .opposed ↔ Violated check_f83d7fcb1036_19 e :=
  conflict_iff _ _
example : tests check_f83d7fcb1036_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第二十一条（节选）　院前医疗急救机构应当按照医疗保障部门核定的项目和标准收取院前医疗急救费用，不得因费用问题拒绝或者拖延院前医疗急救服务。
义务与禁止
-/
def check_f83d7fcb1036_21 : Branch := ⟨.db, "", "院前医疗急救机构", "按照医疗保障部门核定的项目和标准收取院前医疗急救费用", "因费用问题拒绝或者拖延院前医疗急救服务"⟩
theorem rule_f83d7fcb1036_21 (e) :
    evaluate check_f83d7fcb1036_21 e = .opposed ↔ Violated check_f83d7fcb1036_21 e :=
  conflict_iff _ _
example : tests check_f83d7fcb1036_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
