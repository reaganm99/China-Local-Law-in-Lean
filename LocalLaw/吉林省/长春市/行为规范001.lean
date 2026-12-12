import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
-/
/- 原文节选　第二十七条　专门委员会应当在会议召开五日前，将会议通知和会议材料送交专门委员会组成人员。 -/
def norm_0aaffe2a5415_27 : Norm := ⟨"专门委员会", "在会议召开五日前，将会议通知和会议材料送交专门委员会组成人员", .require⟩
theorem cases_0aaffe2a5415_27 : Cases norm_0aaffe2a5415_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　专门委员会应当建立委员会办公会议制度。 -/
def norm_0aaffe2a5415_31 : Norm := ⟨"专门委员会", "建立委员会办公会议制度", .require⟩
theorem cases_0aaffe2a5415_31 : Cases norm_0aaffe2a5415_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　专门委员会非驻会组成人员应当妥善处理好专门委员会工作与其他工作的关系。 -/
def norm_0aaffe2a5415_33 : Norm := ⟨"专门委员会非驻会组成人员", "妥善处理好专门委员会工作与其他工作的关系", .require⟩
theorem cases_0aaffe2a5415_33 : Cases norm_0aaffe2a5415_33 .aligned .opposed := obligation _ _

/- 《长春市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1
-/
/- 原文节选　第十二条　主任会议组成人员和列席人员应当按时到会。 -/
def norm_9cd8f479527a_12 : Norm := ⟨"主任会议组成人员和列席人员", "按时到会", .require⟩
theorem cases_9cd8f479527a_12 : Cases norm_9cd8f479527a_12 .aligned .opposed := obligation _ _

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
-/
/- 原文节选　第四条　常务委员会应当全面加强自身建设，成为自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关。 -/
def norm_9873515ea450_4 : Norm := ⟨"常务委员会", "全面加强自身建设，成为自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关", .require⟩
theorem cases_9873515ea450_4 : Cases norm_9873515ea450_4 .aligned .opposed := obligation _ _

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
-/
/- 原文节选　第五条　市人民代表大会代表应当认真履职，积极参加大会的审议、表决和选举等活动，严格遵守会议纪律。 -/
def norm_ba56b5dabdff_5 : Norm := ⟨"市人民代表大会代表", "认真履职，积极参加大会的审议、表决和选举等活动，严格遵守会议纪律", .require⟩
theorem cases_ba56b5dabdff_5 : Cases norm_ba56b5dabdff_5 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　调查委员会应当向市人民代表大会提出调查报告。 -/
def norm_ba56b5dabdff_67 : Norm := ⟨"调查委员会", "向市人民代表大会提出调查报告", .require⟩
theorem cases_ba56b5dabdff_67 : Cases norm_ba56b5dabdff_67 .aligned .opposed := obligation _ _

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
-/
/- 原文节选　第十一条　市人民政府应当按照国家“证照分离”改革要求，对所有涉企经营许可事项进行分类管理，为企业取得营业执照后开展相关经营活动，提供便利。 -/
def norm_45549668c7df_11 : Norm := ⟨"市人民政府", "按照国家“证照分离”改革要求，对所有涉企经营许可事项进行分类管理，为企业取得营业执照后开展相关经营活动，提供便利", .require⟩
theorem cases_45549668c7df_11 : Cases norm_45549668c7df_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当按照国家有关规定，优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程，实现全流程网上办理，推行并联审批、多图联审、多测合一、市政公用联合报装、联合验收等方式，提高审批效能。 -/
def norm_45549668c7df_35 : Norm := ⟨"市人民政府", "按照国家有关规定，优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程，实现全流程网上办理，推行并联审批、多图联审、多测合一、市政公用联合报装、联合验收等方式，提高审批效能", .require⟩
theorem cases_45549668c7df_35 : Cases norm_45549668c7df_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　不动产登记机构应当按照国家有关规定，压缩办理时间，优化办理流程，实行不动产登记、交易和缴税一窗受理，不动产转移登记与水、电、气、过户协同办理，提供不动产登记信息网上查询和现场自助查询服务。 -/
def norm_45549668c7df_37 : Norm := ⟨"不动产登记机构", "按照国家有关规定，压缩办理时间，优化办理流程，实行不动产登记、交易和缴税一窗受理，不动产转移登记与水、电、气、过户协同办理，提供不动产登记信息网上查询和现场自助查询服务", .require⟩
theorem cases_45549668c7df_37 : Cases norm_45549668c7df_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当建立政务服务机构、政务服务平台、政务服务热线“好差评”制度，实现政务服务事项、评价对象、服务渠道全覆盖，确保每个政务服务事项均可评价。 -/
def norm_45549668c7df_39 : Norm := ⟨"市人民政府", "建立政务服务机构、政务服务平台、政务服务热线“好差评”制度，实现政务服务事项、评价对象、服务渠道全覆盖，确保每个政务服务事项均可评价", .require⟩
theorem cases_45549668c7df_39 : Cases norm_45549668c7df_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府应当编制行政审批中介服务事项清单，并向社会公布。 -/
def norm_45549668c7df_40 : Norm := ⟨"市人民政府", "编制行政审批中介服务事项清单，并向社会公布", .require⟩
theorem cases_45549668c7df_40 : Cases norm_45549668c7df_40 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　市人民政府应当实施创新型企业培育工程，强化企业在科技创新决策、研发投入、科研组织、成果转化等方面主体地位，推进产学研协同创新，培育一批核心技术能力突出、集成创新能力强的创新型领军企业。 -/
def norm_45549668c7df_50 : Norm := ⟨"市人民政府", "实施创新型企业培育工程，强化企业在科技创新决策、研发投入、科研组织、成果转化等方面主体地位，推进产学研协同创新，培育一批核心技术能力突出、集成创新能力强的创新型领军企业", .require⟩
theorem cases_45549668c7df_50 : Cases norm_45549668c7df_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市人民政府应当促进技术市场平台建设，统筹战略科技力量，汇聚科技创新资源，加强平台建设系统布局和功能整合，提升科技创新平台集聚效应，打造以国家级、省级重大平台为主要牵引的科技创新平台体系，全力推进知识创新、技术创新、协同创新。 -/
def norm_45549668c7df_51 : Norm := ⟨"市人民政府", "促进技术市场平台建设，统筹战略科技力量，汇聚科技创新资源，加强平台建设系统布局和功能整合，提升科技创新平台集聚效应，打造以国家级、省级重大平台为主要牵引的科技创新平台体系，全力推进知识创新、技术创新、协同创新", .require⟩
theorem cases_45549668c7df_51 : Cases norm_45549668c7df_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市人民政府应当推进科技创新全链条的科技服务体系建设，创新科技服务模式，引进新型科技服务主体，建设科技服务新场景。 -/
def norm_45549668c7df_52 : Norm := ⟨"市人民政府", "推进科技创新全链条的科技服务体系建设，创新科技服务模式，引进新型科技服务主体，建设科技服务新场景", .require⟩
theorem cases_45549668c7df_52 : Cases norm_45549668c7df_52 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　市人民政府应当进一步提升对外开放水平，强化开放平台引领作用，加快陆港型国家物流枢纽建设，提升经济外向度水平。 -/
def norm_45549668c7df_63 : Norm := ⟨"市人民政府", "进一步提升对外开放水平，强化开放平台引领作用，加快陆港型国家物流枢纽建设，提升经济外向度水平", .require⟩
theorem cases_45549668c7df_63 : Cases norm_45549668c7df_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　行政执法机关应当全面落实行政执法公示制度、执法全过程记录制度和重大执法决定法制审核制度，促进严格规范公正文明执法，维护经营主体合法权益。 -/
def norm_45549668c7df_67 : Norm := ⟨"行政执法机关", "全面落实行政执法公示制度、执法全过程记录制度和重大执法决定法制审核制度，促进严格规范公正文明执法，维护经营主体合法权益", .require⟩
theorem cases_45549668c7df_67 : Cases norm_45549668c7df_67 .aligned .opposed := obligation _ _

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
-/
/- 原文节选　第六条　各级人民政府应当加强对老年人工作的领导。 -/
def norm_80470668d3a0_6 : Norm := ⟨"各级人民政府", "加强对老年人工作的领导", .require⟩
theorem cases_80470668d3a0_6 : Cases norm_80470668d3a0_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公共交通部门应当为老年人乘车（机）提供方便，建立和健全为老年人服务的特殊设施和制度。 -/
def norm_80470668d3a0_22 : Norm := ⟨"公共交通部门", "为老年人乘车（机）提供方便，建立和健全为老年人服务的特殊设施和制度", .require⟩
theorem cases_80470668d3a0_22 : Cases norm_80470668d3a0_22 .aligned .opposed := obligation _ _

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
-/
/- 原文节选　第十六条　任何组织和个人不得侵占、破坏公共体育设施。 -/
def norm_a12901c45cbf_16 : Norm := ⟨"任何组织和个人", "侵占、破坏公共体育设施", .forbid⟩
theorem cases_a12901c45cbf_16 : Cases norm_a12901c45cbf_16 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　体育行政部门应当对从事全民健身活动服务的单位和个人进行信息化管理，向社会公示体育设施的地址、开放时间、服务项目、收费标准等信息。 -/
def norm_a12901c45cbf_29 : Norm := ⟨"体育行政部门", "对从事全民健身活动服务的单位和个人进行信息化管理，向社会公示体育设施的地址、开放时间、服务项目、收费标准等信息", .require⟩
theorem cases_a12901c45cbf_29 : Cases norm_a12901c45cbf_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　体育行政部门应当建立国民体质监测系统，定期向社会公布市民体质状况。 -/
def norm_a12901c45cbf_30 : Norm := ⟨"体育行政部门", "建立国民体质监测系统，定期向社会公布市民体质状况", .require⟩
theorem cases_a12901c45cbf_30 : Cases norm_a12901c45cbf_30 .aligned .opposed := obligation _ _

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
-/
/- 原文节选　第五条　各级人民政府应当加强对农业技术推广工作的领导，组织有关部门和单位采取措施，促进农业技术推广事业的发展，加快农业技术的普及应用，发展高产、优质、高效益的农业。 -/
def norm_f2cfa542b52f_5 : Norm := ⟨"各级人民政府", "加强对农业技术推广工作的领导，组织有关部门和单位采取措施，促进农业技术推广事业的发展，加快农业技术的普及应用，发展高产、优质、高效益的农业", .require⟩
theorem cases_f2cfa542b52f_5 : Cases norm_f2cfa542b52f_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当鼓励和支持供销合作社、其他企业事业单位、社会团体以及社会各界的科技人员，到农村开展农业技术推广服务活动。 -/
def norm_f2cfa542b52f_19 : Norm := ⟨"各级人民政府", "鼓励和支持供销合作社、其他企业事业单位、社会团体以及社会各界的科技人员，到农村开展农业技术推广服务活动", .require⟩
theorem cases_f2cfa542b52f_19 : Cases norm_f2cfa542b52f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　农业劳动者应当积极应用农业技术。 -/
def norm_f2cfa542b52f_20 : Norm := ⟨"农业劳动者", "积极应用农业技术", .require⟩
theorem cases_f2cfa542b52f_20 : Cases norm_f2cfa542b52f_20 .aligned .opposed := obligation _ _

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
-/
/- 原文节选　第六条　本市各级国家机关应当经常对各民族公民进行爱国主义、社会主义、民主法制和民族政策、民族团结的教育。 -/
def norm_0f14257b68c7_6 : Norm := ⟨"本市各级国家机关", "经常对各民族公民进行爱国主义、社会主义、民主法制和民族政策、民族团结的教育", .require⟩
theorem cases_0f14257b68c7_6 : Cases norm_0f14257b68c7_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　本市各级国家机关应当采取有效措施，培养、选拔和使用少数民族干部。 -/
def norm_0f14257b68c7_12 : Norm := ⟨"本市各级国家机关", "采取有效措施，培养、选拔和使用少数民族干部", .require⟩
theorem cases_0f14257b68c7_12 : Cases norm_0f14257b68c7_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　本市各级国家机关应当保障各少数民族有使用和发展本民族语言文字的自由，并根据需要和条件，按照国家有关规定加强少数民族文字的翻译、出版和教学研究工作。 -/
def norm_0f14257b68c7_15 : Norm := ⟨"本市各级国家机关", "保障各少数民族有使用和发展本民族语言文字的自由，并根据需要和条件，按照国家有关规定加强少数民族文字的翻译、出版和教学研究工作", .require⟩
theorem cases_0f14257b68c7_15 : Cases norm_0f14257b68c7_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　金融部门应当根据法律、法规和国家其他有关规定，对民族乡发展经济方面的贷款给予照顾。 -/
def norm_0f14257b68c7_20 : Norm := ⟨"金融部门", "根据法律、法规和国家其他有关规定，对民族乡发展经济方面的贷款给予照顾", .require⟩
theorem cases_0f14257b68c7_20 : Cases norm_0f14257b68c7_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　本市各级人民政府的有关部门应当有计划地集中一些财力、物力重点解决民族乡、少数民族聚居村在交通、通讯、水利、电力等方面的发展问题。 -/
def norm_0f14257b68c7_21 : Norm := ⟨"本市各级人民政府的有关部门", "有计划地集中一些财力、物力重点解决民族乡、少数民族聚居村在交通、通讯、水利、电力等方面的发展问题", .require⟩
theorem cases_0f14257b68c7_21 : Cases norm_0f14257b68c7_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市各级国家机关应当根据少数民族的特点和需要，帮助和扶持少数民族加速发展教育、科技、文化、卫生、体育事业。 -/
def norm_0f14257b68c7_23 : Norm := ⟨"市各级国家机关", "根据少数民族的特点和需要，帮助和扶持少数民族加速发展教育、科技、文化、卫生、体育事业", .require⟩
theorem cases_0f14257b68c7_23 : Cases norm_0f14257b68c7_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市各级人民政府应当根据财力，有计划地安排一些资金，改善民族中、小学办学条件，提高教学质量。 -/
def norm_0f14257b68c7_24 : Norm := ⟨"市各级人民政府", "根据财力，有计划地安排一些资金，改善民族中、小学办学条件，提高教学质量", .require⟩
theorem cases_0f14257b68c7_24 : Cases norm_0f14257b68c7_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　本市各级人民政府应当在少数民族中加强计划生育的宣传、教育和指导工作。 -/
def norm_0f14257b68c7_32 : Norm := ⟨"本市各级人民政府", "在少数民族中加强计划生育的宣传、教育和指导工作", .require⟩
theorem cases_0f14257b68c7_32 : Cases norm_0f14257b68c7_32 .aligned .opposed := obligation _ _

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
-/
/- 原文节选　第五条　市人民政府应当将散装水泥和预拌混凝土、预拌砂浆推广应用工作纳入国民经济和社会发展规划。 -/
def norm_5123af847c24_5 : Norm := ⟨"市人民政府", "将散装水泥和预拌混凝土、预拌砂浆推广应用工作纳入国民经济和社会发展规划", .require⟩
theorem cases_5123af847c24_5 : Cases norm_5123af847c24_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　水泥生产企业（含水泥粉磨站）和使用单位应当配置散装水泥发放和使用的设施、设备。 -/
def norm_5123af847c24_7 : Norm := ⟨"水泥生产企业（含水泥粉磨站）和使用单位", "配置散装水泥发放和使用的设施、设备", .require⟩
theorem cases_5123af847c24_7 : Cases norm_5123af847c24_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　散装水泥主管部门和散装水泥管理机构应当对散装水泥和预拌混凝土、预拌砂浆的生产、经营、运输、使用情况进行监督检查。 -/
def norm_5123af847c24_19 : Norm := ⟨"散装水泥主管部门和散装水泥管理机构", "对散装水泥和预拌混凝土、预拌砂浆的生产、经营、运输、使用情况进行监督检查", .require⟩
theorem cases_5123af847c24_19 : Cases norm_5123af847c24_19 .aligned .opposed := obligation _ _

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
-/
/- 原文节选　第八条　市人民政府应当建立和完善促进科技创新工作考核制度，定期对县（市）区人民政府及有关部门科技创新目标完成情况进行考核。 -/
def norm_61cff7ee9619_8 : Norm := ⟨"市人民政府", "建立和完善促进科技创新工作考核制度，定期对县（市）区人民政府及有关部门科技创新目标完成情况进行考核", .require⟩
theorem cases_61cff7ee9619_8 : Cases norm_61cff7ee9619_8 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　国有企业应当建立健全有利于技术创新的研究开发投入制度、分配制度和考核评价制度，完善激励约束机制。 -/
def norm_61cff7ee9619_43 : Norm := ⟨"国有企业", "建立健全有利于技术创新的研究开发投入制度、分配制度和考核评价制度，完善激励约束机制", .require⟩
theorem cases_61cff7ee9619_43 : Cases norm_61cff7ee9619_43 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　市人民政府应当实施知识产权战略，鼓励支持知识产权创造、运用，加强知识产权保护，激励自主创新，打造知识产权强市。 -/
def norm_61cff7ee9619_74 : Norm := ⟨"市人民政府", "实施知识产权战略，鼓励支持知识产权创造、运用，加强知识产权保护，激励自主创新，打造知识产权强市", .require⟩
theorem cases_61cff7ee9619_74 : Cases norm_61cff7ee9619_74 .aligned .opposed := obligation _ _

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
-/
/- 原文节选　第二十五条　市民政部门应当会同规划和自然资源等部门、老龄工作机构，根据本市人口、公共服务资源、养老服务需求状况等因素，组织编制全市养老服务设施布局专项规划，经市人民政府批准后，依法纳入城市总体规划。 -/
def norm_9463d9cc8fa7_25 : Norm := ⟨"市民政部门", "会同规划和自然资源等部门、老龄工作机构，根据本市人口、公共服务资源、养老服务需求状况等因素，组织编制全市养老服务设施布局专项规划，经市人民政府批准后，依法纳入城市总体规划", .require⟩
theorem cases_9463d9cc8fa7_25 : Cases norm_9463d9cc8fa7_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　政府投资兴办的养老机构应当优先满足经济困难、独生子女伤残以及独生子女死亡后未再生育或者未收养子女、高龄、孤寡、失能等老年人的入住需求。 -/
def norm_9463d9cc8fa7_30 : Norm := ⟨"政府投资兴办的养老机构", "优先满足经济困难、独生子女伤残以及独生子女死亡后未再生育或者未收养子女、高龄、孤寡、失能等老年人的入住需求", .require⟩
theorem cases_9463d9cc8fa7_30 : Cases norm_9463d9cc8fa7_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　养老机构应当建立健全安全、消防、卫生、财务、应急、值班、服务协议、档案管理等制度，定期开展安全检查，及时消除安全隐患。 -/
def norm_9463d9cc8fa7_31 : Norm := ⟨"养老机构", "建立健全安全、消防、卫生、财务、应急、值班、服务协议、档案管理等制度，定期开展安全检查，及时消除安全隐患", .require⟩
theorem cases_9463d9cc8fa7_31 : Cases norm_9463d9cc8fa7_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　任何单位和个人不得欺骗、误导老年人购买商品和服务。 -/
def norm_9463d9cc8fa7_36 : Norm := ⟨"任何单位和个人", "欺骗、误导老年人购买商品和服务", .forbid⟩
theorem cases_9463d9cc8fa7_36 : Cases norm_9463d9cc8fa7_36 .opposed .aligned := prohibition _ _

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
-/
/- 原文节选　第七条　节能行政主管部门应当依法加强对用能单位能源利用状况的监督检查，委托具有检验测试资质的单位依法对用能单位进行能源利用检测。 -/
def norm_a3affde58831_7 : Norm := ⟨"节能行政主管部门", "依法加强对用能单位能源利用状况的监督检查，委托具有检验测试资质的单位依法对用能单位进行能源利用检测", .require⟩
theorem cases_a3affde58831_7 : Cases norm_a3affde58831_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　重点用能单位应当设立能源管理岗位，由具有节能专业知识、实际工作经验以及工程师以上技术职称的人员管理能源工作，并向市节能行政主管部门备案。 -/
def norm_a3affde58831_9 : Norm := ⟨"重点用能单位", "设立能源管理岗位，由具有节能专业知识、实际工作经验以及工程师以上技术职称的人员管理能源工作，并向市节能行政主管部门备案", .require⟩
theorem cases_a3affde58831_9 : Cases norm_a3affde58831_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　用能单位应当依照国家规定配备相应的计量器具和必要的检测设备，严格能源计量管理，建立能源消耗原始记录、统计台账和技术经济分析制度。 -/
def norm_a3affde58831_12 : Norm := ⟨"用能单位", "依照国家规定配备相应的计量器具和必要的检测设备，严格能源计量管理，建立能源消耗原始记录、统计台账和技术经济分析制度", .require⟩
theorem cases_a3affde58831_12 : Cases norm_a3affde58831_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　用能单位应当逐步淘汰耗能高的设备，采用节能新技术、新工艺。 -/
def norm_a3affde58831_13 : Norm := ⟨"用能单位", "逐步淘汰耗能高的设备，采用节能新技术、新工艺", .require⟩
theorem cases_a3affde58831_13 : Cases norm_a3affde58831_13 .aligned .opposed := obligation _ _

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
-/
/- 原文节选　第六条　市人民政府应当根据汽车产业实际，制定汽开区的产业发展、财政扶持、投资融资等相关政策。 -/
def norm_9a4f77c01dfc_6 : Norm := ⟨"市人民政府", "根据汽车产业实际，制定汽开区的产业发展、财政扶持、投资融资等相关政策", .require⟩
theorem cases_9a4f77c01dfc_6 : Cases norm_9a4f77c01dfc_6 .aligned .opposed := obligation _ _

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
-/
/- 原文节选　第七条　高新区的组织和个人应当遵守法律、法规。 -/
def norm_4604e8b75234_7 : Norm := ⟨"高新区的组织和个人", "遵守法律、法规", .require⟩
theorem cases_4604e8b75234_7 : Cases norm_4604e8b75234_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当按照公开、公正、公平的原则，为组织和个人在高新区从事创新、创业活动给予支持和提供服务，营造有利于创新、创业的良好环境。 -/
def norm_4604e8b75234_8 : Norm := ⟨"各级人民政府", "按照公开、公正、公平的原则，为组织和个人在高新区从事创新、创业活动给予支持和提供服务，营造有利于创新、创业的良好环境", .require⟩
theorem cases_4604e8b75234_8 : Cases norm_4604e8b75234_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府所属部门应当积极协助和支持高新区管委会对高新区实施统一管理。 -/
def norm_4604e8b75234_13 : Norm := ⟨"各级人民政府所属部门", "积极协助和支持高新区管委会对高新区实施统一管理", .require⟩
theorem cases_4604e8b75234_13 : Cases norm_4604e8b75234_13 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　高新区内的企业应当依法建立工会组织。 -/
def norm_4604e8b75234_42 : Norm := ⟨"高新区内的企业", "依法建立工会组织", .require⟩
theorem cases_4604e8b75234_42 : Cases norm_4604e8b75234_42 .aligned .opposed := obligation _ _

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
-/
/- 原文节选　第七条　市人民政府应当将净月潭风景区保护工作纳入国民经济和社会发展计划，保障净月潭风景区生态环境保护的经费投入。 -/
def norm_af72032b615f_7 : Norm := ⟨"市人民政府", "将净月潭风景区保护工作纳入国民经济和社会发展计划，保障净月潭风景区生态环境保护的经费投入", .require⟩
theorem cases_af72032b615f_7 : Cases norm_af72032b615f_7 .aligned .opposed := obligation _ _

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
-/
/- 原文节选　第四条　市人民政府应当将专利事业列入国民经济和社会发展计划，普及专利知识，建立专利评价体系，鼓励专利申请，推动专利实施。 -/
def norm_d78400280e99_4 : Norm := ⟨"市人民政府", "将专利事业列入国民经济和社会发展计划，普及专利知识，建立专利评价体系，鼓励专利申请，推动专利实施", .require⟩
theorem cases_d78400280e99_4 : Cases norm_d78400280e99_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　专利管理部门应当加强专利信息网络建设，为社会提供专利保护信息和其他相关专利信息服务，促进专利信息开发和利用。 -/
def norm_d78400280e99_6 : Norm := ⟨"专利管理部门", "加强专利信息网络建设，为社会提供专利保护信息和其他相关专利信息服务，促进专利信息开发和利用", .require⟩
theorem cases_d78400280e99_6 : Cases norm_d78400280e99_6 .aligned .opposed := obligation _ _

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
-/
/- 原文节选　第二十七条　县（市）区人民政府应当优化本行政区域内乡村发展布局，科学划分集聚提升村、特色保护村、撤并拆迁村、城郊融合村等村庄类型。 -/
def norm_d99aee4c0f45_27 : Norm := ⟨"县（市）区人民政府", "优化本行政区域内乡村发展布局，科学划分集聚提升村、特色保护村、撤并拆迁村、城郊融合村等村庄类型", .require⟩
theorem cases_d99aee4c0f45_27 : Cases norm_d99aee4c0f45_27 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　村民委员会应当充分发挥村规民约、村民自治章程在乡村治理中的积极作用，鼓励和引导村民依法通过民主协商的方式，广泛凝聚共识，共同处理本村公共事务，解决矛盾纠纷。 -/
def norm_d99aee4c0f45_41 : Norm := ⟨"村民委员会", "充分发挥村规民约、村民自治章程在乡村治理中的积极作用，鼓励和引导村民依法通过民主协商的方式，广泛凝聚共识，共同处理本村公共事务，解决矛盾纠纷", .require⟩
theorem cases_d99aee4c0f45_41 : Cases norm_d99aee4c0f45_41 .aligned .opposed := obligation _ _

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
-/
/- 原文节选　第八条　用人单位应当建立健全人才管理制度，落实人才政策，为人才创造性劳动提供保障。 -/
def norm_fd0676113048_8 : Norm := ⟨"用人单位", "建立健全人才管理制度，落实人才政策，为人才创造性劳动提供保障", .require⟩
theorem cases_fd0676113048_8 : Cases norm_fd0676113048_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　用人单位应当发挥人才培养主体作用，建立梯次人才培养制度，科学制定与实施职工教育培训计划，建立培训福利机制，促进人才持续成长。 -/
def norm_fd0676113048_24 : Norm := ⟨"用人单位", "发挥人才培养主体作用，建立梯次人才培养制度，科学制定与实施职工教育培训计划，建立培训福利机制，促进人才持续成长", .require⟩
theorem cases_fd0676113048_24 : Cases norm_fd0676113048_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当制定并实施高层次人才培养计划，推动高层次人才的培养、集聚。 -/
def norm_fd0676113048_25 : Norm := ⟨"市人民政府", "制定并实施高层次人才培养计划，推动高层次人才的培养、集聚", .require⟩
theorem cases_fd0676113048_25 : Cases norm_fd0676113048_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当制定并实施卓越工程师培养计划，采取校企合作形式，建设汽车、光电、新材料研发等特色工程师学院，打造具有突出技术创新能力、善于解决复杂工程问题的工程师队伍。 -/
def norm_fd0676113048_26 : Norm := ⟨"市人民政府", "制定并实施卓越工程师培养计划，采取校企合作形式，建设汽车、光电、新材料研发等特色工程师学院，打造具有突出技术创新能力、善于解决复杂工程问题的工程师队伍", .require⟩
theorem cases_fd0676113048_26 : Cases norm_fd0676113048_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当加强技能人才培养，加快高技能人才培训基地和技能大师工作室建设，组织选派优秀高技能人才赴国（境）外研修学习，支持企事业单位设立技能人才培养平台、评选首席技师，加强技能人才队伍建设。 -/
def norm_fd0676113048_27 : Norm := ⟨"市人民政府", "加强技能人才培养，加快高技能人才培训基地和技能大师工作室建设，组织选派优秀高技能人才赴国（境）外研修学习，支持企事业单位设立技能人才培养平台、评选首席技师，加强技能人才队伍建设", .require⟩
theorem cases_fd0676113048_27 : Cases norm_fd0676113048_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当建立健全有利于企业家健康成长和创新经营的体制机制，加强在企业战略管理、市场开拓、创新经营模式、资本市场与投融资等方面的培训，推行职业经理人制度，壮大职业经营管理人员和优秀企业家队伍。 -/
def norm_fd0676113048_28 : Norm := ⟨"市人民政府", "建立健全有利于企业家健康成长和创新经营的体制机制，加强在企业战略管理、市场开拓、创新经营模式、资本市场与投融资等方面的培训，推行职业经理人制度，壮大职业经营管理人员和优秀企业家队伍", .require⟩
theorem cases_fd0676113048_28 : Cases norm_fd0676113048_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当建立和完善继续教育体系，根据经济社会发展和科技进步的需要，编制继续教育中长期规划，完善政策，逐年加大投入，促进继续教育事业的发展。 -/
def norm_fd0676113048_32 : Norm := ⟨"市人民政府", "建立和完善继续教育体系，根据经济社会发展和科技进步的需要，编制继续教育中长期规划，完善政策，逐年加大投入，促进继续教育事业的发展", .require⟩
theorem cases_fd0676113048_32 : Cases norm_fd0676113048_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当完善知识、技术、技能等生产要素按贡献参与分配的产权激励制度。 -/
def norm_fd0676113048_36 : Norm := ⟨"市人民政府", "完善知识、技术、技能等生产要素按贡献参与分配的产权激励制度", .require⟩
theorem cases_fd0676113048_36 : Cases norm_fd0676113048_36 .aligned .opposed := obligation _ _

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
-/
/- 原文节选　第五条　市人民政府应当将伊通河城区段治理、保护、利用纳入国民经济和社会发展规划，治理保护资金列入市年度财政预算。 -/
def norm_e9fe6c53d35b_5 : Norm := ⟨"市人民政府", "将伊通河城区段治理、保护、利用纳入国民经济和社会发展规划，治理保护资金列入市年度财政预算", .require⟩
theorem cases_e9fe6c53d35b_5 : Cases norm_e9fe6c53d35b_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市水行政主管部门应当会同有关部门编制伊通河城区段治理、保护、利用的总体规划和专业规划，报市人民政府批准后实施。 -/
def norm_e9fe6c53d35b_6 : Norm := ⟨"市水行政主管部门", "会同有关部门编制伊通河城区段治理、保护、利用的总体规划和专业规划，报市人民政府批准后实施", .require⟩
theorem cases_e9fe6c53d35b_6 : Cases norm_e9fe6c53d35b_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市有关行政主管部门应当加强伊通河城区段水生态系统保护与修复，制定完善城市排水设施和污水处理设施计划，限期实现雨水、污水分流。 -/
def norm_e9fe6c53d35b_14 : Norm := ⟨"市有关行政主管部门", "加强伊通河城区段水生态系统保护与修复，制定完善城市排水设施和污水处理设施计划，限期实现雨水、污水分流", .require⟩
theorem cases_e9fe6c53d35b_14 : Cases norm_e9fe6c53d35b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得擅自占用伊通河城区段两岸汇水沟道或者利用其排放工业废水及生活污水。 -/
def norm_e9fe6c53d35b_16 : Norm := ⟨"任何单位和个人", "擅自占用伊通河城区段两岸汇水沟道或者利用其排放工业废水及生活污水", .forbid⟩
theorem cases_e9fe6c53d35b_16 : Cases norm_e9fe6c53d35b_16 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　任何单位和个人不得侵占或者毁坏水利、市政、园林、公用、环保、安全等公共设施。 -/
def norm_e9fe6c53d35b_20 : Norm := ⟨"任何单位和个人", "侵占或者毁坏水利、市政、园林、公用、环保、安全等公共设施", .forbid⟩
theorem cases_e9fe6c53d35b_20 : Cases norm_e9fe6c53d35b_20 .opposed .aligned := prohibition _ _

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
-/
/- 原文节选　第六条　市人民政府应当加强对住房公积金管理工作的领导。 -/
def norm_d5befb561a8b_6 : Norm := ⟨"市人民政府", "加强对住房公积金管理工作的领导", .require⟩
theorem cases_d5befb561a8b_6 : Cases norm_d5befb561a8b_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　本市行政区域内的单位及其职工应当按照规定缴存住房公积金。 -/
def norm_d5befb561a8b_12 : Norm := ⟨"本市行政区域内的单位及其职工", "按照规定缴存住房公积金", .require⟩
theorem cases_d5befb561a8b_12 : Cases norm_d5befb561a8b_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　财政部门应当将本级预算单位的住房公积金列入同级预算，并及时拨付给单位，由单位按月足额缴纳给市住房公积金管理中心。 -/
def norm_d5befb561a8b_23 : Norm := ⟨"财政部门", "将本级预算单位的住房公积金列入同级预算，并及时拨付给单位，由单位按月足额缴纳给市住房公积金管理中心", .require⟩
theorem cases_d5befb561a8b_23 : Cases norm_d5befb561a8b_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市财政部门应当加强对本市住房公积金归集、提取和使用情况的监督，并向市住房公积金管理委员会通报。 -/
def norm_d5befb561a8b_33 : Norm := ⟨"市财政部门", "加强对本市住房公积金归集、提取和使用情况的监督，并向市住房公积金管理委员会通报", .require⟩
theorem cases_d5befb561a8b_33 : Cases norm_d5befb561a8b_33 .aligned .opposed := obligation _ _

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
-/
/- 原文节选　第二十一条　任何单位和个人不得擅自改装、拆除或者迁移城市公共供水设施。 -/
def norm_7b8391d0e3f8_21 : Norm := ⟨"任何单位和个人", "擅自改装、拆除或者迁移城市公共供水设施", .forbid⟩
theorem cases_7b8391d0e3f8_21 : Cases norm_7b8391d0e3f8_21 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　城市公共供水企业应当制定涉及水源、水质、供水设施等突发事件处置的供水应急预案，建立应急救援组织，配备救援器材设备，并定期组织应急处置演练。 -/
def norm_7b8391d0e3f8_32 : Norm := ⟨"城市公共供水企业", "制定涉及水源、水质、供水设施等突发事件处置的供水应急预案，建立应急救援组织，配备救援器材设备，并定期组织应急处置演练", .require⟩
theorem cases_7b8391d0e3f8_32 : Cases norm_7b8391d0e3f8_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市供水企业应当建立健全水质检测机构和检测制度，按照国家有关规定检测水源水、出厂水和管网水的水质，做好各项检测分析资料和水质报表存档、报送工作。 -/
def norm_7b8391d0e3f8_34 : Norm := ⟨"城市供水企业", "建立健全水质检测机构和检测制度，按照国家有关规定检测水源水、出厂水和管网水的水质，做好各项检测分析资料和水质报表存档、报送工作", .require⟩
theorem cases_7b8391d0e3f8_34 : Cases norm_7b8391d0e3f8_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市供水企业应当按照国家有关规定设置管网测压点，做好水压监测工作，确保供水管网的压力符合国家规定的标准。 -/
def norm_7b8391d0e3f8_36 : Norm := ⟨"城市供水企业", "按照国家有关规定设置管网测压点，做好水压监测工作，确保供水管网的压力符合国家规定的标准", .require⟩
theorem cases_7b8391d0e3f8_36 : Cases norm_7b8391d0e3f8_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市供水企业应当保持不间断供水。 -/
def norm_7b8391d0e3f8_37 : Norm := ⟨"城市供水企业", "保持不间断供水", .require⟩
theorem cases_7b8391d0e3f8_37 : Cases norm_7b8391d0e3f8_37 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　卫生健康主管部门应当对农村饮用水供水卫生情况定期进行监督检测，保障农村饮用水供水水质安全。 -/
def norm_7b8391d0e3f8_52 : Norm := ⟨"卫生健康主管部门", "对农村饮用水供水卫生情况定期进行监督检测，保障农村饮用水供水水质安全", .require⟩
theorem cases_7b8391d0e3f8_52 : Cases norm_7b8391d0e3f8_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县（市）区人民政府应当划定农村饮用水水源保护和供水设施安全保护控制范围。 -/
def norm_7b8391d0e3f8_53 : Norm := ⟨"县（市）区人民政府", "划定农村饮用水水源保护和供水设施安全保护控制范围", .require⟩
theorem cases_7b8391d0e3f8_53 : Cases norm_7b8391d0e3f8_53 .aligned .opposed := obligation _ _

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
-/
/- 原文节选　第六条　统计部门应当按照国家和省有关规定建立健全中小企业统计监测制度，加强对中小企业统计调查和监测分析，评估中小企业发展状况，定期发布有关信息，及时准确反映中小企业发展情况。 -/
def norm_4fb0b796d6ac_6 : Norm := ⟨"统计部门", "按照国家和省有关规定建立健全中小企业统计监测制度，加强对中小企业统计调查和监测分析，评估中小企业发展状况，定期发布有关信息，及时准确反映中小企业发展情况", .require⟩
theorem cases_4fb0b796d6ac_6 : Cases norm_4fb0b796d6ac_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当在本级预算中安排中小企业发展专项资金。 -/
def norm_4fb0b796d6ac_8 : Norm := ⟨"市人民政府", "在本级预算中安排中小企业发展专项资金", .require⟩
theorem cases_4fb0b796d6ac_8 : Cases norm_4fb0b796d6ac_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当设立中小企业发展基金。 -/
def norm_4fb0b796d6ac_9 : Norm := ⟨"市人民政府", "设立中小企业发展基金", .require⟩
theorem cases_4fb0b796d6ac_9 : Cases norm_4fb0b796d6ac_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　税务部门应当公开促进中小企业发展的税费优惠政策和办税服务指南，明确公开发布平台，加强宣传，指导和帮助中小企业办理税收优惠。 -/
def norm_4fb0b796d6ac_10 : Norm := ⟨"税务部门", "公开促进中小企业发展的税费优惠政策和办税服务指南，明确公开发布平台，加强宣传，指导和帮助中小企业办理税收优惠", .require⟩
theorem cases_4fb0b796d6ac_10 : Cases norm_4fb0b796d6ac_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　人力资源和社会保障等部门应当鼓励和支持各类创业培训机构，对有创业意愿和处于创业初期的创业者，开展创业辅导和培训。 -/
def norm_4fb0b796d6ac_18 : Norm := ⟨"人力资源和社会保障等部门", "鼓励和支持各类创业培训机构，对有创业意愿和处于创业初期的创业者，开展创业辅导和培训", .require⟩
theorem cases_4fb0b796d6ac_18 : Cases norm_4fb0b796d6ac_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市场监督管理部门应当为中小企业提供知识产权咨询辅导和专业培训，引导中小企业规范内部知识产权管理，提高中小企业知识产权创造、运用、保护的能力。 -/
def norm_4fb0b796d6ac_33 : Norm := ⟨"市场监督管理部门", "为中小企业提供知识产权咨询辅导和专业培训，引导中小企业规范内部知识产权管理，提高中小企业知识产权创造、运用、保护的能力", .require⟩
theorem cases_4fb0b796d6ac_33 : Cases norm_4fb0b796d6ac_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当建立健全以市级中小企业服务机构为龙头，县（市）区中小企业服务机构为骨干，公益性和专业性社会化服务机构为成员的中小企业公共服务体系，免费或者低成本为中小企业提供服务。 -/
def norm_4fb0b796d6ac_34 : Norm := ⟨"市人民政府", "建立健全以市级中小企业服务机构为龙头，县（市）区中小企业服务机构为骨干，公益性和专业性社会化服务机构为成员的中小企业公共服务体系，免费或者低成本为中小企业提供服务", .require⟩
theorem cases_4fb0b796d6ac_34 : Cases norm_4fb0b796d6ac_34 .aligned .opposed := obligation _ _

