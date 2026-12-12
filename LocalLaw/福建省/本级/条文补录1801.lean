import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第七条（节选）　实验区应当按照深化行政体制改革的要求，遵循精简、统一、效能的原则，
依明示要求办理
-/
def check_f566009be44a_7 : Rule := ⟨"实验区", .instruction, "按照深化行政体制改革的要求", "遵循精简、统一、效能的原则"⟩
theorem rule_f566009be44a_7 (e : Evidence) :
    review check_f566009be44a_7 e = .missing ↔ gap check_f566009be44a_7 e :=
  gap_iff check_f566009be44a_7 e
example : tests check_f566009be44a_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第二十四条（节选）　实验区应当按照建设国际旅游岛的要求，优化旅游产业布局，
依明示要求办理
-/
def check_f566009be44a_24 : Rule := ⟨"实验区", .instruction, "按照建设国际旅游岛的要求", "优化旅游产业布局"⟩
theorem rule_f566009be44a_24 (e : Evidence) :
    review check_f566009be44a_24 e = .missing ↔ gap check_f566009be44a_24 e :=
  gap_iff check_f566009be44a_24 e
example : tests check_f566009be44a_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第三十条（节选）　实验区应当根据发展需要，建立与国际惯例相衔接的商事登记制度，
根据实际情况办理
-/
def check_f566009be44a_30 : Rule := ⟨"实验区", .circumstance, "根据发展需要", "建立与国际惯例相衔接的商事登记制度"⟩
theorem rule_f566009be44a_30 (e : Evidence) :
    review check_f566009be44a_30 e = .missing ↔ gap check_f566009be44a_30 e :=
  gap_iff check_f566009be44a_30 e
example : tests check_f566009be44a_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第十七条（节选）　设计、施工、监理单位应当依照有关法律、法规规定，严格履行职责，
依明示要求办理
-/
def check_2dcc2e042df1_17 : Rule := ⟨"设计、施工、监理单位", .instruction, "依照有关法律、法规规定", "严格履行职责"⟩
theorem rule_2dcc2e042df1_17 (e : Evidence) :
    review check_2dcc2e042df1_17 e = .missing ↔ gap check_2dcc2e042df1_17 e :=
  gap_iff check_2dcc2e042df1_17 e
example : tests check_2dcc2e042df1_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第四条（节选）　经营者应当依据生产经营成本和市场供求状况，遵循合法、公开、公平和诚实信用的原则定价。
根据实际情况办理
-/
def check_888be99381b8_4 : Rule := ⟨"经营者", .circumstance, "依据生产经营成本和市场供求状况", "遵循合法、公开、公平和诚实信用的原则定价"⟩
theorem rule_888be99381b8_4 (e : Evidence) :
    review check_888be99381b8_4 e = .missing ↔ gap check_888be99381b8_4 e :=
  gap_iff check_888be99381b8_4 e
example : tests check_888be99381b8_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第十条（节选）　省人民政府应当根据各地区功能定位、发展规划以及环保安全等相关规定，制定完善产业引导政策，
依明示要求办理
-/
def check_4cd3ec951b68_10 : Rule := ⟨"省人民政府", .instruction, "根据各地区功能定位、发展规划以及环保安全等相关规定", "制定完善产业引导政策"⟩
theorem rule_4cd3ec951b68_10 (e : Evidence) :
    review check_4cd3ec951b68_10 e = .missing ↔ gap check_4cd3ec951b68_10 e :=
  gap_iff check_4cd3ec951b68_10 e
example : tests check_4cd3ec951b68_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第五十六条（节选）　制定与市场主体生产经营活动密切相关的地方性法规、地方政府规章和行政规范性文件时，应当结合实际，确定是否为市场主体留出必要的适应调整期；
结合特定情况办理
-/
def check_4cd3ec951b68_56 : Rule := ⟨"制定与市场主体生产经营活动密切相关的地方性法规、地方政府规章和行政规范性文件时，", .consider, "结合实际", "确定是否为市场主体留出必要的适应调整期"⟩
theorem rule_4cd3ec951b68_56 (e : Evidence) :
    review check_4cd3ec951b68_56 e = .missing ↔ gap check_4cd3ec951b68_56 e :=
  gap_iff check_4cd3ec951b68_56 e
