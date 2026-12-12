import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第十五条（节选）　市人大常委会可以决定就重大事项组织关于特定问题的调查委员会，
可选决策程序
-/
def check_a7862a613140_15 : Rule := ⟨"市人大常委会", none, none, .decision, "决定", "就重大事项组织关于特定问题的调查委员会"⟩
theorem rule_a7862a613140_15 (e : Evidence) (c : Claim) :
    review check_a7862a613140_15 e c = .supported ↔ supported check_a7862a613140_15 e c :=
  supported_iff check_a7862a613140_15 e c
example : tests check_a7862a613140_15 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第十八条（节选）　职工代表大会根据需要可以设立若干职工代表团（组）和若干专门委员会（小组），
可选组织及规划
-/
def check_441b8cf717e2_18 : Rule := ⟨"职工代表大会根据需要", none, none, .organization, "设立", "若干职工代表团（组）和若干专门委员会（小组）"⟩
theorem rule_441b8cf717e2_18 (e : Evidence) (c : Claim) :
    review check_441b8cf717e2_18 e c = .supported ↔ supported check_441b8cf717e2_18 e c :=
  supported_iff check_441b8cf717e2_18 e c
example : tests check_441b8cf717e2_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第三十四条（节选）　乡镇、街道、村、社区、开发区、科技园区、工业园区等同一区域，或者同一行业以及在性质相近的几个行业内规模较小、职工人数较少而又比较集中的企业，可以联合建立区域或者行业职工代表大会。
可选组织及规划
-/
def check_441b8cf717e2_34 : Rule := ⟨"乡镇、街道、村、社区、开发区、科技园区、工业园区等同一区域，或者同一行业以及在性质相近的几个行业内规模较小、职工人数较少而又比较集中的企业，", none, some "联合", .organization, "建立", "区域或者行业职工代表大会"⟩
theorem rule_441b8cf717e2_34 (e : Evidence) (c : Claim) :
    review check_441b8cf717e2_34 e c = .supported ↔ supported check_441b8cf717e2_34 e c :=
  supported_iff check_441b8cf717e2_34 e c
example : tests check_441b8cf717e2_34 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第六十一条（节选）　建立营商环境社会监督员制度，市、区县人民政府可以邀请人大代表、政协委员、民主党派成员、专家学者、企业家代表、媒体记者、行业协会商会负责人和群众代表担任监督员，
可选委托、授权及邀请
-/
def check_3f81740941e3_61 : Rule := ⟨"建立营商环境社会监督员制度，市、区县人民政府", none, none, .entrust, "邀请", "人大代表、政协委员、民主党派成员、专家学者、企业家代表、媒体记者、行业协会商会负责人和群众代表担任监督员"⟩
theorem rule_3f81740941e3_61 (e : Evidence) (c : Claim) :
    review check_3f81740941e3_61 e c = .supported ↔ supported check_3f81740941e3_61 e c :=
  supported_iff check_3f81740941e3_61 e c
example : tests check_3f81740941e3_61 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第五十条（节选）　市、县（区）人民政府可以通过政策引导、资金资助、简化手续和技术指导等方式促进历史建筑的合理利用，
可选办理方式
-/
def check_bf198918c95b_50 : Rule := ⟨"市、县（区）人民政府", none, none, .method, "通过", "政策引导、资金资助、简化手续和技术指导等方式促进历史建筑的合理利用"⟩
theorem rule_bf198918c95b_50 (e : Evidence) (c : Claim) :
    review check_bf198918c95b_50 e c = .supported ↔ supported check_bf198918c95b_50 e c :=
  supported_iff check_bf198918c95b_50 e c
example : tests check_bf198918c95b_50 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第十条（节选）　市人民政府可以组织有关部门采取先进勘测技术手段，
可选组织及规划
-/
def check_c423a8a4710f_10 : Rule := ⟨"市人民政府", none, none, .organization, "组织", "有关部门采取先进勘测技术手段"⟩
theorem rule_c423a8a4710f_10 (e : Evidence) (c : Claim) :
    review check_c423a8a4710f_10 e c = .supported ↔ supported check_c423a8a4710f_10 e c :=
  supported_iff check_c423a8a4710f_10 e c