/- 《长春市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a
-/
/- 原文节选　第六条　公安机关应当会同有关部门采取多种形式，开展公共交通治安防范知识宣传教育，增强公众治安防范意识，提高自救和救生能力。 -/
def norm_9f34d4ba9c4c_6 : Norm := ⟨"公安机关", "会同有关部门采取多种形式，开展公共交通治安防范知识宣传教育，增强公众治安防范意识，提高自救和救生能力", .require⟩
theorem cases_9f34d4ba9c4c_6 : Cases norm_9f34d4ba9c4c_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公共交通企业应当依照有关法律、法规的规定，落实对相关人员进行安全背景审查、配备安保人员和相应设施设备等安全防范责任。 -/
def norm_9f34d4ba9c4c_8 : Norm := ⟨"公共交通企业", "依照有关法律、法规的规定，落实对相关人员进行安全背景审查、配备安保人员和相应设施设备等安全防范责任", .require⟩
theorem cases_9f34d4ba9c4c_8 : Cases norm_9f34d4ba9c4c_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公共交通企业应当关注重点岗位人员的身体、心理状况和行为习惯，对重点岗位人员定期开展身体检查、心理疏导，及时采取有效措施防范重点岗位人员身体、心理状况或者行为异常导致运营安全事故和违法犯罪行为的发生。 -/
def norm_9f34d4ba9c4c_9 : Norm := ⟨"公共交通企业", "关注重点岗位人员的身体、心理状况和行为习惯，对重点岗位人员定期开展身体检查、心理疏导，及时采取有效措施防范重点岗位人员身体、心理状况或者行为异常导致运营安全事故和违法犯罪行为的发生", .require⟩
theorem cases_9f34d4ba9c4c_9 : Cases norm_9f34d4ba9c4c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公共交通经营者应当建立治安防范教育培训制度，对从业人员组织开展有关法律、法规、安全防范、应急处置能力以及相关专业知识等方面的培训。 -/
def norm_9f34d4ba9c4c_10 : Norm := ⟨"公共交通经营者", "建立治安防范教育培训制度，对从业人员组织开展有关法律、法规、安全防范、应急处置能力以及相关专业知识等方面的培训", .require⟩
theorem cases_9f34d4ba9c4c_10 : Cases norm_9f34d4ba9c4c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公共交通经营者应当依法落实网络安全等级保护制度和数据安全保护责任，严格数据安全保护和管理，提高安全防范和抗风险能力。 -/
def norm_9f34d4ba9c4c_13 : Norm := ⟨"公共交通经营者", "依法落实网络安全等级保护制度和数据安全保护责任，严格数据安全保护和管理，提高安全防范和抗风险能力", .require⟩
theorem cases_9f34d4ba9c4c_13 : Cases norm_9f34d4ba9c4c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　公共交通经营者应当制定公共交通治安突发事件应急救援预案，配备相应的救援人员和装备，并定期开展应急演练。 -/
def norm_9f34d4ba9c4c_14 : Norm := ⟨"公共交通经营者", "制定公共交通治安突发事件应急救援预案，配备相应的救援人员和装备，并定期开展应急演练", .require⟩
theorem cases_9f34d4ba9c4c_14 : Cases norm_9f34d4ba9c4c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公共交通经营者应当在公共交通工具、场站内，通过图文展示、视频播放、语音播报等方式开展治安防范知识宣传教育。 -/
def norm_9f34d4ba9c4c_15 : Norm := ⟨"公共交通经营者", "在公共交通工具、场站内，通过图文展示、视频播放、语音播报等方式开展治安防范知识宣传教育", .require⟩
theorem cases_9f34d4ba9c4c_15 : Cases norm_9f34d4ba9c4c_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公共交通经营者应当按照国家规定建立并落实安全检查制度。 -/
def norm_9f34d4ba9c4c_16 : Norm := ⟨"公共交通经营者", "按照国家规定建立并落实安全检查制度", .require⟩
theorem cases_9f34d4ba9c4c_16 : Cases norm_9f34d4ba9c4c_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　网络预约出租汽车平台公司应当按照国家规定实施安全风险预警，对接入平台的订单实时监控，发现异常情况时，跟踪研判，主动处理。 -/
def norm_9f34d4ba9c4c_17 : Norm := ⟨"网络预约出租汽车平台公司", "按照国家规定实施安全风险预警，对接入平台的订单实时监控，发现异常情况时，跟踪研判，主动处理", .require⟩
theorem cases_9f34d4ba9c4c_17 : Cases norm_9f34d4ba9c4c_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　公安机关应当会同交通运输、应急管理、城市管理、市场监督管理等部门和消防救援机构及有关单位，统筹公共交通治安管理力量，建立健全治安管理联勤联动工作机制，并协同落实突发事件等紧急情况下的联防联控措施。 -/
def norm_9f34d4ba9c4c_34 : Norm := ⟨"公安机关", "会同交通运输、应急管理、城市管理、市场监督管理等部门和消防救援机构及有关单位，统筹公共交通治安管理力量，建立健全治安管理联勤联动工作机制，并协同落实突发事件等紧急情况下的联防联控措施", .require⟩
theorem cases_9f34d4ba9c4c_34 : Cases norm_9f34d4ba9c4c_34 .aligned .opposed := obligation _ _

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
-/
/- 原文节选　第八条　市园林绿化主管部门应当会同市城乡规划等相关部门，根据城市总体规划及城市绿地系统规划，按照市民出行五百米见公园绿地的要求，编制本市公园建设与保护专项规划，向社会公布，征求公众意见后，报市人民政府批准。 -/
def norm_5dd8178d2b35_8 : Norm := ⟨"市园林绿化主管部门", "会同市城乡规划等相关部门，根据城市总体规划及城市绿地系统规划，按照市民出行五百米见公园绿地的要求，编制本市公园建设与保护专项规划，向社会公布，征求公众意见后，报市人民政府批准", .require⟩
theorem cases_5dd8178d2b35_8 : Cases norm_5dd8178d2b35_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市城乡规划主管部门应当会同市园林绿化主管部门划定公园保护范围。 -/
def norm_5dd8178d2b35_16 : Norm := ⟨"市城乡规划主管部门", "会同市园林绿化主管部门划定公园保护范围", .require⟩
theorem cases_5dd8178d2b35_16 : Cases norm_5dd8178d2b35_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　园林绿化主管部门应当加强对园内观赏动物的饲养、保护、繁育和研究，增加珍贵动物种类数量，依法做好动物的引进、交换、调配工作。 -/
def norm_5dd8178d2b35_26 : Norm := ⟨"园林绿化主管部门", "加强对园内观赏动物的饲养、保护、繁育和研究，增加珍贵动物种类数量，依法做好动物的引进、交换、调配工作", .require⟩
theorem cases_5dd8178d2b35_26 : Cases norm_5dd8178d2b35_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　园林绿化主管部门应当依据有关规定，加强对公园内的古树名木、雕塑作品和文物古迹的保护。 -/
def norm_5dd8178d2b35_27 : Norm := ⟨"园林绿化主管部门", "依据有关规定，加强对公园内的古树名木、雕塑作品和文物古迹的保护", .require⟩
theorem cases_5dd8178d2b35_27 : Cases norm_5dd8178d2b35_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　园林绿化主管部门应当按照园林植物栽植和养护的技术规程，加强对园林植物的养护和管理。 -/
def norm_5dd8178d2b35_28 : Norm := ⟨"园林绿化主管部门", "按照园林植物栽植和养护的技术规程，加强对园林植物的养护和管理", .require⟩
theorem cases_5dd8178d2b35_28 : Cases norm_5dd8178d2b35_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　园林绿化主管部门应当定期开展健康有益的科学普及和文化、体育活动，抵制封建迷信活动和有伤风化等不良行为。 -/
def norm_5dd8178d2b35_34 : Norm := ⟨"园林绿化主管部门", "定期开展健康有益的科学普及和文化、体育活动，抵制封建迷信活动和有伤风化等不良行为", .require⟩
theorem cases_5dd8178d2b35_34 : Cases norm_5dd8178d2b35_34 .aligned .opposed := obligation _ _

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
-/
/- 原文节选　第三十六条　犬类协会应当制定行业规则，加强行业自律、发挥行业服务和协调作用。 -/
def norm_f608e370159b_36 : Norm := ⟨"犬类协会", "制定行业规则，加强行业自律、发挥行业服务和协调作用", .require⟩
theorem cases_f608e370159b_36 : Cases norm_f608e370159b_36 .aligned .opposed := obligation _ _

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
-/
/- 原文节选　第七条　养老服务行业协会应当加强行业自律和诚信建设，建立健全行业规范，推动实施养老服务标准，引导和规范养老服务发展。 -/
def norm_1f7058b70cb9_7 : Norm := ⟨"养老服务行业协会", "加强行业自律和诚信建设，建立健全行业规范，推动实施养老服务标准，引导和规范养老服务发展", .require⟩
theorem cases_1f7058b70cb9_7 : Cases norm_1f7058b70cb9_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　家庭成员应当尊重、照料和关心老年人，树立优良家风，弘扬孝亲敬老的传统美德。 -/
def norm_1f7058b70cb9_8 : Norm := ⟨"家庭成员", "尊重、照料和关心老年人，树立优良家风，弘扬孝亲敬老的传统美德", .require⟩
theorem cases_1f7058b70cb9_8 : Cases norm_1f7058b70cb9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市民政部门应当会同市规划和自然资源等部门，根据本市老年人口、公共服务资源、养老服务需求状况等因素，组织编制全市养老服务设施专项规划，经市人民政府批准后组织实施。 -/
def norm_1f7058b70cb9_11 : Norm := ⟨"市民政部门", "会同市规划和自然资源等部门，根据本市老年人口、公共服务资源、养老服务需求状况等因素，组织编制全市养老服务设施专项规划，经市人民政府批准后组织实施", .require⟩
theorem cases_1f7058b70cb9_11 : Cases norm_1f7058b70cb9_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县（市）区人民政府应当依托和整合现有资源，建设综合嵌入式社区居家养老服务中心等居家社区养老服务场所。 -/
def norm_1f7058b70cb9_22 : Norm := ⟨"县（市）区人民政府", "依托和整合现有资源，建设综合嵌入式社区居家养老服务中心等居家社区养老服务场所", .require⟩
theorem cases_1f7058b70cb9_22 : Cases norm_1f7058b70cb9_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当统筹推进老年教育，建立和完善各级老年教育网络，为老年人提供线上线下相结合的教育服务。 -/
def norm_1f7058b70cb9_33 : Norm := ⟨"市人民政府", "统筹推进老年教育，建立和完善各级老年教育网络，为老年人提供线上线下相结合的教育服务", .require⟩
theorem cases_1f7058b70cb9_33 : Cases norm_1f7058b70cb9_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　公办养老机构应当在满足特困人员集中供养需求的前提下，优先保障经济困难的孤寡、失能、高龄、计划生育特殊家庭等老年人的服务需求。 -/
def norm_1f7058b70cb9_38 : Norm := ⟨"公办养老机构", "在满足特困人员集中供养需求的前提下，优先保障经济困难的孤寡、失能、高龄、计划生育特殊家庭等老年人的服务需求", .require⟩
theorem cases_1f7058b70cb9_38 : Cases norm_1f7058b70cb9_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　养老机构应当建立入院评估制度。 -/
def norm_1f7058b70cb9_40 : Norm := ⟨"养老机构", "建立入院评估制度", .require⟩
theorem cases_1f7058b70cb9_40 : Cases norm_1f7058b70cb9_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　养老机构应当与接受服务的老年人或者其代理人签订服务合同，明确各方权利和义务。 -/
def norm_1f7058b70cb9_42 : Norm := ⟨"养老机构", "与接受服务的老年人或者其代理人签订服务合同，明确各方权利和义务", .require⟩
theorem cases_1f7058b70cb9_42 : Cases norm_1f7058b70cb9_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　养老机构应当按照国家有关规定，配备必要的养老护理员以及其他专业技术人员，加强安全生产管理，承担安全生产主体责任，建立健全建筑、消防、食品药品、传染病防治、安全值守、设施设备和康复辅具等安全管理制度，定期开展安全检查，及时消除安全隐患。 -/
def norm_1f7058b70cb9_43 : Norm := ⟨"养老机构", "按照国家有关规定，配备必要的养老护理员以及其他专业技术人员，加强安全生产管理，承担安全生产主体责任，建立健全建筑、消防、食品药品、传染病防治、安全值守、设施设备和康复辅具等安全管理制度，定期开展安全检查，及时消除安全隐患", .require⟩
theorem cases_1f7058b70cb9_43 : Cases norm_1f7058b70cb9_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　养老机构应当针对自然灾害、事故灾难、公共卫生事件和社会安全事件制定突发事件应急预案，配备必要的应急救援器材，定期组织开展应急演练。 -/
def norm_1f7058b70cb9_45 : Norm := ⟨"养老机构", "针对自然灾害、事故灾难、公共卫生事件和社会安全事件制定突发事件应急预案，配备必要的应急救援器材，定期组织开展应急演练", .require⟩
theorem cases_1f7058b70cb9_45 : Cases norm_1f7058b70cb9_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市人民政府应当建立健全长期护理保险制度、完善专业化长期照护服务体系，满足老年人的护理需求。 -/
def norm_1f7058b70cb9_56 : Norm := ⟨"市人民政府", "建立健全长期护理保险制度、完善专业化长期照护服务体系，满足老年人的护理需求", .require⟩
theorem cases_1f7058b70cb9_56 : Cases norm_1f7058b70cb9_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　养老服务机构不得招录有歧视、侮辱、虐待、遗弃老年人等违法记录的人员从事养老服务工作。 -/
def norm_1f7058b70cb9_59 : Norm := ⟨"养老服务机构", "招录有歧视、侮辱、虐待、遗弃老年人等违法记录的人员从事养老服务工作", .forbid⟩
theorem cases_1f7058b70cb9_59 : Cases norm_1f7058b70cb9_59 .opposed .aligned := prohibition _ _

