import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第十三条（节选）　高等学校学生的义务植树劳动，由市教育行政主管部门按照市人民政府义务植树主管部门的安排统一组织。
办理事项与权限核对
-/
def check_89eb8488d368_13 : Rule :=
  ⟨"高等学校学生的义务植树劳动，", "市教育行政主管部门", none, "按照市人民政府义务植树主管部门的安排统一组织", false⟩
theorem rule_89eb8488d368_13 (e : Evidence) :
    review check_89eb8488d368_13 e = seen check_89eb8488d368_13 ↔
    e.scope check_89eb8488d368_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_89eb8488d368_13.principal = .yes ∧ e.competent check_89eb8488d368_13.principal check_89eb8488d368_13.act = .yes ∧
    partnerStatus check_89eb8488d368_13 e = .yes ∧ e.recorded check_89eb8488d368_13.act = .yes :=
  seen_iff check_89eb8488d368_13 e
example : tests check_89eb8488d368_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第十四条（节选）　农民的义务植树劳动，由村民委员会按照区、县人民政府义务植树主管部门和乡、镇人民政府下达的任务统一组织。
办理事项与权限核对
-/
def check_89eb8488d368_14 : Rule :=
  ⟨"农民的义务植树劳动，", "村民委员会", none, "按照区、县人民政府义务植树主管部门和乡、镇人民政府下达的任务统一组织", false⟩
theorem rule_89eb8488d368_14 (e : Evidence) :
    review check_89eb8488d368_14 e = seen check_89eb8488d368_14 ↔
    e.scope check_89eb8488d368_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_89eb8488d368_14.principal = .yes ∧ e.competent check_89eb8488d368_14.principal check_89eb8488d368_14.act = .yes ∧
    partnerStatus check_89eb8488d368_14 e = .yes ∧ e.recorded check_89eb8488d368_14.act = .yes :=
  seen_iff check_89eb8488d368_14 e
example : tests check_89eb8488d368_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文节选
第十八条（节选）　乡、民族乡、镇的人民代表大会代表向本级人民代表大会提出的对各方面工作的建议、批评和意见，由本级人民代表大会主席团交有关机关和组织研究办理并负责答复。
办理事项与权限核对
-/
def check_97138df545c7_18 : Rule :=
  ⟨"乡、民族乡、镇的人民代表大会代表向本级人民代表大会提出的对各方面工作的建议、批评和意见，", "本级人民代表大会主席团交有关机关和组织", none, "研究办理并负责答复", false⟩
theorem rule_97138df545c7_18 (e : Evidence) :
    review check_97138df545c7_18 e = seen check_97138df545c7_18 ↔
    e.scope check_97138df545c7_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_97138df545c7_18.principal = .yes ∧ e.competent check_97138df545c7_18.principal check_97138df545c7_18.act = .yes ∧
    partnerStatus check_97138df545c7_18 e = .yes ∧ e.recorded check_97138df545c7_18.act = .yes :=
  seen_iff check_97138df545c7_18 e
example : tests check_97138df545c7_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第四十三条（节选）　职务科技成果转化后，由科技成果完成单位对完成、转化该项科技成果做出重要贡献的人员给予奖励和报酬。
办理事项与权限核对
-/
def check_78f151ec4977_43 : Rule :=
  ⟨"职务科技成果转化后，", "科技成果完成单位对完成、转化该项科技成果做出重要贡献的人员", none, "给予奖励和报酬", false⟩
theorem rule_78f151ec4977_43 (e : Evidence) :
    review check_78f151ec4977_43 e = seen check_78f151ec4977_43 ↔
    e.scope check_78f151ec4977_43.context = .yes ∧ e.linked = .yes ∧
    e.actor check_78f151ec4977_43.principal = .yes ∧ e.competent check_78f151ec4977_43.principal check_78f151ec4977_43.act = .yes ∧
    partnerStatus check_78f151ec4977_43 e = .yes ∧ e.recorded check_78f151ec4977_43.act = .yes :=
  seen_iff check_78f151ec4977_43 e
