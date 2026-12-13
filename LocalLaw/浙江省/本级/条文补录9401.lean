import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第十五条（节选）　外商投资负面清单按照国家有关规定执行。
按明文援引核对办理
-/
def check_908c937e56f6_15 : Rule :=
  ⟨"外商投资负面清单", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_908c937e56f6_15 (e : Evidence) :
    review check_908c937e56f6_15 e = success check_908c937e56f6_15.mode ↔
    e.scope check_908c937e56f6_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_908c937e56f6_15.authority = .yes ∧ e.version check_908c937e56f6_15.authority = .yes ∧
    route check_908c937e56f6_15 e = .yes ∧ e.performed check_908c937e56f6_15.act = .yes ∧
    e.conformity check_908c937e56f6_15.authority check_908c937e56f6_15.act = .yes :=
  success_iff check_908c937e56f6_15 e
example : tests check_908c937e56f6_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第二十一条（节选）　自贸试验区海关特殊监管区域按照国家规定实施进口货物入区保税制度。
按明文援引核对办理
-/
def check_908c937e56f6_21 : Rule :=
  ⟨"自贸试验区海关特殊监管区域", "按照", "国家规定", "实施进口货物入区保税制度", .direct⟩
theorem rule_908c937e56f6_21 (e : Evidence) :
    review check_908c937e56f6_21 e = success check_908c937e56f6_21.mode ↔
    e.scope check_908c937e56f6_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_908c937e56f6_21.authority = .yes ∧ e.version check_908c937e56f6_21.authority = .yes ∧
    route check_908c937e56f6_21 e = .yes ∧ e.performed check_908c937e56f6_21.act = .yes ∧
    e.conformity check_908c937e56f6_21.authority check_908c937e56f6_21.act = .yes :=
  success_iff check_908c937e56f6_21 e
example : tests check_908c937e56f6_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第十六条（节选）　监督抽查由县级以上质量技术监督部门根据法律和国家有关规定组织实施。
按明文援引核对办理
-/
def check_1987789056d3_16 : Rule :=
  ⟨"监督抽查由县级以上质量技术监督部门", "根据", "法律和国家有关规定", "组织实施", .direct⟩
theorem rule_1987789056d3_16 (e : Evidence) :
    review check_1987789056d3_16 e = success check_1987789056d3_16.mode ↔
    e.scope check_1987789056d3_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1987789056d3_16.authority = .yes ∧ e.version check_1987789056d3_16.authority = .yes ∧
    route check_1987789056d3_16 e = .yes ∧ e.performed check_1987789056d3_16.act = .yes ∧
    e.conformity check_1987789056d3_16.authority check_1987789056d3_16.act = .yes :=
  success_iff check_1987789056d3_16 e
example : tests check_1987789056d3_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第二十六条（节选）　省人大常委会任命的国家机关工作人员，依照《浙江省组织实施宪法宣誓制度办法》的有关规定进行宪法宣誓。
按明文援引核对办理
-/
def check_17a953c60732_26 : Rule :=
  ⟨"省人大常委会任命的国家机关工作人员，", "依照", "《浙江省组织实施宪法宣誓制度办法》的有关规定", "进行宪法宣誓", .direct⟩
theorem rule_17a953c60732_26 (e : Evidence) :
    review check_17a953c60732_26 e = success check_17a953c60732_26.mode ↔
    e.scope check_17a953c60732_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_17a953c60732_26.authority = .yes ∧ e.version check_17a953c60732_26.authority = .yes ∧
    route check_17a953c60732_26 e = .yes ∧ e.performed check_17a953c60732_26.act = .yes ∧
    e.conformity check_17a953c60732_26.authority check_17a953c60732_26.act = .yes :=
  success_iff check_17a953c60732_26 e
example : tests check_17a953c60732_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第三十条（节选）　省人民检察院派出的人民检察院检察长、副检察长、检察委员会委员、检察员的职务任免、撤销、任命书的颁发以及宪法宣誓，按照本条例的有关规定执行。
按明文援引核对办理
-/
def check_17a953c60732_30 : Rule :=
  ⟨"省人民检察院派出的人民检察院检察长、副检察长、检察委员会委员、检察员的职务任免、撤销、任命书的颁发以及宪法宣誓，", "按照", "本条例的有关规定", "执行", .direct⟩
theorem rule_17a953c60732_30 (e : Evidence) :
    review check_17a953c60732_30 e = success check_17a953c60732_30.mode ↔
    e.scope check_17a953c60732_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_17a953c60732_30.authority = .yes ∧ e.version check_17a953c60732_30.authority = .yes ∧
    route check_17a953c60732_30 e = .yes ∧ e.performed check_17a953c60732_30.act = .yes ∧
    e.conformity check_17a953c60732_30.authority check_17a953c60732_30.act = .yes :=
  success_iff check_17a953c60732_30 e
example : tests check_17a953c60732_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第十条（节选）　列席会议的人员因病或者其他特殊原因不能列席会议的，参照本规则第九条第一款的规定办理请假手续。
按参照援引核对办理
-/
def check_47248d851c8c_10 : Rule :=
  ⟨"列席会议的人员因病或者其他特殊原因不能列席会议的，", "参照", "本规则第九条第一款的规定", "办理请假手续", .analogous⟩
theorem rule_47248d851c8c_10 (e : Evidence) :
    review check_47248d851c8c_10 e = success check_47248d851c8c_10.mode ↔
    e.scope check_47248d851c8c_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_47248d851c8c_10.authority = .yes ∧ e.version check_47248d851c8c_10.authority = .yes ∧
    route check_47248d851c8c_10 e = .yes ∧ e.performed check_47248d851c8c_10.act = .yes ∧
    e.conformity check_47248d851c8c_10.authority check_47248d851c8c_10.act = .yes :=
  success_iff check_47248d851c8c_10 e
