import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第七条（节选）　当地各级人民政府及有关部门应当按照各自的职责，采取有效措施，
依明示要求办理
-/
def check_a52e78b2d8da_7 : Rule := ⟨"当地各级人民政府及有关部门", .instruction, "按照各自的职责", "采取有效措施"⟩
theorem rule_a52e78b2d8da_7 (e : Evidence) :
    review check_a52e78b2d8da_7 e = .missing ↔ gap check_a52e78b2d8da_7 e :=
  gap_iff check_a52e78b2d8da_7 e
example : tests check_a52e78b2d8da_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第三十八条（节选）　县级机构编制、司法行政部门应当根据乡镇和街道综合行政执法的需要，加强基层人员管理，
根据实际情况办理
-/
def check_d04c90d55be5_38 : Rule := ⟨"县级机构编制、司法行政部门", .circumstance, "根据乡镇和街道综合行政执法的需要", "加强基层人员管理"⟩
theorem rule_d04c90d55be5_38 (e : Evidence) :
    review check_d04c90d55be5_38 e = .missing ↔ gap check_d04c90d55be5_38 e :=
  gap_iff check_d04c90d55be5_38 e
example : tests check_d04c90d55be5_38 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第七条（节选）　工会、共青团、妇联、残联等人民团体应当结合各自特点，组织开展全民健身活动。
结合特定情况办理
-/
def check_1924b68527be_7 : Rule := ⟨"工会、共青团、妇联、残联等人民团体", .consider, "结合各自特点", "组织开展全民健身活动"⟩
theorem rule_1924b68527be_7 (e : Evidence) :
    review check_1924b68527be_7 e = .missing ↔ gap check_1924b68527be_7 e :=
  gap_iff check_1924b68527be_7 e
example : tests check_1924b68527be_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第十四条（节选）　各级体育总会、单项体育协会、行业体育协会和体育类民办非企业单位等体育社会组织，应当根据组织章程和各自特点，组织开展全民健身活动。
根据实际情况办理
-/
def check_1924b68527be_14 : Rule := ⟨"各级体育总会、单项体育协会、行业体育协会和体育类民办非企业单位等体育社会组织，", .circumstance, "根据组织章程和各自特点", "组织开展全民健身活动"⟩
theorem rule_1924b68527be_14 (e : Evidence) :
    review check_1924b68527be_14 e = .missing ↔ gap check_1924b68527be_14 e :=
  gap_iff check_1924b68527be_14 e
example : tests check_1924b68527be_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第三十七条（节选）　公路管理机构、公路经营企业应当按照国家和省的公路规划和技术规范，逐步完善和维护公路的机电、监控、收费、信息系统，
依明示要求办理
-/
def check_7a7bb120f123_37 : Rule := ⟨"公路管理机构、公路经营企业", .instruction, "按照国家和省的公路规划和技术规范", "逐步完善和维护公路的机电、监控、收费、信息系统"⟩
theorem rule_7a7bb120f123_37 (e : Evidence) :
    review check_7a7bb120f123_37 e = .missing ↔ gap check_7a7bb120f123_37 e :=
  gap_iff check_7a7bb120f123_37 e
example : tests check_7a7bb120f123_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第十五条（节选）　农村公路建设应当按照档案管理有关规定，收集、整理、保存工程资料，
依明示要求办理
-/
def check_2bc483dbde76_15 : Rule := ⟨"农村公路建设", .instruction, "按照档案管理有关规定", "收集、整理、保存工程资料"⟩
theorem rule_2bc483dbde76_15 (e : Evidence) :
    review check_2bc483dbde76_15 e = .missing ↔ gap check_2bc483dbde76_15 e :=
  gap_iff check_2bc483dbde76_15 e
example : tests check_2bc483dbde76_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第四十六条（节选）　聚居和散居的少数民族应当按照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的规定，参加当地人民代表大会代表的选举。
依明示要求办理
-/
def check_b609e7393bec_46 : Rule := ⟨"聚居和散居的少数民族", .instruction, "按照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的规定", "参加当地人民代表大会代表的选举"⟩
theorem rule_b609e7393bec_46 (e : Evidence) :
    review check_b609e7393bec_46 e = .missing ↔ gap check_b609e7393bec_46 e :=
  gap_iff check_b609e7393bec_46 e