example : tests check_78f151ec4977_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第五条（节选）　市人大常委会任免市监察委员会副主任、委员，由市监察委员会主任提名。
办理事项与权限核对
-/
def check_989fe93b7488_5 : Rule :=
  ⟨"市人大常委会任免市监察委员会副主任、委员，", "市监察委员会主任", none, "提名", false⟩
theorem rule_989fe93b7488_5 (e : Evidence) :
    review check_989fe93b7488_5 e = seen check_989fe93b7488_5 ↔
    e.scope check_989fe93b7488_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_989fe93b7488_5.principal = .yes ∧ e.competent check_989fe93b7488_5.principal check_989fe93b7488_5.act = .yes ∧
    partnerStatus check_989fe93b7488_5 e = .yes ∧ e.recorded check_989fe93b7488_5.act = .yes :=
  seen_iff check_989fe93b7488_5 e
example : tests check_989fe93b7488_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第十七条（节选）　具体控制范围和要求，由规划、市容园林等行政管理部门共同制定。
办理事项与权限核对
-/
def check_f36e820925ef_17 : Rule :=
  ⟨"具体控制范围和要求，", "规划、市容园林等行政管理部门", none, "共同制定", false⟩
theorem rule_f36e820925ef_17 (e : Evidence) :
    review check_f36e820925ef_17 e = seen check_f36e820925ef_17 ↔
    e.scope check_f36e820925ef_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f36e820925ef_17.principal = .yes ∧ e.competent check_f36e820925ef_17.principal check_f36e820925ef_17.act = .yes ∧
    partnerStatus check_f36e820925ef_17 e = .yes ∧ e.recorded check_f36e820925ef_17.act = .yes :=
  seen_iff check_f36e820925ef_17 e
example : tests check_f36e820925ef_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第四十七条（节选）　利用企业厂房、商业设施和学校兴办养老机构，由市和所在地区人民政府给予建设补贴，并给予公共服务方面的政策支持。
办理事项与权限核对
-/
def check_c1f051990a50_47 : Rule :=
  ⟨"利用企业厂房、商业设施和学校兴办养老机构，", "市和所在地区人民政府", none, "给予建设补贴，并给予公共服务方面的政策支持", false⟩
theorem rule_c1f051990a50_47 (e : Evidence) :
    review check_c1f051990a50_47 e = seen check_c1f051990a50_47 ↔
    e.scope check_c1f051990a50_47.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c1f051990a50_47.principal = .yes ∧ e.competent check_c1f051990a50_47.principal check_c1f051990a50_47.act = .yes ∧
    partnerStatus check_c1f051990a50_47 e = .yes ∧ e.recorded check_c1f051990a50_47.act = .yes :=
  seen_iff check_c1f051990a50_47 e
example : tests check_c1f051990a50_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文节选
第五十八条（节选）　具体办法由市财政部门会同有关部门根据国家有关规定和我市实际制定。
会同办理事项与权限核对
-/
def check_1be1187dbca8_58 : Rule :=
  ⟨"具体办法", "市财政部门", some "有关部门", "根据国家有关规定和我市实际制定", false⟩
theorem rule_1be1187dbca8_58 (e : Evidence) :
    review check_1be1187dbca8_58 e = seen check_1be1187dbca8_58 ↔
    e.scope check_1be1187dbca8_58.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1be1187dbca8_58.principal = .yes ∧ e.competent check_1be1187dbca8_58.principal check_1be1187dbca8_58.act = .yes ∧
    partnerStatus check_1be1187dbca8_58 e = .yes ∧ e.recorded check_1be1187dbca8_58.act = .yes :=
  seen_iff check_1be1187dbca8_58 e
example : tests check_1be1187dbca8_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第二十二条（节选）　鉴定费用由医患双方当事人按照责任比例承担。
办理事项与权限核对
-/
def check_d66391822e46_22 : Rule :=
  ⟨"鉴定费用", "医患双方当事人", none, "按照责任比例承担", false⟩
