import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第十四条（节选）　对特殊地质遗迹、人文景观等重点保护对象，应当制定相应的保护措施。
制定文件
-/
def check_ecad950d4b36_14 : Rule := ⟨.formulate, "对特殊地质遗迹、人文景观等重点保护对象，", "相应的保护措施"⟩
theorem rule_ecad950d4b36_14 (e : Evidence) :
    review check_ecad950d4b36_14 e = .missing ↔ gap check_ecad950d4b36_14 e :=
  gap_iff check_ecad950d4b36_14 e
example : tests check_ecad950d4b36_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第二十八条（节选）　三清山管委会应当建立健全安全保障制度，
建立与健全事项
-/
def check_ecad950d4b36_28 : Rule := ⟨.both, "三清山管委会", "安全保障制度"⟩
theorem rule_ecad950d4b36_28 (e : Evidence) :
    review check_ecad950d4b36_28 e = .missing ↔ gap check_ecad950d4b36_28 e :=
  gap_iff check_ecad950d4b36_28 e
example : tests check_ecad950d4b36_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第二十二条（节选）　省、设区的市人民政府管理专利工作的部门应当建立专利检索、信息和交易的公共服务平台，
建立或设立事项
-/
def check_a0df11f840b3_22 : Rule := ⟨.establish, "省、设区的市人民政府管理专利工作的部门", "专利检索、信息和交易的公共服务平台"⟩
theorem rule_a0df11f840b3_22 (e : Evidence) :
    review check_a0df11f840b3_22 e = .missing ↔ gap check_a0df11f840b3_22 e :=
  gap_iff check_a0df11f840b3_22 e
example : tests check_a0df11f840b3_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第三十二条（节选）　管理专利工作的部门、负责专利执法的部门应当建立和完善专利信用公示制度。
建立与健全事项
-/
def check_a0df11f840b3_32 : Rule := ⟨.both, "管理专利工作的部门、负责专利执法的部门", "专利信用公示制度"⟩
theorem rule_a0df11f840b3_32 (e : Evidence) :
    review check_a0df11f840b3_32 e = .missing ↔ gap check_a0df11f840b3_32 e :=
  gap_iff check_a0df11f840b3_32 e
example : tests check_a0df11f840b3_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第五十条（节选）　县级以上人民政府及其教育主管部门应当建立学生课业负担监测和公告制度，
建立或设立事项
-/
def check_2df52d3c7884_50 : Rule := ⟨.establish, "县级以上人民政府及其教育主管部门", "学生课业负担监测和公告制度"⟩
theorem rule_2df52d3c7884_50 (e : Evidence) :
    review check_2df52d3c7884_50 e = .missing ↔ gap check_2df52d3c7884_50 e :=
  gap_iff check_2df52d3c7884_50 e
example : tests check_2df52d3c7884_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第三十七条（节选）　企业工会应当建立本企业困难职工档案，
建立或设立事项
-/
def check_12f2dd1ceadb_37 : Rule := ⟨.establish, "企业工会", "本企业困难职工档案"⟩
theorem rule_12f2dd1ceadb_37 (e : Evidence) :
    review check_12f2dd1ceadb_37 e = .missing ↔ gap check_12f2dd1ceadb_37 e :=
  gap_iff check_12f2dd1ceadb_37 e
example : tests check_12f2dd1ceadb_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第六条（节选）　县级人民政府负责本行政区域内传统村落的保护发展，应当建立传统村落保护工作协调机制，
建立或设立事项
-/
def check_ec49ceb88006_6 : Rule := ⟨.establish, "县级人民政府负责本行政区域内传统村落的保护发展，", "传统村落保护工作协调机制"⟩
theorem rule_ec49ceb88006_6 (e : Evidence) :
    review check_ec49ceb88006_6 e = .missing ↔ gap check_ec49ceb88006_6 e :=
  gap_iff check_ec49ceb88006_6 e
example : tests check_ec49ceb88006_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文节选
第十条（节选）　县级以上人民政府及有关部门应当将技术改造纳入工业经济发展重点，
纳入或列入事项
-/
def check_826a7469f3cf_10 : Rule := ⟨.includeIn "工业经济发展重点", "县级以上人民政府及有关部门", "技术改造"⟩
theorem rule_826a7469f3cf_10 (e : Evidence) :
    review check_826a7469f3cf_10 e = .missing ↔ gap check_826a7469f3cf_10 e :=
  gap_iff check_826a7469f3cf_10 e
example : tests check_826a7469f3cf_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第三十一条（节选）　县级以上人民政府是本行政区域内货运车辆超限超载治理工作的责任主体，应当将货运车辆超限超载治理工作纳入本级政府年度工作目标考核，
纳入或列入事项
-/
def check_831da815302e_31 : Rule := ⟨.includeIn "本级政府年度工作目标考核", "县级以上人民政府是本行政区域内货运车辆超限超载治理工作的责任主体，", "货运车辆超限超载治理工作"⟩
theorem rule_831da815302e_31 (e : Evidence) :
    review check_831da815302e_31 e = .missing ↔ gap check_831da815302e_31 e :=
  gap_iff check_831da815302e_31 e
example : tests check_831da815302e_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第十九条（节选）　农民专业合作社应当建立健全财务管理制度，
建立与健全事项
-/
def check_b3e0c991adfe_19 : Rule := ⟨.both, "农民专业合作社", "财务管理制度"⟩
theorem rule_b3e0c991adfe_19 (e : Evidence) :
    review check_b3e0c991adfe_19 e = .missing ↔ gap check_b3e0c991adfe_19 e :=
  gap_iff check_b3e0c991adfe_19 e
example : tests check_b3e0c991adfe_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第三十二条（节选）　县级以上地方各级人民代表大会常务委员会应当建立健全代表建议重点督办机制。
建立与健全事项
-/
def check_69e05ddb7c53_32 : Rule := ⟨.both, "县级以上地方各级人民代表大会常务委员会", "代表建议重点督办机制"⟩
theorem rule_69e05ddb7c53_32 (e : Evidence) :
    review check_69e05ddb7c53_32 e = .missing ↔ gap check_69e05ddb7c53_32 e :=
  gap_iff check_69e05ddb7c53_32 e
