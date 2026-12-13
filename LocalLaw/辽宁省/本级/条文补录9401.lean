import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第二条（节选）　乡、镇人民代表大会是地方国家权力机关，依照宪法、地方组织法和本条例的规定行使职权。
按明文援引核对办理
-/
def check_645dd113abd4_2 : Rule :=
  ⟨"乡、镇人民代表大会是地方国家权力机关，", "依照", "宪法、地方组织法和本条例的规定", "行使职权", .direct⟩
theorem rule_645dd113abd4_2 (e : Evidence) :
    review check_645dd113abd4_2 e = success check_645dd113abd4_2.mode ↔
    e.scope check_645dd113abd4_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_645dd113abd4_2.authority = .yes ∧ e.version check_645dd113abd4_2.authority = .yes ∧
    route check_645dd113abd4_2 e = .yes ∧ e.performed check_645dd113abd4_2.act = .yes ∧
    e.conformity check_645dd113abd4_2.authority check_645dd113abd4_2.act = .yes :=
  success_iff check_645dd113abd4_2 e
example : tests check_645dd113abd4_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第十条（节选）　严格执行请示报告制度，立法工作中的重大事项，按照党领导立法工作的有关规定及时请示报告。
按明文援引核对办理
-/
def check_98337048664b_10 : Rule :=
  ⟨"严格执行请示报告制度，立法工作中的重大事项，", "按照", "党领导立法工作的有关规定", "及时请示报告", .direct⟩
theorem rule_98337048664b_10 (e : Evidence) :
    review check_98337048664b_10 e = success check_98337048664b_10.mode ↔
    e.scope check_98337048664b_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_98337048664b_10.authority = .yes ∧ e.version check_98337048664b_10.authority = .yes ∧
    route check_98337048664b_10 e = .yes ∧ e.performed check_98337048664b_10.act = .yes ∧
    e.conformity check_98337048664b_10.authority check_98337048664b_10.act = .yes :=
  success_iff check_98337048664b_10 e
example : tests check_98337048664b_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第七十条（节选）　省人民政府和设区的市人民政府制定的规章的备案审查，按照《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》的规定执行。
按明文援引核对办理
-/
def check_98337048664b_70 : Rule :=
  ⟨"省人民政府和设区的市人民政府制定的规章的备案审查，", "按照", "《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》的规定", "执行", .direct⟩
theorem rule_98337048664b_70 (e : Evidence) :
    review check_98337048664b_70 e = success check_98337048664b_70.mode ↔
    e.scope check_98337048664b_70.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_98337048664b_70.authority = .yes ∧ e.version check_98337048664b_70.authority = .yes ∧
    route check_98337048664b_70 e = .yes ∧ e.performed check_98337048664b_70.act = .yes ∧
    e.conformity check_98337048664b_70.authority check_98337048664b_70.act = .yes :=
  success_iff check_98337048664b_70 e
example : tests check_98337048664b_70 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第五十二条（节选）　常务委员会制定、修改、废止省本级地方性法规的程序，批准设区的市地方性法规、民族自治县自治条例和单行条例的程序，依照《辽宁省人民代表大会及其常务委员会立法条例》有关规定执行。
按明文援引核对办理
-/
def check_fce6857bffaa_52 : Rule :=
  ⟨"常务委员会制定、修改、废止省本级地方性法规的程序，批准设区的市地方性法规、民族自治县自治条例和单行条例的程序，", "依照", "《辽宁省人民代表大会及其常务委员会立法条例》有关规定", "执行", .direct⟩
theorem rule_fce6857bffaa_52 (e : Evidence) :
    review check_fce6857bffaa_52 e = success check_fce6857bffaa_52.mode ↔
    e.scope check_fce6857bffaa_52.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fce6857bffaa_52.authority = .yes ∧ e.version check_fce6857bffaa_52.authority = .yes ∧
    route check_fce6857bffaa_52 e = .yes ∧ e.performed check_fce6857bffaa_52.act = .yes ∧
    e.conformity check_fce6857bffaa_52.authority check_fce6857bffaa_52.act = .yes :=
  success_iff check_fce6857bffaa_52 e
