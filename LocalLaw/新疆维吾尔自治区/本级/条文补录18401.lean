import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第二十六条（节选）　自治区人民政府应当建立健全规模适宜、专业层次结构合理的中医药学历教育体系，
首项明确行为的履行义务
-/
def check_731d4972a73f_26 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府", "", "建立健全规模适宜、专业层次结构合理的中医药学历教育体系", .duty⟩
theorem rule_731d4972a73f_26 (e : Evidence) :
    review check_731d4972a73f_26 e = outcome check_731d4972a73f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_26.context = .yes ∧ e.party check_731d4972a73f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_26.action = .yes ∧ qualification check_731d4972a73f_26 e = .yes :=
  review_iff check_731d4972a73f_26 e
example : tests check_731d4972a73f_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第五十一条（节选）　自治区人民政府中医药主管等部门应当加强中医药标准体系建设，
首项明确行为的履行义务
-/
def check_731d4972a73f_51 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府中医药主管等部门", "", "加强中医药标准体系建设", .duty⟩
theorem rule_731d4972a73f_51 (e : Evidence) :
    review check_731d4972a73f_51 e = outcome check_731d4972a73f_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_51.context = .yes ∧ e.party check_731d4972a73f_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_51.action = .yes ∧ qualification check_731d4972a73f_51 e = .yes :=
  review_iff check_731d4972a73f_51 e
example : tests check_731d4972a73f_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第四十三条（节选）　乡、民族乡、镇人民代表大会代表在会议期间和闭会期间对各方面工作提出的建议、批评和意见，本级人民政府和有关单位、组织应当研究办理，
首项明确行为的履行义务
-/
def check_6407868738d0_43 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表在会议期间和闭会期间对各方面工作提出的建议、批评和意见", "本级人民政府和有关单位、组织", "", "研究办理", .duty⟩
theorem rule_6407868738d0_43 (e : Evidence) :
    review check_6407868738d0_43 e = outcome check_6407868738d0_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_6407868738d0_43.context = .yes ∧ e.party check_6407868738d0_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6407868738d0_43.action = .yes ∧ qualification check_6407868738d0_43 e = .yes :=
  review_iff check_6407868738d0_43 e
example : tests check_6407868738d0_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第十四条（节选）　各级人民政府应当落实国家农用地分类管理制度，
首项明确行为的履行义务
-/
def check_bf45ff4b7389_14 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "落实国家农用地分类管理制度", .duty⟩
theorem rule_bf45ff4b7389_14 (e : Evidence) :
    review check_bf45ff4b7389_14 e = outcome check_bf45ff4b7389_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf45ff4b7389_14.context = .yes ∧ e.party check_bf45ff4b7389_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf45ff4b7389_14.action = .yes ∧ qualification check_bf45ff4b7389_14 e = .yes :=
  review_iff check_bf45ff4b7389_14 e
example : tests check_bf45ff4b7389_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第三十四条（节选）　机关、单位和个人应当配合保密行政管理部门依法履行保密检查和案件调查处理等职责，
首项明确行为的履行义务
-/
def check_9e7a6b658a8c_34 : Rule :=
  ⟨"本条适用范围与共同条件", "机关、单位和个人", "", "配合保密行政管理部门依法履行保密检查和案件调查处理等职责", .duty⟩
theorem rule_9e7a6b658a8c_34 (e : Evidence) :
    review check_9e7a6b658a8c_34 e = outcome check_9e7a6b658a8c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_34.context = .yes ∧ e.party check_9e7a6b658a8c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_34.action = .yes ∧ qualification check_9e7a6b658a8c_34 e = .yes :=
  review_iff check_9e7a6b658a8c_34 e
example : tests check_9e7a6b658a8c_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第二十二条（节选）　从事回收报废农业机械经营活动的企业，应当具有相应的专业技术人员和管理人员，
首项明确行为的履行义务
-/
def check_1feeab2ab626_22 : Rule :=
  ⟨"从事回收报废农业机械经营活动的企业，", "本分句依上下文确定的适用主体", "", "具有相应的专业技术人员和管理人员", .duty⟩
theorem rule_1feeab2ab626_22 (e : Evidence) :
    review check_1feeab2ab626_22 e = outcome check_1feeab2ab626_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1feeab2ab626_22.context = .yes ∧ e.party check_1feeab2ab626_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1feeab2ab626_22.action = .yes ∧ qualification check_1feeab2ab626_22 e = .yes :=
  review_iff check_1feeab2ab626_22 e
example : tests check_1feeab2ab626_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第四十二条（节选）　县（市、区）人民政府应当组织交通运输、公安等部门，
首项明确行为的履行义务
-/
def check_2cee74f49287_42 : Rule :=
  ⟨"本条适用范围与共同条件", "县（市、区）人民政府", "", "组织交通运输、公安等部门", .duty⟩
