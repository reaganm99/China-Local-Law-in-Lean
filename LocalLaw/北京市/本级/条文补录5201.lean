import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第五十一条（节选）　市财政部门会同市农业农村等主管部门和有关区人民政府按照本市规定，建立健全历史文化名镇、名村和传统村落保护资金筹措机制，统筹相关政策，支持历史文化名镇、名村和传统村落的保护发展。
单类引用要求核对
-/
def check_dfbd274d6aa0_51 : Rule :=
  ⟨"市财政部门会同市农业农村等主管部门和有关区人民政府", "按照本市规定", .municipal, none, "建立健全历史文化名镇、名村和传统村落保护资金筹措机制，统筹相关政策，支持历史文化名镇、名村和传统村落的保护发展"⟩
theorem rule_dfbd274d6aa0_51 (e : Evidence) :
    review check_dfbd274d6aa0_51 e = .conforms ↔ aligned check_dfbd274d6aa0_51 e :=
  aligned_iff check_dfbd274d6aa0_51 e
example : tests check_dfbd274d6aa0_51 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第二十条（节选）　城市副中心管理委员会可以按照国家和本市有关规定，在本市公布的国有建设用地使用权出让基准地价基础上，制定和更新城市副中心出让国有建设用地使用权基准地价，并依法报市人民政府审定。
两类引用要求核对
-/
def check_a6bfe7439702_20 : Rule :=
  ⟨"城市副中心管理委员会可以", "按照国家和本市有关规定", .national, (some .municipal), "在本市公布的国有建设用地使用权出让基准地价基础上，制定和更新城市副中心出让国有建设用地使用权基准地价，并依法报市人民政府审定"⟩
theorem rule_a6bfe7439702_20 (e : Evidence) :
    review check_a6bfe7439702_20 e = .conforms ↔ aligned check_a6bfe7439702_20 e :=
  aligned_iff check_a6bfe7439702_20 e
example : tests check_a6bfe7439702_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第十七条（节选）　本市按照国家有关规定实行生育登记服务制度。
单类引用要求核对
-/
def check_5640cfd8d364_17 : Rule :=
  ⟨"本市", "按照国家有关规定", .national, none, "实行生育登记服务制度"⟩
theorem rule_5640cfd8d364_17 (e : Evidence) :
    review check_5640cfd8d364_17 e = .conforms ↔ aligned check_5640cfd8d364_17 e :=
  aligned_iff check_5640cfd8d364_17 e
example : tests check_5640cfd8d364_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第二十八条（节选）　扶助金的标准按照国家规定实行动态调整。
单类引用要求核对
-/
def check_5640cfd8d364_28 : Rule :=
  ⟨"扶助金的标准", "按照国家规定", .national, none, "实行动态调整"⟩
theorem rule_5640cfd8d364_28 (e : Evidence) :
    review check_5640cfd8d364_28 e = .conforms ↔ aligned check_5640cfd8d364_28 e :=
  aligned_iff check_5640cfd8d364_28 e
example : tests check_5640cfd8d364_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第十四条（节选）　经认定或者备案的小型微型企业创业创新示范基地、科技企业孵化器、大学科技园、众创空间、文化产业园等，依据国家和本市相关规定享受税收减免、升级改造建设补助、服务奖励、创业培训，以及入驻企业房租补贴等资金支持。
两类引用要求核对
-/
def check_6c2c6488da41_14 : Rule :=
  ⟨"经认定或者备案的小型微型企业创业创新示范基地、科技企业孵化器、大学科技园、众创空间、文化产业园等，", "依据国家和本市相关规定", .national, (some .municipal), "享受税收减免、升级改造建设补助、服务奖励、创业培训，以及入驻企业房租补贴等资金支持"⟩
theorem rule_6c2c6488da41_14 (e : Evidence) :
    review check_6c2c6488da41_14 e = .conforms ↔ aligned check_6c2c6488da41_14 e :=
  aligned_iff check_6c2c6488da41_14 e
example : tests check_6c2c6488da41_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第十三条（节选）　在政府设立的研发机构、高等院校及其所属的具有法人资格的单位担任领导职务的科技人员，是科技成果主要完成人或者对科技成果转化做出重要贡献的，按照国家有关规定获得奖励和报酬，并实行公开公示制度。
单类引用要求核对
-/
def check_832c2986d018_13 : Rule :=
  ⟨"在政府设立的研发机构、高等院校及其所属的具有法人资格的单位担任领导职务的科技人员，是科技成果主要完成人或者对科技成果转化做出重要贡献的，", "按照国家有关规定", .national, none, "获得奖励和报酬，并实行公开公示制度"⟩
theorem rule_832c2986d018_13 (e : Evidence) :
    review check_832c2986d018_13 e = .conforms ↔ aligned check_832c2986d018_13 e :=
  aligned_iff check_832c2986d018_13 e