example : tests check_47248d851c8c_10 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第二十条（节选）　列席会议的人员因病或者其他特殊原因不能列席会议的，参照本规则第十九条第一款的规定办理请假手续。
按参照援引核对办理
-/
def check_c378060d1ceb_20 : Rule :=
  ⟨"列席会议的人员因病或者其他特殊原因不能列席会议的，", "参照", "本规则第十九条第一款的规定", "办理请假手续", .analogous⟩
theorem rule_c378060d1ceb_20 (e : Evidence) :
    review check_c378060d1ceb_20 e = success check_c378060d1ceb_20.mode ↔
    e.scope check_c378060d1ceb_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c378060d1ceb_20.authority = .yes ∧ e.version check_c378060d1ceb_20.authority = .yes ∧
    route check_c378060d1ceb_20 e = .yes ∧ e.performed check_c378060d1ceb_20.act = .yes ∧
    e.conformity check_c378060d1ceb_20.authority check_c378060d1ceb_20.act = .yes :=
  success_iff check_c378060d1ceb_20 e
example : tests check_c378060d1ceb_20 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第三十九条（节选）　国民经济和社会发展五年规划纲要草案和中长期规划纲要草案的审查、批准程序，参照本规则第三十四条至第三十七条的规定执行。
按参照援引核对办理
-/
def check_c378060d1ceb_39 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要草案和中长期规划纲要草案的审查、批准程序，", "参照", "本规则第三十四条至第三十七条的规定", "执行", .analogous⟩
theorem rule_c378060d1ceb_39 (e : Evidence) :
    review check_c378060d1ceb_39 e = success check_c378060d1ceb_39.mode ↔
    e.scope check_c378060d1ceb_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c378060d1ceb_39.authority = .yes ∧ e.version check_c378060d1ceb_39.authority = .yes ∧
    route check_c378060d1ceb_39 e = .yes ∧ e.performed check_c378060d1ceb_39.act = .yes ∧
    e.conformity check_c378060d1ceb_39.authority check_c378060d1ceb_39.act = .yes :=
  success_iff check_c378060d1ceb_39 e
example : tests check_c378060d1ceb_39 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第七条（节选）　经营者应当按照价格主管部门的规定对商品和服务明码标价，注明商品的品名、产地、规格、等级、计价单位、价格或者服务的项目、规格、等级、收费标准等有关情况。
按明文援引核对办理
-/
def check_f86e7cb33047_7 : Rule :=
  ⟨"经营者应当", "按照", "价格主管部门的规定", "对商品和服务明码标价，注明商品的品名、产地、规格、等级、计价单位、价格或者服务的项目、规格、等级、收费标准等有关情况", .direct⟩
theorem rule_f86e7cb33047_7 (e : Evidence) :
    review check_f86e7cb33047_7 e = success check_f86e7cb33047_7.mode ↔
    e.scope check_f86e7cb33047_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f86e7cb33047_7.authority = .yes ∧ e.version check_f86e7cb33047_7.authority = .yes ∧
    route check_f86e7cb33047_7 e = .yes ∧ e.performed check_f86e7cb33047_7.act = .yes ∧
    e.conformity check_f86e7cb33047_7.authority check_f86e7cb33047_7.act = .yes :=
  success_iff check_f86e7cb33047_7 e
example : tests check_f86e7cb33047_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第十四条（节选）　机场、高速公路的服务区以及地理位置特殊的海岛景区等相对封闭区域的业主或者管理单位，应当依法规范相对封闭区域内的商品和服务价格，并按照价格主管部门的规定将有关价格信息向社会发布。
按明文援引核对办理
-/
def check_f86e7cb33047_14 : Rule :=
  ⟨"机场、高速公路的服务区以及地理位置特殊的海岛景区等相对封闭区域的业主或者管理单位，应当依法规范相对封闭区域内的商品和服务价格，并", "按照", "价格主管部门的规定", "将有关价格信息向社会发布", .direct⟩
theorem rule_f86e7cb33047_14 (e : Evidence) :
    review check_f86e7cb33047_14 e = success check_f86e7cb33047_14.mode ↔
    e.scope check_f86e7cb33047_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f86e7cb33047_14.authority = .yes ∧ e.version check_f86e7cb33047_14.authority = .yes ∧
    route check_f86e7cb33047_14 e = .yes ∧ e.performed check_f86e7cb33047_14.act = .yes ∧
    e.conformity check_f86e7cb33047_14.authority check_f86e7cb33047_14.act = .yes :=
  success_iff check_f86e7cb33047_14 e
example : tests check_f86e7cb33047_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第四十八条（节选）　法律、行政法规和国务院在简政放权、放管结合、优化服务方面有新的改革举措和要求的，按照新的规定执行。
按明文援引核对办理
-/
def check_75335300d542_48 : Rule :=
  ⟨"法律、行政法规和国务院在简政放权、放管结合、优化服务方面有新的改革举措和要求的，", "按照", "新的规定", "执行", .direct⟩
theorem rule_75335300d542_48 (e : Evidence) :
    review check_75335300d542_48 e = success check_75335300d542_48.mode ↔
    e.scope check_75335300d542_48.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_75335300d542_48.authority = .yes ∧ e.version check_75335300d542_48.authority = .yes ∧
    route check_75335300d542_48 e = .yes ∧ e.performed check_75335300d542_48.act = .yes ∧
    e.conformity check_75335300d542_48.authority check_75335300d542_48.act = .yes :=
  success_iff check_75335300d542_48 e
