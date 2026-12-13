import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第七十三条（节选）　选举和表决结果由大会执行主席当场宣布。
办理事项与权限核对
-/
def check_98c09cfc92aa_73 : Rule :=
  ⟨"选举和表决结果", "大会", none, "执行主席当场宣布", false⟩
theorem rule_98c09cfc92aa_73 (e : Evidence) :
    review check_98c09cfc92aa_73 e = seen check_98c09cfc92aa_73 ↔
    e.scope check_98c09cfc92aa_73.context = .yes ∧ e.linked = .yes ∧
    e.actor check_98c09cfc92aa_73.principal = .yes ∧ e.competent check_98c09cfc92aa_73.principal check_98c09cfc92aa_73.act = .yes ∧
    partnerStatus check_98c09cfc92aa_73 e = .yes ∧ e.recorded check_98c09cfc92aa_73.act = .yes :=
  seen_iff check_98c09cfc92aa_73 e
example : tests check_98c09cfc92aa_73 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第二十九条（节选）　企业方协商代表，由区域、行业企业代表组织选派并经公示后确定。
办理事项与权限核对
-/
def check_4b1ba96c0783_29 : Rule :=
  ⟨"企业方协商代表，", "区域、行业企业代表", none, "组织选派并经公示后确定", false⟩
theorem rule_4b1ba96c0783_29 (e : Evidence) :
    review check_4b1ba96c0783_29 e = seen check_4b1ba96c0783_29 ↔
    e.scope check_4b1ba96c0783_29.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4b1ba96c0783_29.principal = .yes ∧ e.competent check_4b1ba96c0783_29.principal check_4b1ba96c0783_29.act = .yes ∧
    partnerStatus check_4b1ba96c0783_29 e = .yes ∧ e.recorded check_4b1ba96c0783_29.act = .yes :=
  seen_iff check_4b1ba96c0783_29 e
example : tests check_4b1ba96c0783_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第八十九条（节选）　民办养老机构是指由企业事业单位、社会团体和个人依法投资设立并运营的养老机构。
办理事项与权限核对
-/
def check_452161a4cf5b_89 : Rule :=
  ⟨"民办养老机构是指", "企业事业单位、社会团体和个人", none, "依法投资设立并运营的养老机构", false⟩
theorem rule_452161a4cf5b_89 (e : Evidence) :
    review check_452161a4cf5b_89 e = seen check_452161a4cf5b_89 ↔
    e.scope check_452161a4cf5b_89.context = .yes ∧ e.linked = .yes ∧
    e.actor check_452161a4cf5b_89.principal = .yes ∧ e.competent check_452161a4cf5b_89.principal check_452161a4cf5b_89.act = .yes ∧
    partnerStatus check_452161a4cf5b_89 e = .yes ∧ e.recorded check_452161a4cf5b_89.act = .yes :=
  seen_iff check_452161a4cf5b_89 e
example : tests check_452161a4cf5b_89 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第三十条（节选）　因保护古树名木大树对有关单位或者个人造成财产损失的，由县级人民政府给予补偿。
办理事项与权限核对
-/
def check_e79eae5b1b8a_30 : Rule :=
  ⟨"因保护古树名木大树对有关单位或者个人造成财产损失的，", "县级人民政府", none, "给予补偿", false⟩
theorem rule_e79eae5b1b8a_30 (e : Evidence) :
    review check_e79eae5b1b8a_30 e = seen check_e79eae5b1b8a_30 ↔
    e.scope check_e79eae5b1b8a_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e79eae5b1b8a_30.principal = .yes ∧ e.competent check_e79eae5b1b8a_30.principal check_e79eae5b1b8a_30.act = .yes ∧
    partnerStatus check_e79eae5b1b8a_30 e = .yes ∧ e.recorded check_e79eae5b1b8a_30.act = .yes :=
  seen_iff check_e79eae5b1b8a_30 e
example : tests check_e79eae5b1b8a_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第三条（节选）　省人民代表大会的代表，由设区的市、自治州的人民代表大会选举。
办理事项与权限核对
-/
def check_e5d95655f0a8_3 : Rule :=
  ⟨"省人民代表大会的代表，", "设区的市、自治州的人民代表大会", none, "选举", false⟩