example : tests check_832c2986d018_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第三十一条（节选）　本市按照国家规定实行社会体育指导员制度。
单类引用要求核对
-/
def check_a0ef8dd9b933_31 : Rule :=
  ⟨"本市", "按照国家规定", .national, none, "实行社会体育指导员制度"⟩
theorem rule_a0ef8dd9b933_31 (e : Evidence) :
    review check_a0ef8dd9b933_31 e = .conforms ↔ aligned check_a0ef8dd9b933_31 e :=
  aligned_iff check_a0ef8dd9b933_31 e
example : tests check_a0ef8dd9b933_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第四十条（节选）　行政机关及其工作人员在全民健身工作中存在不履行、违法履行、不当履行职责行为的，按照国家和本市有关规定对直接负责的主管人员和其他直接责任人员给予行政问责和行政处分。
两类引用要求核对
-/
def check_a0ef8dd9b933_40 : Rule :=
  ⟨"行政机关及其工作人员在全民健身工作中存在不履行、违法履行、不当履行职责行为的，", "按照国家和本市有关规定", .national, (some .municipal), "对直接负责的主管人员和其他直接责任人员给予行政问责和行政处分"⟩
theorem rule_a0ef8dd9b933_40 (e : Evidence) :
    review check_a0ef8dd9b933_40 e = .conforms ↔ aligned check_a0ef8dd9b933_40 e :=
  aligned_iff check_a0ef8dd9b933_40 e
example : tests check_a0ef8dd9b933_40 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第十六条（节选）　本市按照国家有关规定有序建设抽水蓄能电站项目。
单类引用要求核对
-/
def check_b70f2588d1a3_16 : Rule :=
  ⟨"本市", "按照国家有关规定", .national, none, "有序建设抽水蓄能电站项目"⟩
theorem rule_b70f2588d1a3_16 (e : Evidence) :
    review check_b70f2588d1a3_16 e = .conforms ↔ aligned check_b70f2588d1a3_16 e :=
  aligned_iff check_b70f2588d1a3_16 e
example : tests check_b70f2588d1a3_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第二十七条（节选）　重点用能单位、重点碳排放单位、绿色发展示范区、低碳园区应当按照国家有关规定提升可再生能源消费水平。
单类引用要求核对
-/
def check_b70f2588d1a3_27 : Rule :=
  ⟨"重点用能单位、重点碳排放单位、绿色发展示范区、低碳园区应当", "按照国家有关规定", .national, none, "提升可再生能源消费水平"⟩
theorem rule_b70f2588d1a3_27 (e : Evidence) :
    review check_b70f2588d1a3_27 e = .conforms ↔ aligned check_b70f2588d1a3_27 e :=
  aligned_iff check_b70f2588d1a3_27 e
example : tests check_b70f2588d1a3_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第十三条（节选）　有效期届满需要延续的，或者司法鉴定机构需要变更司法鉴定业务范围、司法鉴定人需要变更执业类别的，按照国家有关规定办理。
单类引用要求核对
-/
def check_366595abd7c7_13 : Rule :=
  ⟨"有效期届满需要延续的，或者司法鉴定机构需要变更司法鉴定业务范围、司法鉴定人需要变更执业类别的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_366595abd7c7_13 (e : Evidence) :
    review check_366595abd7c7_13 e = .conforms ↔ aligned check_366595abd7c7_13 e :=
  aligned_iff check_366595abd7c7_13 e
example : tests check_366595abd7c7_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第三十八条（节选）　土壤污染状况调查报告及土壤污染风险评估报告的评审，按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_d51425112e1d_38 : Rule :=
  ⟨"土壤污染状况调查报告及土壤污染风险评估报告的评审，", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_d51425112e1d_38 (e : Evidence) :
    review check_d51425112e1d_38 e = .conforms ↔ aligned check_d51425112e1d_38 e :=
  aligned_iff check_d51425112e1d_38 e
example : tests check_d51425112e1d_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第三十八条（节选）　市、区人民政府按照国家有关规定承担地方金融风险防范处置属地责任，建立健全防范和处置地方金融风险的制度机制，组织、指导、协调相关部门开展违法违规金融活动的监测预警、风险防范和化解处置等。
单类引用要求核对
-/
def check_29dd9e4fd8af_38 : Rule :=
  ⟨"市、区人民政府", "按照国家有关规定", .national, none, "承担地方金融风险防范处置属地责任，建立健全防范和处置地方金融风险的制度机制，组织、指导、协调相关部门开展违法违规金融活动的监测预警、风险防范和化解处置等"⟩
theorem rule_29dd9e4fd8af_38 (e : Evidence) :
    review check_29dd9e4fd8af_38 e = .conforms ↔ aligned check_29dd9e4fd8af_38 e :=
  aligned_iff check_29dd9e4fd8af_38 e
example : tests check_29dd9e4fd8af_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第二十八条（节选）　本市行政区域内中外合作举办学前教育机构或者举办招收外籍人员子女的学前教育机构，按照国家及本市的有关规定办理。
两类引用要求核对
-/
def check_6d5ae69b36cc_28 : Rule :=
  ⟨"本市行政区域内中外合作举办学前教育机构或者举办招收外籍人员子女的学前教育机构，", "按照国家及本市的有关规定", .national, (some .municipal), "办理"⟩