example : tests check_75335300d542_48 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第三十九条（节选）　无照经营者有劳动用工行为的，由人力资源社会保障主管部门依照本条例规定实施劳动保障监察，并及时通报市场监督管理部门予以取缔。
按明文援引核对办理
-/
def check_6dd90267e2bc_39 : Rule :=
  ⟨"无照经营者有劳动用工行为的，由人力资源社会保障主管部门", "依照", "本条例规定", "实施劳动保障监察，并及时通报市场监督管理部门予以取缔", .direct⟩
theorem rule_6dd90267e2bc_39 (e : Evidence) :
    review check_6dd90267e2bc_39 e = success check_6dd90267e2bc_39.mode ↔
    e.scope check_6dd90267e2bc_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6dd90267e2bc_39.authority = .yes ∧ e.version check_6dd90267e2bc_39.authority = .yes ∧
    route check_6dd90267e2bc_39 e = .yes ∧ e.performed check_6dd90267e2bc_39.act = .yes ∧
    e.conformity check_6dd90267e2bc_39.authority check_6dd90267e2bc_39.act = .yes :=
  success_iff check_6dd90267e2bc_39 e
example : tests check_6dd90267e2bc_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第四十四条（节选）　常务委员会开展询问、专题询问和质询，特定问题调查，撤职案的审议和决定的具体程序和要求等，依照监督法等法律、法规的规定执行。
按明文援引核对办理
-/
def check_7dd7269b174e_44 : Rule :=
  ⟨"常务委员会开展询问、专题询问和质询，特定问题调查，撤职案的审议和决定的具体程序和要求等，", "依照", "监督法等法律、法规的规定", "执行", .direct⟩
theorem rule_7dd7269b174e_44 (e : Evidence) :
    review check_7dd7269b174e_44 e = success check_7dd7269b174e_44.mode ↔
    e.scope check_7dd7269b174e_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7dd7269b174e_44.authority = .yes ∧ e.version check_7dd7269b174e_44.authority = .yes ∧
    route check_7dd7269b174e_44 e = .yes ∧ e.performed check_7dd7269b174e_44.act = .yes ∧
    e.conformity check_7dd7269b174e_44.authority check_7dd7269b174e_44.act = .yes :=
  success_iff check_7dd7269b174e_44 e
example : tests check_7dd7269b174e_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第四十四条（节选）　建设项目用地预审与选址意见书的核发权限和程序，按照国家有关规定执行。
按明文援引核对办理
-/
def check_60cad60d0f0b_44 : Rule :=
  ⟨"建设项目用地预审与选址意见书的核发权限和程序，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_60cad60d0f0b_44 (e : Evidence) :
    review check_60cad60d0f0b_44 e = success check_60cad60d0f0b_44.mode ↔
    e.scope check_60cad60d0f0b_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_60cad60d0f0b_44.authority = .yes ∧ e.version check_60cad60d0f0b_44.authority = .yes ∧
    route check_60cad60d0f0b_44 e = .yes ∧ e.performed check_60cad60d0f0b_44.act = .yes ∧
    e.conformity check_60cad60d0f0b_44.authority check_60cad60d0f0b_44.act = .yes :=
  success_iff check_60cad60d0f0b_44 e
example : tests check_60cad60d0f0b_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第二条（节选）　省和设区的市人民政府规章的制定、修改、废止和解释，依照本条例的有关规定执行。
按明文援引核对办理
-/
def check_c36d7bfedabb_2 : Rule :=
  ⟨"省和设区的市人民政府规章的制定、修改、废止和解释，", "依照", "本条例的有关规定", "执行", .direct⟩
theorem rule_c36d7bfedabb_2 (e : Evidence) :
    review check_c36d7bfedabb_2 e = success check_c36d7bfedabb_2.mode ↔
    e.scope check_c36d7bfedabb_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c36d7bfedabb_2.authority = .yes ∧ e.version check_c36d7bfedabb_2.authority = .yes ∧
    route check_c36d7bfedabb_2 e = .yes ∧ e.performed check_c36d7bfedabb_2.act = .yes ∧
    e.conformity check_c36d7bfedabb_2.authority check_c36d7bfedabb_2.act = .yes :=
  success_iff check_c36d7bfedabb_2 e
example : tests check_c36d7bfedabb_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第六十一条（节选）　省人民代表大会及其常务委员会作出具有地方性法规性质的决定，依照本条例的相关规定执行。
按明文援引核对办理
-/
def check_c36d7bfedabb_61 : Rule :=
  ⟨"省人民代表大会及其常务委员会作出具有地方性法规性质的决定，", "依照", "本条例的相关规定", "执行", .direct⟩
theorem rule_c36d7bfedabb_61 (e : Evidence) :
    review check_c36d7bfedabb_61 e = success check_c36d7bfedabb_61.mode ↔
    e.scope check_c36d7bfedabb_61.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c36d7bfedabb_61.authority = .yes ∧ e.version check_c36d7bfedabb_61.authority = .yes ∧
    route check_c36d7bfedabb_61 e = .yes ∧ e.performed check_c36d7bfedabb_61.act = .yes ∧
    e.conformity check_c36d7bfedabb_61.authority check_c36d7bfedabb_61.act = .yes :=
  success_iff check_c36d7bfedabb_61 e
example : tests check_c36d7bfedabb_61 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第八十六条（节选）　省人民代表大会及其常务委员会与长三角地区以外的相邻省协同制定地方性法规，设区的市协同制定地方性法规，依照本章的相关规定执行。
按明文援引核对办理
-/
def check_c36d7bfedabb_86 : Rule :=
  ⟨"省人民代表大会及其常务委员会与长三角地区以外的相邻省协同制定地方性法规，设区的市协同制定地方性法规，", "依照", "本章的相关规定", "执行", .direct⟩
