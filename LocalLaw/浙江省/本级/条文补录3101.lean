import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第十九条（节选）　海关特殊监管区域或者保税监管场所内的货物可以按照规定进行保税展示交易。
可选办理方式
-/
def check_f257573178d3_19 : Rule := ⟨"海关特殊监管区域或者保税监管场所内的货物", none, some "按照规定", .method, "进行", "保税展示交易"⟩
theorem rule_f257573178d3_19 (e : Evidence) (c : Claim) :
    review check_f257573178d3_19 e c = .supported ↔ supported check_f257573178d3_19 e c :=
  supported_iff check_f257573178d3_19 e c
example : tests check_f257573178d3_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第十三条（节选）　县级以上人民政府可以聘请农村居民、人大代表、政协委员、专家学者、新闻工作者等担任社会监督员，
可选委托、授权及邀请
-/
def check_d8a1775960fc_13 : Rule := ⟨"县级以上人民政府", none, none, .entrust, "聘请", "农村居民、人大代表、政协委员、专家学者、新闻工作者等担任社会监督员"⟩
theorem rule_d8a1775960fc_13 (e : Evidence) (c : Claim) :
    review check_d8a1775960fc_13 e c = .supported ↔ supported check_d8a1775960fc_13 e c :=
  supported_iff check_d8a1775960fc_13 e c
example : tests check_d8a1775960fc_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第十七条（节选）　政府设立的研究开发机构、高等院校和中等职业学校等拥有的专利，单位与发明人、设计人没有签订实施专利协议，且单位在专利授权后超过一年未自行实施、许可他人实施、与他人合作实施、转让或者作价投资的，发明人、设计人可以实施该项专利，
可选办理方式
-/
def check_22d3c53fcb99_17 : Rule := ⟨"政府设立的研究开发机构、高等院校和中等职业学校等拥有的专利，单位与发明人、设计人没有签订实施专利协议，且单位在专利授权后超过一年未自行实施、许可他人实施、与他人合作实施、转让或者作价投资的，发明人、设计人", none, none, .method, "实施", "该项专利"⟩
theorem rule_22d3c53fcb99_17 (e : Evidence) (c : Claim) :
    review check_22d3c53fcb99_17 e c = .supported ↔ supported check_22d3c53fcb99_17 e c :=
  supported_iff check_22d3c53fcb99_17 e c
example : tests check_22d3c53fcb99_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第十三条（节选）　非中医类别医师取得中医、中西医结合、少数民族医学专业学历、学位，或者参加省中医药主管部门举办或者认可的中医药专业知识培训并经考核合格，可以开展与其专业相关的中医诊疗活动。
可选组织及规划
-/
def check_baf7d672ccde_13 : Rule := ⟨"非中医类别医师取得中医、中西医结合、少数民族医学专业学历、学位，或者参加省中医药主管部门举办或者认可的中医药专业知识培训并经考核合格，", none, none, .organization, "开展", "与其专业相关的中医诊疗活动"⟩
theorem rule_baf7d672ccde_13 (e : Evidence) (c : Claim) :
    review check_baf7d672ccde_13 e c = .supported ↔ supported check_baf7d672ccde_13 e c :=
  supported_iff check_baf7d672ccde_13 e c
example : tests check_baf7d672ccde_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第二十四条（节选）　必要时，可以临时举行会议。
可选议事与提交程序
-/
def check_9b4fa6d2f573_24 : Rule := ⟨"必要时，", some "必要时", some "临时", .convene, "举行", "会议"⟩
theorem rule_9b4fa6d2f573_24 (e : Evidence) (c : Claim) :
    review check_9b4fa6d2f573_24 e c = .supported ↔ supported check_9b4fa6d2f573_24 e c :=
  supported_iff check_9b4fa6d2f573_24 e c
example : tests check_9b4fa6d2f573_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第十三条（节选）　乡镇人民政府、街道办事处、村（居）民委员会、有关单位在人口与计划生育工作中可以采用村规民约、合同、协议等方式进行管理。
可选办理方式
-/
def check_d62b7261030a_13 : Rule := ⟨"乡镇人民政府、街道办事处、村（居）民委员会、有关单位在人口与计划生育工作中", none, none, .method, "采用", "村规民约、合同、协议等方式进行管理"⟩
theorem rule_d62b7261030a_13 (e : Evidence) (c : Claim) :
    review check_d62b7261030a_13 e c = .supported ↔ supported check_d62b7261030a_13 e c :=
  supported_iff check_d62b7261030a_13 e c
example : tests check_d62b7261030a_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第十五条（节选）　代表提出的建议、批评和意见，在交办前可以书面提出撤回。
可选申请及提议
-/
def check_79caa0aa885c_15 : Rule := ⟨"代表提出的建议、批评和意见，在交办前", none, some "书面", .request, "提出", "撤回"⟩
theorem rule_79caa0aa885c_15 (e : Evidence) (c : Claim) :
    review check_79caa0aa885c_15 e c = .supported ↔ supported check_79caa0aa885c_15 e c :=
  supported_iff check_79caa0aa885c_15 e c
example : tests check_79caa0aa885c_15 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第二十五条（节选）　对于内容相同或者相近的代表建议、批评和意见，经省人民代表大会常务委员会代表工作机构同意，承办单位可以合并办理，
可选办理方式
-/
def check_79caa0aa885c_25 : Rule := ⟨"对于内容相同或者相近的代表建议、批评和意见，经省人民代表大会常务委员会代表工作机构同意，承办单位", some "经省人民代表大会常务委员会代表工作机构同意", none, .method, "合并", "办理"⟩
theorem rule_79caa0aa885c_25 (e : Evidence) (c : Claim) :
    review check_79caa0aa885c_25 e c = .supported ↔ supported check_79caa0aa885c_25 e c :=
  supported_iff check_79caa0aa885c_25 e c
example : tests check_79caa0aa885c_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第二十四条（节选）　对其他人员的任免，可以采用按表决器的方式进行表决，
可选办理方式
-/
def check_17a953c60732_24 : Rule := ⟨"对其他人员的任免，", none, none, .method, "采用", "按表决器的方式进行表决"⟩
theorem rule_17a953c60732_24 (e : Evidence) (c : Claim) :
    review check_17a953c60732_24 e c = .supported ↔ supported check_17a953c60732_24 e c :=
  supported_iff check_17a953c60732_24 e c
