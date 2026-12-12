import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第二十二条（节选）　从事专利研发活动实际发生的专利申请费、登记费、注册费、代理费、研发成果的检索和评议费用以及专利研发活动相关的其他直接费用，按照国家有关规定享受研发费用加计扣除优惠。
单类引用要求核对
-/
def check_732d5ae21aba_22 : Rule :=
  ⟨"从事专利研发活动实际发生的专利申请费、登记费、注册费、代理费、研发成果的检索和评议费用以及专利研发活动相关的其他直接费用，", "按照国家有关规定", .national, none, "享受研发费用加计扣除优惠"⟩
theorem rule_732d5ae21aba_22 (e : Evidence) :
    review check_732d5ae21aba_22 e = .conforms ↔ aligned check_732d5ae21aba_22 e :=
  aligned_iff check_732d5ae21aba_22 e
example : tests check_732d5ae21aba_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第二十二条（节选）　旗县级以上人民政府对在乌兰牧骑事业发展中做出突出贡献的组织和个人，按照国家和自治区有关规定予以表彰、奖励。
两类引用要求核对
-/
def check_72351ed1f65a_22 : Rule :=
  ⟨"旗县级以上人民政府对在乌兰牧骑事业发展中做出突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "予以表彰、奖励"⟩
theorem rule_72351ed1f65a_22 (e : Evidence) :
    review check_72351ed1f65a_22 e = .conforms ↔ aligned check_72351ed1f65a_22 e :=
  aligned_iff check_72351ed1f65a_22 e
example : tests check_72351ed1f65a_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第十条（节选）　旗县级以上人民政府按照国家和自治区有关规定，对在人工影响天气工作中做出突出贡献的组织和个人给予表彰或者奖励。
两类引用要求核对
-/
def check_7472505594c4_10 : Rule :=
  ⟨"旗县级以上人民政府", "按照国家和自治区有关规定", .national, (some .regional), "对在人工影响天气工作中做出突出贡献的组织和个人给予表彰或者奖励"⟩
theorem rule_7472505594c4_10 (e : Evidence) :
    review check_7472505594c4_10 e = .conforms ↔ aligned check_7472505594c4_10 e :=
  aligned_iff check_7472505594c4_10 e
example : tests check_7472505594c4_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第六十二条（节选）　对在人才发展促进工作中做出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_1ae0a7d47f2d_62 : Rule :=
  ⟨"对在人才发展促进工作中做出突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰和奖励"⟩
theorem rule_1ae0a7d47f2d_62 (e : Evidence) :
    review check_1ae0a7d47f2d_62 e = .conforms ↔ aligned check_1ae0a7d47f2d_62 e :=
  aligned_iff check_1ae0a7d47f2d_62 e
example : tests check_1ae0a7d47f2d_62 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第三十条（节选）　代表提出的议案经大会主席团决定不列入会议议程，代表改作建议、批评和意见提出的，按照相关地方性法规的规定执行。
单类引用要求核对
-/
def check_6e1a6b7767d7_30 : Rule :=
  ⟨"代表提出的议案经大会主席团决定不列入会议议程，代表改作建议、批评和意见提出的，", "按照相关地方性法规的规定", .localRegulations, none, "执行"⟩
theorem rule_6e1a6b7767d7_30 (e : Evidence) :
    review check_6e1a6b7767d7_30 e = .conforms ↔ aligned check_6e1a6b7767d7_30 e :=
  aligned_iff check_6e1a6b7767d7_30 e
example : tests check_6e1a6b7767d7_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第十七条（节选）　常务委员会依照法律规定，决定任免、任免、批准任免地方国家机关工作人员的职务；
单类引用要求核对
-/
def check_3f6593e7d9cb_17 : Rule :=
  ⟨"常务委员会", "依照法律规定", .laws, none, "决定任免、任免、批准任免地方国家机关工作人员的职务"⟩
theorem rule_3f6593e7d9cb_17 (e : Evidence) :
    review check_3f6593e7d9cb_17 e = .conforms ↔ aligned check_3f6593e7d9cb_17 e :=
  aligned_iff check_3f6593e7d9cb_17 e
example : tests check_3f6593e7d9cb_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第十四条（节选）　履行出资人职责的机构依照国家和自治区有关规定，确定其任命的国家出资企业管理者的薪酬标准。
两类引用要求核对
-/
def check_f2e590ff8ada_14 : Rule :=
  ⟨"履行出资人职责的机构", "依照国家和自治区有关规定", .national, (some .regional), "确定其任命的国家出资企业管理者的薪酬标准"⟩
theorem rule_f2e590ff8ada_14 (e : Evidence) :
    review check_f2e590ff8ada_14 e = .conforms ↔ aligned check_f2e590ff8ada_14 e :=
  aligned_iff check_f2e590ff8ada_14 e
example : tests check_f2e590ff8ada_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第十五条（节选）　履行出资人职责的机构依照国家和自治区有关规定，对其任命的国家出资企业管理者经营业绩进行年度考核和任期考核，并依据考核结果确定其奖惩。
两类引用要求核对
-/
def check_f2e590ff8ada_15 : Rule :=
  ⟨"履行出资人职责的机构", "依照国家和自治区有关规定", .national, (some .regional), "对其任命的国家出资企业管理者经营业绩进行年度考核和任期考核，并依据考核结果确定其奖惩"⟩
theorem rule_f2e590ff8ada_15 (e : Evidence) :
    review check_f2e590ff8ada_15 e = .conforms ↔ aligned check_f2e590ff8ada_15 e :=
  aligned_iff check_f2e590ff8ada_15 e
example : tests check_f2e590ff8ada_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第十六条（节选）　履行出资人职责的机构依照国家和自治区有关规定，负责企业国有资产的产权界定、产权登记、资产评估监督管理、清产核资、资产统计、综合评价等基础管理工作。
两类引用要求核对
-/
def check_f2e590ff8ada_16 : Rule :=
  ⟨"履行出资人职责的机构", "依照国家和自治区有关规定", .national, (some .regional), "负责企业国有资产的产权界定、产权登记、资产评估监督管理、清产核资、资产统计、综合评价等基础管理工作"⟩
theorem rule_f2e590ff8ada_16 (e : Evidence) :
    review check_f2e590ff8ada_16 e = .conforms ↔ aligned check_f2e590ff8ada_16 e :=
  aligned_iff check_f2e590ff8ada_16 e
example : tests check_f2e590ff8ada_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第二十三条（节选）　供销合作社及其所属企业事业单位设立、变更、终止后的财产处置，按照国家有关规定执行。
单类引用要求核对
-/
def check_a4a016223cd9_23 : Rule :=
  ⟨"供销合作社及其所属企业事业单位设立、变更、终止后的财产处置，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_a4a016223cd9_23 (e : Evidence) :
    review check_a4a016223cd9_23 e = .conforms ↔ aligned check_a4a016223cd9_23 e :=
  aligned_iff check_a4a016223cd9_23 e
example : tests check_a4a016223cd9_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第二十九条（节选）　供销合作社联合社全资、控股以及实际控制的企业按照国家有关规定享受支持国有企业改革发展的相关优惠政策。
单类引用要求核对
-/
def check_a4a016223cd9_29 : Rule :=
  ⟨"供销合作社联合社全资、控股以及实际控制的企业", "按照国家有关规定", .national, none, "享受支持国有企业改革发展的相关优惠政策"⟩
theorem rule_a4a016223cd9_29 (e : Evidence) :
    review check_a4a016223cd9_29 e = .conforms ↔ aligned check_a4a016223cd9_29 e :=
  aligned_iff check_a4a016223cd9_29 e
example : tests check_a4a016223cd9_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第八条（节选）　自治区所属国有企业、事业单位等应当按照国家和自治区有关规定，在资金、项目、人才、技术等方面对促进边境地区高质量发展给予支持。
两类引用要求核对
-/
def check_03e33d7493e5_8 : Rule :=
  ⟨"自治区所属国有企业、事业单位等应当", "按照国家和自治区有关规定", .national, (some .regional), "在资金、项目、人才、技术等方面对促进边境地区高质量发展给予支持"⟩