theorem rule_c36d7bfedabb_86 (e : Evidence) :
    review check_c36d7bfedabb_86 e = success check_c36d7bfedabb_86.mode ↔
    e.scope check_c36d7bfedabb_86.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c36d7bfedabb_86.authority = .yes ∧ e.version check_c36d7bfedabb_86.authority = .yes ∧
    route check_c36d7bfedabb_86 e = .yes ∧ e.performed check_c36d7bfedabb_86.act = .yes ∧
    e.conformity check_c36d7bfedabb_86.authority check_c36d7bfedabb_86.act = .yes :=
  success_iff check_c36d7bfedabb_86 e
example : tests check_c36d7bfedabb_86 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第十条（节选）　鼓励归侨、侨眷利用自身优势兴办产业，特别是高新技术企业，并根据国家和省有关规定，享受有关优惠待遇，其合法权益和正当经营活动受法律保护。
按明文援引核对办理
-/
def check_964c4b0f9b44_10 : Rule :=
  ⟨"鼓励归侨、侨眷利用自身优势兴办产业，特别是高新技术企业，并", "根据", "国家和省有关规定", "享受有关优惠待遇，其合法权益和正当经营活动受法律保护", .direct⟩
theorem rule_964c4b0f9b44_10 (e : Evidence) :
    review check_964c4b0f9b44_10 e = success check_964c4b0f9b44_10.mode ↔
    e.scope check_964c4b0f9b44_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_964c4b0f9b44_10.authority = .yes ∧ e.version check_964c4b0f9b44_10.authority = .yes ∧
    route check_964c4b0f9b44_10 e = .yes ∧ e.performed check_964c4b0f9b44_10.act = .yes ∧
    e.conformity check_964c4b0f9b44_10.authority check_964c4b0f9b44_10.act = .yes :=
  success_iff check_964c4b0f9b44_10 e
example : tests check_964c4b0f9b44_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第二十三条（节选）　国家机关和国有企业事业单位的归侨、侨眷职工在批准出境探亲期间的工资、假期等方面的待遇按照有关规定办理。
按明文援引核对办理
-/
def check_964c4b0f9b44_23 : Rule :=
  ⟨"国家机关和国有企业事业单位的归侨、侨眷职工在批准出境探亲期间的工资、假期等方面的待遇", "按照", "有关规定", "办理", .direct⟩
theorem rule_964c4b0f9b44_23 (e : Evidence) :
    review check_964c4b0f9b44_23 e = success check_964c4b0f9b44_23.mode ↔
    e.scope check_964c4b0f9b44_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_964c4b0f9b44_23.authority = .yes ∧ e.version check_964c4b0f9b44_23.authority = .yes ∧
    route check_964c4b0f9b44_23 e = .yes ∧ e.performed check_964c4b0f9b44_23.act = .yes ∧
    e.conformity check_964c4b0f9b44_23.authority check_964c4b0f9b44_23.act = .yes :=
  success_iff check_964c4b0f9b44_23 e
example : tests check_964c4b0f9b44_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第二条（节选）　单位为职工生活需要购买商品或者服务的，依照本办法规定执行。
按明文援引核对办理
-/
def check_6e24f15f4f76_2 : Rule :=
  ⟨"单位为职工生活需要购买商品或者服务的，", "依照", "本办法规定", "执行", .direct⟩
theorem rule_6e24f15f4f76_2 (e : Evidence) :
    review check_6e24f15f4f76_2 e = success check_6e24f15f4f76_2.mode ↔
    e.scope check_6e24f15f4f76_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6e24f15f4f76_2.authority = .yes ∧ e.version check_6e24f15f4f76_2.authority = .yes ∧
    route check_6e24f15f4f76_2 e = .yes ∧ e.performed check_6e24f15f4f76_2.act = .yes ∧
    e.conformity check_6e24f15f4f76_2.authority check_6e24f15f4f76_2.act = .yes :=
  success_iff check_6e24f15f4f76_2 e
example : tests check_6e24f15f4f76_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第二十八条（节选）　各级人民政府及有关部门依照人口与计划生育法律、法规的规定，做好少数民族公民的人口与计划生育工作，引导和鼓励少数民族优生优育优教。
按明文援引核对办理
-/
def check_adda88e9c657_28 : Rule :=
  ⟨"各级人民政府及有关部门", "依照", "人口与计划生育法律、法规的规定", "做好少数民族公民的人口与计划生育工作，引导和鼓励少数民族优生优育优教", .direct⟩
theorem rule_adda88e9c657_28 (e : Evidence) :
    review check_adda88e9c657_28 e = success check_adda88e9c657_28.mode ↔
    e.scope check_adda88e9c657_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_adda88e9c657_28.authority = .yes ∧ e.version check_adda88e9c657_28.authority = .yes ∧
    route check_adda88e9c657_28 e = .yes ∧ e.performed check_adda88e9c657_28.act = .yes ∧
    e.conformity check_adda88e9c657_28.authority check_adda88e9c657_28.act = .yes :=
  success_iff check_adda88e9c657_28 e
example : tests check_adda88e9c657_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第二十六条（节选）　一级至四级工伤职工保留劳动关系，退出工作岗位，按照《工伤保险条例》规定享受相关待遇。
按明文援引核对办理
-/
def check_01e6c2befb13_26 : Rule :=
  ⟨"一级至四级工伤职工保留劳动关系，退出工作岗位，", "按照", "《工伤保险条例》规定", "享受相关待遇", .direct⟩
