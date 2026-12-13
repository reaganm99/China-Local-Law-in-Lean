import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第五十九条（节选）　经省人民政府批准的自贸试验区联动创新区参照本条例的有关规定开展联动创新区建设和发展工作，加强与各片区在政策、产业、平台等方面的协同创新、联动发展。
按参照援引核对办理
-/
def check_91637a509686_59 : Rule :=
  ⟨"经省人民政府批准的自贸试验区联动创新区", "参照", "本条例的有关规定", "开展联动创新区建设和发展工作，加强与各片区在政策、产业、平台等方面的协同创新、联动发展", .analogous⟩
theorem rule_91637a509686_59 (e : Evidence) :
    review check_91637a509686_59 e = success check_91637a509686_59.mode ↔
    e.scope check_91637a509686_59.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_91637a509686_59.authority = .yes ∧ e.version check_91637a509686_59.authority = .yes ∧
    route check_91637a509686_59 e = .yes ∧ e.performed check_91637a509686_59.act = .yes ∧
    e.conformity check_91637a509686_59.authority check_91637a509686_59.act = .yes :=
  success_iff check_91637a509686_59 e
example : tests check_91637a509686_59 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第十二条（节选）　企业、事业单位应当按照规定为专业技术人员提供参加继续教育的必要条件，保证专业技术人员参加继续教育活动的时间。
按明文援引核对办理
-/
def check_8d91c83b2b61_12 : Rule :=
  ⟨"企业、事业单位应当", "按照", "规定", "为专业技术人员提供参加继续教育的必要条件，保证专业技术人员参加继续教育活动的时间", .direct⟩
theorem rule_8d91c83b2b61_12 (e : Evidence) :
    review check_8d91c83b2b61_12 e = success check_8d91c83b2b61_12.mode ↔
    e.scope check_8d91c83b2b61_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8d91c83b2b61_12.authority = .yes ∧ e.version check_8d91c83b2b61_12.authority = .yes ∧
    route check_8d91c83b2b61_12 e = .yes ∧ e.performed check_8d91c83b2b61_12.act = .yes ∧
    e.conformity check_8d91c83b2b61_12.authority check_8d91c83b2b61_12.act = .yes :=
  success_iff check_8d91c83b2b61_12 e
example : tests check_8d91c83b2b61_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第十八条（节选）　交费卡由省物价部门和财政部门按照法律、法规、规章的规定统一制发。
按明文援引核对办理
-/
def check_0ba4a75d5e8c_18 : Rule :=
  ⟨"交费卡由省物价部门和财政部门", "按照", "法律、法规、规章的规定", "统一制发", .direct⟩
theorem rule_0ba4a75d5e8c_18 (e : Evidence) :
    review check_0ba4a75d5e8c_18 e = success check_0ba4a75d5e8c_18.mode ↔
    e.scope check_0ba4a75d5e8c_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0ba4a75d5e8c_18.authority = .yes ∧ e.version check_0ba4a75d5e8c_18.authority = .yes ∧
    route check_0ba4a75d5e8c_18 e = .yes ∧ e.performed check_0ba4a75d5e8c_18.act = .yes ∧
    e.conformity check_0ba4a75d5e8c_18.authority check_0ba4a75d5e8c_18.act = .yes :=
  success_iff check_0ba4a75d5e8c_18 e
example : tests check_0ba4a75d5e8c_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第二十四条（节选）　鼓励、引导和保护个体工商户和私营企业按照国家有关规定从事种植业、养殖业、林业和开发荒山、荒地、荒水、荒滩以及农产品加工、运销等发展农村经济的项目。
按明文援引核对办理
-/
def check_0ba4a75d5e8c_24 : Rule :=
  ⟨"鼓励、引导和保护个体工商户和私营企业", "按照", "国家有关规定", "从事种植业、养殖业、林业和开发荒山、荒地、荒水、荒滩以及农产品加工、运销等发展农村经济的项目", .direct⟩
theorem rule_0ba4a75d5e8c_24 (e : Evidence) :
    review check_0ba4a75d5e8c_24 e = success check_0ba4a75d5e8c_24.mode ↔
    e.scope check_0ba4a75d5e8c_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0ba4a75d5e8c_24.authority = .yes ∧ e.version check_0ba4a75d5e8c_24.authority = .yes ∧
    route check_0ba4a75d5e8c_24 e = .yes ∧ e.performed check_0ba4a75d5e8c_24.act = .yes ∧
    e.conformity check_0ba4a75d5e8c_24.authority check_0ba4a75d5e8c_24.act = .yes :=
  success_iff check_0ba4a75d5e8c_24 e
example : tests check_0ba4a75d5e8c_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第十八条（节选）　省人大常委会按照规定向社会公布任免的地方国家机关工作人员。
按明文援引核对办理
-/
def check_07c036b9f43e_18 : Rule :=
  ⟨"省人大常委会", "按照", "规定", "向社会公布任免的地方国家机关工作人员", .direct⟩