example : tests check_17a953c60732_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第十二条（节选）　常务委员会举行会议时，经主任会议决定，可以组织公民旁听。
可选组织及规划
-/
def check_47248d851c8c_12 : Rule := ⟨"常务委员会举行会议时，经主任会议决定，", some "经主任会议决定", none, .organization, "组织", "公民旁听"⟩
theorem rule_47248d851c8c_12 (e : Evidence) (c : Claim) :
    review check_47248d851c8c_12 e c = .supported ↔ supported check_47248d851c8c_12 e c :=
  supported_iff check_47248d851c8c_12 e c
example : tests check_47248d851c8c_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第二十五条（节选）　常务委员会可以选择若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，
可选办理方式
-/
def check_47248d851c8c_25 : Rule := ⟨"常务委员会", none, none, .method, "选择", "若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题"⟩
theorem rule_47248d851c8c_25 (e : Evidence) (c : Claim) :
    review check_47248d851c8c_25 e c = .supported ↔ supported check_47248d851c8c_25 e c :=
  supported_iff check_47248d851c8c_25 e c
example : tests check_47248d851c8c_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第三十条（节选）　常务委员会审议工作报告后，认为有必要的，可以作出决议或者决定。
可选决策程序
-/
def check_47248d851c8c_30 : Rule := ⟨"常务委员会审议工作报告后，认为有必要的，", none, none, .decision, "作出", "决议或者决定"⟩
theorem rule_47248d851c8c_30 (e : Evidence) (c : Claim) :
    review check_47248d851c8c_30 e c = .supported ↔ supported check_47248d851c8c_30 e c :=
  supported_iff check_47248d851c8c_30 e c
example : tests check_47248d851c8c_30 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第四十条（节选）　常务委员会认为必要时，可以依法组织特定问题调查委员会，
可选组织及规划
-/
def check_47248d851c8c_40 : Rule := ⟨"常务委员会认为必要时，", none, some "依法", .organization, "组织", "特定问题调查委员会"⟩
theorem rule_47248d851c8c_40 (e : Evidence) (c : Claim) :
    review check_47248d851c8c_40 e c = .supported ↔ supported check_47248d851c8c_40 e c :=
  supported_iff check_47248d851c8c_40 e c
example : tests check_47248d851c8c_40 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第十七条（节选）　在县级以下区域，工会与企业方面代表订立区域性、行业性集体合同以及劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同的，可以组织召开区域、行业职工代表大会，
可选议事与提交程序
-/
def check_4bce3ffa604a_17 : Rule := ⟨"在县级以下区域，工会与企业方面代表订立区域性、行业性集体合同以及劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同的，", none, none, .convene, "组织召开", "区域、行业职工代表大会"⟩
theorem rule_4bce3ffa604a_17 (e : Evidence) (c : Claim) :
    review check_4bce3ffa604a_17 e c = .supported ↔ supported check_4bce3ffa604a_17 e c :=
  supported_iff check_4bce3ffa604a_17 e c
example : tests check_4bce3ffa604a_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第十二条（节选）　对符合国土空间规划并经依法登记的集体经营性建设用地，可以依法通过出让、出租等方式交由中小微企业在一定年限内有偿使用。
可选办理方式
-/
def check_11feac31dc92_12 : Rule := ⟨"对符合国土空间规划并经依法登记的集体经营性建设用地，", none, some "依法", .method, "通过", "出让、出租等方式交由中小微企业在一定年限内有偿使用"⟩
theorem rule_11feac31dc92_12 (e : Evidence) (c : Claim) :
    review check_11feac31dc92_12 e c = .supported ↔ supported check_11feac31dc92_12 e c :=
  supported_iff check_11feac31dc92_12 e c
example : tests check_11feac31dc92_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第十四条（节选）　在跨区域项目建设中，本省具有行政许可权的行政机关在其法定职权范围内，可以依法委托上海市或者江苏省的行政机关实施行政许可。
可选委托、授权及邀请
-/
def check_e6b96dfa6709_14 : Rule := ⟨"在跨区域项目建设中，本省具有行政许可权的行政机关在其法定职权范围内，", none, some "依法", .entrust, "委托", "上海市或者江苏省的行政机关实施行政许可"⟩
theorem rule_e6b96dfa6709_14 (e : Evidence) (c : Claim) :
    review check_e6b96dfa6709_14 e c = .supported ↔ supported check_e6b96dfa6709_14 e c :=
  supported_iff check_e6b96dfa6709_14 e c
example : tests check_e6b96dfa6709_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第五十四条（节选）　省、嘉兴市人民代表大会常务委员会和省、嘉兴市人民政府可以根据示范区建设的需要，决定就特定事项在示范区内暂时调整或者暂时停止适用有关地方性法规、政府规章部分规定。
可选决策程序
-/
def check_e6b96dfa6709_54 : Rule := ⟨"省、嘉兴市人民代表大会常务委员会和省、嘉兴市人民政府", none, some "根据示范区建设的需要", .decision, "决定", "就特定事项在示范区内暂时调整或者暂时停止适用有关地方性法规、政府规章部分规定"⟩
theorem rule_e6b96dfa6709_54 (e : Evidence) (c : Claim) :
    review check_e6b96dfa6709_54 e c = .supported ↔ supported check_e6b96dfa6709_54 e c :=
  supported_iff check_e6b96dfa6709_54 e c
example : tests check_e6b96dfa6709_54 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第二十四条（节选）　对已实施区域评估并在负面清单外的企业投资项目，可以按照国家和省有关规定实行承诺制。
可选办理方式
-/
def check_75335300d542_24 : Rule := ⟨"对已实施区域评估并在负面清单外的企业投资项目，", none, some "按照国家和省有关规定", .method, "实行", "承诺制"⟩
theorem rule_75335300d542_24 (e : Evidence) (c : Claim) :
    review check_75335300d542_24 e c = .supported ↔ supported check_75335300d542_24 e c :=
  supported_iff check_75335300d542_24 e c
example : tests check_75335300d542_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第四十五条（节选）　公共数据主管部门、公共管理和服务机构可以组织有关单位、专家或者委托第三方专业机构，
可选组织及规划
-/
def check_45e0a4ea979f_45 : Rule := ⟨"公共数据主管部门、公共管理和服务机构", none, none, .organization, "组织", "有关单位、专家或者委托第三方专业机构"⟩
theorem rule_45e0a4ea979f_45 (e : Evidence) (c : Claim) :
    review check_45e0a4ea979f_45 e c = .supported ↔ supported check_45e0a4ea979f_45 e c :=
  supported_iff check_45e0a4ea979f_45 e c