theorem rule_01e6c2befb13_26 (e : Evidence) :
    review check_01e6c2befb13_26 e = success check_01e6c2befb13_26.mode ↔
    e.scope check_01e6c2befb13_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_01e6c2befb13_26.authority = .yes ∧ e.version check_01e6c2befb13_26.authority = .yes ∧
    route check_01e6c2befb13_26 e = .yes ∧ e.performed check_01e6c2befb13_26.act = .yes ∧
    e.conformity check_01e6c2befb13_26.authority check_01e6c2befb13_26.act = .yes :=
  success_iff check_01e6c2befb13_26 e
example : tests check_01e6c2befb13_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第四十六条（节选）　卫星电视广播地面接收设施的设置、生产、销售和进口，卫星电视节目的接收和使用，依照国家有关规定执行。
按明文援引核对办理
-/
def check_572cf33c114c_46 : Rule :=
  ⟨"卫星电视广播地面接收设施的设置、生产、销售和进口，卫星电视节目的接收和使用，", "依照", "国家有关规定", "执行", .direct⟩
theorem rule_572cf33c114c_46 (e : Evidence) :
    review check_572cf33c114c_46 e = success check_572cf33c114c_46.mode ↔
    e.scope check_572cf33c114c_46.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_572cf33c114c_46.authority = .yes ∧ e.version check_572cf33c114c_46.authority = .yes ∧
    route check_572cf33c114c_46 e = .yes ∧ e.performed check_572cf33c114c_46.act = .yes ∧
    e.conformity check_572cf33c114c_46.authority check_572cf33c114c_46.act = .yes :=
  success_iff check_572cf33c114c_46 e
example : tests check_572cf33c114c_46 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第三十六条（节选）　各级建设行政主管部门及其委托的质量监督机构应按照法律、行政法规和《浙江省建设工程质量管理条例》的规定，开展建设工程质量监督检查工作。
按明文援引核对办理
-/
def check_f1f575bc8621_36 : Rule :=
  ⟨"各级建设行政主管部门及其委托的质量监督机构应", "按照", "法律、行政法规和《浙江省建设工程质量管理条例》的规定", "开展建设工程质量监督检查工作", .direct⟩
theorem rule_f1f575bc8621_36 (e : Evidence) :
    review check_f1f575bc8621_36 e = success check_f1f575bc8621_36.mode ↔
    e.scope check_f1f575bc8621_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f1f575bc8621_36.authority = .yes ∧ e.version check_f1f575bc8621_36.authority = .yes ∧
    route check_f1f575bc8621_36 e = .yes ∧ e.performed check_f1f575bc8621_36.act = .yes ∧
    e.conformity check_f1f575bc8621_36.authority check_f1f575bc8621_36.act = .yes :=
  success_iff check_f1f575bc8621_36 e
example : tests check_f1f575bc8621_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第二十八条（节选）　监理人员依据有关法律、法规和技术标准、规范、规程以及设计文件的规定，对工程质量进行监理，及时整理监理资料，分阶段提出监理结论。
按明文援引核对办理
-/
def check_8ef5f872e704_28 : Rule :=
  ⟨"监理人员", "依据", "有关法律、法规和技术标准、规范、规程以及设计文件的规定", "对工程质量进行监理，及时整理监理资料，分阶段提出监理结论", .direct⟩
theorem rule_8ef5f872e704_28 (e : Evidence) :
    review check_8ef5f872e704_28 e = success check_8ef5f872e704_28.mode ↔
    e.scope check_8ef5f872e704_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8ef5f872e704_28.authority = .yes ∧ e.version check_8ef5f872e704_28.authority = .yes ∧
    route check_8ef5f872e704_28 e = .yes ∧ e.performed check_8ef5f872e704_28.act = .yes ∧
    e.conformity check_8ef5f872e704_28.authority check_8ef5f872e704_28.act = .yes :=
  success_iff check_8ef5f872e704_28 e
example : tests check_8ef5f872e704_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第十一条（节选）　法律、法规和国家有关部门、省人民政府制定的规章已设立行政事业性收费项目，但未确定收费标准的，按照本条例第九条的规定确定收费标准。
按明文援引核对办理
-/
def check_bfbeabfd8dc9_11 : Rule :=
  ⟨"法律、法规和国家有关部门、省人民政府制定的规章已设立行政事业性收费项目，但未确定收费标准的，", "按照", "本条例第九条的规定", "确定收费标准", .direct⟩
theorem rule_bfbeabfd8dc9_11 (e : Evidence) :
    review check_bfbeabfd8dc9_11 e = success check_bfbeabfd8dc9_11.mode ↔
    e.scope check_bfbeabfd8dc9_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bfbeabfd8dc9_11.authority = .yes ∧ e.version check_bfbeabfd8dc9_11.authority = .yes ∧
    route check_bfbeabfd8dc9_11 e = .yes ∧ e.performed check_bfbeabfd8dc9_11.act = .yes ∧
    e.conformity check_bfbeabfd8dc9_11.authority check_bfbeabfd8dc9_11.act = .yes :=
  success_iff check_bfbeabfd8dc9_11 e
example : tests check_bfbeabfd8dc9_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第六条（节选）　对保护未成年人有显著成绩的组织和个人，按照国家和省有关规定给予表彰和奖励。
按明文援引核对办理
-/
def check_ccccba7c81f0_6 : Rule :=
  ⟨"对保护未成年人有显著成绩的组织和个人，", "按照", "国家和省有关规定", "给予表彰和奖励", .direct⟩
