import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
-/
/- 原文节选　第十条　银行业金融机构和地方金融组织应当深化金融服务实体经济发展。 -/
def norm_9fe79acee7f5_10 : Norm := ⟨"银行业金融机构和地方金融组织", "深化金融服务实体经济发展", .require⟩
theorem cases_9fe79acee7f5_10 : Cases norm_9fe79acee7f5_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　有关单位应当构建联动协调机制，对非公有制经济组织、非公有制经济人士、行业协会商会通过电话、网络、信函、来访等渠道提出的投诉举报、诉求申请，予以按时受理、限期办理、及时答复。 -/
def norm_9fe79acee7f5_26 : Norm := ⟨"有关单位", "构建联动协调机制，对非公有制经济组织、非公有制经济人士、行业协会商会通过电话、网络、信函、来访等渠道提出的投诉举报、诉求申请，予以按时受理、限期办理、及时答复", .require⟩
theorem cases_9fe79acee7f5_26 : Cases norm_9fe79acee7f5_26 .aligned .opposed := obligation _ _

/- 《温州市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc
-/
/- 原文节选　第十条　市人民政府及有关部门应当加强与荣誉市民的沟通联系，向荣誉市民通报本市经济社会发展情况，听取荣誉市民的意见和建议。 -/
def norm_3539a86ca16b_10 : Norm := ⟨"市人民政府及有关部门", "加强与荣誉市民的沟通联系，向荣誉市民通报本市经济社会发展情况，听取荣誉市民的意见和建议", .require⟩
theorem cases_3539a86ca16b_10 : Cases norm_3539a86ca16b_10 .aligned .opposed := obligation _ _