example : tests check_b609e7393bec_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第十三条（节选）　各类学校及其他教育机构、培训机构应当根据学生（学员）身心特点，组织开展以爱国主义、理想信念、社会公德、法律知识、人文素养、心理健康、安全常识等为内容的哲学社会科学普及活动。
根据实际情况办理
-/
def check_1496b6826732_13 : Rule := ⟨"各类学校及其他教育机构、培训机构", .circumstance, "根据学生（学员）身心特点", "组织开展以爱国主义、理想信念、社会公德、法律知识、人文素养、心理健康、安全常识等为内容的哲学社会科学普及活动"⟩
theorem rule_1496b6826732_13 (e : Evidence) :
    review check_1496b6826732_13 e = .missing ↔ gap check_1496b6826732_13 e :=
  gap_iff check_1496b6826732_13 e
example : tests check_1496b6826732_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第十五条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、文学艺术界联合会、作家协会等团体应当结合工作对象的特点，组织开展哲学社会科学普及活动。
结合特定情况办理
-/
def check_1496b6826732_15 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、文学艺术界联合会、作家协会等团体", .consider, "结合工作对象的特点", "组织开展哲学社会科学普及活动"⟩
theorem rule_1496b6826732_15 (e : Evidence) :
    review check_1496b6826732_15 e = .missing ↔ gap check_1496b6826732_15 e :=
  gap_iff check_1496b6826732_15 e
example : tests check_1496b6826732_15 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第十六条（节选）　地方铁路建设单位、勘察设计单位、施工单位、监理单位必须按照国家建设工程质量和安全生产管理的规定，建立健全质量保证和安全保护体系，
依明示要求办理
-/
def check_3e23d8a78fae_16 : Rule := ⟨"地方铁路建设单位、勘察设计单位、施工单位、监理单位", .instruction, "按照国家建设工程质量和安全生产管理的规定", "建立健全质量保证和安全保护体系"⟩
theorem rule_3e23d8a78fae_16 (e : Evidence) :
    review check_3e23d8a78fae_16 e = .missing ↔ gap check_3e23d8a78fae_16 e :=
  gap_iff check_3e23d8a78fae_16 e
example : tests check_3e23d8a78fae_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第二十九条（节选）　市、县、镇人民政府应当根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，
依明示要求办理
-/
def check_65f2c8c814b3_29 : Rule := ⟨"市、县、镇人民政府", .instruction, "根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划", "制定近期建设规划"⟩
theorem rule_65f2c8c814b3_29 (e : Evidence) :
    review check_65f2c8c814b3_29 e = .missing ↔ gap check_65f2c8c814b3_29 e :=
  gap_iff check_65f2c8c814b3_29 e
example : tests check_65f2c8c814b3_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第三十一条（节选）　省、市（州）、县（市）城乡规划主管部门应当依据城镇体系规划、城市总体规划、镇总体规划所确定的各种空间类型分区和事权划分原则，严格实施城乡规划的适建区、限建区、禁建区管理。
依明示要求办理
-/
def check_65f2c8c814b3_31 : Rule := ⟨"省、市（州）、县（市）城乡规划主管部门", .instruction, "依据城镇体系规划、城市总体规划、镇总体规划所确定的各种空间类型分区和事权划分原则", "严格实施城乡规划的适建区、限建区、禁建区管理"⟩
theorem rule_65f2c8c814b3_31 (e : Evidence) :
    review check_65f2c8c814b3_31 e = .missing ↔ gap check_65f2c8c814b3_31 e :=
  gap_iff check_65f2c8c814b3_31 e