theorem rule_ccccba7c81f0_6 (e : Evidence) :
    review check_ccccba7c81f0_6 e = success check_ccccba7c81f0_6.mode ↔
    e.scope check_ccccba7c81f0_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ccccba7c81f0_6.authority = .yes ∧ e.version check_ccccba7c81f0_6.authority = .yes ∧
    route check_ccccba7c81f0_6 e = .yes ∧ e.performed check_ccccba7c81f0_6.act = .yes ∧
    e.conformity check_ccccba7c81f0_6.authority check_ccccba7c81f0_6.act = .yes :=
  success_iff check_ccccba7c81f0_6 e
example : tests check_ccccba7c81f0_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第五十九条（节选）　本省行政区域内渔业船舶管理和渔港水域的水上交通安全监督管理，依照《浙江省渔港渔业船舶管理条例》等相关法律、法规规定执行。
按明文援引核对办理
-/
def check_b99909327e05_59 : Rule :=
  ⟨"本省行政区域内渔业船舶管理和渔港水域的水上交通安全监督管理，", "依照", "《浙江省渔港渔业船舶管理条例》等相关法律、法规规定", "执行", .direct⟩
theorem rule_b99909327e05_59 (e : Evidence) :
    review check_b99909327e05_59 e = success check_b99909327e05_59.mode ↔
    e.scope check_b99909327e05_59.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b99909327e05_59.authority = .yes ∧ e.version check_b99909327e05_59.authority = .yes ∧
    route check_b99909327e05_59 e = .yes ∧ e.performed check_b99909327e05_59.act = .yes ∧
    e.conformity check_b99909327e05_59.authority check_b99909327e05_59.act = .yes :=
  success_iff check_b99909327e05_59 e
example : tests check_b99909327e05_59 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省河湖长制规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529
原文节选
第三条（节选）　总河长是本行政区域全面推行河湖长制工作的第一责任人，按照规定由党委和政府主要负责人担任。
按明文援引核对办理
-/
def check_f25a06d57161_3 : Rule :=
  ⟨"总河长是本行政区域全面推行河湖长制工作的第一责任人，", "按照", "规定", "由党委和政府主要负责人担任", .direct⟩
theorem rule_f25a06d57161_3 (e : Evidence) :
    review check_f25a06d57161_3 e = success check_f25a06d57161_3.mode ↔
    e.scope check_f25a06d57161_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f25a06d57161_3.authority = .yes ∧ e.version check_f25a06d57161_3.authority = .yes ∧
    route check_f25a06d57161_3 e = .yes ∧ e.performed check_f25a06d57161_3.act = .yes ∧
    e.conformity check_f25a06d57161_3.authority check_f25a06d57161_3.act = .yes :=
  success_iff check_f25a06d57161_3 e
example : tests check_f25a06d57161_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第二十五条（节选）　渔业船舶所有权和国籍的登记，按照国家有关规定执行。
按明文援引核对办理
-/
def check_2b02537c1054_25 : Rule :=
  ⟨"渔业船舶所有权和国籍的登记，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_2b02537c1054_25 (e : Evidence) :
    review check_2b02537c1054_25 e = success check_2b02537c1054_25.mode ↔
    e.scope check_2b02537c1054_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2b02537c1054_25.authority = .yes ∧ e.version check_2b02537c1054_25.authority = .yes ∧
    route check_2b02537c1054_25 e = .yes ∧ e.performed check_2b02537c1054_25.act = .yes ∧
    e.conformity check_2b02537c1054_25.authority check_2b02537c1054_25.act = .yes :=
  success_iff check_2b02537c1054_25 e
example : tests check_2b02537c1054_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第二十八条（节选）　港口主管部门按照国家和省有关规定负责港口行政事业性收费的征管工作。
按明文援引核对办理
-/
def check_8c2858cb0fb8_28 : Rule :=
  ⟨"港口主管部门", "按照", "国家和省有关规定", "负责港口行政事业性收费的征管工作", .direct⟩
theorem rule_8c2858cb0fb8_28 (e : Evidence) :
    review check_8c2858cb0fb8_28 e = success check_8c2858cb0fb8_28.mode ↔
    e.scope check_8c2858cb0fb8_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8c2858cb0fb8_28.authority = .yes ∧ e.version check_8c2858cb0fb8_28.authority = .yes ∧
    route check_8c2858cb0fb8_28 e = .yes ∧ e.performed check_8c2858cb0fb8_28.act = .yes ∧
    e.conformity check_8c2858cb0fb8_28.authority check_8c2858cb0fb8_28.act = .yes :=
  success_iff check_8c2858cb0fb8_28 e
example : tests check_8c2858cb0fb8_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第六十条（节选）　业主决定不选聘物业服务人实行自我管理的，依照本条例相关规定执行。
按明文援引核对办理
-/
def check_5c9164b4ade8_60 : Rule :=
  ⟨"业主决定不选聘物业服务人实行自我管理的，", "依照", "本条例相关规定", "执行", .direct⟩
theorem rule_5c9164b4ade8_60 (e : Evidence) :
    review check_5c9164b4ade8_60 e = success check_5c9164b4ade8_60.mode ↔
    e.scope check_5c9164b4ade8_60.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5c9164b4ade8_60.authority = .yes ∧ e.version check_5c9164b4ade8_60.authority = .yes ∧
    route check_5c9164b4ade8_60 e = .yes ∧ e.performed check_5c9164b4ade8_60.act = .yes ∧
    e.conformity check_5c9164b4ade8_60.authority check_5c9164b4ade8_60.act = .yes :=
  success_iff check_5c9164b4ade8_60 e