theorem rule_6d5ae69b36cc_28 (e : Evidence) :
    review check_6d5ae69b36cc_28 e = .conforms ↔ aligned check_6d5ae69b36cc_28 e :=
  aligned_iff check_6d5ae69b36cc_28 e
example : tests check_6d5ae69b36cc_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第二条（节选）　本市各级人民代表大会代表依照法律规定选举产生，是本市各级国家权力机关组成人员。
单类引用要求核对
-/
def check_c2c574d595ee_2 : Rule :=
  ⟨"本市各级人民代表大会代表", "依照法律规定", .laws, none, "选举产生，是本市各级国家权力机关组成人员"⟩
theorem rule_c2c574d595ee_2 (e : Evidence) :
    review check_c2c574d595ee_2 e = .conforms ↔ aligned check_c2c574d595ee_2 e :=
  aligned_iff check_c2c574d595ee_2 e
example : tests check_c2c574d595ee_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第五条（节选）　市基层群众自治指导监督部门按照国家和本市规定，组织拟订本市居民委员会规范化建设和社区工作事项准入等方面的政策。
两类引用要求核对
-/
def check_d951e40849cc_5 : Rule :=
  ⟨"市基层群众自治指导监督部门", "按照国家和本市规定", .national, (some .municipal), "组织拟订本市居民委员会规范化建设和社区工作事项准入等方面的政策"⟩
theorem rule_d951e40849cc_5 (e : Evidence) :
    review check_d951e40849cc_5 e = .conforms ↔ aligned check_d951e40849cc_5 e :=
  aligned_iff check_d951e40849cc_5 e
example : tests check_d951e40849cc_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第七条（节选）　对在居民自治工作中做出突出贡献的组织和个人，按照国家有关规定给予表彰、奖励。
单类引用要求核对
-/
def check_d951e40849cc_7 : Rule :=
  ⟨"对在居民自治工作中做出突出贡献的组织和个人，", "按照国家有关规定", .national, none, "给予表彰、奖励"⟩
theorem rule_d951e40849cc_7 (e : Evidence) :
    review check_d951e40849cc_7 e = .conforms ↔ aligned check_d951e40849cc_7 e :=
  aligned_iff check_d951e40849cc_7 e
example : tests check_d951e40849cc_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第三十三条（节选）　居民委员会的日常运转经费、成员报酬按照本市规定予以保障。
单类引用要求核对
-/
def check_d951e40849cc_33 : Rule :=
  ⟨"居民委员会的日常运转经费、成员报酬", "按照本市规定", .municipal, none, "予以保障"⟩
theorem rule_d951e40849cc_33 (e : Evidence) :
    review check_d951e40849cc_33 e = .conforms ↔ aligned check_d951e40849cc_33 e :=
  aligned_iff check_d951e40849cc_33 e
example : tests check_d951e40849cc_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第五条（节选）　工会依照法律规定通过职工代表大会或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督，保障职工民主权利的实现。
单类引用要求核对
-/
def check_b6dee3f2f244_5 : Rule :=
  ⟨"工会", "依照法律规定", .laws, none, "通过职工代表大会或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督，保障职工民主权利的实现"⟩
theorem rule_b6dee3f2f244_5 (e : Evidence) :
    review check_b6dee3f2f244_5 e = .conforms ↔ aligned check_b6dee3f2f244_5 e :=
  aligned_iff check_b6dee3f2f244_5 e
example : tests check_b6dee3f2f244_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第四十五条（节选）　企业、事业单位、社会组织拨缴的工会经费按照国家和本市有关规定执行，在税前列支。
两类引用要求核对
-/
def check_b6dee3f2f244_45 : Rule :=
  ⟨"企业、事业单位、社会组织拨缴的工会经费", "按照国家和本市有关规定", .national, (some .municipal), "执行，在税前列支"⟩
theorem rule_b6dee3f2f244_45 (e : Evidence) :
    review check_b6dee3f2f244_45 e = .conforms ↔ aligned check_b6dee3f2f244_45 e :=
  aligned_iff check_b6dee3f2f244_45 e
example : tests check_b6dee3f2f244_45 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第八条（节选）　归侨、侨眷境外亲友捐赠的物资用于国内公益事业的，依照法律、行政法规的规定减征或者免征关税和进口环节的增值税。
两类引用要求核对
-/
def check_5a30ec14cc75_8 : Rule :=
  ⟨"归侨、侨眷境外亲友捐赠的物资用于国内公益事业的，", "依照法律、行政法规的规定", .laws, (some .administrative), "减征或者免征关税和进口环节的增值税"⟩
theorem rule_5a30ec14cc75_8 (e : Evidence) :
    review check_5a30ec14cc75_8 e = .conforms ↔ aligned check_5a30ec14cc75_8 e :=
  aligned_iff check_5a30ec14cc75_8 e