/- 《温州市企业商业秘密保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc
-/
/- 原文节选　第五条　企业应当强化商业秘密自我保护意识和能力建设，根据自身行业特点、技术要求、竞争优势，按照商业秘密保护管理和服务规范，采取有效措施加强涉密信息、涉密区域、涉密人员、涉密载体等的商业秘密保护内部控制和规范管理。 -/
def norm_6d815f93018e_5 : Norm := ⟨"企业", "强化商业秘密自我保护意识和能力建设，根据自身行业特点、技术要求、竞争优势，按照商业秘密保护管理和服务规范，采取有效措施加强涉密信息、涉密区域、涉密人员、涉密载体等的商业秘密保护内部控制和规范管理", .require⟩
theorem cases_6d815f93018e_5 : Cases norm_6d815f93018e_5 .aligned .opposed := obligation _ _

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
-/
/- 原文节选　第七条　市人民政府妇女儿童工作委员会应当会同市有关部门、单位，依托本省一体化智能化公共数据平台，整合儿童友好城市建设相关数字化应用和资源，并加强数据共享、业务协同，集成面向儿童、多跨场景的智慧化、便捷化、数字化服务。 -/
def norm_004aaa24975e_7 : Norm := ⟨"市人民政府妇女儿童工作委员会", "会同市有关部门、单位，依托本省一体化智能化公共数据平台，整合儿童友好城市建设相关数字化应用和资源，并加强数据共享、业务协同，集成面向儿童、多跨场景的智慧化、便捷化、数字化服务", .require⟩
theorem cases_004aaa24975e_7 : Cases norm_004aaa24975e_7 .aligned .opposed := obligation _ _

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
-/
/- 原文节选　第二十一条　体育行政部门应当会同文化、民族宗教事务等部门组织发掘、整理、保护、推广和创新龙舟、南拳等具有本地特色的民族、民间、民俗传统体育健身项目。 -/
def norm_3a8e44e9d056_21 : Norm := ⟨"体育行政部门", "会同文化、民族宗教事务等部门组织发掘、整理、保护、推广和创新龙舟、南拳等具有本地特色的民族、民间、民俗传统体育健身项目", .require⟩
theorem cases_3a8e44e9d056_21 : Cases norm_3a8e44e9d056_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　公民应当积极参加健身活动，采取组团组队、互助结对，或者以家庭为单位等方式，开展经常性、趣味性健身活动。 -/
def norm_3a8e44e9d056_23 : Norm := ⟨"公民", "积极参加健身活动，采取组团组队、互助结对，或者以家庭为单位等方式，开展经常性、趣味性健身活动", .require⟩
theorem cases_3a8e44e9d056_23 : Cases norm_3a8e44e9d056_23 .aligned .opposed := obligation _ _

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
-/
/- 原文节选　第三十三条　市新闻出版主管部门应当会同有关部门建立全民阅读调查评估制度,每年开展全民阅读状况和社会效果调查评估,形成调查评估报告以及阅读指数,并向社会公布。 -/
def norm_880459fb8959_33 : Norm := ⟨"市新闻出版主管部门", "会同有关部门建立全民阅读调查评估制度,每年开展全民阅读状况和社会效果调查评估,形成调查评估报告以及阅读指数,并向社会公布", .require⟩
theorem cases_880459fb8959_33 : Cases norm_880459fb8959_33 .aligned .opposed := obligation _ _

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
-/
/- 原文节选　第七条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织、协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用。 -/
def norm_e2036c93dbaf_7 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织、协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_e2036c93dbaf_7 : Cases norm_e2036c93dbaf_7 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市人民代表大会常务委员会应当根据需要及时组织开展地方性法规清理工作。 -/
def norm_e2036c93dbaf_51 : Norm := ⟨"市人民代表大会常务委员会", "根据需要及时组织开展地方性法规清理工作", .require⟩
theorem cases_e2036c93dbaf_51 : Cases norm_e2036c93dbaf_51 .aligned .opposed := obligation _ _

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
-/
/- 原文节选　第六条　城市绿化行政主管部门应当加强城市绿化资源调查、监测和监控，建立城市绿化管理信息系统，定期公布城市绿化建设、保护和管理的相关信息。 -/
def norm_ef31bf28e3d3_6 : Norm := ⟨"城市绿化行政主管部门", "加强城市绿化资源调查、监测和监控，建立城市绿化管理信息系统，定期公布城市绿化建设、保护和管理的相关信息", .require⟩
theorem cases_ef31bf28e3d3_6 : Cases norm_ef31bf28e3d3_6 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_ef31bf28e3d3_19 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_ef31bf28e3d3_19 : Cases norm_ef31bf28e3d3_19 .opposed .aligned := prohibition _ _

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
-/
/- 原文节选　第七条　员工制家政服务机构应当依法与招用的家政服务人员订立劳动合同，并缴纳社会保险费。 -/
def norm_a77f55251856_7 : Norm := ⟨"员工制家政服务机构", "依法与招用的家政服务人员订立劳动合同，并缴纳社会保险费", .require⟩
theorem cases_a77f55251856_7 : Cases norm_a77f55251856_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　家政服务机构应当与家政服务消费者依法订立家政服务合同或者家政服务中介合同。 -/
def norm_a77f55251856_8 : Norm := ⟨"家政服务机构", "与家政服务消费者依法订立家政服务合同或者家政服务中介合同", .require⟩
theorem cases_a77f55251856_8 : Cases norm_a77f55251856_8 .aligned .opposed := obligation _ _

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
-/
/- 原文节选　第十五条　建设单位应当自建设项目竣工验收合格之日起三个月内，将政府配套建设的居家养老服务用房无偿移交所在地乡镇人民政府、街道办事处。 -/
def norm_bbae76bc49ab_15 : Norm := ⟨"建设单位", "自建设项目竣工验收合格之日起三个月内，将政府配套建设的居家养老服务用房无偿移交所在地乡镇人民政府、街道办事处", .require⟩
theorem cases_bbae76bc49ab_15 : Cases norm_bbae76bc49ab_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　医疗机构应当开通就诊转诊的绿色通道，为高龄、特殊困难等老年人提供高效便捷医疗服务。 -/
def norm_bbae76bc49ab_22 : Norm := ⟨"医疗机构", "开通就诊转诊的绿色通道，为高龄、特殊困难等老年人提供高效便捷医疗服务", .require⟩
theorem cases_bbae76bc49ab_22 : Cases norm_bbae76bc49ab_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市民政部门应当依托统建平台建立完善智慧养老服务信息接入系统，建立健全养老服务信息资源共享机制，推进养老服务数据互联互通，开展养老政务经办、咨询查询、供需对接等一站式办理，推进养老服务管理的智慧化应用，为老年人提供高效、便捷的养老服务。 -/
def norm_bbae76bc49ab_29 : Norm := ⟨"市民政部门", "依托统建平台建立完善智慧养老服务信息接入系统，建立健全养老服务信息资源共享机制，推进养老服务数据互联互通，开展养老政务经办、咨询查询、供需对接等一站式办理，推进养老服务管理的智慧化应用，为老年人提供高效、便捷的养老服务", .require⟩
theorem cases_bbae76bc49ab_29 : Cases norm_bbae76bc49ab_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　用人单位应当按照有关规定保障赡养人、扶养人休假照护老年人的权利。 -/
def norm_bbae76bc49ab_36 : Norm := ⟨"用人单位", "按照有关规定保障赡养人、扶养人休假照护老年人的权利", .require⟩
theorem cases_bbae76bc49ab_36 : Cases norm_bbae76bc49ab_36 .aligned .opposed := obligation _ _

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
-/
/- 原文节选　第六条　市容环境卫生主管部门应当依法、规范、公正、文明执法。 -/
def norm_82ed56df4de1_6 : Norm := ⟨"市容环境卫生主管部门", "依法、规范、公正、文明执法", .require⟩
theorem cases_82ed56df4de1_6 : Cases norm_82ed56df4de1_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得在街道两侧、广场、地下通道以及其他公共场地堆放物料，搭建建（构）筑物或者其他设施。 -/
def norm_82ed56df4de1_20 : Norm := ⟨"任何单位和个人", "在街道两侧、广场、地下通道以及其他公共场地堆放物料，搭建建（构）筑物或者其他设施", .forbid⟩
theorem cases_82ed56df4de1_20 : Cases norm_82ed56df4de1_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　任何单位和个人不得占用人行道、桥梁、人行天桥、地下通道、广场以及其他公共场所从事设摊经营、兜售、揽工、派发广告等活动。 -/
def norm_82ed56df4de1_21 : Norm := ⟨"任何单位和个人", "占用人行道、桥梁、人行天桥、地下通道、广场以及其他公共场所从事设摊经营、兜售、揽工、派发广告等活动", .forbid⟩
theorem cases_82ed56df4de1_21 : Cases norm_82ed56df4de1_21 .opposed .aligned := prohibition _ _

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
-/
/- 原文节选　第十三条　市政设施养护维修单位应当建立日常巡查、定期检测等制度，按照相关技术标准、技术规范，对市政设施进行养护维修和检测评估，确保市政设施完好并正常运行。 -/
def norm_dc034aa30139_13 : Norm := ⟨"市政设施养护维修单位", "建立日常巡查、定期检测等制度，按照相关技术标准、技术规范，对市政设施进行养护维修和检测评估，确保市政设施完好并正常运行", .require⟩
theorem cases_dc034aa30139_13 : Cases norm_dc034aa30139_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　养护维修单位应当按照有关技术标准、技术规范对城镇道路组织常规检测、结构检测、桥梁安全风险评估、道路脱空评估等检测评估。 -/
def norm_dc034aa30139_23 : Norm := ⟨"养护维修单位", "按照有关技术标准、技术规范对城镇道路组织常规检测、结构检测、桥梁安全风险评估、道路脱空评估等检测评估", .require⟩
theorem cases_dc034aa30139_23 : Cases norm_dc034aa30139_23 .aligned .opposed := obligation _ _

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
-/
/- 原文节选　第十五条　教育主管部门应当定期组织教育设施布局专项规划实施情况评估，并向本级人民政府提交评估报告。 -/
def norm_3a601538e98a_15 : Norm := ⟨"教育主管部门", "定期组织教育设施布局专项规划实施情况评估，并向本级人民政府提交评估报告", .require⟩
theorem cases_3a601538e98a_15 : Cases norm_3a601538e98a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　配套教育设施的建设单位应当在建设工程竣工验收备案之后，按照要求将教育设施及其建设档案资料移交教育主管部门，并协助办理不动产登记手续。 -/
def norm_3a601538e98a_19 : Norm := ⟨"配套教育设施的建设单位", "在建设工程竣工验收备案之后，按照要求将教育设施及其建设档案资料移交教育主管部门，并协助办理不动产登记手续", .require⟩
theorem cases_3a601538e98a_19 : Cases norm_3a601538e98a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　有关部门和单位应当做好学校、幼儿园周边道路、供水、供电、燃气、通信、市政管网等设施的规划与建设，保障教育设施正常使用。 -/
def norm_3a601538e98a_21 : Norm := ⟨"有关部门和单位", "做好学校、幼儿园周边道路、供水、供电、燃气、通信、市政管网等设施的规划与建设，保障教育设施正常使用", .require⟩
theorem cases_3a601538e98a_21 : Cases norm_3a601538e98a_21 .aligned .opposed := obligation _ _

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
-/
/- 原文节选　第四条　温州市人民政府应当加强对楠溪江保护管理工作的领导。 -/
def norm_081b90d7483a_4 : Norm := ⟨"温州市人民政府", "加强对楠溪江保护管理工作的领导", .require⟩
theorem cases_081b90d7483a_4 : Cases norm_081b90d7483a_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　温州市人民政府应当将楠溪江生态环境保护目标完成情况纳入对市人民政府负有生态环境保护监督管理职责的部门及其负责人和永嘉县人民政府及其负责人的考核内容。 -/
def norm_081b90d7483a_6 : Norm := ⟨"温州市人民政府", "将楠溪江生态环境保护目标完成情况纳入对市人民政府负有生态环境保护监督管理职责的部门及其负责人和永嘉县人民政府及其负责人的考核内容", .require⟩
theorem cases_081b90d7483a_6 : Cases norm_081b90d7483a_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　永嘉县人民政府应当加强对楠溪江保护管理工作的资金保障，形成资金稳定投入机制，完善资金绩效评价工作机制。 -/
def norm_081b90d7483a_7 : Norm := ⟨"永嘉县人民政府", "加强对楠溪江保护管理工作的资金保障，形成资金稳定投入机制，完善资金绩效评价工作机制", .require⟩
theorem cases_081b90d7483a_7 : Cases norm_081b90d7483a_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　永嘉县人民政府应当按照政府主导、企业和社会参与、市场化运作、可持续的原则，建立健全资金补偿、对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等多元化的楠溪江生态保护补偿机制，并对开展饮用水水源等重要生态环境要素保护的单位和个人加大补偿力度。 -/
def norm_081b90d7483a_8 : Norm := ⟨"永嘉县人民政府", "按照政府主导、企业和社会参与、市场化运作、可持续的原则，建立健全资金补偿、对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等多元化的楠溪江生态保护补偿机制，并对开展饮用水水源等重要生态环境要素保护的单位和个人加大补偿力度", .require⟩
theorem cases_081b90d7483a_8 : Cases norm_081b90d7483a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　永嘉县人民政府应当落实依法批准的流域水生态环境保护规划，按照国家、省有关规定实施楠溪江保护范围内水污染物排放控制要求和重点污染物排放总量控制，并根据水生态环境保护需要完善管网设施建设，保证相应水体水质符合规定的水生态环境质量标准。 -/
def norm_081b90d7483a_12 : Norm := ⟨"永嘉县人民政府", "落实依法批准的流域水生态环境保护规划，按照国家、省有关规定实施楠溪江保护范围内水污染物排放控制要求和重点污染物排放总量控制，并根据水生态环境保护需要完善管网设施建设，保证相应水体水质符合规定的水生态环境质量标准", .require⟩
theorem cases_081b90d7483a_12 : Cases norm_081b90d7483a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　生态环境主管部门应当会同水行政等有关部门，建立健全楠溪江水质评估指标体系，加强楠溪江水生态环境质量监测，实施常态化监测分析和委托第三方专业机构定期开展监测分析，并向社会公布监测结果。 -/
def norm_081b90d7483a_14 : Norm := ⟨"生态环境主管部门", "会同水行政等有关部门，建立健全楠溪江水质评估指标体系，加强楠溪江水生态环境质量监测，实施常态化监测分析和委托第三方专业机构定期开展监测分析，并向社会公布监测结果", .require⟩
theorem cases_081b90d7483a_14 : Cases norm_081b90d7483a_14 .aligned .opposed := obligation _ _

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
-/
/- 原文节选　第六条　市科学技术主管部门应当会同市有关部门依托一体化智能化公共数据平台，建立以创新能力、创新投入、创新产出为核心的民营企业科技创新评价机制，根据评价结果在资源配置、政策扶持等方面对民营企业科技创新给予引导和促进。 -/
def norm_d245458ab8c0_6 : Norm := ⟨"市科学技术主管部门", "会同市有关部门依托一体化智能化公共数据平台，建立以创新能力、创新投入、创新产出为核心的民营企业科技创新评价机制，根据评价结果在资源配置、政策扶持等方面对民营企业科技创新给予引导和促进", .require⟩
theorem cases_d245458ab8c0_6 : Cases norm_d245458ab8c0_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府及其有关部门应当根据山区、海岛县（区）资源禀赋、产业基础、生态功能等条件，指导和服务山区、海岛县（区）开展科研攻关、企业培育、平台提升、人才培养等工作，引导山区、海岛县（区）民营企业精准对接高能级创新平台、科技创新类企业、高层次人才等资源，提升产业核心竞争力。 -/
def norm_d245458ab8c0_32 : Norm := ⟨"市人民政府及其有关部门", "根据山区、海岛县（区）资源禀赋、产业基础、生态功能等条件，指导和服务山区、海岛县（区）开展科研攻关、企业培育、平台提升、人才培养等工作，引导山区、海岛县（区）民营企业精准对接高能级创新平台、科技创新类企业、高层次人才等资源，提升产业核心竞争力", .require⟩
theorem cases_d245458ab8c0_32 : Cases norm_d245458ab8c0_32 .aligned .opposed := obligation _ _

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
-/
/- 原文节选　第八条　市文化主管部门应当组织开展永嘉昆曲资源调查，建立永嘉昆曲资源名录，载明名称、类型、保护级别、保护责任人等内容，实行分级分类保护，并向社会公布。 -/
def norm_322ca1b35b72_8 : Norm := ⟨"市文化主管部门", "组织开展永嘉昆曲资源调查，建立永嘉昆曲资源名录，载明名称、类型、保护级别、保护责任人等内容，实行分级分类保护，并向社会公布", .require⟩
theorem cases_322ca1b35b72_8 : Cases norm_322ca1b35b72_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市文化主管部门应当推动永嘉昆曲数字化建设，利用数字多媒体、大数据、扩展现实、人工智能等技术，丰富创作手段和表现形式，开发沉浸式交互体验、网络征集反馈等数字化场景应用。 -/
def norm_322ca1b35b72_14 : Norm := ⟨"市文化主管部门", "推动永嘉昆曲数字化建设，利用数字多媒体、大数据、扩展现实、人工智能等技术，丰富创作手段和表现形式，开发沉浸式交互体验、网络征集反馈等数字化场景应用", .require⟩
theorem cases_322ca1b35b72_14 : Cases norm_322ca1b35b72_14 .aligned .opposed := obligation _ _

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
-/
/- 原文节选　第四条　温州市人民政府应当加强对泰顺廊桥保护工作的领导，建立泰顺廊桥保护工作协调机制，协调解决泰顺廊桥保护和世界文化遗产申报中的重大事项。 -/
def norm_b8aa228f2dde_4 : Norm := ⟨"温州市人民政府", "加强对泰顺廊桥保护工作的领导，建立泰顺廊桥保护工作协调机制，协调解决泰顺廊桥保护和世界文化遗产申报中的重大事项", .require⟩
theorem cases_b8aa228f2dde_4 : Cases norm_b8aa228f2dde_4 .aligned .opposed := obligation _ _

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
-/
/- 原文节选　第二十七条　业主委员会应当依法刻制印章，并按照管理规约、业主大会议事规则使用印章。 -/
def norm_a02c5e47175c_27 : Norm := ⟨"业主委员会", "依法刻制印章，并按照管理规约、业主大会议事规则使用印章", .require⟩
theorem cases_a02c5e47175c_27 : Cases norm_a02c5e47175c_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　业主委员会应当持备案证明向金融机构申请开立账户。 -/
def norm_a02c5e47175c_28 : Norm := ⟨"业主委员会", "持备案证明向金融机构申请开立账户", .require⟩
theorem cases_a02c5e47175c_28 : Cases norm_a02c5e47175c_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　建设单位应当在商品房销售或者安置房交付前制定临时管理规约，并向商品房买受人或者安置房认购人明示、作出说明。 -/
def norm_a02c5e47175c_40 : Norm := ⟨"建设单位", "在商品房销售或者安置房交付前制定临时管理规约，并向商品房买受人或者安置房认购人明示、作出说明", .require⟩
theorem cases_a02c5e47175c_40 : Cases norm_a02c5e47175c_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　建设单位应当在取得商品房预售证前或者安置房交付前选聘前期物业服务人，签订前期物业服务合同。 -/
def norm_a02c5e47175c_41 : Norm := ⟨"建设单位", "在取得商品房预售证前或者安置房交付前选聘前期物业服务人，签订前期物业服务合同", .require⟩
theorem cases_a02c5e47175c_41 : Cases norm_a02c5e47175c_41 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　业主应当按照国家和省的有关规定交纳物业专项维修资金。 -/
def norm_a02c5e47175c_57 : Norm := ⟨"业主", "按照国家和省的有关规定交纳物业专项维修资金", .require⟩
theorem cases_a02c5e47175c_57 : Cases norm_a02c5e47175c_57 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　市物业管理主管部门应当制定临时管理规约、业主大会议事规则、管理规约、物业服务合同等示范文本。 -/
def norm_a02c5e47175c_71 : Norm := ⟨"市物业管理主管部门", "制定临时管理规约、业主大会议事规则、管理规约、物业服务合同等示范文本", .require⟩
theorem cases_a02c5e47175c_71 : Cases norm_a02c5e47175c_71 .aligned .opposed := obligation _ _

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
-/
/- 原文节选　第十三条　市农业农村主管部门应当组织开展瓯柑种质资源普查和收集工作，建立种质资源档案，并向社会开放。 -/
def norm_0c1985eb45d7_13 : Norm := ⟨"市农业农村主管部门", "组织开展瓯柑种质资源普查和收集工作，建立种质资源档案，并向社会开放", .require⟩
theorem cases_0c1985eb45d7_13 : Cases norm_0c1985eb45d7_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市农业农村主管部门应当会同核心保护区所在地管理机构在核心保护区内组织建设瓯柑种质资源圃。 -/
def norm_0c1985eb45d7_14 : Norm := ⟨"市农业农村主管部门", "会同核心保护区所在地管理机构在核心保护区内组织建设瓯柑种质资源圃", .require⟩
theorem cases_0c1985eb45d7_14 : Cases norm_0c1985eb45d7_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　瓯柑种苗生产经营者应当真实、完整保存瓯柑种苗生产、加工、包装、销售等环节形成的原始记录或者凭证，建立瓯柑种苗生产经营档案。 -/
def norm_0c1985eb45d7_17 : Norm := ⟨"瓯柑种苗生产经营者", "真实、完整保存瓯柑种苗生产、加工、包装、销售等环节形成的原始记录或者凭证，建立瓯柑种苗生产经营档案", .require⟩
theorem cases_0c1985eb45d7_17 : Cases norm_0c1985eb45d7_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市农业农村主管部门应当组织制定瓯柑种苗生产技术和瓯柑种植技术规范，推广绿色种苗生产和种植技术，促进瓯柑良种繁育和种植管理，提升瓯柑品质。 -/
def norm_0c1985eb45d7_21 : Norm := ⟨"市农业农村主管部门", "组织制定瓯柑种苗生产技术和瓯柑种植技术规范，推广绿色种苗生产和种植技术，促进瓯柑良种繁育和种植管理，提升瓯柑品质", .require⟩
theorem cases_0c1985eb45d7_21 : Cases norm_0c1985eb45d7_21 .aligned .opposed := obligation _ _

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
-/
/- 原文节选　第四条　市生态环境主管部门应当会同有关部门推动生态环境服务机构服务能力、服务流程、质量控制、人员培训、档案管理等方面规范化、标准化建设。 -/
def norm_ab14418ded0d_4 : Norm := ⟨"市生态环境主管部门", "会同有关部门推动生态环境服务机构服务能力、服务流程、质量控制、人员培训、档案管理等方面规范化、标准化建设", .require⟩
theorem cases_ab14418ded0d_4 : Cases norm_ab14418ded0d_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　生态环境服务行业组织应当加强行业自律，发挥行业服务功能，推动生态环境服务行业健康发展。 -/
def norm_ab14418ded0d_5 : Norm := ⟨"生态环境服务行业组织", "加强行业自律，发挥行业服务功能，推动生态环境服务行业健康发展", .require⟩
theorem cases_ab14418ded0d_5 : Cases norm_ab14418ded0d_5 .aligned .opposed := obligation _ _

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
-/
/- 原文节选　第五条　特种设备（电梯）行业协会应当建立健全行业自律机制，开展行业信息分析研究，收集、发布电梯维护保养工时、修理以及主要零部件价格等信息，促进行业诚信体系建设，配合、协助特种设备安全监督管理部门和其他有关部门做好电梯安全监督管理工作。 -/
def norm_66a98cf0ce13_5 : Norm := ⟨"特种设备（电梯）行业协会", "建立健全行业自律机制，开展行业信息分析研究，收集、发布电梯维护保养工时、修理以及主要零部件价格等信息，促进行业诚信体系建设，配合、协助特种设备安全监督管理部门和其他有关部门做好电梯安全监督管理工作", .require⟩
theorem cases_66a98cf0ce13_5 : Cases norm_66a98cf0ce13_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　特种设备安全监督管理部门应当加强电梯安全宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识。 -/
def norm_66a98cf0ce13_8 : Norm := ⟨"特种设备安全监督管理部门", "加强电梯安全宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识", .require⟩
theorem cases_66a98cf0ce13_8 : Cases norm_66a98cf0ce13_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　特种设备安全监督管理部门应当建立健全电梯安全应急处置机制，督促特种设备应急处置机构联合行政救助力量、社会救援力量履行应急处置与救援职责。 -/
def norm_66a98cf0ce13_22 : Norm := ⟨"特种设备安全监督管理部门", "建立健全电梯安全应急处置机制，督促特种设备应急处置机构联合行政救助力量、社会救援力量履行应急处置与救援职责", .require⟩
theorem cases_66a98cf0ce13_22 : Cases norm_66a98cf0ce13_22 .aligned .opposed := obligation _ _

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
-/
/- 原文节选　第四条　市人民政府应当加强对轨道交通工作的领导，统筹轨道交通发展和安全，协调有关重大事项。 -/
def norm_c206b574bfef_4 : Norm := ⟨"市人民政府", "加强对轨道交通工作的领导，统筹轨道交通发展和安全，协调有关重大事项", .require⟩
theorem cases_c206b574bfef_4 : Cases norm_c206b574bfef_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市自然资源和规划主管部门应当会同市发展改革、住房城乡建设、交通运输等相关部门，组织编制轨道交通线网规划，并按照规定程序报批。 -/
def norm_c206b574bfef_7 : Norm := ⟨"市自然资源和规划主管部门", "会同市发展改革、住房城乡建设、交通运输等相关部门，组织编制轨道交通线网规划，并按照规定程序报批", .require⟩
theorem cases_c206b574bfef_7 : Cases norm_c206b574bfef_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市交通运输主管部门应当会同住房城乡建设、自然资源和规划、城市管理等部门，按照轨道交通建设规划组织编制轨道沿线交通衔接方案，并按照规定程序报批。 -/
def norm_c206b574bfef_10 : Norm := ⟨"市交通运输主管部门", "会同住房城乡建设、自然资源和规划、城市管理等部门，按照轨道交通建设规划组织编制轨道沿线交通衔接方案，并按照规定程序报批", .require⟩
theorem cases_c206b574bfef_10 : Cases norm_c206b574bfef_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市自然资源和规划主管部门应当会同相关部门组织沿线开发主体编制轨道交通综合开发规划，经过一致性审查后，报市人民政府批准。 -/
def norm_c206b574bfef_18 : Norm := ⟨"市自然资源和规划主管部门", "会同相关部门组织沿线开发主体编制轨道交通综合开发规划，经过一致性审查后，报市人民政府批准", .require⟩
theorem cases_c206b574bfef_18 : Cases norm_c206b574bfef_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　轨道交通运营单位应当制定运营组织方案，并根据运营要求和客流量变化进行优化和调整。 -/
def norm_c206b574bfef_22 : Norm := ⟨"轨道交通运营单位", "制定运营组织方案，并根据运营要求和客流量变化进行优化和调整", .require⟩
theorem cases_c206b574bfef_22 : Cases norm_c206b574bfef_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　轨道交通运营单位应当对轨道交通地面线路、车辆段（停车场）实行封闭管理，对高架线路设施设置警示标志。 -/
def norm_c206b574bfef_31 : Norm := ⟨"轨道交通运营单位", "对轨道交通地面线路、车辆段（停车场）实行封闭管理，对高架线路设施设置警示标志", .require⟩
theorem cases_c206b574bfef_31 : Cases norm_c206b574bfef_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市交通运输主管部门应当建立运营重大隐患治理督办制度，对轨道交通运营单位运营安全工作进行监督检查，督促轨道交通运营单位采取安全防护措施，及时消除重大隐患。 -/
def norm_c206b574bfef_32 : Norm := ⟨"市交通运输主管部门", "建立运营重大隐患治理督办制度，对轨道交通运营单位运营安全工作进行监督检查，督促轨道交通运营单位采取安全防护措施，及时消除重大隐患", .require⟩
theorem cases_c206b574bfef_32 : Cases norm_c206b574bfef_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　轨道交通运营单位应当按照有关规定建立健全安全生产管理制度，设置安全生产管理机构，配备专职安全生产管理人员，建立安全风险分级管控和隐患排查治理双重预防机制。 -/
def norm_c206b574bfef_33 : Norm := ⟨"轨道交通运营单位", "按照有关规定建立健全安全生产管理制度，设置安全生产管理机构，配备专职安全生产管理人员，建立安全风险分级管控和隐患排查治理双重预防机制", .require⟩
theorem cases_c206b574bfef_33 : Cases norm_c206b574bfef_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市交通运输主管部门应当会同公安、卫生健康、城市管理等部门以及消防救援机构在轨道交通初期运营前，制定轨道交通突发事件应急预案，报市人民政府批准。 -/
def norm_c206b574bfef_36 : Norm := ⟨"市交通运输主管部门", "会同公安、卫生健康、城市管理等部门以及消防救援机构在轨道交通初期运营前，制定轨道交通突发事件应急预案，报市人民政府批准", .require⟩
theorem cases_c206b574bfef_36 : Cases norm_c206b574bfef_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当组织市交通运输、公安、卫生健康、城市管理等部门以及消防救援机构定期开展轨道交通联动应急演练。 -/
def norm_c206b574bfef_37 : Norm := ⟨"市人民政府", "组织市交通运输、公安、卫生健康、城市管理等部门以及消防救援机构定期开展轨道交通联动应急演练", .require⟩
theorem cases_c206b574bfef_37 : Cases norm_c206b574bfef_37 .aligned .opposed := obligation _ _

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
-/
/- 原文节选　第八条　共产主义青年团委员会和有关单位应当立足青年发展需求、个性特征创新方式方法，通过理论宣讲、社会实践等多种形式加强理想信念教育，在青年中培育和践行社会主义核心价值观。 -/
def norm_6ea74613f973_8 : Norm := ⟨"共产主义青年团委员会和有关单位", "立足青年发展需求、个性特征创新方式方法，通过理论宣讲、社会实践等多种形式加强理想信念教育，在青年中培育和践行社会主义核心价值观", .require⟩
theorem cases_6ea74613f973_8 : Cases norm_6ea74613f973_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　共产主义青年团委员会和有关单位应当加强网络舆情分析和引导，在青年群体中广泛开展网络素养教育，引导青年科学、依法、文明、理性用网。 -/
def norm_6ea74613f973_11 : Norm := ⟨"共产主义青年团委员会和有关单位", "加强网络舆情分析和引导，在青年群体中广泛开展网络素养教育，引导青年科学、依法、文明、理性用网", .require⟩
theorem cases_6ea74613f973_11 : Cases norm_6ea74613f973_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　人力资源社会保障部门应当创新就业服务管理机制，合理布局基层就业服务站点，设立基层就业综合服务平台，提升青年就业服务质量。 -/
def norm_6ea74613f973_15 : Norm := ⟨"人力资源社会保障部门", "创新就业服务管理机制，合理布局基层就业服务站点，设立基层就业综合服务平台，提升青年就业服务质量", .require⟩
theorem cases_6ea74613f973_15 : Cases norm_6ea74613f973_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　共产主义青年团委员会应当加强青年志愿者队伍建设，大力弘扬志愿精神，在基层治理、助老助残、环境保护、网络文明、大型赛会等领域构建青年参与社会治理和社会服务网络，建设青年志愿服务项目库，提升青年志愿服务专业化程度。 -/
def norm_6ea74613f973_28 : Norm := ⟨"共产主义青年团委员会", "加强青年志愿者队伍建设，大力弘扬志愿精神，在基层治理、助老助残、环境保护、网络文明、大型赛会等领域构建青年参与社会治理和社会服务网络，建设青年志愿服务项目库，提升青年志愿服务专业化程度", .require⟩
theorem cases_6ea74613f973_28 : Cases norm_6ea74613f973_28 .aligned .opposed := obligation _ _

