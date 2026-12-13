import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第五十四条（节选）　鼓励社会组织和个人向义务教育捐赠,鼓励按照国家有关基金会管理的规定设立义务教育基金。
按明文援引核对办理
-/
def check_605d6b3b40ef_54 : Rule :=
  ⟨"鼓励社会组织和个人向义务教育捐赠,鼓励", "按照", "国家有关基金会管理的规定", "设立义务教育基金", .direct⟩
theorem rule_605d6b3b40ef_54 (e : Evidence) :
    review check_605d6b3b40ef_54 e = success check_605d6b3b40ef_54.mode ↔
    e.scope check_605d6b3b40ef_54.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_605d6b3b40ef_54.authority = .yes ∧ e.version check_605d6b3b40ef_54.authority = .yes ∧
    route check_605d6b3b40ef_54 e = .yes ∧ e.performed check_605d6b3b40ef_54.act = .yes ∧
    e.conformity check_605d6b3b40ef_54.authority check_605d6b3b40ef_54.act = .yes :=
  success_iff check_605d6b3b40ef_54 e
example : tests check_605d6b3b40ef_54 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第五十六条（节选）　罢免的程序和要求按照选举法第十章的规定办理。
按明文援引核对办理
-/
def check_9dd5f7b353fc_56 : Rule :=
  ⟨"罢免的程序和要求", "按照", "选举法第十章的规定", "办理", .direct⟩
theorem rule_9dd5f7b353fc_56 (e : Evidence) :
    review check_9dd5f7b353fc_56 e = success check_9dd5f7b353fc_56.mode ↔
    e.scope check_9dd5f7b353fc_56.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9dd5f7b353fc_56.authority = .yes ∧ e.version check_9dd5f7b353fc_56.authority = .yes ∧
    route check_9dd5f7b353fc_56 e = .yes ∧ e.performed check_9dd5f7b353fc_56.act = .yes ∧
    e.conformity check_9dd5f7b353fc_56.authority check_9dd5f7b353fc_56.act = .yes :=
  success_iff check_9dd5f7b353fc_56 e
example : tests check_9dd5f7b353fc_56 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第二十五条（节选）　土地承包经营权证或者林权证等证书的换发、补发、注销等按照不动产登记相关规定执行。
按明文援引核对办理
-/
def check_80fe59cdfa5f_25 : Rule :=
  ⟨"土地承包经营权证或者林权证等证书的换发、补发、注销等", "按照", "不动产登记相关规定", "执行", .direct⟩
theorem rule_80fe59cdfa5f_25 (e : Evidence) :
    review check_80fe59cdfa5f_25 e = success check_80fe59cdfa5f_25.mode ↔
    e.scope check_80fe59cdfa5f_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_80fe59cdfa5f_25.authority = .yes ∧ e.version check_80fe59cdfa5f_25.authority = .yes ∧
    route check_80fe59cdfa5f_25 e = .yes ∧ e.performed check_80fe59cdfa5f_25.act = .yes ∧
    e.conformity check_80fe59cdfa5f_25.authority check_80fe59cdfa5f_25.act = .yes :=
  success_iff check_80fe59cdfa5f_25 e
example : tests check_80fe59cdfa5f_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第三十八条（节选）　再流转土地经营权时，受让方为工商企业的，按照本实施办法第三十四条的规定执行。
按明文援引核对办理
-/
def check_80fe59cdfa5f_38 : Rule :=
  ⟨"再流转土地经营权时，受让方为工商企业的，", "按照", "本实施办法第三十四条的规定", "执行", .direct⟩
theorem rule_80fe59cdfa5f_38 (e : Evidence) :
    review check_80fe59cdfa5f_38 e = success check_80fe59cdfa5f_38.mode ↔
    e.scope check_80fe59cdfa5f_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_80fe59cdfa5f_38.authority = .yes ∧ e.version check_80fe59cdfa5f_38.authority = .yes ∧
    route check_80fe59cdfa5f_38 e = .yes ∧ e.performed check_80fe59cdfa5f_38.act = .yes ∧
    e.conformity check_80fe59cdfa5f_38.authority check_80fe59cdfa5f_38.act = .yes :=
  success_iff check_80fe59cdfa5f_38 e
example : tests check_80fe59cdfa5f_38 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第五十二条（节选）　街道办事处开展农村土地承包、土地经营权流转等农村土地承包管理工作，参照本实施办法关于乡镇人民政府的有关规定执行。
按参照援引核对办理
-/
def check_80fe59cdfa5f_52 : Rule :=
  ⟨"街道办事处开展农村土地承包、土地经营权流转等农村土地承包管理工作，", "参照", "本实施办法关于乡镇人民政府的有关规定", "执行", .analogous⟩
theorem rule_80fe59cdfa5f_52 (e : Evidence) :
    review check_80fe59cdfa5f_52 e = success check_80fe59cdfa5f_52.mode ↔
    e.scope check_80fe59cdfa5f_52.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_80fe59cdfa5f_52.authority = .yes ∧ e.version check_80fe59cdfa5f_52.authority = .yes ∧
    route check_80fe59cdfa5f_52 e = .yes ∧ e.performed check_80fe59cdfa5f_52.act = .yes ∧
    e.conformity check_80fe59cdfa5f_52.authority check_80fe59cdfa5f_52.act = .yes :=
  success_iff check_80fe59cdfa5f_52 e