theorem rule_d66391822e46_22 (e : Evidence) :
    review check_d66391822e46_22 e = seen check_d66391822e46_22 ↔
    e.scope check_d66391822e46_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d66391822e46_22.principal = .yes ∧ e.competent check_d66391822e46_22.principal check_d66391822e46_22.act = .yes ∧
    partnerStatus check_d66391822e46_22 e = .yes ∧ e.recorded check_d66391822e46_22.act = .yes :=
  seen_iff check_d66391822e46_22 e
example : tests check_d66391822e46_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第四十六条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会会议的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
办理事项与权限核对
-/
def check_2f5eb3d9452c_46 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，", "法制委员会", none, "根据常务委员会会议的审议意见进行审议、修改，提出地方性法规解释草案表决稿", false⟩
theorem rule_2f5eb3d9452c_46 (e : Evidence) :
    review check_2f5eb3d9452c_46 e = seen check_2f5eb3d9452c_46 ↔
    e.scope check_2f5eb3d9452c_46.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2f5eb3d9452c_46.principal = .yes ∧ e.competent check_2f5eb3d9452c_46.principal check_2f5eb3d9452c_46.act = .yes ∧
    partnerStatus check_2f5eb3d9452c_46 e = .yes ∧ e.recorded check_2f5eb3d9452c_46.act = .yes :=
  seen_iff check_2f5eb3d9452c_46 e
example : tests check_2f5eb3d9452c_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第六条（节选）　保护道路设施做出显著成绩的单位和个人，由城市道路管理部门给予表彰和奖励。
办理事项与权限核对
-/
def check_8bb03f697d33_6 : Rule :=
  ⟨"保护道路设施做出显著成绩的单位和个人，", "城市道路管理部门", none, "给予表彰和奖励", false⟩
theorem rule_8bb03f697d33_6 (e : Evidence) :
    review check_8bb03f697d33_6 e = seen check_8bb03f697d33_6 ↔
    e.scope check_8bb03f697d33_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8bb03f697d33_6.principal = .yes ∧ e.competent check_8bb03f697d33_6.principal check_8bb03f697d33_6.act = .yes ∧
    partnerStatus check_8bb03f697d33_6 e = .yes ∧ e.recorded check_8bb03f697d33_6.act = .yes :=
  seen_iff check_8bb03f697d33_6 e
example : tests check_8bb03f697d33_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第十八条（节选）　失业保险金的标准，由市人民政府按照高于城市居民最低生活保障标准和低于本市最低工资标准的水平确定。
办理事项与权限核对
-/
def check_e62550966361_18 : Rule :=
  ⟨"失业保险金的标准，", "市人民政府", none, "按照高于城市居民最低生活保障标准和低于本市最低工资标准的水平确定", false⟩
theorem rule_e62550966361_18 (e : Evidence) :
    review check_e62550966361_18 e = seen check_e62550966361_18 ↔
    e.scope check_e62550966361_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e62550966361_18.principal = .yes ∧ e.competent check_e62550966361_18.principal check_e62550966361_18.act = .yes ∧
    partnerStatus check_e62550966361_18 e = .yes ∧ e.recorded check_e62550966361_18.act = .yes :=
  seen_iff check_e62550966361_18 e
example : tests check_e62550966361_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第三十一条（节选）　举办民办幼儿园，由区教育行政部门依照民办教育法律、法规的有关规定审批许可。
办理事项与权限核对
-/
def check_14e681cbdce0_31 : Rule :=
  ⟨"举办民办幼儿园，", "区教育行政部门", none, "依照民办教育法律、法规的有关规定审批许可", false⟩
theorem rule_14e681cbdce0_31 (e : Evidence) :
    review check_14e681cbdce0_31 e = seen check_14e681cbdce0_31 ↔
    e.scope check_14e681cbdce0_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_14e681cbdce0_31.principal = .yes ∧ e.competent check_14e681cbdce0_31.principal check_14e681cbdce0_31.act = .yes ∧
    partnerStatus check_14e681cbdce0_31 e = .yes ∧ e.recorded check_14e681cbdce0_31.act = .yes :=
  seen_iff check_14e681cbdce0_31 e