example : tests check_4cd3ec951b68_56 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第六条（节选）　有关人民团体、社会团体和社会组织应当结合实际，做好公共文化服务相关工作。
结合特定情况办理
-/
def check_21e41f5ac9d3_6 : Rule := ⟨"有关人民团体、社会团体和社会组织", .consider, "结合实际", "做好公共文化服务相关工作"⟩
theorem rule_21e41f5ac9d3_6 (e : Evidence) :
    review check_21e41f5ac9d3_6 e = .missing ↔ gap check_21e41f5ac9d3_6 e :=
  gap_iff check_21e41f5ac9d3_6 e
example : tests check_21e41f5ac9d3_6 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第十六条（节选）　新建、改建和扩建公共文化设施，应当根据老年人、妇女、未成年人、残疾人的实际需要，同步建设符合国家和本省有关工程建设标准的无障碍设施、便利设施。
根据实际情况办理
-/
def check_21e41f5ac9d3_16 : Rule := ⟨"新建、改建和扩建公共文化设施，", .circumstance, "根据老年人、妇女、未成年人、残疾人的实际需要", "同步建设符合国家和本省有关工程建设标准的无障碍设施、便利设施"⟩
theorem rule_21e41f5ac9d3_16 (e : Evidence) :
    review check_21e41f5ac9d3_16 e = .missing ↔ gap check_21e41f5ac9d3_16 e :=
  gap_iff check_21e41f5ac9d3_16 e
example : tests check_21e41f5ac9d3_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第十三条（节选）　从事农田基本建设、森林采伐、造林整地、采矿、取土、挖沙、筑路和其他工程建设活动的单位和个人，必须依照有关法律、法规的规定，采取措施，
依明示要求办理
-/
def check_c793095b1b84_13 : Rule := ⟨"从事农田基本建设、森林采伐、造林整地、采矿、取土、挖沙、筑路和其他工程建设活动的单位和个人，", .instruction, "依照有关法律、法规的规定", "采取措施"⟩
theorem rule_c793095b1b84_13 (e : Evidence) :
    review check_c793095b1b84_13 e = .missing ↔ gap check_c793095b1b84_13 e :=
  gap_iff check_c793095b1b84_13 e
example : tests check_c793095b1b84_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第三十一条（节选）　对建设用地土壤污染风险管控和修复名录中的地块，土壤污染责任人应当按照国家有关规定和土壤污染风险评估报告的要求，采取污染隔离阻断以及土壤、地表水、地下水、空气环境监测等风险管控措施，
依明示要求办理
-/
def check_6460a94dc013_31 : Rule := ⟨"对建设用地土壤污染风险管控和修复名录中的地块，土壤污染责任人", .instruction, "按照国家有关规定和土壤污染风险评估报告的要求", "采取污染隔离阻断以及土壤、地表水、地下水、空气环境监测等风险管控措施"⟩
theorem rule_6460a94dc013_31 (e : Evidence) :
    review check_6460a94dc013_31 e = .missing ↔ gap check_6460a94dc013_31 e :=
  gap_iff check_6460a94dc013_31 e
example : tests check_6460a94dc013_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第十一条（节选）　设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门应当根据本行政区域城乡生活垃圾处理专项规划，制定生活垃圾处理设施建设规划和年度建设计划，
依明示要求办理
-/
def check_d29a035b8004_11 : Rule := ⟨"设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门", .instruction, "根据本行政区域城乡生活垃圾处理专项规划", "制定生活垃圾处理设施建设规划和年度建设计划"⟩
theorem rule_d29a035b8004_11 (e : Evidence) :
    review check_d29a035b8004_11 e = .missing ↔ gap check_d29a035b8004_11 e :=
  gap_iff check_d29a035b8004_11 e
example : tests check_d29a035b8004_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第二十五条（节选）　设区的市、县（市、区）人民政府应当按照生活垃圾分类标准，统一规范可回收物、厨余垃圾、有害垃圾和其他垃圾收集容器的规格、图文标识、颜色。
依明示要求办理
-/
def check_d29a035b8004_25 : Rule := ⟨"设区的市、县（市、区）人民政府", .instruction, "按照生活垃圾分类标准", "统一规范可回收物、厨余垃圾、有害垃圾和其他垃圾收集容器的规格、图文标识、颜色"⟩
theorem rule_d29a035b8004_25 (e : Evidence) :
    review check_d29a035b8004_25 e = .missing ↔ gap check_d29a035b8004_25 e :=
  gap_iff check_d29a035b8004_25 e