example : tests check_80fe59cdfa5f_52 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第八条（节选）　鼓励、支持台湾同胞投资者参与本省经济高质量发展、乡村振兴战略和成渝地区双城经济圈建设，在本省投资支柱产业和数字经济，设立区域总部、研发设计中心、运营和物流中心，按照规定享受相关支持政策。
按明文援引核对办理
-/
def check_831bb188b522_8 : Rule :=
  ⟨"鼓励、支持台湾同胞投资者参与本省经济高质量发展、乡村振兴战略和成渝地区双城经济圈建设，在本省投资支柱产业和数字经济，设立区域总部、研发设计中心、运营和物流中心，", "按照", "规定", "享受相关支持政策", .direct⟩
theorem rule_831bb188b522_8 (e : Evidence) :
    review check_831bb188b522_8 e = success check_831bb188b522_8.mode ↔
    e.scope check_831bb188b522_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_831bb188b522_8.authority = .yes ∧ e.version check_831bb188b522_8.authority = .yes ∧
    route check_831bb188b522_8 e = .yes ∧ e.performed check_831bb188b522_8.act = .yes ∧
    e.conformity check_831bb188b522_8.authority check_831bb188b522_8.act = .yes :=
  success_iff check_831bb188b522_8 e
example : tests check_831bb188b522_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第五十三条（节选）　县级以上地方总工会、产业工会及其所属的事业单位离休、退休人员的待遇及所需费用，按照国家有关规定执行。
按明文援引核对办理
-/
def check_77dc3832dd4d_53 : Rule :=
  ⟨"县级以上地方总工会、产业工会及其所属的事业单位离休、退休人员的待遇及所需费用，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_77dc3832dd4d_53 (e : Evidence) :
    review check_77dc3832dd4d_53 e = success check_77dc3832dd4d_53.mode ↔
    e.scope check_77dc3832dd4d_53.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_77dc3832dd4d_53.authority = .yes ∧ e.version check_77dc3832dd4d_53.authority = .yes ∧
    route check_77dc3832dd4d_53 e = .yes ∧ e.performed check_77dc3832dd4d_53.act = .yes ∧
    e.conformity check_77dc3832dd4d_53.authority check_77dc3832dd4d_53.act = .yes :=
  success_iff check_77dc3832dd4d_53 e
example : tests check_77dc3832dd4d_53 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第五条（节选）　各级各类学校和其他教育机构根据《教师法》和有关法律法规的规定，进行教师管理工作。
按明文援引核对办理
-/
def check_76e25cb8a3bc_5 : Rule :=
  ⟨"各级各类学校和其他教育机构", "根据", "《教师法》和有关法律法规的规定", "进行教师管理工作", .direct⟩
theorem rule_76e25cb8a3bc_5 (e : Evidence) :
    review check_76e25cb8a3bc_5 e = success check_76e25cb8a3bc_5.mode ↔
    e.scope check_76e25cb8a3bc_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_76e25cb8a3bc_5.authority = .yes ∧ e.version check_76e25cb8a3bc_5.authority = .yes ∧
    route check_76e25cb8a3bc_5 e = .yes ∧ e.performed check_76e25cb8a3bc_5.act = .yes ∧
    e.conformity check_76e25cb8a3bc_5.authority check_76e25cb8a3bc_5.act = .yes :=
  success_iff check_76e25cb8a3bc_5 e
example : tests check_76e25cb8a3bc_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第二十五条（节选）　鼓励和扶持兴办残疾人福利企业、盲人按摩机构和其他集中安置残疾人就业的福利性单位，并依照有关规定减免税费。
按明文援引核对办理
-/
def check_37f5db8a9828_25 : Rule :=
  ⟨"鼓励和扶持兴办残疾人福利企业、盲人按摩机构和其他集中安置残疾人就业的福利性单位，并", "依照", "有关规定", "减免税费", .direct⟩
theorem rule_37f5db8a9828_25 (e : Evidence) :
    review check_37f5db8a9828_25 e = success check_37f5db8a9828_25.mode ↔
    e.scope check_37f5db8a9828_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_37f5db8a9828_25.authority = .yes ∧ e.version check_37f5db8a9828_25.authority = .yes ∧
    route check_37f5db8a9828_25 e = .yes ∧ e.performed check_37f5db8a9828_25.act = .yes ∧
    e.conformity check_37f5db8a9828_25.authority check_37f5db8a9828_25.act = .yes :=
  success_iff check_37f5db8a9828_25 e
example : tests check_37f5db8a9828_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第四十五条（节选）　计划生育技术服务机构开展计划生育技术服务活动，依照《计划生育技术服务管理条例》的规定执行。
按明文援引核对办理
-/
def check_9d360930a176_45 : Rule :=
  ⟨"计划生育技术服务机构开展计划生育技术服务活动，", "依照", "《计划生育技术服务管理条例》的规定", "执行", .direct⟩