theorem rule_07c036b9f43e_18 (e : Evidence) :
    review check_07c036b9f43e_18 e = success check_07c036b9f43e_18.mode ↔
    e.scope check_07c036b9f43e_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_07c036b9f43e_18.authority = .yes ∧ e.version check_07c036b9f43e_18.authority = .yes ∧
    route check_07c036b9f43e_18 e = .yes ∧ e.performed check_07c036b9f43e_18.act = .yes ∧
    e.conformity check_07c036b9f43e_18.authority check_07c036b9f43e_18.act = .yes :=
  success_iff check_07c036b9f43e_18 e
example : tests check_07c036b9f43e_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第四十一条（节选）　省人民代表大会代表向省人民代表大会提出的对各方面工作的建议、批评和意见，依照《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》的规定处理。
按明文援引核对办理
-/
def check_b8a7c30951b7_41 : Rule :=
  ⟨"省人民代表大会代表向省人民代表大会提出的对各方面工作的建议、批评和意见，", "依照", "《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》的规定", "处理", .direct⟩
theorem rule_b8a7c30951b7_41 (e : Evidence) :
    review check_b8a7c30951b7_41 e = success check_b8a7c30951b7_41.mode ↔
    e.scope check_b8a7c30951b7_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b8a7c30951b7_41.authority = .yes ∧ e.version check_b8a7c30951b7_41.authority = .yes ∧
    route check_b8a7c30951b7_41 e = .yes ∧ e.performed check_b8a7c30951b7_41.act = .yes ∧
    e.conformity check_b8a7c30951b7_41.authority check_b8a7c30951b7_41.act = .yes :=
  success_iff check_b8a7c30951b7_41 e
example : tests check_b8a7c30951b7_41 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第五十条（节选）　全省国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_b8a7c30951b7_50 : Rule :=
  ⟨"全省国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_b8a7c30951b7_50 (e : Evidence) :
    review check_b8a7c30951b7_50 e = success check_b8a7c30951b7_50.mode ↔
    e.scope check_b8a7c30951b7_50.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b8a7c30951b7_50.authority = .yes ∧ e.version check_b8a7c30951b7_50.authority = .yes ∧
    route check_b8a7c30951b7_50 e = .yes ∧ e.performed check_b8a7c30951b7_50.act = .yes ∧
    e.conformity check_b8a7c30951b7_50.authority check_b8a7c30951b7_50.act = .yes :=
  success_iff check_b8a7c30951b7_50 e
example : tests check_b8a7c30951b7_50 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第三十条（节选）　供电企业与其他用户签订供用电合同，可以参照前款规定执行。
按参照援引核对办理
-/
def check_84dfb87b5f1a_30 : Rule :=
  ⟨"供电企业与其他用户签订供用电合同，可以", "参照", "前款规定", "执行", .analogous⟩
theorem rule_84dfb87b5f1a_30 (e : Evidence) :
    review check_84dfb87b5f1a_30 e = success check_84dfb87b5f1a_30.mode ↔
    e.scope check_84dfb87b5f1a_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_84dfb87b5f1a_30.authority = .yes ∧ e.version check_84dfb87b5f1a_30.authority = .yes ∧
    route check_84dfb87b5f1a_30 e = .yes ∧ e.performed check_84dfb87b5f1a_30.act = .yes ∧
    e.conformity check_84dfb87b5f1a_30.authority check_84dfb87b5f1a_30.act = .yes :=
  success_iff check_84dfb87b5f1a_30 e
example : tests check_84dfb87b5f1a_30 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第三十八条（节选）　但损害由多个原因造成的，按照本条例第三十五条的规定确定各方当事人的民事责任。
按明文援引核对办理
-/
def check_84dfb87b5f1a_38 : Rule :=
  ⟨"但损害由多个原因造成的，", "按照", "本条例第三十五条的规定", "确定各方当事人的民事责任", .direct⟩
theorem rule_84dfb87b5f1a_38 (e : Evidence) :
    review check_84dfb87b5f1a_38 e = success check_84dfb87b5f1a_38.mode ↔
    e.scope check_84dfb87b5f1a_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_84dfb87b5f1a_38.authority = .yes ∧ e.version check_84dfb87b5f1a_38.authority = .yes ∧
    route check_84dfb87b5f1a_38 e = .yes ∧ e.performed check_84dfb87b5f1a_38.act = .yes ∧
    e.conformity check_84dfb87b5f1a_38.authority check_84dfb87b5f1a_38.act = .yes :=
  success_iff check_84dfb87b5f1a_38 e
example : tests check_84dfb87b5f1a_38 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第四十条（节选）　民族自治地方的县乡企业，按照有关规定设立技术开发基金。
按明文援引核对办理
-/
def check_7a5747c9611a_40 : Rule :=
  ⟨"民族自治地方的县乡企业，", "按照", "有关规定", "设立技术开发基金", .direct⟩