example : tests check_65f2c8c814b3_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第五条（节选）　出租汽车客运是城市公共客运的重要组成部分，城市人民政府应当按照有关规定，促进出租汽车客运与其他客运方式协调发展。
依明示要求办理
-/
def check_4f7b9d5e80c3_5 : Rule := ⟨"出租汽车客运是城市公共客运的重要组成部分，城市人民政府", .instruction, "按照有关规定", "促进出租汽车客运与其他客运方式协调发展"⟩
theorem rule_4f7b9d5e80c3_5 (e : Evidence) :
    review check_4f7b9d5e80c3_5 e = .missing ↔ gap check_4f7b9d5e80c3_5 e :=
  gap_iff check_4f7b9d5e80c3_5 e
example : tests check_4f7b9d5e80c3_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第四十三条（节选）　从事城市开发、旧区改建和住宅开发、村镇建设等工作的单位，以及机场、车站、公园、商场、体育场馆等公共设施、场所的经营管理单位，应当按照有关规定，配套建设生活垃圾收集设施。
依明示要求办理
-/
def check_fc175734a1ee_43 : Rule := ⟨"从事城市开发、旧区改建和住宅开发、村镇建设等工作的单位，以及机场、车站、公园、商场、体育场馆等公共设施、场所的经营管理单位，", .instruction, "按照有关规定", "配套建设生活垃圾收集设施"⟩
theorem rule_fc175734a1ee_43 (e : Evidence) :
    review check_fc175734a1ee_43 e = .missing ↔ gap check_fc175734a1ee_43 e :=
  gap_iff check_fc175734a1ee_43 e
example : tests check_fc175734a1ee_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第八十一条（节选）　行政机关、公共企事业单位以及其他数据处理者应当依照法律法规的规定和国家标准的要求，建立健全全流程数据安全管理制度，
依明示要求办理
-/
def check_d64efb7df639_81 : Rule := ⟨"行政机关、公共企事业单位以及其他数据处理者", .instruction, "依照法律法规的规定和国家标准的要求", "建立健全全流程数据安全管理制度"⟩
theorem rule_d64efb7df639_81 (e : Evidence) :
    review check_d64efb7df639_81 e = .missing ↔ gap check_d64efb7df639_81 e :=
  gap_iff check_d64efb7df639_81 e
example : tests check_d64efb7df639_81 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第三十二条（节选）　城市道路应当根据交通规模发展情况，逐步建立、完善交通枢纽。
根据实际情况办理
-/
def check_cf489207f45e_32 : Rule := ⟨"城市道路", .circumstance, "根据交通规模发展情况", "逐步建立、完善交通枢纽"⟩
theorem rule_cf489207f45e_32 (e : Evidence) :
    review check_cf489207f45e_32 e = .missing ↔ gap check_cf489207f45e_32 e :=
  gap_iff check_cf489207f45e_32 e
example : tests check_cf489207f45e_32 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第四十五条（节选）　职业院校、职业技能培训机构应当根据人力资源市场需求，合理调整培训方向、设置培训科目，
根据实际情况办理
-/
def check_e90f7417c287_45 : Rule := ⟨"职业院校、职业技能培训机构", .circumstance, "根据人力资源市场需求", "合理调整培训方向、设置培训科目"⟩
theorem rule_e90f7417c287_45 (e : Evidence) :
    review check_e90f7417c287_45 e = .missing ↔ gap check_e90f7417c287_45 e :=
  gap_iff check_e90f7417c287_45 e
example : tests check_e90f7417c287_45 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第九条（节选）　市（州）、县（市、区）人民政府旅游主管部门应当根据全省旅游发展规划，编制符合本行政区域特点的旅游发展规划和重大旅游项目专项规划，
依明示要求办理
-/
def check_919056f00d1e_9 : Rule := ⟨"市（州）、县（市、区）人民政府旅游主管部门", .instruction, "根据全省旅游发展规划", "编制符合本行政区域特点的旅游发展规划和重大旅游项目专项规划"⟩
theorem rule_919056f00d1e_9 (e : Evidence) :
    review check_919056f00d1e_9 e = .missing ↔ gap check_919056f00d1e_9 e :=
  gap_iff check_919056f00d1e_9 e