theorem rule_03e33d7493e5_8 (e : Evidence) :
    review check_03e33d7493e5_8 e = .conforms ↔ aligned check_03e33d7493e5_8 e :=
  aligned_iff check_03e33d7493e5_8 e
example : tests check_03e33d7493e5_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第七十条（节选）　旗县级以上人民政府对在促进边境地区高质量发展工作中作出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_03e33d7493e5_70 : Rule :=
  ⟨"旗县级以上人民政府对在促进边境地区高质量发展工作中作出突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰和奖励"⟩
theorem rule_03e33d7493e5_70 (e : Evidence) :
    review check_03e33d7493e5_70 e = .conforms ↔ aligned check_03e33d7493e5_70 e :=
  aligned_iff check_03e33d7493e5_70 e
example : tests check_03e33d7493e5_70 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第三十三条（节选）　需要相关部门批准的，按照国家和自治区有关规定办理。
两类引用要求核对
-/
def check_853764cc5acd_33 : Rule :=
  ⟨"需要相关部门批准的，", "按照国家和自治区有关规定", .national, (some .regional), "办理"⟩
theorem rule_853764cc5acd_33 (e : Evidence) :
    review check_853764cc5acd_33 e = .conforms ↔ aligned check_853764cc5acd_33 e :=
  aligned_iff check_853764cc5acd_33 e
example : tests check_853764cc5acd_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第六十二条（节选）　旗县级以上人民政府对在全方位建设模范自治区工作中做出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_930d1af38599_62 : Rule :=
  ⟨"旗县级以上人民政府对在全方位建设模范自治区工作中做出突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰和奖励"⟩
theorem rule_930d1af38599_62 (e : Evidence) :
    review check_930d1af38599_62 e = .conforms ↔ aligned check_930d1af38599_62 e :=
  aligned_iff check_930d1af38599_62 e
example : tests check_930d1af38599_62 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第四十条（节选）　职业社会体育指导员的管理工作按照国家和自治区的有关规定执行。
两类引用要求核对
-/
def check_1ed447b22618_40 : Rule :=
  ⟨"职业社会体育指导员的管理工作", "按照国家和自治区的有关规定", .national, (some .regional), "执行"⟩
theorem rule_1ed447b22618_40 (e : Evidence) :
    review check_1ed447b22618_40 e = .conforms ↔ aligned check_1ed447b22618_40 e :=
  aligned_iff check_1ed447b22618_40 e
example : tests check_1ed447b22618_40 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第十七条（节选）　公共图书馆可根据国家和自治区有关规定，对工作人员实行专业职务聘任制或者任命制，建立定期考核制度和在职岗位培训制度。
两类引用要求核对
-/
def check_f58708f0fc6f_17 : Rule :=
  ⟨"公共图书馆可", "根据国家和自治区有关规定", .national, (some .regional), "对工作人员实行专业职务聘任制或者任命制，建立定期考核制度和在职岗位培训制度"⟩
theorem rule_f58708f0fc6f_17 (e : Evidence) :
    review check_f58708f0fc6f_17 e = .conforms ↔ aligned check_f58708f0fc6f_17 e :=
  aligned_iff check_f58708f0fc6f_17 e
example : tests check_f58708f0fc6f_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第十八条（节选）　公共图书馆工作人员的劳动保护应当严格按照国家有关规定执行。
单类引用要求核对
-/
def check_f58708f0fc6f_18 : Rule :=
  ⟨"公共图书馆工作人员的劳动保护应当严格", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_f58708f0fc6f_18 (e : Evidence) :
    review check_f58708f0fc6f_18 e = .conforms ↔ aligned check_f58708f0fc6f_18 e :=
  aligned_iff check_f58708f0fc6f_18 e
example : tests check_f58708f0fc6f_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第十九条（节选）　对向公共图书馆捐赠资金、文献信息、设备或者有其他突出贡献的组织和个人，按照国家和自治区有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_f58708f0fc6f_19 : Rule :=
  ⟨"对向公共图书馆捐赠资金、文献信息、设备或者有其他突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰和奖励"⟩
theorem rule_f58708f0fc6f_19 (e : Evidence) :
    review check_f58708f0fc6f_19 e = .conforms ↔ aligned check_f58708f0fc6f_19 e :=
  aligned_iff check_f58708f0fc6f_19 e
example : tests check_f58708f0fc6f_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第八条（节选）　勘察、设计、施工、监理、检验检测等单位及其专业技术人员应当按照国家、自治区有关规定具备相应的从业条件。
两类引用要求核对
-/
def check_a1c634755d37_8 : Rule :=
  ⟨"勘察、设计、施工、监理、检验检测等单位及其专业技术人员应当", "按照国家、自治区有关规定", .national, (some .regional), "具备相应的从业条件"⟩
theorem rule_a1c634755d37_8 (e : Evidence) :
    review check_a1c634755d37_8 e = .conforms ↔ aligned check_a1c634755d37_8 e :=
  aligned_iff check_a1c634755d37_8 e
example : tests check_a1c634755d37_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第十一条（节选）　任何单位和个人均有权向交通运输主管部门投诉、举报有关公路工程质量的违法违规行为，交通运输主管部门应当按照国家、自治区有关规定予以受理，并将处理结果反馈投诉、举报人。
两类引用要求核对
-/
def check_a1c634755d37_11 : Rule :=
  ⟨"任何单位和个人均有权向交通运输主管部门投诉、举报有关公路工程质量的违法违规行为，交通运输主管部门应当", "按照国家、自治区有关规定", .national, (some .regional), "予以受理，并将处理结果反馈投诉、举报人"⟩
theorem rule_a1c634755d37_11 (e : Evidence) :
    review check_a1c634755d37_11 e = .conforms ↔ aligned check_a1c634755d37_11 e :=
  aligned_iff check_a1c634755d37_11 e
example : tests check_a1c634755d37_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第二十六条（节选）　各级人民政府对农牧业机械化科研技术机构以成果转化形式兴办的经济实体，以及农牧民个人、农村牧区经济组织从事农牧业机械化作业服务，按照国家规定给予政策优惠。
单类引用要求核对
-/
def check_f030eb92fbd2_26 : Rule :=
  ⟨"各级人民政府对农牧业机械化科研技术机构以成果转化形式兴办的经济实体，以及农牧民个人、农村牧区经济组织从事农牧业机械化作业服务，", "按照国家规定", .national, none, "给予政策优惠"⟩
theorem rule_f030eb92fbd2_26 (e : Evidence) :
    review check_f030eb92fbd2_26 e = .conforms ↔ aligned check_f030eb92fbd2_26 e :=
  aligned_iff check_f030eb92fbd2_26 e
example : tests check_f030eb92fbd2_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第四十三条（节选）　农牧业机械登记证书、号牌、行驶证、检验合格标志、驾驶证等牌证照，由自治区农机监理机构按照国家规定式样统一监制。
单类引用要求核对
-/
def check_f030eb92fbd2_43 : Rule :=
  ⟨"农牧业机械登记证书、号牌、行驶证、检验合格标志、驾驶证等牌证照，由自治区农机监理机构", "按照国家规定", .national, none, "式样统一监制"⟩
theorem rule_f030eb92fbd2_43 (e : Evidence) :
    review check_f030eb92fbd2_43 e = .conforms ↔ aligned check_f030eb92fbd2_43 e :=
  aligned_iff check_f030eb92fbd2_43 e
example : tests check_f030eb92fbd2_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第十一条（节选）　旗县级以上人民政府对在出生缺陷防治工作中做出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_196bc935b676_11 : Rule :=
  ⟨"旗县级以上人民政府对在出生缺陷防治工作中做出突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰、奖励"⟩
theorem rule_196bc935b676_11 (e : Evidence) :
    review check_196bc935b676_11 e = .conforms ↔ aligned check_196bc935b676_11 e :=
  aligned_iff check_196bc935b676_11 e