theorem rule_7a5747c9611a_40 (e : Evidence) :
    review check_7a5747c9611a_40 e = success check_7a5747c9611a_40.mode ↔
    e.scope check_7a5747c9611a_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7a5747c9611a_40.authority = .yes ∧ e.version check_7a5747c9611a_40.authority = .yes ∧
    route check_7a5747c9611a_40 e = .yes ∧ e.performed check_7a5747c9611a_40.act = .yes ∧
    e.conformity check_7a5747c9611a_40.authority check_7a5747c9611a_40.act = .yes :=
  success_iff check_7a5747c9611a_40 e
example : tests check_7a5747c9611a_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文节选
第十条（节选）　从事社区居民服务业的，按照国家规定减免营业税和所得税。
按明文援引核对办理
-/
def check_1a799242c1e6_10 : Rule :=
  ⟨"从事社区居民服务业的，", "按照", "国家规定", "减免营业税和所得税", .direct⟩
theorem rule_1a799242c1e6_10 (e : Evidence) :
    review check_1a799242c1e6_10 e = success check_1a799242c1e6_10.mode ↔
    e.scope check_1a799242c1e6_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1a799242c1e6_10.authority = .yes ∧ e.version check_1a799242c1e6_10.authority = .yes ∧
    route check_1a799242c1e6_10 e = .yes ∧ e.performed check_1a799242c1e6_10.act = .yes ∧
    e.conformity check_1a799242c1e6_10.authority check_1a799242c1e6_10.act = .yes :=
  success_iff check_1a799242c1e6_10 e
example : tests check_1a799242c1e6_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第三十一条（节选）　历史文化名城保护范围内建设项目的相关审批手续，按照有关法律、法规的规定办理。
按明文援引核对办理
-/
def check_de6d0d43c97f_31 : Rule :=
  ⟨"历史文化名城保护范围内建设项目的相关审批手续，", "按照", "有关法律、法规的规定", "办理", .direct⟩
theorem rule_de6d0d43c97f_31 (e : Evidence) :
    review check_de6d0d43c97f_31 e = success check_de6d0d43c97f_31.mode ↔
    e.scope check_de6d0d43c97f_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_de6d0d43c97f_31.authority = .yes ∧ e.version check_de6d0d43c97f_31.authority = .yes ∧
    route check_de6d0d43c97f_31 e = .yes ∧ e.performed check_de6d0d43c97f_31.act = .yes ∧
    e.conformity check_de6d0d43c97f_31.authority check_de6d0d43c97f_31.act = .yes :=
  success_iff check_de6d0d43c97f_31 e
example : tests check_de6d0d43c97f_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第二十三条（节选）　少数民族代表选举的其他事项，按照本实施细则有关条款的规定办理。
按明文援引核对办理
-/
def check_dbd3652ddcc7_23 : Rule :=
  ⟨"少数民族代表选举的其他事项，", "按照", "本实施细则有关条款的规定", "办理", .direct⟩
theorem rule_dbd3652ddcc7_23 (e : Evidence) :
    review check_dbd3652ddcc7_23 e = success check_dbd3652ddcc7_23.mode ↔
    e.scope check_dbd3652ddcc7_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_dbd3652ddcc7_23.authority = .yes ∧ e.version check_dbd3652ddcc7_23.authority = .yes ∧
    route check_dbd3652ddcc7_23 e = .yes ∧ e.performed check_dbd3652ddcc7_23.act = .yes ∧
    e.conformity check_dbd3652ddcc7_23.authority check_dbd3652ddcc7_23.act = .yes :=
  success_iff check_dbd3652ddcc7_23 e
example : tests check_dbd3652ddcc7_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第四十六条（节选）　国有土地使用权作价出资或者入股，应当持有关批准文件按照规定办理出资或者入股手续。
按明文援引核对办理
-/
def check_05f6355fd45e_46 : Rule :=
  ⟨"国有土地使用权作价出资或者入股，应当持有关批准文件", "按照", "规定", "办理出资或者入股手续", .direct⟩
theorem rule_05f6355fd45e_46 (e : Evidence) :
    review check_05f6355fd45e_46 e = success check_05f6355fd45e_46.mode ↔
    e.scope check_05f6355fd45e_46.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_05f6355fd45e_46.authority = .yes ∧ e.version check_05f6355fd45e_46.authority = .yes ∧
    route check_05f6355fd45e_46 e = .yes ∧ e.performed check_05f6355fd45e_46.act = .yes ∧
    e.conformity check_05f6355fd45e_46.authority check_05f6355fd45e_46.act = .yes :=
  success_iff check_05f6355fd45e_46 e
example : tests check_05f6355fd45e_46 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第十二条（节选）　城市总体规划和控制性详细规划的编制、审批按照城乡规划法律、法规的规定执行。
按明文援引核对办理
-/
def check_bba0e05a6b9b_12 : Rule :=
  ⟨"城市总体规划和控制性详细规划的编制、审批", "按照", "城乡规划法律、法规的规定", "执行", .direct⟩