/- 原文节选　第六十三条　民政部门应当会同人力资源社会保障部门开发养老服务社会工作岗位，广泛吸纳养老服务专业人才、专业社会工作者从事养老服务工作。 -/
def norm_1f7058b70cb9_63 : Norm := ⟨"民政部门", "会同人力资源社会保障部门开发养老服务社会工作岗位，广泛吸纳养老服务专业人才、专业社会工作者从事养老服务工作", .require⟩
theorem cases_1f7058b70cb9_63 : Cases norm_1f7058b70cb9_63 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　市人民政府应当定期发布基本养老服务清单，明确基本养老公共服务项目、服务对象、服务方式、服务标准和责任主体。 -/
def norm_1f7058b70cb9_70 : Norm := ⟨"市人民政府", "定期发布基本养老服务清单，明确基本养老公共服务项目、服务对象、服务方式、服务标准和责任主体", .require⟩
theorem cases_1f7058b70cb9_70 : Cases norm_1f7058b70cb9_70 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　民政部门应当建立健全养老机构等级评定制度，定期对养老机构的设施设备、人员配备、管理水平、服务质量、社会信誉等进行综合评定。 -/
def norm_1f7058b70cb9_73 : Norm := ⟨"民政部门", "建立健全养老机构等级评定制度，定期对养老机构的设施设备、人员配备、管理水平、服务质量、社会信誉等进行综合评定", .require⟩
theorem cases_1f7058b70cb9_73 : Cases norm_1f7058b70cb9_73 .aligned .opposed := obligation _ _

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
-/
/- 原文节选　第十九条　农业机械管理部门应当对农业机械维修单位和个人的技术资质条件进行检查和年度审验。 -/
def norm_9a302beea501_19 : Norm := ⟨"农业机械管理部门", "对农业机械维修单位和个人的技术资质条件进行检查和年度审验", .require⟩
theorem cases_9a302beea501_19 : Cases norm_9a302beea501_19 .aligned .opposed := obligation _ _

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
-/
/- 原文节选　第五条　市人民政府应当做好农村供水相关工作，根据实际情况对县（市）区人民政府农村供水工作提供财政支持。 -/
def norm_6c3174938729_5 : Norm := ⟨"市人民政府", "做好农村供水相关工作，根据实际情况对县（市）区人民政府农村供水工作提供财政支持", .require⟩
theorem cases_6c3174938729_5 : Cases norm_6c3174938729_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县（市）区人民政府水行政主管部门应当会同有关部门编制本行政区域的农村供水规划，经本级人民政府批准后实施，并报省和市人民政府水行政主管部门备案。 -/
def norm_6c3174938729_9 : Norm := ⟨"县（市）区人民政府水行政主管部门", "会同有关部门编制本行政区域的农村供水规划，经本级人民政府批准后实施，并报省和市人民政府水行政主管部门备案", .require⟩
theorem cases_6c3174938729_9 : Cases norm_6c3174938729_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　卫生健康主管部门应当会同水行政主管部门按照规定组织开展农村供水工程水质检测监测和卫生学评价等工作，建立健全水质检测监测结果共享和问题通报机制，将水质检测监测结果以及发现的水质问题及时反馈供水单位。 -/
def norm_6c3174938729_15 : Norm := ⟨"卫生健康主管部门", "会同水行政主管部门按照规定组织开展农村供水工程水质检测监测和卫生学评价等工作，建立健全水质检测监测结果共享和问题通报机制，将水质检测监测结果以及发现的水质问题及时反馈供水单位", .require⟩
theorem cases_6c3174938729_15 : Cases norm_6c3174938729_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县（市）区人民政府应当对农村供水工程实施统一管理，制定运行管理办法，明确运行管理机构，建立经费保障制度，及时进行维修养护，确保工程稳定运行、水量充足、水质达标。 -/
def norm_6c3174938729_16 : Norm := ⟨"县（市）区人民政府", "对农村供水工程实施统一管理，制定运行管理办法，明确运行管理机构，建立经费保障制度，及时进行维修养护，确保工程稳定运行、水量充足、水质达标", .require⟩
theorem cases_6c3174938729_16 : Cases norm_6c3174938729_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　供水单位应当按照国家和省相关技术标准和规范购置、安装、维护和更换水表。 -/
def norm_6c3174938729_21 : Norm := ⟨"供水单位", "按照国家和省相关技术标准和规范购置、安装、维护和更换水表", .require⟩
theorem cases_6c3174938729_21 : Cases norm_6c3174938729_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县（市）区人民政府水行政主管部门应当建立监督检查机制，对本行政区域内农村供水工程定期进行监督检查，对供水单位以及管理人员存在违章操作，损坏供水工程设施设备、偷水窃水等违法违规行为，依法进行查处。 -/
def norm_6c3174938729_26 : Norm := ⟨"县（市）区人民政府水行政主管部门", "建立监督检查机制，对本行政区域内农村供水工程定期进行监督检查，对供水单位以及管理人员存在违章操作，损坏供水工程设施设备、偷水窃水等违法违规行为，依法进行查处", .require⟩
theorem cases_6c3174938729_26 : Cases norm_6c3174938729_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　生态环境主管部门应当会同水行政主管等部门及供水单位，建立农村饮用水水源巡查制度，发现影响饮用水水源安全的行为，及时制止，并依法予以处理，或者转交有关部门处理。 -/
def norm_6c3174938729_27 : Norm := ⟨"生态环境主管部门", "会同水行政主管等部门及供水单位，建立农村饮用水水源巡查制度，发现影响饮用水水源安全的行为，及时制止，并依法予以处理，或者转交有关部门处理", .require⟩
theorem cases_6c3174938729_27 : Cases norm_6c3174938729_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　卫生健康主管部门应当按照规定组织开展农村供水的卫生监督工作，依法查处涉及农村供水卫生安全的违法行为。 -/
def norm_6c3174938729_28 : Norm := ⟨"卫生健康主管部门", "按照规定组织开展农村供水的卫生监督工作，依法查处涉及农村供水卫生安全的违法行为", .require⟩
theorem cases_6c3174938729_28 : Cases norm_6c3174938729_28 .aligned .opposed := obligation _ _

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
-/
/- 原文节选　第十七条　村民委员会应当组织实施村规民约，通过创建星级农户、美丽庭院等活动，引导村民形成文明乡风民风。 -/
def norm_b66879de6dcf_17 : Norm := ⟨"村民委员会", "组织实施村规民约，通过创建星级农户、美丽庭院等活动，引导村民形成文明乡风民风", .require⟩
theorem cases_b66879de6dcf_17 : Cases norm_b66879de6dcf_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县（市）区人民政府应当建立健全符合当地实际、方式多样的生活垃圾收运处置体系。 -/
def norm_b66879de6dcf_21 : Norm := ⟨"县（市）区人民政府", "建立健全符合当地实际、方式多样的生活垃圾收运处置体系", .require⟩
theorem cases_b66879de6dcf_21 : Cases norm_b66879de6dcf_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　村民委员会应当建立村庄保洁制度，配备保洁人员，就村庄保洁事项与提供保洁服务的单位或者个人进行约定。 -/
def norm_b66879de6dcf_23 : Norm := ⟨"村民委员会", "建立村庄保洁制度，配备保洁人员，就村庄保洁事项与提供保洁服务的单位或者个人进行约定", .require⟩
theorem cases_b66879de6dcf_23 : Cases norm_b66879de6dcf_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县（市）区人民政府应当按照有关法律法规的规定推行适合农村特点的生活垃圾分类和资源化利用方式，引导农民进行垃圾分类，推进农村生活垃圾源头减量。 -/
def norm_b66879de6dcf_24 : Norm := ⟨"县（市）区人民政府", "按照有关法律法规的规定推行适合农村特点的生活垃圾分类和资源化利用方式，引导农民进行垃圾分类，推进农村生活垃圾源头减量", .require⟩
theorem cases_b66879de6dcf_24 : Cases norm_b66879de6dcf_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县（市）区人民政府应当定期开展非正规垃圾堆放点排查、清理工作。 -/
def norm_b66879de6dcf_26 : Norm := ⟨"县（市）区人民政府", "定期开展非正规垃圾堆放点排查、清理工作", .require⟩
theorem cases_b66879de6dcf_26 : Cases norm_b66879de6dcf_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县（市）区人民政府应当划定畜禽禁养、限养区域。 -/
def norm_b66879de6dcf_29 : Norm := ⟨"县（市）区人民政府", "划定畜禽禁养、限养区域", .require⟩
theorem cases_b66879de6dcf_29 : Cases norm_b66879de6dcf_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　村民委员会应当组织开展村庄清洁行动，保持农村环境卫生。 -/
def norm_b66879de6dcf_39 : Norm := ⟨"村民委员会", "组织开展村庄清洁行动，保持农村环境卫生", .require⟩
theorem cases_b66879de6dcf_39 : Cases norm_b66879de6dcf_39 .aligned .opposed := obligation _ _

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
-/
/- 原文节选　第十一条　动物诊疗机构应当在显著位置公示动物诊疗许可证和经过备案的执业兽医资格证书、从业人员基本情况、诊疗收费价格表、监督电话等。 -/
def norm_05eda03d566b_11 : Norm := ⟨"动物诊疗机构", "在显著位置公示动物诊疗许可证和经过备案的执业兽医资格证书、从业人员基本情况、诊疗收费价格表、监督电话等", .require⟩
theorem cases_05eda03d566b_11 : Cases norm_05eda03d566b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　动物诊疗机构应当建立病历、处方、药品、手术、住院、医疗废弃物处置、医源性感染控制和档案管理等诊疗管理制度。 -/
def norm_05eda03d566b_13 : Norm := ⟨"动物诊疗机构", "建立病历、处方、药品、手术、住院、医疗废弃物处置、医源性感染控制和档案管理等诊疗管理制度", .require⟩
theorem cases_05eda03d566b_13 : Cases norm_05eda03d566b_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　动物诊疗机构应当承担诊疗活动中与动物疫病医源性感染有关危险因素的监测、安全防护、消毒、隔离、动物疫情报告工作。 -/
def norm_05eda03d566b_16 : Norm := ⟨"动物诊疗机构", "承担诊疗活动中与动物疫病医源性感染有关危险因素的监测、安全防护、消毒、隔离、动物疫情报告工作", .require⟩
theorem cases_05eda03d566b_16 : Cases norm_05eda03d566b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　动物诊疗机构应当参加当地人民政府组织的动物疫病防治工作，并且按照要求完成疫情监视、疫情控制、疫病防治等工作。 -/
def norm_05eda03d566b_19 : Norm := ⟨"动物诊疗机构", "参加当地人民政府组织的动物疫病防治工作，并且按照要求完成疫情监视、疫情控制、疫病防治等工作", .require⟩
theorem cases_05eda03d566b_19 : Cases norm_05eda03d566b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　动物诊疗机构应当于每年三月底前将上年度动物诊疗活动情况向发证机关报告。 -/
def norm_05eda03d566b_21 : Norm := ⟨"动物诊疗机构", "于每年三月底前将上年度动物诊疗活动情况向发证机关报告", .require⟩
theorem cases_05eda03d566b_21 : Cases norm_05eda03d566b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　动物诊疗机构应当按照国家有关规定处理病死动物、动物病理组织及医疗废弃物。 -/
def norm_05eda03d566b_23 : Norm := ⟨"动物诊疗机构", "按照国家有关规定处理病死动物、动物病理组织及医疗废弃物", .require⟩
theorem cases_05eda03d566b_23 : Cases norm_05eda03d566b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　动物诊疗机构应当与无害化处理设施运营单位签订病死动物、动物病理组织及医疗废弃物无害化处理委托协议，并建立委托处理记录。 -/
def norm_05eda03d566b_26 : Norm := ⟨"动物诊疗机构", "与无害化处理设施运营单位签订病死动物、动物病理组织及医疗废弃物无害化处理委托协议，并建立委托处理记录", .require⟩
theorem cases_05eda03d566b_26 : Cases norm_05eda03d566b_26 .aligned .opposed := obligation _ _

