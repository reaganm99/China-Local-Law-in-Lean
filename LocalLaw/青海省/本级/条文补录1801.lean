import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第六条（节选）　省人民政府住房城乡建设、自然资源、生态环境、交通运输、水利、农业农村、林业草原、公安、市场监管、文化和旅游等部门以及青海湖景区所在地的各级人民政府，应当按照各自职责，依法做好青海湖景区保护和管理的相关工作。
依明示要求办理
-/
def check_ca7e241896f9_6 : Rule := ⟨"省人民政府住房城乡建设、自然资源、生态环境、交通运输、水利、农业农村、林业草原、公安、市场监管、文化和旅游等部门以及青海湖景区所在地的各级人民政府，", .instruction, "按照各自职责", "依法做好青海湖景区保护和管理的相关工作"⟩
theorem rule_ca7e241896f9_6 (e : Evidence) :
    review check_ca7e241896f9_6 e = .missing ↔ gap check_ca7e241896f9_6 e :=
  gap_iff check_ca7e241896f9_6 e
example : tests check_ca7e241896f9_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第二十六条（节选）　州、县人民政府应当根据普氏原羚的生活习性和分布状况，划定区域，
根据实际情况办理
-/
def check_4ca40e61779d_26 : Rule := ⟨"州、县人民政府", .circumstance, "根据普氏原羚的生活习性和分布状况", "划定区域"⟩
theorem rule_4ca40e61779d_26 (e : Evidence) :
    review check_4ca40e61779d_26 e = .missing ↔ gap check_4ca40e61779d_26 e :=
  gap_iff check_4ca40e61779d_26 e
example : tests check_4ca40e61779d_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第二十条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_e847b4816944_20 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_e847b4816944_20 (e : Evidence) :
    review check_e847b4816944_20 e = .missing ↔ gap check_e847b4816944_20 e :=
  gap_iff check_e847b4816944_20 e
example : tests check_e847b4816944_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第三十五条（节选）　有关机关、组织应当根据专门委员会的要求，派人说明情况。
依明示要求办理
-/
def check_e847b4816944_35 : Rule := ⟨"有关机关、组织", .instruction, "根据专门委员会的要求", "派人说明情况"⟩
theorem rule_e847b4816944_35 (e : Evidence) :
    review check_e847b4816944_35 e = .missing ↔ gap check_e847b4816944_35 e :=
  gap_iff check_e847b4816944_35 e
example : tests check_e847b4816944_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第十一条（节选）　生产、销售农业机械产品的单位和个人，应当按照国家有关规定，承担包修、包换、包退和零配件供应等售后服务责任。
依明示要求办理
-/
def check_1da674b2f354_11 : Rule := ⟨"生产、销售农业机械产品的单位和个人，", .instruction, "按照国家有关规定", "承担包修、包换、包退和零配件供应等售后服务责任"⟩
theorem rule_1da674b2f354_11 (e : Evidence) :
    review check_1da674b2f354_11 e = .missing ↔ gap check_1da674b2f354_11 e :=
  gap_iff check_1da674b2f354_11 e
example : tests check_1da674b2f354_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第十条（节选）　省、设区的市和自治州人民政府应当根据经济社会发展状况，建立司法鉴定管理、司法鉴定援助、司法鉴定行业重大专项和民族地区司法鉴定机构专项经费保障机制，
根据实际情况办理
-/
def check_10e746c3e530_10 : Rule := ⟨"省、设区的市和自治州人民政府", .circumstance, "根据经济社会发展状况", "建立司法鉴定管理、司法鉴定援助、司法鉴定行业重大专项和民族地区司法鉴定机构专项经费保障机制"⟩
theorem rule_10e746c3e530_10 (e : Evidence) :
    review check_10e746c3e530_10 e = .missing ↔ gap check_10e746c3e530_10 e :=
  gap_iff check_10e746c3e530_10 e