theorem rule_e5d95655f0a8_3 (e : Evidence) :
    review check_e5d95655f0a8_3 e = seen check_e5d95655f0a8_3 ↔
    e.scope check_e5d95655f0a8_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e5d95655f0a8_3.principal = .yes ∧ e.competent check_e5d95655f0a8_3.principal check_e5d95655f0a8_3.act = .yes ∧
    partnerStatus check_e5d95655f0a8_3 e = .yes ∧ e.recorded check_e5d95655f0a8_3.act = .yes :=
  seen_iff check_e5d95655f0a8_3 e
example : tests check_e5d95655f0a8_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第九条（节选）　县级选举委员会设主任1人，副主任1至3人，委员11至13人，由本级人民代表大会常务委员会任命。
办理事项与权限核对
-/
def check_e5d95655f0a8_9 : Rule :=
  ⟨"县级选举委员会设主任1人，副主任1至3人，委员11至13人，", "本级人民代表大会常务委员会", none, "任命", false⟩
theorem rule_e5d95655f0a8_9 (e : Evidence) :
    review check_e5d95655f0a8_9 e = seen check_e5d95655f0a8_9 ↔
    e.scope check_e5d95655f0a8_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e5d95655f0a8_9.principal = .yes ∧ e.competent check_e5d95655f0a8_9.principal check_e5d95655f0a8_9.act = .yes ∧
    partnerStatus check_e5d95655f0a8_9 e = .yes ∧ e.recorded check_e5d95655f0a8_9.act = .yes :=
  seen_iff check_e5d95655f0a8_9 e
example : tests check_e5d95655f0a8_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第八条（节选）　各级监察委员会副主任、委员，由本级监察委员会主任提请本级人大常委会任免。
办理事项与权限核对
-/
def check_9cd7689d1c35_8 : Rule :=
  ⟨"各级监察委员会副主任、委员，", "本级监察委员会主任", none, "提请本级人大常委会任免", false⟩
theorem rule_9cd7689d1c35_8 (e : Evidence) :
    review check_9cd7689d1c35_8 e = seen check_9cd7689d1c35_8 ↔
    e.scope check_9cd7689d1c35_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9cd7689d1c35_8.principal = .yes ∧ e.competent check_9cd7689d1c35_8.principal check_9cd7689d1c35_8.act = .yes ∧
    partnerStatus check_9cd7689d1c35_8 e = .yes ∧ e.recorded check_9cd7689d1c35_8.act = .yes :=
  seen_iff check_9cd7689d1c35_8 e
example : tests check_9cd7689d1c35_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第十五条（节选）　在人民代表大会闭会期间，各级监察委员会副主任、委员，需要撤销职务的，由本级监察委员会主任提请本级人大常委会决定。
办理事项与权限核对
-/
def check_9cd7689d1c35_15 : Rule :=
  ⟨"在人民代表大会闭会期间，各级监察委员会副主任、委员，需要撤销职务的，", "本级监察委员会主任", none, "提请本级人大常委会决定", false⟩
theorem rule_9cd7689d1c35_15 (e : Evidence) :
    review check_9cd7689d1c35_15 e = seen check_9cd7689d1c35_15 ↔
    e.scope check_9cd7689d1c35_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9cd7689d1c35_15.principal = .yes ∧ e.competent check_9cd7689d1c35_15.principal check_9cd7689d1c35_15.act = .yes ∧
    partnerStatus check_9cd7689d1c35_15 e = .yes ∧ e.recorded check_9cd7689d1c35_15.act = .yes :=
  seen_iff check_9cd7689d1c35_15 e
example : tests check_9cd7689d1c35_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第二十六条（节选）　分布在风景名胜区或者其他类型保护区内的地质遗迹，由原管理机构负责管理，并接受同级人民政府国土资源行政主管部门的监督、检查和业务指导。
办理事项与权限核对
-/
def check_fcf593e694bf_26 : Rule :=
  ⟨"分布在风景名胜区或者其他类型保护区内的地质遗迹，", "原管理机构", none, "负责管理，并接受同级人民政府国土资源行政主管部门的监督、检查和业务指导", false⟩