/- 《长春市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078
-/
/- 原文节选　第六条　市生态环境主管部门应当会同卫生健康、交通运输等主管部门建立健全危险废物污染环境防治的执法协调配合机制，加强行政执法信息共享。 -/
def norm_2f418fe841d4_6 : Norm := ⟨"市生态环境主管部门", "会同卫生健康、交通运输等主管部门建立健全危险废物污染环境防治的执法协调配合机制，加强行政执法信息共享", .require⟩
theorem cases_2f418fe841d4_6 : Cases norm_2f418fe841d4_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　产生危险废物的单位应当合理选择和利用原材料、能源和其他资源，采用先进的生产工艺和设备，减少危险废物的产生量，降低危险废物的危害性。 -/
def norm_2f418fe841d4_9 : Norm := ⟨"产生危险废物的单位", "合理选择和利用原材料、能源和其他资源，采用先进的生产工艺和设备，减少危险废物的产生量，降低危险废物的危害性", .require⟩
theorem cases_2f418fe841d4_9 : Cases norm_2f418fe841d4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　医疗卫生机构应当依法分类收集本单位产生的医疗废物，交由医疗废物集中处置单位处置。 -/
def norm_2f418fe841d4_18 : Norm := ⟨"医疗卫生机构", "依法分类收集本单位产生的医疗废物，交由医疗废物集中处置单位处置", .require⟩
theorem cases_2f418fe841d4_18 : Cases norm_2f418fe841d4_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　机动车维修企业应当对机动车维修活动中产生的废铅蓄电池、废矿物油等危险废物分类收集、贮存，交有危险废物经营许可证的单位回收利用、处置。 -/
def norm_2f418fe841d4_21 : Norm := ⟨"机动车维修企业", "对机动车维修活动中产生的废铅蓄电池、废矿物油等危险废物分类收集、贮存，交有危险废物经营许可证的单位回收利用、处置", .require⟩
theorem cases_2f418fe841d4_21 : Cases norm_2f418fe841d4_21 .aligned .opposed := obligation _ _

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
-/
/- 原文节选　第十六条　保护对象主管部门应当建立并及时公布保护对象名录，开展保护对象测绘建档工作，进行数字化管理并动态维护更新。 -/
def norm_f7ea3c4dc2b8_16 : Norm := ⟨"保护对象主管部门", "建立并及时公布保护对象名录，开展保护对象测绘建档工作，进行数字化管理并动态维护更新", .require⟩
theorem cases_f7ea3c4dc2b8_16 : Cases norm_f7ea3c4dc2b8_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。 -/
def norm_f7ea3c4dc2b8_34 : Norm := ⟨"任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", .forbid⟩
theorem cases_f7ea3c4dc2b8_34 : Cases norm_f7ea3c4dc2b8_34 .opposed .aligned := prohibition _ _