example : tests check_fce6857bffaa_52 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第三十四条（节选）　省人民代表大会代表提出的建议、批评和意见，依照《辽宁省人民代表大会代表建议、批评和意见工作条例》等有关规定办理。
按明文援引核对办理
-/
def check_43e1d2b81e64_34 : Rule :=
  ⟨"省人民代表大会代表提出的建议、批评和意见，", "依照", "《辽宁省人民代表大会代表建议、批评和意见工作条例》等有关规定", "办理", .direct⟩
theorem rule_43e1d2b81e64_34 (e : Evidence) :
    review check_43e1d2b81e64_34 e = success check_43e1d2b81e64_34.mode ↔
    e.scope check_43e1d2b81e64_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_43e1d2b81e64_34.authority = .yes ∧ e.version check_43e1d2b81e64_34.authority = .yes ∧
    route check_43e1d2b81e64_34 e = .yes ∧ e.performed check_43e1d2b81e64_34.act = .yes ∧
    e.conformity check_43e1d2b81e64_34.authority check_43e1d2b81e64_34.act = .yes :=
  success_iff check_43e1d2b81e64_34 e
example : tests check_43e1d2b81e64_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第三十七条（节选）　行业工资集体协商的协商内容、程序、期限等未尽事项，按照本条例相关规定执行。
按明文援引核对办理
-/
def check_872e9c994410_37 : Rule :=
  ⟨"行业工资集体协商的协商内容、程序、期限等未尽事项，", "按照", "本条例相关规定", "执行", .direct⟩
theorem rule_872e9c994410_37 (e : Evidence) :
    review check_872e9c994410_37 e = success check_872e9c994410_37.mode ↔
    e.scope check_872e9c994410_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_872e9c994410_37.authority = .yes ∧ e.version check_872e9c994410_37.authority = .yes ∧
    route check_872e9c994410_37 e = .yes ∧ e.performed check_872e9c994410_37.act = .yes ∧
    e.conformity check_872e9c994410_37.authority check_872e9c994410_37.act = .yes :=
  success_iff check_872e9c994410_37 e
example : tests check_872e9c994410_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第二十二条（节选）　代理记账机构为委托人编制的财务会计报告，经代理记账机构负责人和委托人共同签署并盖章后，按照有关法律、法规和国家统一的会计制度的规定对外提供。
按明文援引核对办理
-/
def check_b2252afcbf85_22 : Rule :=
  ⟨"代理记账机构为委托人编制的财务会计报告，经代理记账机构负责人和委托人共同签署并盖章后，", "按照", "有关法律、法规和国家统一的会计制度的规定", "对外提供", .direct⟩
theorem rule_b2252afcbf85_22 (e : Evidence) :
    review check_b2252afcbf85_22 e = success check_b2252afcbf85_22.mode ↔
    e.scope check_b2252afcbf85_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b2252afcbf85_22.authority = .yes ∧ e.version check_b2252afcbf85_22.authority = .yes ∧
    route check_b2252afcbf85_22 e = .yes ∧ e.performed check_b2252afcbf85_22.act = .yes ∧
    e.conformity check_b2252afcbf85_22.authority check_b2252afcbf85_22.act = .yes :=
  success_iff check_b2252afcbf85_22 e
example : tests check_b2252afcbf85_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第二十条（节选）　失业人员、残疾人员、大专院校毕业生、退役士兵等创办中小企业，政府及有关部门应当创造条件，进行创业辅导和培训，并按照有关规定给予税费减免或者补贴等优惠政策的支持。
按明文援引核对办理
-/
def check_4a38d5e67beb_20 : Rule :=
  ⟨"失业人员、残疾人员、大专院校毕业生、退役士兵等创办中小企业，政府及有关部门应当创造条件，进行创业辅导和培训，并", "按照", "有关规定", "给予税费减免或者补贴等优惠政策的支持", .direct⟩