example : tests check_196bc935b676_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第四十九条（节选）　具体补偿标准按照国家和自治区有关规定执行。
两类引用要求核对
-/
def check_5ece0de69ede_49 : Rule :=
  ⟨"具体补偿标准", "按照国家和自治区有关规定", .national, (some .regional), "执行"⟩
theorem rule_5ece0de69ede_49 (e : Evidence) :
    review check_5ece0de69ede_49 e = .conforms ↔ aligned check_5ece0de69ede_49 e :=
  aligned_iff check_5ece0de69ede_49 e
example : tests check_5ece0de69ede_49 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第二十八条（节选）　因科学研究需要，必须进入核心区从事科学研究观测、调查活动的，应当于三十日前向保护区管理机构提交书面申请和活动计划，并按照国家有关规定办理审批手续。
单类引用要求核对
-/
def check_67ce7b90eb86_28 : Rule :=
  ⟨"因科学研究需要，必须进入核心区从事科学研究观测、调查活动的，应当于三十日前向保护区管理机构提交书面申请和活动计划，并", "按照国家有关规定", .national, none, "办理审批手续"⟩
theorem rule_67ce7b90eb86_28 (e : Evidence) :
    review check_67ce7b90eb86_28 e = .conforms ↔ aligned check_67ce7b90eb86_28 e :=
  aligned_iff check_67ce7b90eb86_28 e
example : tests check_67ce7b90eb86_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第三十七条（节选）　电器电子、机动车、铅蓄电池、动力电池、光伏发电专用蓄电池等产品的生产者应当按照国家规定，以自建或者委托等方式建立与产品销售量相匹配的废旧产品回收体系，并向社会公开，履行回收和利用责任。
单类引用要求核对
-/
def check_36263f3e8730_37 : Rule :=
  ⟨"电器电子、机动车、铅蓄电池、动力电池、光伏发电专用蓄电池等产品的生产者应当", "按照国家规定", .national, none, "以自建或者委托等方式建立与产品销售量相匹配的废旧产品回收体系，并向社会公开，履行回收和利用责任"⟩
theorem rule_36263f3e8730_37 (e : Evidence) :
    review check_36263f3e8730_37 e = .conforms ↔ aligned check_36263f3e8730_37 e :=
  aligned_iff check_36263f3e8730_37 e
example : tests check_36263f3e8730_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第六条（节选）　自治区分步、有序推行生活垃圾分类，具体区域和实施时间由自治区人民政府按照国家和自治区有关规定确定，并向社会公布。
两类引用要求核对
-/
def check_e14b1fca1121_6 : Rule :=
  ⟨"自治区分步、有序推行生活垃圾分类，具体区域和实施时间由自治区人民政府", "按照国家和自治区有关规定", .national, (some .regional), "确定，并向社会公布"⟩
theorem rule_e14b1fca1121_6 (e : Evidence) :
    review check_e14b1fca1121_6 e = .conforms ↔ aligned check_e14b1fca1121_6 e :=
  aligned_iff check_e14b1fca1121_6 e
example : tests check_e14b1fca1121_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第七条（节选）　核定房地产开发企业资质等级和办理升级的审批权限按照国家和自治区有关规定办理。
两类引用要求核对
-/
def check_d7887108c40f_7 : Rule :=
  ⟨"核定房地产开发企业资质等级和办理升级的审批权限", "按照国家和自治区有关规定", .national, (some .regional), "办理"⟩
theorem rule_d7887108c40f_7 (e : Evidence) :
    review check_d7887108c40f_7 e = .conforms ↔ aligned check_d7887108c40f_7 e :=
  aligned_iff check_d7887108c40f_7 e
example : tests check_d7887108c40f_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第十三条（节选）　自治区人民政府应当按照国家有关规定及时组织完成保护区勘界，保护区管理机构应当根据保护和管理需要及时设置保护区界碑界桩、电子标识或者电子围栏等界线标志。
单类引用要求核对
-/
def check_f312c8f03281_13 : Rule :=
  ⟨"自治区人民政府应当", "按照国家有关规定", .national, none, "及时组织完成保护区勘界，保护区管理机构应当根据保护和管理需要及时设置保护区界碑界桩、电子标识或者电子围栏等界线标志"⟩
theorem rule_f312c8f03281_13 (e : Evidence) :
    review check_f312c8f03281_13 e = .conforms ↔ aligned check_f312c8f03281_13 e :=
  aligned_iff check_f312c8f03281_13 e
example : tests check_f312c8f03281_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第九条（节选）　旗县级以上人民政府对在体育事业中做出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_35eaa63dfc74_9 : Rule :=
  ⟨"旗县级以上人民政府对在体育事业中做出突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰、奖励"⟩
theorem rule_35eaa63dfc74_9 (e : Evidence) :
    review check_35eaa63dfc74_9 e = .conforms ↔ aligned check_35eaa63dfc74_9 e :=
  aligned_iff check_35eaa63dfc74_9 e
example : tests check_35eaa63dfc74_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第十八条（节选）　体育技能培训教练员应当按照国家和自治区有关规定取得相应资格证书。
两类引用要求核对
-/
def check_35eaa63dfc74_18 : Rule :=
  ⟨"体育技能培训教练员应当", "按照国家和自治区有关规定", .national, (some .regional), "取得相应资格证书"⟩
theorem rule_35eaa63dfc74_18 (e : Evidence) :
    review check_35eaa63dfc74_18 e = .conforms ↔ aligned check_35eaa63dfc74_18 e :=
  aligned_iff check_35eaa63dfc74_18 e
example : tests check_35eaa63dfc74_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第三十五条（节选）　自治区对优秀运动员在落户、升学、就业、就医等方面，按照国家和自治区有关规定给予优待。
两类引用要求核对
-/
def check_35eaa63dfc74_35 : Rule :=
  ⟨"自治区对优秀运动员在落户、升学、就业、就医等方面，", "按照国家和自治区有关规定", .national, (some .regional), "给予优待"⟩
theorem rule_35eaa63dfc74_35 (e : Evidence) :
    review check_35eaa63dfc74_35 e = .conforms ↔ aligned check_35eaa63dfc74_35 e :=
  aligned_iff check_35eaa63dfc74_35 e
example : tests check_35eaa63dfc74_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第二条（节选）　自治区各级人民代表大会代表依照法律规定选举产生。
单类引用要求核对
-/
def check_527de15b9cc5_2 : Rule :=
  ⟨"自治区各级人民代表大会代表", "依照法律规定", .laws, none, "选举产生"⟩
theorem rule_527de15b9cc5_2 (e : Evidence) :
    review check_527de15b9cc5_2 e = .conforms ↔ aligned check_527de15b9cc5_2 e :=
  aligned_iff check_527de15b9cc5_2 e
example : tests check_527de15b9cc5_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第三十五条（节选）　土地承包经营权证的颁发、变更、收回、注销等具体程序按照国家有关规定办理。
单类引用要求核对
-/
def check_b4e427d19eb2_35 : Rule :=
  ⟨"土地承包经营权证的颁发、变更、收回、注销等具体程序", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_b4e427d19eb2_35 (e : Evidence) :
    review check_b4e427d19eb2_35 e = .conforms ↔ aligned check_b4e427d19eb2_35 e :=
  aligned_iff check_b4e427d19eb2_35 e
example : tests check_b4e427d19eb2_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第十六条（节选）　繁体字、异体字的保留和使用，按照国家有关规定执行。
单类引用要求核对
-/
def check_8b478eeaee30_16 : Rule :=
  ⟨"繁体字、异体字的保留和使用，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_8b478eeaee30_16 (e : Evidence) :
    review check_8b478eeaee30_16 e = .conforms ↔ aligned check_8b478eeaee30_16 e :=
  aligned_iff check_8b478eeaee30_16 e
example : tests check_8b478eeaee30_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第二十四条（节选）　涉及占用林地、草地的，应当按照相关法律、法规规定取得相关部门审核手续后，方可办理农用地转用审批手续。
两类引用要求核对
-/
def check_6e04ed47fe64_24 : Rule :=
  ⟨"涉及占用林地、草地的，应当", "按照相关法律、法规规定", .laws, (some .regulations), "取得相关部门审核手续后，方可办理农用地转用审批手续"⟩
