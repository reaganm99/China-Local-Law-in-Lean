import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第十二条（节选）　自贸试验区可以建立委托第三方机构综合评估机制，
可选组织及规划
-/
def check_717d784f77f3_12 : Rule := ⟨"自贸试验区", none, none, .organization, "建立", "委托第三方机构综合评估机制"⟩
theorem rule_717d784f77f3_12 (e : Evidence) (c : Claim) :
    review check_717d784f77f3_12 e c = .supported ↔ supported check_717d784f77f3_12 e c :=
  supported_iff check_717d784f77f3_12 e c
example : tests check_717d784f77f3_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第二十三条（节选）　专利管理部门处理专利案件时，根据需要或者当事人的申请，可以组织专家进行咨询论证或者委托有关单位进行技术鉴定。
可选组织及规划
-/
def check_c68baed0e66b_23 : Rule := ⟨"专利管理部门处理专利案件时，根据需要或者当事人的申请，", none, none, .organization, "组织", "专家进行咨询论证或者委托有关单位进行技术鉴定"⟩
theorem rule_c68baed0e66b_23 (e : Evidence) (c : Claim) :
    review check_c68baed0e66b_23 e c = .supported ↔ supported check_c68baed0e66b_23 e c :=
  supported_iff check_c68baed0e66b_23 e c
example : tests check_c68baed0e66b_23 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第二十六条（节选）　开展展览会、交易会等展会活动时，展会所在地的专利管理部门可以派员进驻展会现场，
可选委托、授权及邀请
-/
def check_c68baed0e66b_26 : Rule := ⟨"开展展览会、交易会等展会活动时，展会所在地的专利管理部门", none, none, .entrust, "派员", "进驻展会现场"⟩
theorem rule_c68baed0e66b_26 (e : Evidence) (c : Claim) :
    review check_c68baed0e66b_26 e c = .supported ↔ supported check_c68baed0e66b_26 e c :=
  supported_iff check_c68baed0e66b_26 e c
example : tests check_c68baed0e66b_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第十三条（节选）　非中医类别执业医师按照国家有关规定经过系统的中医药专业知识培训和考核合格，可以开展与其专业相关的中医诊疗活动。
可选组织及规划
-/
def check_83c1cf6cfbdb_13 : Rule := ⟨"非中医类别执业医师按照国家有关规定经过系统的中医药专业知识培训和考核合格，", none, none, .organization, "开展", "与其专业相关的中医诊疗活动"⟩
theorem rule_83c1cf6cfbdb_13 (e : Evidence) (c : Claim) :
    review check_83c1cf6cfbdb_13 e c = .supported ↔ supported check_83c1cf6cfbdb_13 e c :=
  supported_iff check_83c1cf6cfbdb_13 e c
example : tests check_83c1cf6cfbdb_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第二条（节选）　蒙古族、朝鲜族小学可以实行七年制，
可选办理方式
-/
def check_97cce4475a5f_2 : Rule := ⟨"蒙古族、朝鲜族小学", none, none, .method, "实行", "七年制"⟩
theorem rule_97cce4475a5f_2 (e : Evidence) (c : Claim) :
    review check_97cce4475a5f_2 e c = .supported ↔ supported check_97cce4475a5f_2 e c :=
  supported_iff check_97cce4475a5f_2 e c
example : tests check_97cce4475a5f_2 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第十一条（节选）　乡、镇人民政府领导人员列席本级人民代表大会会议，其他有关单位、团体负责人，经主席团决定，可以列席本级人民代表大会。
可选议事与提交程序
-/
def check_645dd113abd4_11 : Rule := ⟨"乡、镇人民政府领导人员列席本级人民代表大会会议，其他有关单位、团体负责人，经主席团决定，", some "经主席团决定", none, .convene, "列席", "本级人民代表大会"⟩
theorem rule_645dd113abd4_11 (e : Evidence) (c : Claim) :
    review check_645dd113abd4_11 e c = .supported ↔ supported check_645dd113abd4_11 e c :=
  supported_iff check_645dd113abd4_11 e c
example : tests check_645dd113abd4_11 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第二十二条（节选）　对代表建议、批评和意见的督办工作，省人大常委会可以通过召开协调会、组织代表视察、跟踪督办等多种形式加强监督、检查。
可选办理方式
-/
def check_e9a340d2d2fb_22 : Rule := ⟨"对代表建议、批评和意见的督办工作，省人大常委会", none, none, .method, "通过", "召开协调会、组织代表视察、跟踪督办等多种形式加强监督、检查"⟩
theorem rule_e9a340d2d2fb_22 (e : Evidence) (c : Claim) :
    review check_e9a340d2d2fb_22 e c = .supported ↔ supported check_e9a340d2d2fb_22 e c :=
  supported_iff check_e9a340d2d2fb_22 e c
example : tests check_e9a340d2d2fb_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第十四条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的省人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_98337048664b_14 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的省人民代表大会代表参加"⟩
theorem rule_98337048664b_14 (e : Evidence) (c : Claim) :
    review check_98337048664b_14 e c = .supported ↔ supported check_98337048664b_14 e c :=
  supported_iff check_98337048664b_14 e c