example : tests check_14e681cbdce0_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第十六条（节选）　居民委员会按居住状况设若干居民小组，一般十五户至五十户设一个居民小组，小组长由居民小组推选。
办理事项与权限核对
-/
def check_20c636b1e497_16 : Rule :=
  ⟨"居民委员会按居住状况设若干居民小组，一般十五户至五十户设一个居民小组，小组长", "居民小组", none, "推选", false⟩
theorem rule_20c636b1e497_16 (e : Evidence) :
    review check_20c636b1e497_16 e = seen check_20c636b1e497_16 ↔
    e.scope check_20c636b1e497_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_20c636b1e497_16.principal = .yes ∧ e.competent check_20c636b1e497_16.principal check_20c636b1e497_16.act = .yes ∧
    partnerStatus check_20c636b1e497_16 e = .yes ∧ e.recorded check_20c636b1e497_16.act = .yes :=
  seen_iff check_20c636b1e497_16 e
example : tests check_20c636b1e497_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第五十八条（节选）　树木基准价值标准由市人民政府规定。
办理事项与权限核对
-/
def check_99faa2112e8c_58 : Rule :=
  ⟨"树木基准价值标准", "市人民政府", none, "规定", false⟩
theorem rule_99faa2112e8c_58 (e : Evidence) :
    review check_99faa2112e8c_58 e = seen check_99faa2112e8c_58 ↔
    e.scope check_99faa2112e8c_58.context = .yes ∧ e.linked = .yes ∧
    e.actor check_99faa2112e8c_58.principal = .yes ∧ e.competent check_99faa2112e8c_58.principal check_99faa2112e8c_58.act = .yes ∧
    partnerStatus check_99faa2112e8c_58 e = .yes ∧ e.recorded check_99faa2112e8c_58.act = .yes :=
  seen_iff check_99faa2112e8c_58 e
example : tests check_99faa2112e8c_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第二十一条（节选）　在蓄滞洪区安全建设和管理工作中做出显著成绩的单位和个人，由各级人民政府和有关部门给予表彰和奖励。
办理事项与权限核对
-/
def check_0445e0254d69_21 : Rule :=
  ⟨"在蓄滞洪区安全建设和管理工作中做出显著成绩的单位和个人，", "各级人民政府和有关部门", none, "给予表彰和奖励", false⟩
theorem rule_0445e0254d69_21 (e : Evidence) :
    review check_0445e0254d69_21 e = seen check_0445e0254d69_21 ↔
    e.scope check_0445e0254d69_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0445e0254d69_21.principal = .yes ∧ e.competent check_0445e0254d69_21.principal check_0445e0254d69_21.act = .yes ∧
    partnerStatus check_0445e0254d69_21 e = .yes ∧ e.recorded check_0445e0254d69_21.act = .yes :=
  seen_iff check_0445e0254d69_21 e
example : tests check_0445e0254d69_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第十一条（节选）　其他港口基础设施由港口经营人负责维护。
办理事项与权限核对
-/
def check_82fe368a224f_11 : Rule :=
  ⟨"其他港口基础设施", "港口经营人", none, "负责维护", false⟩
theorem rule_82fe368a224f_11 (e : Evidence) :
    review check_82fe368a224f_11 e = seen check_82fe368a224f_11 ↔
    e.scope check_82fe368a224f_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_82fe368a224f_11.principal = .yes ∧ e.competent check_82fe368a224f_11.principal check_82fe368a224f_11.act = .yes ∧
    partnerStatus check_82fe368a224f_11 e = .yes ∧ e.recorded check_82fe368a224f_11.act = .yes :=
  seen_iff check_82fe368a224f_11 e
example : tests check_82fe368a224f_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