theorem rule_2cee74f49287_42 (e : Evidence) :
    review check_2cee74f49287_42 e = outcome check_2cee74f49287_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cee74f49287_42.context = .yes ∧ e.party check_2cee74f49287_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cee74f49287_42.action = .yes ∧ qualification check_2cee74f49287_42 e = .yes :=
  review_iff check_2cee74f49287_42 e
example : tests check_2cee74f49287_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第十六条（节选）　历史文化名城和历史文化街区的保护规划一经批准，城市、县人民政府应当予以公布，
首项明确行为的履行义务
-/
def check_db524b3a98be_16 : Rule :=
  ⟨"历史文化名城和历史文化街区的保护规划一经批准", "城市、县人民政府", "", "予以公布", .duty⟩
theorem rule_db524b3a98be_16 (e : Evidence) :
    review check_db524b3a98be_16 e = outcome check_db524b3a98be_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_db524b3a98be_16.context = .yes ∧ e.party check_db524b3a98be_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db524b3a98be_16.action = .yes ∧ qualification check_db524b3a98be_16 e = .yes :=
  review_iff check_db524b3a98be_16 e
example : tests check_db524b3a98be_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第三十八条（节选）　口岸所在地县级以上人民政府应当建立健全口岸联防联控工作机制，
首项明确行为的履行义务
-/
def check_a60e4d438bfa_38 : Rule :=
  ⟨"本条适用范围与共同条件", "口岸所在地县级以上人民政府", "", "建立健全口岸联防联控工作机制", .duty⟩
theorem rule_a60e4d438bfa_38 (e : Evidence) :
    review check_a60e4d438bfa_38 e = outcome check_a60e4d438bfa_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_a60e4d438bfa_38.context = .yes ∧ e.party check_a60e4d438bfa_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a60e4d438bfa_38.action = .yes ∧ qualification check_a60e4d438bfa_38 e = .yes :=
  review_iff check_a60e4d438bfa_38 e
example : tests check_a60e4d438bfa_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第二十一条（节选）　喀什古城保护管理机构应当会同相关部门在喀什古城保护范围内设置必要的安全设施和警示牌，
首项明确行为的履行义务
-/
def check_57cd084872b5_21 : Rule :=
  ⟨"本条适用范围与共同条件", "喀什古城保护管理机构", "", "会同相关部门在喀什古城保护范围内设置必要的安全设施和警示牌", .duty⟩
theorem rule_57cd084872b5_21 (e : Evidence) :
    review check_57cd084872b5_21 e = outcome check_57cd084872b5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_57cd084872b5_21.context = .yes ∧ e.party check_57cd084872b5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57cd084872b5_21.action = .yes ∧ qualification check_57cd084872b5_21 e = .yes :=
  review_iff check_57cd084872b5_21 e
example : tests check_57cd084872b5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第四十九条（节选）　各级人民政府应当鼓励、引导公民以文明低碳方式举办婚庆、庆典、殡葬和祭祀等活动，
首项明确行为的履行义务
-/
def check_651d17aa03ad_49 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "鼓励、引导公民以文明低碳方式举办婚庆、庆典、殡葬和祭祀等活动", .duty⟩
theorem rule_651d17aa03ad_49 (e : Evidence) :
    review check_651d17aa03ad_49 e = outcome check_651d17aa03ad_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_651d17aa03ad_49.context = .yes ∧ e.party check_651d17aa03ad_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_651d17aa03ad_49.action = .yes ∧ qualification check_651d17aa03ad_49 e = .yes :=
  review_iff check_651d17aa03ad_49 e
example : tests check_651d17aa03ad_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第十五条（节选）　奶畜养殖者应当确保奶畜符合国家规定的健康标准，
首项明确行为的履行义务
-/
def check_501be4bbe817_15 : Rule :=
  ⟨"奶畜养殖者", "本分句依上下文确定的适用主体", "", "确保奶畜符合国家规定的健康标准", .duty⟩
theorem rule_501be4bbe817_15 (e : Evidence) :
    review check_501be4bbe817_15 e = outcome check_501be4bbe817_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_501be4bbe817_15.context = .yes ∧ e.party check_501be4bbe817_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_501be4bbe817_15.action = .yes ∧ qualification check_501be4bbe817_15 e = .yes :=
  review_iff check_501be4bbe817_15 e
example : tests check_501be4bbe817_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第二十六条（节选）　挤取、收购、销售、运输生鲜乳的人员和乳制品生产经营人员应当每年进行健康检查，
首项明确行为的履行义务
-/
def check_501be4bbe817_26 : Rule :=
  ⟨"本条适用范围与共同条件", "挤取、收购、销售、运输生鲜乳的人员和乳制品生产经营人员", "", "每年进行健康检查", .duty⟩