/- 原文节选　第四十条　保护对象主管部门应当利用视频监控、遥感监测等手段对保护对象进行监测，及时发现、制止和处理破坏保护对象或者擅自设置、移动、涂改、损毁保护标志等违法行为。 -/
def norm_f7ea3c4dc2b8_40 : Norm := ⟨"保护对象主管部门", "利用视频监控、遥感监测等手段对保护对象进行监测，及时发现、制止和处理破坏保护对象或者擅自设置、移动、涂改、损毁保护标志等违法行为", .require⟩
theorem cases_f7ea3c4dc2b8_40 : Cases norm_f7ea3c4dc2b8_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当建立历史文化名城保护专项评估制度，由市规划和自然资源主管部门会同市文化广播电视和旅游主管部门具体组织开展，并将评估结果上报市人民政府。 -/
def norm_f7ea3c4dc2b8_41 : Norm := ⟨"市人民政府", "建立历史文化名城保护专项评估制度，由市规划和自然资源主管部门会同市文化广播电视和旅游主管部门具体组织开展，并将评估结果上报市人民政府", .require⟩
theorem cases_f7ea3c4dc2b8_41 : Cases norm_f7ea3c4dc2b8_41 .aligned .opposed := obligation _ _

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
-/
/- 原文节选　第五条　商务主管部门应当加强对餐饮行业的管理，在餐饮业推广普及相关国家标准、行业标准、地方标准和服务规范，督促餐饮行业商会、协会制定和落实反餐饮浪费行业标准、自律公约，协调指导餐饮业开展反餐饮浪费工作，组织实施本条例。 -/
def norm_30883d445a01_5 : Norm := ⟨"商务主管部门", "加强对餐饮行业的管理，在餐饮业推广普及相关国家标准、行业标准、地方标准和服务规范，督促餐饮行业商会、协会制定和落实反餐饮浪费行业标准、自律公约，协调指导餐饮业开展反餐饮浪费工作，组织实施本条例", .require⟩
theorem cases_30883d445a01_5 : Cases norm_30883d445a01_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　精神文明建设工作机构应当组织开展反餐饮浪费的宣传、教育和引导工作，将反餐饮浪费工作纳入群众性精神文明创建活动的考评内容。 -/
def norm_30883d445a01_6 : Norm := ⟨"精神文明建设工作机构", "组织开展反餐饮浪费的宣传、教育和引导工作，将反餐饮浪费工作纳入群众性精神文明创建活动的考评内容", .require⟩
theorem cases_30883d445a01_6 : Cases norm_30883d445a01_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　设有食堂的单位应当建立健全食堂用餐管理制度，制定、实施反餐饮浪费措施。 -/
def norm_30883d445a01_13 : Norm := ⟨"设有食堂的单位", "建立健全食堂用餐管理制度，制定、实施反餐饮浪费措施", .require⟩
theorem cases_30883d445a01_13 : Cases norm_30883d445a01_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　个人应当树立文明、健康、绿色、节俭的消费理念，外出就餐时合理点餐，减少食品浪费和餐饮垃圾，践行绿色低碳的生活方式和保护环境的消费方式。 -/
def norm_30883d445a01_17 : Norm := ⟨"个人", "树立文明、健康、绿色、节俭的消费理念，外出就餐时合理点餐，减少食品浪费和餐饮垃圾，践行绿色低碳的生活方式和保护环境的消费方式", .require⟩
theorem cases_30883d445a01_17 : Cases norm_30883d445a01_17 .aligned .opposed := obligation _ _

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
-/
/- 原文节选　第二十二条　房地产价格评估机构不得转让或者变相转让受托的房屋征收评估业务。 -/
def norm_71d2fef7b361_22 : Norm := ⟨"房地产价格评估机构", "转让或者变相转让受托的房屋征收评估业务", .forbid⟩
theorem cases_71d2fef7b361_22 : Cases norm_71d2fef7b361_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　住房保障和房屋管理部门应当依法对房地产价格评估机构和房地产估价师的房地产估价活动实施监督检查，查处违法行为。 -/
def norm_71d2fef7b361_26 : Norm := ⟨"住房保障和房屋管理部门", "依法对房地产价格评估机构和房地产估价师的房地产估价活动实施监督检查，查处违法行为", .require⟩
theorem cases_71d2fef7b361_26 : Cases norm_71d2fef7b361_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　房屋征收部门应当与被征收人订立补偿协议。 -/
def norm_71d2fef7b361_32 : Norm := ⟨"房屋征收部门", "与被征收人订立补偿协议", .require⟩
theorem cases_71d2fef7b361_32 : Cases norm_71d2fef7b361_32 .aligned .opposed := obligation _ _

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
-/
/- 原文节选　第三十一条　地名管理工作人员应当依法办事，公正廉洁。 -/
def norm_9a81fb0719e0_31 : Norm := ⟨"地名管理工作人员", "依法办事，公正廉洁", .require⟩
theorem cases_9a81fb0719e0_31 : Cases norm_9a81fb0719e0_31 .aligned .opposed := obligation _ _

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
-/
/- 原文节选　第九条　地震安全性评价单位应当按照国家规定的技术规范对建设工程进行地震安全性评价，并且向建设单位提供地震安全性评价报告。 -/
def norm_2a6b89065aaa_9 : Norm := ⟨"地震安全性评价单位", "按照国家规定的技术规范对建设工程进行地震安全性评价，并且向建设单位提供地震安全性评价报告", .require⟩
theorem cases_2a6b89065aaa_9 : Cases norm_2a6b89065aaa_9 .aligned .opposed := obligation _ _

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
-/
/- 原文节选　第十二条　县（市）区人民政府应当根据公共资源配置、人口数量、治理能力等情况划定社区。 -/
def norm_913c11d90d70_12 : Norm := ⟨"县（市）区人民政府", "根据公共资源配置、人口数量、治理能力等情况划定社区", .require⟩
theorem cases_913c11d90d70_12 : Cases norm_913c11d90d70_12 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县（市）区人民政府应当统筹安排使用各级各部门投入社区治理的资金，保障社区治理工作所需经费，提高资金使用效率，加强对社区治理经费使用的管理和监督，对专项资金依法审计。 -/
def norm_913c11d90d70_40 : Norm := ⟨"县（市）区人民政府", "统筹安排使用各级各部门投入社区治理的资金，保障社区治理工作所需经费，提高资金使用效率，加强对社区治理经费使用的管理和监督，对专项资金依法审计", .require⟩
theorem cases_913c11d90d70_40 : Cases norm_913c11d90d70_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县（市）区人民政府应当建立年度街道办事处、乡（镇）人民政府以及社区居民委员会、村民委员会履职履约双向评价机制。 -/
def norm_913c11d90d70_44 : Norm := ⟨"县（市）区人民政府", "建立年度街道办事处、乡（镇）人民政府以及社区居民委员会、村民委员会履职履约双向评价机制", .require⟩
theorem cases_913c11d90d70_44 : Cases norm_913c11d90d70_44 .aligned .opposed := obligation _ _

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
-/
/- 原文节选　第十九条　城乡规划组织编制机关应当委托具备相应资质等级的单位承担城乡规划的具体编制工作。 -/
def norm_5152916e18a2_19 : Norm := ⟨"城乡规划组织编制机关", "委托具备相应资质等级的单位承担城乡规划的具体编制工作", .require⟩
theorem cases_5152916e18a2_19 : Cases norm_5152916e18a2_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城乡规划主管部门不得在城乡规划确定的建设用地范围以外作出规划许可。 -/
def norm_5152916e18a2_38 : Norm := ⟨"城乡规划主管部门", "在城乡规划确定的建设用地范围以外作出规划许可", .forbid⟩
theorem cases_5152916e18a2_38 : Cases norm_5152916e18a2_38 .opposed .aligned := prohibition _ _