theorem rule_4a38d5e67beb_20 (e : Evidence) :
    review check_4a38d5e67beb_20 e = success check_4a38d5e67beb_20.mode ↔
    e.scope check_4a38d5e67beb_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4a38d5e67beb_20.authority = .yes ∧ e.version check_4a38d5e67beb_20.authority = .yes ∧
    route check_4a38d5e67beb_20 e = .yes ∧ e.performed check_4a38d5e67beb_20.act = .yes ∧
    e.conformity check_4a38d5e67beb_20.authority check_4a38d5e67beb_20.act = .yes :=
  success_iff check_4a38d5e67beb_20 e
example : tests check_4a38d5e67beb_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第十三条（节选）　任何单位和个人向境外提供农作物种质资源，或者与境外机构、个人开展合作研究利用农作物种质资源，以及从境外引进农作物种质资源的，依照国家有关规定办理。
按明文援引核对办理
-/
def check_84f422e01734_13 : Rule :=
  ⟨"任何单位和个人向境外提供农作物种质资源，或者与境外机构、个人开展合作研究利用农作物种质资源，以及从境外引进农作物种质资源的，", "依照", "国家有关规定", "办理", .direct⟩
theorem rule_84f422e01734_13 (e : Evidence) :
    review check_84f422e01734_13 e = success check_84f422e01734_13.mode ↔
    e.scope check_84f422e01734_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_84f422e01734_13.authority = .yes ∧ e.version check_84f422e01734_13.authority = .yes ∧
    route check_84f422e01734_13 e = .yes ∧ e.performed check_84f422e01734_13.act = .yes ∧
    e.conformity check_84f422e01734_13.authority check_84f422e01734_13.act = .yes :=
  success_iff check_84f422e01734_13 e
example : tests check_84f422e01734_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第十二条（节选）　新建、扩建、改建建筑增加供热面积的，建设单位应当按照国家有关规定缴纳城市基础设施配套费。
按明文援引核对办理
-/
def check_0020b69fd860_12 : Rule :=
  ⟨"新建、扩建、改建建筑增加供热面积的，建设单位应当", "按照", "国家有关规定", "缴纳城市基础设施配套费", .direct⟩
theorem rule_0020b69fd860_12 (e : Evidence) :
    review check_0020b69fd860_12 e = success check_0020b69fd860_12.mode ↔
    e.scope check_0020b69fd860_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0020b69fd860_12.authority = .yes ∧ e.version check_0020b69fd860_12.authority = .yes ∧
    route check_0020b69fd860_12 e = .yes ∧ e.performed check_0020b69fd860_12.act = .yes ∧
    e.conformity check_0020b69fd860_12.authority check_0020b69fd860_12.act = .yes :=
  success_iff check_0020b69fd860_12 e
example : tests check_0020b69fd860_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第十六条（节选）　园长、教师、卫生保健人员、保育员等应当取得相应的职业资格或者符合国家规定条件，并按照规定接受必要的职业培训。
按明文援引核对办理
-/
def check_c9f258317277_16 : Rule :=
  ⟨"园长、教师、卫生保健人员、保育员等应当取得相应的职业资格或者符合国家规定条件，并", "按照", "规定", "接受必要的职业培训", .direct⟩
theorem rule_c9f258317277_16 (e : Evidence) :
    review check_c9f258317277_16 e = success check_c9f258317277_16.mode ↔
    e.scope check_c9f258317277_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c9f258317277_16.authority = .yes ∧ e.version check_c9f258317277_16.authority = .yes ∧
    route check_c9f258317277_16 e = .yes ∧ e.performed check_c9f258317277_16.act = .yes ∧
    e.conformity check_c9f258317277_16.authority check_c9f258317277_16.act = .yes :=
  success_iff check_c9f258317277_16 e
example : tests check_c9f258317277_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第四十三条（节选）　审议意见的审定、执法检查报告和审议意见的反馈、研究处理以及作出决议等，按照本办法第十八条、第十九条和第二十条第一款的规定执行。
按明文援引核对办理
-/
def check_2f9819b82902_43 : Rule :=
  ⟨"审议意见的审定、执法检查报告和审议意见的反馈、研究处理以及作出决议等，", "按照", "本办法第十八条、第十九条和第二十条第一款的规定", "执行", .direct⟩