example : tests check_10e746c3e530_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第四条（节选）　生产经营单位应当根据法律法规规定和本单位生产经营活动的特点，建立健全全员安全生产责任制和安全生产规章制度，
根据实际情况办理
-/
def check_4a0c77326696_4 : Rule := ⟨"生产经营单位", .circumstance, "根据法律法规规定和本单位生产经营活动的特点", "建立健全全员安全生产责任制和安全生产规章制度"⟩
theorem rule_4a0c77326696_4 (e : Evidence) :
    review check_4a0c77326696_4 e = .missing ↔ gap check_4a0c77326696_4 e :=
  gap_iff check_4a0c77326696_4 e
example : tests check_4a0c77326696_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第四十三条（节选）　县级以上人民政府应急管理部门应当根据本行政区域安全生产状况，制定安全生产年度监督检查计划，
根据实际情况办理
-/
def check_4a0c77326696_43 : Rule := ⟨"县级以上人民政府应急管理部门", .circumstance, "根据本行政区域安全生产状况", "制定安全生产年度监督检查计划"⟩
theorem rule_4a0c77326696_43 (e : Evidence) :
    review check_4a0c77326696_43 e = .missing ↔ gap check_4a0c77326696_43 e :=
  gap_iff check_4a0c77326696_43 e
example : tests check_4a0c77326696_43 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第三十条（节选）　在城市、镇规划区内以出让方式提供国有土地使用权的，在国有土地使用权出让前，城市、县人民政府城乡规划主管部门应当依据控制性详细规划，提出出让地块的规划条件，
依明示要求办理
-/
def check_06da40a84176_30 : Rule := ⟨"在城市、镇规划区内以出让方式提供国有土地使用权的，在国有土地使用权出让前，城市、县人民政府城乡规划主管部门", .instruction, "依据控制性详细规划", "提出出让地块的规划条件"⟩
theorem rule_06da40a84176_30 (e : Evidence) :
    review check_06da40a84176_30 e = .missing ↔ gap check_06da40a84176_30 e :=
  gap_iff check_06da40a84176_30 e
example : tests check_06da40a84176_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第八条（节选）　县级以上人民政府水利、生态环境、自然资源、住房城乡建设、交通运输、农业农村、林业草原、公安、文化和旅游等河长制湖长制责任单位应当按照各自职责，依法做好河湖管理和保护工作。
依明示要求办理
-/
def check_64ca5f05315d_8 : Rule := ⟨"县级以上人民政府水利、生态环境、自然资源、住房城乡建设、交通运输、农业农村、林业草原、公安、文化和旅游等河长制湖长制责任单位", .instruction, "按照各自职责", "依法做好河湖管理和保护工作"⟩
theorem rule_64ca5f05315d_8 (e : Evidence) :
    review check_64ca5f05315d_8 e = .missing ↔ gap check_64ca5f05315d_8 e :=
  gap_iff check_64ca5f05315d_8 e
example : tests check_64ca5f05315d_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第三十三条（节选）　旅游景区应当按照规划、国家旅游景区质量等级标准，设置方便旅游者游览的配套服务设施以及公共卫生、环保配套设施；
依明示要求办理
-/
def check_6b7d01b36648_33 : Rule := ⟨"旅游景区", .instruction, "按照规划、国家旅游景区质量等级标准", "设置方便旅游者游览的配套服务设施以及公共卫生、环保配套设施"⟩
theorem rule_6b7d01b36648_33 (e : Evidence) :
    review check_6b7d01b36648_33 e = .missing ↔ gap check_6b7d01b36648_33 e :=
  gap_iff check_6b7d01b36648_33 e
example : tests check_6b7d01b36648_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第二十二条（节选）　档案馆应当根据经济社会发展需要，依法制定计划，
根据实际情况办理
-/
def check_fe9300b3a859_22 : Rule := ⟨"档案馆", .circumstance, "根据经济社会发展需要", "依法制定计划"⟩
theorem rule_fe9300b3a859_22 (e : Evidence) :
    review check_fe9300b3a859_22 e = .missing ↔ gap check_fe9300b3a859_22 e :=
  gap_iff check_fe9300b3a859_22 e