theorem rule_501be4bbe817_26 (e : Evidence) :
    review check_501be4bbe817_26 e = outcome check_501be4bbe817_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_501be4bbe817_26.context = .yes ∧ e.party check_501be4bbe817_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_501be4bbe817_26.action = .yes ∧ qualification check_501be4bbe817_26 e = .yes :=
  review_iff check_501be4bbe817_26 e
example : tests check_501be4bbe817_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第三十条（节选）　乳制品生产企业应当采取乳制品质量安全管理措施，
首项明确行为的履行义务
-/
def check_501be4bbe817_30 : Rule :=
  ⟨"本条适用范围与共同条件", "乳制品生产企业", "", "采取乳制品质量安全管理措施", .duty⟩
theorem rule_501be4bbe817_30 (e : Evidence) :
    review check_501be4bbe817_30 e = outcome check_501be4bbe817_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_501be4bbe817_30.context = .yes ∧ e.party check_501be4bbe817_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_501be4bbe817_30.action = .yes ∧ qualification check_501be4bbe817_30 e = .yes :=
  review_iff check_501be4bbe817_30 e
example : tests check_501be4bbe817_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第五十四条（节选）　县级以上人民政府应当定期组织对中小企业促进工作情况的监督检查，
首项明确行为的履行义务
-/
def check_161f631e2ab9_54 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "定期", "组织对中小企业促进工作情况的监督检查", .duty⟩
theorem rule_161f631e2ab9_54 (e : Evidence) :
    review check_161f631e2ab9_54 e = outcome check_161f631e2ab9_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_161f631e2ab9_54.context = .yes ∧ e.party check_161f631e2ab9_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_161f631e2ab9_54.action = .yes ∧ qualification check_161f631e2ab9_54 e = .yes :=
  review_iff check_161f631e2ab9_54 e
example : tests check_161f631e2ab9_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第三十五条（节选）　审计查出问题整改情况的报告应当与审计工作报告揭示的问题和提出的建议相对应，
首项明确行为的履行义务
-/
def check_6b08f83b555a_35 : Rule :=
  ⟨"本条适用范围与共同条件", "审计查出问题整改情况的报告", "", "与审计工作报告揭示的问题和提出的建议相对应", .duty⟩
theorem rule_6b08f83b555a_35 (e : Evidence) :
    review check_6b08f83b555a_35 e = outcome check_6b08f83b555a_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b08f83b555a_35.context = .yes ∧ e.party check_6b08f83b555a_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b08f83b555a_35.action = .yes ∧ qualification check_6b08f83b555a_35 e = .yes :=
  review_iff check_6b08f83b555a_35 e
example : tests check_6b08f83b555a_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第三十八条（节选）　在乡、村庄规划区内进行乡镇企业、乡村公共设施和公益事业建设，以及农村村民使用原有宅基地进行住宅建设的，建设单位或者个人应当向乡、镇人民政府提出申请，
首项明确行为的履行义务
-/
def check_751548831eca_38 : Rule :=
  ⟨"在乡、村庄规划区内进行乡镇企业、乡村公共设施和公益事业建设，以及农村村民使用原有宅基地进行住宅建设的", "建设单位或者个人", "", "向乡、镇人民政府提出申请", .duty⟩
theorem rule_751548831eca_38 (e : Evidence) :
    review check_751548831eca_38 e = outcome check_751548831eca_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_751548831eca_38.context = .yes ∧ e.party check_751548831eca_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_751548831eca_38.action = .yes ∧ qualification check_751548831eca_38 e = .yes :=
  review_iff check_751548831eca_38 e
example : tests check_751548831eca_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第十九条（节选）　在河道管理范围内建设桥梁、码头、闸坝和其他拦河、跨河、穿河、穿堤、临河建筑物、构筑物，铺设管道、电缆等建设工程，应当符合国家规定的防洪标准和其他有关的要求，
首项明确行为的履行义务
-/
def check_c4b4ccb13a8e_19 : Rule :=
  ⟨"在河道管理范围内建设桥梁、码头、闸坝和其他拦河、跨河、穿河、穿堤、临河建筑物、构筑物，铺设管道、电缆等建设工程，", "本分句依上下文确定的适用主体", "", "符合国家规定的防洪标准和其他有关的要求", .duty⟩
theorem rule_c4b4ccb13a8e_19 (e : Evidence) :
    review check_c4b4ccb13a8e_19 e = outcome check_c4b4ccb13a8e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4b4ccb13a8e_19.context = .yes ∧ e.party check_c4b4ccb13a8e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4b4ccb13a8e_19.action = .yes ∧ qualification check_c4b4ccb13a8e_19 e = .yes :=
  review_iff check_c4b4ccb13a8e_19 e
example : tests check_c4b4ccb13a8e_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第二十二条（节选）　从事农作物、林木、草种子生产经营的，应当依法取得种子生产经营许可证，
首项明确行为的履行义务
-/
def check_4d2536d2ddb1_22 : Rule :=
  ⟨"从事农作物、林木、草种子生产经营的，", "本分句依上下文确定的适用主体", "依法", "取得种子生产经营许可证", .duty⟩
