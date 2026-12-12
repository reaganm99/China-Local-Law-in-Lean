import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
-/
/- 原文节选　第五条　市人民政府应当加强对“景德镇制”陶瓷保护工作的领导，建立健全联动协调机制，统筹全市“景德镇制”陶瓷保护工作。 -/
def norm_efecfacbb795_5 : Norm := ⟨"市人民政府", "加强对“景德镇制”陶瓷保护工作的领导，建立健全联动协调机制，统筹全市“景德镇制”陶瓷保护工作", .require⟩
theorem cases_efecfacbb795_5 : Cases norm_efecfacbb795_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市市场监督管理部门应当组织制定“景德镇制”陶瓷地方标准，对申请使用“景德镇制”地理标志证明商标企业条件以及产品原产地评价作出明确规定，并予以公开，保障“景德镇制”陶瓷独特品质。 -/
def norm_efecfacbb795_10 : Norm := ⟨"市市场监督管理部门", "组织制定“景德镇制”陶瓷地方标准，对申请使用“景德镇制”地理标志证明商标企业条件以及产品原产地评价作出明确规定，并予以公开，保障“景德镇制”陶瓷独特品质", .require⟩
theorem cases_efecfacbb795_10 : Cases norm_efecfacbb795_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　景德镇陶瓷协会应当遵循开放、透明、公平的原则，根据“景德镇制”陶瓷各参与主体的共同需求，协调相关市场主体共同制定“景德镇制”陶瓷系列团体标准，并予以公开，保障“景德镇制”陶瓷工艺和特定质量。 -/
def norm_efecfacbb795_11 : Norm := ⟨"景德镇陶瓷协会", "遵循开放、透明、公平的原则，根据“景德镇制”陶瓷各参与主体的共同需求，协调相关市场主体共同制定“景德镇制”陶瓷系列团体标准，并予以公开，保障“景德镇制”陶瓷工艺和特定质量", .require⟩
theorem cases_efecfacbb795_11 : Cases norm_efecfacbb795_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　景德镇陶瓷协会应当制定“景德镇制”地理标志证明商标管理规则，并予以公开。 -/
def norm_efecfacbb795_13 : Norm := ⟨"景德镇陶瓷协会", "制定“景德镇制”地理标志证明商标管理规则，并予以公开", .require⟩
theorem cases_efecfacbb795_13 : Cases norm_efecfacbb795_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　景德镇陶瓷协会应当建立“景德镇制”陶瓷数字化管理系统，并制定使用管理办法，对“景德镇制”陶瓷实行统一标识、分类编码、产地溯源、真伪查询。 -/
def norm_efecfacbb795_14 : Norm := ⟨"景德镇陶瓷协会", "建立“景德镇制”陶瓷数字化管理系统，并制定使用管理办法，对“景德镇制”陶瓷实行统一标识、分类编码、产地溯源、真伪查询", .require⟩
theorem cases_efecfacbb795_14 : Cases norm_efecfacbb795_14 .aligned .opposed := obligation _ _

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
-/
/- 原文节选　第四条　县级以上人民政府应当加强对地下管线建设和管理工作的组织领导，将地下管线建设和管理工作纳入国民经济和社会发展规划，保障地下管线建设和管理的资金投入，协调解决地下管线建设和管理的重大事项。 -/
def norm_cb9c55c4cc90_4 : Norm := ⟨"县级以上人民政府", "加强对地下管线建设和管理工作的组织领导，将地下管线建设和管理工作纳入国民经济和社会发展规划，保障地下管线建设和管理的资金投入，协调解决地下管线建设和管理的重大事项", .require⟩
theorem cases_cb9c55c4cc90_4 : Cases norm_cb9c55c4cc90_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　地下管线权属单位应当按照有关法律、法规和本条例的规定，加强地下管线维护管理，保障地下管线运行安全。 -/
def norm_cb9c55c4cc90_6 : Norm := ⟨"地下管线权属单位", "按照有关法律、法规和本条例的规定，加强地下管线维护管理，保障地下管线运行安全", .require⟩
theorem cases_cb9c55c4cc90_6 : Cases norm_cb9c55c4cc90_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府自然资源和规划主管部门应当会同住房和城乡建设、交通、公路、文旅、人防、城管等有关主管部门，编制地下管线综合规划，依法报同级人民政府批准后公布实施。 -/
def norm_cb9c55c4cc90_10 : Norm := ⟨"县级以上人民政府自然资源和规划主管部门", "会同住房和城乡建设、交通、公路、文旅、人防、城管等有关主管部门，编制地下管线综合规划，依法报同级人民政府批准后公布实施", .require⟩
theorem cases_cb9c55c4cc90_10 : Cases norm_cb9c55c4cc90_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　地下管线工程覆土前竣工测量单位应当向地下管线工程建设单位提交地下管线覆土前竣工测量数据文件和工程测量图等测量资料，并对竣工测量数据的规范性、准确性、完整性负责。 -/
def norm_cb9c55c4cc90_24 : Norm := ⟨"地下管线工程覆土前竣工测量单位", "向地下管线工程建设单位提交地下管线覆土前竣工测量数据文件和工程测量图等测量资料，并对竣工测量数据的规范性、准确性、完整性负责", .require⟩
theorem cases_cb9c55c4cc90_24 : Cases norm_cb9c55c4cc90_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　地下管线权属单位应当对所属地下管线的安全运行负责，建立日常巡查与维护制度，保持地下管线完好、安全，按照规定设置安全保护警示标志和各类管线标识。 -/
def norm_cb9c55c4cc90_28 : Norm := ⟨"地下管线权属单位", "对所属地下管线的安全运行负责，建立日常巡查与维护制度，保持地下管线完好、安全，按照规定设置安全保护警示标志和各类管线标识", .require⟩
theorem cases_cb9c55c4cc90_28 : Cases norm_cb9c55c4cc90_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　地下管线权属单位应当定期进行安全隐患排查，对存在的安全隐患采取有效整治措施。 -/
def norm_cb9c55c4cc90_30 : Norm := ⟨"地下管线权属单位", "定期进行安全隐患排查，对存在的安全隐患采取有效整治措施", .require⟩
theorem cases_cb9c55c4cc90_30 : Cases norm_cb9c55c4cc90_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当制定措施，逐步组织地下管线权属单位开展对城市地下老旧管网的改造。 -/
def norm_cb9c55c4cc90_31 : Norm := ⟨"县级以上人民政府", "制定措施，逐步组织地下管线权属单位开展对城市地下老旧管网的改造", .require⟩
theorem cases_cb9c55c4cc90_31 : Cases norm_cb9c55c4cc90_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府自然资源和规划主管部门应当依据城市总体规划和地下管线综合规划，组织编制综合管廊专项规划，并向社会公布。 -/
def norm_cb9c55c4cc90_34 : Norm := ⟨"县级以上人民政府自然资源和规划主管部门", "依据城市总体规划和地下管线综合规划，组织编制综合管廊专项规划，并向社会公布", .require⟩
theorem cases_cb9c55c4cc90_34 : Cases norm_cb9c55c4cc90_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府住房和城乡建设主管部门应当组织开展地下管线普查和补测工作，并将普查、补测补绘成果及时录入地下管线综合管理信息系统。 -/
def norm_cb9c55c4cc90_45 : Norm := ⟨"县级以上人民政府住房和城乡建设主管部门", "组织开展地下管线普查和补测工作，并将普查、补测补绘成果及时录入地下管线综合管理信息系统", .require⟩
theorem cases_cb9c55c4cc90_45 : Cases norm_cb9c55c4cc90_45 .aligned .opposed := obligation _ _

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
-/
/- 原文节选　第二十七条　民政部门应当加强文明治丧、移风易俗的宣传教育和对丧事活动的引导。 -/
def norm_b059d200837b_27 : Norm := ⟨"民政部门", "加强文明治丧、移风易俗的宣传教育和对丧事活动的引导", .require⟩
theorem cases_b059d200837b_27 : Cases norm_b059d200837b_27 .aligned .opposed := obligation _ _

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
-/
/- 原文节选　第四条　市人民政府应当加强御窑厂遗址保护管理工作的统一领导、组织和协调，将御窑厂遗址保护管理纳入国民经济和社会发展规划。 -/
def norm_8e12f0863989_4 : Norm := ⟨"市人民政府", "加强御窑厂遗址保护管理工作的统一领导、组织和协调，将御窑厂遗址保护管理纳入国民经济和社会发展规划", .require⟩
theorem cases_8e12f0863989_4 : Cases norm_8e12f0863989_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　御窑厂遗址保护管理机构应当在遗址保护范围和建设控制地带设立保护标志和界桩，并保持其完好。 -/
def norm_8e12f0863989_8 : Norm := ⟨"御窑厂遗址保护管理机构", "在遗址保护范围和建设控制地带设立保护标志和界桩，并保持其完好", .require⟩
theorem cases_8e12f0863989_8 : Cases norm_8e12f0863989_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当将御窑厂遗址日常保护管理经费纳入本级财政预算。 -/
def norm_8e12f0863989_10 : Norm := ⟨"市人民政府", "将御窑厂遗址日常保护管理经费纳入本级财政预算", .require⟩
theorem cases_8e12f0863989_10 : Cases norm_8e12f0863989_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　御窑厂遗址保护管理机构应当建立御窑厂遗址重大事项专家咨询论证制度、重大事项报告制度和日常监测巡视制度。 -/
def norm_8e12f0863989_14 : Norm := ⟨"御窑厂遗址保护管理机构", "建立御窑厂遗址重大事项专家咨询论证制度、重大事项报告制度和日常监测巡视制度", .require⟩
theorem cases_8e12f0863989_14 : Cases norm_8e12f0863989_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　御窑厂遗址保护管理机构应当加强文物保护技术的研究与应用，配备防火、防涝、防盗、防虫、防自然损坏等设施设备，确保文物安全。 -/
def norm_8e12f0863989_15 : Norm := ⟨"御窑厂遗址保护管理机构", "加强文物保护技术的研究与应用，配备防火、防涝、防盗、防虫、防自然损坏等设施设备，确保文物安全", .require⟩
theorem cases_8e12f0863989_15 : Cases norm_8e12f0863989_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府文物行政部门应当与御窑厂遗址保护范围内不可移动文物的所有人、使用人或者管理人，签订文物保护责任书。 -/
def norm_8e12f0863989_20 : Norm := ⟨"市人民政府文物行政部门", "与御窑厂遗址保护范围内不可移动文物的所有人、使用人或者管理人，签订文物保护责任书", .require⟩
theorem cases_8e12f0863989_20 : Cases norm_8e12f0863989_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当根据御窑厂遗址保护的需要和经济社会发展的实际，合理控制保护范围和建设控制地带内人口密度。 -/
def norm_8e12f0863989_22 : Norm := ⟨"市人民政府", "根据御窑厂遗址保护的需要和经济社会发展的实际，合理控制保护范围和建设控制地带内人口密度", .require⟩
theorem cases_8e12f0863989_22 : Cases norm_8e12f0863989_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当按照国家和省有关规定适度发展旅游，严格控制环境容量和游客接待规模。 -/
def norm_8e12f0863989_23 : Norm := ⟨"市人民政府", "按照国家和省有关规定适度发展旅游，严格控制环境容量和游客接待规模", .require⟩
theorem cases_8e12f0863989_23 : Cases norm_8e12f0863989_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府有关部门应当加强御窑厂遗址保护范围和建设控制地带内的房屋租赁管理。 -/
def norm_8e12f0863989_28 : Norm := ⟨"市人民政府有关部门", "加强御窑厂遗址保护范围和建设控制地带内的房屋租赁管理", .require⟩
theorem cases_8e12f0863989_28 : Cases norm_8e12f0863989_28 .aligned .opposed := obligation _ _

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
-/
/- 原文节选　第七条　公民应当遵守法律法规、文明行为规范和公序良俗，遵守社会公德、职业道德、家庭美德和个人品德。 -/
def norm_1a007cf594d0_7 : Norm := ⟨"公民", "遵守法律法规、文明行为规范和公序良俗，遵守社会公德、职业道德、家庭美德和个人品德", .require⟩
theorem cases_1a007cf594d0_7 : Cases norm_1a007cf594d0_7 .aligned .opposed := obligation _ _

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
-/
/- 原文节选　第四条　市人民政府应当将瓷业文化遗产保护纳入国民经济和社会发展规划、国土空间规划，瓷业文化遗产保护工作所需经费列入本级财政预算。 -/
def norm_aead137d30ba_4 : Norm := ⟨"市人民政府", "将瓷业文化遗产保护纳入国民经济和社会发展规划、国土空间规划，瓷业文化遗产保护工作所需经费列入本级财政预算", .require⟩
theorem cases_aead137d30ba_4 : Cases norm_aead137d30ba_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当组织编制景德镇市瓷业文化遗产保护管理规划，报省人民政府批准后向社会公布，并组织实施。 -/
def norm_aead137d30ba_7 : Norm := ⟨"市人民政府", "组织编制景德镇市瓷业文化遗产保护管理规划，报省人民政府批准后向社会公布，并组织实施", .require⟩
theorem cases_aead137d30ba_7 : Cases norm_aead137d30ba_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　瓷业文化遗产保护管理机构应当在保护区划内设立保护标志和界桩，并保持其完好。 -/
def norm_aead137d30ba_8 : Norm := ⟨"瓷业文化遗产保护管理机构", "在保护区划内设立保护标志和界桩，并保持其完好", .require⟩
theorem cases_aead137d30ba_8 : Cases norm_aead137d30ba_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当完善人才引进、培养和激励机制，充实瓷业文化遗产保护管理人才队伍，统筹安排人才发展资金，加强教育和培训，提高瓷业文化遗产保护管理专业化水平。 -/
def norm_aead137d30ba_14 : Norm := ⟨"市人民政府", "完善人才引进、培养和激励机制，充实瓷业文化遗产保护管理人才队伍，统筹安排人才发展资金，加强教育和培训，提高瓷业文化遗产保护管理专业化水平", .require⟩
theorem cases_aead137d30ba_14 : Cases norm_aead137d30ba_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　瓷业文化遗产保护管理机构应当在瓷业文化遗产保护区内，为相关非物质文化遗产展示和传承提供必要的场所，支持非物质文化遗产项目的代表性传承人开展传播和传承活动，促进瓷业文化遗产的活态传承利用。 -/
def norm_aead137d30ba_17 : Norm := ⟨"瓷业文化遗产保护管理机构", "在瓷业文化遗产保护区内，为相关非物质文化遗产展示和传承提供必要的场所，支持非物质文化遗产项目的代表性传承人开展传播和传承活动，促进瓷业文化遗产的活态传承利用", .require⟩
theorem cases_aead137d30ba_17 : Cases norm_aead137d30ba_17 .aligned .opposed := obligation _ _

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
-/
/- 原文节选　第四十九条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_f5c889cb55a4_49 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_f5c889cb55a4_49 : Cases norm_f5c889cb55a4_49 .aligned .opposed := obligation _ _

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
-/
/- 原文节选　第二十三条　交通运输管理部门应当建立道路运输单位营运车辆驾驶人的道路交通安全违法行为记分、交通事故负同等以上责任情况与其营运资质挂钩制度，与公安机关交通管理部门建立信息交换机制，共享营运车辆与驾驶人及其交通安全违法、事故责任承担情况等信息。 -/
def norm_25e421d70eb8_23 : Norm := ⟨"交通运输管理部门", "建立道路运输单位营运车辆驾驶人的道路交通安全违法行为记分、交通事故负同等以上责任情况与其营运资质挂钩制度，与公安机关交通管理部门建立信息交换机制，共享营运车辆与驾驶人及其交通安全违法、事故责任承担情况等信息", .require⟩
theorem cases_25e421d70eb8_23 : Cases norm_25e421d70eb8_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　道路运输经营单位应当建立健全道路运输安全管理制度，履行安全生产法律、法规规定的相关职责，设置安全生产管理机构或者配备专职安全生产管理人员。 -/
def norm_25e421d70eb8_24 : Norm := ⟨"道路运输经营单位", "建立健全道路运输安全管理制度，履行安全生产法律、法规规定的相关职责，设置安全生产管理机构或者配备专职安全生产管理人员", .require⟩
theorem cases_25e421d70eb8_24 : Cases norm_25e421d70eb8_24 .aligned .opposed := obligation _ _

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
-/
/- 原文节选　第九条　市人民政府应当建立健全陶瓷文化传承创新工作目标责任制，并将陶瓷文化传承创新工作纳入考核评价内容。 -/
def norm_1b8a3df69929_9 : Norm := ⟨"市人民政府", "建立健全陶瓷文化传承创新工作目标责任制，并将陶瓷文化传承创新工作纳入考核评价内容", .require⟩
theorem cases_1b8a3df69929_9 : Cases norm_1b8a3df69929_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当对列入名录的陶瓷文化资源确定保护标志。 -/
def norm_1b8a3df69929_16 : Norm := ⟨"市人民政府", "对列入名录的陶瓷文化资源确定保护标志", .require⟩
theorem cases_1b8a3df69929_16 : Cases norm_1b8a3df69929_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当对陶瓷文化资源相对集中、特色鲜明、保持完整的历史文化街区、传统村落、特色产业集聚区、生产展陈场景等特定区域，实行区域性整体保护。 -/
def norm_1b8a3df69929_20 : Norm := ⟨"市人民政府", "对陶瓷文化资源相对集中、特色鲜明、保持完整的历史文化街区、传统村落、特色产业集聚区、生产展陈场景等特定区域，实行区域性整体保护", .require⟩
theorem cases_1b8a3df69929_20 : Cases norm_1b8a3df69929_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当向列入名录的技艺代表人颁发证书。 -/
def norm_1b8a3df69929_26 : Norm := ⟨"市人民政府", "向列入名录的技艺代表人颁发证书", .require⟩
theorem cases_1b8a3df69929_26 : Cases norm_1b8a3df69929_26 .aligned .opposed := obligation _ _

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
-/
/- 原文节选　第三十七条　风景名胜区内从事经营活动的单位和个人应当在风景名胜区管委会指定的地点或者划定的范围内经营。 -/
def norm_c261f9d6802e_37 : Norm := ⟨"风景名胜区内从事经营活动的单位和个人", "在风景名胜区管委会指定的地点或者划定的范围内经营", .require⟩
theorem cases_c261f9d6802e_37 : Cases norm_c261f9d6802e_37 .aligned .opposed := obligation _ _

end LocalLaw.Duty