theorem rule_fcf593e694bf_26 (e : Evidence) :
    review check_fcf593e694bf_26 e = seen check_fcf593e694bf_26 ↔
    e.scope check_fcf593e694bf_26.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fcf593e694bf_26.principal = .yes ∧ e.competent check_fcf593e694bf_26.principal check_fcf593e694bf_26.act = .yes ∧
    partnerStatus check_fcf593e694bf_26 e = .yes ∧ e.recorded check_fcf593e694bf_26.act = .yes :=
  seen_iff check_fcf593e694bf_26 e
example : tests check_fcf593e694bf_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第六条（节选）　规划区的具体范围由有关人民政府在组织编制的城市总体规划、镇总体规划、乡规划和村寨规划中划定。
办理事项与权限核对
-/
def check_92bb440979f4_6 : Rule :=
  ⟨"规划区的具体范围", "有关人民政府在组织", none, "编制的城市总体规划、镇总体规划、乡规划和村寨规划中划定", false⟩
theorem rule_92bb440979f4_6 (e : Evidence) :
    review check_92bb440979f4_6 e = seen check_92bb440979f4_6 ↔
    e.scope check_92bb440979f4_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_92bb440979f4_6.principal = .yes ∧ e.competent check_92bb440979f4_6.principal check_92bb440979f4_6.act = .yes ∧
    partnerStatus check_92bb440979f4_6 e = .yes ∧ e.recorded check_92bb440979f4_6.act = .yes :=
  seen_iff check_92bb440979f4_6 e
example : tests check_92bb440979f4_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第六十三条（节选）　定点扶贫和对口帮扶资金由帮扶单位根据帮扶对象的实际需要确定用途。
办理事项与权限核对
-/
def check_fbfe4831ebdb_63 : Rule :=
  ⟨"定点扶贫和对口帮扶资金", "帮扶单位", none, "根据帮扶对象的实际需要确定用途", false⟩
theorem rule_fbfe4831ebdb_63 (e : Evidence) :
    review check_fbfe4831ebdb_63 e = seen check_fbfe4831ebdb_63 ↔
    e.scope check_fbfe4831ebdb_63.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fbfe4831ebdb_63.principal = .yes ∧ e.competent check_fbfe4831ebdb_63.principal check_fbfe4831ebdb_63.act = .yes ∧
    partnerStatus check_fbfe4831ebdb_63 e = .yes ∧ e.recorded check_fbfe4831ebdb_63.act = .yes :=
  seen_iff check_fbfe4831ebdb_63 e
example : tests check_fbfe4831ebdb_63 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第二条（节选）　地方各级人民代表大会代表的代表证，由本级人民代表大会按照统一的式样制发。
办理事项与权限核对
-/
def check_e614d2d8eabb_2 : Rule :=
  ⟨"地方各级人民代表大会代表的代表证，", "本级人民代表大会", none, "按照统一的式样制发", false⟩
theorem rule_e614d2d8eabb_2 (e : Evidence) :
    review check_e614d2d8eabb_2 e = seen check_e614d2d8eabb_2 ↔
    e.scope check_e614d2d8eabb_2.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e614d2d8eabb_2.principal = .yes ∧ e.competent check_e614d2d8eabb_2.principal check_e614d2d8eabb_2.act = .yes ∧
    partnerStatus check_e614d2d8eabb_2 e = .yes ∧ e.recorded check_e614d2d8eabb_2.act = .yes :=
  seen_iff check_e614d2d8eabb_2 e
example : tests check_e614d2d8eabb_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第七条（节选）　对用工期限短、流动性大等难以按照工资总额缴纳工伤保险费的行业，其缴纳工伤保险费的具体计算办法由省人民政府社会保险行政部门根据实际情况确定。
办理事项与权限核对
-/
def check_7494040a8b7c_7 : Rule :=
  ⟨"对用工期限短、流动性大等难以按照工资总额缴纳工伤保险费的行业，其缴纳工伤保险费的具体计算办法", "省人民政府社会保险行政部门", none, "根据实际情况确定", false⟩
theorem rule_7494040a8b7c_7 (e : Evidence) :
    review check_7494040a8b7c_7 e = seen check_7494040a8b7c_7 ↔
    e.scope check_7494040a8b7c_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7494040a8b7c_7.principal = .yes ∧ e.competent check_7494040a8b7c_7.principal check_7494040a8b7c_7.act = .yes ∧
    partnerStatus check_7494040a8b7c_7 e = .yes ∧ e.recorded check_7494040a8b7c_7.act = .yes :=
  seen_iff check_7494040a8b7c_7 e