/- 《龙港市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f202e0e46f1
-/
/- 原文节选　第三条　温州市人民政府及其有关部门应当加强对龙港市社区治理改革探索的支持、指导和督促，有针对性出台相关政策和考核办法。 -/
def norm_54ff592ae76a_3 : Norm := ⟨"温州市人民政府及其有关部门", "加强对龙港市社区治理改革探索的支持、指导和督促，有针对性出台相关政策和考核办法", .require⟩
theorem cases_54ff592ae76a_3 : Cases norm_54ff592ae76a_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　龙港市人民政府应当将社区治理纳入国民经济和社会发展规划纲要，统筹协调社区治理工作，优化社区规划布局，加强对社区治理的政策支持、经费保障、人员配备和能力建设。 -/
def norm_54ff592ae76a_4 : Norm := ⟨"龙港市人民政府", "将社区治理纳入国民经济和社会发展规划纲要，统筹协调社区治理工作，优化社区规划布局，加强对社区治理的政策支持、经费保障、人员配备和能力建设", .require⟩
theorem cases_54ff592ae76a_4 : Cases norm_54ff592ae76a_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　龙港市人民政府应当建立健全部门直接联系服务社区工作机制，采取分片服务、人员派驻、定期走访等方式，高效、优质履行社区治理职责。 -/
def norm_54ff592ae76a_5 : Norm := ⟨"龙港市人民政府", "建立健全部门直接联系服务社区工作机制，采取分片服务、人员派驻、定期走访等方式，高效、优质履行社区治理职责", .require⟩
theorem cases_54ff592ae76a_5 : Cases norm_54ff592ae76a_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　龙港市人民政府应当依托一体化智能化公共数据平台，运用现代信息技术，整合联通不同层级、不同部门的业务信息系统，集成应用网上办事、民情反映、议事协商、预警研判、协同响应、服务直达等场景与功能，推进智慧社区建设，以数字化赋能社区治理。 -/
def norm_54ff592ae76a_10 : Norm := ⟨"龙港市人民政府", "依托一体化智能化公共数据平台，运用现代信息技术，整合联通不同层级、不同部门的业务信息系统，集成应用网上办事、民情反映、议事协商、预警研判、协同响应、服务直达等场景与功能，推进智慧社区建设，以数字化赋能社区治理", .require⟩
theorem cases_54ff592ae76a_10 : Cases norm_54ff592ae76a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　龙港市人民政府及其有关部门应当指导建立健全社区议事协商机制，结合社区实际，明确事项范围、参与主体、议题遴选、议事程序、结果运用以及档案管理等议事协商规则，促进社区协商共治。 -/
def norm_54ff592ae76a_12 : Norm := ⟨"龙港市人民政府及其有关部门", "指导建立健全社区议事协商机制，结合社区实际，明确事项范围、参与主体、议题遴选、议事程序、结果运用以及档案管理等议事协商规则，促进社区协商共治", .require⟩
theorem cases_54ff592ae76a_12 : Cases norm_54ff592ae76a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　龙港市人民政府及其有关部门应当加强法治宣传教育，建立覆盖全市的公共法律服务体系，依托法律服务进社区、民主法治社区创建等活动，提高居民法律意识和依法开展活动、维护权益的能力。 -/
def norm_54ff592ae76a_13 : Norm := ⟨"龙港市人民政府及其有关部门", "加强法治宣传教育，建立覆盖全市的公共法律服务体系，依托法律服务进社区、民主法治社区创建等活动，提高居民法律意识和依法开展活动、维护权益的能力", .require⟩
theorem cases_54ff592ae76a_13 : Cases norm_54ff592ae76a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　龙港市人民政府应当将社区综合服务设施建设用地纳入本级国土空间规划，统筹推进社区综合服务设施建设。 -/
def norm_54ff592ae76a_15 : Norm := ⟨"龙港市人民政府", "将社区综合服务设施建设用地纳入本级国土空间规划，统筹推进社区综合服务设施建设", .require⟩
theorem cases_54ff592ae76a_15 : Cases norm_54ff592ae76a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　龙港市人民政府及其有关部门应当加强对社区工作者的教育培训，建立以工作成效、居民满意度为主要指标的社区工作者评价机制，推进社区工作者职业体系建设，构建结构合理、素质优良的社区工作者队伍。 -/
def norm_54ff592ae76a_18 : Norm := ⟨"龙港市人民政府及其有关部门", "加强对社区工作者的教育培训，建立以工作成效、居民满意度为主要指标的社区工作者评价机制，推进社区工作者职业体系建设，构建结构合理、素质优良的社区工作者队伍", .require⟩
theorem cases_54ff592ae76a_18 : Cases norm_54ff592ae76a_18 .aligned .opposed := obligation _ _

end LocalLaw.Duty