theorem rule_bba0e05a6b9b_12 (e : Evidence) :
    review check_bba0e05a6b9b_12 e = success check_bba0e05a6b9b_12.mode ↔
    e.scope check_bba0e05a6b9b_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bba0e05a6b9b_12.authority = .yes ∧ e.version check_bba0e05a6b9b_12.authority = .yes ∧
    route check_bba0e05a6b9b_12 e = .yes ∧ e.performed check_bba0e05a6b9b_12.act = .yes ∧
    e.conformity check_bba0e05a6b9b_12.authority check_bba0e05a6b9b_12.act = .yes :=
  success_iff check_bba0e05a6b9b_12 e
example : tests check_bba0e05a6b9b_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第六条（节选）　外来投资企业除享受国家的有关政策外，还可以按照规定享受本省的优惠政策。
按明文援引核对办理
-/
def check_29ddc9b31494_6 : Rule :=
  ⟨"外来投资企业除享受国家的有关政策外，还可以", "按照", "规定", "享受本省的优惠政策", .direct⟩
theorem rule_29ddc9b31494_6 (e : Evidence) :
    review check_29ddc9b31494_6 e = success check_29ddc9b31494_6.mode ↔
    e.scope check_29ddc9b31494_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_29ddc9b31494_6.authority = .yes ∧ e.version check_29ddc9b31494_6.authority = .yes ∧
    route check_29ddc9b31494_6 e = .yes ∧ e.performed check_29ddc9b31494_6.act = .yes ∧
    e.conformity check_29ddc9b31494_6.authority check_29ddc9b31494_6.act = .yes :=
  success_iff check_29ddc9b31494_6 e
example : tests check_29ddc9b31494_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第二十四条（节选）　前款所列人员使用索道、观光车、游艇等服务设施的，应当按照相关规定支付费用。
按明文援引核对办理
-/
def check_e4e4c62831a2_24 : Rule :=
  ⟨"前款所列人员使用索道、观光车、游艇等服务设施的，应当", "按照", "相关规定", "支付费用", .direct⟩
theorem rule_e4e4c62831a2_24 (e : Evidence) :
    review check_e4e4c62831a2_24 e = success check_e4e4c62831a2_24.mode ↔
    e.scope check_e4e4c62831a2_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e4e4c62831a2_24.authority = .yes ∧ e.version check_e4e4c62831a2_24.authority = .yes ∧
    route check_e4e4c62831a2_24 e = .yes ∧ e.performed check_e4e4c62831a2_24.act = .yes ∧
    e.conformity check_e4e4c62831a2_24.authority check_e4e4c62831a2_24.act = .yes :=
  success_iff check_e4e4c62831a2_24 e
example : tests check_e4e4c62831a2_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第二条（节选）　本省各级人民代表大会代表是本省各级国家权力机关组成人员，依照法律规定选举产生，每届任期五年，从每届本级人民代表大会举行第一次会议开始，到下届本级人民代表大会举行第一次会议为止。
按明文援引核对办理
-/
def check_45c62a798ac7_2 : Rule :=
  ⟨"本省各级人民代表大会代表是本省各级国家权力机关组成人员，", "依照", "法律规定", "选举产生，每届任期五年，从每届本级人民代表大会举行第一次会议开始，到下届本级人民代表大会举行第一次会议为止", .direct⟩
theorem rule_45c62a798ac7_2 (e : Evidence) :
    review check_45c62a798ac7_2 e = success check_45c62a798ac7_2.mode ↔
    e.scope check_45c62a798ac7_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_45c62a798ac7_2.authority = .yes ∧ e.version check_45c62a798ac7_2.authority = .yes ∧
    route check_45c62a798ac7_2 e = .yes ∧ e.performed check_45c62a798ac7_2.act = .yes ∧
    e.conformity check_45c62a798ac7_2.authority check_45c62a798ac7_2.act = .yes :=
  success_iff check_45c62a798ac7_2 e
example : tests check_45c62a798ac7_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第二十九条（节选）　常务委员会组成人员对本章规定的有关报告审议意见的整理、审议意见交本级人民政府研究处理的程序依照本办法第十七条、第十八条、第十九条的规定办理。
按明文援引核对办理
-/
def check_3bc990566fe4_29 : Rule :=
  ⟨"常务委员会组成人员对本章规定的有关报告审议意见的整理、审议意见交本级人民政府研究处理的程序", "依照", "本办法第十七条、第十八条、第十九条的规定", "办理", .direct⟩