example : tests check_fe9300b3a859_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第十四条（节选）　驻场单位应当按照机场管理机构规定，负责做好其所使用土地范围内的道路、环境卫生、绿化等公共设施的建设、养护与维修工作。
依明示要求办理
-/
def check_a87929740bc3_14 : Rule := ⟨"驻场单位", .instruction, "按照机场管理机构规定", "负责做好其所使用土地范围内的道路、环境卫生、绿化等公共设施的建设、养护与维修工作"⟩
theorem rule_a87929740bc3_14 (e : Evidence) :
    review check_a87929740bc3_14 e = .missing ↔ gap check_a87929740bc3_14 e :=
  gap_iff check_a87929740bc3_14 e
example : tests check_a87929740bc3_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第三十六条（节选）　县级以上人民政府民政、公安、农业农村、林业草原、水利、卫生健康、自然资源、交通运输、住房城乡建设、教育等有关部门和电力、通信等有关单位应当按照相关预案和职责分工，做好相应的应急处置工作。
依明示要求办理
-/
def check_6da46b3c6fbf_36 : Rule := ⟨"县级以上人民政府民政、公安、农业农村、林业草原、水利、卫生健康、自然资源、交通运输、住房城乡建设、教育等有关部门和电力、通信等有关单位", .instruction, "按照相关预案和职责分工", "做好相应的应急处置工作"⟩
theorem rule_6da46b3c6fbf_36 (e : Evidence) :
    review check_6da46b3c6fbf_36 e = .missing ↔ gap check_6da46b3c6fbf_36 e :=
  gap_iff check_6da46b3c6fbf_36 e
example : tests check_6da46b3c6fbf_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第十一条（节选）　省人民政府应当根据国家和省水环境质量标准以及本省经济、技术条件，适时制定严于国家水污染物排放标准的湟水流域地方水污染物排放标准。
根据实际情况办理
-/
def check_886bc59cec07_11 : Rule := ⟨"省人民政府", .circumstance, "根据国家和省水环境质量标准以及本省经济、技术条件", "适时制定严于国家水污染物排放标准的湟水流域地方水污染物排放标准"⟩
theorem rule_886bc59cec07_11 (e : Evidence) :
    review check_886bc59cec07_11 e = .missing ↔ gap check_886bc59cec07_11 e :=
  gap_iff check_886bc59cec07_11 e
example : tests check_886bc59cec07_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第三十条（节选）　省人民政府水行政主管部门在调度湟水流域水资源时，应当根据湟水流域水文特征和水环境质量状况，统筹规划，
根据实际情况办理
-/
def check_886bc59cec07_30 : Rule := ⟨"省人民政府水行政主管部门在调度湟水流域水资源时，", .circumstance, "根据湟水流域水文特征和水环境质量状况", "统筹规划"⟩
theorem rule_886bc59cec07_30 (e : Evidence) :
    review check_886bc59cec07_30 e = .missing ↔ gap check_886bc59cec07_30 e :=
  gap_iff check_886bc59cec07_30 e
example : tests check_886bc59cec07_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第四十条（节选）　湟水流域县级以上人民政府住房城乡建设部门应当按照城镇污水处理设施建设规划，组织建设城镇污水管网和污水处理设施等环境保护基础设施，
依明示要求办理
-/
def check_886bc59cec07_40 : Rule := ⟨"湟水流域县级以上人民政府住房城乡建设部门", .instruction, "按照城镇污水处理设施建设规划", "组织建设城镇污水管网和污水处理设施等环境保护基础设施"⟩
theorem rule_886bc59cec07_40 (e : Evidence) :
    review check_886bc59cec07_40 e = .missing ↔ gap check_886bc59cec07_40 e :=
  gap_iff check_886bc59cec07_40 e
