import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
-/
/- 原文节选　第五条　肉品生产经营者必须遵守动物防疫、屠宰管理、食品安全、产品质量和环境保护等有关法律、法规的规定，接受有关部门的监督检查，并按照规定提供资料和样品。 -/
def norm_05399d7e0318_5 : Norm := ⟨"肉品生产经营者", "遵守动物防疫、屠宰管理、食品安全、产品质量和环境保护等有关法律、法规的规定，接受有关部门的监督检查，并按照规定提供资料和样品", .require⟩
theorem cases_05399d7e0318_5 : Cases norm_05399d7e0318_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级人民政府农业农村主管部门应当根据省畜禽屠宰行业发展规划和市畜禽屠宰行业发展规划实施方案，制定本地畜禽屠宰行业发展规划实施方案，经本级人民政府批准后，报市人民政府农业农村主管部门备案。 -/
def norm_05399d7e0318_11 : Norm := ⟨"县级人民政府农业农村主管部门", "根据省畜禽屠宰行业发展规划和市畜禽屠宰行业发展规划实施方案，制定本地畜禽屠宰行业发展规划实施方案，经本级人民政府批准后，报市人民政府农业农村主管部门备案", .require⟩
theorem cases_05399d7e0318_11 : Cases norm_05399d7e0318_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　肉品生产经营者应当依法取得相关有效证照。 -/
def norm_05399d7e0318_21 : Norm := ⟨"肉品生产经营者", "依法取得相关有效证照", .require⟩
theorem cases_05399d7e0318_21 : Cases norm_05399d7e0318_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　畜牧主管部门应当加强畜禽购销、运输、存留、屠宰及肉品进入批发、零售市场或生产加工企业前的质量安全监管。 -/
def norm_05399d7e0318_32 : Norm := ⟨"畜牧主管部门", "加强畜禽购销、运输、存留、屠宰及肉品进入批发、零售市场或生产加工企业前的质量安全监管", .require⟩
theorem cases_05399d7e0318_32 : Cases norm_05399d7e0318_32 .aligned .opposed := obligation _ _

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
-/
/- 原文节选　第六条　用人单位应当发挥在人才培养、引进、使用和服务中的主体作用，落实各项人才政策，为人才进行创造性劳动提供保障。 -/
def norm_39923fbda589_6 : Norm := ⟨"用人单位", "发挥在人才培养、引进、使用和服务中的主体作用，落实各项人才政策，为人才进行创造性劳动提供保障", .require⟩
theorem cases_39923fbda589_6 : Cases norm_39923fbda589_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当发挥本市在京津冀协同发展中的区位优势，承接京津人才和产业、科技成果转移，在技术交易、科技金融等方面给予支持。 -/
def norm_39923fbda589_11 : Norm := ⟨"市人民政府", "发挥本市在京津冀协同发展中的区位优势，承接京津人才和产业、科技成果转移，在技术交易、科技金融等方面给予支持", .require⟩
theorem cases_39923fbda589_11 : Cases norm_39923fbda589_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人力资源和社会保障部门应当加强高技能人才培训基地和技能大师工作室建设，按照规定给予补贴。 -/
def norm_39923fbda589_24 : Norm := ⟨"市人力资源和社会保障部门", "加强高技能人才培训基地和技能大师工作室建设，按照规定给予补贴", .require⟩
theorem cases_39923fbda589_24 : Cases norm_39923fbda589_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　用人单位应当建立健全人才培训制度，鼓励和支持各类人才参加在职培训、继续教育、出国(境)访学、海内外学术会议、专业论坛等培训交流活动。 -/
def norm_39923fbda589_28 : Norm := ⟨"用人单位", "建立健全人才培训制度，鼓励和支持各类人才参加在职培训、继续教育、出国(境)访学、海内外学术会议、专业论坛等培训交流活动", .require⟩
theorem cases_39923fbda589_28 : Cases norm_39923fbda589_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当对在本市经济社会发展中作出突出贡献的各类人才或者团队授予荣誉，并给予奖励。 -/
def norm_39923fbda589_31 : Norm := ⟨"市人民政府", "对在本市经济社会发展中作出突出贡献的各类人才或者团队授予荣誉，并给予奖励", .require⟩
theorem cases_39923fbda589_31 : Cases norm_39923fbda589_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当完善知识、技术、技能等生产要素按贡献参与分配的产权激励制度。 -/
def norm_39923fbda589_34 : Norm := ⟨"市人民政府", "完善知识、技术、技能等生产要素按贡献参与分配的产权激励制度", .require⟩
theorem cases_39923fbda589_34 : Cases norm_39923fbda589_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　用人单位应当全面履行劳动合同（聘用合同）或者引进协议，尊重人才的各项法定权利，未按约定履行义务的，依法承担相应的法律责任。 -/
def norm_39923fbda589_48 : Norm := ⟨"用人单位", "全面履行劳动合同（聘用合同）或者引进协议，尊重人才的各项法定权利，未按约定履行义务的，依法承担相应的法律责任", .require⟩
theorem cases_39923fbda589_48 : Cases norm_39923fbda589_48 .aligned .opposed := obligation _ _

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
-/
/- 原文节选　第四条　各级人民政府应当加强对优化营商环境工作的组织领导，完善优化营商环境的政策措施，建立优化营商环境议事协调工作机制，解决优化营商环境工作中的重大问题。 -/
def norm_cc0a9c3d7703_4 : Norm := ⟨"各级人民政府", "加强对优化营商环境工作的组织领导，完善优化营商环境的政策措施，建立优化营商环境议事协调工作机制，解决优化营商环境工作中的重大问题", .require⟩
theorem cases_cc0a9c3d7703_4 : Cases norm_cc0a9c3d7703_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府及有关部门应当按照国家规定，实行统一的市场准入负面清单制度。 -/
def norm_cc0a9c3d7703_10 : Norm := ⟨"各级人民政府及有关部门", "按照国家规定，实行统一的市场准入负面清单制度", .require⟩
theorem cases_cc0a9c3d7703_10 : Cases norm_cc0a9c3d7703_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市场主体登记等相关部门应当按照国家和省有关规定，优化市场主体注销办理流程，推行网上注销服务，提升市场主体注销便利度。 -/
def norm_cc0a9c3d7703_13 : Norm := ⟨"市场主体登记等相关部门", "按照国家和省有关规定，优化市场主体注销办理流程，推行网上注销服务，提升市场主体注销便利度", .require⟩
theorem cases_cc0a9c3d7703_13 : Cases norm_cc0a9c3d7703_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当保障各类市场主体平等使用资金、技术、数据、人力资源、土地使用权等各类生产要素和公共服务资源。 -/
def norm_cc0a9c3d7703_14 : Norm := ⟨"各级人民政府", "保障各类市场主体平等使用资金、技术、数据、人力资源、土地使用权等各类生产要素和公共服务资源", .require⟩
theorem cases_cc0a9c3d7703_14 : Cases norm_cc0a9c3d7703_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　人力资源和社会保障部门应当加强人力资源服务标准化建设，促进人力资源合理流动和优化配置，保障市场主体用工稳定。 -/
def norm_cc0a9c3d7703_22 : Norm := ⟨"人力资源和社会保障部门", "加强人力资源服务标准化建设，促进人力资源合理流动和优化配置，保障市场主体用工稳定", .require⟩
theorem cases_cc0a9c3d7703_22 : Cases norm_cc0a9c3d7703_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当增强服务意识，按照减环节、减材料、减时限、减费用、优服务的原则，创新政务服务方式，为市场主体提供标准化、规范化、便利化的政务服务。 -/
def norm_cc0a9c3d7703_25 : Norm := ⟨"各级人民政府", "增强服务意识，按照减环节、减材料、减时限、减费用、优服务的原则，创新政务服务方式，为市场主体提供标准化、规范化、便利化的政务服务", .require⟩
theorem cases_cc0a9c3d7703_25 : Cases norm_cc0a9c3d7703_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当根据本市实际制定产业发展规划和产业引导政策，积极构建以新一代电子信息、生物医药、装备制造、现代食品、商贸物流产业等为引领的现代产业体系，加快向集群化、高端化、智能化、绿色化方向发展。 -/
def norm_cc0a9c3d7703_42 : Norm := ⟨"市人民政府", "根据本市实际制定产业发展规划和产业引导政策，积极构建以新一代电子信息、生物医药、装备制造、现代食品、商贸物流产业等为引领的现代产业体系，加快向集群化、高端化、智能化、绿色化方向发展", .require⟩
theorem cases_cc0a9c3d7703_42 : Cases norm_cc0a9c3d7703_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市人民政府应当加快产业园区规划和建设，打造主导产业清晰、产业链条完整、产业功能先进、空间布局有序、社会服务完备、园区治理有效的现代产业园区。 -/
def norm_cc0a9c3d7703_46 : Norm := ⟨"市人民政府", "加快产业园区规划和建设，打造主导产业清晰、产业链条完整、产业功能先进、空间布局有序、社会服务完备、园区治理有效的现代产业园区", .require⟩
theorem cases_cc0a9c3d7703_46 : Cases norm_cc0a9c3d7703_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市科学技术主管部门应当依托产业园区核心区，支持建设多元主体投入、市场机制运作、面向社会开放、服务中小企业的科技资源共享平台，为企业提供开放性科研设施、专业技术服务、投资融资、创业孵化等公共服务。 -/
def norm_cc0a9c3d7703_47 : Norm := ⟨"市科学技术主管部门", "依托产业园区核心区，支持建设多元主体投入、市场机制运作、面向社会开放、服务中小企业的科技资源共享平台，为企业提供开放性科研设施、专业技术服务、投资融资、创业孵化等公共服务", .require⟩
theorem cases_cc0a9c3d7703_47 : Cases norm_cc0a9c3d7703_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　行政执法机关应当细化量化行政处罚基准，规范自由裁量权行使。 -/
def norm_cc0a9c3d7703_52 : Norm := ⟨"行政执法机关", "细化量化行政处罚基准，规范自由裁量权行使", .require⟩
theorem cases_cc0a9c3d7703_52 : Cases norm_cc0a9c3d7703_52 .aligned .opposed := obligation _ _

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
-/
/- 原文节选　第六条　供热主管部门应当会同同级发展和改革、自然资源和规划、生态环境等有关部门依据国土空间总体规划，按照合理布局、科学安排、统筹协调的原则，编制供热专项规划，依照法定程序，经批准后实施。 -/
def norm_9320edbd03ef_6 : Norm := ⟨"供热主管部门", "会同同级发展和改革、自然资源和规划、生态环境等有关部门依据国土空间总体规划，按照合理布局、科学安排、统筹协调的原则，编制供热专项规划，依照法定程序，经批准后实施", .require⟩
theorem cases_9320edbd03ef_6 : Cases norm_9320edbd03ef_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　供热主管部门应当根据供热专项规划、城市发展进程和具体项目建设进度，推进热源和管网建设。 -/
def norm_9320edbd03ef_7 : Norm := ⟨"供热主管部门", "根据供热专项规划、城市发展进程和具体项目建设进度，推进热源和管网建设", .require⟩
theorem cases_9320edbd03ef_7 : Cases norm_9320edbd03ef_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建设单位应当承担供热系统的保修责任。 -/
def norm_9320edbd03ef_16 : Norm := ⟨"建设单位", "承担供热系统的保修责任", .require⟩
theorem cases_9320edbd03ef_16 : Cases norm_9320edbd03ef_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　发展和改革部门应当协调相关企业和单位，在采暖期按照以热定电原则，合理制定热电联产机组的电力生产、热力供应计划，满足热用户采暖热负荷需求。 -/
def norm_9320edbd03ef_17 : Norm := ⟨"发展和改革部门", "协调相关企业和单位，在采暖期按照以热定电原则，合理制定热电联产机组的电力生产、热力供应计划，满足热用户采暖热负荷需求", .require⟩
theorem cases_9320edbd03ef_17 : Cases norm_9320edbd03ef_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　供热主管部门应当建立供热监管信息平台，实现热源、热网、热用户室温监测数据的综合应用和数据共享。 -/
def norm_9320edbd03ef_19 : Norm := ⟨"供热主管部门", "建立供热监管信息平台，实现热源、热网、热用户室温监测数据的综合应用和数据共享", .require⟩
theorem cases_9320edbd03ef_19 : Cases norm_9320edbd03ef_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　供热主管部门应当建立信用记录，将擅自停业停供、不按照规定期限供热、不按照经营许可范围从事供热经营活动的供热单位列入失信名单。 -/
def norm_9320edbd03ef_27 : Norm := ⟨"供热主管部门", "建立信用记录，将擅自停业停供、不按照规定期限供热、不按照经营许可范围从事供热经营活动的供热单位列入失信名单", .require⟩
theorem cases_9320edbd03ef_27 : Cases norm_9320edbd03ef_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　供热主管部门应当定期组织对供热单位进行评估评价，并向社会公布评估评价结果。 -/
def norm_9320edbd03ef_31 : Norm := ⟨"供热主管部门", "定期组织对供热单位进行评估评价，并向社会公布评估评价结果", .require⟩
theorem cases_9320edbd03ef_31 : Cases norm_9320edbd03ef_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　供热单位应当按照规定在其供热设施及其安全防护范围内，设置明显的安全警示标志。 -/
def norm_9320edbd03ef_46 : Norm := ⟨"供热单位", "按照规定在其供热设施及其安全防护范围内，设置明显的安全警示标志", .require⟩
theorem cases_9320edbd03ef_46 : Cases norm_9320edbd03ef_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　供热单位应当建立健全安全生产责任制，定期检查、维护供热设施，确保供热设施正常运行。 -/
def norm_9320edbd03ef_47 : Norm := ⟨"供热单位", "建立健全安全生产责任制，定期检查、维护供热设施，确保供热设施正常运行", .require⟩
theorem cases_9320edbd03ef_47 : Cases norm_9320edbd03ef_47 .aligned .opposed := obligation _ _

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
-/
/- 原文节选　第五条　市人民政府应当加强停车管理的组织领导，建立综合协调机制，研究解决停车管理中的重大问题，督促有关部门履行规定的职责。 -/
def norm_b966712276a8_5 : Norm := ⟨"市人民政府", "加强停车管理的组织领导，建立综合协调机制，研究解决停车管理中的重大问题，督促有关部门履行规定的职责", .require⟩
theorem cases_b966712276a8_5 : Cases norm_b966712276a8_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当按照职责权限加强公共交通基础设施建设，优化公共交通网络，为公众绿色出行提供条件，缓解停车压力。 -/
def norm_b966712276a8_8 : Norm := ⟨"县级以上人民政府", "按照职责权限加强公共交通基础设施建设，优化公共交通网络，为公众绿色出行提供条件，缓解停车压力", .require⟩
theorem cases_b966712276a8_8 : Cases norm_b966712276a8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府自然资源和规划部门应当按照职责权限会同发展改革、住房城乡建设、公安机关交通管理、城市管理综合行政执法等部门，组织编制停车设施专项规划，报同级人民政府批准后实施。 -/
def norm_b966712276a8_10 : Norm := ⟨"县级以上人民政府自然资源和规划部门", "按照职责权限会同发展改革、住房城乡建设、公安机关交通管理、城市管理综合行政执法等部门，组织编制停车设施专项规划，报同级人民政府批准后实施", .require⟩
theorem cases_b966712276a8_10 : Cases norm_b966712276a8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府自然资源和规划部门应当按照职责权限会同住房城乡建设、公安机关交通管理、城市管理综合行政执法等部门，按照国家、省的有关规定，根据停车设施专项规划制定建设项目机动车和非机动车停车泊位配建标准，报同级人民政府批准后实施，并实行动态调整。 -/
def norm_b966712276a8_11 : Norm := ⟨"县级以上人民政府自然资源和规划部门", "按照职责权限会同住房城乡建设、公安机关交通管理、城市管理综合行政执法等部门，按照国家、省的有关规定，根据停车设施专项规划制定建设项目机动车和非机动车停车泊位配建标准，报同级人民政府批准后实施，并实行动态调整", .require⟩
theorem cases_b966712276a8_11 : Cases norm_b966712276a8_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市管理综合行政执法部门应当合理设置非机动车停放区，引导非机动车有序停放。 -/
def norm_b966712276a8_23 : Norm := ⟨"城市管理综合行政执法部门", "合理设置非机动车停放区，引导非机动车有序停放", .require⟩
theorem cases_b966712276a8_23 : Cases norm_b966712276a8_23 .aligned .opposed := obligation _ _

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
-/
/- 原文节选　第十三条　任何组织和个人不得侵占、破坏公共体育设施。 -/
def norm_538ab0144956_13 : Norm := ⟨"任何组织和个人", "侵占、破坏公共体育设施", .forbid⟩
theorem cases_538ab0144956_13 : Cases norm_538ab0144956_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　学校应当在课余时间和节假日向学生开放体育设施。 -/
def norm_538ab0144956_16 : Norm := ⟨"学校", "在课余时间和节假日向学生开放体育设施", .require⟩
theorem cases_538ab0144956_16 : Cases norm_538ab0144956_16 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当建立健全全民健身公共服务绩效评估制度，定期开展督导检查，对各相关部门、县（市、区）全民健身工作绩效进行评价。 -/
def norm_538ab0144956_41 : Norm := ⟨"市人民政府", "建立健全全民健身公共服务绩效评估制度，定期开展督导检查，对各相关部门、县（市、区）全民健身工作绩效进行评价", .require⟩
theorem cases_538ab0144956_41 : Cases norm_538ab0144956_41 .aligned .opposed := obligation _ _

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
-/
/- 原文节选　第八条　公民应当做到爱国守法、敬业奉献、明礼诚信、团结友善、勤俭自强、恪尽职守。 -/
def norm_c660a187536d_8 : Norm := ⟨"公民", "做到爱国守法、敬业奉献、明礼诚信、团结友善、勤俭自强、恪尽职守", .require⟩
theorem cases_c660a187536d_8 : Cases norm_c660a187536d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　行政执法部门应当健全文明执法行为规范。 -/
def norm_c660a187536d_16 : Norm := ⟨"行政执法部门", "健全文明执法行为规范", .require⟩
theorem cases_c660a187536d_16 : Cases norm_c660a187536d_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当根据本条例规定，于条例施行之日起一年内制定具体实施办法。 -/
def norm_c660a187536d_29 : Norm := ⟨"市人民政府", "根据本条例规定，于条例施行之日起一年内制定具体实施办法", .require⟩
theorem cases_c660a187536d_29 : Cases norm_c660a187536d_29 .aligned .opposed := obligation _ _

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
-/
/- 原文节选　第五条　县级以上人民政府应当将公园事业纳入国民经济和社会发展规划，保障公园规划建设、保护发展、管理服务等工作所需经费。 -/
def norm_89b2e074d9b3_5 : Norm := ⟨"县级以上人民政府", "将公园事业纳入国民经济和社会发展规划，保障公园规划建设、保护发展、管理服务等工作所需经费", .require⟩
theorem cases_89b2e074d9b3_5 : Cases norm_89b2e074d9b3_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　园林部门应当根据城市防灾减灾等相关规划，协同配合有关部门利用公园建设应急避难场所。 -/
def norm_89b2e074d9b3_19 : Norm := ⟨"园林部门", "根据城市防灾减灾等相关规划，协同配合有关部门利用公园建设应急避难场所", .require⟩
theorem cases_89b2e074d9b3_19 : Cases norm_89b2e074d9b3_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公园管理单位应当规范服务行为，为游人提供方便、舒适的游园服务。 -/
def norm_89b2e074d9b3_20 : Norm := ⟨"公园管理单位", "规范服务行为，为游人提供方便、舒适的游园服务", .require⟩
theorem cases_89b2e074d9b3_20 : Cases norm_89b2e074d9b3_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公园管理单位应当按照公园精细化养护管理标准，做好园林植物的水肥管理、造型修剪和病虫害防治等养护工作。 -/
def norm_89b2e074d9b3_21 : Norm := ⟨"公园管理单位", "按照公园精细化养护管理标准，做好园林植物的水肥管理、造型修剪和病虫害防治等养护工作", .require⟩
theorem cases_89b2e074d9b3_21 : Cases norm_89b2e074d9b3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公园管理单位应当加强安全管理，健全安全管理制度，落实安全责任，制定和完善突发事件应急预案，定期组织应急演练。 -/
def norm_89b2e074d9b3_24 : Norm := ⟨"公园管理单位", "加强安全管理，健全安全管理制度，落实安全责任，制定和完善突发事件应急预案，定期组织应急演练", .require⟩
theorem cases_89b2e074d9b3_24 : Cases norm_89b2e074d9b3_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公园管理单位应当加强车辆管理，在公园入口处设置防冲撞设施。 -/
def norm_89b2e074d9b3_25 : Norm := ⟨"公园管理单位", "加强车辆管理，在公园入口处设置防冲撞设施", .require⟩
theorem cases_89b2e074d9b3_25 : Cases norm_89b2e074d9b3_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　园林部门应当组织开展公园绿地开放共享工作，指导公园管理单位开放公园中具备条件的草坪和林下空间。 -/
def norm_89b2e074d9b3_26 : Norm := ⟨"园林部门", "组织开展公园绿地开放共享工作，指导公园管理单位开放公园中具备条件的草坪和林下空间", .require⟩
theorem cases_89b2e074d9b3_26 : Cases norm_89b2e074d9b3_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公园管理单位应当结合公园实际情况，完善休憩、文化、科普、阅读、健身等配套服务设施，提升公园服务功能。 -/
def norm_89b2e074d9b3_27 : Norm := ⟨"公园管理单位", "结合公园实际情况，完善休憩、文化、科普、阅读、健身等配套服务设施，提升公园服务功能", .require⟩
theorem cases_89b2e074d9b3_27 : Cases norm_89b2e074d9b3_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公园管理单位应当加强配套服务经营活动管理，提供便民服务。 -/
def norm_89b2e074d9b3_28 : Norm := ⟨"公园管理单位", "加强配套服务经营活动管理，提供便民服务", .require⟩
theorem cases_89b2e074d9b3_28 : Cases norm_89b2e074d9b3_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　园林部门应当加强公园信息化建设，提升公园管理的数字化、智能化水平。 -/
def norm_89b2e074d9b3_31 : Norm := ⟨"园林部门", "加强公园信息化建设，提升公园管理的数字化、智能化水平", .require⟩
theorem cases_89b2e074d9b3_31 : Cases norm_89b2e074d9b3_31 .aligned .opposed := obligation _ _

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
-/
/- 原文节选　第六条　相关部门应当通过多种形式开展依法养犬、文明养犬宣传教育活动。 -/
def norm_f99258281e6d_6 : Norm := ⟨"相关部门", "通过多种形式开展依法养犬、文明养犬宣传教育活动", .require⟩
theorem cases_f99258281e6d_6 : Cases norm_f99258281e6d_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　公安机关应当设立犬只留检场所，收容遗弃犬、流浪犬、养犬人自愿送交的和有关部门扣押、没收的犬只。 -/
def norm_f99258281e6d_35 : Norm := ⟨"公安机关", "设立犬只留检场所，收容遗弃犬、流浪犬、养犬人自愿送交的和有关部门扣押、没收的犬只", .require⟩
theorem cases_f99258281e6d_35 : Cases norm_f99258281e6d_35 .aligned .opposed := obligation _ _

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
-/
/- 原文节选　第八条　县级以上人民政府应当为符合条件的再生资源利用企业落实有关税收优惠政策和其他财政扶持政策。 -/
def norm_ec3a1caf3f7f_8 : Norm := ⟨"县级以上人民政府", "为符合条件的再生资源利用企业落实有关税收优惠政策和其他财政扶持政策", .require⟩
theorem cases_ec3a1caf3f7f_8 : Cases norm_ec3a1caf3f7f_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当加强再生资源回收利用宣传教育，普及再生资源回收利用知识，增强全社会节约资源、保护环境的意识，营造全社会重视和支持再生资源回收利用的氛围。 -/
def norm_ec3a1caf3f7f_9 : Norm := ⟨"各级人民政府", "加强再生资源回收利用宣传教育，普及再生资源回收利用知识，增强全社会节约资源、保护环境的意识，营造全社会重视和支持再生资源回收利用的氛围", .require⟩
theorem cases_ec3a1caf3f7f_9 : Cases norm_ec3a1caf3f7f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　再生资源回收管理部门应当按照再生资源回收体系建设规划，统筹安排再生资源回收网点布局，指导协调再生资源固定回收站（点）和分拣中心建设。 -/
def norm_ec3a1caf3f7f_10 : Norm := ⟨"再生资源回收管理部门", "按照再生资源回收体系建设规划，统筹安排再生资源回收网点布局，指导协调再生资源固定回收站（点）和分拣中心建设", .require⟩
theorem cases_ec3a1caf3f7f_10 : Cases norm_ec3a1caf3f7f_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　再生资源回收行业协会应当加强行业自律，制定并监督执行行业自律性规范，反映从业人员的诉求，维护行业利益，接受再生资源回收管理部门的业务指导。 -/
def norm_ec3a1caf3f7f_23 : Norm := ⟨"再生资源回收行业协会", "加强行业自律，制定并监督执行行业自律性规范，反映从业人员的诉求，维护行业利益，接受再生资源回收管理部门的业务指导", .require⟩
theorem cases_ec3a1caf3f7f_23 : Cases norm_ec3a1caf3f7f_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府及有关部门应当加大对再生产品的采购支持力度。 -/
def norm_ec3a1caf3f7f_26 : Norm := ⟨"县级以上人民政府及有关部门", "加大对再生产品的采购支持力度", .require⟩
theorem cases_ec3a1caf3f7f_26 : Cases norm_ec3a1caf3f7f_26 .aligned .opposed := obligation _ _

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
-/
/- 原文节选　第八条　道路运输管理机构应当建立出租汽车经营者和从业人员服务质量信誉考核制度，定期考核并向社会公布考核结果，组织开展“争做文明使者”等活动。 -/
def norm_4f130a964b2d_8 : Norm := ⟨"道路运输管理机构", "建立出租汽车经营者和从业人员服务质量信誉考核制度，定期考核并向社会公布考核结果，组织开展“争做文明使者”等活动", .require⟩
theorem cases_4f130a964b2d_8 : Cases norm_4f130a964b2d_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　出租汽车租赁经营者应当确保向承租人提供的车辆技术性能良好，符合安全行驶条件，向承租人告知车辆技术状况、车辆保险的投保情况、救援服务等内容。 -/
def norm_4f130a964b2d_37 : Norm := ⟨"出租汽车租赁经营者", "确保向承租人提供的车辆技术性能良好，符合安全行驶条件，向承租人告知车辆技术状况、车辆保险的投保情况、救援服务等内容", .require⟩
theorem cases_4f130a964b2d_37 : Cases norm_4f130a964b2d_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　道路运输管理机构及相关部门应当建立健全失物查询和拾物查收、归还领取制度。 -/
def norm_4f130a964b2d_42 : Norm := ⟨"道路运输管理机构及相关部门", "建立健全失物查询和拾物查收、归还领取制度", .require⟩
theorem cases_4f130a964b2d_42 : Cases norm_4f130a964b2d_42 .aligned .opposed := obligation _ _

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当依法加强对立法工作的组织协调，在法规立项、重要制度设计和工作进度等方面发挥主导作用。 -/
def norm_9c707c404940_4 : Norm := ⟨"市人民代表大会及其常务委员会", "依法加强对立法工作的组织协调，在法规立项、重要制度设计和工作进度等方面发挥主导作用", .require⟩
theorem cases_9c707c404940_4 : Cases norm_9c707c404940_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　常务委员会应当编制本届任期内的立法规划和年度立法计划。 -/
def norm_9c707c404940_8 : Norm := ⟨"常务委员会", "编制本届任期内的立法规划和年度立法计划", .require⟩
theorem cases_9c707c404940_8 : Cases norm_9c707c404940_8 .aligned .opposed := obligation _ _

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
-/
/- 原文节选　第三条　县级以上人民政府应当加强对本行政区域内医疗卫生设施的规划、建设和管理工作领导，将医疗卫生设施的规划、建设和管理工作纳入国民经济和社会发展规划，协调解决相关重大问题。 -/
def norm_8dcbb980fafe_3 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内医疗卫生设施的规划、建设和管理工作领导，将医疗卫生设施的规划、建设和管理工作纳入国民经济和社会发展规划，协调解决相关重大问题", .require⟩
theorem cases_8dcbb980fafe_3 : Cases norm_8dcbb980fafe_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府卫生健康主管部门应当按照职责权限会同自然资源和规划部门，依据国土空间规划编制本级医疗卫生设施规划，并与医疗卫生服务体系规划相衔接。 -/
def norm_8dcbb980fafe_6 : Norm := ⟨"县级以上人民政府卫生健康主管部门", "按照职责权限会同自然资源和规划部门，依据国土空间规划编制本级医疗卫生设施规划，并与医疗卫生服务体系规划相衔接", .require⟩
theorem cases_8dcbb980fafe_6 : Cases norm_8dcbb980fafe_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　自然资源和规划部门应当按照医疗卫生设施规划确定的用地要求，核定医疗卫生设施建设用地的区位和规模。 -/
def norm_8dcbb980fafe_10 : Norm := ⟨"自然资源和规划部门", "按照医疗卫生设施规划确定的用地要求，核定医疗卫生设施建设用地的区位和规模", .require⟩
theorem cases_8dcbb980fafe_10 : Cases norm_8dcbb980fafe_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当将医疗卫生设施建设用地纳入土地利用总体规划。 -/
def norm_8dcbb980fafe_11 : Norm := ⟨"县级以上人民政府", "将医疗卫生设施建设用地纳入土地利用总体规划", .require⟩
theorem cases_8dcbb980fafe_11 : Cases norm_8dcbb980fafe_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当加大对医疗卫生设施建设的投入，公共卫生设施和政府举办的非营利性医疗卫生设施的建设资金由政府财政予以保障。 -/
def norm_8dcbb980fafe_13 : Norm := ⟨"县级以上人民政府", "加大对医疗卫生设施建设的投入，公共卫生设施和政府举办的非营利性医疗卫生设施的建设资金由政府财政予以保障", .require⟩
theorem cases_8dcbb980fafe_13 : Cases norm_8dcbb980fafe_13 .aligned .opposed := obligation _ _

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
-/
/- 原文节选　第八条　县级以上人大常委会和人民政府应当逐步建立规范、统一的规范性文件电子报备系统，提高报备效率。 -/
def norm_70986d3f0121_8 : Norm := ⟨"县级以上人大常委会和人民政府", "逐步建立规范、统一的规范性文件电子报备系统，提高报备效率", .require⟩
theorem cases_70986d3f0121_8 : Cases norm_70986d3f0121_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　备案审查工作机构应当及时将规范性文件审查结束后的相关材料分类、登记、存档备查。 -/
def norm_70986d3f0121_20 : Norm := ⟨"备案审查工作机构", "及时将规范性文件审查结束后的相关材料分类、登记、存档备查", .require⟩
theorem cases_70986d3f0121_20 : Cases norm_70986d3f0121_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当将本级人大常委会规范性文件备案审查工作的日常办公经费以及业务培训、档案保管、调研、咨询、论证等经费列入财政预算。 -/
def norm_70986d3f0121_23 : Norm := ⟨"县级以上人民政府", "将本级人大常委会规范性文件备案审查工作的日常办公经费以及业务培训、档案保管、调研、咨询、论证等经费列入财政预算", .require⟩
theorem cases_70986d3f0121_23 : Cases norm_70986d3f0121_23 .aligned .opposed := obligation _ _

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
-/
/- 原文节选　第三十六条　城乡规划主管部门应当依据控制性详细规划、乡规划和村庄规划以及国家、省、市有关规定出具规划条件。 -/
def norm_c9f8eb2faa87_36 : Norm := ⟨"城乡规划主管部门", "依据控制性详细规划、乡规划和村庄规划以及国家、省、市有关规定出具规划条件", .require⟩
theorem cases_c9f8eb2faa87_36 : Cases norm_c9f8eb2faa87_36 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　城乡规划主管部门应当对批准后的建设工程进行监管。 -/
def norm_c9f8eb2faa87_53 : Norm := ⟨"城乡规划主管部门", "对批准后的建设工程进行监管", .require⟩
theorem cases_c9f8eb2faa87_53 : Cases norm_c9f8eb2faa87_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市人民政府应当建立城乡规划督察制度。 -/
def norm_c9f8eb2faa87_56 : Norm := ⟨"市人民政府", "建立城乡规划督察制度", .require⟩
theorem cases_c9f8eb2faa87_56 : Cases norm_c9f8eb2faa87_56 .aligned .opposed := obligation _ _

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
-/
/- 原文节选　第七条　县级以上人民政府应当将城市公共供水事业纳入国民经济和社会发展计划，加强供水水源保护和供水基础设施的财政投入，适应城市发展需要。 -/
def norm_6b8c23510926_7 : Norm := ⟨"县级以上人民政府", "将城市公共供水事业纳入国民经济和社会发展计划，加强供水水源保护和供水基础设施的财政投入，适应城市发展需要", .require⟩
theorem cases_6b8c23510926_7 : Cases norm_6b8c23510926_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府城市供水主管部门应当会同城乡规划行政主管部门，按照统筹规划、统一管理、合理布局、协同发展的原则编制城市供水专项规划，经同级人民政府批准后，由城市供水主管部门组织实施。 -/
def norm_6b8c23510926_10 : Norm := ⟨"县级以上人民政府城市供水主管部门", "会同城乡规划行政主管部门，按照统筹规划、统一管理、合理布局、协同发展的原则编制城市供水专项规划，经同级人民政府批准后，由城市供水主管部门组织实施", .require⟩
theorem cases_6b8c23510926_10 : Cases norm_6b8c23510926_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　供水单位应当加强对城市供水设施的检查和维护。 -/
def norm_6b8c23510926_21 : Norm := ⟨"供水单位", "加强对城市供水设施的检查和维护", .require⟩
theorem cases_6b8c23510926_21 : Cases norm_6b8c23510926_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　供水单位应当按照国家有关技术标准要求设置公共消火栓。 -/
def norm_6b8c23510926_23 : Norm := ⟨"供水单位", "按照国家有关技术标准要求设置公共消火栓", .require⟩
theorem cases_6b8c23510926_23 : Cases norm_6b8c23510926_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　供水单位应当按照县级以上人民政府价格主管部门确定的水价收取水费，并使用统一收费凭证。 -/
def norm_6b8c23510926_29 : Norm := ⟨"供水单位", "按照县级以上人民政府价格主管部门确定的水价收取水费，并使用统一收费凭证", .require⟩
theorem cases_6b8c23510926_29 : Cases norm_6b8c23510926_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　供水单位应当按照合同约定为用户安装结算水表。 -/
def norm_6b8c23510926_33 : Norm := ⟨"供水单位", "按照合同约定为用户安装结算水表", .require⟩
theorem cases_6b8c23510926_33 : Cases norm_6b8c23510926_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　二次供水设施管理单位应当对储水设施每半年至少进行一次清洗、消毒。 -/
def norm_6b8c23510926_40 : Norm := ⟨"二次供水设施管理单位", "对储水设施每半年至少进行一次清洗、消毒", .require⟩
theorem cases_6b8c23510926_40 : Cases norm_6b8c23510926_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　供水单位应当建立水质检测机构，配备必要的水质检测设备和专职检测人员，建立健全水质检测制度，按照国家规定对水质进行检测，保证供水水质符合国家规定标准。 -/
def norm_6b8c23510926_43 : Norm := ⟨"供水单位", "建立水质检测机构，配备必要的水质检测设备和专职检测人员，建立健全水质检测制度，按照国家规定对水质进行检测，保证供水水质符合国家规定标准", .require⟩
theorem cases_6b8c23510926_43 : Cases norm_6b8c23510926_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　供水单位应当做好水源水质检测工作。 -/
def norm_6b8c23510926_44 : Norm := ⟨"供水单位", "做好水源水质检测工作", .require⟩
theorem cases_6b8c23510926_44 : Cases norm_6b8c23510926_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　二次供水设施管理单位应当建立水质管理制度和检测档案。 -/
def norm_6b8c23510926_46 : Norm := ⟨"二次供水设施管理单位", "建立水质管理制度和检测档案", .require⟩
theorem cases_6b8c23510926_46 : Cases norm_6b8c23510926_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　供水单位应当严格落实安全生产责任制，建立健全安全生产管理机构，配备专职安全生产管理人员，保证安全生产条件所必需的资金投入，保障城市供水安全。 -/
def norm_6b8c23510926_50 : Norm := ⟨"供水单位", "严格落实安全生产责任制，建立健全安全生产管理机构，配备专职安全生产管理人员，保证安全生产条件所必需的资金投入，保障城市供水安全", .require⟩
theorem cases_6b8c23510926_50 : Cases norm_6b8c23510926_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府应当建立城市供水应急管理制度，制定并适时修订城市供水应急预案，预防和减少突发城市供水事件造成的损害。 -/
def norm_6b8c23510926_51 : Norm := ⟨"县级以上人民政府", "建立城市供水应急管理制度，制定并适时修订城市供水应急预案，预防和减少突发城市供水事件造成的损害", .require⟩
theorem cases_6b8c23510926_51 : Cases norm_6b8c23510926_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　供水单位应当根据政府的相关应急预案，依法制定本单位的各类突发事件和公共安全事故应急预案，建立应急救援组织，配备应急救援器材设备，并定期组织演练。 -/
def norm_6b8c23510926_52 : Norm := ⟨"供水单位", "根据政府的相关应急预案，依法制定本单位的各类突发事件和公共安全事故应急预案，建立应急救援组织，配备应急救援器材设备，并定期组织演练", .require⟩
theorem cases_6b8c23510926_52 : Cases norm_6b8c23510926_52 .aligned .opposed := obligation _ _

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
-/
/- 原文节选　第二十八条　园林部门应当加强对本行政区域内园林绿化工程建设的事中事后监管，建立工程质量安全和诚信行为动态监管机制，建立综合评价体系。 -/
def norm_0e413a032353_28 : Norm := ⟨"园林部门", "加强对本行政区域内园林绿化工程建设的事中事后监管，建立工程质量安全和诚信行为动态监管机制，建立综合评价体系", .require⟩
theorem cases_0e413a032353_28 : Cases norm_0e413a032353_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当将园林绿化养护费用纳入本级财政年度预算，专款专用。 -/
def norm_0e413a032353_30 : Norm := ⟨"各级人民政府", "将园林绿化养护费用纳入本级财政年度预算，专款专用", .require⟩
theorem cases_0e413a032353_30 : Cases norm_0e413a032353_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　园林部门应当制定城市绿地、树木养护管理有关制度和技术规范，并对养护管理单位给予技术指导。 -/
def norm_0e413a032353_31 : Norm := ⟨"园林部门", "制定城市绿地、树木养护管理有关制度和技术规范，并对养护管理单位给予技术指导", .require⟩
theorem cases_0e413a032353_31 : Cases norm_0e413a032353_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级人民政府园林部门应当加强对日常养护责任人的技术指导和培训，提高日常养护责任人的科学养护能力。 -/
def norm_0e413a032353_35 : Norm := ⟨"县级人民政府园林部门", "加强对日常养护责任人的技术指导和培训，提高日常养护责任人的科学养护能力", .require⟩
theorem cases_0e413a032353_35 : Cases norm_0e413a032353_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　园林部门应当会同林业、农业等相关部门建立植物疫情监测预报网络，健全有害生物预警预防控制体系，编制病虫害和灾害事件应急预案，加强植物检疫和有害生物防治。 -/
def norm_0e413a032353_37 : Norm := ⟨"园林部门", "会同林业、农业等相关部门建立植物疫情监测预报网络，健全有害生物预警预防控制体系，编制病虫害和灾害事件应急预案，加强植物检疫和有害生物防治", .require⟩
theorem cases_0e413a032353_37 : Cases norm_0e413a032353_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　园林部门应当对引进外地的苗木、花草和种子的检疫报告进行查验，指导养护管理单位做好防疫工作。 -/
def norm_0e413a032353_38 : Norm := ⟨"园林部门", "对引进外地的苗木、花草和种子的检疫报告进行查验，指导养护管理单位做好防疫工作", .require⟩
theorem cases_0e413a032353_38 : Cases norm_0e413a032353_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　任何单位和个人不得擅自砍伐树木。 -/
def norm_0e413a032353_44 : Norm := ⟨"任何单位和个人", "擅自砍伐树木", .forbid⟩
theorem cases_0e413a032353_44 : Cases norm_0e413a032353_44 .opposed .aligned := prohibition _ _