example : tests check_919056f00d1e_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第三十条（节选）　机关、企事业单位、社会团体和其他组织应当按照国家有关规定，鼓励职工带薪休假旅游。
依明示要求办理
-/
def check_919056f00d1e_30 : Rule := ⟨"机关、企事业单位、社会团体和其他组织", .instruction, "按照国家有关规定", "鼓励职工带薪休假旅游"⟩
theorem rule_919056f00d1e_30 (e : Evidence) :
    review check_919056f00d1e_30 e = .missing ↔ gap check_919056f00d1e_30 e :=
  gap_iff check_919056f00d1e_30 e
example : tests check_919056f00d1e_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第二十五条（节选）　远湖区的森林采伐应当按照森林法的规定，严格执行采伐限额，
依明示要求办理
-/
def check_bed2be018281_25 : Rule := ⟨"远湖区的森林采伐", .instruction, "按照森林法的规定", "严格执行采伐限额"⟩
theorem rule_bed2be018281_25 (e : Evidence) :
    review check_bed2be018281_25 e = .missing ↔ gap check_bed2be018281_25 e :=
  gap_iff check_bed2be018281_25 e
example : tests check_bed2be018281_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第十四条（节选）　集体林承包经营者应当根据森林防火需要，成立互助联防小组，
根据实际情况办理
-/
def check_016e878c4211_14 : Rule := ⟨"集体林承包经营者", .circumstance, "根据森林防火需要", "成立互助联防小组"⟩
theorem rule_016e878c4211_14 (e : Evidence) :
    review check_016e878c4211_14 e = .missing ↔ gap check_016e878c4211_14 e :=
  gap_iff check_016e878c4211_14 e
example : tests check_016e878c4211_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第二十二条（节选）　森林、林木、林地的经营管理单位和个人应当按照县级以上人民政府林业主管部门的规定，建立森林防火责任制，
依明示要求办理
-/
def check_016e878c4211_22 : Rule := ⟨"森林、林木、林地的经营管理单位和个人", .instruction, "按照县级以上人民政府林业主管部门的规定", "建立森林防火责任制"⟩
theorem rule_016e878c4211_22 (e : Evidence) :
    review check_016e878c4211_22 e = .missing ↔ gap check_016e878c4211_22 e :=
  gap_iff check_016e878c4211_22 e
example : tests check_016e878c4211_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第十四条（节选）　航空运输企业和其他驻机场单位应当按照各自的职责，共同保障机场的安全运营，
依明示要求办理
-/
def check_91b31d7a41ce_14 : Rule := ⟨"航空运输企业和其他驻机场单位", .instruction, "按照各自的职责", "共同保障机场的安全运营"⟩
theorem rule_91b31d7a41ce_14 (e : Evidence) :
    review check_91b31d7a41ce_14 e = .missing ↔ gap check_91b31d7a41ce_14 e :=
  gap_iff check_91b31d7a41ce_14 e
example : tests check_91b31d7a41ce_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第四十八条（节选）　县级以上气象、应急管理、水利、农业农村、自然资源、林业和草原等部门应当根据气象灾害发生的情况，加强对气象因素引发的水旱灾害、地质灾害、森林草原火灾等衍生、次生灾害的联合监测，
根据实际情况办理
-/
def check_fa80754e2ce7_48 : Rule := ⟨"县级以上气象、应急管理、水利、农业农村、自然资源、林业和草原等部门", .circumstance, "根据气象灾害发生的情况", "加强对气象因素引发的水旱灾害、地质灾害、森林草原火灾等衍生、次生灾害的联合监测"⟩
theorem rule_fa80754e2ce7_48 (e : Evidence) :
    review check_fa80754e2ce7_48 e = .missing ↔ gap check_fa80754e2ce7_48 e :=
  gap_iff check_fa80754e2ce7_48 e
