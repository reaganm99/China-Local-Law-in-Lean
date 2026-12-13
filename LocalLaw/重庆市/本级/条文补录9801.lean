import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第二十三条（节选）　副主席、副乡长、副镇长的候选人数应比应选人数多一至三人，由本级人民代表大会根据应选人数在选举办法中规定具体差额数，进行差额选举。
办理事项与权限核对
-/
def check_2469a33f4d6e_23 : Rule :=
  ⟨"副主席、副乡长、副镇长的候选人数应比应选人数多一至三人，", "本级人民代表大会", none, "根据应选人数在选举办法中规定具体差额数，进行差额选举", false⟩
theorem rule_2469a33f4d6e_23 (e : Evidence) :
    review check_2469a33f4d6e_23 e = seen check_2469a33f4d6e_23 ↔
    e.scope check_2469a33f4d6e_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2469a33f4d6e_23.principal = .yes ∧ e.competent check_2469a33f4d6e_23.principal check_2469a33f4d6e_23.act = .yes ∧
    partnerStatus check_2469a33f4d6e_23 e = .yes ∧ e.recorded check_2469a33f4d6e_23.act = .yes :=
  seen_iff check_2469a33f4d6e_23 e
example : tests check_2469a33f4d6e_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第四十七条（节选）　市人大常委会组成人员，市人民政府市长、副市长，市监察委员会主任，市高级人民法院院长和市人民检察院检察长，由市人民代表大会依照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定提名和选举。
办理事项与权限核对
-/
def check_d51fe30272d4_47 : Rule :=
  ⟨"市人大常委会组成人员，市人民政府市长、副市长，市监察委员会主任，市高级人民法院院长和市人民检察院检察长，", "市人民代表大会", none, "依照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定提名和选举", false⟩
theorem rule_d51fe30272d4_47 (e : Evidence) :
    review check_d51fe30272d4_47 e = seen check_d51fe30272d4_47 ↔
    e.scope check_d51fe30272d4_47.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d51fe30272d4_47.principal = .yes ∧ e.competent check_d51fe30272d4_47.principal check_d51fe30272d4_47.act = .yes ∧
    partnerStatus check_d51fe30272d4_47 e = .yes ∧ e.recorded check_d51fe30272d4_47.act = .yes :=
  seen_iff check_d51fe30272d4_47 e
example : tests check_d51fe30272d4_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第十九条（节选）　市场主体简化注册登记手续的具体办法由市市场监管部门制定并向社会公布。
办理事项与权限核对
-/
def check_f5a18c8da102_19 : Rule :=
  ⟨"市场主体简化注册登记手续的具体办法", "市市场监管部门", none, "制定并向社会公布", false⟩
theorem rule_f5a18c8da102_19 (e : Evidence) :
    review check_f5a18c8da102_19 e = seen check_f5a18c8da102_19 ↔
    e.scope check_f5a18c8da102_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f5a18c8da102_19.principal = .yes ∧ e.competent check_f5a18c8da102_19.principal check_f5a18c8da102_19.act = .yes ∧
    partnerStatus check_f5a18c8da102_19 e = .yes ∧ e.recorded check_f5a18c8da102_19.act = .yes :=
  seen_iff check_f5a18c8da102_19 e
example : tests check_f5a18c8da102_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第五十七条（节选）　具体办法由市人民政府制定并向社会公布。
办理事项与权限核对
-/
def check_f5a18c8da102_57 : Rule :=
  ⟨"具体办法", "市人民政府", none, "制定并向社会公布", false⟩
theorem rule_f5a18c8da102_57 (e : Evidence) :
    review check_f5a18c8da102_57 e = seen check_f5a18c8da102_57 ↔
    e.scope check_f5a18c8da102_57.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f5a18c8da102_57.principal = .yes ∧ e.competent check_f5a18c8da102_57.principal check_f5a18c8da102_57.act = .yes ∧
    partnerStatus check_f5a18c8da102_57 e = .yes ∧ e.recorded check_f5a18c8da102_57.act = .yes :=
  seen_iff check_f5a18c8da102_57 e