theorem rule_6e04ed47fe64_24 (e : Evidence) :
    review check_6e04ed47fe64_24 e = .conforms ↔ aligned check_6e04ed47fe64_24 e :=
  aligned_iff check_6e04ed47fe64_24 e
example : tests check_6e04ed47fe64_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第三十六条（节选）　自治区保障妇女从事科学、技术、文学、艺术和其他专业活动的权利，在高层次人才发展计划、有关评奖、项目申报中，对符合条件的妇女，按照国家和自治区有关规定可以适当放宽年龄限制。
两类引用要求核对
-/
def check_f4b089e6a679_36 : Rule :=
  ⟨"自治区保障妇女从事科学、技术、文学、艺术和其他专业活动的权利，在高层次人才发展计划、有关评奖、项目申报中，对符合条件的妇女，", "按照国家和自治区有关规定", .national, (some .regional), "可以适当放宽年龄限制"⟩
theorem rule_f4b089e6a679_36 (e : Evidence) :
    review check_f4b089e6a679_36 e = .conforms ↔ aligned check_f4b089e6a679_36 e :=
  aligned_iff check_f4b089e6a679_36 e
example : tests check_f4b089e6a679_36 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第六条（节选）　工会依照法律规定通过职工代表大会或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督。
单类引用要求核对
-/
def check_f543a1a9dfc6_6 : Rule :=
  ⟨"工会", "依照法律规定", .laws, none, "通过职工代表大会或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督"⟩
theorem rule_f543a1a9dfc6_6 (e : Evidence) :
    review check_f543a1a9dfc6_6 e = .conforms ↔ aligned check_f543a1a9dfc6_6 e :=
  aligned_iff check_f543a1a9dfc6_6 e
example : tests check_f543a1a9dfc6_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第三十三条（节选）　国有企业职工代表大会是企业实行民主管理的基本形式，是职工行使民主管理权力的机构，依照法律规定行使职权。
单类引用要求核对
-/
def check_f543a1a9dfc6_33 : Rule :=
  ⟨"国有企业职工代表大会是企业实行民主管理的基本形式，是职工行使民主管理权力的机构，", "依照法律规定", .laws, none, "行使职权"⟩
theorem rule_f543a1a9dfc6_33 (e : Evidence) :
    review check_f543a1a9dfc6_33 e = .conforms ↔ aligned check_f543a1a9dfc6_33 e :=
  aligned_iff check_f543a1a9dfc6_33 e
example : tests check_f543a1a9dfc6_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第三十五条（节选）　本办法第三十三条、第三十四条规定以外的其他企业、事业单位、社会组织的工会委员会，依照法律规定组织职工通过职工代表大会或者其他与企业、事业单位、社会组织相适应的形式，参与企业、事业单位、社会组织民主管理。
单类引用要求核对
-/
def check_f543a1a9dfc6_35 : Rule :=
  ⟨"本办法第三十三条、第三十四条规定以外的其他企业、事业单位、社会组织的工会委员会，", "依照法律规定", .laws, none, "组织职工通过职工代表大会或者其他与企业、事业单位、社会组织相适应的形式，参与企业、事业单位、社会组织民主管理"⟩
theorem rule_f543a1a9dfc6_35 (e : Evidence) :
    review check_f543a1a9dfc6_35 e = .conforms ↔ aligned check_f543a1a9dfc6_35 e :=
  aligned_iff check_f543a1a9dfc6_35 e
example : tests check_f543a1a9dfc6_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第十七条（节选）　归侨、侨眷高级专业技术人员到自治区工作的，按照自治区有关规定享受相应的优惠政策。
单类引用要求核对
-/
def check_a6b2de6fe3bb_17 : Rule :=
  ⟨"归侨、侨眷高级专业技术人员到自治区工作的，", "按照自治区有关规定", .regional, none, "享受相应的优惠政策"⟩
theorem rule_a6b2de6fe3bb_17 (e : Evidence) :
    review check_a6b2de6fe3bb_17 e = .conforms ↔ aligned check_a6b2de6fe3bb_17 e :=
  aligned_iff check_a6b2de6fe3bb_17 e
example : tests check_a6b2de6fe3bb_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第十七条（节选）　对有突出贡献的教师，应当依照国家有关规定推荐享受政府特殊津贴。
单类引用要求核对
-/
def check_ffca3d5b83f3_17 : Rule :=
  ⟨"对有突出贡献的教师，应当", "依照国家有关规定", .national, none, "推荐享受政府特殊津贴"⟩
theorem rule_ffca3d5b83f3_17 (e : Evidence) :
    review check_ffca3d5b83f3_17 e = .conforms ↔ aligned check_ffca3d5b83f3_17 e :=
  aligned_iff check_ffca3d5b83f3_17 e
example : tests check_ffca3d5b83f3_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第十三条（节选）　旗县级以上人民政府应当按照国家有关规定，结合森林分布、区位重要性和自然恢复能力，对天然林实行分类管控、分区修复，逐步提高天然林生态功能。
单类引用要求核对
-/
def check_b5fc6387a56f_13 : Rule :=
  ⟨"旗县级以上人民政府应当", "按照国家有关规定", .national, none, "结合森林分布、区位重要性和自然恢复能力，对天然林实行分类管控、分区修复，逐步提高天然林生态功能"⟩
theorem rule_b5fc6387a56f_13 (e : Evidence) :
    review check_b5fc6387a56f_13 e = .conforms ↔ aligned check_b5fc6387a56f_13 e :=
  aligned_iff check_b5fc6387a56f_13 e
example : tests check_b5fc6387a56f_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第三十九条（节选）　大兴安岭重点国有林区的森林、林木和林地，按照国家有关规定登记。
单类引用要求核对
-/
def check_b5fc6387a56f_39 : Rule :=
  ⟨"大兴安岭重点国有林区的森林、林木和林地，", "按照国家有关规定", .national, none, "登记"⟩
theorem rule_b5fc6387a56f_39 (e : Evidence) :
    review check_b5fc6387a56f_39 e = .conforms ↔ aligned check_b5fc6387a56f_39 e :=
  aligned_iff check_b5fc6387a56f_39 e
example : tests check_b5fc6387a56f_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第五十条（节选）　审计机关按照国家有关规定对国有森林资源资产进行审计监督。
单类引用要求核对
-/
def check_b5fc6387a56f_50 : Rule :=
  ⟨"审计机关", "按照国家有关规定", .national, none, "对国有森林资源资产进行审计监督"⟩
theorem rule_b5fc6387a56f_50 (e : Evidence) :
    review check_b5fc6387a56f_50 e = .conforms ↔ aligned check_b5fc6387a56f_50 e :=
  aligned_iff check_b5fc6387a56f_50 e
example : tests check_b5fc6387a56f_50 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第三条（节选）　妇幼保健机构的人员经费和业务经费由财政预算安排，根据国家有关规定设立母婴保健专项资金。
单类引用要求核对
-/
def check_1465f11e94df_3 : Rule :=
  ⟨"妇幼保健机构的人员经费和业务经费由财政预算安排，", "根据国家有关规定", .national, none, "设立母婴保健专项资金"⟩
theorem rule_1465f11e94df_3 (e : Evidence) :
    review check_1465f11e94df_3 e = .conforms ↔ aligned check_1465f11e94df_3 e :=
  aligned_iff check_1465f11e94df_3 e
example : tests check_1465f11e94df_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第十三条（节选）　涉及水资源论证等事项的涉水区域评估，按照国家和自治区有关规定执行。
两类引用要求核对
-/
def check_f3810f119ebd_13 : Rule :=
  ⟨"涉及水资源论证等事项的涉水区域评估，", "按照国家和自治区有关规定", .national, (some .regional), "执行"⟩
