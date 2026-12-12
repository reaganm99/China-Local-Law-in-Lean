import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
-/
/- 原文节选　第七条　文化主管部门应当建立京族文化保护工作专家参与机制，会同有关部门组织相关领域专家开展京族文化调查、评审、认定等工作，对评审、认定的结果按照有关规定予以公示。 -/
def norm_f631fac10cb9_7 : Norm := ⟨"文化主管部门", "建立京族文化保护工作专家参与机制，会同有关部门组织相关领域专家开展京族文化调查、评审、认定等工作，对评审、认定的结果按照有关规定予以公示", .require⟩
theorem cases_f631fac10cb9_7 : Cases norm_f631fac10cb9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　文化主管部门应当组织开展京族民族、民俗文物的征集工作，并按照规定做好新征集文物的入藏、研究与陈列展示。 -/
def norm_f631fac10cb9_17 : Norm := ⟨"文化主管部门", "组织开展京族民族、民俗文物的征集工作，并按照规定做好新征集文物的入藏、研究与陈列展示", .require⟩
theorem cases_f631fac10cb9_17 : Cases norm_f631fac10cb9_17 .aligned .opposed := obligation _ _

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
-/
/- 原文节选　第十八条　公安机关交通管理部门应当会同交通运输、规划、城市管理、环境保护等主管部门根据城市道路的技术条件、交通流量、出行结构、噪声和尾气控制等因素，科学设置或者调整公共汽车专用道以及优先通行信号系统。 -/
def norm_3ef4a50c3a1c_18 : Norm := ⟨"公安机关交通管理部门", "会同交通运输、规划、城市管理、环境保护等主管部门根据城市道路的技术条件、交通流量、出行结构、噪声和尾气控制等因素，科学设置或者调整公共汽车专用道以及优先通行信号系统", .require⟩
theorem cases_3ef4a50c3a1c_18 : Cases norm_3ef4a50c3a1c_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　交通运输主管部门应当加强对公共汽车客运活动的监督检查，维护正常运营秩序，保障运营服务质量。 -/
def norm_3ef4a50c3a1c_34 : Norm := ⟨"交通运输主管部门", "加强对公共汽车客运活动的监督检查，维护正常运营秩序，保障运营服务质量", .require⟩
theorem cases_3ef4a50c3a1c_34 : Cases norm_3ef4a50c3a1c_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　交通运输主管部门应当建立运营企业服务质量评价制度，每年定期对运营企业的服务质量进行评价，并向社会公布评价结果。 -/
def norm_3ef4a50c3a1c_35 : Norm := ⟨"交通运输主管部门", "建立运营企业服务质量评价制度，每年定期对运营企业的服务质量进行评价，并向社会公布评价结果", .require⟩
theorem cases_3ef4a50c3a1c_35 : Cases norm_3ef4a50c3a1c_35 .aligned .opposed := obligation _ _

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
-/
/- 原文节选　第十二条　市人民政府商务部门应当会同市场监督管理、公安、自然资源、生态环境、住房城乡建设、农业农村、卫生健康、应急、城市管理等有关部门制定农贸市场建设规范，报市人民政府批准后实施。 -/
def norm_46ffe9ea3ee1_12 : Norm := ⟨"市人民政府商务部门", "会同市场监督管理、公安、自然资源、生态环境、住房城乡建设、农业农村、卫生健康、应急、城市管理等有关部门制定农贸市场建设规范，报市人民政府批准后实施", .require⟩
theorem cases_46ffe9ea3ee1_12 : Cases norm_46ffe9ea3ee1_12 .aligned .opposed := obligation _ _

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
-/
/- 原文节选　第六条　市容和环境卫生行政主管部门应当会同住房和城乡建设等有关部门，编制市容和环境卫生设施、城市照明设施和户外广告设施等专项规划，报市人民政府批准后公布实施。 -/
def norm_4ea739918036_6 : Norm := ⟨"市容和环境卫生行政主管部门", "会同住房和城乡建设等有关部门，编制市容和环境卫生设施、城市照明设施和户外广告设施等专项规划，报市人民政府批准后公布实施", .require⟩
theorem cases_4ea739918036_6 : Cases norm_4ea739918036_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市容和环境卫生行政主管部门应当会同有关部门，根据国家和自治区规定的城市容貌和环境卫生标准，结合实际，制定本市市容和环境卫生标准。 -/
def norm_4ea739918036_7 : Norm := ⟨"市容和环境卫生行政主管部门", "会同有关部门，根据国家和自治区规定的城市容貌和环境卫生标准，结合实际，制定本市市容和环境卫生标准", .require⟩
theorem cases_4ea739918036_7 : Cases norm_4ea739918036_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市容和环境卫生行政主管部门应当会同有关部门加强市容和环境卫生方面的法律、法规和知识的宣传教育。 -/
def norm_4ea739918036_8 : Norm := ⟨"市容和环境卫生行政主管部门", "会同有关部门加强市容和环境卫生方面的法律、法规和知识的宣传教育", .require⟩
theorem cases_4ea739918036_8 : Cases norm_4ea739918036_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市容和环境卫生行政主管部门应当规划设置公共信息栏，为公众发布信息提供便利，并负责日常管理和保洁。 -/
def norm_4ea739918036_19 : Norm := ⟨"市容和环境卫生行政主管部门", "规划设置公共信息栏，为公众发布信息提供便利，并负责日常管理和保洁", .require⟩
theorem cases_4ea739918036_19 : Cases norm_4ea739918036_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自挖掘城市道路。 -/
def norm_4ea739918036_21 : Norm := ⟨"任何单位和个人", "擅自挖掘城市道路", .forbid⟩
theorem cases_4ea739918036_21 : Cases norm_4ea739918036_21 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　市容和环境卫生行政主管部门应当根据国家和自治区有关标准，制定道路清扫、保洁以及生活垃圾的收集、运输和处置等环境卫生作业规范，并实施监督管理。 -/
def norm_4ea739918036_30 : Norm := ⟨"市容和环境卫生行政主管部门", "根据国家和自治区有关标准，制定道路清扫、保洁以及生活垃圾的收集、运输和处置等环境卫生作业规范，并实施监督管理", .require⟩
theorem cases_4ea739918036_30 : Cases norm_4ea739918036_30 .aligned .opposed := obligation _ _

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
-/
/- 原文节选　第十四条　产生建筑垃圾的单位和个人应当以末端处理为导向对建筑垃圾进行分类收集和存放。 -/
def norm_896600d8b3fc_14 : Norm := ⟨"产生建筑垃圾的单位和个人", "以末端处理为导向对建筑垃圾进行分类收集和存放", .require⟩
theorem cases_896600d8b3fc_14 : Cases norm_896600d8b3fc_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得擅自倾倒、堆放建筑垃圾。 -/
def norm_896600d8b3fc_17 : Norm := ⟨"任何单位和个人", "擅自倾倒、堆放建筑垃圾", .forbid⟩
theorem cases_896600d8b3fc_17 : Cases norm_896600d8b3fc_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　城市管理主管部门应当会同发展改革、自然资源、生态环境、住房城乡建设等有关部门，根据国土空间规划，编制建筑垃圾消纳场建设专项规划，报本级人民政府批准后公布实施。 -/
def norm_896600d8b3fc_21 : Norm := ⟨"城市管理主管部门", "会同发展改革、自然资源、生态环境、住房城乡建设等有关部门，根据国土空间规划，编制建筑垃圾消纳场建设专项规划，报本级人民政府批准后公布实施", .require⟩
theorem cases_896600d8b3fc_21 : Cases norm_896600d8b3fc_21 .aligned .opposed := obligation _ _