example : tests check_69e05ddb7c53_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第四十二条（节选）　省、设区的市司法行政部门应当建立司法鉴定监管信息化平台，
建立或设立事项
-/
def check_f31bf9506cb9_42 : Rule := ⟨.establish, "省、设区的市司法行政部门", "司法鉴定监管信息化平台"⟩
theorem rule_f31bf9506cb9_42 (e : Evidence) :
    review check_f31bf9506cb9_42 e = .missing ↔ gap check_f31bf9506cb9_42 e :=
  gap_iff check_f31bf9506cb9_42 e
example : tests check_f31bf9506cb9_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第四十三条（节选）　省、设区的市司法行政部门应当建立司法鉴定工作协调机制，
建立或设立事项
-/
def check_f31bf9506cb9_43 : Rule := ⟨.establish, "省、设区的市司法行政部门", "司法鉴定工作协调机制"⟩
theorem rule_f31bf9506cb9_43 (e : Evidence) :
    review check_f31bf9506cb9_43 e = .missing ↔ gap check_f31bf9506cb9_43 e :=
  gap_iff check_f31bf9506cb9_43 e
example : tests check_f31bf9506cb9_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第十三条（节选）　省人民政府住房城乡建设部门应当制定城市体检工作细则，
制定文件
-/
def check_17ff11528cde_13 : Rule := ⟨.formulate, "省人民政府住房城乡建设部门", "城市体检工作细则"⟩
theorem rule_17ff11528cde_13 (e : Evidence) :
    review check_17ff11528cde_13 e = .missing ↔ gap check_17ff11528cde_13 e :=
  gap_iff check_17ff11528cde_13 e
example : tests check_17ff11528cde_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第三十条（节选）　实施城市历史文化保护传承，应当完善城市风貌管理制度，
健全或完善事项
-/
def check_17ff11528cde_30 : Rule := ⟨.improve, "实施城市历史文化保护传承，", "城市风貌管理制度"⟩
theorem rule_17ff11528cde_30 (e : Evidence) :
    review check_17ff11528cde_30 e = .missing ↔ gap check_17ff11528cde_30 e :=
  gap_iff check_17ff11528cde_30 e
example : tests check_17ff11528cde_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第十一条（节选）　党校（行政学院）等应当将安全生产监督管理知识纳入各级领导干部培训内容。
纳入或列入事项
-/
def check_3dc590c7f321_11 : Rule := ⟨.includeIn "各级领导干部培训内容", "党校（行政学院）等", "安全生产监督管理知识"⟩
theorem rule_3dc590c7f321_11 (e : Evidence) :
    review check_3dc590c7f321_11 e = .missing ↔ gap check_3dc590c7f321_11 e :=
  gap_iff check_3dc590c7f321_11 e
example : tests check_3dc590c7f321_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第三十三条（节选）　县级以上的地方各级人民代表大会常务委员会和乡镇人民代表大会应当建立和完善代表培训制度，
建立与健全事项
-/
def check_edbfb52739d6_33 : Rule := ⟨.both, "县级以上的地方各级人民代表大会常务委员会和乡镇人民代表大会", "代表培训制度"⟩
theorem rule_edbfb52739d6_33 (e : Evidence) :
    review check_edbfb52739d6_33 e = .missing ↔ gap check_edbfb52739d6_33 e :=
  gap_iff check_edbfb52739d6_33 e
example : tests check_edbfb52739d6_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第三十四条（节选）　县级以上的地方各级人民代表大会常务委员会和乡镇人民代表大会应当建立健全代表执行代表职务档案，
建立与健全事项
-/
def check_edbfb52739d6_34 : Rule := ⟨.both, "县级以上的地方各级人民代表大会常务委员会和乡镇人民代表大会", "代表执行代表职务档案"⟩
theorem rule_edbfb52739d6_34 (e : Evidence) :
    review check_edbfb52739d6_34 e = .missing ↔ gap check_edbfb52739d6_34 e :=
  gap_iff check_edbfb52739d6_34 e
example : tests check_edbfb52739d6_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第五十五条（节选）　开展专题询问应当制定专题询问工作方案，
制定文件
-/
def check_269aa5382a83_55 : Rule := ⟨.formulate, "开展专题询问", "专题询问工作方案"⟩
theorem rule_269aa5382a83_55 (e : Evidence) :
    review check_269aa5382a83_55 e = .missing ↔ gap check_269aa5382a83_55 e :=
  gap_iff check_269aa5382a83_55 e
example : tests check_269aa5382a83_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第二十六条（节选）　新建居民住宅区，必须把居民委员会的办公用房纳入基建规划；
纳入或列入事项
-/
def check_cd1eb8dfc463_26 : Rule := ⟨.includeIn "基建规划", "新建居民住宅区，", "居民委员会的办公用房"⟩
theorem rule_cd1eb8dfc463_26 (e : Evidence) :
    review check_cd1eb8dfc463_26 e = .missing ↔ gap check_cd1eb8dfc463_26 e :=
  gap_iff check_cd1eb8dfc463_26 e
example : tests check_cd1eb8dfc463_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第二十条（节选）　地铁、公交、车站、机场、商场、体育场馆、游乐园、旅游景点等人员聚集和流动的公共场所，应当建立防范性骚扰的工作机制，
建立或设立事项
-/
def check_59500a935225_20 : Rule := ⟨.establish, "地铁、公交、车站、机场、商场、体育场馆、游乐园、旅游景点等人员聚集和流动的公共场所，", "防范性骚扰的工作机制"⟩
theorem rule_59500a935225_20 (e : Evidence) :
    review check_59500a935225_20 e = .missing ↔ gap check_59500a935225_20 e :=
  gap_iff check_59500a935225_20 e
