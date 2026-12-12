import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第三十一条（节选）　在示范区鼓励高等学校、研究开发机构、新型研发机构等单位按照国家和本市有关规定，通过科技成果入（折）股、股（期）权奖励、科技成果收益分成等方式，落实对作出重要贡献的科研人员和管理人员的激励机制和奖励措施。
两类引用要求核对
-/
def check_3a3560ea55e1_31 : Rule :=
  ⟨"在示范区鼓励高等学校、研究开发机构、新型研发机构等单位", "按照国家和本市有关规定", .national, (some .municipal), "通过科技成果入（折）股、股（期）权奖励、科技成果收益分成等方式，落实对作出重要贡献的科研人员和管理人员的激励机制和奖励措施"⟩
theorem rule_3a3560ea55e1_31 (e : Evidence) :
    review check_3a3560ea55e1_31 e = .conforms ↔ aligned check_3a3560ea55e1_31 e :=
  aligned_iff check_3a3560ea55e1_31 e
example : tests check_3a3560ea55e1_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第七十九条（节选）　在国家规定的不动产统一登记过渡期内，农村土地承包经营权登记工作由市农业行政管理部门按照国家和本市有关规定负责组织实施。
两类引用要求核对
-/
def check_33d26e8efb13_79 : Rule :=
  ⟨"在国家规定的不动产统一登记过渡期内，农村土地承包经营权登记工作由市农业行政管理部门", "按照国家和本市有关规定", .national, (some .municipal), "负责组织实施"⟩
theorem rule_33d26e8efb13_79 (e : Evidence) :
    review check_33d26e8efb13_79 e = .conforms ↔ aligned check_33d26e8efb13_79 e :=
  aligned_iff check_33d26e8efb13_79 e
example : tests check_33d26e8efb13_79 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第八条（节选）　市人民政府设立天津市专利奖，按照国家和本市有关规定，鼓励和表彰专利权人和发明人、设计人对技术、设计创新及经济社会发展作出的突出贡献。
两类引用要求核对
-/
def check_2e1a026705c4_8 : Rule :=
  ⟨"市人民政府设立天津市专利奖，", "按照国家和本市有关规定", .national, (some .municipal), "鼓励和表彰专利权人和发明人、设计人对技术、设计创新及经济社会发展作出的突出贡献"⟩
theorem rule_2e1a026705c4_8 (e : Evidence) :
    review check_2e1a026705c4_8 e = .conforms ↔ aligned check_2e1a026705c4_8 e :=
  aligned_iff check_2e1a026705c4_8 e
example : tests check_2e1a026705c4_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第十二条（节选）　市知识产权部门应当按照国家有关规定，会同科技、财政等有关部门建立财政资助科研项目形成专利的声明制度，对利用财政资金形成的专利推广应用情况进行跟踪监测，促进成果转化。
单类引用要求核对
-/
def check_2e1a026705c4_12 : Rule :=
  ⟨"市知识产权部门应当", "按照国家有关规定", .national, none, "会同科技、财政等有关部门建立财政资助科研项目形成专利的声明制度，对利用财政资金形成的专利推广应用情况进行跟踪监测，促进成果转化"⟩
theorem rule_2e1a026705c4_12 (e : Evidence) :
    review check_2e1a026705c4_12 e = .conforms ↔ aligned check_2e1a026705c4_12 e :=
  aligned_iff check_2e1a026705c4_12 e
example : tests check_2e1a026705c4_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文节选
第十五条（节选）　向销售者抽取检验样品，按照国家有关规定办理。
单类引用要求核对
-/
def check_c412e2e5f2d1_15 : Rule :=
  ⟨"向销售者抽取检验样品，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_c412e2e5f2d1_15 (e : Evidence) :
    review check_c412e2e5f2d1_15 e = .conforms ↔ aligned check_c412e2e5f2d1_15 e :=
  aligned_iff check_c412e2e5f2d1_15 e
example : tests check_c412e2e5f2d1_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第十九条（节选）　妇女怀孕、生育和哺乳期间，按照国家和本市有关规定享受特殊劳动保护，并可以获得帮助和补偿。
两类引用要求核对
-/
def check_a0fc0b3c2f55_19 : Rule :=
  ⟨"妇女怀孕、生育和哺乳期间，", "按照国家和本市有关规定", .national, (some .municipal), "享受特殊劳动保护，并可以获得帮助和补偿"⟩
theorem rule_a0fc0b3c2f55_19 (e : Evidence) :
    review check_a0fc0b3c2f55_19 e = .conforms ↔ aligned check_a0fc0b3c2f55_19 e :=
  aligned_iff check_a0fc0b3c2f55_19 e
example : tests check_a0fc0b3c2f55_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第三十四条（节选）　公民接受计划生育手术后，国家工作人员和企业事业组织职工按照国家和本市有关规定享受假期；
两类引用要求核对
-/
def check_a0fc0b3c2f55_34 : Rule :=
  ⟨"公民接受计划生育手术后，国家工作人员和企业事业组织职工", "按照国家和本市有关规定", .national, (some .municipal), "享受假期"⟩
theorem rule_a0fc0b3c2f55_34 (e : Evidence) :
    review check_a0fc0b3c2f55_34 e = .conforms ↔ aligned check_a0fc0b3c2f55_34 e :=
  aligned_iff check_a0fc0b3c2f55_34 e
example : tests check_a0fc0b3c2f55_34 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第十条（节选）　人工影响天气作业基础设施建设用地属于公益性事业用地，可以依照国家和本市有关规定予以划拨。
两类引用要求核对
-/
def check_f6cb13ad1e55_10 : Rule :=
  ⟨"人工影响天气作业基础设施建设用地属于公益性事业用地，可以", "依照国家和本市有关规定", .national, (some .municipal), "予以划拨"⟩
theorem rule_f6cb13ad1e55_10 (e : Evidence) :
    review check_f6cb13ad1e55_10 e = .conforms ↔ aligned check_f6cb13ad1e55_10 e :=
  aligned_iff check_f6cb13ad1e55_10 e
example : tests check_f6cb13ad1e55_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第四十三条（节选）　市人民代表大会选举、补选和罢免由本市选举的全国人民代表大会代表，以及接受其辞职，按照有关法律规定执行。
单类引用要求核对
-/
def check_afc2181346ad_43 : Rule :=
  ⟨"市人民代表大会选举、补选和罢免由本市选举的全国人民代表大会代表，以及接受其辞职，", "按照有关法律规定", .laws, none, "执行"⟩
theorem rule_afc2181346ad_43 (e : Evidence) :
    review check_afc2181346ad_43 e = .conforms ↔ aligned check_afc2181346ad_43 e :=
  aligned_iff check_afc2181346ad_43 e
example : tests check_afc2181346ad_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第十七条（节选）　职工工资的构成，按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_545467a8a381_17 : Rule :=
  ⟨"职工工资的构成，", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_545467a8a381_17 (e : Evidence) :
    review check_545467a8a381_17 e = .conforms ↔ aligned check_545467a8a381_17 e :=
  aligned_iff check_545467a8a381_17 e
example : tests check_545467a8a381_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第十二条（节选）　对小型微型企业，按照国家和本市的有关规定给予财税、融资、担保、劳动保障、技术服务等方面的优惠。
两类引用要求核对
-/
def check_fd08311c2ccb_12 : Rule :=
  ⟨"对小型微型企业，", "按照国家和本市的有关规定", .national, (some .municipal), "给予财税、融资、担保、劳动保障、技术服务等方面的优惠"⟩
theorem rule_fd08311c2ccb_12 (e : Evidence) :
    review check_fd08311c2ccb_12 e = .conforms ↔ aligned check_fd08311c2ccb_12 e :=
  aligned_iff check_fd08311c2ccb_12 e
example : tests check_fd08311c2ccb_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第二十三条（节选）　本市对举办农产品批发市场、农贸市场（菜市场）以及从事家政服务等商业活动的经营者，依照国家规定给予税费优惠。
单类引用要求核对
-/
def check_40171d116b14_23 : Rule :=
  ⟨"本市对举办农产品批发市场、农贸市场（菜市场）以及从事家政服务等商业活动的经营者，", "依照国家规定", .national, none, "给予税费优惠"⟩