example : tests check_c423a8a4710f_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第十九条（节选）　市、县（市）人民政府对本辖区内的城市道路、桥梁、隧道、涵洞、水库、广场、公园、旅游度假区等城市基础设施、公共设施和新建的居民区、非自建自用的大型建筑物可以实行有偿冠名。
可选办理方式
-/
def check_d29f06259dff_19 : Rule := ⟨"市、县（市）人民政府对本辖区内的城市道路、桥梁、隧道、涵洞、水库、广场、公园、旅游度假区等城市基础设施、公共设施和新建的居民区、非自建自用的大型建筑物", none, none, .method, "实行", "有偿冠名"⟩
theorem rule_d29f06259dff_19 (e : Evidence) (c : Claim) :
    review check_d29f06259dff_19 e c = .supported ↔ supported check_d29f06259dff_19 e c :=
  supported_iff check_d29f06259dff_19 e c
example : tests check_d29f06259dff_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第十五条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_c6e29f0666d5_15 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_c6e29f0666d5_15 (e : Evidence) (c : Claim) :
    review check_c6e29f0666d5_15 e c = .supported ↔ supported check_c6e29f0666d5_15 e c :=
  supported_iff check_c6e29f0666d5_15 e c
example : tests check_c6e29f0666d5_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第十六条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_c6e29f0666d5_16 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_c6e29f0666d5_16 (e : Evidence) (c : Claim) :
    review check_c6e29f0666d5_16 e c = .supported ↔ supported check_c6e29f0666d5_16 e c :=
  supported_iff check_c6e29f0666d5_16 e c
example : tests check_c6e29f0666d5_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第二十二条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_c6e29f0666d5_22 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_c6e29f0666d5_22 (e : Evidence) (c : Claim) :
    review check_c6e29f0666d5_22 e c = .supported ↔ supported check_c6e29f0666d5_22 e c :=
  supported_iff check_c6e29f0666d5_22 e c
example : tests check_c6e29f0666d5_22 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第二十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_c6e29f0666d5_24 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_c6e29f0666d5_24 (e : Evidence) (c : Claim) :
    review check_c6e29f0666d5_24 e c = .supported ↔ supported check_c6e29f0666d5_24 e c :=
  supported_iff check_c6e29f0666d5_24 e c
example : tests check_c6e29f0666d5_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第三十二条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_c6e29f0666d5_32 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_c6e29f0666d5_32 (e : Evidence) (c : Claim) :
    review check_c6e29f0666d5_32 e c = .supported ↔ supported check_c6e29f0666d5_32 e c :=
  supported_iff check_c6e29f0666d5_32 e c
example : tests check_c6e29f0666d5_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第四十三条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_c6e29f0666d5_43 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_c6e29f0666d5_43 (e : Evidence) (c : Claim) :
    review check_c6e29f0666d5_43 e c = .supported ↔ supported check_c6e29f0666d5_43 e c :=
  supported_iff check_c6e29f0666d5_43 e c
example : tests check_c6e29f0666d5_43 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第四十五条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_c6e29f0666d5_45 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_c6e29f0666d5_45 (e : Evidence) (c : Claim) :
    review check_c6e29f0666d5_45 e c = .supported ↔ supported check_c6e29f0666d5_45 e c :=
  supported_iff check_c6e29f0666d5_45 e c
example : tests check_c6e29f0666d5_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第二十九条（节选）　为保障居民基本生活需求、补齐城市短板、开展历史文化名城保护而实施的城市更新改造项目，在对周边不产生负面影响的前提下，可以进行容积率核定优化，
可选办理方式
-/
def check_ee104240cedd_29 : Rule := ⟨"为保障居民基本生活需求、补齐城市短板、开展历史文化名城保护而实施的城市更新改造项目，在对周边不产生负面影响的前提下，", none, none, .method, "进行", "容积率核定优化"⟩
theorem rule_ee104240cedd_29 (e : Evidence) (c : Claim) :
    review check_ee104240cedd_29 e c = .supported ↔ supported check_ee104240cedd_29 e c :=
  supported_iff check_ee104240cedd_29 e c