example : tests check_fa80754e2ce7_48 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第五条（节选）　发展改革、工业和信息化、国土资源、环境保护、建设规划等有关部门应当按照职责分工，做好气象设施和气象探测环境保护的有关工作。
依明示要求办理
-/
def check_0821c50c221d_5 : Rule := ⟨"发展改革、工业和信息化、国土资源、环境保护、建设规划等有关部门", .instruction, "按照职责分工", "做好气象设施和气象探测环境保护的有关工作"⟩
theorem rule_0821c50c221d_5 (e : Evidence) :
    review check_0821c50c221d_5 e = .missing ↔ gap check_0821c50c221d_5 e :=
  gap_iff check_0821c50c221d_5 e
example : tests check_0821c50c221d_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第十条（节选）　水网建设规划应当根据本地区水资源承载能力、水资源刚性约束要求和经济社会发展布局，坚持节水优先、量水而行，
根据实际情况办理
-/
def check_c24229e3dc52_10 : Rule := ⟨"水网建设规划", .circumstance, "根据本地区水资源承载能力、水资源刚性约束要求和经济社会发展布局", "坚持节水优先、量水而行"⟩
theorem rule_c24229e3dc52_10 (e : Evidence) :
    review check_c24229e3dc52_10 e = .missing ↔ gap check_c24229e3dc52_10 e :=
  gap_iff check_c24229e3dc52_10 e
example : tests check_c24229e3dc52_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第九条（节选）　城市新区开发、旧城改造，应当按照燃气发展规划，配套建设燃气设施。
依明示要求办理
-/
def check_9211ee88d043_9 : Rule := ⟨"城市新区开发、旧城改造，", .instruction, "按照燃气发展规划", "配套建设燃气设施"⟩
theorem rule_9211ee88d043_9 (e : Evidence) :
    review check_9211ee88d043_9 e = .missing ↔ gap check_9211ee88d043_9 e :=
  gap_iff check_9211ee88d043_9 e
example : tests check_9211ee88d043_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第十四条（节选）　新建电力设施项目取得建设项目用地预审及选址意见后，县级以上人民政府电力管理部门应当根据选址情况和电力设施保护的要求，依法划定电力设施保护区，
依明示要求办理
-/
def check_d70b7ebaa6e2_14 : Rule := ⟨"新建电力设施项目取得建设项目用地预审及选址意见后，县级以上人民政府电力管理部门", .instruction, "根据选址情况和电力设施保护的要求", "依法划定电力设施保护区"⟩
theorem rule_d70b7ebaa6e2_14 (e : Evidence) :
    review check_d70b7ebaa6e2_14 e = .missing ↔ gap check_d70b7ebaa6e2_14 e :=
  gap_iff check_d70b7ebaa6e2_14 e
example : tests check_d70b7ebaa6e2_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第八条（节选）　省、市（州）人民政府地质矿产主管部门应当根据本行政区域矿产资源总体规划，组织编制矿产资源开发利用与保护和矿山生态环境保护等专项规划，
依明示要求办理
-/
def check_60f8bc77ca1d_8 : Rule := ⟨"省、市（州）人民政府地质矿产主管部门", .instruction, "根据本行政区域矿产资源总体规划", "组织编制矿产资源开发利用与保护和矿山生态环境保护等专项规划"⟩
theorem rule_60f8bc77ca1d_8 (e : Evidence) :
    review check_60f8bc77ca1d_8 e = .missing ↔ gap check_60f8bc77ca1d_8 e :=
  gap_iff check_60f8bc77ca1d_8 e
example : tests check_60f8bc77ca1d_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第三十九条（节选）　县级以上人民政府应当结合实际，加强粮食收购市场、粮食批发市场建设；
结合特定情况办理
-/
def check_48e77c1b2f4f_39 : Rule := ⟨"县级以上人民政府", .consider, "结合实际", "加强粮食收购市场、粮食批发市场建设"⟩
theorem rule_48e77c1b2f4f_39 (e : Evidence) :
    review check_48e77c1b2f4f_39 e = .missing ↔ gap check_48e77c1b2f4f_39 e :=
  gap_iff check_48e77c1b2f4f_39 e