example : tests check_98337048664b_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第十九条（节选）　列入省人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_98337048664b_19 : Rule := ⟨"列入省人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_98337048664b_19 (e : Evidence) (c : Claim) :
    review check_98337048664b_19 e c = .supported ↔ supported check_98337048664b_19 e c :=
  supported_iff check_98337048664b_19 e c
example : tests check_98337048664b_19 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第二十一条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_98337048664b_21 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_98337048664b_21 (e : Evidence) (c : Claim) :
    review check_98337048664b_21 e c = .supported ↔ supported check_98337048664b_21 e c :=
  supported_iff check_98337048664b_21 e c
example : tests check_98337048664b_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第三十四条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_98337048664b_34 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_98337048664b_34 (e : Evidence) (c : Claim) :
    review check_98337048664b_34 e c = .supported ↔ supported check_98337048664b_34 e c :=
  supported_iff check_98337048664b_34 e c
example : tests check_98337048664b_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第四十六条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_98337048664b_46 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_98337048664b_46 (e : Evidence) (c : Claim) :
    review check_98337048664b_46 e c = .supported ↔ supported check_98337048664b_46 e c :=
  supported_iff check_98337048664b_46 e c
example : tests check_98337048664b_46 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第四十七条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_98337048664b_47 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_98337048664b_47 (e : Evidence) (c : Claim) :
    review check_98337048664b_47 e c = .supported ↔ supported check_98337048664b_47 e c :=
  supported_iff check_98337048664b_47 e c
example : tests check_98337048664b_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第七十四条（节选）　必要时，常务委员会法制工作机构可以组织专家对立法规划和年度立法计划草案进行论证。
可选组织及规划
-/
def check_98337048664b_74 : Rule := ⟨"必要时，常务委员会法制工作机构", some "必要时", none, .organization, "组织", "专家对立法规划和年度立法计划草案进行论证"⟩
theorem rule_98337048664b_74 (e : Evidence) (c : Claim) :
    review check_98337048664b_74 e c = .supported ↔ supported check_98337048664b_74 e c :=
  supported_iff check_98337048664b_74 e c
example : tests check_98337048664b_74 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第三十三条（节选）　任免其他职务，根据情况可以合并表决。
可选办理方式
-/
def check_8b1f4985a375_33 : Rule := ⟨"任免其他职务，根据情况", none, none, .method, "合并", "表决"⟩
theorem rule_8b1f4985a375_33 (e : Evidence) (c : Claim) :
    review check_8b1f4985a375_33 e c = .supported ↔ supported check_8b1f4985a375_33 e c :=
  supported_iff check_8b1f4985a375_33 e c
example : tests check_8b1f4985a375_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682
原文节选
第十四条（节选）　对省人民代表大会常务委员会作出的决定、决议不执行或者执行决定、决议不力造成严重后果的，省人民代表大会常务委员会组成人员可以依法提出询问、质询，
可选申请及提议
-/
def check_0912efa70dc0_14 : Rule := ⟨"对省人民代表大会常务委员会作出的决定、决议不执行或者执行决定、决议不力造成严重后果的，省人民代表大会常务委员会组成人员", none, some "依法", .request, "提出", "询问、质询"⟩
theorem rule_0912efa70dc0_14 (e : Evidence) (c : Claim) :
    review check_0912efa70dc0_14 e c = .supported ↔ supported check_0912efa70dc0_14 e c :=
  supported_iff check_0912efa70dc0_14 e c
example : tests check_0912efa70dc0_14 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第十二条（节选）　遇有特殊情况，经主任会议决定，可以调整列席会议人员的范围。
可选决策程序
-/
def check_fce6857bffaa_12 : Rule := ⟨"遇有特殊情况，经主任会议决定，", some "经主任会议决定", none, .decision, "调整", "列席会议人员的范围"⟩
theorem rule_fce6857bffaa_12 (e : Evidence) (c : Claim) :
    review check_fce6857bffaa_12 e c = .supported ↔ supported check_fce6857bffaa_12 e c :=
  supported_iff check_fce6857bffaa_12 e c
example : tests check_fce6857bffaa_12 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第十四条（节选）　必要时，经主任会议决定可以召开联组会议。
可选议事与提交程序
-/
def check_fce6857bffaa_14 : Rule := ⟨"必要时，经主任会议决定", some "必要时", none, .convene, "召开", "联组会议"⟩
theorem rule_fce6857bffaa_14 (e : Evidence) (c : Claim) :
    review check_fce6857bffaa_14 e c = .supported ↔ supported check_fce6857bffaa_14 e c :=
  supported_iff check_fce6857bffaa_14 e c
example : tests check_fce6857bffaa_14 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第十六条（节选）　主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_fce6857bffaa_16 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_fce6857bffaa_16 (e : Evidence) (c : Claim) :
    review check_fce6857bffaa_16 e c = .supported ↔ supported check_fce6857bffaa_16 e c :=
  supported_iff check_fce6857bffaa_16 e c