example : tests check_d29a035b8004_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第二十六条（节选）　城市市容环境卫生行政主管部门，应当根据城市居住人口密度和流动人口数量以及公共场所等特定地区的需要，制定公共厕所建设规划，
根据实际情况办理
-/
def check_a67a2579b4a4_26 : Rule := ⟨"城市市容环境卫生行政主管部门，", .circumstance, "根据城市居住人口密度和流动人口数量以及公共场所等特定地区的需要", "制定公共厕所建设规划"⟩
theorem rule_a67a2579b4a4_26 (e : Evidence) :
    review check_a67a2579b4a4_26 e = .missing ↔ gap check_a67a2579b4a4_26 e :=
  gap_iff check_a67a2579b4a4_26 e
example : tests check_a67a2579b4a4_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第五条（节选）　地方各级人民政府及有关部门、社会治安综合治理部门、人民法院、人民检察院、人民团体、基层群众性自治组织、企业事业单位和其他社会组织应当按照各自职责，建立纠纷排查调处、稳定风险防范等机制，
依明示要求办理
-/
def check_9f21feb486e4_5 : Rule := ⟨"地方各级人民政府及有关部门、社会治安综合治理部门、人民法院、人民检察院、人民团体、基层群众性自治组织、企业事业单位和其他社会组织", .instruction, "按照各自职责", "建立纠纷排查调处、稳定风险防范等机制"⟩
theorem rule_9f21feb486e4_5 (e : Evidence) :
    review check_9f21feb486e4_5 e = .missing ↔ gap check_9f21feb486e4_5 e :=
  gap_iff check_9f21feb486e4_5 e
example : tests check_9f21feb486e4_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第六十七条（节选）　从事垃圾焚烧发电的运营单位应当按照国家和本省有关规定，安装大气污染物排放等自动监控设备，
依明示要求办理
-/
def check_451fcd34a361_67 : Rule := ⟨"从事垃圾焚烧发电的运营单位", .instruction, "按照国家和本省有关规定", "安装大气污染物排放等自动监控设备"⟩
theorem rule_451fcd34a361_67 (e : Evidence) :
    review check_451fcd34a361_67 e = .missing ↔ gap check_451fcd34a361_67 e :=
  gap_iff check_451fcd34a361_67 e
example : tests check_451fcd34a361_67 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第四条（节选）　县级以上地方人民政府民政、人力资源和社会保障、财政、人事、教育、卫生等有关部门，应当按照各自职责，做好见义勇为人员的奖励和保护的相关工作。
依明示要求办理
-/
def check_0f8ef197873c_4 : Rule := ⟨"县级以上地方人民政府民政、人力资源和社会保障、财政、人事、教育、卫生等有关部门，", .instruction, "按照各自职责", "做好见义勇为人员的奖励和保护的相关工作"⟩
theorem rule_0f8ef197873c_4 (e : Evidence) :
    review check_0f8ef197873c_4 e = .missing ↔ gap check_0f8ef197873c_4 e :=
  gap_iff check_0f8ef197873c_4 e
example : tests check_0f8ef197873c_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第十四条（节选）　村（居）民委员会成员中，应当按照法律法规和本省妇女发展纲要规定，保证有适当数量的妇女成员。
依明示要求办理
-/
def check_6b6067f62677_14 : Rule := ⟨"村（居）民委员会成员中，", .instruction, "按照法律法规和本省妇女发展纲要规定", "保证有适当数量的妇女成员"⟩
theorem rule_6b6067f62677_14 (e : Evidence) :
    review check_6b6067f62677_14 e = .missing ↔ gap check_6b6067f62677_14 e :=
  gap_iff check_6b6067f62677_14 e