example : tests check_ee104240cedd_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第三十五条（节选）　对多产权主体、多宗地块实施成片更新的，实施主体可以依法通过房屋收购、置换、股权合作等方式实施产权归集。
可选办理方式
-/
def check_ee104240cedd_35 : Rule := ⟨"对多产权主体、多宗地块实施成片更新的，实施主体", none, some "依法", .method, "通过", "房屋收购、置换、股权合作等方式实施产权归集"⟩
theorem rule_ee104240cedd_35 (e : Evidence) (c : Claim) :
    review check_ee104240cedd_35 e c = .supported ↔ supported check_ee104240cedd_35 e c :=
  supported_iff check_ee104240cedd_35 e c
example : tests check_ee104240cedd_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市城市道路井盖设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3
原文节选
第八条（节选）　井盖设施产权单位可以委托具有相应维护能力的单位对其井盖设施进行日常管理和维护，
可选委托、授权及邀请
-/
def check_50cc0b53432a_8 : Rule := ⟨"井盖设施产权单位", none, none, .entrust, "委托", "具有相应维护能力的单位对其井盖设施进行日常管理和维护"⟩
theorem rule_50cc0b53432a_8 (e : Evidence) (c : Claim) :
    review check_50cc0b53432a_8 e c = .supported ↔ supported check_50cc0b53432a_8 e c :=
  supported_iff check_50cc0b53432a_8 e c
example : tests check_50cc0b53432a_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第三十二条（节选）　房屋产权人或热用户可以委托供热单位维修用热设施。
可选委托、授权及邀请
-/
def check_85792f03d51e_32 : Rule := ⟨"房屋产权人或热用户", none, none, .entrust, "委托", "供热单位维修用热设施"⟩
theorem rule_85792f03d51e_32 (e : Evidence) (c : Claim) :
    review check_85792f03d51e_32 e c = .supported ↔ supported check_85792f03d51e_32 e c :=
  supported_iff check_85792f03d51e_32 e c
example : tests check_85792f03d51e_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb
原文节选
第十三条（节选）　本市红十字会为开展救助工作，可以进行募捐活动或者接受捐赠。
可选办理方式
-/
def check_f609506ae778_13 : Rule := ⟨"本市红十字会为开展救助工作，", none, none, .method, "进行", "募捐活动或者接受捐赠"⟩
theorem rule_f609506ae778_13 (e : Evidence) (c : Claim) :
    review check_f609506ae778_13 e c = .supported ↔ supported check_f609506ae778_13 e c :=
  supported_iff check_f609506ae778_13 e c
example : tests check_f609506ae778_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第八条（节选）　乡镇、街道可以建立基层工会的联合会，
可选组织及规划
-/
def check_8565113714bb_8 : Rule := ⟨"乡镇、街道", none, none, .organization, "建立", "基层工会的联合会"⟩
theorem rule_8565113714bb_8 (e : Evidence) (c : Claim) :
    review check_8565113714bb_8 e c = .supported ↔ supported check_8565113714bb_8 e c :=
  supported_iff check_8565113714bb_8 e c
example : tests check_8565113714bb_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第二十二条（节选）　权利人、利害关系人可以依照国家有关规定申请查询、复制房屋登记材料，
可选申请及提议
-/
def check_94a182d77e32_22 : Rule := ⟨"权利人、利害关系人", none, some "依照国家有关规定", .request, "申请", "查询、复制房屋登记材料"⟩
theorem rule_94a182d77e32_22 (e : Evidence) (c : Claim) :
    review check_94a182d77e32_22 e c = .supported ↔ supported check_94a182d77e32_22 e c :=
  supported_iff check_94a182d77e32_22 e c