example : tests check_45e0a4ea979f_45 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第三十一条（节选）　具备条件的公共法律服务中心，可以按照规定提供远程视频会见、探视等服务。
可选办理方式
-/
def check_27f7e175cdb4_31 : Rule := ⟨"具备条件的公共法律服务中心，", none, some "按照规定", .method, "提供", "远程视频会见、探视等服务"⟩
theorem rule_27f7e175cdb4_31 (e : Evidence) (c : Claim) :
    review check_27f7e175cdb4_31 e c = .supported ↔ supported check_27f7e175cdb4_31 e c :=
  supported_iff check_27f7e175cdb4_31 e c
example : tests check_27f7e175cdb4_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第十七条（节选）　出资额或者与本社交易量（额）较大的社员按照章程规定，可以享有附加表决权。
可选办理方式
-/
def check_8f538e7242cf_17 : Rule := ⟨"出资额或者与本社交易量（额）较大的社员按照章程规定，", none, none, .method, "享有", "附加表决权"⟩
theorem rule_8f538e7242cf_17 (e : Evidence) (c : Claim) :
    review check_8f538e7242cf_17 e c = .supported ↔ supported check_8f538e7242cf_17 e c :=
  supported_iff check_8f538e7242cf_17 e c
example : tests check_8f538e7242cf_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第五十条（节选）　定点医药机构涉嫌骗取基本医疗保险基金的，医疗保障经办机构在调查期间可以暂停对该机构的全部或者部分基本医疗保险基金结算服务。
可选决策程序
-/
def check_52971fd3a364_50 : Rule := ⟨"定点医药机构涉嫌骗取基本医疗保险基金的，医疗保障经办机构在调查期间", none, none, .decision, "暂停", "对该机构的全部或者部分基本医疗保险基金结算服务"⟩
theorem rule_52971fd3a364_50 (e : Evidence) (c : Claim) :
    review check_52971fd3a364_50 e c = .supported ↔ supported check_52971fd3a364_50 e c :=
  supported_iff check_52971fd3a364_50 e c
example : tests check_52971fd3a364_50 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第九条（节选）　华侨可以参加其户籍所在村（居）的村（居）民委员会选举。
可选议事与提交程序
-/
def check_eeb3a9097f59_9 : Rule := ⟨"华侨", none, none, .convene, "参加", "其户籍所在村（居）的村（居）民委员会选举"⟩
theorem rule_eeb3a9097f59_9 (e : Evidence) (c : Claim) :
    review check_eeb3a9097f59_9 e c = .supported ↔ supported check_eeb3a9097f59_9 e c :=
  supported_iff check_eeb3a9097f59_9 e c
example : tests check_eeb3a9097f59_9 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第二十一条（节选）　华侨在本省从事专业技术工作的，可以参加专业技术职务任职资格评审和专业技术人员资格考试，
可选议事与提交程序
-/
def check_eeb3a9097f59_21 : Rule := ⟨"华侨在本省从事专业技术工作的，", none, none, .convene, "参加", "专业技术职务任职资格评审和专业技术人员资格考试"⟩
theorem rule_eeb3a9097f59_21 (e : Evidence) (c : Claim) :
    review check_eeb3a9097f59_21 e c = .supported ↔ supported check_eeb3a9097f59_21 e c :=
  supported_iff check_eeb3a9097f59_21 e c
example : tests check_eeb3a9097f59_21 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第二十七条（节选）　具有村集体经济组织成员资格的华侨，可以依法参加本集体经济组织成员大会，
可选议事与提交程序
-/
def check_eeb3a9097f59_27 : Rule := ⟨"具有村集体经济组织成员资格的华侨，", none, some "依法", .convene, "参加", "本集体经济组织成员大会"⟩
theorem rule_eeb3a9097f59_27 (e : Evidence) (c : Claim) :
    review check_eeb3a9097f59_27 e c = .supported ↔ supported check_eeb3a9097f59_27 e c :=
  supported_iff check_eeb3a9097f59_27 e c
example : tests check_eeb3a9097f59_27 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第二十九条（节选）　华侨在农村的房屋坍塌或者因属于危险房屋被拆除，原宅基地未安排其他使用的，可以按照有关规定申请使用原宅基地；
可选申请及提议
-/
def check_eeb3a9097f59_29 : Rule := ⟨"华侨在农村的房屋坍塌或者因属于危险房屋被拆除，原宅基地未安排其他使用的，", none, some "按照有关规定", .request, "申请", "使用原宅基地"⟩
theorem rule_eeb3a9097f59_29 (e : Evidence) (c : Claim) :
    review check_eeb3a9097f59_29 e c = .supported ↔ supported check_eeb3a9097f59_29 e c :=
  supported_iff check_eeb3a9097f59_29 e c
example : tests check_eeb3a9097f59_29 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第三十一条（节选）　华侨可以按照国家和省有关规定获得法律援助服务。
可选办理方式
-/
def check_eeb3a9097f59_31 : Rule := ⟨"华侨", none, some "按照国家和省有关规定", .method, "获得", "法律援助服务"⟩
theorem rule_eeb3a9097f59_31 (e : Evidence) (c : Claim) :
    review check_eeb3a9097f59_31 e c = .supported ↔ supported check_eeb3a9097f59_31 e c :=
  supported_iff check_eeb3a9097f59_31 e c
example : tests check_eeb3a9097f59_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第二十三条（节选）　在特殊情况下，为了公共利益的需要，对台湾同胞投资者的投资可以依照法律程序实行征收，
可选办理方式
-/
def check_68e78f9bb642_23 : Rule := ⟨"在特殊情况下，为了公共利益的需要，对台湾同胞投资者的投资", none, some "依照法律程序", .method, "实行", "征收"⟩
theorem rule_68e78f9bb642_23 (e : Evidence) (c : Claim) :
    review check_68e78f9bb642_23 e c = .supported ↔ supported check_68e78f9bb642_23 e c :=
  supported_iff check_68e78f9bb642_23 e c
example : tests check_68e78f9bb642_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第二十七条（节选）　台湾同胞投资者和随行家属，以及在本省合法就业的台湾同胞和随行家属，可以按照国家和省有关规定享受法律援助服务。
可选办理方式
-/
def check_68e78f9bb642_27 : Rule := ⟨"台湾同胞投资者和随行家属，以及在本省合法就业的台湾同胞和随行家属，", none, some "按照国家和省有关规定", .method, "享受", "法律援助服务"⟩
theorem rule_68e78f9bb642_27 (e : Evidence) (c : Claim) :
    review check_68e78f9bb642_27 e c = .supported ↔ supported check_68e78f9bb642_27 e c :=
  supported_iff check_68e78f9bb642_27 e c