example : tests check_6b6067f62677_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第五十四条（节选）　地方各级人民政府、有关部门、村（居）民委员会以及负有法定救助义务的组织和个人应当按照各自职责，做好拐卖与绑架妇女的报告、解救、安置、救助和关爱等工作。
依明示要求办理
-/
def check_6b6067f62677_54 : Rule := ⟨"地方各级人民政府、有关部门、村（居）民委员会以及负有法定救助义务的组织和个人", .instruction, "按照各自职责", "做好拐卖与绑架妇女的报告、解救、安置、救助和关爱等工作"⟩
theorem rule_6b6067f62677_54 (e : Evidence) :
    review check_6b6067f62677_54 e = .missing ↔ gap check_6b6067f62677_54 e :=
  gap_iff check_6b6067f62677_54 e
example : tests check_6b6067f62677_54 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第四十六条（节选）　地方各级人民政府每年应当根据实际情况，给予工会一定的经费补助。
根据实际情况办理
-/
def check_e6a3cf3b0c02_46 : Rule := ⟨"地方各级人民政府每年", .circumstance, "根据实际情况", "给予工会一定的经费补助"⟩
theorem rule_e6a3cf3b0c02_46 (e : Evidence) :
    review check_e6a3cf3b0c02_46 e = .missing ↔ gap check_e6a3cf3b0c02_46 e :=
  gap_iff check_e6a3cf3b0c02_46 e
example : tests check_e6a3cf3b0c02_46 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第四十五条（节选）　国家机关、人民团体、企业事业单位以及其他组织应当根据工作职责，确定工作目标、任务、责任部门和责任人。
依明示要求办理
-/
def check_55dd285e32aa_45 : Rule := ⟨"国家机关、人民团体、企业事业单位以及其他组织", .instruction, "根据工作职责", "确定工作目标、任务、责任部门和责任人"⟩
theorem rule_55dd285e32aa_45 (e : Evidence) :
    review check_55dd285e32aa_45 e = .missing ↔ gap check_55dd285e32aa_45 e :=
  gap_iff check_55dd285e32aa_45 e
example : tests check_55dd285e32aa_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第六条（节选）　村集体应当根据收支平衡的原则，编制年度财务计划。
依明示要求办理
-/
def check_a4e5b9f52cc8_6 : Rule := ⟨"村集体", .instruction, "根据收支平衡的原则", "编制年度财务计划"⟩
theorem rule_a4e5b9f52cc8_6 (e : Evidence) :
    review check_a4e5b9f52cc8_6 e = .missing ↔ gap check_a4e5b9f52cc8_6 e :=
  gap_iff check_a4e5b9f52cc8_6 e
example : tests check_a4e5b9f52cc8_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第十七条（节选）　村集体应当依照有关规定，提取固定资产折旧。
依明示要求办理
-/
def check_a4e5b9f52cc8_17 : Rule := ⟨"村集体", .instruction, "依照有关规定", "提取固定资产折旧"⟩
theorem rule_a4e5b9f52cc8_17 (e : Evidence) :
    review check_a4e5b9f52cc8_17 e = .missing ↔ gap check_a4e5b9f52cc8_17 e :=
  gap_iff check_a4e5b9f52cc8_17 e
example : tests check_a4e5b9f52cc8_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第二十六条（节选）　村集体应当按照国家统一的会计制度，设置会计科目，
依明示要求办理
-/
def check_a4e5b9f52cc8_26 : Rule := ⟨"村集体", .instruction, "按照国家统一的会计制度", "设置会计科目"⟩
theorem rule_a4e5b9f52cc8_26 (e : Evidence) :
    review check_a4e5b9f52cc8_26 e = .missing ↔ gap check_a4e5b9f52cc8_26 e :=
  gap_iff check_a4e5b9f52cc8_26 e
example : tests check_a4e5b9f52cc8_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc623d3d61
原文节选
第六条（节选）　机关、团体、企业事业单位和其他组织应当依照国家有关规定，确定本单位文件材料的归档范围和保管期限，
依明示要求办理
-/
def check_e1e500a7f7be_6 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .instruction, "依照国家有关规定", "确定本单位文件材料的归档范围和保管期限"⟩
theorem rule_e1e500a7f7be_6 (e : Evidence) :
    review check_e1e500a7f7be_6 e = .missing ↔ gap check_e1e500a7f7be_6 e :=
  gap_iff check_e1e500a7f7be_6 e
