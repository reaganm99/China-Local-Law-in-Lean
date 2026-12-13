import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第四十六条（节选）　本条例下列用语的含义：（一）核心景区：指风景名胜区范围内自然景物、人文景物最集中的、最具观赏价值、最需要严格保护的区域，包括规划中确定的生态保护区、自然景观保护区和史迹保护区；（二）外围保护地带：指为了保护景源特征及其生态环境的完整性、历史文化与社会的延续性、地域单元的相对独立性，保护、利用、管理的必要性与可行性划定的外围保护区域。
按共同前提逐项核对前两项归属
-/
def check_c4b4f35d218b_46 : Rule :=
  ⟨"本条例下列用语的含义", .member, "核心景区：指风景名胜区范围内自然景物、人文景物最集中的、最具观赏价值、最需要严格保护的区域，包括规划中确定的生态保护区、自然景观保护区和史迹保护区", "外围保护地带：指为了保护景源特征及其生态环境的完整性、历史文化与社会的延续性、地域单元的相对独立性，保护、利用、管理的必要性与可行性划定的外围保护区域"⟩
theorem rule_c4b4f35d218b_46 (e : Evidence) (i : Position) :
    review check_c4b4f35d218b_46 e i = .listed ↔
    e.applies check_c4b4f35d218b_46 i (words check_c4b4f35d218b_46 i) = .yes ∧
    e.fact check_c4b4f35d218b_46 i (words check_c4b4f35d218b_46 i) = .yes :=
  positive_iff check_c4b4f35d218b_46 e i
example : tests check_c4b4f35d218b_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第四十五条（节选）　禁止任何单位或者个人对历史建筑进行下列活动：（一）在历史建筑上刻划、涂污；（二）在历史建筑内堆放易燃、易爆和腐蚀性的物品；
按共同前提逐项核对前两项归属
-/
def check_d3e0ed22b841_45 : Rule :=
  ⟨"禁止任何单位或者个人对历史建筑进行下列活动", .member, "在历史建筑上刻划、涂污", "在历史建筑内堆放易燃、易爆和腐蚀性的物品"⟩
theorem rule_d3e0ed22b841_45 (e : Evidence) (i : Position) :
    review check_d3e0ed22b841_45 e i = .listed ↔
    e.applies check_d3e0ed22b841_45 i (words check_d3e0ed22b841_45 i) = .yes ∧
    e.fact check_d3e0ed22b841_45 i (words check_d3e0ed22b841_45 i) = .yes :=
  positive_iff check_d3e0ed22b841_45 e i
example : tests check_d3e0ed22b841_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第二十八条（节选）　一九九六年一月一日以后参加工作的职工和参加基本养老保险的城镇个体劳动者，其基本养老金由基础养老金和个人账户养老金两部分组成：（一）基础养老金月标准为所在市（地区）上年度职工月平均工资的百分之二十；（二）个人账户养老金月标准为个人账户储存额除以一百二十。
按共同前提逐项核对前两项归属
-/
def check_2445d4f8a228_28 : Rule :=
  ⟨"一九九六年一月一日以后参加工作的职工和参加基本养老保险的城镇个体劳动者，其基本养老金由基础养老金和个人账户养老金两部分组成", .member, "基础养老金月标准为所在市（地区）上年度职工月平均工资的百分之二十", "个人账户养老金月标准为个人账户储存额除以一百二十"⟩
theorem rule_2445d4f8a228_28 (e : Evidence) (i : Position) :
    review check_2445d4f8a228_28 e i = .listed ↔
    e.applies check_2445d4f8a228_28 i (words check_2445d4f8a228_28 i) = .yes ∧
    e.fact check_2445d4f8a228_28 i (words check_2445d4f8a228_28 i) = .yes :=
  positive_iff check_2445d4f8a228_28 e i
example : tests check_2445d4f8a228_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第二十七条（节选）　有下列情形之一的人员，其已经取得的相关驾驶证照应当依法注销：（一）被查获有吸毒后驾驶机动车、船舶、轨道交通工具和航空器等的；（二）依法被责令社区戒毒、社区康复或者决定强制隔离戒毒的；
按共同前提逐项核对前两项归属
-/
def check_22c99d627fbe_27 : Rule :=
  ⟨"有下列情形之一的人员，其已经取得的相关驾驶证照应当依法注销", .member, "被查获有吸毒后驾驶机动车、船舶、轨道交通工具和航空器等的", "依法被责令社区戒毒、社区康复或者决定强制隔离戒毒的"⟩
theorem rule_22c99d627fbe_27 (e : Evidence) (i : Position) :
    review check_22c99d627fbe_27 e i = .listed ↔
    e.applies check_22c99d627fbe_27 i (words check_22c99d627fbe_27 i) = .yes ∧
    e.fact check_22c99d627fbe_27 i (words check_22c99d627fbe_27 i) = .yes :=
  positive_iff check_22c99d627fbe_27 e i