theorem rule_2f9819b82902_43 (e : Evidence) :
    review check_2f9819b82902_43 e = success check_2f9819b82902_43.mode ↔
    e.scope check_2f9819b82902_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2f9819b82902_43.authority = .yes ∧ e.version check_2f9819b82902_43.authority = .yes ∧
    route check_2f9819b82902_43 e = .yes ∧ e.performed check_2f9819b82902_43.act = .yes ∧
    e.conformity check_2f9819b82902_43.authority check_2f9819b82902_43.act = .yes :=
  success_iff check_2f9819b82902_43 e
example : tests check_2f9819b82902_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第二十二条（节选）　直接从江河、湖泊和地下取水的单位和个人，除家庭生活、畜禽饮用取水和其他少量取水不需要申请取水许可外，必须按照国务院和省人民政府的规定申请办理取水许可证。
按明文援引核对办理
-/
def check_4f3523a4c652_22 : Rule :=
  ⟨"直接从江河、湖泊和地下取水的单位和个人，除家庭生活、畜禽饮用取水和其他少量取水不需要申请取水许可外，必须", "按照", "国务院和省人民政府的规定", "申请办理取水许可证", .direct⟩
theorem rule_4f3523a4c652_22 (e : Evidence) :
    review check_4f3523a4c652_22 e = success check_4f3523a4c652_22.mode ↔
    e.scope check_4f3523a4c652_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4f3523a4c652_22.authority = .yes ∧ e.version check_4f3523a4c652_22.authority = .yes ∧
    route check_4f3523a4c652_22 e = .yes ∧ e.performed check_4f3523a4c652_22.act = .yes ∧
    e.conformity check_4f3523a4c652_22.authority check_4f3523a4c652_22.act = .yes :=
  success_iff check_4f3523a4c652_22 e
example : tests check_4f3523a4c652_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第十二条（节选）　对劳动者在创业孵化基地创业的，按照国家和省人民政府有关规定减免场租等相关费用。
按明文援引核对办理
-/
def check_baf4a6cf44c1_12 : Rule :=
  ⟨"对劳动者在创业孵化基地创业的，", "按照", "国家和省人民政府有关规定", "减免场租等相关费用", .direct⟩
theorem rule_baf4a6cf44c1_12 (e : Evidence) :
    review check_baf4a6cf44c1_12 e = success check_baf4a6cf44c1_12.mode ↔
    e.scope check_baf4a6cf44c1_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_baf4a6cf44c1_12.authority = .yes ∧ e.version check_baf4a6cf44c1_12.authority = .yes ∧
    route check_baf4a6cf44c1_12 e = .yes ∧ e.performed check_baf4a6cf44c1_12.act = .yes ∧
    e.conformity check_baf4a6cf44c1_12.authority check_baf4a6cf44c1_12.act = .yes :=
  success_iff check_baf4a6cf44c1_12 e
example : tests check_baf4a6cf44c1_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第十九条（节选）　提取的具体比例可按照省人民政府的有关规定执行。
按明文援引核对办理
-/
def check_7edd109c8392_19 : Rule :=
  ⟨"提取的具体比例可", "按照", "省人民政府的有关规定", "执行", .direct⟩
theorem rule_7edd109c8392_19 (e : Evidence) :
    review check_7edd109c8392_19 e = success check_7edd109c8392_19.mode ↔
    e.scope check_7edd109c8392_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7edd109c8392_19.authority = .yes ∧ e.version check_7edd109c8392_19.authority = .yes ∧
    route check_7edd109c8392_19 e = .yes ∧ e.performed check_7edd109c8392_19.act = .yes ∧
    e.conformity check_7edd109c8392_19.authority check_7edd109c8392_19.act = .yes :=
  success_iff check_7edd109c8392_19 e
example : tests check_7edd109c8392_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第四条（节选）　具体办法由省人民政府按照国务院有关规定制定。
按明文援引核对办理
-/
def check_ad0f5e45c51b_4 : Rule :=
  ⟨"具体办法由省人民政府", "按照", "国务院有关规定", "制定", .direct⟩