example : tests check_f5a18c8da102_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第二十五条（节选）　公共汽车客运线路特许经营的期限为四至八年，由道路运输管理机构根据经营企业的客运车辆状况、客运车辆行驶里程等因素具体确定。
办理事项与权限核对
-/
def check_e8bbcef12b25_25 : Rule :=
  ⟨"公共汽车客运线路特许经营的期限为四至八年，", "道路运输管理机构", none, "根据经营企业的客运车辆状况、客运车辆行驶里程等因素具体确定", false⟩
theorem rule_e8bbcef12b25_25 (e : Evidence) :
    review check_e8bbcef12b25_25 e = seen check_e8bbcef12b25_25 ↔
    e.scope check_e8bbcef12b25_25.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e8bbcef12b25_25.principal = .yes ∧ e.competent check_e8bbcef12b25_25.principal check_e8bbcef12b25_25.act = .yes ∧
    partnerStatus check_e8bbcef12b25_25 e = .yes ∧ e.recorded check_e8bbcef12b25_25.act = .yes :=
  seen_iff check_e8bbcef12b25_25 e
example : tests check_e8bbcef12b25_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第四十条（节选）　市人民代表大会常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明，由分组会议进行初步审议。
办理事项与权限核对
-/
def check_6e1533977beb_40 : Rule :=
  ⟨"市人民代表大会常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明，", "分组会议", none, "进行初步审议", false⟩
theorem rule_6e1533977beb_40 (e : Evidence) :
    review check_6e1533977beb_40 e = seen check_6e1533977beb_40 ↔
    e.scope check_6e1533977beb_40.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6e1533977beb_40.principal = .yes ∧ e.competent check_6e1533977beb_40.principal check_6e1533977beb_40.act = .yes ∧
    partnerStatus check_6e1533977beb_40 e = .yes ∧ e.recorded check_6e1533977beb_40.act = .yes :=
  seen_iff check_6e1533977beb_40 e
example : tests check_6e1533977beb_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第十五条（节选）　涉及重要历史文化遗产保护和生态管控区的镇的名单，由市人民政府确定。
办理事项与权限核对
-/
def check_be7bfb6ca5d0_15 : Rule :=
  ⟨"涉及重要历史文化遗产保护和生态管控区的镇的名单，", "市人民政府", none, "确定", false⟩
theorem rule_be7bfb6ca5d0_15 (e : Evidence) :
    review check_be7bfb6ca5d0_15 e = seen check_be7bfb6ca5d0_15 ↔
    e.scope check_be7bfb6ca5d0_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_be7bfb6ca5d0_15.principal = .yes ∧ e.competent check_be7bfb6ca5d0_15.principal check_be7bfb6ca5d0_15.act = .yes ∧
    partnerStatus check_be7bfb6ca5d0_15 e = .yes ∧ e.recorded check_be7bfb6ca5d0_15.act = .yes :=
  seen_iff check_be7bfb6ca5d0_15 e
example : tests check_be7bfb6ca5d0_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第四十二条（节选）　高排放非道路移动机械的认定标准由市生态环境主管部门会同有关部门制定。
会同办理事项与权限核对
-/
def check_01c5111672d9_42 : Rule :=
  ⟨"高排放非道路移动机械的认定标准", "市生态环境主管部门", some "有关部门", "制定", false⟩
theorem rule_01c5111672d9_42 (e : Evidence) :
    review check_01c5111672d9_42 e = seen check_01c5111672d9_42 ↔
    e.scope check_01c5111672d9_42.context = .yes ∧ e.linked = .yes ∧
    e.actor check_01c5111672d9_42.principal = .yes ∧ e.competent check_01c5111672d9_42.principal check_01c5111672d9_42.act = .yes ∧
    partnerStatus check_01c5111672d9_42 e = .yes ∧ e.recorded check_01c5111672d9_42.act = .yes :=
  seen_iff check_01c5111672d9_42 e
example : tests check_01c5111672d9_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第十四条（节选）　行政检查组织实施和监督管理的具体办法，由市人民政府制定。
办理事项与权限核对
-/
def check_e4b13ef22c8d_14 : Rule :=
  ⟨"行政检查组织实施和监督管理的具体办法，", "市人民政府", none, "制定", false⟩