theorem rule_4d2536d2ddb1_22 (e : Evidence) :
    review check_4d2536d2ddb1_22 e = outcome check_4d2536d2ddb1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d2536d2ddb1_22.context = .yes ∧ e.party check_4d2536d2ddb1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d2536d2ddb1_22.action = .yes ∧ qualification check_4d2536d2ddb1_22 e = .yes :=
  review_iff check_4d2536d2ddb1_22 e
example : tests check_4d2536d2ddb1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第三条（节选）　县级以上人民政府应当加强对道路交通安全管理工作的领导，
首项明确行为的履行义务
-/
def check_bed1f4886268_3 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "加强对道路交通安全管理工作的领导", .duty⟩
theorem rule_bed1f4886268_3 (e : Evidence) :
    review check_bed1f4886268_3 e = outcome check_bed1f4886268_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_3.context = .yes ∧ e.party check_bed1f4886268_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_3.action = .yes ∧ qualification check_bed1f4886268_3 e = .yes :=
  review_iff check_bed1f4886268_3 e
example : tests check_bed1f4886268_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第八条（节选）　学校、幼儿园用于接送学生或者学龄前儿童的客车，应当符合自治区公安机关交通管理部门、交通行政管理部门和教育行政管理部门的管理规定，
首项明确行为的履行义务
-/
def check_bed1f4886268_8 : Rule :=
  ⟨"学校、幼儿园用于接送学生或者学龄前儿童的客车，", "本分句依上下文确定的适用主体", "", "符合自治区公安机关交通管理部门、交通行政管理部门和教育行政管理部门的管理规定", .duty⟩
theorem rule_bed1f4886268_8 (e : Evidence) :
    review check_bed1f4886268_8 e = outcome check_bed1f4886268_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_8.context = .yes ∧ e.party check_bed1f4886268_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_8.action = .yes ∧ qualification check_bed1f4886268_8 e = .yes :=
  review_iff check_bed1f4886268_8 e
example : tests check_bed1f4886268_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第十四条（节选）　电动自行车、残疾人机动轮椅车和其他应当登记的非机动车，
首项明确行为的履行义务
-/
def check_bed1f4886268_14 : Rule :=
  ⟨"电动自行车、残疾人机动轮椅车和其他", "本分句依上下文确定的适用主体", "", "登记的非机动车", .duty⟩
theorem rule_bed1f4886268_14 (e : Evidence) :
    review check_bed1f4886268_14 e = outcome check_bed1f4886268_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_14.context = .yes ∧ e.party check_bed1f4886268_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_14.action = .yes ∧ qualification check_bed1f4886268_14 e = .yes :=
  review_iff check_bed1f4886268_14 e
example : tests check_bed1f4886268_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第十八条（节选）　各级人民政府应当对辖区人员密集场所进行风险评估和等级划分，
首项明确行为的履行义务
-/
def check_3daff42bd4b6_18 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "对辖区人员密集场所进行风险评估和等级划分", .duty⟩
theorem rule_3daff42bd4b6_18 (e : Evidence) :
    review check_3daff42bd4b6_18 e = outcome check_3daff42bd4b6_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_18.context = .yes ∧ e.party check_3daff42bd4b6_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_18.action = .yes ∧ qualification check_3daff42bd4b6_18 e = .yes :=
  review_iff check_3daff42bd4b6_18 e
example : tests check_3daff42bd4b6_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第三十三条（节选）　凡涉及建筑工程主体和承重结构变动的加层、改造和装饰装修工程，建设单位应当在施工前委托原设计单位或者具有相应资质条件的设计单位提出设计方案，
首项明确行为的履行义务
-/
def check_3ed6fe051900_33 : Rule :=
  ⟨"凡涉及建筑工程主体和承重结构变动的加层、改造和装饰装修工程", "建设单位", "", "在施工前委托原设计单位或者具有相应资质条件的设计单位提出设计方案", .duty⟩
theorem rule_3ed6fe051900_33 (e : Evidence) :
    review check_3ed6fe051900_33 e = outcome check_3ed6fe051900_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ed6fe051900_33.context = .yes ∧ e.party check_3ed6fe051900_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ed6fe051900_33.action = .yes ∧ qualification check_3ed6fe051900_33 e = .yes :=
  review_iff check_3ed6fe051900_33 e
example : tests check_3ed6fe051900_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第十七条（节选）　学校、幼儿园应当为未成年人提供安全的学习和生活设施，
首项明确行为的履行义务
-/
def check_5206f77c34a1_17 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "", "为未成年人提供安全的学习和生活设施", .duty⟩
theorem rule_5206f77c34a1_17 (e : Evidence) :
    review check_5206f77c34a1_17 e = outcome check_5206f77c34a1_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_17.context = .yes ∧ e.party check_5206f77c34a1_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_17.action = .yes ∧ qualification check_5206f77c34a1_17 e = .yes :=
  review_iff check_5206f77c34a1_17 e