example : tests check_94a182d77e32_22 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第三十八条（节选）　市场主体在生产经营活动中，对不涉及危害国家安全、公共利益、商业秘密和个人隐私的数据资源、产品和服务，可以通过政府批准设立的数据交易机构或者推动建设的数据流通交易平台开展数据交易，
可选办理方式
-/
def check_bc4d8377eac5_38 : Rule := ⟨"市场主体在生产经营活动中，对不涉及危害国家安全、公共利益、商业秘密和个人隐私的数据资源、产品和服务，", none, none, .method, "通过", "政府批准设立的数据交易机构或者推动建设的数据流通交易平台开展数据交易"⟩
theorem rule_bc4d8377eac5_38 (e : Evidence) (c : Claim) :
    review check_bc4d8377eac5_38 e c = .supported ↔ supported check_bc4d8377eac5_38 e c :=
  supported_iff check_bc4d8377eac5_38 e c
example : tests check_bc4d8377eac5_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第十一条（节选）　志愿者有困难时可以申请优先获得志愿服务。
可选申请及提议
-/
def check_4a785150e67e_11 : Rule := ⟨"志愿者有困难时", none, none, .request, "申请", "优先获得志愿服务"⟩
theorem rule_4a785150e67e_11 (e : Evidence) (c : Claim) :
    review check_4a785150e67e_11 e c = .supported ↔ supported check_4a785150e67e_11 e c :=
  supported_iff check_4a785150e67e_11 e c
example : tests check_4a785150e67e_11 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第十三条（节选）　具备条件的河道治理，可以建设亲水长廊、沿河绿道等景观带。
可选组织及规划
-/
def check_6699a2a37f4b_13 : Rule := ⟨"具备条件的河道治理，", none, none, .organization, "建设", "亲水长廊、沿河绿道等景观带"⟩
theorem rule_6699a2a37f4b_13 (e : Evidence) (c : Claim) :
    review check_6699a2a37f4b_13 e c = .supported ↔ supported check_6699a2a37f4b_13 e c :=
  supported_iff check_6699a2a37f4b_13 e c
example : tests check_6699a2a37f4b_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第三十二条（节选）　人民法院在登记立案后或者审理过程中，经当事人同意，可以依法进行调解，
可选办理方式
-/
def check_dab875d950e5_32 : Rule := ⟨"人民法院在登记立案后或者审理过程中，经当事人同意，", some "经当事人同意", some "依法", .method, "进行", "调解"⟩
theorem rule_dab875d950e5_32 (e : Evidence) (c : Claim) :
    review check_dab875d950e5_32 e c = .supported ↔ supported check_dab875d950e5_32 e c :=
  supported_iff check_dab875d950e5_32 e c
example : tests check_dab875d950e5_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第二十一条（节选）　绩效管理工作机构对专业性较强的绩效考核目标，可以委托绩效考核专门机构、高等院校、科研院所、社会中介组织等第三方机构对部分绩效考核目标开展绩效评估。
可选委托、授权及邀请
-/
def check_183554a0a20c_21 : Rule := ⟨"绩效管理工作机构对专业性较强的绩效考核目标，", none, none, .entrust, "委托", "绩效考核专门机构、高等院校、科研院所、社会中介组织等第三方机构对部分绩效考核目标开展绩效评估"⟩
theorem rule_183554a0a20c_21 (e : Evidence) (c : Claim) :
    review check_183554a0a20c_21 e c = .supported ↔ supported check_183554a0a20c_21 e c :=
  supported_iff check_183554a0a20c_21 e c
example : tests check_183554a0a20c_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第十八条（节选）　具有技师资格，并在技师岗位连续受聘三年以上或累计受聘五年以上者，可以申请高级技师鉴定，
可选申请及提议
-/
def check_55e8a2cee520_18 : Rule := ⟨"具有技师资格，并在技师岗位连续受聘三年以上或累计受聘五年以上者，", none, none, .request, "申请", "高级技师鉴定"⟩
theorem rule_55e8a2cee520_18 (e : Evidence) (c : Claim) :
    review check_55e8a2cee520_18 e c = .supported ↔ supported check_55e8a2cee520_18 e c :=
  supported_iff check_55e8a2cee520_18 e c
example : tests check_55e8a2cee520_18 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