example : tests check_e1e500a7f7be_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第十五条（节选）　在森林防火期内，地方各级人民政府应当根据有关规定，组织林区有关单位和个人，
依明示要求办理
-/
def check_7241dc953955_15 : Rule := ⟨"在森林防火期内，地方各级人民政府", .instruction, "根据有关规定", "组织林区有关单位和个人"⟩
theorem rule_7241dc953955_15 (e : Evidence) :
    review check_7241dc953955_15 e = .missing ↔ gap check_7241dc953955_15 e :=
  gap_iff check_7241dc953955_15 e
example : tests check_7241dc953955_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第二十三条（节选）　在城村汉城遗址保护区内进行开发和展示活动，应当按照保护规划，坚持以汉城遗址为主体的原则，
依明示要求办理
-/
def check_0bc4ca759e9e_23 : Rule := ⟨"在城村汉城遗址保护区内进行开发和展示活动，", .instruction, "按照保护规划", "坚持以汉城遗址为主体的原则"⟩
theorem rule_0bc4ca759e9e_23 (e : Evidence) :
    review check_0bc4ca759e9e_23 e = .missing ↔ gap check_0bc4ca759e9e_23 e :=
  gap_iff check_0bc4ca759e9e_23 e
example : tests check_0bc4ca759e9e_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第十六条（节选）　县级以上地方人民政府应当根据国家和本省重大发展战略、发展规划、产业政策以及本地区经济社会发展需要，建立投资项目协调机制，
根据实际情况办理
-/
def check_7598e0f34fdd_16 : Rule := ⟨"县级以上地方人民政府", .circumstance, "根据国家和本省重大发展战略、发展规划、产业政策以及本地区经济社会发展需要", "建立投资项目协调机制"⟩
theorem rule_7598e0f34fdd_16 (e : Evidence) :
    review check_7598e0f34fdd_16 e = .missing ↔ gap check_7598e0f34fdd_16 e :=
  gap_iff check_7598e0f34fdd_16 e
example : tests check_7598e0f34fdd_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第二十四条（节选）　在地下水限制开采区，设区的市、县（市、区）人民政府水行政主管部门应当按照限制开采总量的要求，调整井点布局和控制取水量。
依明示要求办理
-/
def check_2cd644869775_24 : Rule := ⟨"在地下水限制开采区，设区的市、县（市、区）人民政府水行政主管部门", .instruction, "按照限制开采总量的要求", "调整井点布局和控制取水量"⟩
theorem rule_2cd644869775_24 (e : Evidence) :
    review check_2cd644869775_24 e = .missing ↔ gap check_2cd644869775_24 e :=
  gap_iff check_2cd644869775_24 e
example : tests check_2cd644869775_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第十二条（节选）　县级以上地方人民政府应当根据湿地保护的需要和湿地资源的变化情况，及时调整、补充湿地名录，
根据实际情况办理
-/
def check_34bc449f8e32_12 : Rule := ⟨"县级以上地方人民政府", .circumstance, "根据湿地保护的需要和湿地资源的变化情况", "及时调整、补充湿地名录"⟩
theorem rule_34bc449f8e32_12 (e : Evidence) :
    review check_34bc449f8e32_12 e = .missing ↔ gap check_34bc449f8e32_12 e :=
  gap_iff check_34bc449f8e32_12 e
example : tests check_34bc449f8e32_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第十一条（节选）　县级人民政府应当根据生态公益林建设与保护规划、生态公益林面积指标控制要求和当地生态保护建设的实际需要，组织区划界定生态公益林的具体范围，
根据实际情况办理
-/
def check_f4396bc09c9d_11 : Rule := ⟨"县级人民政府", .circumstance, "根据生态公益林建设与保护规划、生态公益林面积指标控制要求和当地生态保护建设的实际需要", "组织区划界定生态公益林的具体范围"⟩
theorem rule_f4396bc09c9d_11 (e : Evidence) :
    review check_f4396bc09c9d_11 e = .missing ↔ gap check_f4396bc09c9d_11 e :=
  gap_iff check_f4396bc09c9d_11 e
example : tests check_f4396bc09c9d_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第十六条（节选）　县级以上地方人民政府有关部门应当按照简化、便民的原则，及时办理相关手续，
依明示要求办理
-/
def check_28cf3d04b0e9_16 : Rule := ⟨"县级以上地方人民政府有关部门", .instruction, "按照简化、便民的原则", "及时办理相关手续"⟩
theorem rule_28cf3d04b0e9_16 (e : Evidence) :
    review check_28cf3d04b0e9_16 e = .missing ↔ gap check_28cf3d04b0e9_16 e :=
  gap_iff check_28cf3d04b0e9_16 e