example : tests check_5a30ec14cc75_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第十五条（节选）　华侨学生要求来本市上中小学的，由其常住户口在本市的监护人提出申请，有关部门按照国家和本市的规定办理手续。
两类引用要求核对
-/
def check_5a30ec14cc75_15 : Rule :=
  ⟨"华侨学生要求来本市上中小学的，由其常住户口在本市的监护人提出申请，有关部门", "按照国家和本市的规定", .national, (some .municipal), "办理手续"⟩
theorem rule_5a30ec14cc75_15 (e : Evidence) :
    review check_5a30ec14cc75_15 e = .conforms ↔ aligned check_5a30ec14cc75_15 e :=
  aligned_iff check_5a30ec14cc75_15 e
example : tests check_5a30ec14cc75_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第十七条（节选）　归侨、侨眷申请自费出国留学，其所在单位或者院校应当在该申请人取得留学国家入境签证后，按照国家以及本市规定为其办理离职或者离校手续。
两类引用要求核对
-/
def check_5a30ec14cc75_17 : Rule :=
  ⟨"归侨、侨眷申请自费出国留学，其所在单位或者院校应当在该申请人取得留学国家入境签证后，", "按照国家以及本市规定", .national, (some .municipal), "为其办理离职或者离校手续"⟩
theorem rule_5a30ec14cc75_17 (e : Evidence) :
    review check_5a30ec14cc75_17 e = .conforms ↔ aligned check_5a30ec14cc75_17 e :=
  aligned_iff check_5a30ec14cc75_17 e
example : tests check_5a30ec14cc75_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第五条（节选）　市基层群众自治指导监督部门按照国家和本市规定，组织拟订本市村民委员会规范化建设和村工作事项准入等方面的政策。
两类引用要求核对
-/
def check_7a1c3c943ebe_5 : Rule :=
  ⟨"市基层群众自治指导监督部门", "按照国家和本市规定", .national, (some .municipal), "组织拟订本市村民委员会规范化建设和村工作事项准入等方面的政策"⟩
theorem rule_7a1c3c943ebe_5 (e : Evidence) :
    review check_7a1c3c943ebe_5 e = .conforms ↔ aligned check_7a1c3c943ebe_5 e :=
  aligned_iff check_7a1c3c943ebe_5 e
example : tests check_7a1c3c943ebe_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第七条（节选）　对在村民自治工作中做出突出贡献的组织和个人，按照国家有关规定给予表彰、奖励。
单类引用要求核对
-/
def check_7a1c3c943ebe_7 : Rule :=
  ⟨"对在村民自治工作中做出突出贡献的组织和个人，", "按照国家有关规定", .national, none, "给予表彰、奖励"⟩
theorem rule_7a1c3c943ebe_7 (e : Evidence) :
    review check_7a1c3c943ebe_7 e = .conforms ↔ aligned check_7a1c3c943ebe_7 e :=
  aligned_iff check_7a1c3c943ebe_7 e
example : tests check_7a1c3c943ebe_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第三十六条（节选）　村民委员会成员的任期和离任经济责任审计，由区人民政府农业农村部门、财政部门或者乡、民族乡、镇人民政府负责组织，审计结果应当按照国家和本市规定及时公布。
两类引用要求核对
-/
def check_7a1c3c943ebe_36 : Rule :=
  ⟨"村民委员会成员的任期和离任经济责任审计，由区人民政府农业农村部门、财政部门或者乡、民族乡、镇人民政府负责组织，审计结果应当", "按照国家和本市规定", .national, (some .municipal), "及时公布"⟩
theorem rule_7a1c3c943ebe_36 (e : Evidence) :
    review check_7a1c3c943ebe_36 e = .conforms ↔ aligned check_7a1c3c943ebe_36 e :=
  aligned_iff check_7a1c3c943ebe_36 e
example : tests check_7a1c3c943ebe_36 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第二十一条（节选）　国有企业和事业单位资产转让时，按照国家有关规定转让档案。
单类引用要求核对
-/
def check_0a6927abf77a_21 : Rule :=
  ⟨"国有企业和事业单位资产转让时，", "按照国家有关规定", .national, none, "转让档案"⟩
theorem rule_0a6927abf77a_21 (e : Evidence) :
    review check_0a6927abf77a_21 e = .conforms ↔ aligned check_0a6927abf77a_21 e :=
  aligned_iff check_0a6927abf77a_21 e
example : tests check_0a6927abf77a_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第四十一条（节选）　在工商行政管理部门登记注册的经营性的民办培训机构的管理，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_637859406bb9_41 : Rule :=
  ⟨"在工商行政管理部门登记注册的经营性的民办培训机构的管理，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_637859406bb9_41 (e : Evidence) :
    review check_637859406bb9_41 e = .conforms ↔ aligned check_637859406bb9_41 e :=
  aligned_iff check_637859406bb9_41 e