example : tests check_48e77c1b2f4f_39 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第七条（节选）　各级人民政府、县级以上人民政府统计机构和有关部门应当根据国家有关规定，建立健全统计数据质量责任制，
依明示要求办理
-/
def check_b0296096f321_7 : Rule := ⟨"各级人民政府、县级以上人民政府统计机构和有关部门", .instruction, "根据国家有关规定", "建立健全统计数据质量责任制"⟩
theorem rule_b0296096f321_7 (e : Evidence) :
    review check_b0296096f321_7 e = .missing ↔ gap check_b0296096f321_7 e :=
  gap_iff check_b0296096f321_7 e
example : tests check_b0296096f321_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第三十条（节选）　作为统计调查对象的国家机关、企业事业单位和其他组织应当根据统计任务需要，明确统计工作负责人和统计人员，
根据实际情况办理
-/
def check_b0296096f321_30 : Rule := ⟨"作为统计调查对象的国家机关、企业事业单位和其他组织", .circumstance, "根据统计任务需要", "明确统计工作负责人和统计人员"⟩
theorem rule_b0296096f321_30 (e : Evidence) :
    review check_b0296096f321_30 e = .missing ↔ gap check_b0296096f321_30 e :=
  gap_iff check_b0296096f321_30 e
example : tests check_b0296096f321_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第三十二条（节选）　新建绿色建筑应当按照国家和省有关标准，有效处理雨水的下渗、滞蓄或再利用。
依明示要求办理
-/
def check_f4c0d6af6ef0_32 : Rule := ⟨"新建绿色建筑", .instruction, "按照国家和省有关标准", "有效处理雨水的下渗、滞蓄或再利用"⟩
theorem rule_f4c0d6af6ef0_32 (e : Evidence) :
    review check_f4c0d6af6ef0_32 e = .missing ↔ gap check_f4c0d6af6ef0_32 e :=
  gap_iff check_f4c0d6af6ef0_32 e
example : tests check_f4c0d6af6ef0_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第三条（节选）　实施职业教育应当根据实际需要，实行学历证书、培训证书和职业资格证书制度。
根据实际情况办理
-/
def check_828c7e744b38_3 : Rule := ⟨"实施职业教育", .circumstance, "根据实际需要", "实行学历证书、培训证书和职业资格证书制度"⟩
theorem rule_828c7e744b38_3 (e : Evidence) :
    review check_828c7e744b38_3 e = .missing ↔ gap check_828c7e744b38_3 e :=
  gap_iff check_828c7e744b38_3 e
example : tests check_828c7e744b38_3 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第十六条（节选）　从事药品零售连锁经营活动的企业总部应当按照药品经营质量管理规范的要求，建立健全涵盖企业总部、全部连锁门店和配送中心的药品质量管理体系和统一的药品质量管理制度，
依明示要求办理
-/
def check_2ec210b2fe84_16 : Rule := ⟨"从事药品零售连锁经营活动的企业总部", .instruction, "按照药品经营质量管理规范的要求", "建立健全涵盖企业总部、全部连锁门店和配送中心的药品质量管理体系和统一的药品质量管理制度"⟩
theorem rule_2ec210b2fe84_16 (e : Evidence) :
    review check_2ec210b2fe84_16 e = .missing ↔ gap check_2ec210b2fe84_16 e :=
  gap_iff check_2ec210b2fe84_16 e
example : tests check_2ec210b2fe84_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第十九条（节选）　药品说明书要求冷冻、冷藏储存的药品，药品上市许可持有人、药品生产企业、药品经营企业、医疗机构以及运输、储存受托方应当按照有关规定，使用冷冻、冷藏设施设备运输、储存。
依明示要求办理
-/
def check_2ec210b2fe84_19 : Rule := ⟨"药品说明书要求冷冻、冷藏储存的药品，药品上市许可持有人、药品生产企业、药品经营企业、医疗机构以及运输、储存受托方", .instruction, "按照有关规定", "使用冷冻、冷藏设施设备运输、储存"⟩
theorem rule_2ec210b2fe84_19 (e : Evidence) :
    review check_2ec210b2fe84_19 e = .missing ↔ gap check_2ec210b2fe84_19 e :=
  gap_iff check_2ec210b2fe84_19 e