theorem rule_9d360930a176_45 (e : Evidence) :
    review check_9d360930a176_45 e = success check_9d360930a176_45.mode ↔
    e.scope check_9d360930a176_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9d360930a176_45.authority = .yes ∧ e.version check_9d360930a176_45.authority = .yes ∧
    route check_9d360930a176_45 e = .yes ∧ e.performed check_9d360930a176_45.act = .yes ∧
    e.conformity check_9d360930a176_45.authority check_9d360930a176_45.act = .yes :=
  success_iff check_9d360930a176_45 e
example : tests check_9d360930a176_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第三十二条（节选）　采用合同能源管理方式实施的节能改造项目，按照国家和省有关规定享受税收优惠和资金支持。
按明文援引核对办理
-/
def check_085d916a94dc_32 : Rule :=
  ⟨"采用合同能源管理方式实施的节能改造项目，", "按照", "国家和省有关规定", "享受税收优惠和资金支持", .direct⟩
theorem rule_085d916a94dc_32 (e : Evidence) :
    review check_085d916a94dc_32 e = success check_085d916a94dc_32.mode ↔
    e.scope check_085d916a94dc_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_085d916a94dc_32.authority = .yes ∧ e.version check_085d916a94dc_32.authority = .yes ∧
    route check_085d916a94dc_32 e = .yes ∧ e.performed check_085d916a94dc_32.act = .yes ∧
    e.conformity check_085d916a94dc_32.authority check_085d916a94dc_32.act = .yes :=
  success_iff check_085d916a94dc_32 e
example : tests check_085d916a94dc_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第四十五条（节选）　都江堰水利工程的建设、管理和保护除按照《四川省都江堰水利工程管理条例》规定执行外，涉及世界遗产保护范围内的适用本条例。
按明文援引核对办理
-/
def check_bd567fc22f64_45 : Rule :=
  ⟨"都江堰水利工程的建设、管理和保护除", "按照", "《四川省都江堰水利工程管理条例》规定", "执行外，涉及世界遗产保护范围内的适用本条例", .direct⟩
theorem rule_bd567fc22f64_45 (e : Evidence) :
    review check_bd567fc22f64_45 e = success check_bd567fc22f64_45.mode ↔
    e.scope check_bd567fc22f64_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bd567fc22f64_45.authority = .yes ∧ e.version check_bd567fc22f64_45.authority = .yes ∧
    route check_bd567fc22f64_45 e = .yes ∧ e.performed check_bd567fc22f64_45.act = .yes ∧
    e.conformity check_bd567fc22f64_45.authority check_bd567fc22f64_45.act = .yes :=
  success_iff check_bd567fc22f64_45 e
example : tests check_bd567fc22f64_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第七条（节选）　议程草案中列有审议地方性法规案的，按照规定将准备提请会议审议的地方性法规草案及说明发给代表。
按明文援引核对办理
-/
def check_9e9f764b8b56_7 : Rule :=
  ⟨"议程草案中列有审议地方性法规案的，", "按照", "规定", "将准备提请会议审议的地方性法规草案及说明发给代表", .direct⟩
theorem rule_9e9f764b8b56_7 (e : Evidence) :
    review check_9e9f764b8b56_7 e = success check_9e9f764b8b56_7.mode ↔
    e.scope check_9e9f764b8b56_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9e9f764b8b56_7.authority = .yes ∧ e.version check_9e9f764b8b56_7.authority = .yes ∧
    route check_9e9f764b8b56_7 e = .yes ∧ e.performed check_9e9f764b8b56_7.act = .yes ∧
    e.conformity check_9e9f764b8b56_7.authority check_9e9f764b8b56_7.act = .yes :=
  success_iff check_9e9f764b8b56_7 e
example : tests check_9e9f764b8b56_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第四十三条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_9e9f764b8b56_43 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_9e9f764b8b56_43 (e : Evidence) :
    review check_9e9f764b8b56_43 e = success check_9e9f764b8b56_43.mode ↔
    e.scope check_9e9f764b8b56_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9e9f764b8b56_43.authority = .yes ∧ e.version check_9e9f764b8b56_43.authority = .yes ∧
    route check_9e9f764b8b56_43 e = .yes ∧ e.performed check_9e9f764b8b56_43.act = .yes ∧
    e.conformity check_9e9f764b8b56_43.authority check_9e9f764b8b56_43.act = .yes :=
  success_iff check_9e9f764b8b56_43 e
example : tests check_9e9f764b8b56_43 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第十八条（节选）　行政性收费是指国家行政机关或依法行使行政管理职权的单位在管理社会、经济、技术事务和自然资源的过程中，依据法律、法规和国务院或省人民政府的规定实施的收费。
按明文援引核对办理
-/
def check_b18bf3acba7a_18 : Rule :=
  ⟨"行政性收费是指国家行政机关或依法行使行政管理职权的单位在管理社会、经济、技术事务和自然资源的过程中，", "依据", "法律、法规和国务院或省人民政府的规定", "实施的收费", .direct⟩
theorem rule_b18bf3acba7a_18 (e : Evidence) :
    review check_b18bf3acba7a_18 e = success check_b18bf3acba7a_18.mode ↔
    e.scope check_b18bf3acba7a_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b18bf3acba7a_18.authority = .yes ∧ e.version check_b18bf3acba7a_18.authority = .yes ∧
    route check_b18bf3acba7a_18 e = .yes ∧ e.performed check_b18bf3acba7a_18.act = .yes ∧
    e.conformity check_b18bf3acba7a_18.authority check_b18bf3acba7a_18.act = .yes :=
  success_iff check_b18bf3acba7a_18 e