theorem rule_f3810f119ebd_13 (e : Evidence) :
    review check_f3810f119ebd_13 e = .conforms ↔ aligned check_f3810f119ebd_13 e :=
  aligned_iff check_f3810f119ebd_13 e
example : tests check_f3810f119ebd_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第四十五条（节选）　公共机构和大型公共建筑的能源消耗情况按照国家有关规定向社会公布。
单类引用要求核对
-/
def check_bba3928a378a_45 : Rule :=
  ⟨"公共机构和大型公共建筑的能源消耗情况", "按照国家有关规定", .national, none, "向社会公布"⟩
theorem rule_bba3928a378a_45 (e : Evidence) :
    review check_bba3928a378a_45 e = .conforms ↔ aligned check_bba3928a378a_45 e :=
  aligned_iff check_bba3928a378a_45 e
example : tests check_bba3928a378a_45 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第五十一条（节选）　交通事故损害赔偿的具体项目和标准依照有关法律的规定执行。
单类引用要求核对
-/
def check_01492ff1935c_51 : Rule :=
  ⟨"交通事故损害赔偿的具体项目和标准", "依照有关法律的规定", .laws, none, "执行"⟩
theorem rule_01492ff1935c_51 (e : Evidence) :
    review check_01492ff1935c_51 e = .conforms ↔ aligned check_01492ff1935c_51 e :=
  aligned_iff check_01492ff1935c_51 e
example : tests check_01492ff1935c_51 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第十六条（节选）　河道、湖泊及水利工程的管理范围由旗县级以上人民政府按照国家和自治区的有关规定划定，并予以公告。
两类引用要求核对
-/
def check_0f110ce352aa_16 : Rule :=
  ⟨"河道、湖泊及水利工程的管理范围由旗县级以上人民政府", "按照国家和自治区的有关规定", .national, (some .regional), "划定，并予以公告"⟩
theorem rule_0f110ce352aa_16 (e : Evidence) :
    review check_0f110ce352aa_16 e = .conforms ↔ aligned check_0f110ce352aa_16 e :=
  aligned_iff check_0f110ce352aa_16 e
example : tests check_0f110ce352aa_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第二十三条（节选）　城乡劳动者在创业园区、创业孵化基地创业，按照国家和自治区有关规定减免相关费用。
两类引用要求核对
-/
def check_2f69495977ac_23 : Rule :=
  ⟨"城乡劳动者在创业园区、创业孵化基地创业，", "按照国家和自治区有关规定", .national, (some .regional), "减免相关费用"⟩
theorem rule_2f69495977ac_23 (e : Evidence) :
    review check_2f69495977ac_23 e = .conforms ↔ aligned check_2f69495977ac_23 e :=
  aligned_iff check_2f69495977ac_23 e
example : tests check_2f69495977ac_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第八十二条（节选）　旗县级以上人民政府对在建设国家向北开放重要桥头堡工作中做出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_2f8fc2b24433_82 : Rule :=
  ⟨"旗县级以上人民政府对在建设国家向北开放重要桥头堡工作中做出突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰和奖励"⟩
theorem rule_2f8fc2b24433_82 (e : Evidence) :
    review check_2f8fc2b24433_82 e = .conforms ↔ aligned check_2f8fc2b24433_82 e :=
  aligned_iff check_2f8fc2b24433_82 e
example : tests check_2f8fc2b24433_82 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第七十六条（节选）　旗县级以上人民政府对在建设国家重要能源和战略资源基地工作中做出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_ef5c8663406c_76 : Rule :=
  ⟨"旗县级以上人民政府对在建设国家重要能源和战略资源基地工作中做出突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰和奖励"⟩
theorem rule_ef5c8663406c_76 (e : Evidence) :
    review check_ef5c8663406c_76 e = .conforms ↔ aligned check_ef5c8663406c_76 e :=
  aligned_iff check_ef5c8663406c_76 e
example : tests check_ef5c8663406c_76 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第九十六条（节选）　旗县级以上人民政府对在建设我国北方重要生态安全屏障工作中做出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_32c322bcd58d_96 : Rule :=
  ⟨"旗县级以上人民政府对在建设我国北方重要生态安全屏障工作中做出突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰和奖励"⟩
theorem rule_32c322bcd58d_96 (e : Evidence) :
    review check_32c322bcd58d_96 e = .conforms ↔ aligned check_32c322bcd58d_96 e :=
  aligned_iff check_32c322bcd58d_96 e
example : tests check_32c322bcd58d_96 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第二十一条（节选）　引绰济辽工程受水区旗县级以上人民政府或者其授权的部门以及用水单位，可以根据国家和自治区有关规定转让其用水权。
两类引用要求核对
-/
def check_41255d3280e0_21 : Rule :=
  ⟨"引绰济辽工程受水区旗县级以上人民政府或者其授权的部门以及用水单位，可以", "根据国家和自治区有关规定", .national, (some .regional), "转让其用水权"⟩
theorem rule_41255d3280e0_21 (e : Evidence) :
    review check_41255d3280e0_21 e = .conforms ↔ aligned check_41255d3280e0_21 e :=
  aligned_iff check_41255d3280e0_21 e
example : tests check_41255d3280e0_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第七十二条（节选）　旗县级以上人民政府对在数字经济发展工作中作出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_dcd531c30732_72 : Rule :=
  ⟨"旗县级以上人民政府对在数字经济发展工作中作出突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰和奖励"⟩
theorem rule_dcd531c30732_72 (e : Evidence) :
    review check_dcd531c30732_72 e = .conforms ↔ aligned check_dcd531c30732_72 e :=
  aligned_iff check_dcd531c30732_72 e
example : tests check_dcd531c30732_72 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第十三条（节选）　旗县级以上人民政府对在文物保护工作中做出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_7a8372014cb8_13 : Rule :=
  ⟨"旗县级以上人民政府对在文物保护工作中做出突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰、奖励"⟩
theorem rule_7a8372014cb8_13 (e : Evidence) :
    review check_7a8372014cb8_13 e = .conforms ↔ aligned check_7a8372014cb8_13 e :=
  aligned_iff check_7a8372014cb8_13 e
example : tests check_7a8372014cb8_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第三十九条（节选）　在不具备安全保管条件的国有文物收藏单位收藏的文物，由自治区人民政府文物行政部门指定具备条件的国有文物收藏单位按照国家有关规定代为保管。
单类引用要求核对
-/
def check_7a8372014cb8_39 : Rule :=
  ⟨"在不具备安全保管条件的国有文物收藏单位收藏的文物，由自治区人民政府文物行政部门指定具备条件的国有文物收藏单位", "按照国家有关规定", .national, none, "代为保管"⟩
theorem rule_7a8372014cb8_39 (e : Evidence) :
    review check_7a8372014cb8_39 e = .conforms ↔ aligned check_7a8372014cb8_39 e :=
  aligned_iff check_7a8372014cb8_39 e
example : tests check_7a8372014cb8_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第四十六条（节选）　旅行社、景区和旅游住宿、交通等经营者应当按照国家有关规定制作业务档案并完整保存，按照要求向旗县级以上人民政府旅游主管部门报送经营和财务等信息的统计资料。
单类引用要求核对
-/
def check_0a3696357db0_46 : Rule :=
  ⟨"旅行社、景区和旅游住宿、交通等经营者应当", "按照国家有关规定", .national, none, "制作业务档案并完整保存，按照要求向旗县级以上人民政府旅游主管部门报送经营和财务等信息的统计资料"⟩
theorem rule_0a3696357db0_46 (e : Evidence) :
    review check_0a3696357db0_46 e = .conforms ↔ aligned check_0a3696357db0_46 e :=
  aligned_iff check_0a3696357db0_46 e
example : tests check_0a3696357db0_46 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第十条（节选）　各级机关办公用房和技术业务用房的权属按照国家和自治区有关规定登记。
两类引用要求核对
-/
def check_aee5d3896f66_10 : Rule :=
  ⟨"各级机关办公用房和技术业务用房的权属", "按照国家和自治区有关规定", .national, (some .regional), "登记"⟩