example : tests check_5206f77c34a1_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第十九条（节选）　学校、幼儿园应当制定突发事件应急预案，
首项明确行为的履行义务
-/
def check_5206f77c34a1_19 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "", "制定突发事件应急预案", .duty⟩
theorem rule_5206f77c34a1_19 (e : Evidence) :
    review check_5206f77c34a1_19 e = outcome check_5206f77c34a1_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_19.context = .yes ∧ e.party check_5206f77c34a1_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_19.action = .yes ∧ qualification check_5206f77c34a1_19 e = .yes :=
  review_iff check_5206f77c34a1_19 e
example : tests check_5206f77c34a1_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第五十八条（节选）　任何组织和个人对民族团结进步创建工作有权向国家机关提出批评建议，
首项明确行为的行使权利
-/
def check_4959a571f2ad_58 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织和个人对民族团结进步创建工作", "", "向国家机关提出批评建议", .right⟩
theorem rule_4959a571f2ad_58 (e : Evidence) :
    review check_4959a571f2ad_58 e = outcome check_4959a571f2ad_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_4959a571f2ad_58.context = .yes ∧ e.party check_4959a571f2ad_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4959a571f2ad_58.action = .yes ∧ qualification check_4959a571f2ad_58 e = .yes :=
  review_iff check_4959a571f2ad_58 e
example : tests check_4959a571f2ad_58 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第二十三条（节选）　卫生健康、农业农村、林业和草原等部门应当宣传医疗卫生、疾病预防控制、野生动物保护和公共卫生安全等相关法律法规，
首项明确行为的履行义务
-/
def check_ac328a986f09_23 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康、农业农村、林业和草原等部门", "", "宣传医疗卫生、疾病预防控制、野生动物保护和公共卫生安全等相关法律法规", .duty⟩
theorem rule_ac328a986f09_23 (e : Evidence) :
    review check_ac328a986f09_23 e = outcome check_ac328a986f09_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac328a986f09_23.context = .yes ∧ e.party check_ac328a986f09_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac328a986f09_23.action = .yes ∧ qualification check_ac328a986f09_23 e = .yes :=
  review_iff check_ac328a986f09_23 e
example : tests check_ac328a986f09_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第九条（节选）　县级以上人民政府应当落实消防安全责任制，
首项明确行为的履行义务
-/
def check_a2e0db76f97d_9 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "落实消防安全责任制", .duty⟩
theorem rule_a2e0db76f97d_9 (e : Evidence) :
    review check_a2e0db76f97d_9 e = outcome check_a2e0db76f97d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_9.context = .yes ∧ e.party check_a2e0db76f97d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_9.action = .yes ∧ qualification check_a2e0db76f97d_9 e = .yes :=
  review_iff check_a2e0db76f97d_9 e
example : tests check_a2e0db76f97d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第十条（节选）　乡（镇）人民政府、街道办事处应当建立健全消防安全制度，
首项明确行为的履行义务
-/
def check_a2e0db76f97d_10 : Rule :=
  ⟨"本条适用范围与共同条件", "乡（镇）人民政府、街道办事处", "", "建立健全消防安全制度", .duty⟩
theorem rule_a2e0db76f97d_10 (e : Evidence) :
    review check_a2e0db76f97d_10 e = outcome check_a2e0db76f97d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_10.context = .yes ∧ e.party check_a2e0db76f97d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_10.action = .yes ∧ qualification check_a2e0db76f97d_10 e = .yes :=
  review_iff check_a2e0db76f97d_10 e
example : tests check_a2e0db76f97d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第十七条（节选）　教育、民政、文化和旅游、卫生健康、民族宗教等有关部门应当建立健全行业消防安全标准化管理制度，
首项明确行为的履行义务
-/
def check_a2e0db76f97d_17 : Rule :=
  ⟨"本条适用范围与共同条件", "教育、民政、文化和旅游、卫生健康、民族宗教等有关部门", "", "建立健全行业消防安全标准化管理制度", .duty⟩
theorem rule_a2e0db76f97d_17 (e : Evidence) :
    review check_a2e0db76f97d_17 e = outcome check_a2e0db76f97d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_17.context = .yes ∧ e.party check_a2e0db76f97d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_17.action = .yes ∧ qualification check_a2e0db76f97d_17 e = .yes :=
  review_iff check_a2e0db76f97d_17 e