example : tests check_b18bf3acba7a_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第十七条（节选）　省人民政府企业技术创新主管部门组织科技、经济等方面的专家成立专家评审委员会，提出评审意见，根据评审意见和国家有关规定确定项目补助。
按明文援引核对办理
-/
def check_6672fb9fa0a5_17 : Rule :=
  ⟨"省人民政府企业技术创新主管部门组织科技、经济等方面的专家成立专家评审委员会，提出评审意见，", "根据", "评审意见和国家有关规定", "确定项目补助", .direct⟩
theorem rule_6672fb9fa0a5_17 (e : Evidence) :
    review check_6672fb9fa0a5_17 e = success check_6672fb9fa0a5_17.mode ↔
    e.scope check_6672fb9fa0a5_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6672fb9fa0a5_17.authority = .yes ∧ e.version check_6672fb9fa0a5_17.authority = .yes ∧
    route check_6672fb9fa0a5_17 e = .yes ∧ e.performed check_6672fb9fa0a5_17.act = .yes ∧
    e.conformity check_6672fb9fa0a5_17.authority check_6672fb9fa0a5_17.act = .yes :=
  success_iff check_6672fb9fa0a5_17 e
example : tests check_6672fb9fa0a5_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第七十九条（节选）　驻川研究开发机构、高等院校、国有独资企业及国有资本占控股地位或者主导地位的企业开展科技成果转化活动，可以按照本条例有关规定执行。
按明文援引核对办理
-/
def check_f0cd6d75015f_79 : Rule :=
  ⟨"驻川研究开发机构、高等院校、国有独资企业及国有资本占控股地位或者主导地位的企业开展科技成果转化活动，可以", "按照", "本条例有关规定", "执行", .direct⟩
theorem rule_f0cd6d75015f_79 (e : Evidence) :
    review check_f0cd6d75015f_79 e = success check_f0cd6d75015f_79.mode ↔
    e.scope check_f0cd6d75015f_79.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f0cd6d75015f_79.authority = .yes ∧ e.version check_f0cd6d75015f_79.authority = .yes ∧
    route check_f0cd6d75015f_79 e = .yes ∧ e.performed check_f0cd6d75015f_79.act = .yes ∧
    e.conformity check_f0cd6d75015f_79.authority check_f0cd6d75015f_79.act = .yes :=
  success_iff check_f0cd6d75015f_79 e
example : tests check_f0cd6d75015f_79 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第十六条（节选）　县道、乡道的命名和编号，由省人民政府交通运输主管部门按照国务院交通运输主管部门的规定确定。
按明文援引核对办理
-/
def check_a98e25c936a4_16 : Rule :=
  ⟨"县道、乡道的命名和编号，由省人民政府交通运输主管部门", "按照", "国务院交通运输主管部门的规定", "确定", .direct⟩
theorem rule_a98e25c936a4_16 (e : Evidence) :
    review check_a98e25c936a4_16 e = success check_a98e25c936a4_16.mode ↔
    e.scope check_a98e25c936a4_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a98e25c936a4_16.authority = .yes ∧ e.version check_a98e25c936a4_16.authority = .yes ∧
    route check_a98e25c936a4_16 e = .yes ∧ e.performed check_a98e25c936a4_16.act = .yes ∧
    e.conformity check_a98e25c936a4_16.authority check_a98e25c936a4_16.act = .yes :=
  success_iff check_a98e25c936a4_16 e
example : tests check_a98e25c936a4_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第二十条（节选）　农村公路建设项目应当由具有相应资质的单位设计，设计文件按照省人民政府交通运输主管部门的规定报县级以上地方人民政府交通运输主管部门批准。
按明文援引核对办理
-/
def check_a98e25c936a4_20 : Rule :=
  ⟨"农村公路建设项目应当由具有相应资质的单位设计，设计文件", "按照", "省人民政府交通运输主管部门的规定", "报县级以上地方人民政府交通运输主管部门批准", .direct⟩
theorem rule_a98e25c936a4_20 (e : Evidence) :
    review check_a98e25c936a4_20 e = success check_a98e25c936a4_20.mode ↔
    e.scope check_a98e25c936a4_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a98e25c936a4_20.authority = .yes ∧ e.version check_a98e25c936a4_20.authority = .yes ∧
    route check_a98e25c936a4_20 e = .yes ∧ e.performed check_a98e25c936a4_20.act = .yes ∧
    e.conformity check_a98e25c936a4_20.authority check_a98e25c936a4_20.act = .yes :=
  success_iff check_a98e25c936a4_20 e
example : tests check_a98e25c936a4_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第十条（节选）　华侨在本省投资设立的高新技术企业和西部大开发鼓励类产业企业，按照有关规定享受税收优惠政策。
按明文援引核对办理
-/
def check_3b792411e3e0_10 : Rule :=
  ⟨"华侨在本省投资设立的高新技术企业和西部大开发鼓励类产业企业，", "按照", "有关规定", "享受税收优惠政策", .direct⟩