/- 《防城港市小广告发布管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399
-/
/- 原文节选　第八条　城市管理主管部门应当会同司法行政、市场监督管理等有关部门和电信企业加强小广告发布以及管理方面法律、法规和知识的宣传教育。 -/
def norm_f2f61df2a5ee_8 : Norm := ⟨"城市管理主管部门", "会同司法行政、市场监督管理等有关部门和电信企业加强小广告发布以及管理方面法律、法规和知识的宣传教育", .require⟩
theorem cases_f2f61df2a5ee_8 : Cases norm_f2f61df2a5ee_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　城市管理主管部门应当加快推进城市管理智慧化建设，利用现代信息技术，提升对小广告违法发布行为的采集和处理能力。 -/
def norm_f2f61df2a5ee_10 : Norm := ⟨"城市管理主管部门", "加快推进城市管理智慧化建设，利用现代信息技术，提升对小广告违法发布行为的采集和处理能力", .require⟩
theorem cases_f2f61df2a5ee_10 : Cases norm_f2f61df2a5ee_10 .aligned .opposed := obligation _ _

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
-/
/- 原文节选　第七条　城市管理主管部门应当会同自然资源、公安机关交通管理、住房城乡建设等主管部门，组织编制机动车停车设施专项规划，并公开征求公众意见，报本级人民政府批准后公布实施。 -/
def norm_834900aadf97_7 : Norm := ⟨"城市管理主管部门", "会同自然资源、公安机关交通管理、住房城乡建设等主管部门，组织编制机动车停车设施专项规划，并公开征求公众意见，报本级人民政府批准后公布实施", .require⟩
theorem cases_834900aadf97_7 : Cases norm_834900aadf97_7 .aligned .opposed := obligation _ _