theorem rule_40171d116b14_23 (e : Evidence) :
    review check_40171d116b14_23 e = .conforms ↔ aligned check_40171d116b14_23 e :=
  aligned_iff check_40171d116b14_23 e
example : tests check_40171d116b14_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第五十四条（节选）　非法采集、传播、销售涉及国家安全、公共安全、商业秘密、个人隐私等数据的，按照有关法律法规的规定处罚。
两类引用要求核对
-/
def check_2523c83fab3b_54 : Rule :=
  ⟨"非法采集、传播、销售涉及国家安全、公共安全、商业秘密、个人隐私等数据的，", "按照有关法律法规的规定", .laws, (some .regulations), "处罚"⟩
theorem rule_2523c83fab3b_54 (e : Evidence) :
    review check_2523c83fab3b_54 e = .conforms ↔ aligned check_2523c83fab3b_54 e :=
  aligned_iff check_2523c83fab3b_54 e
example : tests check_2523c83fab3b_54 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第二十四条（节选）　鼓励和支持相关企业事业单位按照国家有关规定探索智能网联汽车高精度地图等导航电子地图安全应用，鼓励依法开展地理信息数据实时更新、安全传输等技术应用。
单类引用要求核对
-/
def check_2deb94a4c7e5_24 : Rule :=
  ⟨"鼓励和支持相关企业事业单位", "按照国家有关规定", .national, none, "探索智能网联汽车高精度地图等导航电子地图安全应用，鼓励依法开展地理信息数据实时更新、安全传输等技术应用"⟩
theorem rule_2deb94a4c7e5_24 (e : Evidence) :
    review check_2deb94a4c7e5_24 e = .conforms ↔ aligned check_2deb94a4c7e5_24 e :=
  aligned_iff check_2deb94a4c7e5_24 e
example : tests check_2deb94a4c7e5_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第四十二条（节选）　功能型无人车的测试和上路通行规范按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_2deb94a4c7e5_42 : Rule :=
  ⟨"功能型无人车的测试和上路通行规范", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_2deb94a4c7e5_42 (e : Evidence) :
    review check_2deb94a4c7e5_42 e = .conforms ↔ aligned check_2deb94a4c7e5_42 e :=
  aligned_iff check_2deb94a4c7e5_42 e
example : tests check_2deb94a4c7e5_42 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第五条（节选）　单位和个人从事科技成果转化活动，依照国家和本市有关规定享受优惠政策。
两类引用要求核对
-/
def check_6fa23c517bf7_5 : Rule :=
  ⟨"单位和个人从事科技成果转化活动，", "依照国家和本市有关规定", .national, (some .municipal), "享受优惠政策"⟩
theorem rule_6fa23c517bf7_5 (e : Evidence) :
    review check_6fa23c517bf7_5 e = .conforms ↔ aligned check_6fa23c517bf7_5 e :=
  aligned_iff check_6fa23c517bf7_5 e
example : tests check_6fa23c517bf7_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第二十二条（节选）　利用财政资金设立的研究开发机构、高等院校转化科技成果所获得的收入全部留归本单位，由本单位按照国家和本市有关规定管理和使用。
两类引用要求核对
-/
def check_6fa23c517bf7_22 : Rule :=
  ⟨"利用财政资金设立的研究开发机构、高等院校转化科技成果所获得的收入全部留归本单位，由本单位", "按照国家和本市有关规定", .national, (some .municipal), "管理和使用"⟩
theorem rule_6fa23c517bf7_22 (e : Evidence) :
    review check_6fa23c517bf7_22 e = .conforms ↔ aligned check_6fa23c517bf7_22 e :=
  aligned_iff check_6fa23c517bf7_22 e
example : tests check_6fa23c517bf7_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第十条（节选）　本市对在发展全民健身事业中做出突出贡献的组织和个人，按照国家和本市有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_ccea61a72eec_10 : Rule :=
  ⟨"本市对在发展全民健身事业中做出突出贡献的组织和个人，", "按照国家和本市有关规定", .national, (some .municipal), "给予表彰、奖励"⟩
theorem rule_ccea61a72eec_10 (e : Evidence) :
    review check_ccea61a72eec_10 e = .conforms ↔ aligned check_ccea61a72eec_10 e :=
  aligned_iff check_ccea61a72eec_10 e
example : tests check_ccea61a72eec_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第十三条（节选）　公园建设项目的勘察、设计、施工、监理等，应当按照国家有关规定由具备相应资质的单位承担。
单类引用要求核对
-/
def check_f36e820925ef_13 : Rule :=
  ⟨"公园建设项目的勘察、设计、施工、监理等，应当", "按照国家有关规定", .national, none, "由具备相应资质的单位承担"⟩
theorem rule_f36e820925ef_13 (e : Evidence) :
    review check_f36e820925ef_13 e = .conforms ↔ aligned check_f36e820925ef_13 e :=
  aligned_iff check_f36e820925ef_13 e
example : tests check_f36e820925ef_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第四十三条（节选）　养老服务机构应当按照国家和本市有关规定为本机构养老服务人员缴纳社会保险费。
两类引用要求核对
-/
def check_c1f051990a50_43 : Rule :=
  ⟨"养老服务机构应当", "按照国家和本市有关规定", .national, (some .municipal), "为本机构养老服务人员缴纳社会保险费"⟩
theorem rule_c1f051990a50_43 (e : Evidence) :
    review check_c1f051990a50_43 e = .conforms ↔ aligned check_c1f051990a50_43 e :=
  aligned_iff check_c1f051990a50_43 e
example : tests check_c1f051990a50_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第三十四条（节选）　从事农业机械生产作业服务的收入，按照国家规定给予税收优惠。
单类引用要求核对
-/
def check_140d55b85f46_34 : Rule :=
  ⟨"从事农业机械生产作业服务的收入，", "按照国家规定", .national, none, "给予税收优惠"⟩
theorem rule_140d55b85f46_34 (e : Evidence) :
    review check_140d55b85f46_34 e = .conforms ↔ aligned check_140d55b85f46_34 e :=
  aligned_iff check_140d55b85f46_34 e
example : tests check_140d55b85f46_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第二十九条（节选）　农民专业合作社从事种植、养殖及农产品初加工、仓储、冷藏的用水用电，按照国家有关规定，执行农业用水、用电价格标准。
单类引用要求核对
-/
def check_d0155772349b_29 : Rule :=
  ⟨"农民专业合作社从事种植、养殖及农产品初加工、仓储、冷藏的用水用电，", "按照国家有关规定", .national, none, "执行农业用水、用电价格标准"⟩
theorem rule_d0155772349b_29 (e : Evidence) :
    review check_d0155772349b_29 e = .conforms ↔ aligned check_d0155772349b_29 e :=
  aligned_iff check_d0155772349b_29 e
example : tests check_d0155772349b_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第三十一条（节选）　农民专业合作社整车运输符合国家《鲜活农产品品种目录》鲜活农产品的车辆，按照国家和本市有关规定免收通行费。
两类引用要求核对
-/
def check_d0155772349b_31 : Rule :=
  ⟨"农民专业合作社整车运输符合国家《鲜活农产品品种目录》鲜活农产品的车辆，", "按照国家和本市有关规定", .national, (some .municipal), "免收通行费"⟩
theorem rule_d0155772349b_31 (e : Evidence) :
    review check_d0155772349b_31 e = .conforms ↔ aligned check_d0155772349b_31 e :=
  aligned_iff check_d0155772349b_31 e
example : tests check_d0155772349b_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第十四条（节选）　经职业技能鉴定合格的，依照国家和本市的有关规定取得职业资格证书。
两类引用要求核对
-/
def check_4cf63227d35b_14 : Rule :=
  ⟨"经职业技能鉴定合格的，", "依照国家和本市的有关规定", .national, (some .municipal), "取得职业资格证书"⟩