/- 原文节选　第五十一条　园林部门应当建立完善城市园林绿化管理信息系统，运用物联网和大数据技术，对城市绿地实施检测和监控，适时公布绿地规划、建设、养护等信息，逐步实现数字化、精细化、规范化管理。 -/
def norm_0e413a032353_51 : Norm := ⟨"园林部门", "建立完善城市园林绿化管理信息系统，运用物联网和大数据技术，对城市绿地实施检测和监控，适时公布绿地规划、建设、养护等信息，逐步实现数字化、精细化、规范化管理", .require⟩
theorem cases_0e413a032353_51 : Cases norm_0e413a032353_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　园林部门应当按照园林绿化管理规范和标准，加强对园林绿化工作的监督检查，及时处理园林绿化违法行为的投诉和举报。 -/
def norm_0e413a032353_52 : Norm := ⟨"园林部门", "按照园林绿化管理规范和标准，加强对园林绿化工作的监督检查，及时处理园林绿化违法行为的投诉和举报", .require⟩
theorem cases_0e413a032353_52 : Cases norm_0e413a032353_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　绿地养护管理单位应当建立巡查制度，加强日常巡查，及时发现、劝阻、制止损害园林绿化的行为。 -/
def norm_0e413a032353_53 : Norm := ⟨"绿地养护管理单位", "建立巡查制度，加强日常巡查，及时发现、劝阻、制止损害园林绿化的行为", .require⟩
theorem cases_0e413a032353_53 : Cases norm_0e413a032353_53 .aligned .opposed := obligation _ _

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
-/
/- 原文节选　第八条　市城市管理部门应当加强对县(市、区)城市管理部门的业务指导，并定期开展检查评价，提升城市市容和环境卫生管理水平。 -/
def norm_8483990dde02_8 : Norm := ⟨"市城市管理部门", "加强对县(市、区)城市管理部门的业务指导，并定期开展检查评价，提升城市市容和环境卫生管理水平", .require⟩
theorem cases_8483990dde02_8 : Cases norm_8483990dde02_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　施工单位应当在建设工地配备符合规定要求的生活垃圾分类收集容器、设置临时水冲厕所，并保持整洁、完好。 -/
def norm_8483990dde02_36 : Norm := ⟨"施工单位", "在建设工地配备符合规定要求的生活垃圾分类收集容器、设置临时水冲厕所，并保持整洁、完好", .require⟩
theorem cases_8483990dde02_36 : Cases norm_8483990dde02_36 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　城市管理部门应当严格执行行政执法公示制度，按照规定将执法人员、执法依据、执法权限、执法程序、执法结果、监督方式等行政执法信息向社会公开，实现行政执法公开透明。 -/
def norm_8483990dde02_54 : Norm := ⟨"城市管理部门", "严格执行行政执法公示制度，按照规定将执法人员、执法依据、执法权限、执法程序、执法结果、监督方式等行政执法信息向社会公开，实现行政执法公开透明", .require⟩
theorem cases_8483990dde02_54 : Cases norm_8483990dde02_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　城市管理部门应当严格执行行政执法全过程记录制度，采取文字、音像等记录方式，对执法程序启动、调查取证、审查决定、送达执行等环节进行记录，实现行政执法全过程留痕和可回溯管理。 -/
def norm_8483990dde02_55 : Norm := ⟨"城市管理部门", "严格执行行政执法全过程记录制度，采取文字、音像等记录方式，对执法程序启动、调查取证、审查决定、送达执行等环节进行记录，实现行政执法全过程留痕和可回溯管理", .require⟩
theorem cases_8483990dde02_55 : Cases norm_8483990dde02_55 .aligned .opposed := obligation _ _

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
-/
/- 原文节选　第十三条　市政工程设施管理单位应当加强城市道路的巡视检查，并按照国家技术规范实施养护维修，保证完好通畅。 -/
def norm_58a254635a00_13 : Norm := ⟨"市政工程设施管理单位", "加强城市道路的巡视检查，并按照国家技术规范实施养护维修，保证完好通畅", .require⟩
theorem cases_58a254635a00_13 : Cases norm_58a254635a00_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市政工程设施主管部门应当制定桥下空间使用方案，加强对桥下空间的管理。 -/
def norm_58a254635a00_21 : Norm := ⟨"市政工程设施主管部门", "制定桥下空间使用方案，加强对桥下空间的管理", .require⟩
theorem cases_58a254635a00_21 : Cases norm_58a254635a00_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市政工程设施主管部门和公安机关交通管理部门应当按照有关规定和相关标准，在城市道路设置限载、限高、限宽、限长等标志。 -/
def norm_58a254635a00_22 : Norm := ⟨"市政工程设施主管部门和公安机关交通管理部门", "按照有关规定和相关标准，在城市道路设置限载、限高、限宽、限长等标志", .require⟩
theorem cases_58a254635a00_22 : Cases norm_58a254635a00_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市政工程设施主管部门应当会同有关部门编制本市的城市排水与污水处理规划，报本级人民政府批准后组织实施，并报上一级人民政府市政工程设施主管部门备案。 -/
def norm_58a254635a00_24 : Norm := ⟨"市政工程设施主管部门", "会同有关部门编制本市的城市排水与污水处理规划，报本级人民政府批准后组织实施，并报上一级人民政府市政工程设施主管部门备案", .require⟩
theorem cases_58a254635a00_24 : Cases norm_58a254635a00_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市政工程设施管理单位应当加强城市排水、防洪设施的维护管理。 -/
def norm_58a254635a00_25 : Norm := ⟨"市政工程设施管理单位", "加强城市排水、防洪设施的维护管理", .require⟩
theorem cases_58a254635a00_25 : Cases norm_58a254635a00_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市政工程设施管理单位应当加强城市照明设施的维护管理。 -/
def norm_58a254635a00_30 : Norm := ⟨"市政工程设施管理单位", "加强城市照明设施的维护管理", .require⟩
theorem cases_58a254635a00_30 : Cases norm_58a254635a00_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市政工程设施管理单位和园林绿化主管部门应当按照兼顾线路安全和树木生长的原则，共同维护城市照明设施的正常运行。 -/
def norm_58a254635a00_31 : Norm := ⟨"市政工程设施管理单位和园林绿化主管部门", "按照兼顾线路安全和树木生长的原则，共同维护城市照明设施的正常运行", .require⟩
theorem cases_58a254635a00_31 : Cases norm_58a254635a00_31 .aligned .opposed := obligation _ _

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
-/
/- 原文节选　第八条　城市排水行政主管部门应当会同发展和改革、城乡规划、建设、环境保护、水务、园林、气象等部门依据城市总体规划，结合城区防汛，编制城市排水专业规划，报本级人民政府批准后实施。 -/
def norm_8af34adee6d2_8 : Norm := ⟨"城市排水行政主管部门", "会同发展和改革、城乡规划、建设、环境保护、水务、园林、气象等部门依据城市总体规划，结合城区防汛，编制城市排水专业规划，报本级人民政府批准后实施", .require⟩
theorem cases_8af34adee6d2_8 : Cases norm_8af34adee6d2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城市排水行政主管部门应当依据排水专业规划，制定城市公共排水设施年度建设计划并组织实施。 -/
def norm_8af34adee6d2_11 : Norm := ⟨"城市排水行政主管部门", "依据排水专业规划，制定城市公共排水设施年度建设计划并组织实施", .require⟩
theorem cases_8af34adee6d2_11 : Cases norm_8af34adee6d2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　排水管理部门应当对排水施工企业施工质量进行监管，建立相应的管理制度。 -/
def norm_8af34adee6d2_15 : Norm := ⟨"排水管理部门", "对排水施工企业施工质量进行监管，建立相应的管理制度", .require⟩
theorem cases_8af34adee6d2_15 : Cases norm_8af34adee6d2_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　排水管理部门应当对排放污水的情况实施监督检查，对重点排水户每季度不少于一次，其他排水户每年不少于一次。 -/
def norm_8af34adee6d2_28 : Norm := ⟨"排水管理部门", "对排放污水的情况实施监督检查，对重点排水户每季度不少于一次，其他排水户每年不少于一次", .require⟩
theorem cases_8af34adee6d2_28 : Cases norm_8af34adee6d2_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　排水管理部门应当委托具有国家计量认证资格的排水监测机构定期对排水户排放污水的水质、水量进行监测，建立排水监测档案，并根据排水的水质、水量情况，确定重点排水户，定期向社会公布监测结果。 -/
def norm_8af34adee6d2_30 : Norm := ⟨"排水管理部门", "委托具有国家计量认证资格的排水监测机构定期对排水户排放污水的水质、水量进行监测，建立排水监测档案，并根据排水的水质、水量情况，确定重点排水户，定期向社会公布监测结果", .require⟩
theorem cases_8af34adee6d2_30 : Cases norm_8af34adee6d2_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　排水设施养护与维修单位应当按照行业养护维修技术标准，对城市排水设施定期进行养护维修，保障设施的完好和正常运行。 -/
def norm_8af34adee6d2_32 : Norm := ⟨"排水设施养护与维修单位", "按照行业养护维修技术标准，对城市排水设施定期进行养护维修，保障设施的完好和正常运行", .require⟩
theorem cases_8af34adee6d2_32 : Cases norm_8af34adee6d2_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　城市排水行政主管部门应当会同有关部门，加强对城市排水设施运行维护和保护情况的监督检查，并将检查情况及结果向社会公开。 -/
def norm_8af34adee6d2_40 : Norm := ⟨"城市排水行政主管部门", "会同有关部门，加强对城市排水设施运行维护和保护情况的监督检查，并将检查情况及结果向社会公开", .require⟩
theorem cases_8af34adee6d2_40 : Cases norm_8af34adee6d2_40 .aligned .opposed := obligation _ _

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
-/
/- 原文节选　第十五条　城市管理综合行政执法部门和其他行政主管部门应当及时通报城市管理领域行政执法信息和相关行政管理信息。 -/
def norm_9a37abb5fb9a_15 : Norm := ⟨"城市管理综合行政执法部门和其他行政主管部门", "及时通报城市管理领域行政执法信息和相关行政管理信息", .require⟩
theorem cases_9a37abb5fb9a_15 : Cases norm_9a37abb5fb9a_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市管理综合行政执法部门应当与检察机关、审判机关建立信息共享、案情通报、案件移送等制度，完善行政处罚与刑事处罚衔接机制。 -/
def norm_9a37abb5fb9a_20 : Norm := ⟨"城市管理综合行政执法部门", "与检察机关、审判机关建立信息共享、案情通报、案件移送等制度，完善行政处罚与刑事处罚衔接机制", .require⟩
theorem cases_9a37abb5fb9a_20 : Cases norm_9a37abb5fb9a_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当根据区域面积、人口数量、执法任务等因素，合理配置城市管理综合执法力量。 -/
def norm_9a37abb5fb9a_32 : Norm := ⟨"县级以上人民政府", "根据区域面积、人口数量、执法任务等因素，合理配置城市管理综合执法力量", .require⟩
theorem cases_9a37abb5fb9a_32 : Cases norm_9a37abb5fb9a_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城市管理综合行政执法部门应当加强执法队伍建设，根据需要按照行业设立专业执法队伍，搞好业务培训、考核，增强城市管理综合执法能力。 -/
def norm_9a37abb5fb9a_33 : Norm := ⟨"城市管理综合行政执法部门", "加强执法队伍建设，根据需要按照行业设立专业执法队伍，搞好业务培训、考核，增强城市管理综合执法能力", .require⟩
theorem cases_9a37abb5fb9a_33 : Cases norm_9a37abb5fb9a_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当将城市管理综合执法经费列入同级财政预算，并与城市发展速度和规模相适应，按照规定为城市管理综合行政执法部门配置执法执勤用车以及调查取证设施、通讯设施等装备。 -/
def norm_9a37abb5fb9a_34 : Norm := ⟨"县级以上人民政府", "将城市管理综合执法经费列入同级财政预算，并与城市发展速度和规模相适应，按照规定为城市管理综合行政执法部门配置执法执勤用车以及调查取证设施、通讯设施等装备", .require⟩
theorem cases_9a37abb5fb9a_34 : Cases norm_9a37abb5fb9a_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当建立数字化城市管理综合执法平台，健全城市管理综合执法数据库，实现数据互联、资源共享，提升城市管理和服务的信息化水平。 -/
def norm_9a37abb5fb9a_35 : Norm := ⟨"县级以上人民政府", "建立数字化城市管理综合执法平台，健全城市管理综合执法数据库，实现数据互联、资源共享，提升城市管理和服务的信息化水平", .require⟩
theorem cases_9a37abb5fb9a_35 : Cases norm_9a37abb5fb9a_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城市管理综合行政执法部门应当依法制定权力和责任清单，将职责范围、执法依据、执法程序、处罚标准、救济途径和监督电话等向社会公开，接受监督。 -/
def norm_9a37abb5fb9a_38 : Norm := ⟨"城市管理综合行政执法部门", "依法制定权力和责任清单，将职责范围、执法依据、执法程序、处罚标准、救济途径和监督电话等向社会公开，接受监督", .require⟩
theorem cases_9a37abb5fb9a_38 : Cases norm_9a37abb5fb9a_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　城市管理综合行政执法部门应当建立健全行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，完善行政处罚自由裁量权基准制度和执法办案评议考核制度，加强执法过程监督、案卷审核，落实执法过错责任追究。 -/
def norm_9a37abb5fb9a_39 : Norm := ⟨"城市管理综合行政执法部门", "建立健全行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，完善行政处罚自由裁量权基准制度和执法办案评议考核制度，加强执法过程监督、案卷审核，落实执法过错责任追究", .require⟩
theorem cases_9a37abb5fb9a_39 : Cases norm_9a37abb5fb9a_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当依据本条例制定具体实施办法。 -/
def norm_9a37abb5fb9a_45 : Norm := ⟨"市人民政府", "依据本条例制定具体实施办法", .require⟩
theorem cases_9a37abb5fb9a_45 : Cases norm_9a37abb5fb9a_45 .aligned .opposed := obligation _ _

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
-/
/- 原文节选　第十条　企业事业单位和其他生产经营者应当采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任。 -/
def norm_685506ab50f3_10 : Norm := ⟨"企业事业单位和其他生产经营者", "采取有效措施，防止、减少大气污染，对所造成的损害依法承担责任", .require⟩
theorem cases_685506ab50f3_10 : Cases norm_685506ab50f3_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当结合经济社会发展水平、环境质量状况、产业结构，制定全市削减重点大气污染物排放总量控制指标计划。 -/
def norm_685506ab50f3_11 : Norm := ⟨"市人民政府", "结合经济社会发展水平、环境质量状况、产业结构，制定全市削减重点大气污染物排放总量控制指标计划", .require⟩
theorem cases_685506ab50f3_11 : Cases norm_685506ab50f3_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　企业事业单位应当按照国家和省、市有关规定和标准规范的要求开展突发大气环境事件风险评估，完善突发大气环境事件风险防控措施，排查治理大气环境安全隐患，制定突发大气环境事件应急预案并备案、演练。 -/
def norm_685506ab50f3_16 : Norm := ⟨"企业事业单位", "按照国家和省、市有关规定和标准规范的要求开展突发大气环境事件风险评估，完善突发大气环境事件风险防控措施，排查治理大气环境安全隐患，制定突发大气环境事件应急预案并备案、演练", .require⟩
theorem cases_685506ab50f3_16 : Cases norm_685506ab50f3_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　重点排污单位应当按有关规定公开环境信息，并在单位门口等显著位置设置电子显示屏，公开实时污染物排放种类、浓度、数量、环保设施运行情况等信息，接受公众监督。 -/
def norm_685506ab50f3_18 : Norm := ⟨"重点排污单位", "按有关规定公开环境信息，并在单位门口等显著位置设置电子显示屏，公开实时污染物排放种类、浓度、数量、环保设施运行情况等信息，接受公众监督", .require⟩
theorem cases_685506ab50f3_18 : Cases norm_685506ab50f3_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府发展和改革部门应当会同有关部门制定区域煤炭消费总量控制规划和削减目标，重点削减工业用煤和民用煤使用量，逐步降低煤炭在一次能源消费中的比重，实现煤炭消费负增长。 -/
def norm_685506ab50f3_21 : Norm := ⟨"市人民政府发展和改革部门", "会同有关部门制定区域煤炭消费总量控制规划和削减目标，重点削减工业用煤和民用煤使用量，逐步降低煤炭在一次能源消费中的比重，实现煤炭消费负增长", .require⟩
theorem cases_685506ab50f3_21 : Cases norm_685506ab50f3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当根据国家、省有关规定依法划定并逐步扩大高污染燃料禁燃区的范围。 -/
def norm_685506ab50f3_22 : Norm := ⟨"市人民政府", "根据国家、省有关规定依法划定并逐步扩大高污染燃料禁燃区的范围", .require⟩
theorem cases_685506ab50f3_22 : Cases norm_685506ab50f3_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　机动车所有人和管理人应当加强机动车的维护和保养，确保在用机动车发动机及污染控制装置保持正常的技术状态，符合机动车污染物排放标准。 -/
def norm_685506ab50f3_34 : Norm := ⟨"机动车所有人和管理人", "加强机动车的维护和保养，确保在用机动车发动机及污染控制装置保持正常的技术状态，符合机动车污染物排放标准", .require⟩
theorem cases_685506ab50f3_34 : Cases norm_685506ab50f3_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　机动车环保检测机构应当按照规定的环保检测方法、技术规范进行检测，出具检测报告，建立机动车环保检测档案，保存检测信息和有关技术资料，并向环境保护主管部门实时传送检测数据、视频监控等相关信息。 -/
def norm_685506ab50f3_35 : Norm := ⟨"机动车环保检测机构", "按照规定的环保检测方法、技术规范进行检测，出具检测报告，建立机动车环保检测档案，保存检测信息和有关技术资料，并向环境保护主管部门实时传送检测数据、视频监控等相关信息", .require⟩
theorem cases_685506ab50f3_35 : Cases norm_685506ab50f3_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　建设单位和施工单位应当按照有关规定对施工工地采取抑尘措施，防止扬尘污染。 -/
def norm_685506ab50f3_44 : Norm := ⟨"建设单位和施工单位", "按照有关规定对施工工地采取抑尘措施，防止扬尘污染", .require⟩
theorem cases_685506ab50f3_44 : Cases norm_685506ab50f3_44 .aligned .opposed := obligation _ _

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
-/
/- 原文节选　第八条　各级人民代表大会常务委员会应当对《中华人民共和国工会法》和本办法的执行情况进行检查。 -/
def norm_43637c5b48e4_8 : Norm := ⟨"各级人民代表大会常务委员会", "对《中华人民共和国工会法》和本办法的执行情况进行检查", .require⟩
theorem cases_43637c5b48e4_8 : Cases norm_43637c5b48e4_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　本行政区域内的用人单位应当依法组建工会。 -/
def norm_43637c5b48e4_9 : Norm := ⟨"本行政区域内的用人单位", "依法组建工会", .require⟩
theorem cases_43637c5b48e4_9 : Cases norm_43637c5b48e4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　任何组织和个人不得随意将工会组织机构撤销、合并或者归属其他工作部门。 -/
def norm_43637c5b48e4_12 : Norm := ⟨"任何组织和个人", "随意将工会组织机构撤销、合并或者归属其他工作部门", .forbid⟩
theorem cases_43637c5b48e4_12 : Cases norm_43637c5b48e4_12 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　国有企业应当建立健全职工代表大会制度，工会委员会是职工代表大会的工作机构。 -/
def norm_43637c5b48e4_27 : Norm := ⟨"国有企业", "建立健全职工代表大会制度，工会委员会是职工代表大会的工作机构", .require⟩
theorem cases_43637c5b48e4_27 : Cases norm_43637c5b48e4_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府和用人单位应当为工会办公和开展文化、教育、科技、体育、疗养、休养等活动，提供必要的设施和活动场所等物质条件。 -/
def norm_43637c5b48e4_35 : Norm := ⟨"各级人民政府和用人单位", "为工会办公和开展文化、教育、科技、体育、疗养、休养等活动，提供必要的设施和活动场所等物质条件", .require⟩
theorem cases_43637c5b48e4_35 : Cases norm_43637c5b48e4_35 .aligned .opposed := obligation _ _

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
-/
/- 原文节选　第三条　市人民政府应当将两库饮用水水源保护区内水污染防治工作纳入本市国民经济和社会发展计划，按流域区域明确责任，落实防治措施。 -/
def norm_4af2a121340d_3 : Norm := ⟨"市人民政府", "将两库饮用水水源保护区内水污染防治工作纳入本市国民经济和社会发展计划，按流域区域明确责任，落实防治措施", .require⟩
theorem cases_4af2a121340d_3 : Cases norm_4af2a121340d_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当建立两库水源保护和库区生态建设补偿机制，具体办法由市人民政府制定。 -/
def norm_4af2a121340d_6 : Norm := ⟨"市人民政府", "建立两库水源保护和库区生态建设补偿机制，具体办法由市人民政府制定", .require⟩
theorem cases_4af2a121340d_6 : Cases norm_4af2a121340d_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建立两库饮用水水源保护区制度。 -/
def norm_4af2a121340d_9 : Norm := ⟨"市人民政府", "建立两库饮用水水源保护区制度", .require⟩
theorem cases_4af2a121340d_9 : Cases norm_4af2a121340d_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府生态环境主管部门应当采取措施减少污染物的排放，对已有的污染源实行总量和浓度控制，定期监测，及时报告。 -/
def norm_4af2a121340d_20 : Norm := ⟨"各级人民政府生态环境主管部门", "采取措施减少污染物的排放，对已有的污染源实行总量和浓度控制，定期监测，及时报告", .require⟩
theorem cases_4af2a121340d_20 : Cases norm_4af2a121340d_20 .aligned .opposed := obligation _ _