example : tests check_5c9164b4ade8_60 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第十一条（节选）　本条所称身份信息的范围，按照国家有关规定执行。
按明文援引核对办理
-/
def check_c1d8ab18291e_11 : Rule :=
  ⟨"本条所称身份信息的范围，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_c1d8ab18291e_11 (e : Evidence) :
    review check_c1d8ab18291e_11 e = success check_c1d8ab18291e_11.mode ↔
    e.scope check_c1d8ab18291e_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c1d8ab18291e_11.authority = .yes ∧ e.version check_c1d8ab18291e_11.authority = .yes ∧
    route check_c1d8ab18291e_11 e = .yes ∧ e.performed check_c1d8ab18291e_11.act = .yes ∧
    e.conformity check_c1d8ab18291e_11.authority check_c1d8ab18291e_11.act = .yes :=
  success_iff check_c1d8ab18291e_11 e
example : tests check_c1d8ab18291e_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第二十条（节选）　单位从事知识产权申请、登记、注册、代理、检索、导航、分析评议、维持、变更、许可、转让活动发生的费用，以及符合条件的与知识产权保护和促进活动相关的其他直接费用，列入研发费用支出，并按照国家有关规定享受研发费用加计扣除优惠。
按明文援引核对办理
-/
def check_d649c9985651_20 : Rule :=
  ⟨"单位从事知识产权申请、登记、注册、代理、检索、导航、分析评议、维持、变更、许可、转让活动发生的费用，以及符合条件的与知识产权保护和促进活动相关的其他直接费用，列入研发费用支出，并", "按照", "国家有关规定", "享受研发费用加计扣除优惠", .direct⟩
theorem rule_d649c9985651_20 (e : Evidence) :
    review check_d649c9985651_20 e = success check_d649c9985651_20.mode ↔
    e.scope check_d649c9985651_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d649c9985651_20.authority = .yes ∧ e.version check_d649c9985651_20.authority = .yes ∧
    route check_d649c9985651_20 e = .yes ∧ e.performed check_d649c9985651_20.act = .yes ∧
    e.conformity check_d649c9985651_20.authority check_d649c9985651_20.act = .yes :=
  success_iff check_d649c9985651_20 e
example : tests check_d649c9985651_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第二十八条（节选）　高等学校和职业技术学校毕业生，进入本省政府投资设立的养老机构、社会资本设立的非营利性养老机构和组织、社区居家养老服务照料中心工作的，按照省有关规定给予入职奖励和补贴。
按明文援引核对办理
-/
def check_cc537830a43c_28 : Rule :=
  ⟨"高等学校和职业技术学校毕业生，进入本省政府投资设立的养老机构、社会资本设立的非营利性养老机构和组织、社区居家养老服务照料中心工作的，", "按照", "省有关规定", "给予入职奖励和补贴", .direct⟩
theorem rule_cc537830a43c_28 (e : Evidence) :
    review check_cc537830a43c_28 e = success check_cc537830a43c_28.mode ↔
    e.scope check_cc537830a43c_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_cc537830a43c_28.authority = .yes ∧ e.version check_cc537830a43c_28.authority = .yes ∧
    route check_cc537830a43c_28 e = .yes ∧ e.performed check_cc537830a43c_28.act = .yes ∧
    e.conformity check_cc537830a43c_28.authority check_cc537830a43c_28.act = .yes :=
  success_iff check_cc537830a43c_28 e
example : tests check_cc537830a43c_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第二条（节选）　法律援助、司法救助依照国家和省的有关规定执行。
按明文援引核对办理
-/
def check_f99aa438d81a_2 : Rule :=
  ⟨"法律援助、司法救助", "依照", "国家和省的有关规定", "执行", .direct⟩
theorem rule_f99aa438d81a_2 (e : Evidence) :
    review check_f99aa438d81a_2 e = success check_f99aa438d81a_2.mode ↔
    e.scope check_f99aa438d81a_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f99aa438d81a_2.authority = .yes ∧ e.version check_f99aa438d81a_2.authority = .yes ∧
    route check_f99aa438d81a_2 e = .yes ∧ e.performed check_f99aa438d81a_2.act = .yes ∧
    e.conformity check_f99aa438d81a_2.authority check_f99aa438d81a_2.act = .yes :=
  success_iff check_f99aa438d81a_2 e
example : tests check_f99aa438d81a_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第四十七条（节选）　县级以上人民政府粮食行政主管部门依照本条例和有关法律、法规规定，对粮食收购、储存、运输、政策性粮食加工与销售、原粮销售等活动进行监督管理。
按明文援引核对办理
-/
def check_eb63b04da706_47 : Rule :=
  ⟨"县级以上人民政府粮食行政主管部门", "依照", "本条例和有关法律、法规规定", "对粮食收购、储存、运输、政策性粮食加工与销售、原粮销售等活动进行监督管理", .direct⟩
theorem rule_eb63b04da706_47 (e : Evidence) :
    review check_eb63b04da706_47 e = success check_eb63b04da706_47.mode ↔
    e.scope check_eb63b04da706_47.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_eb63b04da706_47.authority = .yes ∧ e.version check_eb63b04da706_47.authority = .yes ∧
    route check_eb63b04da706_47 e = .yes ∧ e.performed check_eb63b04da706_47.act = .yes ∧
    e.conformity check_eb63b04da706_47.authority check_eb63b04da706_47.act = .yes :=
  success_iff check_eb63b04da706_47 e
example : tests check_eb63b04da706_47 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第十条（节选）　县级以上红十字会建立理事会、常务理事会和监事会，并按照相关规定建立执行委员会。
按明文援引核对办理
-/
def check_2f95ac4c9517_10 : Rule :=
  ⟨"县级以上红十字会建立理事会、常务理事会和监事会，并", "按照", "相关规定", "建立执行委员会", .direct⟩