theorem rule_4cf63227d35b_14 (e : Evidence) :
    review check_4cf63227d35b_14 e = .conforms ↔ aligned check_4cf63227d35b_14 e :=
  aligned_iff check_4cf63227d35b_14 e
example : tests check_4cf63227d35b_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第二条（节选）　华侨的身份需要界定和确认的，按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_afcb3a1cbe7d_2 : Rule :=
  ⟨"华侨的身份需要界定和确认的，", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_afcb3a1cbe7d_2 (e : Evidence) :
    review check_afcb3a1cbe7d_2 e = .conforms ↔ aligned check_afcb3a1cbe7d_2 e :=
  aligned_iff check_afcb3a1cbe7d_2 e
example : tests check_afcb3a1cbe7d_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第十四条（节选）　市和区人民政府及规划资源、文化和旅游、住房城乡建设、工业和信息化等部门，依照国家和本市有关规定，制定保护对象名录，向社会公布并进行动态管理。
两类引用要求核对
-/
def check_cb0a147a2168_14 : Rule :=
  ⟨"市和区人民政府及规划资源、文化和旅游、住房城乡建设、工业和信息化等部门，", "依照国家和本市有关规定", .national, (some .municipal), "制定保护对象名录，向社会公布并进行动态管理"⟩
theorem rule_cb0a147a2168_14 (e : Evidence) :
    review check_cb0a147a2168_14 e = .conforms ↔ aligned check_cb0a147a2168_14 e :=
  aligned_iff check_cb0a147a2168_14 e
example : tests check_cb0a147a2168_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第二十三条（节选）　设立图书、报刊印刷企业须具备的条件、审批程序和要求，依照国家有关规定执行。
单类引用要求核对
-/
def check_b45572ad6059_23 : Rule :=
  ⟨"设立图书、报刊印刷企业须具备的条件、审批程序和要求，", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_b45572ad6059_23 (e : Evidence) :
    review check_b45572ad6059_23 e = .conforms ↔ aligned check_b45572ad6059_23 e :=
  aligned_iff check_b45572ad6059_23 e
example : tests check_b45572ad6059_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第十七条（节选）　经批准的城乡规划文件副本自批准之日起三个月内，由原报批单位按照国家和本市的有关规定，移交城市建设档案管理部门存档。
两类引用要求核对
-/
def check_c2f1437f4504_17 : Rule :=
  ⟨"经批准的城乡规划文件副本自批准之日起三个月内，由原报批单位", "按照国家和本市的有关规定", .national, (some .municipal), "移交城市建设档案管理部门存档"⟩
theorem rule_c2f1437f4504_17 (e : Evidence) :
    review check_c2f1437f4504_17 e = .conforms ↔ aligned check_c2f1437f4504_17 e :=
  aligned_iff check_c2f1437f4504_17 e
example : tests check_c2f1437f4504_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第二十八条（节选）　城市更新形成的不动产兼容多种功能的土地和建筑物的，根据国家规定，对于可分割的可以探索按照不同宗地范围、不同建筑区域或者楼层办理分割审批、分区分层设权，对应办理不动产登记。
单类引用要求核对
-/
def check_b8083ba54a43_28 : Rule :=
  ⟨"城市更新形成的不动产兼容多种功能的土地和建筑物的，", "根据国家规定", .national, none, "对于可分割的可以探索按照不同宗地范围、不同建筑区域或者楼层办理分割审批、分区分层设权，对应办理不动产登记"⟩
theorem rule_b8083ba54a43_28 (e : Evidence) :
    review check_b8083ba54a43_28 e = .conforms ↔ aligned check_b8083ba54a43_28 e :=
  aligned_iff check_b8083ba54a43_28 e
example : tests check_b8083ba54a43_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第十三条（节选）　需要预留退休人员养老保险费用的，按照国家有关规定办理。
单类引用要求核对
-/
def check_8f06f2d45a09_13 : Rule :=
  ⟨"需要预留退休人员养老保险费用的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_8f06f2d45a09_13 (e : Evidence) :
    review check_8f06f2d45a09_13 e = .conforms ↔ aligned check_8f06f2d45a09_13 e :=
  aligned_iff check_8f06f2d45a09_13 e
example : tests check_8f06f2d45a09_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第十八条（节选）　职工跨省、自治区、直辖市流动的，按照国家和本市有关规定办理。
两类引用要求核对
-/
def check_8f06f2d45a09_18 : Rule :=
  ⟨"职工跨省、自治区、直辖市流动的，", "按照国家和本市有关规定", .national, (some .municipal), "办理"⟩
theorem rule_8f06f2d45a09_18 (e : Evidence) :
    review check_8f06f2d45a09_18 e = .conforms ↔ aligned check_8f06f2d45a09_18 e :=
  aligned_iff check_8f06f2d45a09_18 e
example : tests check_8f06f2d45a09_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第四十三条（节选）　再生水价格按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_4973dc53ebc4_43 : Rule :=
  ⟨"再生水价格", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_4973dc53ebc4_43 (e : Evidence) :
    review check_4973dc53ebc4_43 e = .conforms ↔ aligned check_4973dc53ebc4_43 e :=
  aligned_iff check_4973dc53ebc4_43 e
example : tests check_4973dc53ebc4_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第四十七条（节选）　本市按照国家规定对运营机动车实行强制报废制度。
单类引用要求核对
-/
def check_9a0d228dba15_47 : Rule :=
  ⟨"本市", "按照国家规定", .national, none, "对运营机动车实行强制报废制度"⟩
theorem rule_9a0d228dba15_47 (e : Evidence) :
    review check_9a0d228dba15_47 e = .conforms ↔ aligned check_9a0d228dba15_47 e :=
  aligned_iff check_9a0d228dba15_47 e
example : tests check_9a0d228dba15_47 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第十四条（节选）　幼儿园应当以有利于学龄前儿童身心健康，便于保育和教育为原则，按照国家和本市的规定合理设置班级数量和班额。
两类引用要求核对
-/
def check_14e681cbdce0_14 : Rule :=
  ⟨"幼儿园应当以有利于学龄前儿童身心健康，便于保育和教育为原则，", "按照国家和本市的规定", .national, (some .municipal), "合理设置班级数量和班额"⟩
theorem rule_14e681cbdce0_14 (e : Evidence) :
    review check_14e681cbdce0_14 e = .conforms ↔ aligned check_14e681cbdce0_14 e :=
  aligned_iff check_14e681cbdce0_14 e
example : tests check_14e681cbdce0_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第四十九条（节选）　中等职业学校学生实习实训期间的安全管理，按照国家有关规定执行。
单类引用要求核对
-/
def check_3812ede41d41_49 : Rule :=
  ⟨"中等职业学校学生实习实训期间的安全管理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_3812ede41d41_49 (e : Evidence) :
    review check_3812ede41d41_49 e = .conforms ↔ aligned check_3812ede41d41_49 e :=
  aligned_iff check_3812ede41d41_49 e
example : tests check_3812ede41d41_49 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第四十七条（节选）　宗教团体、宗教活动场所可以按照国家有关规定，开展以自养为主要目的的经营活动。
单类引用要求核对
-/
def check_8b3b780d39d7_47 : Rule :=
  ⟨"宗教团体、宗教活动场所可以", "按照国家有关规定", .national, none, "开展以自养为主要目的的经营活动"⟩
theorem rule_8b3b780d39d7_47 (e : Evidence) :
    review check_8b3b780d39d7_47 e = .conforms ↔ aligned check_8b3b780d39d7_47 e :=
  aligned_iff check_8b3b780d39d7_47 e
example : tests check_8b3b780d39d7_47 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第二十三条（节选）　工会依照国家规定对建设项目的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用进行监督，提出意见。
单类引用要求核对
-/
def check_e3ecc4fc9aeb_23 : Rule :=
  ⟨"工会", "依照国家规定", .national, none, "对建设项目的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用进行监督，提出意见"⟩
theorem rule_e3ecc4fc9aeb_23 (e : Evidence) :
    review check_e3ecc4fc9aeb_23 e = .conforms ↔ aligned check_e3ecc4fc9aeb_23 e :=
  aligned_iff check_e3ecc4fc9aeb_23 e