example : tests check_22c99d627fbe_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第三十三条（节选）　社会工作服务机构可以为有严重不良行为的未成年人、未成年犯罪嫌疑人、未成年被告人、未成年犯、未成年被害人依法提供下列司法社会服务：（一）附条件不起诉考察帮教、社会调查、合适成年人到场、心理辅导、法庭教育、社会观护、行为矫治、被害人救助等；（二）拘留所、看守所、未成年犯管教所、戒毒所等场所的矫治教育；
按共同前提逐项核对前两项归属
-/
def check_77f92a76a749_33 : Rule :=
  ⟨"社会工作服务机构可以为有严重不良行为的未成年人、未成年犯罪嫌疑人、未成年被告人、未成年犯、未成年被害人依法提供下列司法社会服务", .member, "附条件不起诉考察帮教、社会调查、合适成年人到场、心理辅导、法庭教育、社会观护、行为矫治、被害人救助等", "拘留所、看守所、未成年犯管教所、戒毒所等场所的矫治教育"⟩
theorem rule_77f92a76a749_33 (e : Evidence) (i : Position) :
    review check_77f92a76a749_33 e i = .listed ↔
    e.applies check_77f92a76a749_33 i (words check_77f92a76a749_33 i) = .yes ∧
    e.fact check_77f92a76a749_33 i (words check_77f92a76a749_33 i) = .yes :=
  positive_iff check_77f92a76a749_33 e i
example : tests check_77f92a76a749_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第四十五条（节选）　景区开放应当具备下列条件，不符合开放条件的，不得接待旅游者：（一）有必要的旅游配套服务和辅助设施；（二）有必要的安全设施及制度，经过安全风险评估，满足安全条件；
按共同前提逐项核对前两项归属
-/
def check_115f71d614de_45 : Rule :=
  ⟨"景区开放应当具备下列条件，不符合开放条件的，不得接待旅游者", .member, "有必要的旅游配套服务和辅助设施", "有必要的安全设施及制度，经过安全风险评估，满足安全条件"⟩
theorem rule_115f71d614de_45 (e : Evidence) (i : Position) :
    review check_115f71d614de_45 e i = .listed ↔
    e.applies check_115f71d614de_45 i (words check_115f71d614de_45 i) = .yes ∧
    e.fact check_115f71d614de_45 i (words check_115f71d614de_45 i) = .yes :=
  positive_iff check_115f71d614de_45 e i
example : tests check_115f71d614de_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第十四条（节选）　县级以上消防救援部门履行下列消防工作职责：（一）承担火灾扑救、重大灾害事故和其他以抢救遇险人员生命为主的应急救援工作；（二）负责综合性消防救援预案编制、战术研究、执勤备勤、训练演练、应急通信保障等工作；
按共同前提逐项核对前两项归属
-/
def check_a983eb2c3aed_14 : Rule :=
  ⟨"县级以上消防救援部门履行下列消防工作职责", .member, "承担火灾扑救、重大灾害事故和其他以抢救遇险人员生命为主的应急救援工作", "负责综合性消防救援预案编制、战术研究、执勤备勤、训练演练、应急通信保障等工作"⟩
theorem rule_a983eb2c3aed_14 (e : Evidence) (i : Position) :
    review check_a983eb2c3aed_14 e i = .listed ↔
    e.applies check_a983eb2c3aed_14 i (words check_a983eb2c3aed_14 i) = .yes ∧
    e.fact check_a983eb2c3aed_14 i (words check_a983eb2c3aed_14 i) = .yes :=
  positive_iff check_a983eb2c3aed_14 e i
example : tests check_a983eb2c3aed_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第二十五条（节选）　属于下列情形之一的，县级以上人民政府应当根据当地实际情况依法建立湿地类型的自然保护区：（一）具有生态系统典型性和代表性的湿地；（二）湿地水鸟的繁殖地、越冬地或者重要的迁徙停歇地；
按共同前提逐项核对前两项归属
-/
def check_ec8e9484c4d5_25 : Rule :=
  ⟨"属于下列情形之一的，县级以上人民政府应当根据当地实际情况依法建立湿地类型的自然保护区", .member, "具有生态系统典型性和代表性的湿地", "湿地水鸟的繁殖地、越冬地或者重要的迁徙停歇地"⟩
theorem rule_ec8e9484c4d5_25 (e : Evidence) (i : Position) :
    review check_ec8e9484c4d5_25 e i = .listed ↔
    e.applies check_ec8e9484c4d5_25 i (words check_ec8e9484c4d5_25 i) = .yes ∧
    e.fact check_ec8e9484c4d5_25 i (words check_ec8e9484c4d5_25 i) = .yes :=
  positive_iff check_ec8e9484c4d5_25 e i