theorem rule_aee5d3896f66_10 (e : Evidence) :
    review check_aee5d3896f66_10 e = .conforms ↔ aligned check_aee5d3896f66_10 e :=
  aligned_iff check_aee5d3896f66_10 e
example : tests check_aee5d3896f66_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第十二条（节选）　办公用房大中修项目按照国家和自治区有关规定审批和实施。
两类引用要求核对
-/
def check_aee5d3896f66_12 : Rule :=
  ⟨"办公用房大中修项目", "按照国家和自治区有关规定", .national, (some .regional), "审批和实施"⟩
theorem rule_aee5d3896f66_12 (e : Evidence) :
    review check_aee5d3896f66_12 e = .conforms ↔ aligned check_aee5d3896f66_12 e :=
  aligned_iff check_aee5d3896f66_12 e
example : tests check_aee5d3896f66_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第十三条（节选）　闲置办公用房按照国家和自治区有关规定处置利用。
两类引用要求核对
-/
def check_aee5d3896f66_13 : Rule :=
  ⟨"闲置办公用房", "按照国家和自治区有关规定", .national, (some .regional), "处置利用"⟩
theorem rule_aee5d3896f66_13 (e : Evidence) :
    review check_aee5d3896f66_13 e = .conforms ↔ aligned check_aee5d3896f66_13 e :=
  aligned_iff check_aee5d3896f66_13 e
example : tests check_aee5d3896f66_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第七条（节选）　对在档案收集、整理、保护、利用、信息化建设等方面做出突出贡献的单位和个人,按照国家和自治区有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_83290b3f8b79_7 : Rule :=
  ⟨"对在档案收集、整理、保护、利用、信息化建设等方面做出突出贡献的单位和个人,", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰、奖励"⟩
theorem rule_83290b3f8b79_7 (e : Evidence) :
    review check_83290b3f8b79_7 e = .conforms ↔ aligned check_83290b3f8b79_7 e :=
  aligned_iff check_83290b3f8b79_7 e
example : tests check_83290b3f8b79_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第九条（节选）　档案馆的设置、变更和管理依照国家有关规定实施。
单类引用要求核对
-/
def check_83290b3f8b79_9 : Rule :=
  ⟨"档案馆的设置、变更和管理", "依照国家有关规定", .national, none, "实施"⟩
theorem rule_83290b3f8b79_9 (e : Evidence) :
    review check_83290b3f8b79_9 e = .conforms ↔ aligned check_83290b3f8b79_9 e :=
  aligned_iff check_83290b3f8b79_9 e
example : tests check_83290b3f8b79_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第十二条（节选）　机关、团体、企业事业单位和其他组织应当加强本单位档案工作，确定档案机构或者档案工作人员负责管理本单位的档案，按照国家和自治区有关规定向档案馆移交档案，并对所属单位的档案工作进行监督和指导。
两类引用要求核对
-/
def check_83290b3f8b79_12 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织应当加强本单位档案工作，确定档案机构或者档案工作人员负责管理本单位的档案，", "按照国家和自治区有关规定", .national, (some .regional), "向档案馆移交档案，并对所属单位的档案工作进行监督和指导"⟩
theorem rule_83290b3f8b79_12 (e : Evidence) :
    review check_83290b3f8b79_12 e = .conforms ↔ aligned check_83290b3f8b79_12 e :=
  aligned_iff check_83290b3f8b79_12 e
example : tests check_83290b3f8b79_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第十五条（节选）　档案工作人员应当忠于职守、遵纪守法、保守秘密，具备档案专业知识与技能，接受档案管理岗位培训和档案继续教育培训，其中档案专业人员可以按照国家有关规定评定专业技术职称。
单类引用要求核对
-/
def check_83290b3f8b79_15 : Rule :=
  ⟨"档案工作人员应当忠于职守、遵纪守法、保守秘密，具备档案专业知识与技能，接受档案管理岗位培训和档案继续教育培训，其中档案专业人员可以", "按照国家有关规定", .national, none, "评定专业技术职称"⟩
theorem rule_83290b3f8b79_15 (e : Evidence) :
    review check_83290b3f8b79_15 e = .conforms ↔ aligned check_83290b3f8b79_15 e :=
  aligned_iff check_83290b3f8b79_15 e
example : tests check_83290b3f8b79_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第二十四条（节选）　国有或者国有控股企业所有权或者经营权发生变动时，应当按照国家和自治区有关规定，编制档案处置方案，确保档案的完整与安全。
两类引用要求核对
-/
def check_83290b3f8b79_24 : Rule :=
  ⟨"国有或者国有控股企业所有权或者经营权发生变动时，应当", "按照国家和自治区有关规定", .national, (some .regional), "编制档案处置方案，确保档案的完整与安全"⟩
theorem rule_83290b3f8b79_24 (e : Evidence) :
    review check_83290b3f8b79_24 e = .conforms ↔ aligned check_83290b3f8b79_24 e :=
  aligned_iff check_83290b3f8b79_24 e
example : tests check_83290b3f8b79_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第九条（节选）　生产、使用列入推广使用目录的技术与产品的，按照国家和自治区有关规定享受税费优惠。
两类引用要求核对
-/
def check_10b765ff0dd5_9 : Rule :=
  ⟨"生产、使用列入推广使用目录的技术与产品的，", "按照国家和自治区有关规定", .national, (some .regional), "享受税费优惠"⟩
theorem rule_10b765ff0dd5_9 (e : Evidence) :
    review check_10b765ff0dd5_9 e = .conforms ↔ aligned check_10b765ff0dd5_9 e :=
  aligned_iff check_10b765ff0dd5_9 e
example : tests check_10b765ff0dd5_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第五十条（节选）　获得绿色建筑评价标识的项目，按照国家和自治区有关规定享受税费优惠。
两类引用要求核对
-/
def check_10b765ff0dd5_50 : Rule :=
  ⟨"获得绿色建筑评价标识的项目，", "按照国家和自治区有关规定", .national, (some .regional), "享受税费优惠"⟩
theorem rule_10b765ff0dd5_50 (e : Evidence) :
    review check_10b765ff0dd5_50 e = .conforms ↔ aligned check_10b765ff0dd5_50 e :=
  aligned_iff check_10b765ff0dd5_50 e
example : tests check_10b765ff0dd5_50 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第二十七条（节选）　利用空间定位技术、地理信息系统技术、航空航天遥感技术、计算机和网络通讯技术等手段采集、处理和提供地理信息数据，应当按照国家有关规定执行。
单类引用要求核对
-/
def check_4b2772e0d3f8_27 : Rule :=
  ⟨"利用空间定位技术、地理信息系统技术、航空航天遥感技术、计算机和网络通讯技术等手段采集、处理和提供地理信息数据，应当", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_4b2772e0d3f8_27 (e : Evidence) :
    review check_4b2772e0d3f8_27 e = .conforms ↔ aligned check_4b2772e0d3f8_27 e :=
  aligned_iff check_4b2772e0d3f8_27 e
example : tests check_4b2772e0d3f8_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第六条（节选）　盟行政公署、设区的市人民政府和旗县级人民政府按照国家和自治区有关规定，建立健全爱国卫生工作协调机制。
两类引用要求核对
-/
def check_4cac192cc90b_6 : Rule :=
  ⟨"盟行政公署、设区的市人民政府和旗县级人民政府", "按照国家和自治区有关规定", .national, (some .regional), "建立健全爱国卫生工作协调机制"⟩
theorem rule_4cac192cc90b_6 (e : Evidence) :
    review check_4cac192cc90b_6 e = .conforms ↔ aligned check_4cac192cc90b_6 e :=
  aligned_iff check_4cac192cc90b_6 e
example : tests check_4cac192cc90b_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第七十一条（节选）　住宅专项维修资金的管理和使用，按照国家和自治区的有关规定执行。
两类引用要求核对
-/
def check_3a4804a65aff_71 : Rule :=
  ⟨"住宅专项维修资金的管理和使用，", "按照国家和自治区的有关规定", .national, (some .regional), "执行"⟩