/- 《石家庄市市花管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211
-/
/- 原文节选　第九条　园林部门应当组织专业技术培训，提供养护技术指导。 -/
def norm_c1e68a807069_9 : Norm := ⟨"园林部门", "组织专业技术培训，提供养护技术指导", .require⟩
theorem cases_c1e68a807069_9 : Cases norm_c1e68a807069_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　园林部门应当组织市花资源普查，建立动态数字档案，逐步实现智慧化管理。 -/
def norm_c1e68a807069_10 : Norm := ⟨"园林部门", "组织市花资源普查，建立动态数字档案，逐步实现智慧化管理", .require⟩
theorem cases_c1e68a807069_10 : Cases norm_c1e68a807069_10 .aligned .opposed := obligation _ _

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
-/
/- 原文节选　第十一条　县级以上人民政府教育行政部门应当按照职责权限会同本级人民政府自然资源和规划部门定期对教育设施规划实施情况进行评估，并根据国土空间规划、教育改革发展需要、教育设施规划实施评估情况等，及时对不适应发展需要的教育设施规划进行修改。 -/
def norm_cf6832bcf45d_11 : Norm := ⟨"县级以上人民政府教育行政部门", "按照职责权限会同本级人民政府自然资源和规划部门定期对教育设施规划实施情况进行评估，并根据国土空间规划、教育改革发展需要、教育设施规划实施评估情况等，及时对不适应发展需要的教育设施规划进行修改", .require⟩
theorem cases_cf6832bcf45d_11 : Cases norm_cf6832bcf45d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府自然资源和规划部门应当按照国土空间规划对教育用地进行规划管控。 -/
def norm_cf6832bcf45d_12 : Norm := ⟨"县级以上人民政府自然资源和规划部门", "按照国土空间规划对教育用地进行规划管控", .require⟩
theorem cases_cf6832bcf45d_12 : Cases norm_cf6832bcf45d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县（市）人民政府应当合理确定农村初级中学、小学（含教学点）和幼儿园布局。 -/
def norm_cf6832bcf45d_16 : Norm := ⟨"县（市）人民政府", "合理确定农村初级中学、小学（含教学点）和幼儿园布局", .require⟩
theorem cases_cf6832bcf45d_16 : Cases norm_cf6832bcf45d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府自然资源和规划部门应当依据申请对教育用地及地上建筑物依法登记、核发证书。 -/
def norm_cf6832bcf45d_18 : Norm := ⟨"县级以上人民政府自然资源和规划部门", "依据申请对教育用地及地上建筑物依法登记、核发证书", .require⟩
theorem cases_cf6832bcf45d_18 : Cases norm_cf6832bcf45d_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得侵占、破坏教育用地。 -/
def norm_cf6832bcf45d_19 : Norm := ⟨"任何单位和个人", "侵占、破坏教育用地", .forbid⟩
theorem cases_cf6832bcf45d_19 : Cases norm_cf6832bcf45d_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　县级以上人民政府应当根据教育设施专项规划和详细规划，有计划地建设中小学校、幼儿园。 -/
def norm_cf6832bcf45d_23 : Norm := ⟨"县级以上人民政府", "根据教育设施专项规划和详细规划，有计划地建设中小学校、幼儿园", .require⟩
theorem cases_cf6832bcf45d_23 : Cases norm_cf6832bcf45d_23 .aligned .opposed := obligation _ _

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
-/
/- 原文节选　第六条　市人民政府应当支持和引导各县（市、区）结合本地资源优势差异化发展数字经济，优化功能布局。 -/
def norm_fc1a52ed38b8_6 : Norm := ⟨"市人民政府", "支持和引导各县（市、区）结合本地资源优势差异化发展数字经济，优化功能布局", .require⟩
theorem cases_fc1a52ed38b8_6 : Cases norm_fc1a52ed38b8_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市通信管理等部门应当统筹推进通信网络基础设施建设，支持新一代高速光纤网络、无线宽带网络、卫星互联网等，形成高速泛在、天地一体、集成互联、安全可控的网络服务体系。 -/
def norm_fc1a52ed38b8_8 : Norm := ⟨"市通信管理等部门", "统筹推进通信网络基础设施建设，支持新一代高速光纤网络、无线宽带网络、卫星互联网等，形成高速泛在、天地一体、集成互联、安全可控的网络服务体系", .require⟩
theorem cases_fc1a52ed38b8_8 : Cases norm_fc1a52ed38b8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府有关部门应当结合本地实际，促进数字技术与传统基础设施融合，建立健全跨行业基础设施协同推进机制，推动交通、能源、环保、市政设施、水务等传统基础设施数字化升级改造，提升基础设施网络化、智能化、服务化、协同化水平。 -/
def norm_fc1a52ed38b8_11 : Norm := ⟨"市人民政府有关部门", "结合本地实际，促进数字技术与传统基础设施融合，建立健全跨行业基础设施协同推进机制，推动交通、能源、环保、市政设施、水务等传统基础设施数字化升级改造，提升基础设施网络化、智能化、服务化、协同化水平", .require⟩
theorem cases_fc1a52ed38b8_11 : Cases norm_fc1a52ed38b8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当根据数字技术和产业发展趋势，结合本市数字经济发展水平和各县（市、区）产业特色、区位优势及经济发展状况，统筹规划全市数字产业空间布局、功能定位和发展方向，促进产业聚集和协同创新，推动数字产业高质量发展。 -/
def norm_fc1a52ed38b8_13 : Norm := ⟨"市人民政府", "根据数字技术和产业发展趋势，结合本市数字经济发展水平和各县（市、区）产业特色、区位优势及经济发展状况，统筹规划全市数字产业空间布局、功能定位和发展方向，促进产业聚集和协同创新，推动数字产业高质量发展", .require⟩
theorem cases_fc1a52ed38b8_13 : Cases norm_fc1a52ed38b8_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府住房和城乡建设等部门应当促进智能建造与建筑工业化协同发展，推进建筑信息模型等数字技术在建筑勘察、设计、施工、运维、管理等建筑全过程的集成应用。 -/
def norm_fc1a52ed38b8_27 : Norm := ⟨"市人民政府住房和城乡建设等部门", "促进智能建造与建筑工业化协同发展，推进建筑信息模型等数字技术在建筑勘察、设计、施工、运维、管理等建筑全过程的集成应用", .require⟩
theorem cases_fc1a52ed38b8_27 : Cases norm_fc1a52ed38b8_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府及其数据资源管理等部门应当统筹推进数字政府城市治理平台建设，实现市域治理“一网统管”，应用数字技术推动城市治理手段、治理模式、治理理念创新，建设新型智慧城市，实现城市运行治理智能化、科学化、精细化。 -/
def norm_fc1a52ed38b8_36 : Norm := ⟨"市人民政府及其数据资源管理等部门", "统筹推进数字政府城市治理平台建设，实现市域治理“一网统管”，应用数字技术推动城市治理手段、治理模式、治理理念创新，建设新型智慧城市，实现城市运行治理智能化、科学化、精细化", .require⟩
theorem cases_fc1a52ed38b8_36 : Cases norm_fc1a52ed38b8_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府及其数据资源管理部门应当建立全市公共数据共享协调机制，建设维护市级大数据平台和人口、法人、时空地理等基础数据库，推动有关公共管理服务机构将存量历史资料进行数字化处理，开展公共数据的汇聚、清洗、共享、开放、应用和评估，并按照标准规范与省公共数据平台对接互通。 -/
def norm_fc1a52ed38b8_43 : Norm := ⟨"市人民政府及其数据资源管理部门", "建立全市公共数据共享协调机制，建设维护市级大数据平台和人口、法人、时空地理等基础数据库，推动有关公共管理服务机构将存量历史资料进行数字化处理，开展公共数据的汇聚、清洗、共享、开放、应用和评估，并按照标准规范与省公共数据平台对接互通", .require⟩
theorem cases_fc1a52ed38b8_43 : Cases norm_fc1a52ed38b8_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市人民政府数据资源管理部门应当探索建立数据融合开发机制，鼓励自然人、法人和非法人组织在安全可信的环境中，开展公共数据和非公共数据深化融合与开发利用。 -/
def norm_fc1a52ed38b8_44 : Norm := ⟨"市人民政府数据资源管理部门", "探索建立数据融合开发机制，鼓励自然人、法人和非法人组织在安全可信的环境中，开展公共数据和非公共数据深化融合与开发利用", .require⟩
theorem cases_fc1a52ed38b8_44 : Cases norm_fc1a52ed38b8_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府数据资源管理等部门应当培育安全可信、包容创新、公平开放、监管有效的数据要素市场。 -/
def norm_fc1a52ed38b8_45 : Norm := ⟨"市人民政府数据资源管理等部门", "培育安全可信、包容创新、公平开放、监管有效的数据要素市场", .require⟩
theorem cases_fc1a52ed38b8_45 : Cases norm_fc1a52ed38b8_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市人民政府及其有关部门应当加强数据交易监管，建立数据要素生产流通使用全过程的安全审查、算法审查、监测预警等制度，加强数据要素市场社会信用体系建设，建立公平有序、安全可控、全程可追溯的数据交易市场环境。 -/
def norm_fc1a52ed38b8_46 : Norm := ⟨"市人民政府及其有关部门", "加强数据交易监管，建立数据要素生产流通使用全过程的安全审查、算法审查、监测预警等制度，加强数据要素市场社会信用体系建设，建立公平有序、安全可控、全程可追溯的数据交易市场环境", .require⟩
theorem cases_fc1a52ed38b8_46 : Cases norm_fc1a52ed38b8_46 .aligned .opposed := obligation _ _

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
-/
/- 原文节选　第五条　石家庄市人民政府应当加强正定古城保护工作的领导。 -/
def norm_705e708effef_5 : Norm := ⟨"石家庄市人民政府", "加强正定古城保护工作的领导", .require⟩
theorem cases_705e708effef_5 : Cases norm_705e708effef_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　正定县人民政府应当依法编制《正定历史文化名城保护规划》，经市人民政府审查同意，报省人民政府审批。 -/
def norm_705e708effef_10 : Norm := ⟨"正定县人民政府", "依法编制《正定历史文化名城保护规划》，经市人民政府审查同意，报省人民政府审批", .require⟩
theorem cases_705e708effef_10 : Cases norm_705e708effef_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　正定县人民政府应当加强正定古城传统格局、整体风貌和空间尺度的保护。 -/
def norm_705e708effef_13 : Norm := ⟨"正定县人民政府", "加强正定古城传统格局、整体风貌和空间尺度的保护", .require⟩
theorem cases_705e708effef_13 : Cases norm_705e708effef_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　正定县人民政府应当按照保护对象分类建立正定古城保护名录制度。 -/
def norm_705e708effef_14 : Norm := ⟨"正定县人民政府", "按照保护对象分类建立正定古城保护名录制度", .require⟩
theorem cases_705e708effef_14 : Cases norm_705e708effef_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　文物行政主管部门应当加强正定古城文物本体及其周边人文与自然环境的保护，编制、完善文物保护规划，通过数字化保护等科技手段提高文物保护水平。 -/
def norm_705e708effef_15 : Norm := ⟨"文物行政主管部门", "加强正定古城文物本体及其周边人文与自然环境的保护，编制、完善文物保护规划，通过数字化保护等科技手段提高文物保护水平", .require⟩
theorem cases_705e708effef_15 : Cases norm_705e708effef_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　正定县人民政府应当按照《正定历史文化名城保护规划》对隆兴寺历史文化街区、开元寺历史文化街区进行保护，保持街区历史风貌和传统街巷特色，控制街区及周边的景观环境。 -/
def norm_705e708effef_16 : Norm := ⟨"正定县人民政府", "按照《正定历史文化名城保护规划》对隆兴寺历史文化街区、开元寺历史文化街区进行保护，保持街区历史风貌和传统街巷特色，控制街区及周边的景观环境", .require⟩
theorem cases_705e708effef_16 : Cases norm_705e708effef_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　正定县人民政府园林主管部门应当加强对古树名木的保护，制定古树名木保护办法。 -/
def norm_705e708effef_21 : Norm := ⟨"正定县人民政府园林主管部门", "加强对古树名木的保护，制定古树名木保护办法", .require⟩
theorem cases_705e708effef_21 : Cases norm_705e708effef_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　正定县人民政府文化旅游主管部门应当制定非物质文化遗产保护传承扶持政策，鼓励对非物质文化遗产等传统文化产品的发掘、整理、研究和利用。 -/
def norm_705e708effef_22 : Norm := ⟨"正定县人民政府文化旅游主管部门", "制定非物质文化遗产保护传承扶持政策，鼓励对非物质文化遗产等传统文化产品的发掘、整理、研究和利用", .require⟩
theorem cases_705e708effef_22 : Cases norm_705e708effef_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　正定县人民政府应当加强古城生态环境保护，建立健全绿色低碳生态文明体系。 -/
def norm_705e708effef_25 : Norm := ⟨"正定县人民政府", "加强古城生态环境保护，建立健全绿色低碳生态文明体系", .require⟩
theorem cases_705e708effef_25 : Cases norm_705e708effef_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　正定县人民政府应当结合智慧城市建设，运用智能化、大数据、互联网等现代信息技术，提升古城保护的智能化、信息化管理水平，构建数字古城。 -/
def norm_705e708effef_26 : Norm := ⟨"正定县人民政府", "结合智慧城市建设，运用智能化、大数据、互联网等现代信息技术，提升古城保护的智能化、信息化管理水平，构建数字古城", .require⟩
theorem cases_705e708effef_26 : Cases norm_705e708effef_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　正定县人民政府应当加强古城民居管理，制定古城民居建设管理办法，编制古城传统民居风貌导则。 -/
def norm_705e708effef_27 : Norm := ⟨"正定县人民政府", "加强古城民居管理，制定古城民居建设管理办法，编制古城传统民居风貌导则", .require⟩
theorem cases_705e708effef_27 : Cases norm_705e708effef_27 .aligned .opposed := obligation _ _

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
-/
/- 原文节选　第四条　县级以上人民政府应当加强对水资源开发、利用、节约、保护和管理工作的领导，落实水资源刚性约束制度，将水资源的开发、利用、节约、保护和管理纳入国民经济和社会发展计划。 -/
def norm_c434f227a4e4_4 : Norm := ⟨"县级以上人民政府", "加强对水资源开发、利用、节约、保护和管理工作的领导，落实水资源刚性约束制度，将水资源的开发、利用、节约、保护和管理纳入国民经济和社会发展计划", .require⟩
theorem cases_c434f227a4e4_4 : Cases norm_c434f227a4e4_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当厉行节约用水，采取措施强化农业节水增效、工业节水减排和城镇节水降损，推进节水型社会建设。 -/
def norm_c434f227a4e4_6 : Norm := ⟨"各级人民政府", "厉行节约用水，采取措施强化农业节水增效、工业节水减排和城镇节水降损，推进节水型社会建设", .require⟩
theorem cases_c434f227a4e4_6 : Cases norm_c434f227a4e4_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当加强水资源节约、保护的宣传教育和知识普及。 -/
def norm_c434f227a4e4_7 : Norm := ⟨"各级人民政府", "加强水资源节约、保护的宣传教育和知识普及", .require⟩
theorem cases_c434f227a4e4_7 : Cases norm_c434f227a4e4_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当鼓励节约和保护水资源，对节约、保护水资源成绩显著的单位和个人，按照国家和本省有关规定给予表彰、奖励。 -/
def norm_c434f227a4e4_8 : Norm := ⟨"县级以上人民政府", "鼓励节约和保护水资源，对节约、保护水资源成绩显著的单位和个人，按照国家和本省有关规定给予表彰、奖励", .require⟩
theorem cases_c434f227a4e4_8 : Cases norm_c434f227a4e4_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当组织制定水资源综合规划和专业规划。 -/
def norm_c434f227a4e4_9 : Norm := ⟨"县级以上人民政府", "组织制定水资源综合规划和专业规划", .require⟩
theorem cases_c434f227a4e4_9 : Cases norm_c434f227a4e4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当根据水资源状况，将非常规水纳入水资源统一配置。 -/
def norm_c434f227a4e4_15 : Norm := ⟨"县级以上人民政府", "根据水资源状况，将非常规水纳入水资源统一配置", .require⟩
theorem cases_c434f227a4e4_15 : Cases norm_c434f227a4e4_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当统一规划集雨工程，采用集雨新技术，适时组织开展人工影响天气增雨工作，科学开发利用雨水资源。 -/
def norm_c434f227a4e4_16 : Norm := ⟨"县级以上人民政府", "统一规划集雨工程，采用集雨新技术，适时组织开展人工影响天气增雨工作，科学开发利用雨水资源", .require⟩
theorem cases_c434f227a4e4_16 : Cases norm_c434f227a4e4_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府生态环境主管部门应当按照职责权限根据批准的水功能区对水质的要求和水体的自然净化能力，核定该水域的纳污能力，提出该水域限制排污总量的意见。 -/
def norm_c434f227a4e4_24 : Norm := ⟨"县级以上人民政府生态环境主管部门", "按照职责权限根据批准的水功能区对水质的要求和水体的自然净化能力，核定该水域的纳污能力，提出该水域限制排污总量的意见", .require⟩
theorem cases_c434f227a4e4_24 : Cases norm_c434f227a4e4_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当制定和完善水污染事故应急预案，明确责任主体、预警预报与响应程序、应急处置及保障措施等内容，报上级人民政府备案。 -/
def norm_c434f227a4e4_26 : Norm := ⟨"县级以上人民政府", "制定和完善水污染事故应急预案，明确责任主体、预警预报与响应程序、应急处置及保障措施等内容，报上级人民政府备案", .require⟩
theorem cases_c434f227a4e4_26 : Cases norm_c434f227a4e4_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当建立健全节约用水机制，推行节约用水措施，推广节约用水新技术、新工艺，培育和发展节水型工业、农业和服务业。 -/
def norm_c434f227a4e4_30 : Norm := ⟨"各级人民政府", "建立健全节约用水机制，推行节约用水措施，推广节约用水新技术、新工艺，培育和发展节水型工业、农业和服务业", .require⟩
theorem cases_c434f227a4e4_30 : Cases norm_c434f227a4e4_30 .aligned .opposed := obligation _ _

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
-/
/- 原文节选　第十七条　市水行政主管部门应当根据河道水量水质监测情况，制定河道生态调水补水总体调配方案并组织调水补水。 -/
def norm_9f9076951686_17 : Norm := ⟨"市水行政主管部门", "根据河道水量水质监测情况，制定河道生态调水补水总体调配方案并组织调水补水", .require⟩
theorem cases_9f9076951686_17 : Cases norm_9f9076951686_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当组织开展沿河水源涵养林、水土保持林、防风固沙林等防护林工程建设，涵养水源，防止水土流失，美化河道生态环境。 -/
def norm_9f9076951686_18 : Norm := ⟨"各级人民政府", "组织开展沿河水源涵养林、水土保持林、防风固沙林等防护林工程建设，涵养水源，防止水土流失，美化河道生态环境", .require⟩
theorem cases_9f9076951686_18 : Cases norm_9f9076951686_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级水行政主管部门应当根据公布的河道管理范围设置公告牌。 -/
def norm_9f9076951686_23 : Norm := ⟨"县级水行政主管部门", "根据公布的河道管理范围设置公告牌", .require⟩
theorem cases_9f9076951686_23 : Cases norm_9f9076951686_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级水行政主管部门应当根据河道采砂与整治规划，编制河道采砂与整治年度实施方案，并依照法定程序组织实施。 -/
def norm_9f9076951686_33 : Norm := ⟨"县级水行政主管部门", "根据河道采砂与整治规划，编制河道采砂与整治年度实施方案，并依照法定程序组织实施", .require⟩
theorem cases_9f9076951686_33 : Cases norm_9f9076951686_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市河长制工作机构应当会同公安机关、司法机关建立河长制责任追究、河道警长、生态环境保护协作等工作机制。 -/
def norm_9f9076951686_42 : Norm := ⟨"市河长制工作机构", "会同公安机关、司法机关建立河长制责任追究、河道警长、生态环境保护协作等工作机制", .require⟩
theorem cases_9f9076951686_42 : Cases norm_9f9076951686_42 .aligned .opposed := obligation _ _

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
-/
/- 原文节选　第五条　市人民政府应当加强对滹沱河保护的组织领导，建立健全滹沱河保护工作体制机制，研究解决滹沱河管理范围内的规划、建设、修复、保护、管理、利用等重大事项。 -/
def norm_63307f983d56_5 : Norm := ⟨"市人民政府", "加强对滹沱河保护的组织领导，建立健全滹沱河保护工作体制机制，研究解决滹沱河管理范围内的规划、建设、修复、保护、管理、利用等重大事项", .require⟩
theorem cases_63307f983d56_5 : Cases norm_63307f983d56_5 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府生态环境主管部门应当对滹沱河跨行政区域河流断面水质进行监测，并将监测结果统一发布。 -/
def norm_63307f983d56_13 : Norm := ⟨"市人民政府生态环境主管部门", "对滹沱河跨行政区域河流断面水质进行监测，并将监测结果统一发布", .require⟩
theorem cases_63307f983d56_13 : Cases norm_63307f983d56_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何组织和个人不得擅自在滹沱河设置入河排污口。 -/
def norm_63307f983d56_14 : Norm := ⟨"任何组织和个人", "擅自在滹沱河设置入河排污口", .forbid⟩
theorem cases_63307f983d56_14 : Cases norm_63307f983d56_14 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　市人民政府应当建立滹沱河生态补水长效机制，保障滹沱河基本生态流量（水量），维持滹沱河生态功能。 -/
def norm_63307f983d56_21 : Norm := ⟨"市人民政府", "建立滹沱河生态补水长效机制，保障滹沱河基本生态流量（水量），维持滹沱河生态功能", .require⟩
theorem cases_63307f983d56_21 : Cases norm_63307f983d56_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当围绕实施拥河发展战略，科学编制滹沱河经济带发展规划，打造生态、产业、文化协同发展的高水平滹沱河经济带。 -/
def norm_63307f983d56_30 : Norm := ⟨"市人民政府", "围绕实施拥河发展战略，科学编制滹沱河经济带发展规划，打造生态、产业、文化协同发展的高水平滹沱河经济带", .require⟩
theorem cases_63307f983d56_30 : Cases norm_63307f983d56_30 .aligned .opposed := obligation _ _

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
-/
/- 原文节选　第十五条　教育主管部门应当按照有关规定将健康教育纳入教育体系。 -/
def norm_b79d3df4ead1_15 : Norm := ⟨"教育主管部门", "按照有关规定将健康教育纳入教育体系", .require⟩
theorem cases_b79d3df4ead1_15 : Cases norm_b79d3df4ead1_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　体育主管部门应当会同有关部门组织实施全民健身计划,开展全民健身活动,全面提高公民身体素质。 -/
def norm_b79d3df4ead1_16 : Norm := ⟨"体育主管部门", "会同有关部门组织实施全民健身计划,开展全民健身活动,全面提高公民身体素质", .require⟩
theorem cases_b79d3df4ead1_16 : Cases norm_b79d3df4ead1_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　用人单位应当依法采取职业病防治的教育和管理措施,预防和控制职业伤害、职业病以及相关疾病的发生。 -/
def norm_b79d3df4ead1_18 : Norm := ⟨"用人单位", "依法采取职业病防治的教育和管理措施,预防和控制职业伤害、职业病以及相关疾病的发生", .require⟩
theorem cases_b79d3df4ead1_18 : Cases norm_b79d3df4ead1_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　爱卫会有关成员单位应当按照职责分工,加强对城乡结合部、城中村、建筑工地、校园周边、集(农)贸市场、废品收购贮存点、背街小巷、闲置空地、食品生产经营单位、公路铁路沿线、旅游景区等区域的环境卫生治理,保持环境卫生整洁有序。 -/
def norm_b79d3df4ead1_26 : Norm := ⟨"爱卫会有关成员单位", "按照职责分工,加强对城乡结合部、城中村、建筑工地、校园周边、集(农)贸市场、废品收购贮存点、背街小巷、闲置空地、食品生产经营单位、公路铁路沿线、旅游景区等区域的环境卫生治理,保持环境卫生整洁有序", .require⟩
theorem cases_b79d3df4ead1_26 : Cases norm_b79d3df4ead1_26 .aligned .opposed := obligation _ _

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
-/
/- 原文节选　第六条　县级以上人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划，所需经费列入本级财政预算，建立健全综合领导协调机制，统筹推进城乡生活垃圾分类管理工作。 -/
def norm_675c1008128c_6 : Norm := ⟨"县级以上人民政府", "将生活垃圾分类管理工作纳入国民经济和社会发展规划，所需经费列入本级财政预算，建立健全综合领导协调机制，统筹推进城乡生活垃圾分类管理工作", .require⟩
theorem cases_675c1008128c_6 : Cases norm_675c1008128c_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当支持开展生活垃圾分类投放、分类收集、分类运输和分类处理的新技术、新工艺、新材料、新装备的研究、开发和应用推广，运用信息网络等科技手段提高生活垃圾全程分类覆盖率和智能化水平。 -/
def norm_675c1008128c_10 : Norm := ⟨"县级以上人民政府", "支持开展生活垃圾分类投放、分类收集、分类运输和分类处理的新技术、新工艺、新材料、新装备的研究、开发和应用推广，运用信息网络等科技手段提高生活垃圾全程分类覆盖率和智能化水平", .require⟩
theorem cases_675c1008128c_10 : Cases norm_675c1008128c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当按照生活垃圾处理设施专项规划，统筹组织建设生活垃圾收集站、转运站，设置大件垃圾、装修垃圾等中转、分拣、拆解场所，提高生活垃圾收集、运输、处置效率。 -/
def norm_675c1008128c_14 : Norm := ⟨"县级以上人民政府", "按照生活垃圾处理设施专项规划，统筹组织建设生活垃圾收集站、转运站，设置大件垃圾、装修垃圾等中转、分拣、拆解场所，提高生活垃圾收集、运输、处置效率", .require⟩
theorem cases_675c1008128c_14 : Cases norm_675c1008128c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府及其有关部门应当按照保护环境、节约资源的要求倡导简约适度、绿色低碳的生活方式，建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制。 -/
def norm_675c1008128c_17 : Norm := ⟨"县级以上人民政府及其有关部门", "按照保护环境、节约资源的要求倡导简约适度、绿色低碳的生活方式，建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制", .require⟩
theorem cases_675c1008128c_17 : Cases norm_675c1008128c_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当制定低价值可回收物回收利用的优惠政策和激励措施，鼓励企业参与低价值可回收物的回收利用。 -/
def norm_675c1008128c_20 : Norm := ⟨"县级以上人民政府", "制定低价值可回收物回收利用的优惠政策和激励措施，鼓励企业参与低价值可回收物的回收利用", .require⟩
theorem cases_675c1008128c_20 : Cases norm_675c1008128c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当根据经济社会发展水平和生活垃圾处理需要等情况，制定并公布分地域、场所、单位的生活垃圾具体分类目录和配套的投放规范，并提供多种形式的查询服务，指导单位和个人准确分类投放生活垃圾。 -/
def norm_675c1008128c_25 : Norm := ⟨"县级以上人民政府", "根据经济社会发展水平和生活垃圾处理需要等情况，制定并公布分地域、场所、单位的生活垃圾具体分类目录和配套的投放规范，并提供多种形式的查询服务，指导单位和个人准确分类投放生活垃圾", .require⟩
theorem cases_675c1008128c_25 : Cases norm_675c1008128c_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府教育主管部门应当将生活垃圾源头减量、分类、回收利用和无害化处理等知识，列入各级各类学校的教育内容，组织开展生活垃圾分类教育和实践等活动。 -/
def norm_675c1008128c_38 : Norm := ⟨"县级以上人民政府教育主管部门", "将生活垃圾源头减量、分类、回收利用和无害化处理等知识，列入各级各类学校的教育内容，组织开展生活垃圾分类教育和实践等活动", .require⟩
theorem cases_675c1008128c_38 : Cases norm_675c1008128c_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　生活垃圾分类主管部门应当会同有关部门建立生活垃圾分类激励机制，鼓励单位和个人正确分类投放生活垃圾。 -/
def norm_675c1008128c_43 : Norm := ⟨"生活垃圾分类主管部门", "会同有关部门建立生活垃圾分类激励机制，鼓励单位和个人正确分类投放生活垃圾", .require⟩
theorem cases_675c1008128c_43 : Cases norm_675c1008128c_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当建立和完善辖区生活垃圾分类管理的综合考核制度，将生活垃圾分类管理作为综合考核的重要内容。 -/
def norm_675c1008128c_44 : Norm := ⟨"县级以上人民政府", "建立和完善辖区生活垃圾分类管理的综合考核制度，将生活垃圾分类管理作为综合考核的重要内容", .require⟩
theorem cases_675c1008128c_44 : Cases norm_675c1008128c_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府生活垃圾分类主管部门应当组织编制生活垃圾分类处理应急预案，建立生活垃圾收集、运输和处理应急机制。 -/
def norm_675c1008128c_47 : Norm := ⟨"县级以上人民政府生活垃圾分类主管部门", "组织编制生活垃圾分类处理应急预案，建立生活垃圾收集、运输和处理应急机制", .require⟩
theorem cases_675c1008128c_47 : Cases norm_675c1008128c_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市生活垃圾分类主管部门应当组织建设全市生活垃圾分类管理信息平台，采集生活垃圾分类收集、分类运输、分类处置等信息，定期向社会公布，接受社会监督。 -/
def norm_675c1008128c_49 : Norm := ⟨"市生活垃圾分类主管部门", "组织建设全市生活垃圾分类管理信息平台，采集生活垃圾分类收集、分类运输、分类处置等信息，定期向社会公布，接受社会监督", .require⟩
theorem cases_675c1008128c_49 : Cases norm_675c1008128c_49 .aligned .opposed := obligation _ _

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
-/
/- 原文节选　第二十二条　负有知识产权管理职责的部门应当建立健全知识产权侵权纠纷处理快速反应机制，建立重点关注市场名录，针对电商平台、展会、专业市场、进出口等关键领域和环节构建快速处理渠道。 -/
def norm_5e48f562cb68_22 : Norm := ⟨"负有知识产权管理职责的部门", "建立健全知识产权侵权纠纷处理快速反应机制，建立重点关注市场名录，针对电商平台、展会、专业市场、进出口等关键领域和环节构建快速处理渠道", .require⟩
theorem cases_5e48f562cb68_22 : Cases norm_5e48f562cb68_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　负有知识产权管理职责的部门应当加强跨部门、跨区域、跨层级行政执法协作，健全线上线下快速协查机制，加强案情通报、案件会商、线索移送、联合执法。 -/
def norm_5e48f562cb68_23 : Norm := ⟨"负有知识产权管理职责的部门", "加强跨部门、跨区域、跨层级行政执法协作，健全线上线下快速协查机制，加强案情通报、案件会商、线索移送、联合执法", .require⟩
theorem cases_5e48f562cb68_23 : Cases norm_5e48f562cb68_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府市场监督管理部门应当规范开展专利侵权纠纷行政裁决，健全专利侵权纠纷裁诉衔接机制，推动专利侵权纠纷行政裁决与司法裁判认定标准协调统一。 -/
def norm_5e48f562cb68_26 : Norm := ⟨"市人民政府市场监督管理部门", "规范开展专利侵权纠纷行政裁决，健全专利侵权纠纷裁诉衔接机制，推动专利侵权纠纷行政裁决与司法裁判认定标准协调统一", .require⟩
theorem cases_5e48f562cb68_26 : Cases norm_5e48f562cb68_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　负有知识产权管理职责的部门应当引导当事人通过协商、调解解决知识产权纠纷。 -/
def norm_5e48f562cb68_28 : Norm := ⟨"负有知识产权管理职责的部门", "引导当事人通过协商、调解解决知识产权纠纷", .require⟩
theorem cases_5e48f562cb68_28 : Cases norm_5e48f562cb68_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市场监督管理等有关部门应当探索加强数据生产、流通、运用、共享等环节的知识产权保护措施。 -/
def norm_5e48f562cb68_32 : Norm := ⟨"市场监督管理等有关部门", "探索加强数据生产、流通、运用、共享等环节的知识产权保护措施", .require⟩
theorem cases_5e48f562cb68_32 : Cases norm_5e48f562cb68_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市场监督管理部门应当加强公共服务平台建设。 -/
def norm_5e48f562cb68_33 : Norm := ⟨"市场监督管理部门", "加强公共服务平台建设", .require⟩
theorem cases_5e48f562cb68_33 : Cases norm_5e48f562cb68_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府市场监督管理部门应当会同有关部门加强知识产权标准建设，鼓励和支持企业、高等学校、科研机构等将具有自主知识产权的创新成果转化为标准，实现知识产权与技术标准的有效融合。 -/
def norm_5e48f562cb68_35 : Norm := ⟨"市人民政府市场监督管理部门", "会同有关部门加强知识产权标准建设，鼓励和支持企业、高等学校、科研机构等将具有自主知识产权的创新成果转化为标准，实现知识产权与技术标准的有效融合", .require⟩
theorem cases_5e48f562cb68_35 : Cases norm_5e48f562cb68_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市场监督管理部门应当会同发展改革、教育、科学技术、工业和信息化等相关部门建立健全专利导航制度，针对重点行业、重点领域开展专利导航服务，为宏观决策、产业规划、企业经营、技术研发和人才管理等提供指引。 -/
def norm_5e48f562cb68_36 : Norm := ⟨"市场监督管理部门", "会同发展改革、教育、科学技术、工业和信息化等相关部门建立健全专利导航制度，针对重点行业、重点领域开展专利导航服务，为宏观决策、产业规划、企业经营、技术研发和人才管理等提供指引", .require⟩
theorem cases_5e48f562cb68_36 : Cases norm_5e48f562cb68_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府市场监督管理部门应当会同其他负有知识产权管理职责的部门健全技术调查官专家库，并与司法领域专家库相衔接。 -/
def norm_5e48f562cb68_37 : Norm := ⟨"市人民政府市场监督管理部门", "会同其他负有知识产权管理职责的部门健全技术调查官专家库，并与司法领域专家库相衔接", .require⟩
theorem cases_5e48f562cb68_37 : Cases norm_5e48f562cb68_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　行业组织应当按照章程规范成员行为，引导成员增强维权保护意识，为成员提供信息咨询、业务培训、维权支持、专业援助、纠纷调解等服务。 -/
def norm_5e48f562cb68_40 : Norm := ⟨"行业组织", "按照章程规范成员行为，引导成员增强维权保护意识，为成员提供信息咨询、业务培训、维权支持、专业援助、纠纷调解等服务", .require⟩
theorem cases_5e48f562cb68_40 : Cases norm_5e48f562cb68_40 .aligned .opposed := obligation _ _

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
-/
/- 原文节选　第十一条　建设单位应当加强对绿色建筑建设全过程管理。 -/
def norm_28825b784aff_11 : Norm := ⟨"建设单位", "加强对绿色建筑建设全过程管理", .require⟩
theorem cases_28825b784aff_11 : Cases norm_28825b784aff_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　施工单位应当按照施工图设计文件绿色建筑专篇和施工技术规范，制定绿色建筑专项施工方案并组织实施。 -/
def norm_28825b784aff_14 : Norm := ⟨"施工单位", "按照施工图设计文件绿色建筑专篇和施工技术规范，制定绿色建筑专项施工方案并组织实施", .require⟩
theorem cases_28825b784aff_14 : Cases norm_28825b784aff_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　监理单位应当按照施工图设计文件绿色建筑专篇和施工技术规范，制定绿色建筑施工监理实施细则并实施监理。 -/
def norm_28825b784aff_15 : Norm := ⟨"监理单位", "按照施工图设计文件绿色建筑专篇和施工技术规范，制定绿色建筑施工监理实施细则并实施监理", .require⟩
theorem cases_28825b784aff_15 : Cases norm_28825b784aff_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　工程质量检测机构应当按照建设工程质量管理要求和标准，对绿色建筑工程质量进行检测，并出具检测报告。 -/
def norm_28825b784aff_16 : Norm := ⟨"工程质量检测机构", "按照建设工程质量管理要求和标准，对绿色建筑工程质量进行检测，并出具检测报告", .require⟩
theorem cases_28825b784aff_16 : Cases norm_28825b784aff_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级人民政府住房城乡建设主管部门应当将绿色建筑要求纳入建设工程质量监督管理体系，对建筑实体质量和建设工程参与单位的行为实施监督。 -/
def norm_28825b784aff_19 : Norm := ⟨"县级人民政府住房城乡建设主管部门", "将绿色建筑要求纳入建设工程质量监督管理体系，对建筑实体质量和建设工程参与单位的行为实施监督", .require⟩
theorem cases_28825b784aff_19 : Cases norm_28825b784aff_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府住房城乡建设等相关部门应当推动绿色建材应用，逐步提高建筑工程绿色建材应用比例。 -/
def norm_28825b784aff_28 : Norm := ⟨"县级以上人民政府住房城乡建设等相关部门", "推动绿色建材应用，逐步提高建筑工程绿色建材应用比例", .require⟩
theorem cases_28825b784aff_28 : Cases norm_28825b784aff_28 .aligned .opposed := obligation _ _

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
-/
/- 原文节选　第七条　石家庄市人民政府文化旅游主管部门应当会同平山县人民政府、西柏坡纪念馆依法制定西柏坡红色旅游区规划。 -/
def norm_529e4f948d9e_7 : Norm := ⟨"石家庄市人民政府文化旅游主管部门", "会同平山县人民政府、西柏坡纪念馆依法制定西柏坡红色旅游区规划", .require⟩
theorem cases_529e4f948d9e_7 : Cases norm_529e4f948d9e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　石家庄市生态环境主管部门应当加强西柏坡红色旅游区生态环境质量监测，加强生态环境保护。 -/
def norm_529e4f948d9e_11 : Norm := ⟨"石家庄市生态环境主管部门", "加强西柏坡红色旅游区生态环境质量监测，加强生态环境保护", .require⟩
theorem cases_529e4f948d9e_11 : Cases norm_529e4f948d9e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　平山县人民政府应当按照消防技术标准和规范，完善公共消防设施，科学规划建立消防站点。 -/
def norm_529e4f948d9e_12 : Norm := ⟨"平山县人民政府", "按照消防技术标准和规范，完善公共消防设施，科学规划建立消防站点", .require⟩
theorem cases_529e4f948d9e_12 : Cases norm_529e4f948d9e_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　平山县人民政府应当根据西柏坡红色旅游区内的常住人口状况和承载能力，合理确定红色旅游区居住人口规模，并向社会公布。 -/
def norm_529e4f948d9e_13 : Norm := ⟨"平山县人民政府", "根据西柏坡红色旅游区内的常住人口状况和承载能力，合理确定红色旅游区居住人口规模，并向社会公布", .require⟩
theorem cases_529e4f948d9e_13 : Cases norm_529e4f948d9e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　平山县人民政府应当根据西柏坡红色旅游区核心区的游客承载能力，与西柏坡纪念馆共同核定西柏坡红色旅游区核心区的游客最大承载量，科学制定游客分流疏导方案。 -/
def norm_529e4f948d9e_16 : Norm := ⟨"平山县人民政府", "根据西柏坡红色旅游区核心区的游客承载能力，与西柏坡纪念馆共同核定西柏坡红色旅游区核心区的游客最大承载量，科学制定游客分流疏导方案", .require⟩
theorem cases_529e4f948d9e_16 : Cases norm_529e4f948d9e_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　平山县人民政府应当完善西柏坡红色旅游区区域内标志、标线等交通设施，确保进入区域内的车辆有序行驶和停放。 -/
def norm_529e4f948d9e_17 : Norm := ⟨"平山县人民政府", "完善西柏坡红色旅游区区域内标志、标线等交通设施，确保进入区域内的车辆有序行驶和停放", .require⟩
theorem cases_529e4f948d9e_17 : Cases norm_529e4f948d9e_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　平山县市场监督管理部门应当加强对西柏坡红色旅游区内食品生产经营活动的监管，保障游客的饮食安全。 -/
def norm_529e4f948d9e_21 : Norm := ⟨"平山县市场监督管理部门", "加强对西柏坡红色旅游区内食品生产经营活动的监管，保障游客的饮食安全", .require⟩
theorem cases_529e4f948d9e_21 : Cases norm_529e4f948d9e_21 .aligned .opposed := obligation _ _

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
-/
/- 原文节选　第五条　市人民政府应当加强对轨道交通工作的统一领导，建立综合协调机制，统筹解决轨道交通规划、建设、运营、安全等重大事项。 -/
def norm_a4c2352d23d0_5 : Norm := ⟨"市人民政府", "加强对轨道交通工作的统一领导，建立综合协调机制，统筹解决轨道交通规划、建设、运营、安全等重大事项", .require⟩
theorem cases_a4c2352d23d0_5 : Cases norm_a4c2352d23d0_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　轨道交通参建单位应当采取安全防范、降噪、减振、抑尘等措施，减少对周边环境的影响。 -/
def norm_a4c2352d23d0_20 : Norm := ⟨"轨道交通参建单位", "采取安全防范、降噪、减振、抑尘等措施，减少对周边环境的影响", .require⟩
theorem cases_a4c2352d23d0_20 : Cases norm_a4c2352d23d0_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　轨道交通经营单位应当对轨道交通设施设备进行定期检查、检测评估，及时养护维修和更新改造，并保存记录。 -/
def norm_a4c2352d23d0_32 : Norm := ⟨"轨道交通经营单位", "对轨道交通设施设备进行定期检查、检测评估，及时养护维修和更新改造，并保存记录", .require⟩
theorem cases_a4c2352d23d0_32 : Cases norm_a4c2352d23d0_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市轨道交通管理机构应当通过与轨道交通经营单位签订运营服务协议等方式，明确轨道交通运营有关服务标准、规范、要求以及运营服务质量评价等事项。 -/
def norm_a4c2352d23d0_34 : Norm := ⟨"市轨道交通管理机构", "通过与轨道交通经营单位签订运营服务协议等方式，明确轨道交通运营有关服务标准、规范、要求以及运营服务质量评价等事项", .require⟩
theorem cases_a4c2352d23d0_34 : Cases norm_a4c2352d23d0_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　轨道交通经营单位应当按照有关规定向社会公布运营服务质量承诺及履行情况。 -/
def norm_a4c2352d23d0_37 : Norm := ⟨"轨道交通经营单位", "按照有关规定向社会公布运营服务质量承诺及履行情况", .require⟩
theorem cases_a4c2352d23d0_37 : Cases norm_a4c2352d23d0_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市轨道交通管理机构应当指导和监督轨道交通经营单位的安全生产工作。 -/
def norm_a4c2352d23d0_44 : Norm := ⟨"市轨道交通管理机构", "指导和监督轨道交通经营单位的安全生产工作", .require⟩
theorem cases_a4c2352d23d0_44 : Cases norm_a4c2352d23d0_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当加强轨道交通应急能力建设，建立应急处置联动机制，组织有关单位联合开展应急处置演练，提高突发事件应急处置能力。 -/
def norm_a4c2352d23d0_45 : Norm := ⟨"市人民政府", "加强轨道交通应急能力建设，建立应急处置联动机制，组织有关单位联合开展应急处置演练，提高突发事件应急处置能力", .require⟩
theorem cases_a4c2352d23d0_45 : Cases norm_a4c2352d23d0_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　轨道交通经营单位应当建立信息发布制度，及时向社会发布运营突发事件信息、应急处置信息及接驳换乘信息，回应社会关切，正确引导公众舆论。 -/
def norm_a4c2352d23d0_49 : Norm := ⟨"轨道交通经营单位", "建立信息发布制度，及时向社会发布运营突发事件信息、应急处置信息及接驳换乘信息，回应社会关切，正确引导公众舆论", .require⟩
theorem cases_a4c2352d23d0_49 : Cases norm_a4c2352d23d0_49 .aligned .opposed := obligation _ _

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
-/
/- 原文节选　第八条　市人民政府各有关部门应当支持和协助管委会对高新区实施统一管理。 -/
def norm_cddf7c614ada_8 : Norm := ⟨"市人民政府各有关部门", "支持和协助管委会对高新区实施统一管理", .require⟩
theorem cases_cddf7c614ada_8 : Cases norm_cddf7c614ada_8 .aligned .opposed := obligation _ _

end LocalLaw.Duty