example : tests check_59500a935225_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第三十条（节选）　人力资源和社会保障部门应当将招聘、录取、晋职、晋级、评聘专业技术职称和职务、培训、辞退等过程中的性别歧视行为纳入劳动保障监察范围。
纳入或列入事项
-/
def check_59500a935225_30 : Rule := ⟨.includeIn "劳动保障监察范围", "人力资源和社会保障部门", "招聘、录取、晋职、晋级、评聘专业技术职称和职务、培训、辞退等过程中的性别歧视行为"⟩
theorem rule_59500a935225_30 (e : Evidence) :
    review check_59500a935225_30 e = .missing ↔ gap check_59500a935225_30 e :=
  gap_iff check_59500a935225_30 e
example : tests check_59500a935225_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第十八条（节选）　发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助时，有关人民政府应当建立协调机制，
建立或设立事项
-/
def check_b7594f51f245_18 : Rule := ⟨.establish, "发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助时，有关人民政府", "协调机制"⟩
theorem rule_b7594f51f245_18 (e : Evidence) :
    review check_b7594f51f245_18 e = .missing ↔ gap check_b7594f51f245_18 e :=
  gap_iff check_b7594f51f245_18 e
example : tests check_b7594f51f245_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第二十八条（节选）　医疗、保健机构应当建立婴儿出生及死亡报告、新生儿出生缺陷监测和孕产妇死亡报告制度，
建立或设立事项
-/
def check_930992925cd6_28 : Rule := ⟨.establish, "医疗、保健机构", "婴儿出生及死亡报告、新生儿出生缺陷监测和孕产妇死亡报告制度"⟩
theorem rule_930992925cd6_28 (e : Evidence) :
    review check_930992925cd6_28 e = .missing ↔ gap check_930992925cd6_28 e :=
  gap_iff check_930992925cd6_28 e
example : tests check_930992925cd6_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第二十二条（节选）　在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域，开办可能造成水土流失的生产建设项目，生产建设单位应当编制水土保持方案，
编制文件
-/
def check_9635c3aa9001_22 : Rule := ⟨.compile, "在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域，开办可能造成水土流失的生产建设项目，生产建设单位", "水土保持方案"⟩
theorem rule_9635c3aa9001_22 (e : Evidence) :
    review check_9635c3aa9001_22 e = .missing ↔ gap check_9635c3aa9001_22 e :=
  gap_iff check_9635c3aa9001_22 e
example : tests check_9635c3aa9001_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第二十一条（节选）　红十字会应当建立经费收支、财产管理、捐赠款物和所办社会福利事业单位经济活动的审查监督制度，
建立或设立事项
-/
def check_161d08e058a3_21 : Rule := ⟨.establish, "红十字会", "经费收支、财产管理、捐赠款物和所办社会福利事业单位经济活动的审查监督制度"⟩
theorem rule_161d08e058a3_21 (e : Evidence) :
    review check_161d08e058a3_21 e = .missing ↔ gap check_161d08e058a3_21 e :=
  gap_iff check_161d08e058a3_21 e
example : tests check_161d08e058a3_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第二十三条（节选）　卫生健康主管部门应当将符合条件的老年人全部纳入计划生育家庭奖励扶助和独生子女伤残死亡家庭特别扶助范围，
纳入或列入事项
-/
def check_a0a3e8b3a550_23 : Rule := ⟨.includeIn "计划生育家庭奖励扶助和独生子女伤残死亡家庭特别扶助范围", "卫生健康主管部门", "符合条件的老年人全部"⟩
theorem rule_a0a3e8b3a550_23 (e : Evidence) :
    review check_a0a3e8b3a550_23 e = .missing ↔ gap check_a0a3e8b3a550_23 e :=
  gap_iff check_a0a3e8b3a550_23 e
example : tests check_a0a3e8b3a550_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第二十四条（节选）　本省应当建立和完善八十周岁以上老年人高龄津贴制度，
建立与健全事项
-/
def check_a0a3e8b3a550_24 : Rule := ⟨.both, "本省", "八十周岁以上老年人高龄津贴制度"⟩
theorem rule_a0a3e8b3a550_24 (e : Evidence) :
    review check_a0a3e8b3a550_24 e = .missing ↔ gap check_a0a3e8b3a550_24 e :=
  gap_iff check_a0a3e8b3a550_24 e
example : tests check_a0a3e8b3a550_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第八条（节选）　促进家庭教育发展，应当建立家庭实施、政府推动、学校指导、社会参与的工作机制。
建立或设立事项
-/
def check_54b4d3be4eb1_8 : Rule := ⟨.establish, "促进家庭教育发展，", "家庭实施、政府推动、学校指导、社会参与的工作机制"⟩
theorem rule_54b4d3be4eb1_8 (e : Evidence) :
    review check_54b4d3be4eb1_8 e = .missing ↔ gap check_54b4d3be4eb1_8 e :=
  gap_iff check_54b4d3be4eb1_8 e
example : tests check_54b4d3be4eb1_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第三十条（节选）　学前教育、初等教育和中等教育学校应当建立健全家庭教育工作制度，
建立与健全事项
-/
def check_54b4d3be4eb1_30 : Rule := ⟨.both, "学前教育、初等教育和中等教育学校", "家庭教育工作制度"⟩
theorem rule_54b4d3be4eb1_30 (e : Evidence) :
    review check_54b4d3be4eb1_30 e = .missing ↔ gap check_54b4d3be4eb1_30 e :=
  gap_iff check_54b4d3be4eb1_30 e
example : tests check_54b4d3be4eb1_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第三十二条（节选）　学前教育、初等教育和中等教育学校应当建立家长委员会，
建立或设立事项
-/
def check_54b4d3be4eb1_32 : Rule := ⟨.establish, "学前教育、初等教育和中等教育学校", "家长委员会"⟩
theorem rule_54b4d3be4eb1_32 (e : Evidence) :
    review check_54b4d3be4eb1_32 e = .missing ↔ gap check_54b4d3be4eb1_32 e :=
  gap_iff check_54b4d3be4eb1_32 e