/- 《防城港市海域污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf
-/
/- 原文节选　第九条　市人民政府生态环境主管部门应当会同城市管理、水利、海洋等主管部门以及海事管理机构建立海上环卫制度，明确海洋垃圾防治责任区域。 -/
def norm_0afc9aad1b2a_9 : Norm := ⟨"市人民政府生态环境主管部门", "会同城市管理、水利、海洋等主管部门以及海事管理机构建立海上环卫制度，明确海洋垃圾防治责任区域", .require⟩
theorem cases_0afc9aad1b2a_9 : Cases norm_0afc9aad1b2a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　区（市）人民政府应当在养殖集中场所、渔港、船舶集中停泊点等区域，结合镇村垃圾转运站布局，设置海洋垃圾集中堆放点，根据需要配备垃圾初步处置设备。 -/
def norm_0afc9aad1b2a_11 : Norm := ⟨"区（市）人民政府", "在养殖集中场所、渔港、船舶集中停泊点等区域，结合镇村垃圾转运站布局，设置海洋垃圾集中堆放点，根据需要配备垃圾初步处置设备", .require⟩
theorem cases_0afc9aad1b2a_11 : Cases norm_0afc9aad1b2a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　区（市）人民政府应当在沿海港口、码头以外的船舶集中停泊点配备污染物、废弃物的接收设施，并定期清理或者转运污染物、废弃物。 -/
def norm_0afc9aad1b2a_12 : Norm := ⟨"区（市）人民政府", "在沿海港口、码头以外的船舶集中停泊点配备污染物、废弃物的接收设施，并定期清理或者转运污染物、废弃物", .require⟩
theorem cases_0afc9aad1b2a_12 : Cases norm_0afc9aad1b2a_12 .aligned .opposed := obligation _ _

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
-/
/- 原文节选　第七条　市自然资源主管部门应当会同海洋、发展改革、生态环境、林业、住房城乡建设、城市管理、农业农村、交通运输、水利、文化旅游、海事、港口等主管部门以及区（市）人民政府编制全市统一的海岸带保护专项规划，报市人民政府提请市人民代表大会常务委员会审议后，由市人民政府公布实施。 -/
def norm_dde4cba85065_7 : Norm := ⟨"市自然资源主管部门", "会同海洋、发展改革、生态环境、林业、住房城乡建设、城市管理、农业农村、交通运输、水利、文化旅游、海事、港口等主管部门以及区（市）人民政府编制全市统一的海岸带保护专项规划，报市人民政府提请市人民代表大会常务委员会审议后，由市人民政府公布实施", .require⟩
theorem cases_dde4cba85065_7 : Cases norm_dde4cba85065_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　自然资源主管部门应当合理设置建筑后退线。 -/
def norm_dde4cba85065_15 : Norm := ⟨"自然资源主管部门", "合理设置建筑后退线", .require⟩
theorem cases_dde4cba85065_15 : Cases norm_dde4cba85065_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市海洋主管部门应当会同生态环境等相关部门建立全市统一的海岸带环境及海洋灾害监测监视系统，加强海岸带环境及海洋灾害监测预报。 -/
def norm_dde4cba85065_26 : Norm := ⟨"市海洋主管部门", "会同生态环境等相关部门建立全市统一的海岸带环境及海洋灾害监测监视系统，加强海岸带环境及海洋灾害监测预报", .require⟩
theorem cases_dde4cba85065_26 : Cases norm_dde4cba85065_26 .aligned .opposed := obligation _ _

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_738e59bdae18_5 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_738e59bdae18_5 : Cases norm_738e59bdae18_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民代表大会常务委员会应当编制立法规划和立法计划。 -/
def norm_738e59bdae18_10 : Norm := ⟨"市人民代表大会常务委员会", "编制立法规划和立法计划", .require⟩
theorem cases_738e59bdae18_10 : Cases norm_738e59bdae18_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民代表大会常务委员会法制工作机构应当在每年十月向市人民政府、市人民代表大会各专门委员会、县（市、区）人民代表大会常务委员会、市人民代表大会代表和社会公开征集下一年度的立法项目的建议。 -/
def norm_738e59bdae18_12 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "在每年十月向市人民政府、市人民代表大会各专门委员会、县（市、区）人民代表大会常务委员会、市人民代表大会代表和社会公开征集下一年度的立法项目的建议", .require⟩
theorem cases_738e59bdae18_12 : Cases norm_738e59bdae18_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民代表大会常务委员会法制工作机构应当组织有关的专门委员会、常务委员会有关工作机构、市人民政府有关部门，对各方面提出的立法计划项目意见和建议进行研究、论证、评估，经征求常务委员会组成人员及县（市、区）人民代表大会常务委员会、人民政府意见后，于每年十二月前拟订下一年度的立法计划草案。 -/
def norm_738e59bdae18_13 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "组织有关的专门委员会、常务委员会有关工作机构、市人民政府有关部门，对各方面提出的立法计划项目意见和建议进行研究、论证、评估，经征求常务委员会组成人员及县（市、区）人民代表大会常务委员会、人民政府意见后，于每年十二月前拟订下一年度的立法计划草案", .require⟩
theorem cases_738e59bdae18_13 : Cases norm_738e59bdae18_13 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　市人民代表大会及其常务委员会应当在立法的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议。 -/
def norm_738e59bdae18_67 : Norm := ⟨"市人民代表大会及其常务委员会", "在立法的立项、起草、审议等过程中开展立法工作协商，广泛听取各方面意见，根据需要征求政协委员、民主党派、工商联、无党派人士、人民团体、社会组织的意见建议", .require⟩
theorem cases_738e59bdae18_67 : Cases norm_738e59bdae18_67 .aligned .opposed := obligation _ _

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
-/
/- 原文节选　第九条　各级人民政府及有关部门应当组织开展防城江流域水环境保护的宣传教育，提高公众水环境保护意识。 -/
def norm_dd01acd33b9b_9 : Norm := ⟨"各级人民政府及有关部门", "组织开展防城江流域水环境保护的宣传教育，提高公众水环境保护意识", .require⟩
theorem cases_dd01acd33b9b_9 : Cases norm_dd01acd33b9b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当对防城江流域水环境保护成绩显著的单位和个人按照有关规定给予奖励。 -/
def norm_dd01acd33b9b_12 : Norm := ⟨"市人民政府", "对防城江流域水环境保护成绩显著的单位和个人按照有关规定给予奖励", .require⟩
theorem cases_dd01acd33b9b_12 : Cases norm_dd01acd33b9b_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　单位和个人应当按照有关规定缴纳污水处理费。 -/
def norm_dd01acd33b9b_27 : Norm := ⟨"单位和个人", "按照有关规定缴纳污水处理费", .require⟩
theorem cases_dd01acd33b9b_27 : Cases norm_dd01acd33b9b_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　农业农村主管部门应当指导、监督从事水产养殖的单位和个人严格执行国家和自治区有关水产养殖饲料、药品使用的规定和标准，定期对水产养殖水水质进行监测。 -/
def norm_dd01acd33b9b_32 : Norm := ⟨"农业农村主管部门", "指导、监督从事水产养殖的单位和个人严格执行国家和自治区有关水产养殖饲料、药品使用的规定和标准，定期对水产养殖水水质进行监测", .require⟩
theorem cases_dd01acd33b9b_32 : Cases norm_dd01acd33b9b_32 .aligned .opposed := obligation _ _

end LocalLaw.Duty