example : tests check_886bc59cec07_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第十二条（节选）　工会、共青团、妇联、科协、工商联、文联、残联等社会团体应当结合各自工作对象的特点，积极开展社会科学普及活动。
结合特定情况办理
-/
def check_5d4de8d3b67a_12 : Rule := ⟨"工会、共青团、妇联、科协、工商联、文联、残联等社会团体", .consider, "结合各自工作对象的特点", "积极开展社会科学普及活动"⟩
theorem rule_5d4de8d3b67a_12 (e : Evidence) :
    review check_5d4de8d3b67a_12 e = .missing ↔ gap check_5d4de8d3b67a_12 e :=
  gap_iff check_5d4de8d3b67a_12 e
example : tests check_5d4de8d3b67a_12 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第十六条（节选）　工会、共青团、妇联等团体应当结合各自工作对象的特点，组织开展禁毒宣传教育。
结合特定情况办理
-/
def check_dc3f6704bba5_16 : Rule := ⟨"工会、共青团、妇联等团体", .consider, "结合各自工作对象的特点", "组织开展禁毒宣传教育"⟩
theorem rule_dc3f6704bba5_16 (e : Evidence) :
    review check_dc3f6704bba5_16 e = .missing ↔ gap check_dc3f6704bba5_16 e :=
  gap_iff check_dc3f6704bba5_16 e
example : tests check_dc3f6704bba5_16 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第二十一条（节选）　公园、广场、商场、车站、机场、旅游景点等公共场所的经营管理者和医疗机构、体育场馆、影剧院等单位，应当根据各自的特点，开展面向公众的科普宣传。
根据实际情况办理
-/
def check_1c0ae4883950_21 : Rule := ⟨"公园、广场、商场、车站、机场、旅游景点等公共场所的经营管理者和医疗机构、体育场馆、影剧院等单位，", .circumstance, "根据各自的特点", "开展面向公众的科普宣传"⟩
theorem rule_1c0ae4883950_21 (e : Evidence) :
    review check_1c0ae4883950_21 e = .missing ↔ gap check_1c0ae4883950_21 e :=
  gap_iff check_1c0ae4883950_21 e
example : tests check_1c0ae4883950_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第十二条（节选）　水库大坝、特大桥梁、发射塔、城市轨道交通等重大建设工程应当按照国家有关规定，设置强震动监测设施。
依明示要求办理
-/
def check_53400582515a_12 : Rule := ⟨"水库大坝、特大桥梁、发射塔、城市轨道交通等重大建设工程", .instruction, "按照国家有关规定", "设置强震动监测设施"⟩
theorem rule_53400582515a_12 (e : Evidence) :
    review check_53400582515a_12 e = .missing ↔ gap check_53400582515a_12 e :=
  gap_iff check_53400582515a_12 e
example : tests check_53400582515a_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第三十三条（节选）　县级以上人民政府水行政、生态环境等主管部门和饮用水水源管理单位、供水单位应当按照各自职责建立、健全巡查制度，组织对饮用水水源保护区及相关设施进行巡查，
依明示要求办理
-/
def check_138ffd036f79_33 : Rule := ⟨"县级以上人民政府水行政、生态环境等主管部门和饮用水水源管理单位、供水单位", .instruction, "按照各自职责建立、健全巡查制度", "组织对饮用水水源保护区及相关设施进行巡查"⟩
theorem rule_138ffd036f79_33 (e : Evidence) :
    review check_138ffd036f79_33 e = .missing ↔ gap check_138ffd036f79_33 e :=
  gap_iff check_138ffd036f79_33 e
example : tests check_138ffd036f79_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第十八条（节选）　高速公路建设单位应当按照档案管理有关规定，收集、整理、保存工程资料，
依明示要求办理
-/
def check_32250ed8d37c_18 : Rule := ⟨"高速公路建设单位", .instruction, "按照档案管理有关规定", "收集、整理、保存工程资料"⟩
theorem rule_32250ed8d37c_18 (e : Evidence) :
    review check_32250ed8d37c_18 e = .missing ↔ gap check_32250ed8d37c_18 e :=
  gap_iff check_32250ed8d37c_18 e
example : tests check_32250ed8d37c_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