theorem rule_3b792411e3e0_10 (e : Evidence) :
    review check_3b792411e3e0_10 e = success check_3b792411e3e0_10.mode ↔
    e.scope check_3b792411e3e0_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3b792411e3e0_10.authority = .yes ∧ e.version check_3b792411e3e0_10.authority = .yes ∧
    route check_3b792411e3e0_10 e = .yes ∧ e.performed check_3b792411e3e0_10.act = .yes ∧
    e.conformity check_3b792411e3e0_10.authority check_3b792411e3e0_10.act = .yes :=
  success_iff check_3b792411e3e0_10 e
example : tests check_3b792411e3e0_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第二十四条（节选）　华侨可以按照法律、法规和相关政策的规定在本省购买房屋。
按明文援引核对办理
-/
def check_3b792411e3e0_24 : Rule :=
  ⟨"华侨可以", "按照", "法律、法规和相关政策的规定", "在本省购买房屋", .direct⟩
theorem rule_3b792411e3e0_24 (e : Evidence) :
    review check_3b792411e3e0_24 e = success check_3b792411e3e0_24.mode ↔
    e.scope check_3b792411e3e0_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3b792411e3e0_24.authority = .yes ∧ e.version check_3b792411e3e0_24.authority = .yes ∧
    route check_3b792411e3e0_24 e = .yes ∧ e.performed check_3b792411e3e0_24.act = .yes ∧
    e.conformity check_3b792411e3e0_24.authority check_3b792411e3e0_24.act = .yes :=
  success_iff check_3b792411e3e0_24 e
example : tests check_3b792411e3e0_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第十七条（节选）　宗教院校的教师资格认定、职称评审聘任和学生学位授予制度，按照国务院宗教事务部门制定的规定执行。
按明文援引核对办理
-/
def check_41b71eea06fb_17 : Rule :=
  ⟨"宗教院校的教师资格认定、职称评审聘任和学生学位授予制度，", "按照", "国务院宗教事务部门制定的规定", "执行", .direct⟩
theorem rule_41b71eea06fb_17 (e : Evidence) :
    review check_41b71eea06fb_17 e = success check_41b71eea06fb_17.mode ↔
    e.scope check_41b71eea06fb_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_41b71eea06fb_17.authority = .yes ∧ e.version check_41b71eea06fb_17.authority = .yes ∧
    route check_41b71eea06fb_17 e = .yes ∧ e.performed check_41b71eea06fb_17.act = .yes ∧
    e.conformity check_41b71eea06fb_17.authority check_41b71eea06fb_17.act = .yes :=
  success_iff check_41b71eea06fb_17 e
example : tests check_41b71eea06fb_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第二十二条（节选）　职工被派遣出境工作的，其工伤保险按照国家有关规定执行。
按明文援引核对办理
-/
def check_0b3ea3538ae3_22 : Rule :=
  ⟨"职工被派遣出境工作的，其工伤保险", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_0b3ea3538ae3_22 (e : Evidence) :
    review check_0b3ea3538ae3_22 e = success check_0b3ea3538ae3_22.mode ↔
    e.scope check_0b3ea3538ae3_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0b3ea3538ae3_22.authority = .yes ∧ e.version check_0b3ea3538ae3_22.authority = .yes ∧
    route check_0b3ea3538ae3_22 e = .yes ∧ e.performed check_0b3ea3538ae3_22.act = .yes ∧
    e.conformity check_0b3ea3538ae3_22.authority check_0b3ea3538ae3_22.act = .yes :=
  success_iff check_0b3ea3538ae3_22 e
example : tests check_0b3ea3538ae3_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第二十八条（节选）　征集的普通高等学校的学生、从高原地区定向征集的青年以及从技师学院、高级技工学校征集的特殊技能人才，按照有关规定享受政策优待。
按明文援引核对办理
-/
def check_426e0aff018a_28 : Rule :=
  ⟨"征集的普通高等学校的学生、从高原地区定向征集的青年以及从技师学院、高级技工学校征集的特殊技能人才，", "按照", "有关规定", "享受政策优待", .direct⟩
theorem rule_426e0aff018a_28 (e : Evidence) :
    review check_426e0aff018a_28 e = success check_426e0aff018a_28.mode ↔
    e.scope check_426e0aff018a_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_426e0aff018a_28.authority = .yes ∧ e.version check_426e0aff018a_28.authority = .yes ∧
    route check_426e0aff018a_28 e = .yes ∧ e.performed check_426e0aff018a_28.act = .yes ∧
    e.conformity check_426e0aff018a_28.authority check_426e0aff018a_28.act = .yes :=
  success_iff check_426e0aff018a_28 e
example : tests check_426e0aff018a_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第二十三条（节选）　政务部门和公共服务组织应当按照国家和省有关规定对收集、产生的公共数据进行评估，科学合理确定共享属性，并定期更新。
按明文援引核对办理
-/
def check_183c35c39f87_23 : Rule :=
  ⟨"政务部门和公共服务组织应当", "按照", "国家和省有关规定", "对收集、产生的公共数据进行评估，科学合理确定共享属性，并定期更新", .direct⟩