example : tests check_637859406bb9_41 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第二十六条（节选）　使用再生水的，按照国家和本市有关规定享受优惠政策。
两类引用要求核对
-/
def check_2799126a165f_26 : Rule :=
  ⟨"使用再生水的，", "按照国家和本市有关规定", .national, (some .municipal), "享受优惠政策"⟩
theorem rule_2799126a165f_26 (e : Evidence) :
    review check_2799126a165f_26 e = .conforms ↔ aligned check_2799126a165f_26 e :=
  aligned_iff check_2799126a165f_26 e
example : tests check_2799126a165f_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
原文节选
第九条（节选）　红十字会兴办的与其宗旨相符的社会福利事业，按照国家有关规定享受减税、免税待遇，有关行政管理部门减收、免收管理费。
单类引用要求核对
-/
def check_660db7bdec4b_9 : Rule :=
  ⟨"红十字会兴办的与其宗旨相符的社会福利事业，", "按照国家有关规定", .national, none, "享受减税、免税待遇，有关行政管理部门减收、免收管理费"⟩
theorem rule_660db7bdec4b_9 (e : Evidence) :
    review check_660db7bdec4b_9 e = .conforms ↔ aligned check_660db7bdec4b_9 e :=
  aligned_iff check_660db7bdec4b_9 e
example : tests check_660db7bdec4b_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
原文节选
第十条（节选）　红十字会接受境外援助或者捐赠的物资、设备，海关按照国家规定优先办理有关手续，并依法给予减免税待遇。
单类引用要求核对
-/
def check_660db7bdec4b_10 : Rule :=
  ⟨"红十字会接受境外援助或者捐赠的物资、设备，海关", "按照国家规定", .national, none, "优先办理有关手续，并依法给予减免税待遇"⟩
theorem rule_660db7bdec4b_10 (e : Evidence) :
    review check_660db7bdec4b_10 e = .conforms ↔ aligned check_660db7bdec4b_10 e :=
  aligned_iff check_660db7bdec4b_10 e
example : tests check_660db7bdec4b_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第十六条（节选）　市场监督管理部门按照国家规定对高耗能特种设备的设计、制造、安装、改造、维修、使用及检验检测实行节能审查和监管。
单类引用要求核对
-/
def check_5f0023bddd78_16 : Rule :=
  ⟨"市场监督管理部门", "按照国家规定", .national, none, "对高耗能特种设备的设计、制造、安装、改造、维修、使用及检验检测实行节能审查和监管"⟩
theorem rule_5f0023bddd78_16 (e : Evidence) :
    review check_5f0023bddd78_16 e = .conforms ↔ aligned check_5f0023bddd78_16 e :=
  aligned_iff check_5f0023bddd78_16 e
example : tests check_5f0023bddd78_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第三十五条（节选）　农民对住宅实施节能保温改造的，按照本市有关规定给予政策性资金扶持。
单类引用要求核对
-/
def check_5f0023bddd78_35 : Rule :=
  ⟨"农民对住宅实施节能保温改造的，", "按照本市有关规定", .municipal, none, "给予政策性资金扶持"⟩
theorem rule_5f0023bddd78_35 (e : Evidence) :
    review check_5f0023bddd78_35 e = .conforms ↔ aligned check_5f0023bddd78_35 e :=
  aligned_iff check_5f0023bddd78_35 e
example : tests check_5f0023bddd78_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第四十六条（节选）　公共机构和大型公共建筑的能源消耗情况按照国家有关规定向社会公布。
单类引用要求核对
-/
def check_5f0023bddd78_46 : Rule :=
  ⟨"公共机构和大型公共建筑的能源消耗情况", "按照国家有关规定", .national, none, "向社会公布"⟩
theorem rule_5f0023bddd78_46 (e : Evidence) :
    review check_5f0023bddd78_46 e = .conforms ↔ aligned check_5f0023bddd78_46 e :=
  aligned_iff check_5f0023bddd78_46 e
example : tests check_5f0023bddd78_46 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第四十七条（节选）　市发展改革部门按照国家规定加强对重点用能单位的节能管理，并于每年6月底前会同统计部门向社会公布全市重点用能单位的能源利用状况。
单类引用要求核对
-/
def check_5f0023bddd78_47 : Rule :=
  ⟨"市发展改革部门", "按照国家规定", .national, none, "加强对重点用能单位的节能管理，并于每年6月底前会同统计部门向社会公布全市重点用能单位的能源利用状况"⟩
theorem rule_5f0023bddd78_47 (e : Evidence) :
    review check_5f0023bddd78_47 e = .conforms ↔ aligned check_5f0023bddd78_47 e :=
  aligned_iff check_5f0023bddd78_47 e