example : tests check_a2e0db76f97d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第二十三条（节选）　县级以上人民政府应当依托电子政务、智慧城市建设以及城市信息化大数据系统平台，
首项明确行为的履行义务
-/
def check_a2e0db76f97d_23 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "依托电子政务、智慧城市建设以及城市信息化大数据系统平台", .duty⟩
theorem rule_a2e0db76f97d_23 (e : Evidence) :
    review check_a2e0db76f97d_23 e = outcome check_a2e0db76f97d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_23.context = .yes ∧ e.party check_a2e0db76f97d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_23.action = .yes ∧ qualification check_a2e0db76f97d_23 e = .yes :=
  review_iff check_a2e0db76f97d_23 e
example : tests check_a2e0db76f97d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第四十八条（节选）　消防控制室应当实行二十四小时值班制度，
首项明确行为的履行义务
-/
def check_a2e0db76f97d_48 : Rule :=
  ⟨"消防控制室", "本分句依上下文确定的适用主体", "", "实行二十四小时值班制度", .duty⟩
theorem rule_a2e0db76f97d_48 (e : Evidence) :
    review check_a2e0db76f97d_48 e = outcome check_a2e0db76f97d_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_48.context = .yes ∧ e.party check_a2e0db76f97d_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_48.action = .yes ∧ qualification check_a2e0db76f97d_48 e = .yes :=
  review_iff check_a2e0db76f97d_48 e
example : tests check_a2e0db76f97d_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第九条（节选）　县级以上人民政府民族事务主管部门，应当自收到申请之日起１０个工作日内进行审查，
首项明确行为的履行义务
-/
def check_570a15be391c_9 : Rule :=
  ⟨"县级以上人民政府民族事务主管部门，", "本分句依上下文确定的适用主体", "", "自收到申请之日起１０个工作日内进行审查", .duty⟩
theorem rule_570a15be391c_9 (e : Evidence) :
    review check_570a15be391c_9 e = outcome check_570a15be391c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_570a15be391c_9.context = .yes ∧ e.party check_570a15be391c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570a15be391c_9.action = .yes ∧ qualification check_570a15be391c_9 e = .yes :=
  review_iff check_570a15be391c_9 e
example : tests check_570a15be391c_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第十七条（节选）　直接为顾客服务的人员应当按照规定进行健康定期检查，
首项明确行为的履行义务
-/
def check_a50b22545b23_17 : Rule :=
  ⟨"本条适用范围与共同条件", "直接为顾客服务的人员", "", "按照规定进行健康定期检查", .duty⟩
theorem rule_a50b22545b23_17 (e : Evidence) :
    review check_a50b22545b23_17 e = outcome check_a50b22545b23_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a50b22545b23_17.context = .yes ∧ e.party check_a50b22545b23_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a50b22545b23_17.action = .yes ∧ qualification check_a50b22545b23_17 e = .yes :=
  review_iff check_a50b22545b23_17 e
example : tests check_a50b22545b23_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第三十五条（节选）　从事病媒生物预防控制的服务机构和个人应当依法提供符合质量安全要求、收费合理的病媒生物预防控制服务，
首项明确行为的履行义务
-/
def check_a50b22545b23_35 : Rule :=
  ⟨"本条适用范围与共同条件", "从事病媒生物预防控制的服务机构和个人", "依法", "提供符合质量安全要求、收费合理的病媒生物预防控制服务", .duty⟩
theorem rule_a50b22545b23_35 (e : Evidence) :
    review check_a50b22545b23_35 e = outcome check_a50b22545b23_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_a50b22545b23_35.context = .yes ∧ e.party check_a50b22545b23_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a50b22545b23_35.action = .yes ∧ qualification check_a50b22545b23_35 e = .yes :=
  review_iff check_a50b22545b23_35 e
example : tests check_a50b22545b23_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第四十一条（节选）　各级人民政府应当加强生物多样性保护基础建设，
首项明确行为的履行义务
-/
def check_b58c4cce1097_41 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "加强生物多样性保护基础建设", .duty⟩
theorem rule_b58c4cce1097_41 (e : Evidence) :
    review check_b58c4cce1097_41 e = outcome check_b58c4cce1097_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_41.context = .yes ∧ e.party check_b58c4cce1097_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_41.action = .yes ∧ qualification check_b58c4cce1097_41 e = .yes :=
  review_iff check_b58c4cce1097_41 e
example : tests check_b58c4cce1097_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第十九条（节选）　县级以上人民政府禁毒委员会办公室或者公安机关应当会同市场监督管理、卫生健康、应急管理等部门，
首项明确行为的履行义务
-/
def check_2931ddd6b3a4_19 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府禁毒委员会办公室或者公安机关", "", "会同市场监督管理、卫生健康、应急管理等部门", .duty⟩
theorem rule_2931ddd6b3a4_19 (e : Evidence) :
    review check_2931ddd6b3a4_19 e = outcome check_2931ddd6b3a4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_19.context = .yes ∧ e.party check_2931ddd6b3a4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_19.action = .yes ∧ qualification check_2931ddd6b3a4_19 e = .yes :=
  review_iff check_2931ddd6b3a4_19 e