example : tests check_54b4d3be4eb1_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第四十一条（节选）　县级以上人民政府农业农村主管部门和乡镇人民政府、街道办事处应当建立投诉、举报制度，
建立或设立事项
-/
def check_8049c53ef6ec_41 : Rule := ⟨.establish, "县级以上人民政府农业农村主管部门和乡镇人民政府、街道办事处", "投诉、举报制度"⟩
theorem rule_8049c53ef6ec_41 (e : Evidence) :
    review check_8049c53ef6ec_41 e = .missing ↔ gap check_8049c53ef6ec_41 e :=
  gap_iff check_8049c53ef6ec_41 e
example : tests check_8049c53ef6ec_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第四条（节选）　辖有民族乡、民族村的各级人民政府应当将发展少数民族地方经济和社会事业列入本级国民经济和社会发展计划，
纳入或列入事项
-/
def check_6cb481994a2c_4 : Rule := ⟨.includeIn "本级国民经济和社会发展计划", "辖有民族乡、民族村的各级人民政府", "发展少数民族地方经济和社会事业"⟩
theorem rule_6cb481994a2c_4 (e : Evidence) :
    review check_6cb481994a2c_4 e = .missing ↔ gap check_6cb481994a2c_4 e :=
  gap_iff check_6cb481994a2c_4 e
example : tests check_6cb481994a2c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第二十四条（节选）　人力资源和社会保障主管部门应当完善人力资源市场信息发布制度，
健全或完善事项
-/
def check_57e3d3b5b0ff_24 : Rule := ⟨.improve, "人力资源和社会保障主管部门", "人力资源市场信息发布制度"⟩
theorem rule_57e3d3b5b0ff_24 (e : Evidence) :
    review check_57e3d3b5b0ff_24 e = .missing ↔ gap check_57e3d3b5b0ff_24 e :=
  gap_iff check_57e3d3b5b0ff_24 e
example : tests check_57e3d3b5b0ff_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第三十九条（节选）　企业应当建立职工教育培训制度，
建立或设立事项
-/
def check_57e3d3b5b0ff_39 : Rule := ⟨.establish, "企业", "职工教育培训制度"⟩
theorem rule_57e3d3b5b0ff_39 (e : Evidence) :
    review check_57e3d3b5b0ff_39 e = .missing ↔ gap check_57e3d3b5b0ff_39 e :=
  gap_iff check_57e3d3b5b0ff_39 e
example : tests check_57e3d3b5b0ff_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第四条（节选）　开展平安建设，应当完善风险监测预警体系、公共安全体系、应急管理体系、重点领域安全保障体系和重要专项协调指挥体系，
健全或完善事项
-/
def check_27be0a16f300_4 : Rule := ⟨.improve, "开展平安建设，", "风险监测预警体系、公共安全体系、应急管理体系、重点领域安全保障体系和重要专项协调指挥体系"⟩
theorem rule_27be0a16f300_4 (e : Evidence) :
    review check_27be0a16f300_4 e = .missing ↔ gap check_27be0a16f300_4 e :=
  gap_iff check_27be0a16f300_4 e
example : tests check_27be0a16f300_4 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第五条（节选）　开展平安建设，应当完善正确处理新形势下人民内部矛盾机制，
健全或完善事项
-/
def check_27be0a16f300_5 : Rule := ⟨.improve, "开展平安建设，", "正确处理新形势下人民内部矛盾机制"⟩
theorem rule_27be0a16f300_5 (e : Evidence) :
    review check_27be0a16f300_5 e = .missing ↔ gap check_27be0a16f300_5 e :=
  gap_iff check_27be0a16f300_5 e
example : tests check_27be0a16f300_5 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第二十四条（节选）　县级以上人民政府及相关部门应当健全涉及征地拆迁、工程建设、环境保护、教育卫生等方面的重大决策风险评估制度，
健全或完善事项
-/
def check_27be0a16f300_24 : Rule := ⟨.improve, "县级以上人民政府及相关部门", "涉及征地拆迁、工程建设、环境保护、教育卫生等方面的重大决策风险评估制度"⟩
theorem rule_27be0a16f300_24 (e : Evidence) :
    review check_27be0a16f300_24 e = .missing ↔ gap check_27be0a16f300_24 e :=
  gap_iff check_27be0a16f300_24 e
example : tests check_27be0a16f300_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第三十条（节选）　县级以上人民政府应当建立被征地农民就业保障制度，
建立或设立事项
-/
def check_d6a105acbdd2_30 : Rule := ⟨.establish, "县级以上人民政府", "被征地农民就业保障制度"⟩
theorem rule_d6a105acbdd2_30 (e : Evidence) :
    review check_d6a105acbdd2_30 e = .missing ↔ gap check_d6a105acbdd2_30 e :=
  gap_iff check_d6a105acbdd2_30 e
example : tests check_d6a105acbdd2_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第四十条（节选）　县级以上精神文明建设指导机构应当建立完善以志愿服务时长为基础、服务评价为补充的志愿服务评价体系；
建立与健全事项
-/
def check_d543a621503f_40 : Rule := ⟨.both, "县级以上精神文明建设指导机构", "以志愿服务时长为基础、服务评价为补充的志愿服务评价体系"⟩
theorem rule_d543a621503f_40 (e : Evidence) :
    review check_d543a621503f_40 e = .missing ↔ gap check_d543a621503f_40 e :=
  gap_iff check_d543a621503f_40 e