theorem rule_2f95ac4c9517_10 (e : Evidence) :
    review check_2f95ac4c9517_10 e = success check_2f95ac4c9517_10.mode ↔
    e.scope check_2f95ac4c9517_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2f95ac4c9517_10.authority = .yes ∧ e.version check_2f95ac4c9517_10.authority = .yes ∧
    route check_2f95ac4c9517_10 e = .yes ∧ e.performed check_2f95ac4c9517_10.act = .yes ∧
    e.conformity check_2f95ac4c9517_10.authority check_2f95ac4c9517_10.act = .yes :=
  success_iff check_2f95ac4c9517_10 e
example : tests check_2f95ac4c9517_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第二十七条（节选）　红色资源中可移动文物、档案，按照有关法律、法规规定实施保护管理。
按明文援引核对办理
-/
def check_a0a93f3d2fce_27 : Rule :=
  ⟨"红色资源中可移动文物、档案，", "按照", "有关法律、法规规定", "实施保护管理", .direct⟩
theorem rule_a0a93f3d2fce_27 (e : Evidence) :
    review check_a0a93f3d2fce_27 e = success check_a0a93f3d2fce_27.mode ↔
    e.scope check_a0a93f3d2fce_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a0a93f3d2fce_27.authority = .yes ∧ e.version check_a0a93f3d2fce_27.authority = .yes ∧
    route check_a0a93f3d2fce_27 e = .yes ∧ e.performed check_a0a93f3d2fce_27.act = .yes ∧
    e.conformity check_a0a93f3d2fce_27.authority check_a0a93f3d2fce_27.act = .yes :=
  success_iff check_a0a93f3d2fce_27 e
example : tests check_a0a93f3d2fce_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第四条（节选）　原实行基本养老保险行业统筹的企业，按照国家规定参加基本养老保险。
按明文援引核对办理
-/
def check_e81b1a594a42_4 : Rule :=
  ⟨"原实行基本养老保险行业统筹的企业，", "按照", "国家规定", "参加基本养老保险", .direct⟩
theorem rule_e81b1a594a42_4 (e : Evidence) :
    review check_e81b1a594a42_4 e = success check_e81b1a594a42_4.mode ↔
    e.scope check_e81b1a594a42_4.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e81b1a594a42_4.authority = .yes ∧ e.version check_e81b1a594a42_4.authority = .yes ∧
    route check_e81b1a594a42_4 e = .yes ∧ e.performed check_e81b1a594a42_4.act = .yes ∧
    e.conformity check_e81b1a594a42_4.authority check_e81b1a594a42_4.act = .yes :=
  success_iff check_e81b1a594a42_4 e
example : tests check_e81b1a594a42_4 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第三十三条（节选）　基础养老金和个人账户养老金的计发办法按照本条例第三十二条规定执行。
按明文援引核对办理
-/
def check_e81b1a594a42_33 : Rule :=
  ⟨"基础养老金和个人账户养老金的计发办法", "按照", "本条例第三十二条规定", "执行", .direct⟩
theorem rule_e81b1a594a42_33 (e : Evidence) :
    review check_e81b1a594a42_33 e = success check_e81b1a594a42_33.mode ↔
    e.scope check_e81b1a594a42_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e81b1a594a42_33.authority = .yes ∧ e.version check_e81b1a594a42_33.authority = .yes ∧
    route check_e81b1a594a42_33 e = .yes ∧ e.performed check_e81b1a594a42_33.act = .yes ∧
    e.conformity check_e81b1a594a42_33.authority check_e81b1a594a42_33.act = .yes :=
  success_iff check_e81b1a594a42_33 e
example : tests check_e81b1a594a42_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第二十六条（节选）　风景名胜区内的建设项目，应当经风景名胜区管理机构审核后，依照本条例和有关法律、法规的规定办理规划、用地、环境影响评价等审批手续。
按明文援引核对办理
-/
def check_5e3d94522811_26 : Rule :=
  ⟨"风景名胜区内的建设项目，应当经风景名胜区管理机构审核后，", "依照", "本条例和有关法律、法规的规定", "办理规划、用地、环境影响评价等审批手续", .direct⟩
theorem rule_5e3d94522811_26 (e : Evidence) :
    review check_5e3d94522811_26 e = success check_5e3d94522811_26.mode ↔
    e.scope check_5e3d94522811_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5e3d94522811_26.authority = .yes ∧ e.version check_5e3d94522811_26.authority = .yes ∧
    route check_5e3d94522811_26 e = .yes ∧ e.performed check_5e3d94522811_26.act = .yes ∧
    e.conformity check_5e3d94522811_26.authority check_5e3d94522811_26.act = .yes :=
  success_iff check_5e3d94522811_26 e
example : tests check_5e3d94522811_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第三十条（节选）　风景名胜区内建设项目规划许可内容的变更、建设工程竣工规划核实、房屋用途变更管理、临时建筑用途管理等依照城乡规划法、《浙江省城乡规划条例》的规定执行。
按明文援引核对办理
-/
def check_5e3d94522811_30 : Rule :=
  ⟨"风景名胜区内建设项目规划许可内容的变更、建设工程竣工规划核实、房屋用途变更管理、临时建筑用途管理等", "依照", "城乡规划法、《浙江省城乡规划条例》的规定", "执行", .direct⟩
theorem rule_5e3d94522811_30 (e : Evidence) :
    review check_5e3d94522811_30 e = success check_5e3d94522811_30.mode ↔
    e.scope check_5e3d94522811_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5e3d94522811_30.authority = .yes ∧ e.version check_5e3d94522811_30.authority = .yes ∧
    route check_5e3d94522811_30 e = .yes ∧ e.performed check_5e3d94522811_30.act = .yes ∧
    e.conformity check_5e3d94522811_30.authority check_5e3d94522811_30.act = .yes :=
  success_iff check_5e3d94522811_30 e
example : tests check_5e3d94522811_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