theorem rule_3bc990566fe4_29 (e : Evidence) :
    review check_3bc990566fe4_29 e = success check_3bc990566fe4_29.mode ↔
    e.scope check_3bc990566fe4_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3bc990566fe4_29.authority = .yes ∧ e.version check_3bc990566fe4_29.authority = .yes ∧
    route check_3bc990566fe4_29 e = .yes ∧ e.performed check_3bc990566fe4_29.act = .yes ∧
    e.conformity check_3bc990566fe4_29.authority check_3bc990566fe4_29.act = .yes :=
  success_iff check_3bc990566fe4_29 e
example : tests check_3bc990566fe4_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第二十七条（节选）　工资总额的组成按照国家的有关规定确定。
按明文援引核对办理
-/
def check_422f3b11db0d_27 : Rule :=
  ⟨"工资总额的组成", "按照", "国家的有关规定", "确定", .direct⟩
theorem rule_422f3b11db0d_27 (e : Evidence) :
    review check_422f3b11db0d_27 e = success check_422f3b11db0d_27.mode ↔
    e.scope check_422f3b11db0d_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_422f3b11db0d_27.authority = .yes ∧ e.version check_422f3b11db0d_27.authority = .yes ∧
    route check_422f3b11db0d_27 e = .yes ∧ e.performed check_422f3b11db0d_27.act = .yes ∧
    e.conformity check_422f3b11db0d_27.authority check_422f3b11db0d_27.act = .yes :=
  success_iff check_422f3b11db0d_27 e
example : tests check_422f3b11db0d_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第二十四条（节选）　非国有企业的归侨、侨眷职工出境探亲，参照本条各款规定办理。
按参照援引核对办理
-/
def check_e50a3e8d0d6a_24 : Rule :=
  ⟨"非国有企业的归侨、侨眷职工出境探亲，", "参照", "本条各款规定", "办理", .analogous⟩
theorem rule_e50a3e8d0d6a_24 (e : Evidence) :
    review check_e50a3e8d0d6a_24 e = success check_e50a3e8d0d6a_24.mode ↔
    e.scope check_e50a3e8d0d6a_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e50a3e8d0d6a_24.authority = .yes ∧ e.version check_e50a3e8d0d6a_24.authority = .yes ∧
    route check_e50a3e8d0d6a_24 e = .yes ∧ e.performed check_e50a3e8d0d6a_24.act = .yes ∧
    e.conformity check_e50a3e8d0d6a_24.authority check_e50a3e8d0d6a_24.act = .yes :=
  success_iff check_e50a3e8d0d6a_24 e
example : tests check_e50a3e8d0d6a_24 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第二十六条（节选）　在企业工作的归侨职工退休时，退休金的发放办法，参照前款规定执行。
按参照援引核对办理
-/
def check_e50a3e8d0d6a_26 : Rule :=
  ⟨"在企业工作的归侨职工退休时，退休金的发放办法，", "参照", "前款规定", "执行", .analogous⟩
theorem rule_e50a3e8d0d6a_26 (e : Evidence) :
    review check_e50a3e8d0d6a_26 e = success check_e50a3e8d0d6a_26.mode ↔
    e.scope check_e50a3e8d0d6a_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e50a3e8d0d6a_26.authority = .yes ∧ e.version check_e50a3e8d0d6a_26.authority = .yes ∧
    route check_e50a3e8d0d6a_26 e = .yes ∧ e.performed check_e50a3e8d0d6a_26.act = .yes ∧
    e.conformity check_e50a3e8d0d6a_26.authority check_e50a3e8d0d6a_26.act = .yes :=
  success_iff check_e50a3e8d0d6a_26 e
example : tests check_e50a3e8d0d6a_26 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第八条（节选）　地震灾区区域性抗震设防要求需要变更的，由省地震工作主管部门按照规定报国家有关部门审批。
按明文援引核对办理
-/
def check_6f45621a6835_8 : Rule :=
  ⟨"地震灾区区域性抗震设防要求需要变更的，由省地震工作主管部门", "按照", "规定", "报国家有关部门审批", .direct⟩
theorem rule_6f45621a6835_8 (e : Evidence) :
    review check_6f45621a6835_8 e = success check_6f45621a6835_8.mode ↔
    e.scope check_6f45621a6835_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6f45621a6835_8.authority = .yes ∧ e.version check_6f45621a6835_8.authority = .yes ∧
    route check_6f45621a6835_8 e = .yes ∧ e.performed check_6f45621a6835_8.act = .yes ∧
    e.conformity check_6f45621a6835_8.authority check_6f45621a6835_8.act = .yes :=
  success_iff check_6f45621a6835_8 e
example : tests check_6f45621a6835_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第四十五条（节选）　使用国家行政编制，由国家财政拨款的党委机关、政协机关、民主党派和工商联机关、工青妇等群众团体机关的机构编制管理，参照本条例的规定执行。
按参照援引核对办理
-/
def check_9e3bf129cc3b_45 : Rule :=
  ⟨"使用国家行政编制，由国家财政拨款的党委机关、政协机关、民主党派和工商联机关、工青妇等群众团体机关的机构编制管理，", "参照", "本条例的规定", "执行", .analogous⟩