example : tests check_d543a621503f_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第四十五条（节选）　县级以上人民政府及有关部门应当将数据领域高层次、高技能以及紧缺人才纳入人才支持政策体系；
纳入或列入事项
-/
def check_bd71bb2d39e5_45 : Rule := ⟨.includeIn "人才支持政策体系", "县级以上人民政府及有关部门", "数据领域高层次、高技能以及紧缺人才"⟩
theorem rule_bd71bb2d39e5_45 (e : Evidence) :
    review check_bd71bb2d39e5_45 e = .missing ↔ gap check_bd71bb2d39e5_45 e :=
  gap_iff check_bd71bb2d39e5_45 e
example : tests check_bd71bb2d39e5_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第七条（节选）　依法成立的旅游行业组织应当制定行业规范，
制定文件
-/
def check_d2e73a7c2a80_7 : Rule := ⟨.formulate, "依法成立的旅游行业组织", "行业规范"⟩
theorem rule_d2e73a7c2a80_7 (e : Evidence) :
    review check_d2e73a7c2a80_7 e = .missing ↔ gap check_d2e73a7c2a80_7 e :=
  gap_iff check_d2e73a7c2a80_7 e
example : tests check_d2e73a7c2a80_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第二十三条（节选）　交通运输主管部门应当将游客运输纳入综合交通运输体系，
纳入或列入事项
-/
def check_d2e73a7c2a80_23 : Rule := ⟨.includeIn "综合交通运输体系", "交通运输主管部门", "游客运输"⟩
theorem rule_d2e73a7c2a80_23 (e : Evidence) :
    review check_d2e73a7c2a80_23 e = .missing ↔ gap check_d2e73a7c2a80_23 e :=
  gap_iff check_d2e73a7c2a80_23 e
example : tests check_d2e73a7c2a80_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第五条（节选）　依法成立的旅游行业组织应当制定行业规范，
制定文件
-/
def check_eaf6eb99cbef_5 : Rule := ⟨.formulate, "依法成立的旅游行业组织", "行业规范"⟩
theorem rule_eaf6eb99cbef_5 (e : Evidence) :
    review check_eaf6eb99cbef_5 e = .missing ↔ gap check_eaf6eb99cbef_5 e :=
  gap_iff check_eaf6eb99cbef_5 e
example : tests check_eaf6eb99cbef_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第三十七条（节选）　无线电管理机构应当建立健全无线电干扰投诉、举报受理机制，
建立与健全事项
-/
def check_7afb6123e475_37 : Rule := ⟨.both, "无线电管理机构", "无线电干扰投诉、举报受理机制"⟩
theorem rule_7afb6123e475_37 (e : Evidence) :
    review check_7afb6123e475_37 e = .missing ↔ gap check_7afb6123e475_37 e :=
  gap_iff check_7afb6123e475_37 e
example : tests check_7afb6123e475_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第九条（节选）　新建、改建、扩建工程建设单位应当将无障碍设施建设经费纳入工程建设项目概预算。
纳入或列入事项
-/
def check_5a223fca4f85_9 : Rule := ⟨.includeIn "工程建设项目概预算", "新建、改建、扩建工程建设单位", "无障碍设施建设经费"⟩
theorem rule_5a223fca4f85_9 (e : Evidence) :
    review check_5a223fca4f85_9 e = .missing ↔ gap check_5a223fca4f85_9 e :=
  gap_iff check_5a223fca4f85_9 e
example : tests check_5a223fca4f85_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第三十八条（节选）　县级以上人民政府及有关单位应当建立指导监督检查机制，
建立或设立事项
-/
def check_5a223fca4f85_38 : Rule := ⟨.establish, "县级以上人民政府及有关单位", "指导监督检查机制"⟩
theorem rule_5a223fca4f85_38 (e : Evidence) :
    review check_5a223fca4f85_38 e = .missing ↔ gap check_5a223fca4f85_38 e :=
  gap_iff check_5a223fca4f85_38 e
example : tests check_5a223fca4f85_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第五十七条（节选）　民政、公安、教育等有关部门应当建立有效沟通机制，
建立或设立事项
-/
def check_83579ad42747_57 : Rule := ⟨.establish, "民政、公安、教育等有关部门", "有效沟通机制"⟩
theorem rule_83579ad42747_57 (e : Evidence) :
    review check_83579ad42747_57 e = .missing ↔ gap check_83579ad42747_57 e :=
  gap_iff check_83579ad42747_57 e
example : tests check_83579ad42747_57 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第五十八条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当建立未成年人保护联席会议制度，
建立或设立事项
-/
def check_83579ad42747_58 : Rule := ⟨.establish, "公安机关、人民检察院、人民法院和司法行政部门", "未成年人保护联席会议制度"⟩
theorem rule_83579ad42747_58 (e : Evidence) :
    review check_83579ad42747_58 e = .missing ↔ gap check_83579ad42747_58 e :=
  gap_iff check_83579ad42747_58 e
example : tests check_83579ad42747_58 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第九条（节选）　乡人民政府所在地的集镇应当编制总体规划和建设规划，
编制文件
-/
def check_c1bc5351dba3_9 : Rule := ⟨.compile, "乡人民政府所在地的集镇", "总体规划和建设规划"⟩
theorem rule_c1bc5351dba3_9 (e : Evidence) :
    review check_c1bc5351dba3_9 e = .missing ↔ gap check_c1bc5351dba3_9 e :=
  gap_iff check_c1bc5351dba3_9 e
example : tests check_c1bc5351dba3_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第十条（节选）　村庄应当编制建设规划。
编制文件
-/
def check_c1bc5351dba3_10 : Rule := ⟨.compile, "村庄", "建设规划"⟩
theorem rule_c1bc5351dba3_10 (e : Evidence) :
    review check_c1bc5351dba3_10 e = .missing ↔ gap check_c1bc5351dba3_10 e :=
  gap_iff check_c1bc5351dba3_10 e