example : tests check_28cf3d04b0e9_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第十条（节选）　县级以上地方人民政府科学技术、教育、工业和信息化、自然资源、生态环境、农业农村、文化和旅游、卫生健康、体育、气象、地震等部门，科学技术协会及其他有关单位、社会团体应当结合本行业特点和实际情况，组织开展相关科普活动。
结合特定情况办理
-/
def check_d253e906b541_10 : Rule := ⟨"县级以上地方人民政府科学技术、教育、工业和信息化、自然资源、生态环境、农业农村、文化和旅游、卫生健康、体育、气象、地震等部门，科学技术协会及其他有关单位、社会团体", .consider, "结合本行业特点和实际情况", "组织开展相关科普活动"⟩
theorem rule_d253e906b541_10 (e : Evidence) :
    review check_d253e906b541_10 e = .missing ↔ gap check_d253e906b541_10 e :=
  gap_iff check_d253e906b541_10 e
example : tests check_d253e906b541_10 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第十九条（节选）　医疗卫生机构、影剧院、体育场馆、文化馆、图书馆、宾馆饭店、车站、码头、公园、商场（店）、机场、网吧等各类公共场所的经营管理单位，应当根据各自特点，开展面向公众的科普宣传。
根据实际情况办理
-/
def check_d253e906b541_19 : Rule := ⟨"医疗卫生机构、影剧院、体育场馆、文化馆、图书馆、宾馆饭店、车站、码头、公园、商场（店）、机场、网吧等各类公共场所的经营管理单位，", .circumstance, "根据各自特点", "开展面向公众的科普宣传"⟩
theorem rule_d253e906b541_19 (e : Evidence) :
    review check_d253e906b541_19 e = .missing ↔ gap check_d253e906b541_19 e :=
  gap_iff check_d253e906b541_19 e
example : tests check_d253e906b541_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第二十六条（节选）　为保证通航和流域水环境安全，水电枢纽运行调度时，应当根据上游来水条件，保证下泄流量不小于设计最小下泄流量。
根据实际情况办理
-/
def check_8279be21f511_26 : Rule := ⟨"为保证通航和流域水环境安全，水电枢纽运行调度时，", .circumstance, "根据上游来水条件", "保证下泄流量不小于设计最小下泄流量"⟩
theorem rule_8279be21f511_26 (e : Evidence) :
    review check_8279be21f511_26 e = .missing ↔ gap check_8279be21f511_26 e :=
  gap_iff check_8279be21f511_26 e
example : tests check_8279be21f511_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第七条（节选）　省、设区的市人民政府有关部门应当根据本行政区域节能中长期专项规划，分别编制工业、建筑、交通运输、农业、公共机构等领域的节能专项规划，
依明示要求办理
-/
def check_d3d7983851b4_7 : Rule := ⟨"省、设区的市人民政府有关部门", .instruction, "根据本行政区域节能中长期专项规划", "分别编制工业、建筑、交通运输、农业、公共机构等领域的节能专项规划"⟩
theorem rule_d3d7983851b4_7 (e : Evidence) :
    review check_d3d7983851b4_7 e = .missing ↔ gap check_d3d7983851b4_7 e :=
  gap_iff check_d3d7983851b4_7 e
example : tests check_d3d7983851b4_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第二十一条（节选）　设区的市、县（市）人民政府应当根据本行政区域城市总体规划编制出租汽车客运行业发展规划，合理确定本行政区域出租汽车客运发展的规模，
依明示要求办理
-/
def check_5a4237eca946_21 : Rule := ⟨"设区的市、县（市）人民政府", .instruction, "根据本行政区域城市总体规划编制出租汽车客运行业发展规划", "合理确定本行政区域出租汽车客运发展的规模"⟩
theorem rule_5a4237eca946_21 (e : Evidence) :
    review check_5a4237eca946_21 e = .missing ↔ gap check_5a4237eca946_21 e :=
  gap_iff check_5a4237eca946_21 e