theorem rule_9e3bf129cc3b_45 (e : Evidence) :
    review check_9e3bf129cc3b_45 e = success check_9e3bf129cc3b_45.mode ↔
    e.scope check_9e3bf129cc3b_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9e3bf129cc3b_45.authority = .yes ∧ e.version check_9e3bf129cc3b_45.authority = .yes ∧
    route check_9e3bf129cc3b_45 e = .yes ∧ e.performed check_9e3bf129cc3b_45.act = .yes ∧
    e.conformity check_9e3bf129cc3b_45.authority check_9e3bf129cc3b_45.act = .yes :=
  success_iff check_9e3bf129cc3b_45 e
example : tests check_9e3bf129cc3b_45 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第七条（节选）　具体补偿办法由省人民政府按照国家有关规定制定。
按明文援引核对办理
-/
def check_92400f06f3dc_7 : Rule :=
  ⟨"具体补偿办法由省人民政府", "按照", "国家有关规定", "制定", .direct⟩
theorem rule_92400f06f3dc_7 (e : Evidence) :
    review check_92400f06f3dc_7 e = success check_92400f06f3dc_7.mode ↔
    e.scope check_92400f06f3dc_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_92400f06f3dc_7.authority = .yes ∧ e.version check_92400f06f3dc_7.authority = .yes ∧
    route check_92400f06f3dc_7 e = .yes ∧ e.performed check_92400f06f3dc_7.act = .yes ∧
    e.conformity check_92400f06f3dc_7.authority check_92400f06f3dc_7.act = .yes :=
  success_iff check_92400f06f3dc_7 e
example : tests check_92400f06f3dc_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第二十条（节选）　机场净空保护区域内，实施人工影响天气作业的，依照国家有关规定执行。
按明文援引核对办理
-/
def check_bbc689f75d0d_20 : Rule :=
  ⟨"机场净空保护区域内，实施人工影响天气作业的，", "依照", "国家有关规定", "执行", .direct⟩
theorem rule_bbc689f75d0d_20 (e : Evidence) :
    review check_bbc689f75d0d_20 e = success check_bbc689f75d0d_20.mode ↔
    e.scope check_bbc689f75d0d_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bbc689f75d0d_20.authority = .yes ∧ e.version check_bbc689f75d0d_20.authority = .yes ∧
    route check_bbc689f75d0d_20 e = .yes ∧ e.performed check_bbc689f75d0d_20.act = .yes ∧
    e.conformity check_bbc689f75d0d_20.authority check_bbc689f75d0d_20.act = .yes :=
  success_iff check_bbc689f75d0d_20 e
example : tests check_bbc689f75d0d_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第二十六条（节选）　气象计量器具应当依照《中华人民共和国计量法》的有关规定，经气象计量检定机构检定。
按明文援引核对办理
-/
def check_c062fce615cc_26 : Rule :=
  ⟨"气象计量器具应当", "依照", "《中华人民共和国计量法》的有关规定", "经气象计量检定机构检定", .direct⟩
theorem rule_c062fce615cc_26 (e : Evidence) :
    review check_c062fce615cc_26 e = success check_c062fce615cc_26.mode ↔
    e.scope check_c062fce615cc_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c062fce615cc_26.authority = .yes ∧ e.version check_c062fce615cc_26.authority = .yes ∧
    route check_c062fce615cc_26 e = .yes ∧ e.performed check_c062fce615cc_26.act = .yes ∧
    e.conformity check_c062fce615cc_26.authority check_c062fce615cc_26.act = .yes :=
  success_iff check_c062fce615cc_26 e
example : tests check_c062fce615cc_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第三十三条（节选）　迁建费用参照测绘工程产品价格标准等相关规定执行。
按参照援引核对办理
-/
def check_b472300564e1_33 : Rule :=
  ⟨"迁建费用", "参照", "测绘工程产品价格标准等相关规定", "执行", .analogous⟩
theorem rule_b472300564e1_33 (e : Evidence) :
    review check_b472300564e1_33 e = success check_b472300564e1_33.mode ↔
    e.scope check_b472300564e1_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b472300564e1_33.authority = .yes ∧ e.version check_b472300564e1_33.authority = .yes ∧
    route check_b472300564e1_33 e = .yes ∧ e.performed check_b472300564e1_33.act = .yes ∧
    e.conformity check_b472300564e1_33.authority check_b472300564e1_33.act = .yes :=
  success_iff check_b472300564e1_33 e
example : tests check_b472300564e1_33 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第三条（节选）　本省行政区域内从事生产和服务活动的单位以及从事相关管理活动的部门，依照本条例规定，组织、实施清洁生产。
按明文援引核对办理
-/
def check_a63e96a1814e_3 : Rule :=
  ⟨"本省行政区域内从事生产和服务活动的单位以及从事相关管理活动的部门，", "依照", "本条例规定", "组织、实施清洁生产", .direct⟩