example : tests check_5f0023bddd78_47 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第十七条（节选）　本市各级人民政府及其有关部门对国家和本市认定的民族贸易、民族用品企业，以少数民族为主要服务对象的饮食、副食经营单位和食品生产、加工企业，按照国家和本市有关规定给予税收、信贷、财政等方面的扶持。
两类引用要求核对
-/
def check_3a418b23f3a3_17 : Rule :=
  ⟨"本市各级人民政府及其有关部门对国家和本市认定的民族贸易、民族用品企业，以少数民族为主要服务对象的饮食、副食经营单位和食品生产、加工企业，", "按照国家和本市有关规定", .national, (some .municipal), "给予税收、信贷、财政等方面的扶持"⟩
theorem rule_3a418b23f3a3_17 (e : Evidence) :
    review check_3a418b23f3a3_17 e = .conforms ↔ aligned check_3a418b23f3a3_17 e :=
  aligned_iff check_3a418b23f3a3_17 e
example : tests check_3a418b23f3a3_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第三十三条（节选）　少数民族职工参加本民族重大节日活动，应当按照国家有关规定放假，并照发工资。
单类引用要求核对
-/
def check_3a418b23f3a3_33 : Rule :=
  ⟨"少数民族职工参加本民族重大节日活动，应当", "按照国家有关规定", .national, none, "放假，并照发工资"⟩
theorem rule_3a418b23f3a3_33 (e : Evidence) :
    review check_3a418b23f3a3_33 e = .conforms ↔ aligned check_3a418b23f3a3_33 e :=
  aligned_iff check_3a418b23f3a3_33 e
example : tests check_3a418b23f3a3_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市就业援助规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
原文节选
第十四条（节选）　免费为就业困难人员提供职业介绍、职业指导等服务的职业中介机构，按照国家和本市有关规定享受职业介绍补贴。
两类引用要求核对
-/
def check_41920b4784ac_14 : Rule :=
  ⟨"免费为就业困难人员提供职业介绍、职业指导等服务的职业中介机构，", "按照国家和本市有关规定", .national, (some .municipal), "享受职业介绍补贴"⟩
theorem rule_41920b4784ac_14 (e : Evidence) :
    review check_41920b4784ac_14 e = .conforms ↔ aligned check_41920b4784ac_14 e :=
  aligned_iff check_41920b4784ac_14 e
example : tests check_41920b4784ac_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第二十七条（节选）　奖励费用按照国家和本市有关规定列支，凭技术合同登记机构的登记证明和本单位出具的证明到单位基本账户银行提取现金。
两类引用要求核对
-/
def check_c045ca4c6261_27 : Rule :=
  ⟨"奖励费用", "按照国家和本市有关规定", .national, (some .municipal), "列支，凭技术合同登记机构的登记证明和本单位出具的证明到单位基本账户银行提取现金"⟩
theorem rule_c045ca4c6261_27 (e : Evidence) :
    review check_c045ca4c6261_27 e = .conforms ↔ aligned check_c045ca4c6261_27 e :=
  aligned_iff check_c045ca4c6261_27 e
example : tests check_c045ca4c6261_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第二十八条（节选）　企业单位支付的技术价款、报酬、使用费或者佣金，可以按照国家有关规定摊入成本。
单类引用要求核对
-/
def check_c045ca4c6261_28 : Rule :=
  ⟨"企业单位支付的技术价款、报酬、使用费或者佣金，可以", "按照国家有关规定", .national, none, "摊入成本"⟩
theorem rule_c045ca4c6261_28 (e : Evidence) :
    review check_c045ca4c6261_28 e = .conforms ↔ aligned check_c045ca4c6261_28 e :=
  aligned_iff check_c045ca4c6261_28 e
example : tests check_c045ca4c6261_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第三十条（节选）　按照国家和本市有关规定实行免费开放的城市公园、博物馆、纪念馆等，由旅游行政部门向社会公示。
两类引用要求核对
-/
def check_4c578a87a59e_30 : Rule :=
  ⟨"", "按照国家和本市有关规定", .national, (some .municipal), "实行免费开放的城市公园、博物馆、纪念馆等，由旅游行政部门向社会公示"⟩
theorem rule_4c578a87a59e_30 (e : Evidence) :
    review check_4c578a87a59e_30 e = .conforms ↔ aligned check_4c578a87a59e_30 e :=
  aligned_iff check_4c578a87a59e_30 e
example : tests check_4c578a87a59e_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第四十三条（节选）　对利用胡同资源开展人力客运三轮车胡同游活动，实行特许经营的，依照本市有关规定执行。
单类引用要求核对
-/
def check_4c578a87a59e_43 : Rule :=
  ⟨"对利用胡同资源开展人力客运三轮车胡同游活动，实行特许经营的，", "依照本市有关规定", .municipal, none, "执行"⟩
theorem rule_4c578a87a59e_43 (e : Evidence) :
    review check_4c578a87a59e_43 e = .conforms ↔ aligned check_4c578a87a59e_43 e :=
  aligned_iff check_4c578a87a59e_43 e
example : tests check_4c578a87a59e_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第九条（节选）　对保护未成年人有显著成绩和突出贡献的组织和个人，按照国家和本市有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_1885527c062b_9 : Rule :=
  ⟨"对保护未成年人有显著成绩和突出贡献的组织和个人，", "按照国家和本市有关规定", .national, (some .municipal), "给予表彰和奖励"⟩