theorem rule_e4b13ef22c8d_14 (e : Evidence) :
    review check_e4b13ef22c8d_14 e = seen check_e4b13ef22c8d_14 ↔
    e.scope check_e4b13ef22c8d_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e4b13ef22c8d_14.principal = .yes ∧ e.competent check_e4b13ef22c8d_14.principal check_e4b13ef22c8d_14.act = .yes ∧
    partnerStatus check_e4b13ef22c8d_14 e = .yes ∧ e.recorded check_e4b13ef22c8d_14.act = .yes :=
  seen_iff check_e4b13ef22c8d_14 e
example : tests check_e4b13ef22c8d_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第二十条（节选）　对涉及多个部门、单位职责范围的，由首接责任部门、单位会同其他部门、单位共同处理。
会同办理事项与权限核对
-/
def check_dc0456dfb0b0_20 : Rule :=
  ⟨"对涉及多个部门、单位职责范围的，", "首接责任部门、单位", some "其他部门、单位", "共同处理", false⟩
theorem rule_dc0456dfb0b0_20 (e : Evidence) :
    review check_dc0456dfb0b0_20 e = seen check_dc0456dfb0b0_20 ↔
    e.scope check_dc0456dfb0b0_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_dc0456dfb0b0_20.principal = .yes ∧ e.competent check_dc0456dfb0b0_20.principal check_dc0456dfb0b0_20.act = .yes ∧
    partnerStatus check_dc0456dfb0b0_20 e = .yes ∧ e.recorded check_dc0456dfb0b0_20.act = .yes :=
  seen_iff check_dc0456dfb0b0_20 e
example : tests check_dc0456dfb0b0_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第十五条（节选）　外商独资企业、私营企业和其他非公有资产占主体的企业专职工会主席的待遇，由上一级工会与企业协商确定。
办理事项与权限核对
-/
def check_bbaa37f8d789_15 : Rule :=
  ⟨"外商独资企业、私营企业和其他非公有资产占主体的企业专职工会主席的待遇，", "上一级工会与企业", none, "协商确定", false⟩
theorem rule_bbaa37f8d789_15 (e : Evidence) :
    review check_bbaa37f8d789_15 e = seen check_bbaa37f8d789_15 ↔
    e.scope check_bbaa37f8d789_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_bbaa37f8d789_15.principal = .yes ∧ e.competent check_bbaa37f8d789_15.principal check_bbaa37f8d789_15.act = .yes ∧
    partnerStatus check_bbaa37f8d789_15 e = .yes ∧ e.recorded check_bbaa37f8d789_15.act = .yes :=
  seen_iff check_bbaa37f8d789_15 e
example : tests check_bbaa37f8d789_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第六条（节选）　科协代表大会闭会期间，由常务委员会领导科协工作。
办理事项与权限核对
-/
def check_0f5af2aa51fa_6 : Rule :=
  ⟨"科协代表大会闭会期间，", "常务委员会", none, "领导科协工作", false⟩
theorem rule_0f5af2aa51fa_6 (e : Evidence) :
    review check_0f5af2aa51fa_6 e = seen check_0f5af2aa51fa_6 ↔
    e.scope check_0f5af2aa51fa_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0f5af2aa51fa_6.principal = .yes ∧ e.competent check_0f5af2aa51fa_6.principal check_0f5af2aa51fa_6.act = .yes ∧
    partnerStatus check_0f5af2aa51fa_6 e = .yes ∧ e.recorded check_0f5af2aa51fa_6.act = .yes :=
  seen_iff check_0f5af2aa51fa_6 e
example : tests check_0f5af2aa51fa_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第八条（节选）　在绿化事业中做出显著成绩的单位和个人，由人民政府给予表彰或者奖励。
办理事项与权限核对
-/
def check_6a51f6bb66ea_8 : Rule :=
  ⟨"在绿化事业中做出显著成绩的单位和个人，", "人民政府", none, "给予表彰或者奖励", false⟩
theorem rule_6a51f6bb66ea_8 (e : Evidence) :
    review check_6a51f6bb66ea_8 e = seen check_6a51f6bb66ea_8 ↔
    e.scope check_6a51f6bb66ea_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6a51f6bb66ea_8.principal = .yes ∧ e.competent check_6a51f6bb66ea_8.principal check_6a51f6bb66ea_8.act = .yes ∧
    partnerStatus check_6a51f6bb66ea_8 e = .yes ∧ e.recorded check_6a51f6bb66ea_8.act = .yes :=
  seen_iff check_6a51f6bb66ea_8 e
example : tests check_6a51f6bb66ea_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