example : tests check_e3ecc4fc9aeb_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第十三条（节选）　历史遗留的归侨、侨眷私房问题，按照国家和本市有关规定妥善处理。
两类引用要求核对
-/
def check_c74f1b2cd4e7_13 : Rule :=
  ⟨"历史遗留的归侨、侨眷私房问题，", "按照国家和本市有关规定", .national, (some .municipal), "妥善处理"⟩
theorem rule_c74f1b2cd4e7_13 (e : Evidence) :
    review check_c74f1b2cd4e7_13 e = .conforms ↔ aligned check_c74f1b2cd4e7_13 e :=
  aligned_iff check_c74f1b2cd4e7_13 e
example : tests check_c74f1b2cd4e7_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第十九条（节选）　归侨、侨眷职工出境探望父母、配偶的，或者归侨职工在父母死亡后出境探望兄弟姐妹的，探亲相关待遇按照国家和本市有关规定办理。
两类引用要求核对
-/
def check_c74f1b2cd4e7_19 : Rule :=
  ⟨"归侨、侨眷职工出境探望父母、配偶的，或者归侨职工在父母死亡后出境探望兄弟姐妹的，探亲相关待遇", "按照国家和本市有关规定", .national, (some .municipal), "办理"⟩
theorem rule_c74f1b2cd4e7_19 (e : Evidence) :
    review check_c74f1b2cd4e7_19 e = .conforms ↔ aligned check_c74f1b2cd4e7_19 e :=
  aligned_iff check_c74f1b2cd4e7_19 e
example : tests check_c74f1b2cd4e7_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第二十条（节选）　国有林场、苗圃、森林公园和自然保护区的建立、撤销、合并、改变隶属关系，按照有关法律、法规的规定办理审批手续。
两类引用要求核对
-/
def check_2e2c415bb730_20 : Rule :=
  ⟨"国有林场、苗圃、森林公园和自然保护区的建立、撤销、合并、改变隶属关系，", "按照有关法律、法规的规定", .laws, (some .regulations), "办理审批手续"⟩
theorem rule_2e2c415bb730_20 (e : Evidence) :
    review check_2e2c415bb730_20 e = .conforms ↔ aligned check_2e2c415bb730_20 e :=
  aligned_iff check_2e2c415bb730_20 e
example : tests check_2e2c415bb730_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第四十条（节选）　依法征收的育林基金按照国家有关规定逐步全部返还林业生产经营者。
单类引用要求核对
-/
def check_2e2c415bb730_40 : Rule :=
  ⟨"依法征收的育林基金", "按照国家有关规定", .national, none, "逐步全部返还林业生产经营者"⟩
theorem rule_2e2c415bb730_40 (e : Evidence) :
    review check_2e2c415bb730_40 e = .conforms ↔ aligned check_2e2c415bb730_40 e :=
  aligned_iff check_2e2c415bb730_40 e
example : tests check_2e2c415bb730_40 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第十三条（节选）　鼓励和支持社会各界开展老年教育活动，有条件的，按照国家有关规定，办好各类老年学校。
单类引用要求核对
-/
def check_cfb3ec064d78_13 : Rule :=
  ⟨"鼓励和支持社会各界开展老年教育活动，有条件的，", "按照国家有关规定", .national, none, "办好各类老年学校"⟩
theorem rule_cfb3ec064d78_13 (e : Evidence) :
    review check_cfb3ec064d78_13 e = .conforms ↔ aligned check_cfb3ec064d78_13 e :=
  aligned_iff check_cfb3ec064d78_13 e
example : tests check_cfb3ec064d78_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第九条（节选）　民族乡的建立、合并、撤销按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_ff8bfe264e50_9 : Rule :=
  ⟨"民族乡的建立、合并、撤销", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_ff8bfe264e50_9 (e : Evidence) :
    review check_ff8bfe264e50_9 e = .conforms ↔ aligned check_ff8bfe264e50_9 e :=
  aligned_iff check_ff8bfe264e50_9 e
example : tests check_ff8bfe264e50_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第十八条（节选）　少数民族公民参加本民族的重大节日活动，其假期和工资待遇按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_ff8bfe264e50_18 : Rule :=
  ⟨"少数民族公民参加本民族的重大节日活动，其假期和工资待遇", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_ff8bfe264e50_18 (e : Evidence) :
    review check_ff8bfe264e50_18 e = .conforms ↔ aligned check_ff8bfe264e50_18 e :=
  aligned_iff check_ff8bfe264e50_18 e
example : tests check_ff8bfe264e50_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第二十四条（节选）　对报考本市高级中等学校和高等学校的少数民族考生，应当按照国家和本市有关规定，在招生时给予适当照顾。
两类引用要求核对
-/
def check_ff8bfe264e50_24 : Rule :=
  ⟨"对报考本市高级中等学校和高等学校的少数民族考生，应当", "按照国家和本市有关规定", .national, (some .municipal), "在招生时给予适当照顾"⟩
theorem rule_ff8bfe264e50_24 (e : Evidence) :
    review check_ff8bfe264e50_24 e = .conforms ↔ aligned check_ff8bfe264e50_24 e :=
  aligned_iff check_ff8bfe264e50_24 e
example : tests check_ff8bfe264e50_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第九条（节选）　对吸纳失业人员的企业、失业人员创办的中小企业、从事个体经营的失业人员，按照国家和本市的有关规定给予税收优惠。
两类引用要求核对
-/
def check_afe5a4bb5fd6_9 : Rule :=
  ⟨"对吸纳失业人员的企业、失业人员创办的中小企业、从事个体经营的失业人员，", "按照国家和本市的有关规定", .national, (some .municipal), "给予税收优惠"⟩
theorem rule_afe5a4bb5fd6_9 (e : Evidence) :
    review check_afe5a4bb5fd6_9 e = .conforms ↔ aligned check_afe5a4bb5fd6_9 e :=
  aligned_iff check_afe5a4bb5fd6_9 e
example : tests check_afe5a4bb5fd6_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第十四条（节选）　市场主体应当按照国家和本市有关规定通过信用信息公示系统向社会公示年度报告和其他应当自行公示的信息。
两类引用要求核对
-/
def check_7ca75783b055_14 : Rule :=
  ⟨"市场主体应当", "按照国家和本市有关规定", .national, (some .municipal), "通过信用信息公示系统向社会公示年度报告和其他应当自行公示的信息"⟩
theorem rule_7ca75783b055_14 (e : Evidence) :
    review check_7ca75783b055_14 e = .conforms ↔ aligned check_7ca75783b055_14 e :=
  aligned_iff check_7ca75783b055_14 e
example : tests check_7ca75783b055_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第二十五条（节选）　市建设行政主管部门负责组织编制本市绿色建筑发展规划和年度实施计划，按照国家有关规定，结合本市特点，制定本市绿色建筑设计、施工、评价等标准和指标体系。
单类引用要求核对
-/
def check_733c1a1fa6bb_25 : Rule :=
  ⟨"市建设行政主管部门负责组织编制本市绿色建筑发展规划和年度实施计划，", "按照国家有关规定", .national, none, "结合本市特点，制定本市绿色建筑设计、施工、评价等标准和指标体系"⟩
theorem rule_733c1a1fa6bb_25 (e : Evidence) :
    review check_733c1a1fa6bb_25 e = .conforms ↔ aligned check_733c1a1fa6bb_25 e :=
  aligned_iff check_733c1a1fa6bb_25 e
example : tests check_733c1a1fa6bb_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第三十三条（节选）　被国家确定为绿色建筑的，按照本市有关规定给予适当奖励或者补贴。
单类引用要求核对
-/
def check_733c1a1fa6bb_33 : Rule :=
  ⟨"被国家确定为绿色建筑的，", "按照本市有关规定", .municipal, none, "给予适当奖励或者补贴"⟩
theorem rule_733c1a1fa6bb_33 (e : Evidence) :
    review check_733c1a1fa6bb_33 e = .conforms ↔ aligned check_733c1a1fa6bb_33 e :=
  aligned_iff check_733c1a1fa6bb_33 e