example : tests check_c1bc5351dba3_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第三十条（节选）　新建、扩建道路、水利等建设工程，应当将绿化建设纳入工程规划，
纳入或列入事项
-/
def check_793c1186639c_30 : Rule := ⟨.includeIn "工程规划", "新建、扩建道路、水利等建设工程，", "绿化建设"⟩
theorem rule_793c1186639c_30 (e : Evidence) :
    review check_793c1186639c_30 e = .missing ↔ gap check_793c1186639c_30 e :=
  gap_iff check_793c1186639c_30 e
example : tests check_793c1186639c_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第七条（节选）　林区的村（居）民委员会和自然保护区、风景名胜区、森林公园的管理机构以及其他相关单位，应当健全森林防火组织，
健全或完善事项
-/
def check_06fceebdb4c2_7 : Rule := ⟨.improve, "林区的村（居）民委员会和自然保护区、风景名胜区、森林公园的管理机构以及其他相关单位，", "森林防火组织"⟩
theorem rule_06fceebdb4c2_7 (e : Evidence) :
    review check_06fceebdb4c2_7 e = .missing ↔ gap check_06fceebdb4c2_7 e :=
  gap_iff check_06fceebdb4c2_7 e
example : tests check_06fceebdb4c2_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第十四条（节选）　省和设区的市人民政府应当建立综合性残疾人康复中心，
建立或设立事项
-/
def check_2d81521eaaf1_14 : Rule := ⟨.establish, "省和设区的市人民政府", "综合性残疾人康复中心"⟩
theorem rule_2d81521eaaf1_14 (e : Evidence) :
    review check_2d81521eaaf1_14 e = .missing ↔ gap check_2d81521eaaf1_14 e :=
  gap_iff check_2d81521eaaf1_14 e
example : tests check_2d81521eaaf1_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第二十一条（节选）　对义务教育阶段内不能到学校就读的重度和多重残疾儿童、少年，教育主管部门应当建立统一的学籍管理制度，
建立或设立事项
-/
def check_2d81521eaaf1_21 : Rule := ⟨.establish, "对义务教育阶段内不能到学校就读的重度和多重残疾儿童、少年，教育主管部门", "统一的学籍管理制度"⟩
theorem rule_2d81521eaaf1_21 (e : Evidence) :
    review check_2d81521eaaf1_21 e = .missing ↔ gap check_2d81521eaaf1_21 e :=
  gap_iff check_2d81521eaaf1_21 e
example : tests check_2d81521eaaf1_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第七条（节选）　水利工程建设单位在制定新建水利工程建设方案的同时，应当制定水利工程管理方案。
制定文件
-/
def check_1719c6a94816_7 : Rule := ⟨.formulate, "水利工程建设单位在制定新建水利工程建设方案的同时，", "水利工程管理方案"⟩
theorem rule_1719c6a94816_7 (e : Evidence) :
    review check_1719c6a94816_7 e = .missing ↔ gap check_1719c6a94816_7 e :=
  gap_iff check_1719c6a94816_7 e
example : tests check_1719c6a94816_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第五条（节选）　全省应当建立河湖管理体系，
建立或设立事项
-/
def check_a0bbe7789089_5 : Rule := ⟨.establish, "全省", "河湖管理体系"⟩
theorem rule_a0bbe7789089_5 (e : Evidence) :
    review check_a0bbe7789089_5 e = .missing ↔ gap check_a0bbe7789089_5 e :=
  gap_iff check_a0bbe7789089_5 e
example : tests check_a0bbe7789089_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第三十二条（节选）　县级以上人民政府水行政主管部门应当建立水资源承载能力监测预警机制，
建立或设立事项
-/
def check_a0bbe7789089_32 : Rule := ⟨.establish, "县级以上人民政府水行政主管部门", "水资源承载能力监测预警机制"⟩
theorem rule_a0bbe7789089_32 (e : Evidence) :
    review check_a0bbe7789089_32 e = .missing ↔ gap check_a0bbe7789089_32 e :=
  gap_iff check_a0bbe7789089_32 e
example : tests check_a0bbe7789089_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第十七条（节选）　工会、共青团、妇联等团体应当把法制宣传教育列入工作计划，
纳入或列入事项
-/
def check_cfff438c4e64_17 : Rule := ⟨.includeIn "工作计划", "工会、共青团、妇联等团体", "法制宣传教育"⟩
theorem rule_cfff438c4e64_17 (e : Evidence) :
    review check_cfff438c4e64_17 e = .missing ↔ gap check_cfff438c4e64_17 e :=
  gap_iff check_cfff438c4e64_17 e
example : tests check_cfff438c4e64_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第六十五条（节选）　消防救援机构、公安派出所应当设立举报电话，
建立或设立事项
-/
def check_af7a4912421b_65 : Rule := ⟨.establish, "消防救援机构、公安派出所", "举报电话"⟩
theorem rule_af7a4912421b_65 (e : Evidence) :
    review check_af7a4912421b_65 e = .missing ↔ gap check_af7a4912421b_65 e :=
  gap_iff check_af7a4912421b_65 e
example : tests check_af7a4912421b_65 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第四十五条（节选）　从事水产品加工和销售的企业、农民专业合作经济组织，应当建立经营档案，
建立或设立事项
-/
def check_1aa3b7c3a431_45 : Rule := ⟨.establish, "从事水产品加工和销售的企业、农民专业合作经济组织，", "经营档案"⟩
theorem rule_1aa3b7c3a431_45 (e : Evidence) :
    review check_1aa3b7c3a431_45 e = .missing ↔ gap check_1aa3b7c3a431_45 e :=
  gap_iff check_1aa3b7c3a431_45 e
example : tests check_1aa3b7c3a431_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第三十八条（节选）　可能发生湖泊水污染事故的企业事业单位，应当制定有关水污染事故的应急方案，
制定文件
-/
def check_9fd83f97aa05_38 : Rule := ⟨.formulate, "可能发生湖泊水污染事故的企业事业单位，", "有关水污染事故的应急方案"⟩
theorem rule_9fd83f97aa05_38 (e : Evidence) :
    review check_9fd83f97aa05_38 e = .missing ↔ gap check_9fd83f97aa05_38 e :=
  gap_iff check_9fd83f97aa05_38 e