theorem rule_183c35c39f87_23 (e : Evidence) :
    review check_183c35c39f87_23 e = success check_183c35c39f87_23.mode ↔
    e.scope check_183c35c39f87_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_183c35c39f87_23.authority = .yes ∧ e.version check_183c35c39f87_23.authority = .yes ∧
    route check_183c35c39f87_23 e = .yes ∧ e.performed check_183c35c39f87_23.act = .yes ∧
    e.conformity check_183c35c39f87_23.authority check_183c35c39f87_23.act = .yes :=
  success_iff check_183c35c39f87_23 e
example : tests check_183c35c39f87_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第十五条（节选）　对在未成年人保护工作中做出显著成绩的组织和个人，按照有关规定给予表彰、奖励。
按明文援引核对办理
-/
def check_fc14fff78fca_15 : Rule :=
  ⟨"对在未成年人保护工作中做出显著成绩的组织和个人，", "按照", "有关规定", "给予表彰、奖励", .direct⟩
theorem rule_fc14fff78fca_15 (e : Evidence) :
    review check_fc14fff78fca_15 e = success check_fc14fff78fca_15.mode ↔
    e.scope check_fc14fff78fca_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fc14fff78fca_15.authority = .yes ∧ e.version check_fc14fff78fca_15.authority = .yes ∧
    route check_fc14fff78fca_15 e = .yes ∧ e.performed check_fc14fff78fca_15.act = .yes ∧
    e.conformity check_fc14fff78fca_15.authority check_fc14fff78fca_15.act = .yes :=
  success_iff check_fc14fff78fca_15 e
example : tests check_fc14fff78fca_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第二十一条（节选）　组务公开以会议公开为主要形式，也可以参照村务公开的规定执行。
按参照援引核对办理
-/
def check_818dbe345820_21 : Rule :=
  ⟨"组务公开以会议公开为主要形式，也可以", "参照", "村务公开的规定", "执行", .analogous⟩
theorem rule_818dbe345820_21 (e : Evidence) :
    review check_818dbe345820_21 e = success check_818dbe345820_21.mode ↔
    e.scope check_818dbe345820_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_818dbe345820_21.authority = .yes ∧ e.version check_818dbe345820_21.authority = .yes ∧
    route check_818dbe345820_21 e = .yes ∧ e.performed check_818dbe345820_21.act = .yes ∧
    e.conformity check_818dbe345820_21.authority check_818dbe345820_21.act = .yes :=
  success_iff check_818dbe345820_21 e
example : tests check_818dbe345820_21 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第二十九条（节选）　属于国家重要地理信息数据的审核、公布，按照国家有关规定执行。
按明文援引核对办理
-/
def check_1e26ca2df728_29 : Rule :=
  ⟨"属于国家重要地理信息数据的审核、公布，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_1e26ca2df728_29 (e : Evidence) :
    review check_1e26ca2df728_29 e = success check_1e26ca2df728_29.mode ↔
    e.scope check_1e26ca2df728_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1e26ca2df728_29.authority = .yes ∧ e.version check_1e26ca2df728_29.authority = .yes ∧
    route check_1e26ca2df728_29 e = .yes ∧ e.performed check_1e26ca2df728_29.act = .yes ∧
    e.conformity check_1e26ca2df728_29.authority check_1e26ca2df728_29.act = .yes :=
  success_iff check_1e26ca2df728_29 e
example : tests check_1e26ca2df728_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第三十一条（节选）　认定为省级、市级、县级现代农业园区的，按照有关规定享受本级人民政府制定的奖补激励政策。
按明文援引核对办理
-/
def check_2bb447e90871_31 : Rule :=
  ⟨"认定为省级、市级、县级现代农业园区的，", "按照", "有关规定", "享受本级人民政府制定的奖补激励政策", .direct⟩
theorem rule_2bb447e90871_31 (e : Evidence) :
    review check_2bb447e90871_31 e = success check_2bb447e90871_31.mode ↔
    e.scope check_2bb447e90871_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2bb447e90871_31.authority = .yes ∧ e.version check_2bb447e90871_31.authority = .yes ∧
    route check_2bb447e90871_31 e = .yes ∧ e.performed check_2bb447e90871_31.act = .yes ∧
    e.conformity check_2bb447e90871_31.authority check_2bb447e90871_31.act = .yes :=
  success_iff check_2bb447e90871_31 e
example : tests check_2bb447e90871_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第三十二条（节选）　红十字会接受、使用捐赠财产开展人道救助工作所产生的实际成本，包括物流、交通、仓储、项目聘用人员报酬、志愿者补贴和保险等费用，严格按照有关规定从捐赠资金中据实列支，向社会公开，并通过捐赠协议或者募捐公告等方式向捐赠人事前明示。
按明文援引核对办理
-/
def check_1228c84fcc44_32 : Rule :=
  ⟨"红十字会接受、使用捐赠财产开展人道救助工作所产生的实际成本，包括物流、交通、仓储、项目聘用人员报酬、志愿者补贴和保险等费用，严格", "按照", "有关规定", "从捐赠资金中据实列支，向社会公开，并通过捐赠协议或者募捐公告等方式向捐赠人事前明示", .direct⟩