example : tests check_ec8e9484c4d5_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第二十二条（节选）　申请开采下列矿产资源，由省人民政府自然资源行政主管部门审批登记，并颁发采矿许可证：（一）国务院自然资源行政主管部门审批登记范围以外的矿产资源储量规模为中型以上的矿产资源。（二）国务院自然资源行政主管部门授权审批登记的以下矿产资源：1.油页岩、地热、锰、铬、钴、铁、硫、石棉、矿泉水；2.矿山生产建设规模为中型以下的煤、金、银、铂、铜、铅、锌、铝、镍、钨、锡、锑、钼、稀土、磷、钾、锶、金刚石、铌、钽；3.授权审批登记的其他矿产资源。
按共同前提逐项核对前两项归属
-/
def check_eca64a133a9b_22 : Rule :=
  ⟨"申请开采下列矿产资源，由省人民政府自然资源行政主管部门审批登记，并颁发采矿许可证", .member, "国务院自然资源行政主管部门审批登记范围以外的矿产资源储量规模为中型以上的矿产资源", "国务院自然资源行政主管部门授权审批登记的以下矿产资源：1.油页岩、地热、锰、铬、钴、铁、硫、石棉、矿泉水；2.矿山生产建设规模为中型以下的煤、金、银、铂、铜、铅、锌、铝、镍、钨、锡、锑、钼、稀土、磷、钾、锶、金刚石、铌、钽；3.授权审批登记的其他矿产资源"⟩
theorem rule_eca64a133a9b_22 (e : Evidence) (i : Position) :
    review check_eca64a133a9b_22 e i = .listed ↔
    e.applies check_eca64a133a9b_22 i (words check_eca64a133a9b_22 i) = .yes ∧
    e.fact check_eca64a133a9b_22 i (words check_eca64a133a9b_22 i) = .yes :=
  positive_iff check_eca64a133a9b_22 e i
example : tests check_eca64a133a9b_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第四十一条（节选）　信用主体认为信用信息的披露、使用等存在下列情形的，可以向信息工作机构或者其他信用信息采集单位提出异议：（一）信用信息存在错误或者遗漏的；（二）侵犯其商业秘密、个人隐私的；
按共同前提逐项核对前两项归属
-/
def check_4f2315f8572f_41 : Rule :=
  ⟨"信用主体认为信用信息的披露、使用等存在下列情形的，可以向信息工作机构或者其他信用信息采集单位提出异议", .member, "信用信息存在错误或者遗漏的", "侵犯其商业秘密、个人隐私的"⟩
theorem rule_4f2315f8572f_41 (e : Evidence) (i : Position) :
    review check_4f2315f8572f_41 e i = .listed ↔
    e.applies check_4f2315f8572f_41 i (words check_4f2315f8572f_41 i) = .yes ∧
    e.fact check_4f2315f8572f_41 i (words check_4f2315f8572f_41 i) = .yes :=
  positive_iff check_4f2315f8572f_41 e i
example : tests check_4f2315f8572f_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第五十八条（节选）　地震灾害发生后，县级以上人民政府抗震救灾指挥机构应当组织有关部门和单位迅速调查受灾情况，提出地震应急救援力量的配置方案，除采取国家规定紧急措施外，还应当根据需要采取以下紧急措施：（一）组织有关企业生产应急救援物资，组织、协调社会力量提供援助；（二）为运送抗震救灾物资、设备、救援人员和灾区伤病员的车辆提供免费通行等服务；
按共同前提逐项核对前两项归属
-/
def check_0e4ea36d8450_58 : Rule :=
  ⟨"地震灾害发生后，县级以上人民政府抗震救灾指挥机构应当组织有关部门和单位迅速调查受灾情况，提出地震应急救援力量的配置方案，除采取国家规定紧急措施外，还应当根据需要采取以下紧急措施", .member, "组织有关企业生产应急救援物资，组织、协调社会力量提供援助", "为运送抗震救灾物资、设备、救援人员和灾区伤病员的车辆提供免费通行等服务"⟩
theorem rule_0e4ea36d8450_58 (e : Evidence) (i : Position) :
    review check_0e4ea36d8450_58 e i = .listed ↔
    e.applies check_0e4ea36d8450_58 i (words check_0e4ea36d8450_58 i) = .yes ∧
    e.fact check_0e4ea36d8450_58 i (words check_0e4ea36d8450_58 i) = .yes :=
  positive_iff check_0e4ea36d8450_58 e i
example : tests check_0e4ea36d8450_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