example : tests check_733c1a1fa6bb_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第四十五条（节选）　具体交易办法按照本市有关规定执行。
单类引用要求核对
-/
def check_733c1a1fa6bb_45 : Rule :=
  ⟨"具体交易办法", "按照本市有关规定", .municipal, none, "执行"⟩
theorem rule_733c1a1fa6bb_45 (e : Evidence) :
    review check_733c1a1fa6bb_45 e = .conforms ↔ aligned check_733c1a1fa6bb_45 e :=
  aligned_iff check_733c1a1fa6bb_45 e
example : tests check_733c1a1fa6bb_45 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第四十四条（节选）　建设工程施工安全事故的调查和处理，按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_a0e88c5e36be_44 : Rule :=
  ⟨"建设工程施工安全事故的调查和处理，", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_a0e88c5e36be_44 (e : Evidence) :
    review check_a0e88c5e36be_44 e = .conforms ↔ aligned check_a0e88c5e36be_44 e :=
  aligned_iff check_a0e88c5e36be_44 e
example : tests check_a0e88c5e36be_44 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第二十四条（节选）　建设工程的最低保修期限按照国家规定执行，外墙保温、门窗和地下室外围防水工程最低保修期为五年。
单类引用要求核对
-/
def check_300eb0c46c61_24 : Rule :=
  ⟨"建设工程的最低保修期限", "按照国家规定", .national, none, "执行，外墙保温、门窗和地下室外围防水工程最低保修期为五年"⟩
theorem rule_300eb0c46c61_24 (e : Evidence) :
    review check_300eb0c46c61_24 e = .conforms ↔ aligned check_300eb0c46c61_24 e :=
  aligned_iff check_300eb0c46c61_24 e
example : tests check_300eb0c46c61_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第二十一条（节选）　义务兵服现役期间，其家庭由批准入伍地的区人民政府按照国家和本市有关规定发给优待金。
两类引用要求核对
-/
def check_aa359b6e4a3e_21 : Rule :=
  ⟨"义务兵服现役期间，其家庭由批准入伍地的区人民政府", "按照国家和本市有关规定", .national, (some .municipal), "发给优待金"⟩
theorem rule_aa359b6e4a3e_21 (e : Evidence) :
    review check_aa359b6e4a3e_21 e = .conforms ↔ aligned check_aa359b6e4a3e_21 e :=
  aligned_iff check_aa359b6e4a3e_21 e
example : tests check_aa359b6e4a3e_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第三十一条（节选）　抚恤优待对象参观游览本市图书馆、博物馆、美术馆、科技馆、纪念馆、体育场馆等公共文化设施和公园、展览馆、名胜古迹等，按照国家和本市有关规定享受门票减免等优待。
两类引用要求核对
-/
def check_aa359b6e4a3e_31 : Rule :=
  ⟨"抚恤优待对象参观游览本市图书馆、博物馆、美术馆、科技馆、纪念馆、体育场馆等公共文化设施和公园、展览馆、名胜古迹等，", "按照国家和本市有关规定", .national, (some .municipal), "享受门票减免等优待"⟩
theorem rule_aa359b6e4a3e_31 (e : Evidence) :
    review check_aa359b6e4a3e_31 e = .conforms ↔ aligned check_aa359b6e4a3e_31 e :=
  aligned_iff check_aa359b6e4a3e_31 e
example : tests check_aa359b6e4a3e_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第五十三条（节选）　中介服务机构及其工作人员在工作过程中有弄虚作假或者重大疏忽情形的，责令改正，依照有关法律、法规规定予以处罚，并将违法情况纳入市场主体信用信息公示系统和信用信息共享平台。
两类引用要求核对
-/
def check_b1a2fea0e82d_53 : Rule :=
  ⟨"中介服务机构及其工作人员在工作过程中有弄虚作假或者重大疏忽情形的，责令改正，", "依照有关法律、法规规定", .laws, (some .regulations), "予以处罚，并将违法情况纳入市场主体信用信息公示系统和信用信息共享平台"⟩
theorem rule_b1a2fea0e82d_53 (e : Evidence) :
    review check_b1a2fea0e82d_53 e = .conforms ↔ aligned check_b1a2fea0e82d_53 e :=
  aligned_iff check_b1a2fea0e82d_53 e
example : tests check_b1a2fea0e82d_53 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第二十二条（节选）　博物馆、图书馆和其他文物收藏单位的文物藏品的级别，由文物鉴定委员会按照国家规定进行评定。
单类引用要求核对
-/
def check_1168d93fa383_22 : Rule :=
  ⟨"博物馆、图书馆和其他文物收藏单位的文物藏品的级别，由文物鉴定委员会", "按照国家规定", .national, none, "进行评定"⟩
theorem rule_1168d93fa383_22 (e : Evidence) :
    review check_1168d93fa383_22 e = .conforms ↔ aligned check_1168d93fa383_22 e :=
  aligned_iff check_1168d93fa383_22 e
example : tests check_1168d93fa383_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第九条（节选）　本市建立健全未成年人统计调查制度，按照国家规定，开展未成年人健康、受教育等状况的统计、调查和分析，发布未成年人保护的有关信息。
单类引用要求核对
-/
def check_e3984df81cb9_9 : Rule :=
  ⟨"本市建立健全未成年人统计调查制度，", "按照国家规定", .national, none, "开展未成年人健康、受教育等状况的统计、调查和分析，发布未成年人保护的有关信息"⟩
theorem rule_e3984df81cb9_9 (e : Evidence) :
    review check_e3984df81cb9_9 e = .conforms ↔ aligned check_e3984df81cb9_9 e :=
  aligned_iff check_e3984df81cb9_9 e
example : tests check_e3984df81cb9_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第二十一条（节选）　特殊教育学校应当按照国家和本市有关规定开办残疾儿童幼儿班、学前班和适合残疾人就业需要的职业教育班。
两类引用要求核对
-/
def check_f1feda06fcc4_21 : Rule :=
  ⟨"特殊教育学校应当", "按照国家和本市有关规定", .national, (some .municipal), "开办残疾儿童幼儿班、学前班和适合残疾人就业需要的职业教育班"⟩
theorem rule_f1feda06fcc4_21 (e : Evidence) :
    review check_f1feda06fcc4_21 e = .conforms ↔ aligned check_f1feda06fcc4_21 e :=
  aligned_iff check_f1feda06fcc4_21 e
example : tests check_f1feda06fcc4_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第二十五条（节选）　残疾学生，享受本市最低生活保障待遇或者特困救助的残疾人家庭的健全子女在全日制学校就读或者接受国家认可的远程高等教育的，按照国家和本市有关规定享受教育助学金补助。
两类引用要求核对
-/
def check_f1feda06fcc4_25 : Rule :=
  ⟨"残疾学生，享受本市最低生活保障待遇或者特困救助的残疾人家庭的健全子女在全日制学校就读或者接受国家认可的远程高等教育的，", "按照国家和本市有关规定", .national, (some .municipal), "享受教育助学金补助"⟩
theorem rule_f1feda06fcc4_25 (e : Evidence) :
    review check_f1feda06fcc4_25 e = .conforms ↔ aligned check_f1feda06fcc4_25 e :=
  aligned_iff check_f1feda06fcc4_25 e
example : tests check_f1feda06fcc4_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第十九条（节选）　建立公墓应当节约用地，尽量利用荒山瘠地，并依照法律、法规的规定到城市土地管理部门办理用地审批手续。
两类引用要求核对
-/
def check_64835e543afa_19 : Rule :=
  ⟨"建立公墓应当节约用地，尽量利用荒山瘠地，并", "依照法律、法规的规定", .laws, (some .regulations), "到城市土地管理部门办理用地审批手续"⟩
theorem rule_64835e543afa_19 (e : Evidence) :
    review check_64835e543afa_19 e = .conforms ↔ aligned check_64835e543afa_19 e :=
  aligned_iff check_64835e543afa_19 e