theorem rule_1228c84fcc44_32 (e : Evidence) :
    review check_1228c84fcc44_32 e = success check_1228c84fcc44_32.mode ↔
    e.scope check_1228c84fcc44_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1228c84fcc44_32.authority = .yes ∧ e.version check_1228c84fcc44_32.authority = .yes ∧
    route check_1228c84fcc44_32 e = .yes ∧ e.performed check_1228c84fcc44_32.act = .yes ∧
    e.conformity check_1228c84fcc44_32.authority check_1228c84fcc44_32.act = .yes :=
  success_iff check_1228c84fcc44_32 e
example : tests check_1228c84fcc44_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第二十七条（节选）　对按国家规定确定的特困人员中的老年人，由县级人民政府民政部门依照有关规定给予供养。
按明文援引核对办理
-/
def check_8a406e4094cf_27 : Rule :=
  ⟨"对按国家规定确定的特困人员中的老年人，由县级人民政府民政部门", "依照", "有关规定", "给予供养", .direct⟩
theorem rule_8a406e4094cf_27 (e : Evidence) :
    review check_8a406e4094cf_27 e = success check_8a406e4094cf_27.mode ↔
    e.scope check_8a406e4094cf_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8a406e4094cf_27.authority = .yes ∧ e.version check_8a406e4094cf_27.authority = .yes ∧
    route check_8a406e4094cf_27 e = .yes ∧ e.performed check_8a406e4094cf_27.act = .yes ∧
    e.conformity check_8a406e4094cf_27.authority check_8a406e4094cf_27.act = .yes :=
  success_iff check_8a406e4094cf_27 e
example : tests check_8a406e4094cf_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第二十二条（节选）　自然保护区的内部未分区的，依照国家和本条例有关核心区和缓冲区的规定管理。
按明文援引核对办理
-/
def check_b90efb018fd0_22 : Rule :=
  ⟨"自然保护区的内部未分区的，", "依照", "国家和本条例有关核心区和缓冲区的规定", "管理", .direct⟩
theorem rule_b90efb018fd0_22 (e : Evidence) :
    review check_b90efb018fd0_22 e = success check_b90efb018fd0_22.mode ↔
    e.scope check_b90efb018fd0_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b90efb018fd0_22.authority = .yes ∧ e.version check_b90efb018fd0_22.authority = .yes ∧
    route check_b90efb018fd0_22 e = .yes ∧ e.performed check_b90efb018fd0_22.act = .yes ∧
    e.conformity check_b90efb018fd0_22.authority check_b90efb018fd0_22.act = .yes :=
  success_iff check_b90efb018fd0_22 e
example : tests check_b90efb018fd0_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第三条（节选）　本条例所称财政收支，是指依照《中华人民共和国预算法》和国家其他有关规定，纳入预算管理的收入和支出，以及未纳入预算管理的其他财政资金的收入和支出。
按明文援引核对办理
-/
def check_1efee7485f97_3 : Rule :=
  ⟨"本条例所称财政收支，是指", "依照", "《中华人民共和国预算法》和国家其他有关规定", "纳入预算管理的收入和支出，以及未纳入预算管理的其他财政资金的收入和支出", .direct⟩
theorem rule_1efee7485f97_3 (e : Evidence) :
    review check_1efee7485f97_3 e = success check_1efee7485f97_3.mode ↔
    e.scope check_1efee7485f97_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1efee7485f97_3.authority = .yes ∧ e.version check_1efee7485f97_3.authority = .yes ∧
    route check_1efee7485f97_3 e = .yes ∧ e.performed check_1efee7485f97_3.act = .yes ∧
    e.conformity check_1efee7485f97_3.authority check_1efee7485f97_3.act = .yes :=
  success_iff check_1efee7485f97_3 e
example : tests check_1efee7485f97_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第三十四条（节选）　建立政府质量奖励制度，对质量工作成效显著、经济效益、社会效益处于行业领先地位的组织和质量工作成绩突出的个人，按照规定给予表彰奖励。
按明文援引核对办理
-/
def check_c52b15759124_34 : Rule :=
  ⟨"建立政府质量奖励制度，对质量工作成效显著、经济效益、社会效益处于行业领先地位的组织和质量工作成绩突出的个人，", "按照", "规定", "给予表彰奖励", .direct⟩
theorem rule_c52b15759124_34 (e : Evidence) :
    review check_c52b15759124_34 e = success check_c52b15759124_34.mode ↔
    e.scope check_c52b15759124_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c52b15759124_34.authority = .yes ∧ e.version check_c52b15759124_34.authority = .yes ∧
    route check_c52b15759124_34 e = .yes ∧ e.performed check_c52b15759124_34.act = .yes ∧
    e.conformity check_c52b15759124_34.authority check_c52b15759124_34.act = .yes :=
  success_iff check_c52b15759124_34 e
example : tests check_c52b15759124_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第七条（节选）　省重点保护野生植物名录的调整，按照前款规定执行。
按明文援引核对办理
-/
def check_8672e15a2269_7 : Rule :=
  ⟨"省重点保护野生植物名录的调整，", "按照", "前款规定", "执行", .direct⟩
theorem rule_8672e15a2269_7 (e : Evidence) :
    review check_8672e15a2269_7 e = success check_8672e15a2269_7.mode ↔
    e.scope check_8672e15a2269_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8672e15a2269_7.authority = .yes ∧ e.version check_8672e15a2269_7.authority = .yes ∧
    route check_8672e15a2269_7 e = .yes ∧ e.performed check_8672e15a2269_7.act = .yes ∧
    e.conformity check_8672e15a2269_7.authority check_8672e15a2269_7.act = .yes :=
  success_iff check_8672e15a2269_7 e