example : tests check_fce6857bffaa_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第十七条（节选）　常务委员会会议可以举行新闻发布会，
可选议事与提交程序
-/
def check_fce6857bffaa_17 : Rule := ⟨"常务委员会会议", none, none, .convene, "举行", "新闻发布会"⟩
theorem rule_fce6857bffaa_17 (e : Evidence) (c : Claim) :
    review check_fce6857bffaa_17 e c = .supported ↔ supported check_fce6857bffaa_17 e c :=
  supported_iff check_fce6857bffaa_17 e c
example : tests check_fce6857bffaa_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第二十二条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_fce6857bffaa_22 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_fce6857bffaa_22 (e : Evidence) (c : Claim) :
    review check_fce6857bffaa_22 e c = .supported ↔ supported check_fce6857bffaa_22 e c :=
  supported_iff check_fce6857bffaa_22 e c
example : tests check_fce6857bffaa_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第二十一条（节选）　其他有关机关、团体的负责人等，经省人民代表大会常务委员会决定，可以列席省人民代表大会会议。
可选议事与提交程序
-/
def check_43e1d2b81e64_21 : Rule := ⟨"其他有关机关、团体的负责人等，经省人民代表大会常务委员会决定，", some "经省人民代表大会常务委员会决定", none, .convene, "列席", "省人民代表大会会议"⟩
theorem rule_43e1d2b81e64_21 (e : Evidence) (c : Claim) :
    review check_43e1d2b81e64_21 e c = .supported ↔ supported check_43e1d2b81e64_21 e c :=
  supported_iff check_43e1d2b81e64_21 e c
example : tests check_43e1d2b81e64_21 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第二十七条（节选）　专门委员会审议的时候，可以邀请提案人列席会议、发表意见。
可选委托、授权及邀请
-/
def check_43e1d2b81e64_27 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议、发表意见"⟩
theorem rule_43e1d2b81e64_27 (e : Evidence) (c : Claim) :
    review check_43e1d2b81e64_27 e c = .supported ↔ supported check_43e1d2b81e64_27 e c :=
  supported_iff check_43e1d2b81e64_27 e c
example : tests check_43e1d2b81e64_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第三十六条（节选）　省人民代表大会每年举行会议的时候，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院向会议提出的工作报告，经各代表团审议后，会议可以作出相应的决议。
可选决策程序
-/
def check_43e1d2b81e64_36 : Rule := ⟨"省人民代表大会每年举行会议的时候，省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院向会议提出的工作报告，经各代表团审议后，会议", none, none, .decision, "作出", "相应的决议"⟩
theorem rule_43e1d2b81e64_36 (e : Evidence) (c : Claim) :
    review check_43e1d2b81e64_36 e c = .supported ↔ supported check_43e1d2b81e64_36 e c :=
  supported_iff check_43e1d2b81e64_36 e c
example : tests check_43e1d2b81e64_36 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第四十六条（节选）　省人民代表大会的预选，可以举行大会全体会议进行，
可选议事与提交程序
-/
def check_43e1d2b81e64_46 : Rule := ⟨"省人民代表大会的预选，", none, none, .convene, "举行", "大会全体会议进行"⟩
theorem rule_43e1d2b81e64_46 (e : Evidence) (c : Claim) :
    review check_43e1d2b81e64_46 e c = .supported ↔ supported check_43e1d2b81e64_46 e c :=
  supported_iff check_43e1d2b81e64_46 e c
example : tests check_43e1d2b81e64_46 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第二十二条（节选）　职工方与企业方开展工资集体协商，根据实际情况，双方均可以提出工资升降的协商要求。
可选申请及提议
-/
def check_872e9c994410_22 : Rule := ⟨"职工方与企业方开展工资集体协商，根据实际情况，双方均", none, none, .request, "提出", "工资升降的协商要求"⟩
theorem rule_872e9c994410_22 (e : Evidence) (c : Claim) :
    review check_872e9c994410_22 e c = .supported ↔ supported check_872e9c994410_22 e c :=
  supported_iff check_872e9c994410_22 e c
example : tests check_872e9c994410_22 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第三十四条（节选）　对涉及企业的重大复杂执行案件，可以依法实行指定执行、交叉执行、联合执行和提级执行，
可选办理方式
-/
def check_53e4e1419acc_34 : Rule := ⟨"对涉及企业的重大复杂执行案件，", none, some "依法", .method, "实行", "指定执行、交叉执行、联合执行和提级执行"⟩
theorem rule_53e4e1419acc_34 (e : Evidence) (c : Claim) :
    review check_53e4e1419acc_34 e c = .supported ↔ supported check_53e4e1419acc_34 e c :=
  supported_iff check_53e4e1419acc_34 e c
example : tests check_53e4e1419acc_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第十四条（节选）　县以下区域内或者性质相近的行业内的企业，可以建立区域性、行业性职工代表大会。
可选组织及规划
-/
def check_4b53a8c74d37_14 : Rule := ⟨"县以下区域内或者性质相近的行业内的企业，", none, none, .organization, "建立", "区域性、行业性职工代表大会"⟩
theorem rule_4b53a8c74d37_14 (e : Evidence) (c : Claim) :
    review check_4b53a8c74d37_14 e c = .supported ↔ supported check_4b53a8c74d37_14 e c :=
  supported_iff check_4b53a8c74d37_14 e c