theorem rule_a63e96a1814e_3 (e : Evidence) :
    review check_a63e96a1814e_3 e = success check_a63e96a1814e_3.mode ↔
    e.scope check_a63e96a1814e_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a63e96a1814e_3.authority = .yes ∧ e.version check_a63e96a1814e_3.authority = .yes ∧
    route check_a63e96a1814e_3 e = .yes ∧ e.performed check_a63e96a1814e_3.act = .yes ∧
    e.conformity check_a63e96a1814e_3.authority check_a63e96a1814e_3.act = .yes :=
  success_iff check_a63e96a1814e_3 e
example : tests check_a63e96a1814e_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第十六条（节选）　公共信用信息提供单位应当按照法律、法规和国家有关规定，在本部门网站、本级政府门户网站或者其他指定的网站公开相关公共信用信息。
按明文援引核对办理
-/
def check_646339c1cae0_16 : Rule :=
  ⟨"公共信用信息提供单位应当", "按照", "法律、法规和国家有关规定", "在本部门网站、本级政府门户网站或者其他指定的网站公开相关公共信用信息", .direct⟩
theorem rule_646339c1cae0_16 (e : Evidence) :
    review check_646339c1cae0_16 e = success check_646339c1cae0_16.mode ↔
    e.scope check_646339c1cae0_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_646339c1cae0_16.authority = .yes ∧ e.version check_646339c1cae0_16.authority = .yes ∧
    route check_646339c1cae0_16 e = .yes ∧ e.performed check_646339c1cae0_16.act = .yes ∧
    e.conformity check_646339c1cae0_16.authority check_646339c1cae0_16.act = .yes :=
  success_iff check_646339c1cae0_16 e
example : tests check_646339c1cae0_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第四十五条（节选）　在程海从事渔业捕捞的单位和个人，应当向程海管理机构申请捕捞许可证，并按照规定缴纳渔业资源增殖保护费。
按明文援引核对办理
-/
def check_aa0082819e1f_45 : Rule :=
  ⟨"在程海从事渔业捕捞的单位和个人，应当向程海管理机构申请捕捞许可证，并", "按照", "规定", "缴纳渔业资源增殖保护费", .direct⟩
theorem rule_aa0082819e1f_45 (e : Evidence) :
    review check_aa0082819e1f_45 e = success check_aa0082819e1f_45.mode ↔
    e.scope check_aa0082819e1f_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_aa0082819e1f_45.authority = .yes ∧ e.version check_aa0082819e1f_45.authority = .yes ∧
    route check_aa0082819e1f_45 e = .yes ∧ e.performed check_aa0082819e1f_45.act = .yes ∧
    e.conformity check_aa0082819e1f_45.authority check_aa0082819e1f_45.act = .yes :=
  success_iff check_aa0082819e1f_45 e
example : tests check_aa0082819e1f_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第二十四条（节选）　使用捐赠物资开展人道救助工作所产生的实际成本，按照有关规定从财政支持的资金或者捐赠资金中据实列支。
按明文援引核对办理
-/
def check_73c3d006b287_24 : Rule :=
  ⟨"使用捐赠物资开展人道救助工作所产生的实际成本，", "按照", "有关规定", "从财政支持的资金或者捐赠资金中据实列支", .direct⟩
theorem rule_73c3d006b287_24 (e : Evidence) :
    review check_73c3d006b287_24 e = success check_73c3d006b287_24.mode ↔
    e.scope check_73c3d006b287_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_73c3d006b287_24.authority = .yes ∧ e.version check_73c3d006b287_24.authority = .yes ∧
    route check_73c3d006b287_24 e = .yes ∧ e.performed check_73c3d006b287_24.act = .yes ∧
    e.conformity check_73c3d006b287_24.authority check_73c3d006b287_24.act = .yes :=
  success_iff check_73c3d006b287_24 e
example : tests check_73c3d006b287_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第十一条（节选）　采伐林木的单位或者个人必须在采伐的当年或者次年，按照有关规定完成更新造林任务。
按明文援引核对办理
-/
def check_7b28f62dd237_11 : Rule :=
  ⟨"采伐林木的单位或者个人必须在采伐的当年或者次年，", "按照", "有关规定", "完成更新造林任务", .direct⟩
theorem rule_7b28f62dd237_11 (e : Evidence) :
    review check_7b28f62dd237_11 e = success check_7b28f62dd237_11.mode ↔
    e.scope check_7b28f62dd237_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7b28f62dd237_11.authority = .yes ∧ e.version check_7b28f62dd237_11.authority = .yes ∧
    route check_7b28f62dd237_11 e = .yes ∧ e.performed check_7b28f62dd237_11.act = .yes ∧
    e.conformity check_7b28f62dd237_11.authority check_7b28f62dd237_11.act = .yes :=
  success_iff check_7b28f62dd237_11 e