example : tests check_68e78f9bb642_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第十二条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织本级人民代表大会常务委员会组成人员和本级人民代表大会代表，
可选组织及规划
-/
def check_7dd7269b174e_12 : Rule := ⟨"常务委员会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "本级人民代表大会常务委员会组成人员和本级人民代表大会代表"⟩
theorem rule_7dd7269b174e_12 (e : Evidence) (c : Claim) :
    review check_7dd7269b174e_12 e c = .supported ↔ supported check_7dd7269b174e_12 e c :=
  supported_iff check_7dd7269b174e_12 e c
example : tests check_7dd7269b174e_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第十八条（节选）　常务委员会开展财政经济工作监督，可以组织开展专题调查研究，
可选组织及规划
-/
def check_7dd7269b174e_18 : Rule := ⟨"常务委员会开展财政经济工作监督，", none, none, .organization, "组织开展", "专题调查研究"⟩
theorem rule_7dd7269b174e_18 (e : Evidence) (c : Claim) :
    review check_7dd7269b174e_18 e c = .supported ↔ supported check_7dd7269b174e_18 e c :=
  supported_iff check_7dd7269b174e_18 e c
example : tests check_7dd7269b174e_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第二十条（节选）　常务委员会听取和审议年度计划、预算的执行情况报告前，主任会议可以组织本级人民代表大会常务委员会组成人员和本级人民代表大会代表，
可选组织及规划
-/
def check_7dd7269b174e_20 : Rule := ⟨"常务委员会听取和审议年度计划、预算的执行情况报告前，主任会议", none, none, .organization, "组织", "本级人民代表大会常务委员会组成人员和本级人民代表大会代表"⟩
theorem rule_7dd7269b174e_20 (e : Evidence) (c : Claim) :
    review check_7dd7269b174e_20 e c = .supported ↔ supported check_7dd7269b174e_20 e c :=
  supported_iff check_7dd7269b174e_20 e c
example : tests check_7dd7269b174e_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第四十条（节选）　常务委员会围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，可以召开全体会议、联组会议或者分组会议，
可选议事与提交程序
-/
def check_7dd7269b174e_40 : Rule := ⟨"常务委员会围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，", none, none, .convene, "召开", "全体会议、联组会议或者分组会议"⟩
theorem rule_7dd7269b174e_40 (e : Evidence) (c : Claim) :
    review check_7dd7269b174e_40 e c = .supported ↔ supported check_7dd7269b174e_40 e c :=
  supported_iff check_7dd7269b174e_40 e c
example : tests check_7dd7269b174e_40 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第五十五条（节选）　常务委员会举行会议时，可以邀请公民旁听，
可选委托、授权及邀请
-/
def check_7dd7269b174e_55 : Rule := ⟨"常务委员会举行会议时，", none, none, .entrust, "邀请", "公民旁听"⟩
theorem rule_7dd7269b174e_55 (e : Evidence) (c : Claim) :
    review check_7dd7269b174e_55 e c = .supported ↔ supported check_7dd7269b174e_55 e c :=
  supported_iff check_7dd7269b174e_55 e c
example : tests check_7dd7269b174e_55 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第七条（节选）　有关行业主管部门或者行业组织可以制定合同示范文本，
可选组织及规划
-/
def check_268cbc456468_7 : Rule := ⟨"有关行业主管部门或者行业组织", none, none, .organization, "制定", "合同示范文本"⟩
theorem rule_268cbc456468_7 (e : Evidence) (c : Claim) :
    review check_268cbc456468_7 e c = .supported ↔ supported check_268cbc456468_7 e c :=
  supported_iff check_268cbc456468_7 e c
example : tests check_268cbc456468_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第二十五条（节选）　省有关部门和设区的市、县（市、区）国防教育委员会办公室根据需要，可以组织编写辅助性、补充性国防知识读本，
可选组织及规划
-/
def check_f85d4123949c_25 : Rule := ⟨"省有关部门和设区的市、县（市、区）国防教育委员会办公室根据需要，", none, none, .organization, "组织", "编写辅助性、补充性国防知识读本"⟩
theorem rule_f85d4123949c_25 (e : Evidence) (c : Claim) :
    review check_f85d4123949c_25 e c = .supported ↔ supported check_f85d4123949c_25 e c :=
  supported_iff check_f85d4123949c_25 e c
example : tests check_f85d4123949c_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第六条（节选）　省人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省的地方性法规的部分规定。
可选决策程序
-/
def check_c36d7bfedabb_6 : Rule := ⟨"省人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省的地方性法规的部分规定"⟩
theorem rule_c36d7bfedabb_6 (e : Evidence) (c : Claim) :
    review check_c36d7bfedabb_6 e c = .supported ↔ supported check_c36d7bfedabb_6 e c :=
  supported_iff check_c36d7bfedabb_6 e c
example : tests check_c36d7bfedabb_6 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第二十三条（节选）　列入省人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_c36d7bfedabb_23 : Rule := ⟨"列入省人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_c36d7bfedabb_23 (e : Evidence) (c : Claim) :
    review check_c36d7bfedabb_23 e c = .supported ↔ supported check_c36d7bfedabb_23 e c :=
  supported_iff check_c36d7bfedabb_23 e c
example : tests check_c36d7bfedabb_23 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第二十五条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_c36d7bfedabb_25 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_c36d7bfedabb_25 (e : Evidence) (c : Claim) :
    review check_c36d7bfedabb_25 e c = .supported ↔ supported check_c36d7bfedabb_25 e c :=
  supported_iff check_c36d7bfedabb_25 e c
example : tests check_c36d7bfedabb_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第三十七条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_c36d7bfedabb_37 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行审议"⟩
theorem rule_c36d7bfedabb_37 (e : Evidence) (c : Claim) :
    review check_c36d7bfedabb_37 e c = .supported ↔ supported check_c36d7bfedabb_37 e c :=
  supported_iff check_c36d7bfedabb_37 e c
example : tests check_c36d7bfedabb_37 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第四十七条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_c36d7bfedabb_47 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_c36d7bfedabb_47 (e : Evidence) (c : Claim) :
    review check_c36d7bfedabb_47 e c = .supported ↔ supported check_c36d7bfedabb_47 e c :=
  supported_iff check_c36d7bfedabb_47 e c
example : tests check_c36d7bfedabb_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第四十八条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_c36d7bfedabb_48 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_c36d7bfedabb_48 (e : Evidence) (c : Claim) :
    review check_c36d7bfedabb_48 e c = .supported ↔ supported check_c36d7bfedabb_48 e c :=
  supported_iff check_c36d7bfedabb_48 e c