example : tests check_4b53a8c74d37_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第二十一条（节选）　有条件的企业或者企业工会可以开展企业民主管理方面的相关培训，
可选组织及规划
-/
def check_4b53a8c74d37_21 : Rule := ⟨"有条件的企业或者企业工会", none, none, .organization, "开展", "企业民主管理方面的相关培训"⟩
theorem rule_4b53a8c74d37_21 (e : Evidence) (c : Claim) :
    review check_4b53a8c74d37_21 e c = .supported ↔ supported check_4b53a8c74d37_21 e c :=
  supported_iff check_4b53a8c74d37_21 e c
example : tests check_4b53a8c74d37_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第十一条（节选）　事业单位根据需要，经批准可以设置总会计师。
可选组织及规划
-/
def check_b2252afcbf85_11 : Rule := ⟨"事业单位根据需要，经批准", none, none, .organization, "设置", "总会计师"⟩
theorem rule_b2252afcbf85_11 (e : Evidence) (c : Claim) :
    review check_b2252afcbf85_11 e c = .supported ↔ supported check_b2252afcbf85_11 e c :=
  supported_iff check_b2252afcbf85_11 e c
example : tests check_b2252afcbf85_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第五条（节选）　社区居民委员会、村民委员会以及业主委员会可以订立养犬公约，
可选办理方式
-/
def check_484b83c44705_5 : Rule := ⟨"社区居民委员会、村民委员会以及业主委员会", none, none, .method, "订立", "养犬公约"⟩
theorem rule_484b83c44705_5 (e : Evidence) (c : Claim) :
    review check_484b83c44705_5 e c = .supported ↔ supported check_484b83c44705_5 e c :=
  supported_iff check_484b83c44705_5 e c
example : tests check_484b83c44705_5 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第十四条（节选）　承包方在承包期间，在不改变资源权属和用途的前提下，对其承包经营标的，可以依法采取出租、入股或者其他方式进行流转。
可选办理方式
-/
def check_77494c24e603_14 : Rule := ⟨"承包方在承包期间，在不改变资源权属和用途的前提下，对其承包经营标的，", none, some "依法", .method, "采取", "出租、入股或者其他方式进行流转"⟩
theorem rule_77494c24e603_14 (e : Evidence) (c : Claim) :
    review check_77494c24e603_14 e c = .supported ↔ supported check_77494c24e603_14 e c :=
  supported_iff check_77494c24e603_14 e c
example : tests check_77494c24e603_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第十二条（节选）　农村集体经济组织对其所有的荒山、荒沟、荒丘、荒滩（以下简称四荒，包括荒地、荒坡、荒沙、荒草和荒水）的使用权，可以采取招标、拍卖等方式有偿转让。
可选办理方式
-/
def check_5695f3c00412_12 : Rule := ⟨"农村集体经济组织对其所有的荒山、荒沟、荒丘、荒滩（以下简称四荒，包括荒地、荒坡、荒沙、荒草和荒水）的使用权，", none, none, .method, "采取", "招标、拍卖等方式有偿转让"⟩
theorem rule_5695f3c00412_12 (e : Evidence) (c : Claim) :
    review check_5695f3c00412_12 e c = .supported ↔ supported check_5695f3c00412_12 e c :=
  supported_iff check_5695f3c00412_12 e c
example : tests check_5695f3c00412_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第三十条（节选）　市、县人民代表大会常务委员会可以根据本条例规定和本地实际情况，制定本级人民代表大会常务委员会备案审查工作具体办法。
可选组织及规划
-/
def check_21c4442da8a2_30 : Rule := ⟨"市、县人民代表大会常务委员会", none, some "根据本条例规定和本地实际情况", .organization, "制定", "本级人民代表大会常务委员会备案审查工作具体办法"⟩
theorem rule_21c4442da8a2_30 (e : Evidence) (c : Claim) :
    review check_21c4442da8a2_30 e c = .supported ↔ supported check_21c4442da8a2_30 e c :=
  supported_iff check_21c4442da8a2_30 e c
example : tests check_21c4442da8a2_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第十八条（节选）　在严格控制并逐步削减重点大气污染物排放总量的前提下，按照有利于总量减少的原则，根据国家有关规定可以实行重点大气污染物排污权交易。
可选办理方式
-/
def check_c35d5f74b45e_18 : Rule := ⟨"在严格控制并逐步削减重点大气污染物排放总量的前提下，按照有利于总量减少的原则，根据国家有关规定", none, none, .method, "实行", "重点大气污染物排污权交易"⟩
theorem rule_c35d5f74b45e_18 (e : Evidence) (c : Claim) :
    review check_c35d5f74b45e_18 e c = .supported ↔ supported check_c35d5f74b45e_18 e c :=
  supported_iff check_c35d5f74b45e_18 e c