theorem rule_3a4804a65aff_71 (e : Evidence) :
    review check_3a4804a65aff_71 e = .conforms ↔ aligned check_3a4804a65aff_71 e :=
  aligned_iff check_3a4804a65aff_71 e
example : tests check_3a4804a65aff_71 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第三十二条（节选）　特种设备的作业人员及其相关管理人员（以下统称特种设备作业人员），应当具备必要的特种设备安全、节能知识，按照国家有关规定经特种设备安全监督管理部门考核合格，取得国家统一格式的特种设备作业人员证书，方可从事相应的作业或者管理工作。
单类引用要求核对
-/
def check_9e1afc177b30_32 : Rule :=
  ⟨"特种设备的作业人员及其相关管理人员（以下统称特种设备作业人员），应当具备必要的特种设备安全、节能知识，", "按照国家有关规定", .national, none, "经特种设备安全监督管理部门考核合格，取得国家统一格式的特种设备作业人员证书，方可从事相应的作业或者管理工作"⟩
theorem rule_9e1afc177b30_32 (e : Evidence) :
    review check_9e1afc177b30_32 e = .conforms ↔ aligned check_9e1afc177b30_32 e :=
  aligned_iff check_9e1afc177b30_32 e
example : tests check_9e1afc177b30_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第四十七条（节选）　特种设备事故应当由特种设备安全监督管理部门按照相关法律、法规的规定进行调查处理。
两类引用要求核对
-/
def check_9e1afc177b30_47 : Rule :=
  ⟨"特种设备事故应当由特种设备安全监督管理部门", "按照相关法律、法规的规定", .laws, (some .regulations), "进行调查处理"⟩
theorem rule_9e1afc177b30_47 (e : Evidence) :
    review check_9e1afc177b30_47 e = .conforms ↔ aligned check_9e1afc177b30_47 e :=
  aligned_iff check_9e1afc177b30_47 e
example : tests check_9e1afc177b30_47 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第三十九条（节选）　自治区按照国家有关规定逐步推行重点大气污染物、水污染物等排污权交易，落实针对重点污染物排放总量控制指标的排污权交易制度，加强对排污权交易全过程监督管理。
单类引用要求核对
-/
def check_9dc84a2dd00b_39 : Rule :=
  ⟨"自治区", "按照国家有关规定", .national, none, "逐步推行重点大气污染物、水污染物等排污权交易，落实针对重点污染物排放总量控制指标的排污权交易制度，加强对排污权交易全过程监督管理"⟩
theorem rule_9dc84a2dd00b_39 (e : Evidence) :
    review check_9dc84a2dd00b_39 e = .conforms ↔ aligned check_9dc84a2dd00b_39 e :=
  aligned_iff check_9dc84a2dd00b_39 e
example : tests check_9dc84a2dd00b_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第五十八条（节选）　盟行政公署、设区的市以上人民政府或者其指定的部门、机构，按照国家和自治区有关规定负责生态环境损害赔偿具体工作。
两类引用要求核对
-/
def check_9dc84a2dd00b_58 : Rule :=
  ⟨"盟行政公署、设区的市以上人民政府或者其指定的部门、机构，", "按照国家和自治区有关规定", .national, (some .regional), "负责生态环境损害赔偿具体工作"⟩
theorem rule_9dc84a2dd00b_58 (e : Evidence) :
    review check_9dc84a2dd00b_58 e = .conforms ↔ aligned check_9dc84a2dd00b_58 e :=
  aligned_iff check_9dc84a2dd00b_58 e
example : tests check_9dc84a2dd00b_58 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第六十二条（节选）　自治区落实生态环境保护督察制度，按照国家和自治区有关规定对生态环境保护落实情况进行督察。
两类引用要求核对
-/
def check_9dc84a2dd00b_62 : Rule :=
  ⟨"自治区落实生态环境保护督察制度，", "按照国家和自治区有关规定", .national, (some .regional), "对生态环境保护落实情况进行督察"⟩
theorem rule_9dc84a2dd00b_62 (e : Evidence) :
    review check_9dc84a2dd00b_62 e = .conforms ↔ aligned check_9dc84a2dd00b_62 e :=
  aligned_iff check_9dc84a2dd00b_62 e
example : tests check_9dc84a2dd00b_62 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第五十三条（节选）　对矛盾纠纷多元化解工作中做出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_e2f459ca545e_53 : Rule :=
  ⟨"对矛盾纠纷多元化解工作中做出突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰、奖励"⟩
theorem rule_e2f459ca545e_53 (e : Evidence) :
    review check_e2f459ca545e_53 e = .conforms ↔ aligned check_e2f459ca545e_53 e :=
  aligned_iff check_e2f459ca545e_53 e
example : tests check_e2f459ca545e_53 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第六条（节选）　自治区按照国家有关规定加强战略性矿产资源储备设施建设，组织实施矿产品、产能、产地储备；
单类引用要求核对
-/
def check_4b2c6d067d90_6 : Rule :=
  ⟨"自治区", "按照国家有关规定", .national, none, "加强战略性矿产资源储备设施建设，组织实施矿产品、产能、产地储备"⟩
theorem rule_4b2c6d067d90_6 (e : Evidence) :
    review check_4b2c6d067d90_6 e = .conforms ↔ aligned check_4b2c6d067d90_6 e :=
  aligned_iff check_4b2c6d067d90_6 e
example : tests check_4b2c6d067d90_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文节选
第四条（节选）　社会保障卡的发行、制作、应用等按照国家有关规定执行。
单类引用要求核对
-/
def check_a74ae414596f_4 : Rule :=
  ⟨"社会保障卡的发行、制作、应用等", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_a74ae414596f_4 (e : Evidence) :
    review check_a74ae414596f_4 e = .conforms ↔ aligned check_a74ae414596f_4 e :=
  aligned_iff check_a74ae414596f_4 e
example : tests check_a74ae414596f_4 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第五十条（节选）　征信业的监督管理，依照法律、行政法规的有关规定执行。
两类引用要求核对
-/
def check_e5e4a3629762_50 : Rule :=
  ⟨"征信业的监督管理，", "依照法律、行政法规的有关规定", .laws, (some .administrative), "执行"⟩
theorem rule_e5e4a3629762_50 (e : Evidence) :
    review check_e5e4a3629762_50 e = .conforms ↔ aligned check_e5e4a3629762_50 e :=
  aligned_iff check_e5e4a3629762_50 e
example : tests check_e5e4a3629762_50 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第九条（节选）　各级人民政府对在社会科学普及事业发展中做出突出贡献的组织和个人，按照国家和自治区有关规定予以表彰、奖励。
两类引用要求核对
-/
def check_2b2d1807d4ea_9 : Rule :=
  ⟨"各级人民政府对在社会科学普及事业发展中做出突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "予以表彰、奖励"⟩
theorem rule_2b2d1807d4ea_9 (e : Evidence) :
    review check_2b2d1807d4ea_9 e = .conforms ↔ aligned check_2b2d1807d4ea_9 e :=
  aligned_iff check_2b2d1807d4ea_9 e
example : tests check_2b2d1807d4ea_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第六十七条（节选）　自治区按照国家有关规定完善相关配套保障措施，鼓励在国外工作的科学技术人员到自治区工作，吸引外籍科学技术人员到自治区从事科学技术研究开发工作。
单类引用要求核对
-/
def check_455e1f8db19a_67 : Rule :=
  ⟨"自治区", "按照国家有关规定", .national, none, "完善相关配套保障措施，鼓励在国外工作的科学技术人员到自治区工作，吸引外籍科学技术人员到自治区从事科学技术研究开发工作"⟩
theorem rule_455e1f8db19a_67 (e : Evidence) :
    review check_455e1f8db19a_67 e = .conforms ↔ aligned check_455e1f8db19a_67 e :=
  aligned_iff check_455e1f8db19a_67 e
example : tests check_455e1f8db19a_67 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第八十五条（节选）　旗县级以上人民政府对在筑牢祖国北疆安全稳定屏障工作中做出突出贡献的组织和个人，按照国家和自治区有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_18b607b76238_85 : Rule :=
  ⟨"旗县级以上人民政府对在筑牢祖国北疆安全稳定屏障工作中做出突出贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰和奖励"⟩