/- 原文节选　第五十八条　建设单位应当在建设工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料。 -/
def norm_5152916e18a2_58 : Norm := ⟨"建设单位", "在建设工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料", .require⟩
theorem cases_5152916e18a2_58 : Cases norm_5152916e18a2_58 .aligned .opposed := obligation _ _

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
-/
/- 原文节选　第九条　市城市供热主管部门应当会同有关部门根据城市总体规划，按照合理布局、统筹安排、与其他专业专项规划相协调的原则，编制城市供热专项规划，报市人民政府批准后组织实施。 -/
def norm_50454684dd2d_9 : Norm := ⟨"市城市供热主管部门", "会同有关部门根据城市总体规划，按照合理布局、统筹安排、与其他专业专项规划相协调的原则，编制城市供热专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_50454684dd2d_9 : Cases norm_50454684dd2d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市城市供热主管部门应当根据城市供热专项规划，统筹安排热源建设、热量分配和管网布局，明确供热区域和供热方式。 -/
def norm_50454684dd2d_11 : Norm := ⟨"市城市供热主管部门", "根据城市供热专项规划，统筹安排热源建设、热量分配和管网布局，明确供热区域和供热方式", .require⟩
theorem cases_50454684dd2d_11 : Cases norm_50454684dd2d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　采用热电联产热源的供热经营企业应当按照有关规定配套建设调峰锅炉，并保证设施设备完好，正常运转。 -/
def norm_50454684dd2d_14 : Norm := ⟨"采用热电联产热源的供热经营企业", "按照有关规定配套建设调峰锅炉，并保证设施设备完好，正常运转", .require⟩
theorem cases_50454684dd2d_14 : Cases norm_50454684dd2d_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　供热经营企业应当按照城市供热专项规划划定的供热区域和城市供热主管部门确定的供热方式提供供热服务。 -/
def norm_50454684dd2d_24 : Norm := ⟨"供热经营企业", "按照城市供热专项规划划定的供热区域和城市供热主管部门确定的供热方式提供供热服务", .require⟩
theorem cases_50454684dd2d_24 : Cases norm_50454684dd2d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　供热经营企业应当与热用户签订供用热合同。 -/
def norm_50454684dd2d_27 : Norm := ⟨"供热经营企业", "与热用户签订供用热合同", .require⟩
theorem cases_50454684dd2d_27 : Cases norm_50454684dd2d_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　供热经营企业应当确保供热设施符合环保、节能、安全技术规范和标准要求。 -/
def norm_50454684dd2d_30 : Norm := ⟨"供热经营企业", "确保供热设施符合环保、节能、安全技术规范和标准要求", .require⟩
theorem cases_50454684dd2d_30 : Cases norm_50454684dd2d_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　供热经营企业应当建立与保障供热安全相适应的应急抢修队伍，配备应急抢修设备、物资、车辆以及通讯设备等，在供热期内实行二十四小时应急备勤。 -/
def norm_50454684dd2d_48 : Norm := ⟨"供热经营企业", "建立与保障供热安全相适应的应急抢修队伍，配备应急抢修设备、物资、车辆以及通讯设备等，在供热期内实行二十四小时应急备勤", .require⟩
theorem cases_50454684dd2d_48 : Cases norm_50454684dd2d_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　城市供热主管部门应当建立健全供热监督管理制度，加强对供热经营企业经营活动、服务情况以及设施安全的监督检查，设置投诉电话，及时协调处理检查发现的和投诉人反映的问题。 -/
def norm_50454684dd2d_50 : Norm := ⟨"城市供热主管部门", "建立健全供热监督管理制度，加强对供热经营企业经营活动、服务情况以及设施安全的监督检查，设置投诉电话，及时协调处理检查发现的和投诉人反映的问题", .require⟩
theorem cases_50454684dd2d_50 : Cases norm_50454684dd2d_50 .aligned .opposed := obligation _ _

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
-/
/- 原文节选　第八条　交通运输主管部门应当会同规划和自然资源等部门根据经济建设、社会发展和人民生活需要编制公共交通专项规划，报本级人民政府批准后组织实施。 -/
def norm_73c706626289_8 : Norm := ⟨"交通运输主管部门", "会同规划和自然资源等部门根据经济建设、社会发展和人民生活需要编制公共交通专项规划，报本级人民政府批准后组织实施", .require⟩
theorem cases_73c706626289_8 : Cases norm_73c706626289_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　交通运输主管部门应当根据规模经营、适度竞争的原则，综合考虑运力配置、社会公众需求、社会公众安全等因素，通过招投标或者直接许可的方式确定城市公共汽电车客运线路的经营企业，授予线路经营许可。 -/
def norm_73c706626289_17 : Norm := ⟨"交通运输主管部门", "根据规模经营、适度竞争的原则，综合考虑运力配置、社会公众需求、社会公众安全等因素，通过招投标或者直接许可的方式确定城市公共汽电车客运线路的经营企业，授予线路经营许可", .require⟩
theorem cases_73c706626289_17 : Cases norm_73c706626289_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　交通运输主管部门应当与取得线路经营许可的经营企业签订线路运营协议，明确城市公共汽电车运营有关服务标准、规范、要求以及运营服务质量评价等事项。 -/
def norm_73c706626289_18 : Norm := ⟨"交通运输主管部门", "与取得线路经营许可的经营企业签订线路运营协议，明确城市公共汽电车运营有关服务标准、规范、要求以及运营服务质量评价等事项", .require⟩
theorem cases_73c706626289_18 : Cases norm_73c706626289_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市公共汽电车客运服务设施的日常管理单位应当按照有关标准和规定，对城市公共汽电车客运服务设施进行日常管理及安全隐患排查，定期进行维修、保养，保持其技术状况、安全性能符合国家标准，维护场站的正常经营秩序。 -/
def norm_73c706626289_37 : Norm := ⟨"城市公共汽电车客运服务设施的日常管理单位", "按照有关标准和规定，对城市公共汽电车客运服务设施进行日常管理及安全隐患排查，定期进行维修、保养，保持其技术状况、安全性能符合国家标准，维护场站的正常经营秩序", .require⟩
theorem cases_73c706626289_37 : Cases norm_73c706626289_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　交通运输主管部门应当会同有关部门制定城市公共汽电车客运突发事件应急预案，报本级人民政府批准。 -/
def norm_73c706626289_40 : Norm := ⟨"交通运输主管部门", "会同有关部门制定城市公共汽电车客运突发事件应急预案，报本级人民政府批准", .require⟩
theorem cases_73c706626289_40 : Cases norm_73c706626289_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　交通运输主管部门应当建立服务质量评价制度，定期对经营企业进行评价并向社会公布，评价结果作为对经营企业取得新线路经营许可、线路经营许可延续和发放政府补贴等的依据。 -/
def norm_73c706626289_42 : Norm := ⟨"交通运输主管部门", "建立服务质量评价制度，定期对经营企业进行评价并向社会公布，评价结果作为对经营企业取得新线路经营许可、线路经营许可延续和发放政府补贴等的依据", .require⟩
theorem cases_73c706626289_42 : Cases norm_73c706626289_42 .aligned .opposed := obligation _ _

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
-/
/- 原文节选　第十条　任何单位和个人必须在取得出租汽车经营权并办理有关手续后，方可从事出租汽车经营活动。 -/
def norm_8fad988accee_10 : Norm := ⟨"任何单位和个人", "在取得出租汽车经营权并办理有关手续后，方可从事出租汽车经营活动", .require⟩
theorem cases_8fad988accee_10 : Cases norm_8fad988accee_10 .aligned .opposed := obligation _ _

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
-/
/- 原文节选　第二十二条　城建档案形成单位应当积极推进电子档案管理信息系统建设，与办公自动化系统、业务系统等相互衔接。 -/
def norm_36271675561a_22 : Norm := ⟨"城建档案形成单位", "积极推进电子档案管理信息系统建设，与办公自动化系统、业务系统等相互衔接", .require⟩
theorem cases_36271675561a_22 : Cases norm_36271675561a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城建档案管理机构应当按照有关要求推进传统载体档案数字化。 -/
def norm_36271675561a_23 : Norm := ⟨"城建档案管理机构", "按照有关要求推进传统载体档案数字化", .require⟩
theorem cases_36271675561a_23 : Cases norm_36271675561a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城建档案管理机构应当按照国家有关规定，向社会公开馆藏档案结构、案卷目录信息，方便社会公众利用。 -/
def norm_36271675561a_28 : Norm := ⟨"城建档案管理机构", "按照国家有关规定，向社会公开馆藏档案结构、案卷目录信息，方便社会公众利用", .require⟩
theorem cases_36271675561a_28 : Cases norm_36271675561a_28 .aligned .opposed := obligation _ _

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
-/
/- 原文节选　第十条　住房保障和房屋管理部门应当建立楼盘表管理制度。 -/
def norm_264a0976f5e9_10 : Norm := ⟨"住房保障和房屋管理部门", "建立楼盘表管理制度", .require⟩
theorem cases_264a0976f5e9_10 : Cases norm_264a0976f5e9_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　房地产开发企业应当在商品房现售前将房地产开发项目手册及符合商品房现售条件的有关证明文件报送住房保障和房屋管理部门备案。 -/
def norm_264a0976f5e9_22 : Norm := ⟨"房地产开发企业", "在商品房现售前将房地产开发项目手册及符合商品房现售条件的有关证明文件报送住房保障和房屋管理部门备案", .require⟩
theorem cases_264a0976f5e9_22 : Cases norm_264a0976f5e9_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市住房保障和房屋管理部门应当建立行业信用评价机制，促进行业健康发展。 -/
def norm_264a0976f5e9_40 : Norm := ⟨"市住房保障和房屋管理部门", "建立行业信用评价机制，促进行业健康发展", .require⟩
theorem cases_264a0976f5e9_40 : Cases norm_264a0976f5e9_40 .aligned .opposed := obligation _ _

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
-/
/- 原文节选　第五条　市住房保障和房屋管理主管部门应当建立健全房地产开发经营监督管理机制，实行房地产开发企业信用评价制度，加强房地产市场信息系统建设和开发企业信用档案管理，定期公布房地产市场相关信息和开发企业诚信经营情况。 -/
def norm_f1305c0c50b3_5 : Norm := ⟨"市住房保障和房屋管理主管部门", "建立健全房地产开发经营监督管理机制，实行房地产开发企业信用评价制度，加强房地产市场信息系统建设和开发企业信用档案管理，定期公布房地产市场相关信息和开发企业诚信经营情况", .require⟩
theorem cases_f1305c0c50b3_5 : Cases norm_f1305c0c50b3_5 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市住房保障和房屋管理主管部门应当根据本市国土空间总体规划和房地产市场供求情况，会同有关部门编制房地产开发规划，报市人民政府批准。 -/
def norm_f1305c0c50b3_13 : Norm := ⟨"市住房保障和房屋管理主管部门", "根据本市国土空间总体规划和房地产市场供求情况，会同有关部门编制房地产开发规划，报市人民政府批准", .require⟩
theorem cases_f1305c0c50b3_13 : Cases norm_f1305c0c50b3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市住房保障和房屋管理主管部门应当对参与土地使用权出让或者通过划拨方式拟取得土地使用权的开发企业的资质等级及诚信经营情况进行审查。 -/
def norm_f1305c0c50b3_16 : Norm := ⟨"市住房保障和房屋管理主管部门", "对参与土地使用权出让或者通过划拨方式拟取得土地使用权的开发企业的资质等级及诚信经营情况进行审查", .require⟩
theorem cases_f1305c0c50b3_16 : Cases norm_f1305c0c50b3_16 .aligned .opposed := obligation _ _

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
-/
/- 原文节选　第四条　市人民政府应当建立健全房屋安全管理的工作机制，协调和监督房屋安全管理工作。 -/
def norm_f9676546c285_4 : Norm := ⟨"市人民政府", "建立健全房屋安全管理的工作机制，协调和监督房屋安全管理工作", .require⟩
theorem cases_f9676546c285_4 : Cases norm_f9676546c285_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　区房屋安全主管部门应当定期组织相关部门对教育、卫生、体育、文化、交通、商贸服务等公共场所的房屋安全进行检查，对存在安全隐患的房屋，责令房屋安全责任人限期整改。 -/
def norm_f9676546c285_10 : Norm := ⟨"区房屋安全主管部门", "定期组织相关部门对教育、卫生、体育、文化、交通、商贸服务等公共场所的房屋安全进行检查，对存在安全隐患的房屋，责令房屋安全责任人限期整改", .require⟩
theorem cases_f9676546c285_10 : Cases norm_f9676546c285_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　区房屋安全主管部门应当督促房屋安全责任人及时治理危险房屋，对危险房屋修缮加固和排险情况进行检查，并将治理情况报告市房屋安全主管部门。 -/
def norm_f9676546c285_23 : Norm := ⟨"区房屋安全主管部门", "督促房屋安全责任人及时治理危险房屋，对危险房屋修缮加固和排险情况进行检查，并将治理情况报告市房屋安全主管部门", .require⟩
theorem cases_f9676546c285_23 : Cases norm_f9676546c285_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　房屋安全主管部门和有关部门应当建立健全危害房屋安全行为的投诉和举报机制，向社会公开投诉和举报的受理方式。 -/
def norm_f9676546c285_28 : Norm := ⟨"房屋安全主管部门和有关部门", "建立健全危害房屋安全行为的投诉和举报机制，向社会公开投诉和举报的受理方式", .require⟩
theorem cases_f9676546c285_28 : Cases norm_f9676546c285_28 .aligned .opposed := obligation _ _

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
-/
/- 原文节选　第十二条　区人民政府应当建立城市管理责任制，明确具体责任主体并组织实施辖区内的城市管理工作，推行城市管理事项属地化管理，将城市管理工作重心下移。 -/
def norm_0b4d06f02c98_12 : Norm := ⟨"区人民政府", "建立城市管理责任制，明确具体责任主体并组织实施辖区内的城市管理工作，推行城市管理事项属地化管理，将城市管理工作重心下移", .require⟩
theorem cases_0b4d06f02c98_12 : Cases norm_0b4d06f02c98_12 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　城市管理有关部门应当建立城市管理安全运行体系、完善城市管理应急机制，防范化解城市管理安全风险，提高应对灾害天气、市政公用设施故障等突发事件处置能力，建立应急预案动态调整管理制度，开展应急综合演练，做好应对突发事件的协调工作。 -/
def norm_0b4d06f02c98_40 : Norm := ⟨"城市管理有关部门", "建立城市管理安全运行体系、完善城市管理应急机制，防范化解城市管理安全风险，提高应对灾害天气、市政公用设施故障等突发事件处置能力，建立应急预案动态调整管理制度，开展应急综合演练，做好应对突发事件的协调工作", .require⟩
theorem cases_0b4d06f02c98_40 : Cases norm_0b4d06f02c98_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　城市管理委员会应当按照城市管理事项和绩效考核制度、责任追究制度，逐级进行考核奖惩。 -/
def norm_0b4d06f02c98_44 : Norm := ⟨"城市管理委员会", "按照城市管理事项和绩效考核制度、责任追究制度，逐级进行考核奖惩", .require⟩
theorem cases_0b4d06f02c98_44 : Cases norm_0b4d06f02c98_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　城市管理有关部门应当建立和完善内部监督机制，实行行政监督检查、评议考核、督办督察、责任追究等监督制度，督促工作人员依法履行职责。 -/
def norm_0b4d06f02c98_45 : Norm := ⟨"城市管理有关部门", "建立和完善内部监督机制，实行行政监督检查、评议考核、督办督察、责任追究等监督制度，督促工作人员依法履行职责", .require⟩
theorem cases_0b4d06f02c98_45 : Cases norm_0b4d06f02c98_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　城市管理有关部门应当将部门职责范围、管理依据、工作程序、处罚标准、监督电话以及城市管理动态信息等向社会公开，接受社会监督。 -/
def norm_0b4d06f02c98_46 : Norm := ⟨"城市管理有关部门", "将部门职责范围、管理依据、工作程序、处罚标准、监督电话以及城市管理动态信息等向社会公开，接受社会监督", .require⟩
theorem cases_0b4d06f02c98_46 : Cases norm_0b4d06f02c98_46 .aligned .opposed := obligation _ _

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
-/
/- 原文节选　第九条　市人民政府应当组织编制城市生态绿地系统规划，并纳入城市总体规划，统筹协调，推进城市森林、城市湿地、城市水域、城市绿地、乡村绿化建设。 -/
def norm_6bf7c35e6774_9 : Norm := ⟨"市人民政府", "组织编制城市生态绿地系统规划，并纳入城市总体规划，统筹协调，推进城市森林、城市湿地、城市水域、城市绿地、乡村绿化建设", .require⟩
theorem cases_6bf7c35e6774_9 : Cases norm_6bf7c35e6774_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市园林绿化主管部门应当会同市城乡规划主管部门，根据城市生态绿地系统规划，对规划确定的和已建成的城市绿地，划定城市绿地控制线（以下简称城市绿线），并向社会公示。 -/
def norm_6bf7c35e6774_11 : Norm := ⟨"市园林绿化主管部门", "会同市城乡规划主管部门，根据城市生态绿地系统规划，对规划确定的和已建成的城市绿地，划定城市绿地控制线（以下简称城市绿线），并向社会公示", .require⟩
theorem cases_6bf7c35e6774_11 : Cases norm_6bf7c35e6774_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市园林绿化主管部门应当会同相关部门，建立城市绿地信息化管理系统，对城市绿地实施智慧管理。 -/
def norm_6bf7c35e6774_22 : Norm := ⟨"市园林绿化主管部门", "会同相关部门，建立城市绿地信息化管理系统，对城市绿地实施智慧管理", .require⟩
theorem cases_6bf7c35e6774_22 : Cases norm_6bf7c35e6774_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市园林绿化主管部门应当会同有关部门做好植物疫情的预测预报工作，建立防治网络体系，对园林植物病虫害的防治情况进行监督检查，并提供技术指导服务。 -/
def norm_6bf7c35e6774_23 : Norm := ⟨"市园林绿化主管部门", "会同有关部门做好植物疫情的预测预报工作，建立防治网络体系，对园林植物病虫害的防治情况进行监督检查，并提供技术指导服务", .require⟩
theorem cases_6bf7c35e6774_23 : Cases norm_6bf7c35e6774_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　园林绿化主管部门应当加强对古树名木的保护和管理，在古树名木周围的明显位置设立保护标志，并根据实际需要设置保护栏。 -/
def norm_6bf7c35e6774_29 : Norm := ⟨"园林绿化主管部门", "加强对古树名木的保护和管理，在古树名木周围的明显位置设立保护标志，并根据实际需要设置保护栏", .require⟩
theorem cases_6bf7c35e6774_29 : Cases norm_6bf7c35e6774_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得擅自砍伐、更新树木。 -/
def norm_6bf7c35e6774_31 : Norm := ⟨"任何单位和个人", "擅自砍伐、更新树木", .forbid⟩
theorem cases_6bf7c35e6774_31 : Cases norm_6bf7c35e6774_31 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　任何单位和个人不得擅自移植树木。 -/
def norm_6bf7c35e6774_32 : Norm := ⟨"任何单位和个人", "擅自移植树木", .forbid⟩
theorem cases_6bf7c35e6774_32 : Cases norm_6bf7c35e6774_32 .opposed .aligned := prohibition _ _

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
-/
/- 原文节选　第三条　市人民政府应当加强对城市节约用水工作的领导，把节约用水纳入国民经济和社会发展计划。 -/
def norm_fcab172d4a99_3 : Norm := ⟨"市人民政府", "加强对城市节约用水工作的领导，把节约用水纳入国民经济和社会发展计划", .require⟩
theorem cases_fcab172d4a99_3 : Cases norm_fcab172d4a99_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当鼓励节约用水设施、设备、器具的研究和开发，提高节约用水科学技术水平。 -/
def norm_fcab172d4a99_6 : Norm := ⟨"市人民政府", "鼓励节约用水设施、设备、器具的研究和开发，提高节约用水科学技术水平", .require⟩
theorem cases_fcab172d4a99_6 : Cases norm_fcab172d4a99_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府对在节约用水工作中做出显著成绩的单位和个人应当给予表彰和奖励。 -/
def norm_fcab172d4a99_8 : Norm := ⟨"市人民政府对在节约用水工作中做出显著成绩的单位和个人", "给予表彰和奖励", .require⟩
theorem cases_fcab172d4a99_8 : Cases norm_fcab172d4a99_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　用水单位应当按照下达的年度用水计划指标用水。 -/
def norm_fcab172d4a99_16 : Norm := ⟨"用水单位", "按照下达的年度用水计划指标用水", .require⟩
theorem cases_fcab172d4a99_16 : Cases norm_fcab172d4a99_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当制定城市节约用水发展规划。 -/
def norm_fcab172d4a99_17 : Norm := ⟨"市人民政府", "制定城市节约用水发展规划", .require⟩
theorem cases_fcab172d4a99_17 : Cases norm_fcab172d4a99_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各用水单位必须按规定使用、维护、更新、改造节约用水设施。 -/
def norm_fcab172d4a99_19 : Norm := ⟨"各用水单位", "按规定使用、维护、更新、改造节约用水设施", .require⟩
theorem cases_fcab172d4a99_19 : Cases norm_fcab172d4a99_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各用水单位和个人应当使用市人民政府规定的节水型设备和器具。 -/
def norm_fcab172d4a99_27 : Norm := ⟨"各用水单位和个人", "使用市人民政府规定的节水型设备和器具", .require⟩
theorem cases_fcab172d4a99_27 : Cases norm_fcab172d4a99_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市城市供水部门和产权单位应当加强供水设施、设备的管理，做好养护和维修，减少漏水损失。 -/
def norm_fcab172d4a99_29 : Norm := ⟨"市城市供水部门和产权单位", "加强供水设施、设备的管理，做好养护和维修，减少漏水损失", .require⟩
theorem cases_fcab172d4a99_29 : Cases norm_fcab172d4a99_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市节约用水管理部门应当加强对用水单位和个人的监督管理，帮助、指导用水单位改进节约用水工作。 -/
def norm_fcab172d4a99_32 : Norm := ⟨"市节约用水管理部门", "加强对用水单位和个人的监督管理，帮助、指导用水单位改进节约用水工作", .require⟩
theorem cases_fcab172d4a99_32 : Cases norm_fcab172d4a99_32 .aligned .opposed := obligation _ _

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
-/
/- 原文节选　第九条　市人民政府应当完善性别统计监测指标体系，根据需要调整扩充妇女发展统计指标，推动纳入部门常规统计，推进分性别统计监测制度化建设。 -/
def norm_9f45e7c83c59_9 : Norm := ⟨"市人民政府", "完善性别统计监测指标体系，根据需要调整扩充妇女发展统计指标，推动纳入部门常规统计，推进分性别统计监测制度化建设", .require⟩
theorem cases_9f45e7c83c59_9 : Cases norm_9f45e7c83c59_9 .aligned .opposed := obligation _ _

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
-/
/- 原文节选　第七条　教育主管部门应当会同规划和自然资源等部门，根据国土空间规划、儿童分布以及变动等情况，制定、调整幼儿园布局专项规划，报本级人民政府批准实施。 -/
def norm_d9106782bc39_7 : Norm := ⟨"教育主管部门", "会同规划和自然资源等部门，根据国土空间规划、儿童分布以及变动等情况，制定、调整幼儿园布局专项规划，报本级人民政府批准实施", .require⟩
theorem cases_d9106782bc39_7 : Cases norm_d9106782bc39_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县（市）区和乡（镇）人民政府应当完善农村幼儿园布局，加强公办幼儿园、乡（镇）中心幼儿园及村级小学附设的幼儿园（班）的建设。 -/
def norm_d9106782bc39_11 : Norm := ⟨"县（市）区和乡（镇）人民政府", "完善农村幼儿园布局，加强公办幼儿园、乡（镇）中心幼儿园及村级小学附设的幼儿园（班）的建设", .require⟩
theorem cases_d9106782bc39_11 : Cases norm_d9106782bc39_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　机构编制部门应当会同教育、财政等部门，根据国家有关规定核定公办幼儿园的人员编制，并根据工作需要进行动态调整。 -/
def norm_d9106782bc39_29 : Norm := ⟨"机构编制部门", "会同教育、财政等部门，根据国家有关规定核定公办幼儿园的人员编制，并根据工作需要进行动态调整", .require⟩
theorem cases_d9106782bc39_29 : Cases norm_d9106782bc39_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　幼儿园工作人员应当依法取得健康合格证明，并每年进行一次健康体检。 -/
def norm_d9106782bc39_30 : Norm := ⟨"幼儿园工作人员", "依法取得健康合格证明，并每年进行一次健康体检", .require⟩
theorem cases_d9106782bc39_30 : Cases norm_d9106782bc39_30 .aligned .opposed := obligation _ _

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
-/
/- 原文节选　第四条　生产经营单位应当遵守有关安全生产法律、法规的规定，加强安全生产管理，建立健全安全生产责任制。 -/
def norm_df78ac8642fc_4 : Norm := ⟨"生产经营单位", "遵守有关安全生产法律、法规的规定，加强安全生产管理，建立健全安全生产责任制", .require⟩
theorem cases_df78ac8642fc_4 : Cases norm_df78ac8642fc_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市应急管理部门应当完善安全生产综合监督管理平台，并通过平台与有关部门、县（市）区人民政府、生产经营单位网络连接，实现安全生产信息共享。 -/
def norm_df78ac8642fc_8 : Norm := ⟨"市应急管理部门", "完善安全生产综合监督管理平台，并通过平台与有关部门、县（市）区人民政府、生产经营单位网络连接，实现安全生产信息共享", .require⟩
theorem cases_df78ac8642fc_8 : Cases norm_df78ac8642fc_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　有关协会组织应当加强行业自律，依照法律、法规和章程，为生产经营单位提供安全生产信息咨询、技术交流、教育培训等服务，指导生产经营单位加强安全生产管理，参与制定安全生产相关标准。 -/
def norm_df78ac8642fc_9 : Norm := ⟨"有关协会组织", "加强行业自律，依照法律、法规和章程，为生产经营单位提供安全生产信息咨询、技术交流、教育培训等服务，指导生产经营单位加强安全生产管理，参与制定安全生产相关标准", .require⟩
theorem cases_df78ac8642fc_9 : Cases norm_df78ac8642fc_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　生产经营单位应当具备法律、法规和国家标准、行业标准、地方标准规定的安全生产条件。 -/
def norm_df78ac8642fc_13 : Norm := ⟨"生产经营单位", "具备法律、法规和国家标准、行业标准、地方标准规定的安全生产条件", .require⟩
theorem cases_df78ac8642fc_13 : Cases norm_df78ac8642fc_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生产经营单位应当建立安全生产社会监督公示制度。 -/
def norm_df78ac8642fc_15 : Norm := ⟨"生产经营单位", "建立安全生产社会监督公示制度", .require⟩
theorem cases_df78ac8642fc_15 : Cases norm_df78ac8642fc_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　生产经营单位应当建立健全工作岗位及从业人员的安全生产责任制，逐级、逐岗位签订安全生产责任书，明确安全生产的年度目标和职责。 -/
def norm_df78ac8642fc_16 : Norm := ⟨"生产经营单位", "建立健全工作岗位及从业人员的安全生产责任制，逐级、逐岗位签订安全生产责任书，明确安全生产的年度目标和职责", .require⟩
theorem cases_df78ac8642fc_16 : Cases norm_df78ac8642fc_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　生产经营单位应当依法从事有毒、有害、易燃、易爆等危险物品的生产、经营、储存活动。 -/
def norm_df78ac8642fc_25 : Norm := ⟨"生产经营单位", "依法从事有毒、有害、易燃、易爆等危险物品的生产、经营、储存活动", .require⟩
theorem cases_df78ac8642fc_25 : Cases norm_df78ac8642fc_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　生产经营单位应当具备的安全生产条件所必需的资金投入，由生产经营单位的决策机构、主要负责人或者个人经营的投资人在年度财务预算中予以保障，并对由于安全生产所必需的资金投入不足导致的后果承担责任。 -/
def norm_df78ac8642fc_27 : Norm := ⟨"生产经营单位", "具备的安全生产条件所必需的资金投入，由生产经营单位的决策机构、主要负责人或者个人经营的投资人在年度财务预算中予以保障，并对由于安全生产所必需的资金投入不足导致的后果承担责任", .require⟩
theorem cases_df78ac8642fc_27 : Cases norm_df78ac8642fc_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　旅游景区（点）管理机构和经营者应当加强旅游安全管理，完善旅游安全防护设施，做好旅游安全风险预警和提示，妥善做好旅游景区（点）安全事故的应对。 -/
def norm_df78ac8642fc_37 : Norm := ⟨"旅游景区（点）管理机构和经营者", "加强旅游安全管理，完善旅游安全防护设施，做好旅游安全风险预警和提示，妥善做好旅游景区（点）安全事故的应对", .require⟩
theorem cases_df78ac8642fc_37 : Cases norm_df78ac8642fc_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　物业服务企业应当对其服务区域的人流通道、消防设施及通道、地下车库、化粪池、窨井、电梯、水暖等重点安全部位进行经常性巡查。 -/
def norm_df78ac8642fc_38 : Norm := ⟨"物业服务企业", "对其服务区域的人流通道、消防设施及通道、地下车库、化粪池、窨井、电梯、水暖等重点安全部位进行经常性巡查", .require⟩
theorem cases_df78ac8642fc_38 : Cases norm_df78ac8642fc_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　生产经营单位应当对辨识出的安全风险进行分类梳理，采用相应的风险评估方法确定安全风险等级，并依据安全风险类别和等级建立企业安全风险数据库、安全风险空间分布图。 -/
def norm_df78ac8642fc_41 : Norm := ⟨"生产经营单位", "对辨识出的安全风险进行分类梳理，采用相应的风险评估方法确定安全风险等级，并依据安全风险类别和等级建立企业安全风险数据库、安全风险空间分布图", .require⟩
theorem cases_df78ac8642fc_41 : Cases norm_df78ac8642fc_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　生产经营单位应当及时通过安全生产综合监督管理平台完成开户及信息录入工作。 -/
def norm_df78ac8642fc_43 : Norm := ⟨"生产经营单位", "及时通过安全生产综合监督管理平台完成开户及信息录入工作", .require⟩
theorem cases_df78ac8642fc_43 : Cases norm_df78ac8642fc_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　生产经营单位应当根据有关法律、法规、规章和相关标准，结合本单位组织管理体系、生产规模和可能发生的事故特点，确立本单位的应急救援体系，编制相应的应急救援预案，并定期进行演练。 -/
def norm_df78ac8642fc_54 : Norm := ⟨"生产经营单位", "根据有关法律、法规、规章和相关标准，结合本单位组织管理体系、生产规模和可能发生的事故特点，确立本单位的应急救援体系，编制相应的应急救援预案，并定期进行演练", .require⟩
theorem cases_df78ac8642fc_54 : Cases norm_df78ac8642fc_54 .aligned .opposed := obligation _ _

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
-/
/- 原文节选　第八条　出租汽车行业协会应当加强行业自律，化解行业纠纷，教育和督促会员遵守法律、法规和行业规范，提升服务质量，促进行业健康发展。 -/
def norm_b03e8c085231_8 : Norm := ⟨"出租汽车行业协会", "加强行业自律，化解行业纠纷，教育和督促会员遵守法律、法规和行业规范，提升服务质量，促进行业健康发展", .require⟩
theorem cases_b03e8c085231_8 : Cases norm_b03e8c085231_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　网约车平台公司应当在网络预约出租汽车经营许可证经营期限届满三十日前向交通运输主管部门提出延续许可申请。 -/
def norm_b03e8c085231_17 : Norm := ⟨"网约车平台公司", "在网络预约出租汽车经营许可证经营期限届满三十日前向交通运输主管部门提出延续许可申请", .require⟩
theorem cases_b03e8c085231_17 : Cases norm_b03e8c085231_17 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　交通运输主管部门应当建立投诉举报制度，公开投诉电话、通信地址或者电子邮箱，接受乘客、驾驶员及经营者的投诉和监督。 -/
def norm_b03e8c085231_45 : Norm := ⟨"交通运输主管部门", "建立投诉举报制度，公开投诉电话、通信地址或者电子邮箱，接受乘客、驾驶员及经营者的投诉和监督", .require⟩
theorem cases_b03e8c085231_45 : Cases norm_b03e8c085231_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市场监管部门应当加强出租汽车计程计价设备和出租汽车价格的监管，依法查处破坏计程计价设备准确度、伪造结算数据、使用未经检定或者检定不合格计程计价设备等违法行为，以及不执行运价标准、随意加价等价格违法行为。 -/
def norm_b03e8c085231_49 : Norm := ⟨"市场监管部门", "加强出租汽车计程计价设备和出租汽车价格的监管，依法查处破坏计程计价设备准确度、伪造结算数据、使用未经检定或者检定不合格计程计价设备等违法行为，以及不执行运价标准、随意加价等价格违法行为", .require⟩
theorem cases_b03e8c085231_49 : Cases norm_b03e8c085231_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　交通运输主管部门应当开展出租汽车行业文明创建活动，对拾金不昧、救死扶伤、见义勇为、模范遵守法律、法规和行业服务规范的出租汽车经营者和驾驶员，予以奖励。 -/
def norm_b03e8c085231_50 : Norm := ⟨"交通运输主管部门", "开展出租汽车行业文明创建活动，对拾金不昧、救死扶伤、见义勇为、模范遵守法律、法规和行业服务规范的出租汽车经营者和驾驶员，予以奖励", .require⟩
theorem cases_b03e8c085231_50 : Cases norm_b03e8c085231_50 .aligned .opposed := obligation _ _

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
-/
/- 原文节选　第十六条　市容和环境卫生主管部门应当建立市容和环境卫生责任考评制度，并组织检查。 -/
def norm_19bd959a2791_16 : Norm := ⟨"市容和环境卫生主管部门", "建立市容和环境卫生责任考评制度，并组织检查", .require⟩
theorem cases_19bd959a2791_16 : Cases norm_19bd959a2791_16 .aligned .opposed := obligation _ _

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
-/
/- 原文节选　第六条　市市政设施主管部门应当依照规定制定市政行业考核评价管理办法，规范市政设施建设单位、设计单位、施工单位的从业行为，并纳入建筑市场诚信体系，充分发挥诚信激励、失信惩戒作用。 -/
def norm_232aed0c9b24_6 : Norm := ⟨"市市政设施主管部门", "依照规定制定市政行业考核评价管理办法，规范市政设施建设单位、设计单位、施工单位的从业行为，并纳入建筑市场诚信体系，充分发挥诚信激励、失信惩戒作用", .require⟩
theorem cases_232aed0c9b24_6 : Cases norm_232aed0c9b24_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市政设施主管部门应当按照有关规定，在城市桥梁上设置承载能力、限高等标志，并保持其完好清晰。 -/
def norm_232aed0c9b24_37 : Norm := ⟨"市政设施主管部门", "按照有关规定，在城市桥梁上设置承载能力、限高等标志，并保持其完好清晰", .require⟩
theorem cases_232aed0c9b24_37 : Cases norm_232aed0c9b24_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市政设施主管部门应当优先发展和建设功能照明，合理安排景观照明规模，严格控制景观照明的范围、亮度和能耗密度。 -/
def norm_232aed0c9b24_42 : Norm := ⟨"市政设施主管部门", "优先发展和建设功能照明，合理安排景观照明规模，严格控制景观照明的范围、亮度和能耗密度", .require⟩
theorem cases_232aed0c9b24_42 : Cases norm_232aed0c9b24_42 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　市市政设施主管部门应当统筹全市排水管线的设计、施工、验收、接驳、维护等各环节的监管和检查，提高排水管网运行质量。 -/
def norm_232aed0c9b24_55 : Norm := ⟨"市市政设施主管部门", "统筹全市排水管线的设计、施工、验收、接驳、维护等各环节的监管和检查，提高排水管网运行质量", .require⟩
theorem cases_232aed0c9b24_55 : Cases norm_232aed0c9b24_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　市政设施主管部门应当按照国家有关规定建立城市排涝风险评估制度和灾害后评估制度，在汛前对城市排水设施进行全面检查，对发现的问题，责成有关单位限期处理，加强易涝点的治理，强化排涝措施，增加必要的强制排水设施和装备。 -/
def norm_232aed0c9b24_59 : Norm := ⟨"市政设施主管部门", "按照国家有关规定建立城市排涝风险评估制度和灾害后评估制度，在汛前对城市排水设施进行全面检查，对发现的问题，责成有关单位限期处理，加强易涝点的治理，强化排涝措施，增加必要的强制排水设施和装备", .require⟩
theorem cases_232aed0c9b24_59 : Cases norm_232aed0c9b24_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　市政设施主管部门应当建立城市排水设施检查维修制度，加强对城市排水设施的监督管理，保证排水畅通。 -/
def norm_232aed0c9b24_60 : Norm := ⟨"市政设施主管部门", "建立城市排水设施检查维修制度，加强对城市排水设施的监督管理，保证排水畅通", .require⟩
theorem cases_232aed0c9b24_60 : Cases norm_232aed0c9b24_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　污水处理设施维护运营单位不得擅自停运污水处理设施。 -/
def norm_232aed0c9b24_65 : Norm := ⟨"污水处理设施维护运营单位", "擅自停运污水处理设施", .forbid⟩
theorem cases_232aed0c9b24_65 : Cases norm_232aed0c9b24_65 .opposed .aligned := prohibition _ _

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
-/
/- 原文节选　第五条　登记机构应当建立本行政区统一的房屋登记簿。 -/
def norm_d00e61dcbfa1_5 : Norm := ⟨"登记机构", "建立本行政区统一的房屋登记簿", .require⟩
theorem cases_d00e61dcbfa1_5 : Cases norm_d00e61dcbfa1_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　登记机构应当查验申请登记材料，并根据不同登记申请就申请登记事项是否是申请人的真实意思表示、申请登记房屋是否为共有房屋、房屋登记簿记载的权利人是否同意更正，以及申请登记材料中需进一步明确的其他有关事项询问申请人。 -/
def norm_d00e61dcbfa1_14 : Norm := ⟨"登记机构", "查验申请登记材料，并根据不同登记申请就申请登记事项是否是申请人的真实意思表示、申请登记房屋是否为共有房屋、房屋登记簿记载的权利人是否同意更正，以及申请登记材料中需进一步明确的其他有关事项询问申请人", .require⟩
theorem cases_d00e61dcbfa1_14 : Cases norm_d00e61dcbfa1_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　登记机构应当根据房屋登记簿的记载，填写并向权利人发放房屋权属证书。 -/
def norm_d00e61dcbfa1_19 : Norm := ⟨"登记机构", "根据房屋登记簿的记载，填写并向权利人发放房屋权属证书", .require⟩
theorem cases_d00e61dcbfa1_19 : Cases norm_d00e61dcbfa1_19 .aligned .opposed := obligation _ _

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
-/
/- 原文节选　第七条　旅游行业组织应当制定行业经营自律规范和相关服务规范，引导企业诚信经营，依法开展活动。 -/
def norm_a355a167776d_7 : Norm := ⟨"旅游行业组织", "制定行业经营自律规范和相关服务规范，引导企业诚信经营，依法开展活动", .require⟩
theorem cases_a355a167776d_7 : Cases norm_a355a167776d_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　旅游主管部门应当根据全省旅游发展规划和本行政区国民经济和社会发展规划，组织编制旅游发展规划和冰雪旅游、避暑旅游、乡村旅游、工业旅游、文化旅游等特色旅游发展和重大旅游项目专项规划，在征求上一级旅游主管部门意见后，报本级人民政府批准后，向社会公布。 -/
def norm_a355a167776d_8 : Norm := ⟨"旅游主管部门", "根据全省旅游发展规划和本行政区国民经济和社会发展规划，组织编制旅游发展规划和冰雪旅游、避暑旅游、乡村旅游、工业旅游、文化旅游等特色旅游发展和重大旅游项目专项规划，在征求上一级旅游主管部门意见后，报本级人民政府批准后，向社会公布", .require⟩
theorem cases_a355a167776d_8 : Cases norm_a355a167776d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　旅游主管部门应当建立旅游资源管理和动态更新机制，对本行政区域内的旅游资源进行普查、分类和评价，适时补充、更新相关信息，并向社会公开。 -/
def norm_a355a167776d_12 : Norm := ⟨"旅游主管部门", "建立旅游资源管理和动态更新机制，对本行政区域内的旅游资源进行普查、分类和评价，适时补充、更新相关信息，并向社会公开", .require⟩
theorem cases_a355a167776d_12 : Cases norm_a355a167776d_12 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　旅游主管部门应当推进旅游公共服务数字化，建立旅游信息共享与服务机制，无偿向旅游者提供旅游景区景点、线路、交通、气象、客流量预警、食宿、购物、医疗急救等旅游服务信息。 -/
def norm_a355a167776d_41 : Norm := ⟨"旅游主管部门", "推进旅游公共服务数字化，建立旅游信息共享与服务机制，无偿向旅游者提供旅游景区景点、线路、交通、气象、客流量预警、食宿、购物、医疗急救等旅游服务信息", .require⟩
theorem cases_a355a167776d_41 : Cases norm_a355a167776d_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　旅游主管部门应当会同有关部门在交通枢纽、商业中心、主要景区等区域建设旅游集散中心和游客服务中心，形成多层级旅游集散与服务网络。 -/
def norm_a355a167776d_42 : Norm := ⟨"旅游主管部门", "会同有关部门在交通枢纽、商业中心、主要景区等区域建设旅游集散中心和游客服务中心，形成多层级旅游集散与服务网络", .require⟩
theorem cases_a355a167776d_42 : Cases norm_a355a167776d_42 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　旅游经营者应当承担旅游安全的主体责任，建立安全管理制度，关注安全风险预警和提示，引导旅游者购买旅游保险产品，妥善处置旅游突发事件。 -/
def norm_a355a167776d_50 : Norm := ⟨"旅游经营者", "承担旅游安全的主体责任，建立安全管理制度，关注安全风险预警和提示，引导旅游者购买旅游保险产品，妥善处置旅游突发事件", .require⟩
theorem cases_a355a167776d_50 : Cases norm_a355a167776d_50 .aligned .opposed := obligation _ _

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
-/
/- 原文节选　第二十九条　任何单位和个人不得藏匿、转移、盗掘已被依法隔离、封存、处理的动物和动物产品。 -/
def norm_415d0b1a74dd_29 : Norm := ⟨"任何单位和个人", "藏匿、转移、盗掘已被依法隔离、封存、处理的动物和动物产品", .forbid⟩
theorem cases_415d0b1a74dd_29 : Cases norm_415d0b1a74dd_29 .opposed .aligned := prohibition _ _

/- 原文节选　第四十条　畜牧兽医主管部门应当加强畜禽标识管理，完善信息采集传输，数据分析处理相关设施，实施动物疫病可追溯管理。 -/
def norm_415d0b1a74dd_40 : Norm := ⟨"畜牧兽医主管部门", "加强畜禽标识管理，完善信息采集传输，数据分析处理相关设施，实施动物疫病可追溯管理", .require⟩
theorem cases_415d0b1a74dd_40 : Cases norm_415d0b1a74dd_40 .aligned .opposed := obligation _ _

end LocalLaw.Duty