example : tests check_c35d5f74b45e_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第六条（节选）　市、县可以成立见义勇为基金会或者协会。
可选组织及规划
-/
def check_d780a4c143d3_6 : Rule := ⟨"市、县", none, none, .organization, "成立", "见义勇为基金会或者协会"⟩
theorem rule_d780a4c143d3_6 (e : Evidence) (c : Claim) :
    review check_d780a4c143d3_6 e c = .supported ↔ supported check_d780a4c143d3_6 e c :=
  supported_iff check_d780a4c143d3_6 e c
example : tests check_d780a4c143d3_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第二十二条（节选）　其他担任领导职务的科技人员,可以依法获得现金、股份或者出资比例等奖励和报酬。
可选办理方式
-/
def check_41c39ffe8a20_22 : Rule := ⟨"其他担任领导职务的科技人员,", none, some "依法", .method, "获得", "现金、股份或者出资比例等奖励和报酬"⟩
theorem rule_41c39ffe8a20_22 (e : Evidence) (c : Claim) :
    review check_41c39ffe8a20_22 e c = .supported ↔ supported check_41c39ffe8a20_22 e c :=
  supported_iff check_41c39ffe8a20_22 e c
example : tests check_41c39ffe8a20_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第二十三条（节选）　高等院校、科研院所在本省转化职务科技成果，科技人员获得的股权、出资比例形式的奖励所应缴纳的个人所得税，可以申请五年内分期缴纳或者待分红、转让取得现金收入后一并缴纳。
可选申请及提议
-/
def check_41c39ffe8a20_23 : Rule := ⟨"高等院校、科研院所在本省转化职务科技成果，科技人员获得的股权、出资比例形式的奖励所应缴纳的个人所得税，", none, none, .request, "申请", "五年内分期缴纳或者待分红、转让取得现金收入后一并缴纳"⟩
theorem rule_41c39ffe8a20_23 (e : Evidence) (c : Claim) :
    review check_41c39ffe8a20_23 e c = .supported ↔ supported check_41c39ffe8a20_23 e c :=
  supported_iff check_41c39ffe8a20_23 e c
example : tests check_41c39ffe8a20_23 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第十七条（节选）　常务委员会听取和审议专项工作报告时，可以邀请参加视察或者专题调研的人民代表大会代表列席常务委员会会议，
可选委托、授权及邀请
-/
def check_2f9819b82902_17 : Rule := ⟨"常务委员会听取和审议专项工作报告时，", none, none, .entrust, "邀请", "参加视察或者专题调研的人民代表大会代表列席常务委员会会议"⟩
theorem rule_2f9819b82902_17 (e : Evidence) (c : Claim) :
    review check_2f9819b82902_17 e c = .supported ↔ supported check_2f9819b82902_17 e c :=
  supported_iff check_2f9819b82902_17 e c
example : tests check_2f9819b82902_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第二十条（节选）　必要时，常务委员会可以组织开展跟踪监督。
可选组织及规划
-/
def check_2f9819b82902_20 : Rule := ⟨"必要时，常务委员会", some "必要时", none, .organization, "组织开展", "跟踪监督"⟩
theorem rule_2f9819b82902_20 (e : Evidence) (c : Claim) :
    review check_2f9819b82902_20 e c = .supported ↔ supported check_2f9819b82902_20 e c :=
  supported_iff check_2f9819b82902_20 e c
example : tests check_2f9819b82902_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第二十四条（节选）　居民委员会主任、副主任和委员可以实行差额选举或者等额选举。
可选办理方式
-/
def check_db8fea1af39f_24 : Rule := ⟨"居民委员会主任、副主任和委员", none, none, .method, "实行", "差额选举或者等额选举"⟩
theorem rule_db8fea1af39f_24 (e : Evidence) (c : Claim) :
    review check_db8fea1af39f_24 e c = .supported ↔ supported check_db8fea1af39f_24 e c :=
  supported_iff check_db8fea1af39f_24 e c
example : tests check_db8fea1af39f_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第七条（节选）　企业职工人数较多的乡镇、城市街道，可以建立基层工会的联合会。
可选组织及规划
-/
def check_d70e081f13f4_7 : Rule := ⟨"企业职工人数较多的乡镇、城市街道，", none, none, .organization, "建立", "基层工会的联合会"⟩
theorem rule_d70e081f13f4_7 (e : Evidence) (c : Claim) :
    review check_d70e081f13f4_7 e c = .supported ↔ supported check_d70e081f13f4_7 e c :=
  supported_iff check_d70e081f13f4_7 e c
example : tests check_d70e081f13f4_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第十三条（节选）　一百五十户以上或者居住分散的村，可以设立村民代表会议。
可选组织及规划
-/
def check_c28e43681fd5_13 : Rule := ⟨"一百五十户以上或者居住分散的村，", none, none, .organization, "设立", "村民代表会议"⟩
theorem rule_c28e43681fd5_13 (e : Evidence) (c : Claim) :
    review check_c28e43681fd5_13 e c = .supported ↔ supported check_c28e43681fd5_13 e c :=
  supported_iff check_c28e43681fd5_13 e c