example : tests check_64835e543afa_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第三十八条（节选）　民办普通高等学历教育学校进口国内不能生产的直接用于科学研究或者教学的科研、教学用品，按照国家有关规定，享受与公办普通高等学历教育学校同等的税收优惠政策。
单类引用要求核对
-/
def check_34d0618c519f_38 : Rule :=
  ⟨"民办普通高等学历教育学校进口国内不能生产的直接用于科学研究或者教学的科研、教学用品，", "按照国家有关规定", .national, none, "享受与公办普通高等学历教育学校同等的税收优惠政策"⟩
theorem rule_34d0618c519f_38 (e : Evidence) :
    review check_34d0618c519f_38 e = .conforms ↔ aligned check_34d0618c519f_38 e :=
  aligned_iff check_34d0618c519f_38 e
example : tests check_34d0618c519f_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第八条（节选）　对在气象灾害防御工作中做出突出贡献的组织和个人，按照国家有关规定给予表彰和奖励。
单类引用要求核对
-/
def check_33053375771f_8 : Rule :=
  ⟨"对在气象灾害防御工作中做出突出贡献的组织和个人，", "按照国家有关规定", .national, none, "给予表彰和奖励"⟩
theorem rule_33053375771f_8 (e : Evidence) :
    review check_33053375771f_8 e = .conforms ↔ aligned check_33053375771f_8 e :=
  aligned_iff check_33053375771f_8 e
example : tests check_33053375771f_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第二十五条（节选）　根据国家有关规定，市生态环境主管部门确定重点排污单位，并将重点排污单位名录及其排污许可的种类和数量向社会公开。
单类引用要求核对
-/
def check_6796228f520e_25 : Rule :=
  ⟨"", "根据国家有关规定", .national, none, "市生态环境主管部门确定重点排污单位，并将重点排污单位名录及其排污许可的种类和数量向社会公开"⟩
theorem rule_6796228f520e_25 (e : Evidence) :
    review check_6796228f520e_25 e = .conforms ↔ aligned check_6796228f520e_25 e :=
  aligned_iff check_6796228f520e_25 e
example : tests check_6796228f520e_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第三十三条（节选）　互联网地图服务单位应当使用经依法审核批准的地图，建立互联网地图数据安全管理制度，采取安全保障措施，加强对互联网地图新增内容的核查校对并按照国家有关规定办理备案手续。
单类引用要求核对
-/
def check_fdd73ddfb5d6_33 : Rule :=
  ⟨"互联网地图服务单位应当使用经依法审核批准的地图，建立互联网地图数据安全管理制度，采取安全保障措施，加强对互联网地图新增内容的核查校对并", "按照国家有关规定", .national, none, "办理备案手续"⟩
theorem rule_fdd73ddfb5d6_33 (e : Evidence) :
    review check_fdd73ddfb5d6_33 e = .conforms ↔ aligned check_fdd73ddfb5d6_33 e :=
  aligned_iff check_fdd73ddfb5d6_33 e
example : tests check_fdd73ddfb5d6_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第十一条（节选）　使用海域水面、水体、海床或者底土等特定立体空间的用海活动，在不影响同一海域其他立体空间排他性使用的情况下，可以按照国家有关规定仅对其使用的相应海域立体空间设置海域使用权。
单类引用要求核对
-/
def check_8d1b01266d62_11 : Rule :=
  ⟨"使用海域水面、水体、海床或者底土等特定立体空间的用海活动，在不影响同一海域其他立体空间排他性使用的情况下，可以", "按照国家有关规定", .national, none, "仅对其使用的相应海域立体空间设置海域使用权"⟩
theorem rule_8d1b01266d62_11 (e : Evidence) :
    review check_8d1b01266d62_11 e = .conforms ↔ aligned check_8d1b01266d62_11 e :=
  aligned_iff check_8d1b01266d62_11 e
example : tests check_8d1b01266d62_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第五十六条（节选）　农村燃气安全管理按照国家和本市有关规定，实行燃气安全监管员、村（居）燃气安全协管员和燃气经营企业驻村（居）安全员制度。
两类引用要求核对
-/
def check_df29656f29ec_56 : Rule :=
  ⟨"农村燃气安全管理", "按照国家和本市有关规定", .national, (some .municipal), "实行燃气安全监管员、村（居）燃气安全协管员和燃气经营企业驻村（居）安全员制度"⟩
theorem rule_df29656f29ec_56 (e : Evidence) :
    review check_df29656f29ec_56 e = .conforms ↔ aligned check_df29656f29ec_56 e :=
  aligned_iff check_df29656f29ec_56 e
example : tests check_df29656f29ec_56 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第十条（节选）　特种设备的生产、经营、使用单位和检验、检测机构应当按照法律、行政法规的规定投保特种设备安全责任保险，提高事故应急处置和赔付能力。
两类引用要求核对
-/
def check_d171608ee244_10 : Rule :=
  ⟨"特种设备的生产、经营、使用单位和检验、检测机构应当", "按照法律、行政法规的规定", .laws, (some .administrative), "投保特种设备安全责任保险，提高事故应急处置和赔付能力"⟩
theorem rule_d171608ee244_10 (e : Evidence) :
    review check_d171608ee244_10 e = .conforms ↔ aligned check_d171608ee244_10 e :=
  aligned_iff check_d171608ee244_10 e
example : tests check_d171608ee244_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第六十八条（节选）　房屋建筑工地和市政工程工地用起重机械、场（厂）内专用机动车辆的安装、使用的监督管理，由建设行政主管部门依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_d171608ee244_68 : Rule :=
  ⟨"房屋建筑工地和市政工程工地用起重机械、场（厂）内专用机动车辆的安装、使用的监督管理，由建设行政主管部门", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_d171608ee244_68 (e : Evidence) :
    review check_d171608ee244_68 e = .conforms ↔ aligned check_d171608ee244_68 e :=
  aligned_iff check_d171608ee244_68 e
example : tests check_d171608ee244_68 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第二十二条（节选）　对在生态文明教育工作中成绩突出的集体和个人，按照国家和本市规定予以表彰和奖励。
两类引用要求核对
-/
def check_23eba352c589_22 : Rule :=
  ⟨"对在生态文明教育工作中成绩突出的集体和个人，", "按照国家和本市规定", .national, (some .municipal), "予以表彰和奖励"⟩
theorem rule_23eba352c589_22 (e : Evidence) :
    review check_23eba352c589_22 e = .conforms ↔ aligned check_23eba352c589_22 e :=
  aligned_iff check_23eba352c589_22 e
example : tests check_23eba352c589_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第二十一条（节选）　市和区生态环境主管部门根据国家有关规定，分别确定市级、区级重点排污单位名录，并向社会公布。
单类引用要求核对
-/
def check_bff3b40f8659_21 : Rule :=
  ⟨"市和区生态环境主管部门", "根据国家有关规定", .national, none, "分别确定市级、区级重点排污单位名录，并向社会公布"⟩
theorem rule_bff3b40f8659_21 (e : Evidence) :
    review check_bff3b40f8659_21 e = .conforms ↔ aligned check_bff3b40f8659_21 e :=
  aligned_iff check_bff3b40f8659_21 e
example : tests check_bff3b40f8659_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第三十二条（节选）　优先保护饮用水水源，加强对引滦入津、南水北调及其他水源保护，按照国家有关规定划定饮用水水源保护区，实施水源地生态修复，确保饮用水安全。
单类引用要求核对
-/
def check_bff3b40f8659_32 : Rule :=
  ⟨"优先保护饮用水水源，加强对引滦入津、南水北调及其他水源保护，", "按照国家有关规定", .national, none, "划定饮用水水源保护区，实施水源地生态修复，确保饮用水安全"⟩
theorem rule_bff3b40f8659_32 (e : Evidence) :
    review check_bff3b40f8659_32 e = .conforms ↔ aligned check_bff3b40f8659_32 e :=
  aligned_iff check_bff3b40f8659_32 e
example : tests check_bff3b40f8659_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第五条（节选）　市和区知识产权部门是本行政区域内知识产权工作的主管部门，负责组织推动知识产权保护、管理等工作，并按照法律、法规的规定履行职权范围内的知识产权保护职责。
两类引用要求核对
-/
def check_9845eba9a994_5 : Rule :=
  ⟨"市和区知识产权部门是本行政区域内知识产权工作的主管部门，负责组织推动知识产权保护、管理等工作，并", "按照法律、法规的规定", .laws, (some .regulations), "履行职权范围内的知识产权保护职责"⟩