example : tests check_7b28f62dd237_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第十九条（节选）　民办非企业单位和其他经济组织的职工代表大会职权，参照本章第十七条或者第十八条的规定执行。
按参照援引核对办理
-/
def check_70e25de10976_19 : Rule :=
  ⟨"民办非企业单位和其他经济组织的职工代表大会职权，", "参照", "本章第十七条或者第十八条的规定", "执行", .analogous⟩
theorem rule_70e25de10976_19 (e : Evidence) :
    review check_70e25de10976_19 e = success check_70e25de10976_19.mode ↔
    e.scope check_70e25de10976_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_70e25de10976_19.authority = .yes ∧ e.version check_70e25de10976_19.authority = .yes ∧
    route check_70e25de10976_19 e = .yes ∧ e.performed check_70e25de10976_19.act = .yes ∧
    e.conformity check_70e25de10976_19.authority check_70e25de10976_19.act = .yes :=
  success_iff check_70e25de10976_19 e
example : tests check_70e25de10976_19 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第三十二条（节选）　劳动保障行政部门、人事行政部门对侵犯职工劳动权益的行为应当依照法律、法规和本条例的规定及时查处。
按明文援引核对办理
-/
def check_64f566872831_32 : Rule :=
  ⟨"劳动保障行政部门、人事行政部门对侵犯职工劳动权益的行为应当", "依照", "法律、法规和本条例的规定", "及时查处", .direct⟩
theorem rule_64f566872831_32 (e : Evidence) :
    review check_64f566872831_32 e = success check_64f566872831_32.mode ↔
    e.scope check_64f566872831_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_64f566872831_32.authority = .yes ∧ e.version check_64f566872831_32.authority = .yes ∧
    route check_64f566872831_32 e = .yes ∧ e.performed check_64f566872831_32.act = .yes ∧
    e.conformity check_64f566872831_32.authority check_64f566872831_32.act = .yes :=
  success_iff check_64f566872831_32 e
example : tests check_64f566872831_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第五十一条（节选）　城市出租车、城市公共汽车客运和城市轨道交通的管理按照国家有关规定执行。
按明文援引核对办理
-/
def check_6110da471c08_51 : Rule :=
  ⟨"城市出租车、城市公共汽车客运和城市轨道交通的管理", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_6110da471c08_51 (e : Evidence) :
    review check_6110da471c08_51 e = success check_6110da471c08_51.mode ↔
    e.scope check_6110da471c08_51.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6110da471c08_51.authority = .yes ∧ e.version check_6110da471c08_51.authority = .yes ∧
    route check_6110da471c08_51 e = .yes ∧ e.performed check_6110da471c08_51.act = .yes ∧
    e.conformity check_6110da471c08_51.authority check_6110da471c08_51.act = .yes :=
  success_iff check_6110da471c08_51 e
example : tests check_6110da471c08_51 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第二十七条（节选）　抗震加固工程应当执行基本建设程序，符合相应的抗震设防要求，按照规定办理相关手续，保证质量和安全。
按明文援引核对办理
-/
def check_d4cbab675a47_27 : Rule :=
  ⟨"抗震加固工程应当执行基本建设程序，符合相应的抗震设防要求，", "按照", "规定", "办理相关手续，保证质量和安全", .direct⟩
theorem rule_d4cbab675a47_27 (e : Evidence) :
    review check_d4cbab675a47_27 e = success check_d4cbab675a47_27.mode ↔
    e.scope check_d4cbab675a47_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d4cbab675a47_27.authority = .yes ∧ e.version check_d4cbab675a47_27.authority = .yes ∧
    route check_d4cbab675a47_27 e = .yes ∧ e.performed check_d4cbab675a47_27.act = .yes ∧
    e.conformity check_d4cbab675a47_27.authority check_d4cbab675a47_27.act = .yes :=
  success_iff check_d4cbab675a47_27 e
example : tests check_d4cbab675a47_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第七条（节选）　非税收入的项目和标准，应当根据法律、法规、规章和国务院及其有关部门、省人民政府的有关规定设定和审批。
按明文援引核对办理
-/
def check_177328e32259_7 : Rule :=
  ⟨"非税收入的项目和标准，应当", "根据", "法律、法规、规章和国务院及其有关部门、省人民政府的有关规定", "设定和审批", .direct⟩
theorem rule_177328e32259_7 (e : Evidence) :
    review check_177328e32259_7 e = success check_177328e32259_7.mode ↔
    e.scope check_177328e32259_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_177328e32259_7.authority = .yes ∧ e.version check_177328e32259_7.authority = .yes ∧
    route check_177328e32259_7 e = .yes ∧ e.performed check_177328e32259_7.act = .yes ∧
    e.conformity check_177328e32259_7.authority check_177328e32259_7.act = .yes :=
  success_iff check_177328e32259_7 e
example : tests check_177328e32259_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