example : tests check_c28e43681fd5_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文节选
第四条（节选）　气象台站在确保公益性气象无偿服务的前提下，可以依法开展气象有偿服务。
可选组织及规划
-/
def check_65e28550e7d9_4 : Rule := ⟨"气象台站在确保公益性气象无偿服务的前提下，", none, some "依法", .organization, "开展", "气象有偿服务"⟩
theorem rule_65e28550e7d9_4 (e : Evidence) (c : Claim) :
    review check_65e28550e7d9_4 e c = .supported ↔ supported check_65e28550e7d9_4 e c :=
  supported_iff check_65e28550e7d9_4 e c
example : tests check_65e28550e7d9_4 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第九条（节选）　公民无偿献血，由无偿献血办事机构发给国务院卫生行政部门统一制作的《无偿献血证书》，有关单位可以给予适当补贴。
可选办理方式
-/
def check_cb6714bc0a13_9 : Rule := ⟨"公民无偿献血，由无偿献血办事机构发给国务院卫生行政部门统一制作的《无偿献血证书》，有关单位", none, none, .method, "给予", "适当补贴"⟩
theorem rule_cb6714bc0a13_9 (e : Evidence) (c : Claim) :
    review check_cb6714bc0a13_9 e c = .supported ↔ supported check_cb6714bc0a13_9 e c :=
  supported_iff check_cb6714bc0a13_9 e c
example : tests check_cb6714bc0a13_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第五十条（节选）　省和有条件的市经过批准可以设立科学技术基金、高新技术产业发展基金、青年科学基金或其他基金。
可选组织及规划
-/
def check_6624395082bc_50 : Rule := ⟨"省和有条件的市经过批准", none, none, .organization, "设立", "科学技术基金、高新技术产业发展基金、青年科学基金或其他基金"⟩
theorem rule_6624395082bc_50 (e : Evidence) (c : Claim) :
    review check_6624395082bc_50 e c = .supported ↔ supported check_6624395082bc_50 e c :=
  supported_iff check_6624395082bc_50 e c
example : tests check_6624395082bc_50 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第五十二条（节选）　必要时可以设立其他奖。
可选组织及规划
-/
def check_6624395082bc_52 : Rule := ⟨"必要时", some "必要时", none, .organization, "设立", "其他奖"⟩
theorem rule_6624395082bc_52 (e : Evidence) (c : Claim) :
    review check_6624395082bc_52 e c = .supported ↔ supported check_6624395082bc_52 e c :=
  supported_iff check_6624395082bc_52 e c
example : tests check_6624395082bc_52 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第十条（节选）　省、市、县红十字会可以建立红十字救助基金，
可选组织及规划
-/
def check_1a986b50da23_10 : Rule := ⟨"省、市、县红十字会", none, none, .organization, "建立", "红十字救助基金"⟩
theorem rule_1a986b50da23_10 (e : Evidence) (c : Claim) :
    review check_1a986b50da23_10 e c = .supported ↔ supported check_1a986b50da23_10 e c :=
  supported_iff check_1a986b50da23_10 e c
example : tests check_1a986b50da23_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第十一条（节选）　红十字会为开展救助工作，可以进行社会募捐活动。
可选办理方式
-/
def check_1a986b50da23_11 : Rule := ⟨"红十字会为开展救助工作，", none, none, .method, "进行", "社会募捐活动"⟩
theorem rule_1a986b50da23_11 (e : Evidence) (c : Claim) :
    review check_1a986b50da23_11 e c = .supported ↔ supported check_1a986b50da23_11 e c :=
  supported_iff check_1a986b50da23_11 e c
example : tests check_1a986b50da23_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第九条（节选）　被整合的开发区地区生产总值、财政收入等经济统计数据，可以按照属地原则进行协商分成。
可选办理方式
-/
def check_520b224087ac_9 : Rule := ⟨"被整合的开发区地区生产总值、财政收入等经济统计数据，", none, some "按照属地原则", .method, "进行", "协商分成"⟩
theorem rule_520b224087ac_9 (e : Evidence) (c : Claim) :
    review check_520b224087ac_9 e c = .supported ↔ supported check_520b224087ac_9 e c :=
  supported_iff check_520b224087ac_9 e c
example : tests check_520b224087ac_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第十一条（节选）　志愿者可以参与志愿服务组织开展的志愿服务活动，
可选组织及规划
-/
def check_64cbf5323ab4_11 : Rule := ⟨"志愿者", none, none, .organization, "参与", "志愿服务组织开展的志愿服务活动"⟩
theorem rule_64cbf5323ab4_11 (e : Evidence) (c : Claim) :
    review check_64cbf5323ab4_11 e c = .supported ↔ supported check_64cbf5323ab4_11 e c :=
  supported_iff check_64cbf5323ab4_11 e c