theorem rule_ad0f5e45c51b_4 (e : Evidence) :
    review check_ad0f5e45c51b_4 e = success check_ad0f5e45c51b_4.mode ↔
    e.scope check_ad0f5e45c51b_4.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ad0f5e45c51b_4.authority = .yes ∧ e.version check_ad0f5e45c51b_4.authority = .yes ∧
    route check_ad0f5e45c51b_4 e = .yes ∧ e.performed check_ad0f5e45c51b_4.act = .yes ∧
    e.conformity check_ad0f5e45c51b_4.authority check_ad0f5e45c51b_4.act = .yes :=
  success_iff check_ad0f5e45c51b_4 e
example : tests check_ad0f5e45c51b_4 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第二十八条（节选）　水行政主管部门按照规定对取得河道采砂权的单位或者个人发放河道采砂许可证。
按明文援引核对办理
-/
def check_5f86fcfe0080_28 : Rule :=
  ⟨"水行政主管部门", "按照", "规定", "对取得河道采砂权的单位或者个人发放河道采砂许可证", .direct⟩
theorem rule_5f86fcfe0080_28 (e : Evidence) :
    review check_5f86fcfe0080_28 e = success check_5f86fcfe0080_28.mode ↔
    e.scope check_5f86fcfe0080_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5f86fcfe0080_28.authority = .yes ∧ e.version check_5f86fcfe0080_28.authority = .yes ∧
    route check_5f86fcfe0080_28 e = .yes ∧ e.performed check_5f86fcfe0080_28.act = .yes ∧
    e.conformity check_5f86fcfe0080_28.authority check_5f86fcfe0080_28.act = .yes :=
  success_iff check_5f86fcfe0080_28 e
example : tests check_5f86fcfe0080_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第五十四条（节选）　征信业的监督管理，依照国务院《征信业管理条例》等有关法律、行政法规和国家有关规定执行。
按明文援引核对办理
-/
def check_3605e77d032a_54 : Rule :=
  ⟨"征信业的监督管理，", "依照", "国务院《征信业管理条例》等有关法律、行政法规和国家有关规定", "执行", .direct⟩
theorem rule_3605e77d032a_54 (e : Evidence) :
    review check_3605e77d032a_54 e = success check_3605e77d032a_54.mode ↔
    e.scope check_3605e77d032a_54.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3605e77d032a_54.authority = .yes ∧ e.version check_3605e77d032a_54.authority = .yes ∧
    route check_3605e77d032a_54 e = .yes ∧ e.performed check_3605e77d032a_54.act = .yes ∧
    e.conformity check_3605e77d032a_54.authority check_3605e77d032a_54.act = .yes :=
  success_iff check_3605e77d032a_54 e
example : tests check_3605e77d032a_54 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第三十二条（节选）　对公共安全负有重大责任的岗位范围及其具体要求，按照国家有关规定执行。
按明文援引核对办理
-/
def check_cb6b65fc9be5_32 : Rule :=
  ⟨"对公共安全负有重大责任的岗位范围及其具体要求，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_cb6b65fc9be5_32 (e : Evidence) :
    review check_cb6b65fc9be5_32 e = success check_cb6b65fc9be5_32.mode ↔
    e.scope check_cb6b65fc9be5_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_cb6b65fc9be5_32.authority = .yes ∧ e.version check_cb6b65fc9be5_32.authority = .yes ∧
    route check_cb6b65fc9be5_32 e = .yes ∧ e.performed check_cb6b65fc9be5_32.act = .yes ∧
    e.conformity check_cb6b65fc9be5_32.authority check_cb6b65fc9be5_32.act = .yes :=
  success_iff check_cb6b65fc9be5_32 e
example : tests check_cb6b65fc9be5_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第二十九条（节选）　对入选省级人才计划的基础研究人才、产业高端人才和行业人才，按照有关规定给予奖励，用于科研项目和生活补贴。
按明文援引核对办理
-/
def check_7cb127f765c1_29 : Rule :=
  ⟨"对入选省级人才计划的基础研究人才、产业高端人才和行业人才，", "按照", "有关规定", "给予奖励，用于科研项目和生活补贴", .direct⟩