example : tests check_2931ddd6b3a4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第二十三条（节选）　海关、出入境边防检查机关应当依法对进出口岸的人员、物品、货物以及运输工具进行检查，
首项明确行为的履行义务
-/
def check_2931ddd6b3a4_23 : Rule :=
  ⟨"本条适用范围与共同条件", "海关、出入境边防检查机关", "依法", "对进出口岸的人员、物品、货物以及运输工具进行检查", .duty⟩
theorem rule_2931ddd6b3a4_23 (e : Evidence) :
    review check_2931ddd6b3a4_23 e = outcome check_2931ddd6b3a4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_23.context = .yes ∧ e.party check_2931ddd6b3a4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_23.action = .yes ∧ qualification check_2931ddd6b3a4_23 e = .yes :=
  review_iff check_2931ddd6b3a4_23 e
example : tests check_2931ddd6b3a4_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第二十七条（节选）　网络运营者以及网络空间的创建者、管理者应当履行管理职责，
首项明确行为的履行义务
-/
def check_2931ddd6b3a4_27 : Rule :=
  ⟨"网络运营者以及网络空间的创建者、管理者", "本分句依上下文确定的适用主体", "", "履行管理职责", .duty⟩
theorem rule_2931ddd6b3a4_27 (e : Evidence) :
    review check_2931ddd6b3a4_27 e = outcome check_2931ddd6b3a4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_27.context = .yes ∧ e.party check_2931ddd6b3a4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_27.action = .yes ∧ qualification check_2931ddd6b3a4_27 e = .yes :=
  review_iff check_2931ddd6b3a4_27 e
example : tests check_2931ddd6b3a4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第三十七条（节选）　禁毒委员会或者公安机关应当协调相关单位利用当地医疗卫生资源，
首项明确行为的履行义务
-/
def check_2931ddd6b3a4_37 : Rule :=
  ⟨"本条适用范围与共同条件", "禁毒委员会或者公安机关", "", "协调相关单位利用当地医疗卫生资源", .duty⟩
theorem rule_2931ddd6b3a4_37 (e : Evidence) :
    review check_2931ddd6b3a4_37 e = outcome check_2931ddd6b3a4_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_37.context = .yes ∧ e.party check_2931ddd6b3a4_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_37.action = .yes ∧ qualification check_2931ddd6b3a4_37 e = .yes :=
  review_iff check_2931ddd6b3a4_37 e
example : tests check_2931ddd6b3a4_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第十六条（节选）　自治区应当加强科技创新对公共安全的支撑作用，
首项明确行为的履行义务
-/
def check_a983a44f3999_16 : Rule :=
  ⟨"自治区", "本分句依上下文确定的适用主体", "", "加强科技创新对公共安全的支撑作用", .duty⟩
theorem rule_a983a44f3999_16 (e : Evidence) :
    review check_a983a44f3999_16 e = outcome check_a983a44f3999_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a983a44f3999_16.context = .yes ∧ e.party check_a983a44f3999_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a983a44f3999_16.action = .yes ∧ qualification check_a983a44f3999_16 e = .yes :=
  review_iff check_a983a44f3999_16 e
example : tests check_a983a44f3999_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第四十三条（节选）　县级以上人民政府应当建立超标粮食处置长效机制，
首项明确行为的履行义务
-/
def check_66cf3fe83bc4_43 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "建立超标粮食处置长效机制", .duty⟩
theorem rule_66cf3fe83bc4_43 (e : Evidence) :
    review check_66cf3fe83bc4_43 e = outcome check_66cf3fe83bc4_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_66cf3fe83bc4_43.context = .yes ∧ e.party check_66cf3fe83bc4_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66cf3fe83bc4_43.action = .yes ∧ qualification check_66cf3fe83bc4_43 e = .yes :=
  review_iff check_66cf3fe83bc4_43 e
example : tests check_66cf3fe83bc4_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第十七条（节选）　县级以上人民政府统计机构有权向统计调查对象发出《统计检查查询书》，
首项明确行为的行使权利
-/
def check_411e0661be46_17 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府统计机构", "", "向统计调查对象发出《统计检查查询书》", .right⟩
theorem rule_411e0661be46_17 (e : Evidence) :
    review check_411e0661be46_17 e = outcome check_411e0661be46_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_411e0661be46_17.context = .yes ∧ e.party check_411e0661be46_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_411e0661be46_17.action = .yes ∧ qualification check_411e0661be46_17 e = .yes :=
  review_iff check_411e0661be46_17 e