example : tests check_64cbf5323ab4_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第十八条（节选）　国家机关、企业事业单位、人民团体、社会组织等可以成立志愿服务队伍开展专业志愿服务活动。
可选组织及规划
-/
def check_64cbf5323ab4_18 : Rule := ⟨"国家机关、企业事业单位、人民团体、社会组织等", none, none, .organization, "成立", "志愿服务队伍开展专业志愿服务活动"⟩
theorem rule_64cbf5323ab4_18 (e : Evidence) (c : Claim) :
    review check_64cbf5323ab4_18 e c = .supported ↔ supported check_64cbf5323ab4_18 e c :=
  supported_iff check_64cbf5323ab4_18 e c
example : tests check_64cbf5323ab4_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第十七条（节选）　国家机关和事业单位的公务活动，可以委托旅行社等具有资质的旅游服务企业承办交通、食宿、会务、接待等服务事项。
可选委托、授权及邀请
-/
def check_590508e1bd80_17 : Rule := ⟨"国家机关和事业单位的公务活动，", none, none, .entrust, "委托", "旅行社等具有资质的旅游服务企业承办交通、食宿、会务、接待等服务事项"⟩
theorem rule_590508e1bd80_17 (e : Evidence) (c : Claim) :
    review check_590508e1bd80_17 e c = .supported ↔ supported check_590508e1bd80_17 e c :=
  supported_iff check_590508e1bd80_17 e c
example : tests check_590508e1bd80_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第二十五条（节选）　居住分散的村可以同时设立中心投票站和分投票站。
可选组织及规划
-/
def check_444f7ceef8f3_25 : Rule := ⟨"居住分散的村", none, some "同时", .organization, "设立", "中心投票站和分投票站"⟩
theorem rule_444f7ceef8f3_25 (e : Evidence) (c : Claim) :
    review check_444f7ceef8f3_25 e c = .supported ↔ supported check_444f7ceef8f3_25 e c :=
  supported_iff check_444f7ceef8f3_25 e c
example : tests check_444f7ceef8f3_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第九条（节选）　在刑事诉讼中因经济困难或者其他原因没有委托辩护人的公民，依法可以申请法律援助。
可选申请及提议
-/
def check_0d78b7c20544_9 : Rule := ⟨"在刑事诉讼中因经济困难或者其他原因没有委托辩护人的公民，依法", none, none, .request, "申请", "法律援助"⟩
theorem rule_0d78b7c20544_9 (e : Evidence) (c : Claim) :
    review check_0d78b7c20544_9 e c = .supported ↔ supported check_0d78b7c20544_9 e c :=
  supported_iff check_0d78b7c20544_9 e c
example : tests check_0d78b7c20544_9 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第二十九条（节选）　业主大会可以设立监事会或者执行监事。
可选组织及规划
-/
def check_c717c743a0b1_29 : Rule := ⟨"业主大会", none, none, .organization, "设立", "监事会或者执行监事"⟩
theorem rule_c717c743a0b1_29 (e : Evidence) (c : Claim) :
    review check_c717c743a0b1_29 e c = .supported ↔ supported check_c717c743a0b1_29 e c :=
  supported_iff check_c717c743a0b1_29 e c
example : tests check_c717c743a0b1_29 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第四十六条（节选）　调解过程中，可以根据实际需要，邀请与矛盾纠纷有一定关联的组织或者个人协助调解，
可选委托、授权及邀请
-/
def check_6eb7027b236e_46 : Rule := ⟨"调解过程中，", none, some "根据实际需要", .entrust, "邀请", "与矛盾纠纷有一定关联的组织或者个人协助调解"⟩
theorem rule_6eb7027b236e_46 (e : Evidence) (c : Claim) :
    review check_6eb7027b236e_46 e c = .supported ↔ supported check_6eb7027b236e_46 e c :=
  supported_iff check_6eb7027b236e_46 e c
example : tests check_6eb7027b236e_46 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第三十三条（节选）　用人单位可以根据国家、省有关规定和本单位实际，建立以创新能力、质量、实效、贡献为导向的科技人才评价体系，
可选组织及规划
-/
def check_7cb127f765c1_33 : Rule := ⟨"用人单位", none, some "根据国家、省有关规定和本单位实际", .organization, "建立", "以创新能力、质量、实效、贡献为导向的科技人才评价体系"⟩
theorem rule_7cb127f765c1_33 (e : Evidence) (c : Claim) :
    review check_7cb127f765c1_33 e c = .supported ↔ supported check_7cb127f765c1_33 e c :=
  supported_iff check_7cb127f765c1_33 e c
example : tests check_7cb127f765c1_33 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第十一条（节选）　省、市、县人民政府及其直接涉及公共安全管理的部门根据实际需要聘请有关专业人员组成专家组，为应急管理提供技术性评估、决策咨询和工作建议，必要时可以直接参加应急处置工作。
可选议事与提交程序
-/
def check_d8ce8b1f2201_11 : Rule := ⟨"省、市、县人民政府及其直接涉及公共安全管理的部门根据实际需要聘请有关专业人员组成专家组，为应急管理提供技术性评估、决策咨询和工作建议，必要时", some "必要时", some "直接", .convene, "参加", "应急处置工作"⟩
theorem rule_d8ce8b1f2201_11 (e : Evidence) (c : Claim) :
    review check_d8ce8b1f2201_11 e c = .supported ↔ supported check_d8ce8b1f2201_11 e c :=
  supported_iff check_d8ce8b1f2201_11 e c