theorem rule_1885527c062b_9 (e : Evidence) :
    review check_1885527c062b_9 e = .conforms ↔ aligned check_1885527c062b_9 e :=
  aligned_iff check_1885527c062b_9 e
example : tests check_1885527c062b_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第六条（节选）　殡仪馆、火葬场、骨灰堂、殡仪服务站等殡葬设施的规划、建设，依照国家有关规定执行。
单类引用要求核对
-/
def check_fcc798a40ffb_6 : Rule :=
  ⟨"殡仪馆、火葬场、骨灰堂、殡仪服务站等殡葬设施的规划、建设，", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_fcc798a40ffb_6 (e : Evidence) :
    review check_fcc798a40ffb_6 e = .conforms ↔ aligned check_fcc798a40ffb_6 e :=
  aligned_iff check_fcc798a40ffb_6 e
example : tests check_fcc798a40ffb_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第十八条（节选）　建立公墓必须依照法律、法规的规定到规划国土部门办理用地审批手续。
两类引用要求核对
-/
def check_fcc798a40ffb_18 : Rule :=
  ⟨"建立公墓必须", "依照法律、法规的规定", .laws, (some .regulations), "到规划国土部门办理用地审批手续"⟩
theorem rule_fcc798a40ffb_18 (e : Evidence) :
    review check_fcc798a40ffb_18 e = .conforms ↔ aligned check_fcc798a40ffb_18 e :=
  aligned_iff check_fcc798a40ffb_18 e
example : tests check_fcc798a40ffb_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第四十条（节选）　华侨、香港特别行政区居民、澳门特别行政区居民和台湾同胞以及外国人的殡葬事宜，按照国家有关规定执行。
单类引用要求核对
-/
def check_fcc798a40ffb_40 : Rule :=
  ⟨"华侨、香港特别行政区居民、澳门特别行政区居民和台湾同胞以及外国人的殡葬事宜，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_fcc798a40ffb_40 (e : Evidence) :
    review check_fcc798a40ffb_40 e = .conforms ↔ aligned check_fcc798a40ffb_40 e :=
  aligned_iff check_fcc798a40ffb_40 e
example : tests check_fcc798a40ffb_40 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第二十八条（节选）　依法应当编制水土保持方案的生产建设项目，生产建设单位应当自行或者委托水土保持监测机构按照国家有关规定实施监测，并定期向水行政部门报送监测情况，同时报送土石方堆放、转运和综合利用等监测情况。
单类引用要求核对
-/
def check_59c897e1fced_28 : Rule :=
  ⟨"依法应当编制水土保持方案的生产建设项目，生产建设单位应当自行或者委托水土保持监测机构", "按照国家有关规定", .national, none, "实施监测，并定期向水行政部门报送监测情况，同时报送土石方堆放、转运和综合利用等监测情况"⟩
theorem rule_59c897e1fced_28 (e : Evidence) :
    review check_59c897e1fced_28 e = .conforms ↔ aligned check_59c897e1fced_28 e :=
  aligned_iff check_59c897e1fced_28 e
example : tests check_59c897e1fced_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第十八条（节选）　本市按照国家和本市有关规定实行排污许可。
两类引用要求核对
-/
def check_c07088b7d566_18 : Rule :=
  ⟨"本市", "按照国家和本市有关规定", .national, (some .municipal), "实行排污许可"⟩
theorem rule_c07088b7d566_18 (e : Evidence) :
    review check_c07088b7d566_18 e = .conforms ↔ aligned check_c07088b7d566_18 e :=
  aligned_iff check_c07088b7d566_18 e
example : tests check_c07088b7d566_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第十二条（节选）　见义勇为行为的认定，依照国家和本市有关规定执行。
两类引用要求核对
-/
def check_6e07009da71d_12 : Rule :=
  ⟨"见义勇为行为的认定，", "依照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_6e07009da71d_12 (e : Evidence) :
    review check_6e07009da71d_12 e = .conforms ↔ aligned check_6e07009da71d_12 e :=
  aligned_iff check_6e07009da71d_12 e
example : tests check_6e07009da71d_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第二十八条（节选）　受援人在接受法律援助过程中所涉及的诉讼费、公证费、鉴定费以及法律援助人员在办案中查阅档案资料、从事调查取证活动所涉及的相关费用，按照国家规定予以免收、减收或者缓收。
单类引用要求核对
-/
def check_6e07009da71d_28 : Rule :=
  ⟨"受援人在接受法律援助过程中所涉及的诉讼费、公证费、鉴定费以及法律援助人员在办案中查阅档案资料、从事调查取证活动所涉及的相关费用，", "按照国家规定", .national, none, "予以免收、减收或者缓收"⟩