theorem rule_9845eba9a994_5 (e : Evidence) :
    review check_9845eba9a994_5 e = .conforms ↔ aligned check_9845eba9a994_5 e :=
  aligned_iff check_9845eba9a994_5 e
example : tests check_9845eba9a994_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第三条（节选）　单位和个人勘查、开采矿产资源，必须依照法律、法规的规定提出申请，经批准后有偿取得探矿权、采矿权。
两类引用要求核对
-/
def check_f9fb3963a707_3 : Rule :=
  ⟨"单位和个人勘查、开采矿产资源，必须", "依照法律、法规的规定", .laws, (some .regulations), "提出申请，经批准后有偿取得探矿权、采矿权"⟩
theorem rule_f9fb3963a707_3 (e : Evidence) :
    review check_f9fb3963a707_3 e = .conforms ↔ aligned check_f9fb3963a707_3 e :=
  aligned_iff check_f9fb3963a707_3 e
example : tests check_f9fb3963a707_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第五十一条（节选）　本市采取有效措施减少固体废物的产生量，促进固体废物的综合利用，按照国家规定退出填埋处理方式，减少碳排放。
单类引用要求核对
-/
def check_c4127df071bb_51 : Rule :=
  ⟨"本市采取有效措施减少固体废物的产生量，促进固体废物的综合利用，", "按照国家规定", .national, none, "退出填埋处理方式，减少碳排放"⟩
theorem rule_c4127df071bb_51 (e : Evidence) :
    review check_c4127df071bb_51 e = .conforms ↔ aligned check_c4127df071bb_51 e :=
  aligned_iff check_c4127df071bb_51 e
example : tests check_c4127df071bb_51 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第四十四条（节选）　在失信信息查询期限内，公共信用信息提供单位应当按照国家有关规定启动提示约谈或者警示约谈程序，督促信用主体履行相关义务，消除不良影响。
单类引用要求核对
-/
def check_3f085cebdfae_44 : Rule :=
  ⟨"在失信信息查询期限内，公共信用信息提供单位应当", "按照国家有关规定", .national, none, "启动提示约谈或者警示约谈程序，督促信用主体履行相关义务，消除不良影响"⟩
theorem rule_3f085cebdfae_44 (e : Evidence) :
    review check_3f085cebdfae_44 e = .conforms ↔ aligned check_3f085cebdfae_44 e :=
  aligned_iff check_3f085cebdfae_44 e
example : tests check_3f085cebdfae_44 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第二十二条（节选）　本市实行以增加知识价值为导向的分配政策，推动职务科技成果转化机制创新，支持科学技术研究开发机构、高等学校全面落实科技成果使用权、处置权和收益权改革，按照国家有关规定探索赋予科学技术人员职务科技成果所有权或者长期使用权制度。
单类引用要求核对
-/
def check_31d3ab42cd18_22 : Rule :=
  ⟨"本市实行以增加知识价值为导向的分配政策，推动职务科技成果转化机制创新，支持科学技术研究开发机构、高等学校全面落实科技成果使用权、处置权和收益权改革，", "按照国家有关规定", .national, none, "探索赋予科学技术人员职务科技成果所有权或者长期使用权制度"⟩
theorem rule_31d3ab42cd18_22 (e : Evidence) :
    review check_31d3ab42cd18_22 e = .conforms ↔ aligned check_31d3ab42cd18_22 e :=
  aligned_iff check_31d3ab42cd18_22 e
example : tests check_31d3ab42cd18_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第二十四条（节选）　从事高新技术产品研究开发、生产的企业，科技型中小企业，投资初创科技型企业的创业投资企业，按照国家有关规定享受税收优惠政策。
单类引用要求核对
-/
def check_31d3ab42cd18_24 : Rule :=
  ⟨"从事高新技术产品研究开发、生产的企业，科技型中小企业，投资初创科技型企业的创业投资企业，", "按照国家有关规定", .national, none, "享受税收优惠政策"⟩
theorem rule_31d3ab42cd18_24 (e : Evidence) :
    review check_31d3ab42cd18_24 e = .conforms ↔ aligned check_31d3ab42cd18_24 e :=
  aligned_iff check_31d3ab42cd18_24 e
example : tests check_31d3ab42cd18_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第六十五条（节选）　科学技术研究开发机构、高等学校、企业事业单位等应当履行科技伦理管理主体责任，按照国家和本市有关规定建立健全科技伦理审查机制，对科学技术活动开展科技伦理审查。
两类引用要求核对
-/
def check_31d3ab42cd18_65 : Rule :=
  ⟨"科学技术研究开发机构、高等学校、企业事业单位等应当履行科技伦理管理主体责任，", "按照国家和本市有关规定", .national, (some .municipal), "建立健全科技伦理审查机制，对科学技术活动开展科技伦理审查"⟩
theorem rule_31d3ab42cd18_65 (e : Evidence) :
    review check_31d3ab42cd18_65 e = .conforms ↔ aligned check_31d3ab42cd18_65 e :=
  aligned_iff check_31d3ab42cd18_65 e
example : tests check_31d3ab42cd18_65 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第八条（节选）　对在突发事件应对工作中做出突出贡献的单位和个人，按照国家有关规定给予表彰、奖励。
单类引用要求核对
-/
def check_17aebc376d83_8 : Rule :=
  ⟨"对在突发事件应对工作中做出突出贡献的单位和个人，", "按照国家有关规定", .national, none, "给予表彰、奖励"⟩
theorem rule_17aebc376d83_8 (e : Evidence) :
    review check_17aebc376d83_8 e = .conforms ↔ aligned check_17aebc376d83_8 e :=
  aligned_iff check_17aebc376d83_8 e
example : tests check_17aebc376d83_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第十七条（节选）　市和区人民政府按照国家和本市有关规定建立健全本行政区域的应急预案体系，负责领导本行政区域内应急预案体系建设和管理工作。
两类引用要求核对
-/
def check_17aebc376d83_17 : Rule :=
  ⟨"市和区人民政府", "按照国家和本市有关规定", .national, (some .municipal), "建立健全本行政区域的应急预案体系，负责领导本行政区域内应急预案体系建设和管理工作"⟩
theorem rule_17aebc376d83_17 (e : Evidence) :
    review check_17aebc376d83_17 e = .conforms ↔ aligned check_17aebc376d83_17 e :=
  aligned_iff check_17aebc376d83_17 e
example : tests check_17aebc376d83_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第十八条（节选）　应急预案的编制、审批、发布、备案、演练、评估、修订等工作按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_17aebc376d83_18 : Rule :=
  ⟨"应急预案的编制、审批、发布、备案、演练、评估、修订等工作", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_17aebc376d83_18 (e : Evidence) :
    review check_17aebc376d83_18 e = .conforms ↔ aligned check_17aebc376d83_18 e :=
  aligned_iff check_17aebc376d83_18 e
example : tests check_17aebc376d83_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第四十六条（节选）　报刊、广播、电视以及网络服务提供者、电信运营商应当按照国家和本市有关规定，建立突发事件预警信息快速发布通道，及时、准确、无偿播发或者刊载突发事件预警信息。
两类引用要求核对
-/
def check_17aebc376d83_46 : Rule :=
  ⟨"报刊、广播、电视以及网络服务提供者、电信运营商应当", "按照国家和本市有关规定", .national, (some .municipal), "建立突发事件预警信息快速发布通道，及时、准确、无偿播发或者刊载突发事件预警信息"⟩
theorem rule_17aebc376d83_46 (e : Evidence) :
    review check_17aebc376d83_46 e = .conforms ↔ aligned check_17aebc376d83_46 e :=
  aligned_iff check_17aebc376d83_46 e