example : tests check_c36d7bfedabb_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第二条（节选）　城市、县人民政府可以确定其他镇的景观风貌规划设计和管理，
可选决策程序
-/
def check_13650b78b3d6_2 : Rule := ⟨"城市、县人民政府", none, none, .decision, "确定", "其他镇的景观风貌规划设计和管理"⟩
theorem rule_13650b78b3d6_2 (e : Evidence) (c : Claim) :
    review check_13650b78b3d6_2 e c = .supported ↔ supported check_13650b78b3d6_2 e c :=
  supported_iff check_13650b78b3d6_2 e c
example : tests check_13650b78b3d6_2 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第八条（节选）　其他区域可以根据需要编制详细城市设计。
可选组织及规划
-/
def check_13650b78b3d6_8 : Rule := ⟨"其他区域", none, some "根据需要", .organization, "编制", "详细城市设计"⟩
theorem rule_13650b78b3d6_8 (e : Evidence) (c : Claim) :
    review check_13650b78b3d6_8 e c = .supported ↔ supported check_13650b78b3d6_8 e c :=
  supported_iff check_13650b78b3d6_8 e c
example : tests check_13650b78b3d6_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第十七条（节选）　业主不同意签订拆除重建协议的，项目实施主体可以采取协议收购、异地产权置换等方式协商处理；
可选办理方式
-/
def check_a369c3f6ba6e_17 : Rule := ⟨"业主不同意签订拆除重建协议的，项目实施主体", none, none, .method, "采取", "协议收购、异地产权置换等方式协商处理"⟩
theorem rule_a369c3f6ba6e_17 (e : Evidence) (c : Claim) :
    review check_a369c3f6ba6e_17 e c = .supported ↔ supported check_a369c3f6ba6e_17 e c :=
  supported_iff check_a369c3f6ba6e_17 e c
example : tests check_a369c3f6ba6e_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第三十八条（节选）　乡镇人民政府、街道办事处，受经办机构委托，可以按照本条例的规定办理有关失业保险事务。
可选组织及规划
-/
def check_42b2993ab379_38 : Rule := ⟨"乡镇人民政府、街道办事处，受经办机构委托，", none, some "按照本条例的规定", .organization, "办理", "有关失业保险事务"⟩
theorem rule_42b2993ab379_38 (e : Evidence) (c : Claim) :
    review check_42b2993ab379_38 e c = .supported ↔ supported check_42b2993ab379_38 e c :=
  supported_iff check_42b2993ab379_38 e c
example : tests check_42b2993ab379_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第四十八条（节选）　教育行政部门可以组织有关单位、专家或者委托第三方专业机构，
可选组织及规划
-/
def check_0c1cdcfae74b_48 : Rule := ⟨"教育行政部门", none, none, .organization, "组织", "有关单位、专家或者委托第三方专业机构"⟩
theorem rule_0c1cdcfae74b_48 (e : Evidence) (c : Claim) :
    review check_0c1cdcfae74b_48 e c = .supported ↔ supported check_0c1cdcfae74b_48 e c :=
  supported_iff check_0c1cdcfae74b_48 e c
example : tests check_0c1cdcfae74b_48 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第五十三条（节选）　必要时可以提请上级人民政府提级调查。
可选议事与提交程序
-/
def check_b5167ffa0dff_53 : Rule := ⟨"必要时", some "必要时", none, .convene, "提请", "上级人民政府提级调查"⟩
theorem rule_b5167ffa0dff_53 (e : Evidence) (c : Claim) :
    review check_b5167ffa0dff_53 e c = .supported ↔ supported check_b5167ffa0dff_53 e c :=
  supported_iff check_b5167ffa0dff_53 e c
example : tests check_b5167ffa0dff_53 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第二十二条（节选）　代表参加集中视察，可以提出约见本级或者下级有关国家机关负责人。
可选申请及提议
-/
def check_476f77a6b93b_22 : Rule := ⟨"代表参加集中视察，", none, none, .request, "提出", "约见本级或者下级有关国家机关负责人"⟩
theorem rule_476f77a6b93b_22 (e : Evidence) (c : Claim) :
    review check_476f77a6b93b_22 e c = .supported ↔ supported check_476f77a6b93b_22 e c :=
  supported_iff check_476f77a6b93b_22 e c
example : tests check_476f77a6b93b_22 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第四十三条（节选）　代表对答复不满意的，可以提出意见，
可选申请及提议
-/
def check_476f77a6b93b_43 : Rule := ⟨"代表对答复不满意的，", none, none, .request, "提出", "意见"⟩
theorem rule_476f77a6b93b_43 (e : Evidence) (c : Claim) :
    review check_476f77a6b93b_43 e c = .supported ↔ supported check_476f77a6b93b_43 e c :=
  supported_iff check_476f77a6b93b_43 e c
example : tests check_476f77a6b93b_43 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第十二条（节选）　慈善组织自登记之日起可以开展定向募捐。
可选组织及规划
-/
def check_1d33ab4920b9_12 : Rule := ⟨"慈善组织自登记之日起", none, none, .organization, "开展", "定向募捐"⟩
theorem rule_1d33ab4920b9_12 (e : Evidence) (c : Claim) :
    review check_1d33ab4920b9_12 e c = .supported ↔ supported check_1d33ab4920b9_12 e c :=
  supported_iff check_1d33ab4920b9_12 e c
example : tests check_1d33ab4920b9_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第十四条（节选）　村民会议可以授权村民代表会议审议村民委员会的年度工作报告，
可选委托、授权及邀请
-/
def check_d911870738d1_14 : Rule := ⟨"村民会议", none, none, .entrust, "授权", "村民代表会议审议村民委员会的年度工作报告"⟩
theorem rule_d911870738d1_14 (e : Evidence) (c : Claim) :
    review check_d911870738d1_14 e c = .supported ↔ supported check_d911870738d1_14 e c :=
  supported_iff check_d911870738d1_14 e c
example : tests check_d911870738d1_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第三十二条（节选）　村务监督委员会成员可以列席村民委员会会议。
可选议事与提交程序
-/
def check_d911870738d1_32 : Rule := ⟨"村务监督委员会成员", none, none, .convene, "列席", "村民委员会会议"⟩
theorem rule_d911870738d1_32 (e : Evidence) (c : Claim) :
    review check_d911870738d1_32 e c = .supported ↔ supported check_d911870738d1_32 e c :=
  supported_iff check_d911870738d1_32 e c