example : tests check_9fd83f97aa05_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第二十二条（节选）　机关、团体、企业事业单位和其他组织应当建立日常的病媒生物预防控制制度，
建立或设立事项
-/
def check_980be898e706_22 : Rule := ⟨.establish, "机关、团体、企业事业单位和其他组织", "日常的病媒生物预防控制制度"⟩
theorem rule_980be898e706_22 (e : Evidence) :
    review check_980be898e706_22 e = .missing ↔ gap check_980be898e706_22 e :=
  gap_iff check_980be898e706_22 e
example : tests check_980be898e706_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第十三条（节选）　特种设备销售单位应当建立进货检查验收和销售台账制度，
建立或设立事项
-/
def check_b111b306bc3f_13 : Rule := ⟨.establish, "特种设备销售单位", "进货检查验收和销售台账制度"⟩
theorem rule_b111b306bc3f_13 (e : Evidence) :
    review check_b111b306bc3f_13 e = .missing ↔ gap check_b111b306bc3f_13 e :=
  gap_iff check_b111b306bc3f_13 e
example : tests check_b111b306bc3f_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第八条（节选）　本省应当将献血工作开展情况纳入精神文明建设、卫生城镇创建等的内容。
纳入或列入事项
-/
def check_4cf6228e3d8f_8 : Rule := ⟨.includeIn "精神文明建设、卫生城镇创建等的内容", "本省", "献血工作开展情况"⟩
theorem rule_4cf6228e3d8f_8 (e : Evidence) :
    review check_4cf6228e3d8f_8 e = .missing ↔ gap check_4cf6228e3d8f_8 e :=
  gap_iff check_4cf6228e3d8f_8 e
example : tests check_4cf6228e3d8f_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第十四条（节选）　设区的市、县（市、区）人民政府应当将生活垃圾处理设施、场所年度建设计划所需用地纳入土地利用年度计划，
纳入或列入事项
-/
def check_65e1f07e5d9b_14 : Rule := ⟨.includeIn "土地利用年度计划", "设区的市、县（市、区）人民政府", "生活垃圾处理设施、场所年度建设计划所需用地"⟩
theorem rule_65e1f07e5d9b_14 (e : Evidence) :
    review check_65e1f07e5d9b_14 e = .missing ↔ gap check_65e1f07e5d9b_14 e :=
  gap_iff check_65e1f07e5d9b_14 e
example : tests check_65e1f07e5d9b_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第四十一条（节选）　电信业务经营者应当建立虚假号码主叫监测和处置机制，
建立或设立事项
-/
def check_e12f1ac97a7b_41 : Rule := ⟨.establish, "电信业务经营者", "虚假号码主叫监测和处置机制"⟩
theorem rule_e12f1ac97a7b_41 (e : Evidence) :
    review check_e12f1ac97a7b_41 e = .missing ↔ gap check_e12f1ac97a7b_41 e :=
  gap_iff check_e12f1ac97a7b_41 e
example : tests check_e12f1ac97a7b_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第四条（节选）　承担矛盾纠纷化解职能的责任主体，应当建立矛盾纠纷化解工作领导责任制，
建立或设立事项
-/
def check_0c592052d1b8_4 : Rule := ⟨.establish, "承担矛盾纠纷化解职能的责任主体，", "矛盾纠纷化解工作领导责任制"⟩
theorem rule_0c592052d1b8_4 (e : Evidence) :
    review check_0c592052d1b8_4 e = .missing ↔ gap check_0c592052d1b8_4 e :=
  gap_iff check_0c592052d1b8_4 e
example : tests check_0c592052d1b8_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第十条（节选）　村（居）民委员会应当健全人民调解委员会；
健全或完善事项
-/
def check_0c592052d1b8_10 : Rule := ⟨.improve, "村（居）民委员会", "人民调解委员会"⟩
theorem rule_0c592052d1b8_10 (e : Evidence) :
    review check_0c592052d1b8_10 e = .missing ↔ gap check_0c592052d1b8_10 e :=
  gap_iff check_0c592052d1b8_10 e
example : tests check_0c592052d1b8_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第十二条（节选）　人民检察院应当建立健全检调对接机制，
建立与健全事项
-/
def check_0c592052d1b8_12 : Rule := ⟨.both, "人民检察院", "检调对接机制"⟩
theorem rule_0c592052d1b8_12 (e : Evidence) :
    review check_0c592052d1b8_12 e = .missing ↔ gap check_0c592052d1b8_12 e :=
  gap_iff check_0c592052d1b8_12 e
example : tests check_0c592052d1b8_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第四十五条（节选）　司法行政部门、有关主管部门和行业协会应当建立健全调解组织和调解员名册管理制度，
建立与健全事项
-/
def check_0c592052d1b8_45 : Rule := ⟨.both, "司法行政部门、有关主管部门和行业协会", "调解组织和调解员名册管理制度"⟩
theorem rule_0c592052d1b8_45 (e : Evidence) :
    review check_0c592052d1b8_45 e = .missing ↔ gap check_0c592052d1b8_45 e :=
  gap_iff check_0c592052d1b8_45 e
example : tests check_0c592052d1b8_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第四十七条（节选）　探矿权人探明矿产资源储量的，应当编制相应的矿产资源储量报告，
编制文件
-/
def check_bf45389dc0e3_47 : Rule := ⟨.compile, "探矿权人探明矿产资源储量的，", "相应的矿产资源储量报告"⟩
theorem rule_bf45389dc0e3_47 (e : Evidence) :
    review check_bf45389dc0e3_47 e = .missing ↔ gap check_bf45389dc0e3_47 e :=
  gap_iff check_bf45389dc0e3_47 e