theorem rule_18b607b76238_85 (e : Evidence) :
    review check_18b607b76238_85 e = .conforms ↔ aligned check_18b607b76238_85 e :=
  aligned_iff check_18b607b76238_85 e
example : tests check_18b607b76238_85 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第三十八条（节选）　旗县级以上红十字会使用捐赠财产开展人道救助工作所产生的实际成本，可以按照国家有关规定从捐赠财产中据实列支，并向社会公布。
单类引用要求核对
-/
def check_6d56e5c5938b_38 : Rule :=
  ⟨"旗县级以上红十字会使用捐赠财产开展人道救助工作所产生的实际成本，可以", "按照国家有关规定", .national, none, "从捐赠财产中据实列支，并向社会公布"⟩
theorem rule_6d56e5c5938b_38 (e : Evidence) :
    review check_6d56e5c5938b_38 e = .conforms ↔ aligned check_6d56e5c5938b_38 e :=
  aligned_iff check_6d56e5c5938b_38 e
example : tests check_6d56e5c5938b_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第二十三条（节选）　根据国家规定，对人口、工业、农业第三产业、统计单位、投入产出实行周期性普查；
单类引用要求核对
-/
def check_1ff5b670963e_23 : Rule :=
  ⟨"", "根据国家规定", .national, none, "对人口、工业、农业第三产业、统计单位、投入产出实行周期性普查"⟩
theorem rule_1ff5b670963e_23 (e : Evidence) :
    review check_1ff5b670963e_23 e = .conforms ↔ aligned check_1ff5b670963e_23 e :=
  aligned_iff check_1ff5b670963e_23 e
example : tests check_1ff5b670963e_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第十条（节选）　各级人民政府和有关部门对维护老年人合法权益和养老、孝老、敬老、助老成绩显著的组织、家庭和个人，对参与社会发展做出突出贡献的老年人，按照国家和自治区有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_bbafc62abd6b_10 : Rule :=
  ⟨"各级人民政府和有关部门对维护老年人合法权益和养老、孝老、敬老、助老成绩显著的组织、家庭和个人，对参与社会发展做出突出贡献的老年人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰和奖励"⟩
theorem rule_bbafc62abd6b_10 (e : Evidence) :
    review check_bbafc62abd6b_10 e = .conforms ↔ aligned check_bbafc62abd6b_10 e :=
  aligned_iff check_bbafc62abd6b_10 e
example : tests check_bbafc62abd6b_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第七条（节选）　进出口商品，出版古籍、文学书籍及其他需要使用非法定计量单位的，按照国家有关规定执行。
单类引用要求核对
-/
def check_67c8054eef66_7 : Rule :=
  ⟨"进出口商品，出版古籍、文学书籍及其他需要使用非法定计量单位的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_67c8054eef66_7 (e : Evidence) :
    review check_67c8054eef66_7 e = .conforms ↔ aligned check_67c8054eef66_7 e :=
  aligned_iff check_67c8054eef66_7 e
example : tests check_67c8054eef66_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第九条（节选）　制造计量器具新产品或者进口计量器具，由旗县级以上人民政府市场监督管理部门依法按照国家有关规定进行监督管理。
单类引用要求核对
-/
def check_67c8054eef66_9 : Rule :=
  ⟨"制造计量器具新产品或者进口计量器具，由旗县级以上人民政府市场监督管理部门依法", "按照国家有关规定", .national, none, "进行监督管理"⟩
theorem rule_67c8054eef66_9 (e : Evidence) :
    review check_67c8054eef66_9 e = .conforms ↔ aligned check_67c8054eef66_9 e :=
  aligned_iff check_67c8054eef66_9 e
example : tests check_67c8054eef66_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第四条（节选）　自治区人民政府、边境所在地设区的市人民政府和盟行政公署以及旗市区人民政府依照法律、法规规定管理本行政区域内边境相关工作，将边境管理相关工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算。
两类引用要求核对
-/
def check_bb974b80623e_4 : Rule :=
  ⟨"自治区人民政府、边境所在地设区的市人民政府和盟行政公署以及旗市区人民政府", "依照法律、法规规定", .laws, (some .regulations), "管理本行政区域内边境相关工作，将边境管理相关工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算"⟩
theorem rule_bb974b80623e_4 (e : Evidence) :
    review check_bb974b80623e_4 e = .conforms ↔ aligned check_bb974b80623e_4 e :=
  aligned_iff check_bb974b80623e_4 e
example : tests check_bb974b80623e_4 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第十五条（节选）　在陆地国界沿线进行地面测绘、勘探和拍摄电影电视等活动，应当由自治区人民政府有关主管部门征求外事、边境管理部门和解放军边防部队、内蒙古军区系统的意见后，按照国家有关规定报自治区人民政府或者国家有关部门批准。
单类引用要求核对
-/
def check_bb974b80623e_15 : Rule :=
  ⟨"在陆地国界沿线进行地面测绘、勘探和拍摄电影电视等活动，应当由自治区人民政府有关主管部门征求外事、边境管理部门和解放军边防部队、内蒙古军区系统的意见后，", "按照国家有关规定", .national, none, "报自治区人民政府或者国家有关部门批准"⟩
theorem rule_bb974b80623e_15 (e : Evidence) :
    review check_bb974b80623e_15 e = .conforms ↔ aligned check_bb974b80623e_15 e :=
  aligned_iff check_bb974b80623e_15 e
example : tests check_bb974b80623e_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第二十一条（节选）　边境管理部门按照国家有关规定在出入边境管理区的交通要道、新建公路等设立边境检查站或者固定、临时执勤点（卡），对进出人员、交通运输工具、货物、物品依法实施检查。
单类引用要求核对
-/
def check_bb974b80623e_21 : Rule :=
  ⟨"边境管理部门", "按照国家有关规定", .national, none, "在出入边境管理区的交通要道、新建公路等设立边境检查站或者固定、临时执勤点（卡），对进出人员、交通运输工具、货物、物品依法实施检查"⟩
theorem rule_bb974b80623e_21 (e : Evidence) :
    review check_bb974b80623e_21 e = .conforms ↔ aligned check_bb974b80623e_21 e :=
  aligned_iff check_bb974b80623e_21 e
example : tests check_bb974b80623e_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第十七条（节选）　出租汽车（包括巡游出租汽车和网络预约出租汽车）客运经营者应当依法向市场监督管理部门办理有关登记手续，按照国家有关规定向交通运输主管部门提出申请，经许可后依法从事经营活动。
单类引用要求核对
-/
def check_71cb0ec0684f_17 : Rule :=
  ⟨"出租汽车（包括巡游出租汽车和网络预约出租汽车）客运经营者应当依法向市场监督管理部门办理有关登记手续，", "按照国家有关规定", .national, none, "向交通运输主管部门提出申请，经许可后依法从事经营活动"⟩
theorem rule_71cb0ec0684f_17 (e : Evidence) :
    review check_71cb0ec0684f_17 e = .conforms ↔ aligned check_71cb0ec0684f_17 e :=
  aligned_iff check_71cb0ec0684f_17 e
example : tests check_71cb0ec0684f_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第九条（节选）　旗县级以上人民政府及其有关部门，应当对在非物质文化遗产保护工作中做出显著贡献的组织和个人，按照国家和自治区有关规定予以表彰、奖励。
两类引用要求核对
-/
def check_6aff1fe5dfaf_9 : Rule :=
  ⟨"旗县级以上人民政府及其有关部门，应当对在非物质文化遗产保护工作中做出显著贡献的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "予以表彰、奖励"⟩
theorem rule_6aff1fe5dfaf_9 (e : Evidence) :
    review check_6aff1fe5dfaf_9 e = .conforms ↔ aligned check_6aff1fe5dfaf_9 e :=
  aligned_iff check_6aff1fe5dfaf_9 e
example : tests check_6aff1fe5dfaf_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