example : tests check_d911870738d1_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第四条（节选）　消费者权益保护委员会由有关部门和行业协会、新闻单位、社会团体与消费者代表等组成，可以根据工作需要设立专业委员会。
可选组织及规划
-/
def check_6e24f15f4f76_4 : Rule := ⟨"消费者权益保护委员会由有关部门和行业协会、新闻单位、社会团体与消费者代表等组成，", none, some "根据工作需要", .organization, "设立", "专业委员会"⟩
theorem rule_6e24f15f4f76_4 (e : Evidence) (c : Claim) :
    review check_6e24f15f4f76_4 e c = .supported ↔ supported check_6e24f15f4f76_4 e c :=
  supported_iff check_6e24f15f4f76_4 e c
example : tests check_6e24f15f4f76_4 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第十九条（节选）　以技术开发、技术转让、技术许可、技术咨询、技术服务为内容的技术承包合同、技术产权交易合同，可以根据合同内容确定合同的类型，
可选决策程序
-/
def check_ab5d506e1e08_19 : Rule := ⟨"以技术开发、技术转让、技术许可、技术咨询、技术服务为内容的技术承包合同、技术产权交易合同，", none, some "根据合同内容", .decision, "确定", "合同的类型"⟩
theorem rule_ab5d506e1e08_19 (e : Evidence) (c : Claim) :
    review check_ab5d506e1e08_19 e c = .supported ↔ supported check_ab5d506e1e08_19 e c :=
  supported_iff check_ab5d506e1e08_19 e c
example : tests check_ab5d506e1e08_19 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第五十二条（节选）　省文物行政部门审核文物商店销售文物、拍卖企业拍卖文物时，对其中的珍贵文物，可以指定国有文物收藏单位优先购买，
可选委托、授权及邀请
-/
def check_50e39c7537f2_52 : Rule := ⟨"省文物行政部门审核文物商店销售文物、拍卖企业拍卖文物时，对其中的珍贵文物，", none, none, .entrust, "指定", "国有文物收藏单位优先购买"⟩
theorem rule_50e39c7537f2_52 (e : Evidence) (c : Claim) :
    review check_50e39c7537f2_52 e c = .supported ↔ supported check_50e39c7537f2_52 e c :=
  supported_iff check_50e39c7537f2_52 e c
example : tests check_50e39c7537f2_52 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第九条（节选）　对经过清洁生产和污染治理等措施削减依法核定的重点水污染物排放指标的排污单位，绍兴市及流域有关县级人民政府可以给予适当补助。
可选办理方式
-/
def check_cd402b52b1fa_9 : Rule := ⟨"对经过清洁生产和污染治理等措施削减依法核定的重点水污染物排放指标的排污单位，绍兴市及流域有关县级人民政府", none, none, .method, "给予", "适当补助"⟩
theorem rule_cd402b52b1fa_9 (e : Evidence) (c : Claim) :
    review check_cd402b52b1fa_9 e c = .supported ↔ supported check_cd402b52b1fa_9 e c :=
  supported_iff check_cd402b52b1fa_9 e c
example : tests check_cd402b52b1fa_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第五条（节选）　在村民委员会换届选举时，县、乡两级可以建立村民委员会选举观察（员）制度。
可选组织及规划
-/
def check_0a37f9b61e1a_5 : Rule := ⟨"在村民委员会换届选举时，县、乡两级", none, none, .organization, "建立", "村民委员会选举观察（员）制度"⟩
theorem rule_0a37f9b61e1a_5 (e : Evidence) (c : Claim) :
    review check_0a37f9b61e1a_5 e c = .supported ↔ supported check_0a37f9b61e1a_5 e c :=
  supported_iff check_0a37f9b61e1a_5 e c
example : tests check_0a37f9b61e1a_5 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第六条（节选）　村民委员会选举所需经费由本村承担，县、乡两级人民政府可以给予适当补助。
可选办理方式
-/
def check_0a37f9b61e1a_6 : Rule := ⟨"村民委员会选举所需经费由本村承担，县、乡两级人民政府", none, none, .method, "给予", "适当补助"⟩
theorem rule_0a37f9b61e1a_6 (e : Evidence) (c : Claim) :
    review check_0a37f9b61e1a_6 e c = .supported ↔ supported check_0a37f9b61e1a_6 e c :=
  supported_iff check_0a37f9b61e1a_6 e c
example : tests check_0a37f9b61e1a_6 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第十五条（节选）　遇高温、干旱、大风等高火险天气以及春节、清明、冬至等火灾高发时段，县级以上人民政府可以发布森林禁火令，
可选办理方式
-/
def check_d5c92af4539d_15 : Rule := ⟨"遇高温、干旱、大风等高火险天气以及春节、清明、冬至等火灾高发时段，县级以上人民政府", none, none, .method, "发布", "森林禁火令"⟩
theorem rule_d5c92af4539d_15 (e : Evidence) (c : Claim) :
    review check_d5c92af4539d_15 e c = .supported ↔ supported check_d5c92af4539d_15 e c :=
  supported_iff check_d5c92af4539d_15 e c
example : tests check_d5c92af4539d_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第十九条（节选）　国有水利工程可以通过招标、承包等方式委托专业化养护企业，
可选办理方式
-/
def check_5235ea733c1f_19 : Rule := ⟨"国有水利工程", none, none, .method, "通过", "招标、承包等方式委托专业化养护企业"⟩
theorem rule_5235ea733c1f_19 (e : Evidence) (c : Claim) :
    review check_5235ea733c1f_19 e c = .supported ↔ supported check_5235ea733c1f_19 e c :=
  supported_iff check_5235ea733c1f_19 e c
example : tests check_5235ea733c1f_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文节选
第十一条（节选）　各类开发区、园区、特色小镇以及县级以上人民政府确定的其他区域可以开展区域水资源论证，
可选组织及规划
-/
def check_9a4be0f5e2d3_11 : Rule := ⟨"各类开发区、园区、特色小镇以及县级以上人民政府确定的其他区域", none, none, .organization, "开展", "区域水资源论证"⟩
theorem rule_9a4be0f5e2d3_11 (e : Evidence) (c : Claim) :
    review check_9a4be0f5e2d3_11 e c = .supported ↔ supported check_9a4be0f5e2d3_11 e c :=
  supported_iff check_9a4be0f5e2d3_11 e c