example : tests check_5a4237eca946_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第十四条（节选）　省人民政府和闽江、九龙江流域所在设区的市人民政府应当根据本行政区域的生态环境和资源利用状况，编制生态环境分区管控方案，
根据实际情况办理
-/
def check_c69bb6a47609_14 : Rule := ⟨"省人民政府和闽江、九龙江流域所在设区的市人民政府", .circumstance, "根据本行政区域的生态环境和资源利用状况", "编制生态环境分区管控方案"⟩
theorem rule_c69bb6a47609_14 (e : Evidence) :
    review check_c69bb6a47609_14 e = .missing ↔ gap check_c69bb6a47609_14 e :=
  gap_iff check_c69bb6a47609_14 e
example : tests check_c69bb6a47609_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第四十二条（节选）　省人民政府及其有关部门，以及闽江、九龙江流域所在设区的市、县（市、区）人民政府应当按照流域相关发展规划、国土空间规划和生态环境分区管控的要求，优化产业结构和产业布局，
依明示要求办理
-/
def check_c69bb6a47609_42 : Rule := ⟨"省人民政府及其有关部门，以及闽江、九龙江流域所在设区的市、县（市、区）人民政府", .instruction, "按照流域相关发展规划、国土空间规划和生态环境分区管控的要求", "优化产业结构和产业布局"⟩
theorem rule_c69bb6a47609_42 (e : Evidence) :
    review check_c69bb6a47609_42 e = .missing ↔ gap check_c69bb6a47609_42 e :=
  gap_iff check_c69bb6a47609_42 e
example : tests check_c69bb6a47609_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第四十五条（节选）　闽江、九龙江流域县级以上地方人民政府应当按照以水定城、以水定人、以水定地、以水定产和提高水资源利用效率的原则，加强节水型城市建设，
依明示要求办理
-/
def check_c69bb6a47609_45 : Rule := ⟨"闽江、九龙江流域县级以上地方人民政府", .instruction, "按照以水定城、以水定人、以水定地、以水定产和提高水资源利用效率的原则", "加强节水型城市建设"⟩
theorem rule_c69bb6a47609_45 (e : Evidence) :
    review check_c69bb6a47609_45 e = .missing ↔ gap check_c69bb6a47609_45 e :=
  gap_iff check_c69bb6a47609_45 e
example : tests check_c69bb6a47609_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第四十六条（节选）　闽江、九龙江流域县级以上地方人民政府应当按照城乡融合、绿色发展的要求，统筹规划、建设与管理，
依明示要求办理
-/
def check_c69bb6a47609_46 : Rule := ⟨"闽江、九龙江流域县级以上地方人民政府", .instruction, "按照城乡融合、绿色发展的要求", "统筹规划、建设与管理"⟩
theorem rule_c69bb6a47609_46 (e : Evidence) :
    review check_c69bb6a47609_46 e = .missing ↔ gap check_c69bb6a47609_46 e :=
  gap_iff check_c69bb6a47609_46 e
example : tests check_c69bb6a47609_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第四十八条（节选）　闽江、九龙江流域县级以上地方人民政府应当按照有关法律法规规定和严格保护生态环境原则，合理优化畜禽养殖布局，
依明示要求办理
-/
def check_c69bb6a47609_48 : Rule := ⟨"闽江、九龙江流域县级以上地方人民政府", .instruction, "按照有关法律法规规定和严格保护生态环境原则", "合理优化畜禽养殖布局"⟩
theorem rule_c69bb6a47609_48 (e : Evidence) :
    review check_c69bb6a47609_48 e = .missing ↔ gap check_c69bb6a47609_48 e :=
  gap_iff check_c69bb6a47609_48 e
example : tests check_c69bb6a47609_48 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第三条（节选）　用人单位应当依照法律法规的规定，履行工资支付、社会保险、劳动保护等基本义务，
依明示要求办理
-/
def check_b5b6bf305be7_3 : Rule := ⟨"用人单位", .instruction, "依照法律法规的规定", "履行工资支付、社会保险、劳动保护等基本义务"⟩
theorem rule_b5b6bf305be7_3 (e : Evidence) :
    review check_b5b6bf305be7_3 e = .missing ↔ gap check_b5b6bf305be7_3 e :=
  gap_iff check_b5b6bf305be7_3 e
example : tests check_b5b6bf305be7_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