example : tests check_7494040a8b7c_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第二十四条（节选）　乡镇广播电视覆盖网的建设和维护经费由政府、集体、个人共同负担。
办理事项与权限核对
-/
def check_375899f30040_24 : Rule :=
  ⟨"乡镇广播电视覆盖网的建设和维护经费", "政府、集体、个人", none, "共同负担", false⟩
theorem rule_375899f30040_24 (e : Evidence) :
    review check_375899f30040_24 e = seen check_375899f30040_24 ↔
    e.scope check_375899f30040_24.context = .yes ∧ e.linked = .yes ∧
    e.actor check_375899f30040_24.principal = .yes ∧ e.competent check_375899f30040_24.principal check_375899f30040_24.act = .yes ∧
    partnerStatus check_375899f30040_24 e = .yes ∧ e.recorded check_375899f30040_24.act = .yes :=
  seen_iff check_375899f30040_24 e
example : tests check_375899f30040_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第四十七条（节选）　已获得文明行为促进工作有关荣誉称号的城市、村镇、单位、家庭、学校和个人，有弄虚作假等行为或者文明水平明显下降的，由授予荣誉称号的单位取消其荣誉称号。
办理事项与权限核对
-/
def check_0b7bbd2bd614_47 : Rule :=
  ⟨"已获得文明行为促进工作有关荣誉称号的城市、村镇、单位、家庭、学校和个人，有弄虚作假等行为或者文明水平明显下降的，", "授予荣誉称号的单位", none, "取消其荣誉称号", false⟩
theorem rule_0b7bbd2bd614_47 (e : Evidence) :
    review check_0b7bbd2bd614_47 e = seen check_0b7bbd2bd614_47 ↔
    e.scope check_0b7bbd2bd614_47.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0b7bbd2bd614_47.principal = .yes ∧ e.competent check_0b7bbd2bd614_47.principal check_0b7bbd2bd614_47.act = .yes ∧
    partnerStatus check_0b7bbd2bd614_47 e = .yes ∧ e.recorded check_0b7bbd2bd614_47.act = .yes :=
  seen_iff check_0b7bbd2bd614_47 e
example : tests check_0b7bbd2bd614_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第七条（节选）　在森林公园保护、管理等方面成绩突出的单位和个人，由县级以上人民政府给予表彰或者奖励。
办理事项与权限核对
-/
def check_3449659e2555_7 : Rule :=
  ⟨"在森林公园保护、管理等方面成绩突出的单位和个人，", "县级以上人民政府", none, "给予表彰或者奖励", false⟩
theorem rule_3449659e2555_7 (e : Evidence) :
    review check_3449659e2555_7 e = seen check_3449659e2555_7 ↔
    e.scope check_3449659e2555_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3449659e2555_7.principal = .yes ∧ e.competent check_3449659e2555_7.principal check_3449659e2555_7.act = .yes ∧
    partnerStatus check_3449659e2555_7 e = .yes ∧ e.recorded check_3449659e2555_7.act = .yes :=
  seen_iff check_3449659e2555_7 e
example : tests check_3449659e2555_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第八条（节选）　经营性水利工程和准公益性水利工程的经营性部分的运行管护费用，以及工程改建扩建、除险加固、大修理、更新改造等费用由工程所有者、经营者承担。
办理事项与权限核对
-/
def check_7a1225cc6167_8 : Rule :=
  ⟨"经营性水利工程和准公益性水利工程的经营性部分的运行管护费用，以及工程改建扩建、除险加固、大修理、更新改造等费用", "工程所有者、经营者", none, "承担", false⟩
theorem rule_7a1225cc6167_8 (e : Evidence) :
    review check_7a1225cc6167_8 e = seen check_7a1225cc6167_8 ↔
    e.scope check_7a1225cc6167_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7a1225cc6167_8.principal = .yes ∧ e.competent check_7a1225cc6167_8.principal check_7a1225cc6167_8.act = .yes ∧
    partnerStatus check_7a1225cc6167_8 e = .yes ∧ e.recorded check_7a1225cc6167_8.act = .yes :=
  seen_iff check_7a1225cc6167_8 e