example : tests check_9a4be0f5e2d3_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第十九条（节选）　业主委员会未产生的，街道办事处、乡镇人民政府可以按照规定组建物业管理委员会，
可选组织及规划
-/
def check_5c9164b4ade8_19 : Rule := ⟨"业主委员会未产生的，街道办事处、乡镇人民政府", none, some "按照规定", .organization, "组建", "物业管理委员会"⟩
theorem rule_5c9164b4ade8_19 (e : Evidence) (c : Claim) :
    review check_5c9164b4ade8_19 e c = .supported ↔ supported check_5c9164b4ade8_19 e c :=
  supported_iff check_5c9164b4ade8_19 e c
example : tests check_5c9164b4ade8_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第五十五条（节选）　生态环境主管部门和其他负有生态环境保护监督管理职责的部门，可以委托符合法定条件的生态环境监测机构开展环境监测。
可选委托、授权及邀请
-/
def check_2f965052cd82_55 : Rule := ⟨"生态环境主管部门和其他负有生态环境保护监督管理职责的部门，", none, none, .entrust, "委托", "符合法定条件的生态环境监测机构开展环境监测"⟩
theorem rule_2f965052cd82_55 (e : Evidence) (c : Claim) :
    review check_2f965052cd82_55 e c = .supported ↔ supported check_2f965052cd82_55 e c :=
  supported_iff check_2f965052cd82_55 e c
example : tests check_2f965052cd82_55 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第四十二条（节选）　社会资本设立的非营利性养老机构与政府投资设立的养老机构执行相同的土地使用政策，可以依法使用国有划拨土地或者农民集体所有的建设用地。
可选办理方式
-/
def check_cc537830a43c_42 : Rule := ⟨"社会资本设立的非营利性养老机构与政府投资设立的养老机构执行相同的土地使用政策，", none, some "依法", .method, "使用", "国有划拨土地或者农民集体所有的建设用地"⟩
theorem rule_cc537830a43c_42 (e : Evidence) (c : Claim) :
    review check_cc537830a43c_42 e c = .supported ↔ supported check_cc537830a43c_42 e c :=
  supported_iff check_cc537830a43c_42 e c
example : tests check_cc537830a43c_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第四十三条（节选）　养老机构可以利用有偿取得的土地使用权、产权明晰的房产等固定资产办理抵押贷款，
可选办理方式
-/
def check_cc537830a43c_43 : Rule := ⟨"养老机构", none, none, .method, "利用", "有偿取得的土地使用权、产权明晰的房产等固定资产办理抵押贷款"⟩
theorem rule_cc537830a43c_43 (e : Evidence) (c : Claim) :
    review check_cc537830a43c_43 e c = .supported ↔ supported check_cc537830a43c_43 e c :=
  supported_iff check_cc537830a43c_43 e c
example : tests check_cc537830a43c_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第十三条（节选）　未纳入最低生活保障范围，家庭成员人均月收入在最低生活保障标准一点五倍以下，且家庭财产状况符合县级以上人民政府规定的家庭（以下称为最低生活保障边缘家庭），可以按照本条例的规定申请有关专项社会救助。
可选申请及提议
-/
def check_f99aa438d81a_13 : Rule := ⟨"未纳入最低生活保障范围，家庭成员人均月收入在最低生活保障标准一点五倍以下，且家庭财产状况符合县级以上人民政府规定的家庭（以下称为最低生活保障边缘家庭），", none, some "按照本条例的规定", .request, "申请", "有关专项社会救助"⟩
theorem rule_f99aa438d81a_13 (e : Evidence) (c : Claim) :
    review check_f99aa438d81a_13 e c = .supported ↔ supported check_f99aa438d81a_13 e c :=
  supported_iff check_f99aa438d81a_13 e c
example : tests check_f99aa438d81a_13 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第六十九条（节选）　科学技术人员承担科技计划项目，原始记录等材料能够证明其已履行勤勉尽责义务仍不能完成项目的，经项目主管部门论证同意，可以给予项目结题且不影响其再次申请。
可选办理方式
-/
def check_84498656d85e_69 : Rule := ⟨"科学技术人员承担科技计划项目，原始记录等材料能够证明其已履行勤勉尽责义务仍不能完成项目的，经项目主管部门论证同意，", some "经项目主管部门论证同意", none, .method, "给予", "项目结题且不影响其再次申请"⟩
theorem rule_84498656d85e_69 (e : Evidence) (c : Claim) :
    review check_84498656d85e_69 e c = .supported ↔ supported check_84498656d85e_69 e c :=
  supported_iff check_84498656d85e_69 e c
example : tests check_84498656d85e_69 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第三十九条（节选）　当粮食出现或者可能出现严重紧缺时，经省人民政府批准，县级以上人民政府可以决定将生产其他经济作物的耕地用于恢复粮食生产，
可选决策程序
-/
def check_eb63b04da706_39 : Rule := ⟨"当粮食出现或者可能出现严重紧缺时，经省人民政府批准，县级以上人民政府", some "经省人民政府批准", none, .decision, "决定", "将生产其他经济作物的耕地用于恢复粮食生产"⟩
theorem rule_eb63b04da706_39 (e : Evidence) (c : Claim) :
    review check_eb63b04da706_39 e c = .supported ↔ supported check_eb63b04da706_39 e c :=
  supported_iff check_eb63b04da706_39 e c
example : tests check_eb63b04da706_39 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第四十九条（节选）　对侵害红色资源、保护不力、利用不当等损害国家利益、社会公共利益的行为，检察机关可以依照法律规定提出检察建议或者提起公益诉讼。
可选申请及提议
-/
def check_a0a93f3d2fce_49 : Rule := ⟨"对侵害红色资源、保护不力、利用不当等损害国家利益、社会公共利益的行为，检察机关", none, some "依照法律规定", .request, "提出", "检察建议或者提起公益诉讼"⟩
theorem rule_a0a93f3d2fce_49 (e : Evidence) (c : Claim) :
    review check_a0a93f3d2fce_49 e c = .supported ↔ supported check_a0a93f3d2fce_49 e c :=
  supported_iff check_a0a93f3d2fce_49 e c
example : tests check_a0a93f3d2fce_49 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第四十六条（节选）　从事艾滋病防治、科研、教学、管理等容易发生艾滋病职业暴露相关工作的人员，有条件的地方和单位可以按照有关规定给予适当的津贴。
可选办理方式
-/
def check_c27d52a2c860_46 : Rule := ⟨"从事艾滋病防治、科研、教学、管理等容易发生艾滋病职业暴露相关工作的人员，有条件的地方和单位", none, some "按照有关规定", .method, "给予", "适当的津贴"⟩
theorem rule_c27d52a2c860_46 (e : Evidence) (c : Claim) :
    review check_c27d52a2c860_46 e c = .supported ↔ supported check_c27d52a2c860_46 e c :=
  supported_iff check_c27d52a2c860_46 e c