example : tests check_411e0661be46_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第三十六条（节选）　县级以上卫生健康、公安、司法行政等有关部门以及医疗机构、妇幼保健和计划生育技术服务机构、相关科研机构应当制定艾滋病职业暴露应急预案，
首项明确行为的履行义务
-/
def check_ff72401dd178_36 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上卫生健康、公安、司法行政等有关部门以及医疗机构、妇幼保健和计划生育技术服务机构、相关科研机构", "", "制定艾滋病职业暴露应急预案", .duty⟩
theorem rule_ff72401dd178_36 (e : Evidence) :
    review check_ff72401dd178_36 e = outcome check_ff72401dd178_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_36.context = .yes ∧ e.party check_ff72401dd178_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_36.action = .yes ∧ qualification check_ff72401dd178_36 e = .yes :=
  review_iff check_ff72401dd178_36 e
example : tests check_ff72401dd178_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第三十九条（节选）　县级以上卫生健康行政部门应当将艾滋病防治服务工作纳入医疗机构等级评审体系，
首项明确行为的履行义务
-/
def check_ff72401dd178_39 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上卫生健康行政部门", "", "将艾滋病防治服务工作纳入医疗机构等级评审体系", .duty⟩
theorem rule_ff72401dd178_39 (e : Evidence) :
    review check_ff72401dd178_39 e = outcome check_ff72401dd178_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_39.context = .yes ∧ e.party check_ff72401dd178_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_39.action = .yes ∧ qualification check_ff72401dd178_39 e = .yes :=
  review_iff check_ff72401dd178_39 e
example : tests check_ff72401dd178_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第三十二条（节选）　道路旅客运输、城市客运和危险货物运输车辆应当安装符合国家标准的卫星定位行车安全信息设备，
首项明确行为的履行义务
-/
def check_cf90d061170f_32 : Rule :=
  ⟨"道路旅客运输、城市客运和危险货物运输车辆", "本分句依上下文确定的适用主体", "", "安装符合国家标准的卫星定位行车安全信息设备", .duty⟩
theorem rule_cf90d061170f_32 (e : Evidence) :
    review check_cf90d061170f_32 e = outcome check_cf90d061170f_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf90d061170f_32.context = .yes ∧ e.party check_cf90d061170f_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf90d061170f_32.action = .yes ∧ qualification check_cf90d061170f_32 e = .yes :=
  review_iff check_cf90d061170f_32 e
example : tests check_cf90d061170f_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第二十八条（节选）　法定节假日、春运、暑运等铁路运输高峰期或者恶劣气象时段，铁路运输企业应当采取必要的安全应急管理措施，
首项明确行为的履行义务
-/
def check_4dbc59060259_28 : Rule :=
  ⟨"法定节假日、春运、暑运等铁路运输高峰期或者恶劣气象时段", "铁路运输企业", "", "采取必要的安全应急管理措施", .duty⟩
theorem rule_4dbc59060259_28 (e : Evidence) :
    review check_4dbc59060259_28 e = outcome check_4dbc59060259_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dbc59060259_28.context = .yes ∧ e.party check_4dbc59060259_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dbc59060259_28.action = .yes ∧ qualification check_4dbc59060259_28 e = .yes :=
  review_iff check_4dbc59060259_28 e
example : tests check_4dbc59060259_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a6e41f8169c0
原文节选
第七条（节选）　河段、湖泊、水库、水渠、池塘、人工湖、涉水性经营场所等水域的所有人或者使用人、管理人应当建立健全危险水域巡查、安全隐患整改等预防溺水工作制度，
首项明确行为的履行义务
-/
def check_298db472d5aa_7 : Rule :=
  ⟨"本条适用范围与共同条件", "河段、湖泊、水库、水渠、池塘、人工湖、涉水性经营场所等水域的所有人或者使用人、管理人", "", "建立健全危险水域巡查、安全隐患整改等预防溺水工作制度", .duty⟩
theorem rule_298db472d5aa_7 (e : Evidence) :
    review check_298db472d5aa_7 e = outcome check_298db472d5aa_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_298db472d5aa_7.context = .yes ∧ e.party check_298db472d5aa_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_298db472d5aa_7.action = .yes ∧ qualification check_298db472d5aa_7 e = .yes :=
  review_iff check_298db472d5aa_7 e
example : tests check_298db472d5aa_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第四十五条（节选）　中哈合作中心应当建立车辆查验通道，
首项明确行为的履行义务
-/
def check_8dbf4e1cf7ea_45 : Rule :=
  ⟨"中哈合作中心", "本分句依上下文确定的适用主体", "", "建立车辆查验通道", .duty⟩
theorem rule_8dbf4e1cf7ea_45 (e : Evidence) :
    review check_8dbf4e1cf7ea_45 e = outcome check_8dbf4e1cf7ea_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_8dbf4e1cf7ea_45.context = .yes ∧ e.party check_8dbf4e1cf7ea_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8dbf4e1cf7ea_45.action = .yes ∧ qualification check_8dbf4e1cf7ea_45 e = .yes :=
  review_iff check_8dbf4e1cf7ea_45 e
example : tests check_8dbf4e1cf7ea_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