theorem rule_6e07009da71d_28 (e : Evidence) :
    review check_6e07009da71d_28 e = .conforms ↔ aligned check_6e07009da71d_28 e :=
  aligned_iff check_6e07009da71d_28 e
example : tests check_6e07009da71d_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第二十一条（节选）　本市各级行政区域界线测绘，由市测绘行政主管部门按照国家和本市的有关规定进行。
两类引用要求核对
-/
def check_c48ba73bd3a9_21 : Rule :=
  ⟨"本市各级行政区域界线测绘，由市测绘行政主管部门", "按照国家和本市的有关规定", .national, (some .municipal), "进行"⟩
theorem rule_c48ba73bd3a9_21 (e : Evidence) :
    review check_c48ba73bd3a9_21 e = .conforms ↔ aligned check_c48ba73bd3a9_21 e :=
  aligned_iff check_c48ba73bd3a9_21 e
example : tests check_c48ba73bd3a9_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第十四条（节选）　本市统筹自然保护地体系建设，对自然保护地实行统一设置，分级管理、分区管控，并按照国家规定将自然保护地划入生态保护红线。
单类引用要求核对
-/
def check_3c0366df0d92_14 : Rule :=
  ⟨"本市统筹自然保护地体系建设，对自然保护地实行统一设置，分级管理、分区管控，并", "按照国家规定", .national, none, "将自然保护地划入生态保护红线"⟩
theorem rule_3c0366df0d92_14 (e : Evidence) :
    review check_3c0366df0d92_14 e = .conforms ↔ aligned check_3c0366df0d92_14 e :=
  aligned_iff check_3c0366df0d92_14 e
example : tests check_3c0366df0d92_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第五十一条（节选）　登记工作按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_0073d439641f_51 : Rule :=
  ⟨"登记工作", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_0073d439641f_51 (e : Evidence) :
    review check_0073d439641f_51 e = .conforms ↔ aligned check_0073d439641f_51 e :=
  aligned_iff check_0073d439641f_51 e
example : tests check_0073d439641f_51 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第四十七条（节选）　功能型无人车的测试和上路通行规范按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_ef82b6b0f7fb_47 : Rule :=
  ⟨"功能型无人车的测试和上路通行规范", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_ef82b6b0f7fb_47 (e : Evidence) :
    review check_ef82b6b0f7fb_47 e = .conforms ↔ aligned check_ef82b6b0f7fb_47 e :=
  aligned_iff check_ef82b6b0f7fb_47 e
example : tests check_ef82b6b0f7fb_47 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第四十七条（节选）　本市依照国家有关规定推进用水权改革，探索对公共供水管网内符合条件的用水户明晰用水权，依法进行交易。
单类引用要求核对
-/
def check_a06122e15e49_47 : Rule :=
  ⟨"本市", "依照国家有关规定", .national, none, "推进用水权改革，探索对公共供水管网内符合条件的用水户明晰用水权，依法进行交易"⟩
theorem rule_a06122e15e49_47 (e : Evidence) :
    review check_a06122e15e49_47 e = .conforms ↔ aligned check_a06122e15e49_47 e :=
  aligned_iff check_a06122e15e49_47 e
example : tests check_a06122e15e49_47 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第十九条（节选）　见义勇为人员按照本市相关规定，享有就业、入学、入伍等优先待遇。
单类引用要求核对
-/
def check_3a47361a5cba_19 : Rule :=
  ⟨"见义勇为人员", "按照本市相关规定", .municipal, none, "享有就业、入学、入伍等优先待遇"⟩
theorem rule_3a47361a5cba_19 (e : Evidence) :
    review check_3a47361a5cba_19 e = .conforms ↔ aligned check_3a47361a5cba_19 e :=
  aligned_iff check_3a47361a5cba_19 e
example : tests check_3a47361a5cba_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第二十四条（节选）　具有一定技术水平的代表性传承人，可以按照国家和本市有关规定申报专业技术职称。
两类引用要求核对
-/
def check_b5d83e6244aa_24 : Rule :=
  ⟨"具有一定技术水平的代表性传承人，可以", "按照国家和本市有关规定", .national, (some .municipal), "申报专业技术职称"⟩
theorem rule_b5d83e6244aa_24 (e : Evidence) :
    review check_b5d83e6244aa_24 e = .conforms ↔ aligned check_b5d83e6244aa_24 e :=
  aligned_iff check_b5d83e6244aa_24 e
example : tests check_b5d83e6244aa_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第十八条（节选）　开发区的企业解散或者破产，依照法律、法规的有关规定办理。
两类引用要求核对
-/
def check_a4db9d566f2a_18 : Rule :=
  ⟨"开发区的企业解散或者破产，", "依照法律、法规的有关规定", .laws, (some .regulations), "办理"⟩
theorem rule_a4db9d566f2a_18 (e : Evidence) :
    review check_a4db9d566f2a_18 e = .conforms ↔ aligned check_a4db9d566f2a_18 e :=
  aligned_iff check_a4db9d566f2a_18 e
example : tests check_a4db9d566f2a_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