example : tests check_7a1225cc6167_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第三十二条（节选）　港口经营性收费依法实行政府指导价或者政府定价的，收费项目及标准由省人民政府交通运输主管部门会同价格主管部门制定。
会同办理事项与权限核对
-/
def check_0b4121f8d584_32 : Rule :=
  ⟨"港口经营性收费依法实行政府指导价或者政府定价的，收费项目及标准", "省人民政府交通运输主管部门", some "价格主管部门", "制定", false⟩
theorem rule_0b4121f8d584_32 (e : Evidence) :
    review check_0b4121f8d584_32 e = seen check_0b4121f8d584_32 ↔
    e.scope check_0b4121f8d584_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0b4121f8d584_32.principal = .yes ∧ e.competent check_0b4121f8d584_32.principal check_0b4121f8d584_32.act = .yes ∧
    partnerStatus check_0b4121f8d584_32 e = .yes ∧ e.recorded check_0b4121f8d584_32.act = .yes :=
  seen_iff check_0b4121f8d584_32 e
example : tests check_0b4121f8d584_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《贵州省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a53a2ec840502
原文节选
第七条（节选）　宣誓仪式由省监察委员会、省高级人民法院、省人民检察院分别组织。
办理事项与权限核对
-/
def check_35c3f41f8056_7 : Rule :=
  ⟨"宣誓仪式", "省监察委员会、省高级人民法院、省人民检察院", none, "分别组织", false⟩
theorem rule_35c3f41f8056_7 (e : Evidence) :
    review check_35c3f41f8056_7 e = seen check_35c3f41f8056_7 ↔
    e.scope check_35c3f41f8056_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_35c3f41f8056_7.principal = .yes ∧ e.competent check_35c3f41f8056_7.principal check_35c3f41f8056_7.act = .yes ∧
    partnerStatus check_35c3f41f8056_7 e = .yes ∧ e.recorded check_35c3f41f8056_7.act = .yes :=
  seen_iff check_35c3f41f8056_7 e
example : tests check_35c3f41f8056_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第四十条（节选）　年综合能源消费总量三千吨以上不满五千吨标准煤的用能单位，由县级人民政府节能主管部门会同县级有关部门比照重点用能单位进行管理。
会同办理事项与权限核对
-/
def check_ff441e9bcb99_40 : Rule :=
  ⟨"年综合能源消费总量三千吨以上不满五千吨标准煤的用能单位，", "县级人民政府节能主管部门", some "县级有关部门比照重点用能单位", "进行管理", false⟩
theorem rule_ff441e9bcb99_40 (e : Evidence) :
    review check_ff441e9bcb99_40 e = seen check_ff441e9bcb99_40 ↔
    e.scope check_ff441e9bcb99_40.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ff441e9bcb99_40.principal = .yes ∧ e.competent check_ff441e9bcb99_40.principal check_ff441e9bcb99_40.act = .yes ∧
    partnerStatus check_ff441e9bcb99_40 e = .yes ∧ e.recorded check_ff441e9bcb99_40.act = .yes :=
  seen_iff check_ff441e9bcb99_40 e
example : tests check_ff441e9bcb99_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第八条（节选）　在防震减灾工作中取得显著成绩或者做出突出贡献的单位或者个人，由县级以上人民政府给予表彰奖励。
办理事项与权限核对
-/
def check_b1002372d816_8 : Rule :=
  ⟨"在防震减灾工作中取得显著成绩或者做出突出贡献的单位或者个人，", "县级以上人民政府", none, "给予表彰奖励", false⟩
theorem rule_b1002372d816_8 (e : Evidence) :
    review check_b1002372d816_8 e = seen check_b1002372d816_8 ↔
    e.scope check_b1002372d816_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b1002372d816_8.principal = .yes ∧ e.competent check_b1002372d816_8.principal check_b1002372d816_8.act = .yes ∧
    partnerStatus check_b1002372d816_8 e = .yes ∧ e.recorded check_b1002372d816_8.act = .yes :=
  seen_iff check_b1002372d816_8 e
example : tests check_b1002372d816_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