example : tests check_bf45389dc0e3_47 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第十九条（节选）　省社科联应当建立和完善社会科学普及示范体系，
建立与健全事项
-/
def check_3812f88f3c4d_19 : Rule := ⟨.both, "省社科联", "社会科学普及示范体系"⟩
theorem rule_3812f88f3c4d_19 (e : Evidence) :
    review check_3812f88f3c4d_19 e = .missing ↔ gap check_3812f88f3c4d_19 e :=
  gap_iff check_3812f88f3c4d_19 e
example : tests check_3812f88f3c4d_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第九条（节选）　各级各类学校应当把应急教育纳入教育教学计划，
纳入或列入事项
-/
def check_1732def05704_9 : Rule := ⟨.includeIn "教育教学计划", "各级各类学校", "应急教育"⟩
theorem rule_1732def05704_9 (e : Evidence) :
    review check_1732def05704_9 e = .missing ↔ gap check_1732def05704_9 e :=
  gap_iff check_1732def05704_9 e
example : tests check_1732def05704_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第四十四条（节选）　劳动保障行政部门应当建立职业资格证书网上查询系统，
建立或设立事项
-/
def check_1ca409835cf5_44 : Rule := ⟨.establish, "劳动保障行政部门", "职业资格证书网上查询系统"⟩
theorem rule_1ca409835cf5_44 (e : Evidence) :
    review check_1ca409835cf5_44 e = .missing ↔ gap check_1ca409835cf5_44 e :=
  gap_iff check_1ca409835cf5_44 e
example : tests check_1ca409835cf5_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第十一条（节选）　血防区学校应当将血防知识列入教学内容和教学计划，
纳入或列入事项
-/
def check_aa4bd11ffd86_11 : Rule := ⟨.includeIn "教学内容和教学计划", "血防区学校", "血防知识"⟩
theorem rule_aa4bd11ffd86_11 (e : Evidence) :
    review check_aa4bd11ffd86_11 e = .missing ↔ gap check_aa4bd11ffd86_11 e :=
  gap_iff check_aa4bd11ffd86_11 e
example : tests check_aa4bd11ffd86_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第八条（节选）　县级以上人民政府财政主管部门应当制定年度财政监督工作计划，
制定文件
-/
def check_423aa4a7cf33_8 : Rule := ⟨.formulate, "县级以上人民政府财政主管部门", "年度财政监督工作计划"⟩
theorem rule_423aa4a7cf33_8 (e : Evidence) :
    review check_423aa4a7cf33_8 e = .missing ↔ gap check_423aa4a7cf33_8 e :=
  gap_iff check_423aa4a7cf33_8 e
example : tests check_423aa4a7cf33_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第四条（节选）　县级以上人民政府应当将防震减灾工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_ee0c0e3e8790_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "县级以上人民政府", "防震减灾工作"⟩
theorem rule_ee0c0e3e8790_4 (e : Evidence) :
    review check_ee0c0e3e8790_4 e = .missing ↔ gap check_ee0c0e3e8790_4 e :=
  gap_iff check_ee0c0e3e8790_4 e
example : tests check_ee0c0e3e8790_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第二十五条（节选）　县级以上人民政府负责项目审批的部门，应当将抗震设防要求纳入建设工程可行性研究报告的审查内容。
纳入或列入事项
-/
def check_ee0c0e3e8790_25 : Rule := ⟨.includeIn "建设工程可行性研究报告的审查内容", "县级以上人民政府负责项目审批的部门，", "抗震设防要求"⟩
theorem rule_ee0c0e3e8790_25 (e : Evidence) :
    review check_ee0c0e3e8790_25 e = .missing ↔ gap check_ee0c0e3e8790_25 e :=
  gap_iff check_ee0c0e3e8790_25 e
example : tests check_ee0c0e3e8790_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第三十一条（节选）　各级人民政府对于农村民居等建筑，应当制定相应政策，
制定文件
-/
def check_ee0c0e3e8790_31 : Rule := ⟨.formulate, "各级人民政府对于农村民居等建筑，", "相应政策"⟩
theorem rule_ee0c0e3e8790_31 (e : Evidence) :
    review check_ee0c0e3e8790_31 e = .missing ↔ gap check_ee0c0e3e8790_31 e :=
  gap_iff check_ee0c0e3e8790_31 e
example : tests check_ee0c0e3e8790_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第八条（节选）　县级以上人民代表大会常务委员会应当建立预算审查前听取人大代表和社会各界意见建议的机制，
建立或设立事项
-/
def check_3bed69c150c6_8 : Rule := ⟨.establish, "县级以上人民代表大会常务委员会", "预算审查前听取人大代表和社会各界意见建议的机制"⟩
theorem rule_3bed69c150c6_8 (e : Evidence) :
    review check_3bed69c150c6_8 e = .missing ↔ gap check_3bed69c150c6_8 e :=
  gap_iff check_3bed69c150c6_8 e
example : tests check_3bed69c150c6_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第三十条（节选）　在预算执行中，县级以上人民政府对依法需要进行预算调整的，应当编制预算调整方案，
编制文件
-/
def check_3bed69c150c6_30 : Rule := ⟨.compile, "在预算执行中，县级以上人民政府对依法需要进行预算调整的，", "预算调整方案"⟩
theorem rule_3bed69c150c6_30 (e : Evidence) :
    review check_3bed69c150c6_30 e = .missing ↔ gap check_3bed69c150c6_30 e :=
  gap_iff check_3bed69c150c6_30 e
example : tests check_3bed69c150c6_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第二十八条（节选）　龙虎山管委会和龟峰管委会应当建立健全安全保障制度，
建立与健全事项
-/
def check_f49e4e0b1b01_28 : Rule := ⟨.both, "龙虎山管委会和龟峰管委会", "安全保障制度"⟩
theorem rule_f49e4e0b1b01_28 (e : Evidence) :
    review check_f49e4e0b1b01_28 e = .missing ↔ gap check_f49e4e0b1b01_28 e :=
  gap_iff check_f49e4e0b1b01_28 e
example : tests check_f49e4e0b1b01_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