example : tests check_8672e15a2269_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第二十五条（节选）　认定代表性项目保护单位和代表性传承人，参照本条例代表性项目评审的有关规定进行认定。
按参照援引核对办理
-/
def check_250e377c926c_25 : Rule :=
  ⟨"认定代表性项目保护单位和代表性传承人，", "参照", "本条例代表性项目评审的有关规定", "进行认定", .analogous⟩
theorem rule_250e377c926c_25 (e : Evidence) :
    review check_250e377c926c_25 e = success check_250e377c926c_25.mode ↔
    e.scope check_250e377c926c_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_250e377c926c_25.authority = .yes ∧ e.version check_250e377c926c_25.authority = .yes ∧
    route check_250e377c926c_25 e = .yes ∧ e.performed check_250e377c926c_25.act = .yes ∧
    e.conformity check_250e377c926c_25.authority check_250e377c926c_25.act = .yes :=
  success_iff check_250e377c926c_25 e
example : tests check_250e377c926c_25 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第九十三条（节选）　完善食品生产经营许可备案数据库，按照有关规定向社会公开，供公众查询。
按明文援引核对办理
-/
def check_d040942681ff_93 : Rule :=
  ⟨"完善食品生产经营许可备案数据库，", "按照", "有关规定", "向社会公开，供公众查询", .direct⟩
theorem rule_d040942681ff_93 (e : Evidence) :
    review check_d040942681ff_93 e = success check_d040942681ff_93.mode ↔
    e.scope check_d040942681ff_93.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d040942681ff_93.authority = .yes ∧ e.version check_d040942681ff_93.authority = .yes ∧
    route check_d040942681ff_93 e = .yes ∧ e.performed check_d040942681ff_93.act = .yes ∧
    e.conformity check_d040942681ff_93.authority check_d040942681ff_93.act = .yes :=
  success_iff check_d040942681ff_93 e
example : tests check_d040942681ff_93 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第十七条（节选）　企业、高等院校、科研院所与示范区内研发机构合作开展科学研究，成果在示范区内产业化的，可以视为示范区内科研项目，按照规定享受相关优惠待遇。
按明文援引核对办理
-/
def check_98d30541d00d_17 : Rule :=
  ⟨"企业、高等院校、科研院所与示范区内研发机构合作开展科学研究，成果在示范区内产业化的，可以视为示范区内科研项目，", "按照", "规定", "享受相关优惠待遇", .direct⟩
theorem rule_98d30541d00d_17 (e : Evidence) :
    review check_98d30541d00d_17 e = success check_98d30541d00d_17.mode ↔
    e.scope check_98d30541d00d_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_98d30541d00d_17.authority = .yes ∧ e.version check_98d30541d00d_17.authority = .yes ∧
    route check_98d30541d00d_17 e = .yes ∧ e.performed check_98d30541d00d_17.act = .yes ∧
    e.conformity check_98d30541d00d_17.authority check_98d30541d00d_17.act = .yes :=
  success_iff check_98d30541d00d_17 e
example : tests check_98d30541d00d_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第二十九条（节选）　受托股权代持机构在股权退出时，所投入财政性资金出现亏损，经第三方评估机构评估，确认属于合法投资且已尽职履责的，可以按照规定予以核销。
按明文援引核对办理
-/
def check_98d30541d00d_29 : Rule :=
  ⟨"受托股权代持机构在股权退出时，所投入财政性资金出现亏损，经第三方评估机构评估，确认属于合法投资且已尽职履责的，可以", "按照", "规定", "予以核销", .direct⟩
theorem rule_98d30541d00d_29 (e : Evidence) :
    review check_98d30541d00d_29 e = success check_98d30541d00d_29.mode ↔
    e.scope check_98d30541d00d_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_98d30541d00d_29.authority = .yes ∧ e.version check_98d30541d00d_29.authority = .yes ∧
    route check_98d30541d00d_29 e = .yes ∧ e.performed check_98d30541d00d_29.act = .yes ∧
    e.conformity check_98d30541d00d_29.authority check_98d30541d00d_29.act = .yes :=
  success_iff check_98d30541d00d_29 e
example : tests check_98d30541d00d_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第四十四条（节选）　涉及知识产权对外转让的，按照国家有关规定办理。
按明文援引核对办理
-/
def check_98d30541d00d_44 : Rule :=
  ⟨"涉及知识产权对外转让的，", "按照", "国家有关规定", "办理", .direct⟩
theorem rule_98d30541d00d_44 (e : Evidence) :
    review check_98d30541d00d_44 e = success check_98d30541d00d_44.mode ↔
    e.scope check_98d30541d00d_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_98d30541d00d_44.authority = .yes ∧ e.version check_98d30541d00d_44.authority = .yes ∧
    route check_98d30541d00d_44 e = .yes ∧ e.performed check_98d30541d00d_44.act = .yes ∧
    e.conformity check_98d30541d00d_44.authority check_98d30541d00d_44.act = .yes :=
  success_iff check_98d30541d00d_44 e
example : tests check_98d30541d00d_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