example : tests check_c27d52a2c860_46 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文节选
第十八条（节选）　人大街道工委可以组织街道居民议事组织成员对街道民生实事项目的实施情况进行监督。
可选组织及规划
-/
def check_ce53aa3e66e1_18 : Rule := ⟨"人大街道工委", none, none, .organization, "组织", "街道居民议事组织成员对街道民生实事项目的实施情况进行监督"⟩
theorem rule_ce53aa3e66e1_18 (e : Evidence) (c : Claim) :
    review check_ce53aa3e66e1_18 e c = .supported ↔ supported check_ce53aa3e66e1_18 e c :=
  supported_iff check_ce53aa3e66e1_18 e c
example : tests check_ce53aa3e66e1_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第三十四条（节选）　在紧急防汛期，有关部门和单位根据受灾害影响的程度和应急预案，可以依法采取停止户外集体活动、停课、停工、停业、停运等必要措施，
可选办理方式
-/
def check_95084866da84_34 : Rule := ⟨"在紧急防汛期，有关部门和单位根据受灾害影响的程度和应急预案，", none, some "依法", .method, "采取", "停止户外集体活动、停课、停工、停业、停运等必要措施"⟩
theorem rule_95084866da84_34 (e : Evidence) (c : Claim) :
    review check_95084866da84_34 e c = .supported ↔ supported check_95084866da84_34 e c :=
  supported_iff check_95084866da84_34 e c
example : tests check_95084866da84_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第二十九条（节选）　行业性、区域性集体合同草案可以组织召开行业、区域职工代表大会，
可选议事与提交程序
-/
def check_b368bf21137f_29 : Rule := ⟨"行业性、区域性集体合同草案", none, none, .convene, "组织召开", "行业、区域职工代表大会"⟩
theorem rule_b368bf21137f_29 (e : Evidence) (c : Claim) :
    review check_b368bf21137f_29 e c = .supported ↔ supported check_b368bf21137f_29 e c :=
  supported_iff check_b368bf21137f_29 e c
example : tests check_b368bf21137f_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第四十条（节选）　协商不成的，可以依法申请调解、提请仲裁或者提起诉讼，
可选申请及提议
-/
def check_b368bf21137f_40 : Rule := ⟨"协商不成的，", none, some "依法", .request, "申请", "调解、提请仲裁或者提起诉讼"⟩
theorem rule_b368bf21137f_40 (e : Evidence) (c : Claim) :
    review check_b368bf21137f_40 e c = .supported ↔ supported check_b368bf21137f_40 e c :=
  supported_iff check_b368bf21137f_40 e c
example : tests check_b368bf21137f_40 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第二十二条（节选）　对有突出贡献的代表性传承人，可以给予适当的津贴。
可选办理方式
-/
def check_27d97e437ab1_22 : Rule := ⟨"对有突出贡献的代表性传承人，", none, none, .method, "给予", "适当的津贴"⟩
theorem rule_27d97e437ab1_22 (e : Evidence) (c : Claim) :
    review check_27d97e437ab1_22 e c = .supported ↔ supported check_27d97e437ab1_22 e c :=
  supported_iff check_27d97e437ab1_22 e c
example : tests check_27d97e437ab1_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第十八条（节选）　乡（镇）人民代表大会可以设立由本级人民代表大会代表组成的财政预算审查委员会，
可选组织及规划
-/
def check_010f64d20836_18 : Rule := ⟨"乡（镇）人民代表大会", none, none, .organization, "设立", "由本级人民代表大会代表组成的财政预算审查委员会"⟩
theorem rule_010f64d20836_18 (e : Evidence) (c : Claim) :
    review check_010f64d20836_18 e c = .supported ↔ supported check_010f64d20836_18 e c :=
  supported_iff check_010f64d20836_18 e c
example : tests check_010f64d20836_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第二十五条（节选）　县级以上人民代表大会常务委员会可以要求本级人民政府对特定事项进行审计或者专项审计调查，
可选申请及提议
-/
def check_010f64d20836_25 : Rule := ⟨"县级以上人民代表大会常务委员会", none, none, .request, "要求", "本级人民政府对特定事项进行审计或者专项审计调查"⟩
theorem rule_010f64d20836_25 (e : Evidence) (c : Claim) :
    review check_010f64d20836_25 e c = .supported ↔ supported check_010f64d20836_25 e c :=
  supported_iff check_010f64d20836_25 e c
example : tests check_010f64d20836_25 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第十条（节选）　拥有高新技术成果的单位和个人，可以采取创办高新技术企业等方式转化高新技术成果。
可选办理方式
-/
def check_1eb9bd6134b5_10 : Rule := ⟨"拥有高新技术成果的单位和个人，", none, none, .method, "采取", "创办高新技术企业等方式转化高新技术成果"⟩
theorem rule_1eb9bd6134b5_10 (e : Evidence) (c : Claim) :
    review check_1eb9bd6134b5_10 e c = .supported ↔ supported check_1eb9bd6134b5_10 e c :=
  supported_iff check_1eb9bd6134b5_10 e c
example : tests check_1eb9bd6134b5_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第二十五条（节选）　由政府出资或者立项研究开发的重大创新技术、产品和工艺等，政府可以实行择优订购。
可选办理方式
-/
def check_1eb9bd6134b5_25 : Rule := ⟨"由政府出资或者立项研究开发的重大创新技术、产品和工艺等，政府", none, none, .method, "实行", "择优订购"⟩
theorem rule_1eb9bd6134b5_25 (e : Evidence) (c : Claim) :
    review check_1eb9bd6134b5_25 e c = .supported ↔ supported check_1eb9bd6134b5_25 e c :=
  supported_iff check_1eb9bd6134b5_25 e c
example : tests check_1eb9bd6134b5_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第四十九条（节选）　温州市人民政府可以根据本条例规定制定实施细则，
可选组织及规划
-/
def check_4dca232a2ed6_49 : Rule := ⟨"温州市人民政府", none, some "根据本条例规定", .organization, "制定", "实施细则"⟩
theorem rule_4dca232a2ed6_49 (e : Evidence) (c : Claim) :
    review check_4dca232a2ed6_49 e c = .supported ↔ supported check_4dca232a2ed6_49 e c :=
  supported_iff check_4dca232a2ed6_49 e c
example : tests check_4dca232a2ed6_49 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