example : tests check_d8ce8b1f2201_11 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第四十二条（节选）　人民政府及其有关部门对受突发事件影响较大的地区和行业，可以依法给予费税减免、贴息贷款、财政转移支付等政策扶持以及物资、人力、技术支持，
可选办理方式
-/
def check_d8ce8b1f2201_42 : Rule := ⟨"人民政府及其有关部门对受突发事件影响较大的地区和行业，", none, some "依法", .method, "给予", "费税减免、贴息贷款、财政转移支付等政策扶持以及物资、人力、技术支持"⟩
theorem rule_d8ce8b1f2201_42 (e : Evidence) (c : Claim) :
    review check_d8ce8b1f2201_42 e c = .supported ↔ supported check_d8ce8b1f2201_42 e c :=
  supported_iff check_d8ce8b1f2201_42 e c
example : tests check_d8ce8b1f2201_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第十二条（节选）　企业和其他社会力量可以利用资本、技术、知识、设施、设备、场地和管理等要素，
可选办理方式
-/
def check_b0b24fbeb586_12 : Rule := ⟨"企业和其他社会力量", none, none, .method, "利用", "资本、技术、知识、设施、设备、场地和管理等要素"⟩
theorem rule_b0b24fbeb586_12 (e : Evidence) (c : Claim) :
    review check_b0b24fbeb586_12 e c = .supported ↔ supported check_b0b24fbeb586_12 e c :=
  supported_iff check_b0b24fbeb586_12 e c
example : tests check_b0b24fbeb586_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文节选
第十六条（节选）　财政部门根据需要可以聘请专门机构或者具有专门知识的人员协助财政监督人员开展检查工作。
可选委托、授权及邀请
-/
def check_3a5c9980dd4d_16 : Rule := ⟨"财政部门根据需要", none, none, .entrust, "聘请", "专门机构或者具有专门知识的人员协助财政监督人员开展检查工作"⟩
theorem rule_3a5c9980dd4d_16 (e : Evidence) (c : Claim) :
    review check_3a5c9980dd4d_16 e c = .supported ↔ supported check_3a5c9980dd4d_16 e c :=
  supported_iff check_3a5c9980dd4d_16 e c
example : tests check_3a5c9980dd4d_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第二十六条（节选）　对代表性项目集中、特色鲜明、形式和内涵保持完整的特定区域，可以设立省级文化生态保护区，
可选组织及规划
-/
def check_2465e5b3a339_26 : Rule := ⟨"对代表性项目集中、特色鲜明、形式和内涵保持完整的特定区域，", none, none, .organization, "设立", "省级文化生态保护区"⟩
theorem rule_2465e5b3a339_26 (e : Evidence) (c : Claim) :
    review check_2465e5b3a339_26 e c = .supported ↔ supported check_2465e5b3a339_26 e c :=
  supported_iff check_2465e5b3a339_26 e c
example : tests check_2465e5b3a339_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第二十条（节选）　省、市、县人民代表大会召开期间，未成立相关专门委员会的，可以成立临时的大会计划和预算审查委员会，
可选组织及规划
-/
def check_1310e570443d_20 : Rule := ⟨"省、市、县人民代表大会召开期间，未成立相关专门委员会的，", none, none, .organization, "成立", "临时的大会计划和预算审查委员会"⟩
theorem rule_1310e570443d_20 (e : Evidence) (c : Claim) :
    review check_1310e570443d_20 e c = .supported ↔ supported check_1310e570443d_20 e c :=
  supported_iff check_1310e570443d_20 e c
example : tests check_1310e570443d_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第四十三条（节选）　必要时，可以要求被审计单位单独作整改情况的报告。
可选申请及提议
-/
def check_1310e570443d_43 : Rule := ⟨"必要时，", some "必要时", none, .request, "要求", "被审计单位单独作整改情况的报告"⟩
theorem rule_1310e570443d_43 (e : Evidence) (c : Claim) :
    review check_1310e570443d_43 e c = .supported ↔ supported check_1310e570443d_43 e c :=
  supported_iff check_1310e570443d_43 e c
example : tests check_1310e570443d_43 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第二十八条（节选）　对破坏黑土地资源和生态环境等损害社会公共利益的行为，检察机关和符合条件的社会组织可以依照有关法律规定提起公益诉讼。
可选申请及提议
-/
def check_84b33b841b09_28 : Rule := ⟨"对破坏黑土地资源和生态环境等损害社会公共利益的行为，检察机关和符合条件的社会组织", none, some "依照有关法律规定", .request, "提起", "公益诉讼"⟩
theorem rule_84b33b841b09_28 (e : Evidence) (c : Claim) :
    review check_84b33b841b09_28 e c = .supported ↔ supported check_84b33b841b09_28 e c :=
  supported_iff check_84b33b841b09_28 e c
example : tests check_84b33b841b09_28 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