theorem rule_7cb127f765c1_29 (e : Evidence) :
    review check_7cb127f765c1_29 e = success check_7cb127f765c1_29.mode ↔
    e.scope check_7cb127f765c1_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7cb127f765c1_29.authority = .yes ∧ e.version check_7cb127f765c1_29.authority = .yes ∧
    route check_7cb127f765c1_29 e = .yes ∧ e.performed check_7cb127f765c1_29.act = .yes ∧
    e.conformity check_7cb127f765c1_29.authority check_7cb127f765c1_29.act = .yes :=
  success_iff check_7cb127f765c1_29 e
example : tests check_7cb127f765c1_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第三十一条（节选）　鼓励用人单位通过顾问指导、挂职兼职、项目合作、退休返聘等集聚人才、智力资源的方式引进创新团队和人才，产生显著经济社会效益的，按照有关规定给予政策和资金支持。
按明文援引核对办理
-/
def check_7cb127f765c1_31 : Rule :=
  ⟨"鼓励用人单位通过顾问指导、挂职兼职、项目合作、退休返聘等集聚人才、智力资源的方式引进创新团队和人才，产生显著经济社会效益的，", "按照", "有关规定", "给予政策和资金支持", .direct⟩
theorem rule_7cb127f765c1_31 (e : Evidence) :
    review check_7cb127f765c1_31 e = success check_7cb127f765c1_31.mode ↔
    e.scope check_7cb127f765c1_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7cb127f765c1_31.authority = .yes ∧ e.version check_7cb127f765c1_31.authority = .yes ∧
    route check_7cb127f765c1_31 e = .yes ∧ e.performed check_7cb127f765c1_31.act = .yes ∧
    e.conformity check_7cb127f765c1_31.authority check_7cb127f765c1_31.act = .yes :=
  success_iff check_7cb127f765c1_31 e
example : tests check_7cb127f765c1_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第十一条（节选）　中央直属部门及单位驻辽机构的预决算信息按照国家有关规定公开。
按明文援引核对办理
-/
def check_1310e570443d_11 : Rule :=
  ⟨"中央直属部门及单位驻辽机构的预决算信息", "按照", "国家有关规定", "公开", .direct⟩
theorem rule_1310e570443d_11 (e : Evidence) :
    review check_1310e570443d_11 e = success check_1310e570443d_11.mode ↔
    e.scope check_1310e570443d_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1310e570443d_11.authority = .yes ∧ e.version check_1310e570443d_11.authority = .yes ∧
    route check_1310e570443d_11 e = .yes ∧ e.performed check_1310e570443d_11.act = .yes ∧
    e.conformity check_1310e570443d_11.authority check_1310e570443d_11.act = .yes :=
  success_iff check_1310e570443d_11 e
example : tests check_1310e570443d_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第五条（节选）　划定范围涉及土地权属变更和居民动迁时，要按照《国家建设征用土地条例》和《辽宁省土地管理暂行条例》的有关规定办理。
按明文援引核对办理
-/
def check_0fb4fa168b77_5 : Rule :=
  ⟨"划定范围涉及土地权属变更和居民动迁时，要", "按照", "《国家建设征用土地条例》和《辽宁省土地管理暂行条例》的有关规定", "办理", .direct⟩
theorem rule_0fb4fa168b77_5 (e : Evidence) :
    review check_0fb4fa168b77_5 e = success check_0fb4fa168b77_5.mode ↔
    e.scope check_0fb4fa168b77_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0fb4fa168b77_5.authority = .yes ∧ e.version check_0fb4fa168b77_5.authority = .yes ∧
    route check_0fb4fa168b77_5 e = .yes ∧ e.performed check_0fb4fa168b77_5.act = .yes ∧
    e.conformity check_0fb4fa168b77_5.authority check_0fb4fa168b77_5.act = .yes :=
  success_iff check_0fb4fa168b77_5 e
example : tests check_0fb4fa168b77_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