example : tests check_2ec210b2fe84_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第四十条（节选）　各级行政复议机关和有关行政机关应当按照国家和省的有关规定，及时统计上报行政复议数量和行政赔偿数额，
依明示要求办理
-/
def check_f7e7571aa064_40 : Rule := ⟨"各级行政复议机关和有关行政机关", .instruction, "按照国家和省的有关规定", "及时统计上报行政复议数量和行政赔偿数额"⟩
theorem rule_f7e7571aa064_40 (e : Evidence) :
    review check_f7e7571aa064_40 e = .missing ↔ gap check_f7e7571aa064_40 e :=
  gap_iff check_f7e7571aa064_40 e
example : tests check_f7e7571aa064_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第四十四条（节选）　县级以上人民政府应当按照以地定畜的原则，制定种养循环发展规划，
依明示要求办理
-/
def check_219ff7648ca9_44 : Rule := ⟨"县级以上人民政府", .instruction, "按照以地定畜的原则", "制定种养循环发展规划"⟩
theorem rule_219ff7648ca9_44 (e : Evidence) :
    review check_219ff7648ca9_44 e = .missing ↔ gap check_219ff7648ca9_44 e :=
  gap_iff check_219ff7648ca9_44 e
example : tests check_219ff7648ca9_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第十六条（节选）　客运车辆应当按照国家的规定，设置客运标志牌。
依明示要求办理
-/
def check_116a26f32e0c_16 : Rule := ⟨"客运车辆", .instruction, "按照国家的规定", "设置客运标志牌"⟩
theorem rule_116a26f32e0c_16 (e : Evidence) :
    review check_116a26f32e0c_16 e = .missing ↔ gap check_116a26f32e0c_16 e :=
  gap_iff check_116a26f32e0c_16 e
example : tests check_116a26f32e0c_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第二十七条（节选）　经营快递业务的企业应当按照快递服务标准，规范快递业务经营活动，
依明示要求办理
-/
def check_efd5e265efff_27 : Rule := ⟨"经营快递业务的企业", .instruction, "按照快递服务标准", "规范快递业务经营活动"⟩
theorem rule_efd5e265efff_27 (e : Evidence) :
    review check_efd5e265efff_27 e = .missing ↔ gap check_efd5e265efff_27 e :=
  gap_iff check_efd5e265efff_27 e
example : tests check_efd5e265efff_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第三十九条（节选）　各级人民政府防汛指挥机构，应当按照国家统计部门批准的洪涝灾害统计报表的要求，核实和统计所管辖范围内的洪涝灾情，
依明示要求办理
-/
def check_b7f3355d82a7_39 : Rule := ⟨"各级人民政府防汛指挥机构，", .instruction, "按照国家统计部门批准的洪涝灾害统计报表的要求", "核实和统计所管辖范围内的洪涝灾情"⟩
theorem rule_b7f3355d82a7_39 (e : Evidence) :
    review check_b7f3355d82a7_39 e = .missing ↔ gap check_b7f3355d82a7_39 e :=
  gap_iff check_b7f3355d82a7_39 e
example : tests check_b7f3355d82a7_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第十八条（节选）　省人民政府交通运输主管部门应当按照总量控制、合理布局、规范设置的原则，制定高速公路广告设施设置规划，
依明示要求办理
-/
def check_b7611b55c640_18 : Rule := ⟨"省人民政府交通运输主管部门", .instruction, "按照总量控制、合理布局、规范设置的原则", "制定高速公路广告设施设置规划"⟩
theorem rule_b7611b55c640_18 (e : Evidence) :
    review check_b7611b55c640_18 e = .missing ↔ gap check_b7611b55c640_18 e :=
  gap_iff check_b7611b55c640_18 e
example : tests check_b7611b55c640_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