example : tests check_17aebc376d83_46 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第十条（节选）　市和区人民政府以及有关部门对在红色资源保护与传承工作中做出显著成绩的组织和个人，按照国家和本市有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_73ae437a02ae_10 : Rule :=
  ⟨"市和区人民政府以及有关部门对在红色资源保护与传承工作中做出显著成绩的组织和个人，", "按照国家和本市有关规定", .national, (some .municipal), "给予表彰、奖励"⟩
theorem rule_73ae437a02ae_10 (e : Evidence) :
    review check_73ae437a02ae_10 e = .conforms ↔ aligned check_73ae437a02ae_10 e :=
  aligned_iff check_73ae437a02ae_10 e
example : tests check_73ae437a02ae_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第五十二条（节选）　企业应当按照国家和本市规定足额提取和使用职工教育经费，列入成本开支，当年有节余的允许结转。
两类引用要求核对
-/
def check_8b2b9d4ca953_52 : Rule :=
  ⟨"企业应当", "按照国家和本市规定", .national, (some .municipal), "足额提取和使用职工教育经费，列入成本开支，当年有节余的允许结转"⟩
theorem rule_8b2b9d4ca953_52 (e : Evidence) :
    review check_8b2b9d4ca953_52 e = .conforms ↔ aligned check_8b2b9d4ca953_52 e :=
  aligned_iff check_8b2b9d4ca953_52 e
example : tests check_8b2b9d4ca953_52 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第十四条（节选）　检验、试验所需费用按照国家有关规定执行。
单类引用要求核对
-/
def check_f226822ee1b4_14 : Rule :=
  ⟨"检验、试验所需费用", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_f226822ee1b4_14 (e : Evidence) :
    review check_f226822ee1b4_14 e = .conforms ↔ aligned check_f226822ee1b4_14 e :=
  aligned_iff check_f226822ee1b4_14 e
example : tests check_f226822ee1b4_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第三十八条（节选）　使用空调采暖、制冷的公共建筑所有权人、使用权人或者物业管理服务单位，应当优化空调运行管理，充分利用自然通风，并按照国家和本市规定实行室内温度控制制度。
两类引用要求核对
-/
def check_bd5974a5473a_38 : Rule :=
  ⟨"使用空调采暖、制冷的公共建筑所有权人、使用权人或者物业管理服务单位，应当优化空调运行管理，充分利用自然通风，并", "按照国家和本市规定", .national, (some .municipal), "实行室内温度控制制度"⟩
theorem rule_bd5974a5473a_38 (e : Evidence) :
    review check_bd5974a5473a_38 e = .conforms ↔ aligned check_bd5974a5473a_38 e :=
  aligned_iff check_bd5974a5473a_38 e
example : tests check_bd5974a5473a_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第五十三条（节选）　企业开发节能新技术、进口节能研发用品、购置节能专用设备，按照国家有关规定享受税收优惠政策。
单类引用要求核对
-/
def check_bd5974a5473a_53 : Rule :=
  ⟨"企业开发节能新技术、进口节能研发用品、购置节能专用设备，", "按照国家有关规定", .national, none, "享受税收优惠政策"⟩
theorem rule_bd5974a5473a_53 (e : Evidence) :
    review check_bd5974a5473a_53 e = .conforms ↔ aligned check_bd5974a5473a_53 e :=
  aligned_iff check_bd5974a5473a_53 e
example : tests check_bd5974a5473a_53 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第十六条（节选）　见义勇为人员所得奖金或者奖品，按照国家规定免征个人所得税。
单类引用要求核对
-/
def check_43572fc1f7f1_16 : Rule :=
  ⟨"见义勇为人员所得奖金或者奖品，", "按照国家规定", .national, none, "免征个人所得税"⟩
theorem rule_43572fc1f7f1_16 (e : Evidence) :
    review check_43572fc1f7f1_16 e = .conforms ↔ aligned check_43572fc1f7f1_16 e :=
  aligned_iff check_43572fc1f7f1_16 e
example : tests check_43572fc1f7f1_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第二十条（节选）　见义勇为牺牲人员，符合烈士评定条件的，按照国家有关规定评定为烈士，其遗属享受相关待遇。
单类引用要求核对
-/
def check_43572fc1f7f1_20 : Rule :=
  ⟨"见义勇为牺牲人员，符合烈士评定条件的，", "按照国家有关规定", .national, none, "评定为烈士，其遗属享受相关待遇"⟩
theorem rule_43572fc1f7f1_20 (e : Evidence) :
    review check_43572fc1f7f1_20 e = .conforms ↔ aligned check_43572fc1f7f1_20 e :=
  aligned_iff check_43572fc1f7f1_20 e
example : tests check_43572fc1f7f1_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第十六条（节选）　经检定合格的计量器具，按照国家有关规定，加盖或者出具计量检定合格印、证。
单类引用要求核对
-/
def check_7a93d9ae69e7_16 : Rule :=
  ⟨"经检定合格的计量器具，", "按照国家有关规定", .national, none, "加盖或者出具计量检定合格印、证"⟩
theorem rule_7a93d9ae69e7_16 (e : Evidence) :
    review check_7a93d9ae69e7_16 e = .conforms ↔ aligned check_7a93d9ae69e7_16 e :=
  aligned_iff check_7a93d9ae69e7_16 e
example : tests check_7a93d9ae69e7_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第十一条（节选）　对在野生动物保护和科学研究方面成绩显著的组织和个人，由市和区人民政府按照国家有关规定给予表彰和奖励。
单类引用要求核对
-/
def check_898ca07b41fa_11 : Rule :=
  ⟨"对在野生动物保护和科学研究方面成绩显著的组织和个人，由市和区人民政府", "按照国家有关规定", .national, none, "给予表彰和奖励"⟩
theorem rule_898ca07b41fa_11 (e : Evidence) :
    review check_898ca07b41fa_11 e = .conforms ↔ aligned check_898ca07b41fa_11 e :=
  aligned_iff check_898ca07b41fa_11 e
example : tests check_898ca07b41fa_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第三十条（节选）　公众展示展演野生动物，应当按照国家有关规定执行，保障野生动物健康状态，防止观众擅自投喂或者惊扰野生动物。
单类引用要求核对
-/
def check_898ca07b41fa_30 : Rule :=
  ⟨"公众展示展演野生动物，应当", "按照国家有关规定", .national, none, "执行，保障野生动物健康状态，防止观众擅自投喂或者惊扰野生动物"⟩
theorem rule_898ca07b41fa_30 (e : Evidence) :
    review check_898ca07b41fa_30 e = .conforms ↔ aligned check_898ca07b41fa_30 e :=
  aligned_iff check_898ca07b41fa_30 e
example : tests check_898ca07b41fa_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第五条（节选）　乡镇人民政府和街道办事处按照本市相关规定负责管辖区域内食品安全隐患排查、信息报告和宣传教育等工作，支持、协助食品安全监督管理部门及其派出机构、其他有关部门依法开展食品安全监督管理工作。
单类引用要求核对
-/
def check_19272fb95564_5 : Rule :=
  ⟨"乡镇人民政府和街道办事处", "按照本市相关规定", .municipal, none, "负责管辖区域内食品安全隐患排查、信息报告和宣传教育等工作，支持、协助食品安全监督管理部门及其派出机构、其他有关部门依法开展食品安全监督管理工作"⟩
theorem rule_19272fb95564_5 (e : Evidence) :
    review check_19272fb95564_5 e = .conforms ↔ aligned check_19272fb95564_5 e :=
  aligned_iff check_19272fb95564_5 e
example : tests check_19272fb95564_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第三十条（节选）　园区内的企业按照国家和本市有关规定，参加全市社会保险统筹，并且接受有关主管机关的监督。
两类引用要求核对
-/
def check_680d457bf860_30 : Rule :=
  ⟨"园区内的企业", "按照国家和本市有关规定", .national, (some .municipal), "参加全市社会保险统筹，并且接受有关主管机关的监督"⟩
theorem rule_680d457bf860_30 (e : Evidence) :
    review check_680d457bf860_30 e = .conforms ↔ aligned check_680d457bf860_30 e :=
  aligned_iff check_680d457bf860_30 e
example : tests check_680d457bf860_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
