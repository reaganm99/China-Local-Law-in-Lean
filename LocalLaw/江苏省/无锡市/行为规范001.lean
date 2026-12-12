import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
-/
/- 原文节选　第七条　单位和个人应当积极参与文明行为促进工作。 -/
def norm_f8e4ccbfedfb_7 : Norm := ⟨"单位和个人", "积极参与文明行为促进工作", .require⟩
theorem cases_f8e4ccbfedfb_7 : Cases norm_f8e4ccbfedfb_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　精神文明建设工作机构应当根据本区域文明行为促进工作的现状和目标，提出重点治理总体方案，经本级人民政府同意后组织实施。 -/
def norm_f8e4ccbfedfb_24 : Norm := ⟨"精神文明建设工作机构", "根据本区域文明行为促进工作的现状和目标，提出重点治理总体方案，经本级人民政府同意后组织实施", .require⟩
theorem cases_f8e4ccbfedfb_24 : Cases norm_f8e4ccbfedfb_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　精神文明建设工作机构应当会同有关部门通过开办市民学校、员工学校、家长学校、道德讲堂等方式，开展社会主义核心价值观教育和公民道德教育，弘扬优秀传统文化，引导市民养成文明行为习惯。 -/
def norm_f8e4ccbfedfb_29 : Norm := ⟨"精神文明建设工作机构", "会同有关部门通过开办市民学校、员工学校、家长学校、道德讲堂等方式，开展社会主义核心价值观教育和公民道德教育，弘扬优秀传统文化，引导市民养成文明行为习惯", .require⟩
theorem cases_f8e4ccbfedfb_29 : Cases norm_f8e4ccbfedfb_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公安机关交通管理部门应当会同有关部门建设完善道路监控系统，保持道路交通信号灯、交通标志、交通标线等交通安全设施清晰、醒目、准确、完好，加强交通管理和文明出行宣传，及时制止交通不文明行为，查处交通违法行为。 -/
def norm_f8e4ccbfedfb_31 : Norm := ⟨"公安机关交通管理部门", "会同有关部门建设完善道路监控系统，保持道路交通信号灯、交通标志、交通标线等交通安全设施清晰、醒目、准确、完好，加强交通管理和文明出行宣传，及时制止交通不文明行为，查处交通违法行为", .require⟩
theorem cases_f8e4ccbfedfb_31 : Cases norm_f8e4ccbfedfb_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城市管理行政主管部门应当完善市容环境管理网络，并明确岗位工作规范，对城市管理中的不文明行为加强监管，及时制止，依法查处。 -/
def norm_f8e4ccbfedfb_32 : Norm := ⟨"城市管理行政主管部门", "完善市容环境管理网络，并明确岗位工作规范，对城市管理中的不文明行为加强监管，及时制止，依法查处", .require⟩
theorem cases_f8e4ccbfedfb_32 : Cases norm_f8e4ccbfedfb_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　卫生行政主管部门和医疗机构应当推进医疗行业文明建设，将文明行医纳入医疗管理工作规范，加强医护人员医德医风建设，优化服务流程，加强医患沟通，维护良好就医环境。 -/
def norm_f8e4ccbfedfb_34 : Norm := ⟨"卫生行政主管部门和医疗机构", "推进医疗行业文明建设，将文明行医纳入医疗管理工作规范，加强医护人员医德医风建设，优化服务流程，加强医患沟通，维护良好就医环境", .require⟩
theorem cases_f8e4ccbfedfb_34 : Cases norm_f8e4ccbfedfb_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　旅游行政主管部门应当会同有关部门建立文明旅游引导工作机制，并通过在旅游集散中心、旅游景区景点、饭店、机场、车站等发放宣传资料、播放音频视频、发布公益广告等形式，倡导文明旅游。 -/
def norm_f8e4ccbfedfb_35 : Norm := ⟨"旅游行政主管部门", "会同有关部门建立文明旅游引导工作机制，并通过在旅游集散中心、旅游景区景点、饭店、机场、车站等发放宣传资料、播放音频视频、发布公益广告等形式，倡导文明旅游", .require⟩
theorem cases_f8e4ccbfedfb_35 : Cases norm_f8e4ccbfedfb_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市场监管行政主管部门应当推进市场主体信用体系建设，通过组织开展企业信用信息公示、文明诚信市场和放心消费创建等工作，引导市场主体文明诚信经营。 -/
def norm_f8e4ccbfedfb_37 : Norm := ⟨"市场监管行政主管部门", "推进市场主体信用体系建设，通过组织开展企业信用信息公示、文明诚信市场和放心消费创建等工作，引导市场主体文明诚信经营", .require⟩
theorem cases_f8e4ccbfedfb_37 : Cases norm_f8e4ccbfedfb_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　互联网信息管理部门应当完善互联网信息内容管理和监督机制，引导文明上网，加强对网络不文明行为的监测。 -/
def norm_f8e4ccbfedfb_38 : Norm := ⟨"互联网信息管理部门", "完善互联网信息内容管理和监督机制，引导文明上网，加强对网络不文明行为的监测", .require⟩
theorem cases_f8e4ccbfedfb_38 : Cases norm_f8e4ccbfedfb_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　用人单位应当将文明行为规范纳入入职和岗位培训内容，构建和谐劳动人事关系，健全民主管理制度，营造健康向上的文化氛围。 -/
def norm_f8e4ccbfedfb_42 : Norm := ⟨"用人单位", "将文明行为规范纳入入职和岗位培训内容，构建和谐劳动人事关系，健全民主管理制度，营造健康向上的文化氛围", .require⟩
theorem cases_f8e4ccbfedfb_42 : Cases norm_f8e4ccbfedfb_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　精神文明建设工作机构应当开展社会文明程度指数测评工作，进行文明城市、文明村镇、文明单位（社区、行业）、文明校园、文明家庭考评。 -/
def norm_f8e4ccbfedfb_46 : Norm := ⟨"精神文明建设工作机构", "开展社会文明程度指数测评工作，进行文明城市、文明村镇、文明单位（社区、行业）、文明校园、文明家庭考评", .require⟩
theorem cases_f8e4ccbfedfb_46 : Cases norm_f8e4ccbfedfb_46 .aligned .opposed := obligation _ _

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
-/
/- 原文节选　第十三条　市卫生健康部门应当建立全市统一的献血工作信息平台，实现与疾病预防控制机构、医疗机构以及相关部门的信息互通共享。 -/
def norm_9dd445fd9ce9_13 : Norm := ⟨"市卫生健康部门", "建立全市统一的献血工作信息平台，实现与疾病预防控制机构、医疗机构以及相关部门的信息互通共享", .require⟩
theorem cases_9dd445fd9ce9_13 : Cases norm_9dd445fd9ce9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当采取有效措施，广泛宣传献血意义，组织、协调有关部门开展献血宣传工作。 -/
def norm_9dd445fd9ce9_14 : Norm := ⟨"各级人民政府", "采取有效措施，广泛宣传献血意义，组织、协调有关部门开展献血宣传工作", .require⟩
theorem cases_9dd445fd9ce9_14 : Cases norm_9dd445fd9ce9_14 .aligned .opposed := obligation _ _

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
-/
/- 原文节选　第三条　社会医疗机构应当贯彻执行国家卫生工作方针，以救死扶伤、防病治病、为人民健康服务为宗旨，满足多元医疗需求，遵守国家有关规定，承担必要时的紧急医疗救助任务。 -/
def norm_ae5cdf40cfd9_3 : Norm := ⟨"社会医疗机构", "贯彻执行国家卫生工作方针，以救死扶伤、防病治病、为人民健康服务为宗旨，满足多元医疗需求，遵守国家有关规定，承担必要时的紧急医疗救助任务", .require⟩
theorem cases_ae5cdf40cfd9_3 : Cases norm_ae5cdf40cfd9_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　设置社会医疗机构应当符合医疗机构基本标准。 -/
def norm_ae5cdf40cfd9_7 : Norm := ⟨"设置社会医疗机构", "符合医疗机构基本标准", .require⟩
theorem cases_ae5cdf40cfd9_7 : Cases norm_ae5cdf40cfd9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　社会医疗机构不得聘用非卫生技术人员从事诊疗活动。 -/
def norm_ae5cdf40cfd9_15 : Norm := ⟨"社会医疗机构", "聘用非卫生技术人员从事诊疗活动", .forbid⟩
theorem cases_ae5cdf40cfd9_15 : Cases norm_ae5cdf40cfd9_15 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　社会医疗机构应当建立医疗质量安全管理制度，健全医疗技术档案，完善病历、处方、门诊日志、票据以及疾病诊断证明的保管制度。 -/
def norm_ae5cdf40cfd9_17 : Norm := ⟨"社会医疗机构", "建立医疗质量安全管理制度，健全医疗技术档案，完善病历、处方、门诊日志、票据以及疾病诊断证明的保管制度", .require⟩
theorem cases_ae5cdf40cfd9_17 : Cases norm_ae5cdf40cfd9_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　社会医疗机构应当按照国务院《医疗机构管理条例》等有关规定进行校验，于校验期满前三个月内，向原审批或者备案机关申请办理校验手续，同时按照规定提交相关材料。 -/
def norm_ae5cdf40cfd9_21 : Norm := ⟨"社会医疗机构", "按照国务院《医疗机构管理条例》等有关规定进行校验，于校验期满前三个月内，向原审批或者备案机关申请办理校验手续，同时按照规定提交相关材料", .require⟩
theorem cases_ae5cdf40cfd9_21 : Cases norm_ae5cdf40cfd9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　社会医疗机构应当按照公平、合法、诚实信用的原则，确定并公示医疗服务以及药品价格，执行医药费用明细清单制度，出具合法票据，接受社会监督。 -/
def norm_ae5cdf40cfd9_23 : Norm := ⟨"社会医疗机构", "按照公平、合法、诚实信用的原则，确定并公示医疗服务以及药品价格，执行医药费用明细清单制度，出具合法票据，接受社会监督", .require⟩
theorem cases_ae5cdf40cfd9_23 : Cases norm_ae5cdf40cfd9_23 .aligned .opposed := obligation _ _

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
-/
/- 原文节选　第八条　各级人民政府应当完善公共安全体系，推动公共安全治理模式向事前预防转型，加强安全生产、公共卫生、食品药品、自然灾害等领域的公共安全宣传教育和预防控制，提高公共安全治理水平。 -/
def norm_db966d46a0bc_8 : Norm := ⟨"各级人民政府", "完善公共安全体系，推动公共安全治理模式向事前预防转型，加强安全生产、公共卫生、食品药品、自然灾害等领域的公共安全宣传教育和预防控制，提高公共安全治理水平", .require⟩
theorem cases_db966d46a0bc_8 : Cases norm_db966d46a0bc_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当依法加强道路交通安全教育，健全道路交通安全工作协调机制，推进交通安全设施建设。 -/
def norm_db966d46a0bc_14 : Norm := ⟨"各级人民政府", "依法加强道路交通安全教育，健全道路交通安全工作协调机制，推进交通安全设施建设", .require⟩
theorem cases_db966d46a0bc_14 : Cases norm_db966d46a0bc_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当组织有关部门加强利用原有建筑物改建改作为酒店、饭店、学校、养老院、体育场馆、民宿、农家乐等场所的安全管理工作，开展城乡老旧房屋、保障性租赁住房、地下空间安全隐患排查整治，加强高层民用建筑消防安全管理。 -/
def norm_db966d46a0bc_18 : Norm := ⟨"各级人民政府", "组织有关部门加强利用原有建筑物改建改作为酒店、饭店、学校、养老院、体育场馆、民宿、农家乐等场所的安全管理工作，开展城乡老旧房屋、保障性租赁住房、地下空间安全隐患排查整治，加强高层民用建筑消防安全管理", .require⟩
theorem cases_db966d46a0bc_18 : Cases norm_db966d46a0bc_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公安机关应当深化警务改革，健全街面合成作战机制，完善立体化、信息化社会治安防控体系，提高预测预警预防和化解社会治安风险能力。 -/
def norm_db966d46a0bc_25 : Norm := ⟨"公安机关", "深化警务改革，健全街面合成作战机制，完善立体化、信息化社会治安防控体系，提高预测预警预防和化解社会治安风险能力", .require⟩
theorem cases_db966d46a0bc_25 : Cases norm_db966d46a0bc_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当健全社区矫正对象、安置帮教对象、吸毒人员、严重精神障碍患者等群体的政府、社会、家庭三位一体管理服务体系，落实帮扶、教育、矫治、管理、综合干预等措施。 -/
def norm_db966d46a0bc_27 : Norm := ⟨"各级人民政府", "健全社区矫正对象、安置帮教对象、吸毒人员、严重精神障碍患者等群体的政府、社会、家庭三位一体管理服务体系，落实帮扶、教育、矫治、管理、综合干预等措施", .require⟩
theorem cases_db966d46a0bc_27 : Cases norm_db966d46a0bc_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当加强对未成年人、老年人、残疾人、困难妇女等群体的救助帮扶，鼓励企业事业单位、社会组织、志愿者广泛参与。 -/
def norm_db966d46a0bc_28 : Norm := ⟨"各级人民政府", "加强对未成年人、老年人、残疾人、困难妇女等群体的救助帮扶，鼓励企业事业单位、社会组织、志愿者广泛参与", .require⟩
theorem cases_db966d46a0bc_28 : Cases norm_db966d46a0bc_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当加强私人影院、密室逃脱、剧本杀、线上直播、网约服务等新业态的管理，及时明确主管部门，建立健全主管部门牵头、有关部门协同治理与联合监管的工作机制。 -/
def norm_db966d46a0bc_35 : Norm := ⟨"各级人民政府", "加强私人影院、密室逃脱、剧本杀、线上直播、网约服务等新业态的管理，及时明确主管部门，建立健全主管部门牵头、有关部门协同治理与联合监管的工作机制", .require⟩
theorem cases_db966d46a0bc_35 : Cases norm_db966d46a0bc_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级人民政府及有关部门应当组织开展矛盾纠纷排查，加强综合分析、动态研判和预警处置。 -/
def norm_db966d46a0bc_38 : Norm := ⟨"各级人民政府及有关部门", "组织开展矛盾纠纷排查，加强综合分析、动态研判和预警处置", .require⟩
theorem cases_db966d46a0bc_38 : Cases norm_db966d46a0bc_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　各级人民政府应当推动社会矛盾纠纷调处服务中心与综治中心、人民来访接待中心、公共法律服务中心等平台融合建设，集成信访处置、矛盾化解、非诉服务、公共法律服务、司法救助、心理咨询等功能，推动矛盾纠纷一窗口受理、一站式服务、一体化运行、一揽子解决。 -/
def norm_db966d46a0bc_39 : Norm := ⟨"各级人民政府", "推动社会矛盾纠纷调处服务中心与综治中心、人民来访接待中心、公共法律服务中心等平台融合建设，集成信访处置、矛盾化解、非诉服务、公共法律服务、司法救助、心理咨询等功能，推动矛盾纠纷一窗口受理、一站式服务、一体化运行、一揽子解决", .require⟩
theorem cases_db966d46a0bc_39 : Cases norm_db966d46a0bc_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　司法行政部门应当指导健全人民调解组织网络，实现镇（街道）、村（社区）人民调解委员会全覆盖。 -/
def norm_db966d46a0bc_41 : Norm := ⟨"司法行政部门", "指导健全人民调解组织网络，实现镇（街道）、村（社区）人民调解委员会全覆盖", .require⟩
theorem cases_db966d46a0bc_41 : Cases norm_db966d46a0bc_41 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　各级人民政府应当加强社会治理工作的组织统筹，落实谁主管谁负责和属地管理的原则，健全部门间信息互通、资源共享、分流转办、工作联动机制，构建职能部门各负其责、齐抓共管、层层落实的工作格局。 -/
def norm_db966d46a0bc_57 : Norm := ⟨"各级人民政府", "加强社会治理工作的组织统筹，落实谁主管谁负责和属地管理的原则，健全部门间信息互通、资源共享、分流转办、工作联动机制，构建职能部门各负其责、齐抓共管、层层落实的工作格局", .require⟩
theorem cases_db966d46a0bc_57 : Cases norm_db966d46a0bc_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　各级人民政府及有关部门应当完善公共服务体系，整合公共服务资源，明确公共服务范围和标准，创新公共服务提供方式，提高公共服务水平。 -/
def norm_db966d46a0bc_59 : Norm := ⟨"各级人民政府及有关部门", "完善公共服务体系，整合公共服务资源，明确公共服务范围和标准，创新公共服务提供方式，提高公共服务水平", .require⟩
theorem cases_db966d46a0bc_59 : Cases norm_db966d46a0bc_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　司法行政部门应当优化法律援助、调解、仲裁、公证、司法鉴定、法治宣传等法律服务，引导社会组织、法律服务机构等参与公共法律服务，构建全方位的公共法律服务体系。 -/
def norm_db966d46a0bc_61 : Norm := ⟨"司法行政部门", "优化法律援助、调解、仲裁、公证、司法鉴定、法治宣传等法律服务，引导社会组织、法律服务机构等参与公共法律服务，构建全方位的公共法律服务体系", .require⟩
theorem cases_db966d46a0bc_61 : Cases norm_db966d46a0bc_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　各级人民政府应当将社会心理服务纳入城乡基本公共服务体系，健全心理公共服务网络，建立市、县级市、区、镇（街道）、村（社区）心理服务站（室），开展心理健康宣传，为社会公众提供健康教育、咨询、评估治疗、危机干预和心理援助等服务。 -/
def norm_db966d46a0bc_68 : Norm := ⟨"各级人民政府", "将社会心理服务纳入城乡基本公共服务体系，健全心理公共服务网络，建立市、县级市、区、镇（街道）、村（社区）心理服务站（室），开展心理健康宣传，为社会公众提供健康教育、咨询、评估治疗、危机干预和心理援助等服务", .require⟩
theorem cases_db966d46a0bc_68 : Cases norm_db966d46a0bc_68 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　各级人民政府应当健全重大舆情和突发事件的舆论引导机制，畅通政府有关部门、专业机构、新闻媒体、公众之间信息传递和交流渠道，统一、准确、及时发布事态发展及事件处置等有关信息。 -/
def norm_db966d46a0bc_70 : Norm := ⟨"各级人民政府", "健全重大舆情和突发事件的舆论引导机制，畅通政府有关部门、专业机构、新闻媒体、公众之间信息传递和交流渠道，统一、准确、及时发布事态发展及事件处置等有关信息", .require⟩
theorem cases_db966d46a0bc_70 : Cases norm_db966d46a0bc_70 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　社会治理综合协调机构应当加强对社会治理工作的督促检查、定期通报，对未履行社会治理相关职责或者社会治理工作不力的，督促限期整改。 -/
def norm_db966d46a0bc_73 : Norm := ⟨"社会治理综合协调机构", "加强对社会治理工作的督促检查、定期通报，对未履行社会治理相关职责或者社会治理工作不力的，督促限期整改", .require⟩
theorem cases_db966d46a0bc_73 : Cases norm_db966d46a0bc_73 .aligned .opposed := obligation _ _

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
-/
/- 原文节选　第六条　市人民政府应当建立科技安全工作机制，健全重要创新链、产业链风险防控体系，防范化解科技领域重大风险。 -/
def norm_89eadd110cc4_6 : Norm := ⟨"市人民政府", "建立科技安全工作机制，健全重要创新链、产业链风险防控体系，防范化解科技领域重大风险", .require⟩
theorem cases_89eadd110cc4_6 : Cases norm_89eadd110cc4_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建立多渠道投入机制，加强对基础研究与应用基础研究长期持续的资金投入，鼓励企业及其他社会力量通过捐赠、设立基金等方式投入基础研究与应用基础研究。 -/
def norm_89eadd110cc4_9 : Norm := ⟨"市人民政府", "建立多渠道投入机制，加强对基础研究与应用基础研究长期持续的资金投入，鼓励企业及其他社会力量通过捐赠、设立基金等方式投入基础研究与应用基础研究", .require⟩
theorem cases_89eadd110cc4_9 : Cases norm_89eadd110cc4_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当支持县级市、区人民政府根据区域资源禀赋，围绕重大科技成果孵化项目，建立从研发到产业化的区域间共建共享转移机制，共建开发区、产业园区，优化产业链布局。 -/
def norm_89eadd110cc4_21 : Norm := ⟨"市人民政府", "支持县级市、区人民政府根据区域资源禀赋，围绕重大科技成果孵化项目，建立从研发到产业化的区域间共建共享转移机制，共建开发区、产业园区，优化产业链布局", .require⟩
theorem cases_89eadd110cc4_21 : Cases norm_89eadd110cc4_21 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当加快太湖湾科创带建设，健全跨区域统筹协调和联动推进机制，出台专项政策，重点支持布局重大技术创新平台、建设重大科技基础设施、促进科技成果转化和优化创新生态体系，集聚高端创新资源。 -/
def norm_89eadd110cc4_41 : Norm := ⟨"市人民政府", "加快太湖湾科创带建设，健全跨区域统筹协调和联动推进机制，出台专项政策，重点支持布局重大技术创新平台、建设重大科技基础设施、促进科技成果转化和优化创新生态体系，集聚高端创新资源", .require⟩
theorem cases_89eadd110cc4_41 : Cases norm_89eadd110cc4_41 .aligned .opposed := obligation _ _

/- 原文节选　第七十二条　科技行政主管部门应当会同统计部门建立健全科技创新统计制度，定期向社会公布本行政区域内的科技创新主要统计指标，对本地区科技创新发展状况进行监测、分析和评价。 -/
def norm_89eadd110cc4_72 : Norm := ⟨"科技行政主管部门", "会同统计部门建立健全科技创新统计制度，定期向社会公布本行政区域内的科技创新主要统计指标，对本地区科技创新发展状况进行监测、分析和评价", .require⟩
theorem cases_89eadd110cc4_72 : Cases norm_89eadd110cc4_72 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　科技行政主管部门应当会同相关行政管理部门建立完善科研诚信管理、信息共享机制，完善失信行为调查核实、公开公示、惩戒处理等制度，建立科研诚信档案。 -/
def norm_89eadd110cc4_73 : Norm := ⟨"科技行政主管部门", "会同相关行政管理部门建立完善科研诚信管理、信息共享机制，完善失信行为调查核实、公开公示、惩戒处理等制度，建立科研诚信档案", .require⟩
theorem cases_89eadd110cc4_73 : Cases norm_89eadd110cc4_73 .aligned .opposed := obligation _ _

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
-/
/- 原文节选　第四条　市人民政府应当加强对车联网发展促进工作的领导，将车联网发展纳入国民经济和社会发展规划，制定车联网发展促进政策，建立车联网发展议事协调机制，协调解决车联网发展促进工作中的重大问题。 -/
def norm_1449a441bb63_4 : Norm := ⟨"市人民政府", "加强对车联网发展促进工作的领导，将车联网发展纳入国民经济和社会发展规划，制定车联网发展促进政策，建立车联网发展议事协调机制，协调解决车联网发展促进工作中的重大问题", .require⟩
theorem cases_1449a441bb63_4 : Cases norm_1449a441bb63_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　车联网相关行业协会应当加强行业自律，规范市场秩序，促进行业的公平竞争和有序发展。 -/
def norm_1449a441bb63_6 : Norm := ⟨"车联网相关行业协会", "加强行业自律，规范市场秩序，促进行业的公平竞争和有序发展", .require⟩
theorem cases_1449a441bb63_6 : Cases norm_1449a441bb63_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当统筹规划并推进全市车联网基础设施建设。 -/
def norm_1449a441bb63_8 : Norm := ⟨"市人民政府", "统筹规划并推进全市车联网基础设施建设", .require⟩
theorem cases_1449a441bb63_8 : Cases norm_1449a441bb63_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市工业和信息化主管部门应当会同有关部门制定车联网基础设施建设年度计划和智能网联道路建设规范。 -/
def norm_1449a441bb63_9 : Norm := ⟨"市工业和信息化主管部门", "会同有关部门制定车联网基础设施建设年度计划和智能网联道路建设规范", .require⟩
theorem cases_1449a441bb63_9 : Cases norm_1449a441bb63_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当推动完善车联网产业生态，支持智能网联汽车整车及零部件、车载与路侧环境感知、执行与控制、车路协同系统、车载操作系统和自动驾驶软件算法、车联网信息服务与安全以及车联网通信系统等车联网领域产业发展。 -/
def norm_1449a441bb63_30 : Norm := ⟨"市人民政府", "推动完善车联网产业生态，支持智能网联汽车整车及零部件、车载与路侧环境感知、执行与控制、车路协同系统、车载操作系统和自动驾驶软件算法、车联网信息服务与安全以及车联网通信系统等车联网领域产业发展", .require⟩
theorem cases_1449a441bb63_30 : Cases norm_1449a441bb63_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当建立集态势感知、风险预警、应急处置和联动指挥为一体的网络安全支撑平台，推进车联网网络安全监测，开展网络安全威胁、事件的监测预警通报和安全保障服务。 -/
def norm_1449a441bb63_36 : Norm := ⟨"市人民政府", "建立集态势感知、风险预警、应急处置和联动指挥为一体的网络安全支撑平台，推进车联网网络安全监测，开展网络安全威胁、事件的监测预警通报和安全保障服务", .require⟩
theorem cases_1449a441bb63_36 : Cases norm_1449a441bb63_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市工业和信息化主管部门应当会同公安、交通运输等部门按照风险等级划定道路测试与示范应用的路段、区域和时段，实行分级管理，并根据实际需求逐步扩大路段、区域和时段范围。 -/
def norm_1449a441bb63_40 : Norm := ⟨"市工业和信息化主管部门", "会同公安、交通运输等部门按照风险等级划定道路测试与示范应用的路段、区域和时段，实行分级管理，并根据实际需求逐步扩大路段、区域和时段范围", .require⟩
theorem cases_1449a441bb63_40 : Cases norm_1449a441bb63_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市人民政府及其有关部门应当逐步建立健全智能网联汽车运行管理、商业运营、交通执法，以及车联网网络和数据安全、基础设施投资建设运营和维护保养等方面的配套制度，并负责组织实施。 -/
def norm_1449a441bb63_44 : Norm := ⟨"市人民政府及其有关部门", "逐步建立健全智能网联汽车运行管理、商业运营、交通执法，以及车联网网络和数据安全、基础设施投资建设运营和维护保养等方面的配套制度，并负责组织实施", .require⟩
theorem cases_1449a441bb63_44 : Cases norm_1449a441bb63_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市工业和信息化主管部门应当会同市市场监管等部门组织制定车联网相关地方标准，推动地方标准申报为国家标准、行业标准。 -/
def norm_1449a441bb63_48 : Norm := ⟨"市工业和信息化主管部门", "会同市市场监管等部门组织制定车联网相关地方标准，推动地方标准申报为国家标准、行业标准", .require⟩
theorem cases_1449a441bb63_48 : Cases norm_1449a441bb63_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市工业和信息化主管部门应当定期发布车联网发展报告，反映车联网发展指数和态势，引导车联网发展方向。 -/
def norm_1449a441bb63_49 : Norm := ⟨"市工业和信息化主管部门", "定期发布车联网发展报告，反映车联网发展指数和态势，引导车联网发展方向", .require⟩
theorem cases_1449a441bb63_49 : Cases norm_1449a441bb63_49 .aligned .opposed := obligation _ _

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
-/
/- 原文节选　第五条　市自然资源规划部门应当设立全市统一的不动产登记簿和不动产登记信息系统，制定统一的不动产登记规范。 -/
def norm_adf5ac18c003_5 : Norm := ⟨"市自然资源规划部门", "设立全市统一的不动产登记簿和不动产登记信息系统，制定统一的不动产登记规范", .require⟩
theorem cases_adf5ac18c003_5 : Cases norm_adf5ac18c003_5 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　登记机构应当根据不动产登记簿，核发纸质或者电子介质的不动产权属证书或者登记证明。 -/
def norm_adf5ac18c003_16 : Norm := ⟨"登记机构", "根据不动产登记簿，核发纸质或者电子介质的不动产权属证书或者登记证明", .require⟩
theorem cases_adf5ac18c003_16 : Cases norm_adf5ac18c003_16 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　登记机构应当根据法律文书的内容或者法律规定，确定查封登记的有效期限并记载于不动产登记簿。 -/
def norm_adf5ac18c003_56 : Norm := ⟨"登记机构", "根据法律文书的内容或者法律规定，确定查封登记的有效期限并记载于不动产登记簿", .require⟩
theorem cases_adf5ac18c003_56 : Cases norm_adf5ac18c003_56 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　登记机构应当采取建立专门场所等措施保障不动产登记资料及信息的安全。 -/
def norm_adf5ac18c003_60 : Norm := ⟨"登记机构", "采取建立专门场所等措施保障不动产登记资料及信息的安全", .require⟩
theorem cases_adf5ac18c003_60 : Cases norm_adf5ac18c003_60 .aligned .opposed := obligation _ _

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
-/
/- 原文节选　第十二条　产品质量检验机构必须具备相应的检测条件和能力，并按照有关法律、法规的规定经考核合格后，方可承担产品质量检验工作。 -/
def norm_c211ec5f449d_12 : Norm := ⟨"产品质量检验机构", "具备相应的检测条件和能力，并按照有关法律、法规的规定经考核合格后，方可承担产品质量检验工作", .require⟩
theorem cases_c211ec5f449d_12 : Cases norm_c211ec5f449d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　行政执法人员和检验人员必须为当事人保守商业秘密。 -/
def norm_c211ec5f449d_15 : Norm := ⟨"行政执法人员和检验人员", "为当事人保守商业秘密", .require⟩
theorem cases_c211ec5f449d_15 : Cases norm_c211ec5f449d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　新闻单位应当运用舆论工具对产品质量违法行为进行监督，向社会介绍产品质量知识，宣传产品质量监督管理的法律、法规和其他有关规定。 -/
def norm_c211ec5f449d_18 : Norm := ⟨"新闻单位", "运用舆论工具对产品质量违法行为进行监督，向社会介绍产品质量知识，宣传产品质量监督管理的法律、法规和其他有关规定", .require⟩
theorem cases_c211ec5f449d_18 : Cases norm_c211ec5f449d_18 .aligned .opposed := obligation _ _

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
-/
/- 原文节选　第五条　人力资源和社会保障行政部门应当会同总工会、工商业联合会等企业代表组织，建立健全协调劳动关系三方机制，共同研究工资集体协商中的重大问题，加强对企业和职工双方的指导、协调、监督、服务。 -/
def norm_6678eb062d16_5 : Norm := ⟨"人力资源和社会保障行政部门", "会同总工会、工商业联合会等企业代表组织，建立健全协调劳动关系三方机制，共同研究工资集体协商中的重大问题，加强对企业和职工双方的指导、协调、监督、服务", .require⟩
theorem cases_6678eb062d16_5 : Cases norm_6678eb062d16_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　总工会和企业代表组织应当帮助、指导职工和企业建立集体协商机制，依法订立和履行工资协议。 -/
def norm_6678eb062d16_6 : Norm := ⟨"总工会和企业代表组织", "帮助、指导职工和企业建立集体协商机制，依法订立和履行工资协议", .require⟩
theorem cases_6678eb062d16_6 : Cases norm_6678eb062d16_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　企业方协商代表应当积极开展工资集体协商，加强对话和沟通，推进民主管理。 -/
def norm_6678eb062d16_18 : Norm := ⟨"企业方协商代表", "积极开展工资集体协商，加强对话和沟通，推进民主管理", .require⟩
theorem cases_6678eb062d16_18 : Cases norm_6678eb062d16_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　企业应当在工资集体协商开始的五个工作日前如实向职工方代表提供与协商内容相关的信息资料。 -/
def norm_6678eb062d16_21 : Norm := ⟨"企业", "在工资集体协商开始的五个工作日前如实向职工方代表提供与协商内容相关的信息资料", .require⟩
theorem cases_6678eb062d16_21 : Cases norm_6678eb062d16_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　政府相关部门应当积极为平等协商创造条件，推进工资集体协商的开展。 -/
def norm_6678eb062d16_35 : Norm := ⟨"政府相关部门", "积极为平等协商创造条件，推进工资集体协商的开展", .require⟩
theorem cases_6678eb062d16_35 : Cases norm_6678eb062d16_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　各级人民政府应当对在工资集体协商工作中做出突出贡献和显著成绩的地区、单位和个人给予表彰。 -/
def norm_6678eb062d16_39 : Norm := ⟨"各级人民政府", "对在工资集体协商工作中做出突出贡献和显著成绩的地区、单位和个人给予表彰", .require⟩
theorem cases_6678eb062d16_39 : Cases norm_6678eb062d16_39 .aligned .opposed := obligation _ _

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
-/
/- 原文节选　第八条　有关部门应当按照国家和省有关规定，结合营商环境评价结果，以市场主体和社会公众满意度为导向，及时调整和完善优化营商环境行动方案。 -/
def norm_fdb5285a6d90_8 : Norm := ⟨"有关部门", "按照国家和省有关规定，结合营商环境评价结果，以市场主体和社会公众满意度为导向，及时调整和完善优化营商环境行动方案", .require⟩
theorem cases_fdb5285a6d90_8 : Cases norm_fdb5285a6d90_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　有关部门应当深化商事制度改革，简化企业登记办理流程，压缩办理时间。 -/
def norm_fdb5285a6d90_12 : Norm := ⟨"有关部门", "深化商事制度改革，简化企业登记办理流程，压缩办理时间", .require⟩
theorem cases_fdb5285a6d90_12 : Cases norm_fdb5285a6d90_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　有关部门应当按照国家和省有关规定，通过省企业综合服务平台，集中受理市场主体办理营业执照、税务、社会保险、海关等各类注销业务申请，分类处置、同步办理、一次办结。 -/
def norm_fdb5285a6d90_30 : Norm := ⟨"有关部门", "按照国家和省有关规定，通过省企业综合服务平台，集中受理市场主体办理营业执照、税务、社会保险、海关等各类注销业务申请，分类处置、同步办理、一次办结", .require⟩
theorem cases_fdb5285a6d90_30 : Cases norm_fdb5285a6d90_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　地方各级人民政府应当按照国家和省有关规定建立健全覆盖全市的四级政务服务体系，规范建设政务服务场所，推进政务服务事项一窗受理、集成办理，实现受理、审批、办结一站式服务。 -/
def norm_fdb5285a6d90_36 : Norm := ⟨"地方各级人民政府", "按照国家和省有关规定建立健全覆盖全市的四级政务服务体系，规范建设政务服务场所，推进政务服务事项一窗受理、集成办理，实现受理、审批、办结一站式服务", .require⟩
theorem cases_fdb5285a6d90_36 : Cases norm_fdb5285a6d90_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　不动产登记机构应当按照规定优化不动产登记办理流程和压缩不动产登记办理时限，加强与住房城乡建设、税务、公安、民政等部门和社会保险基金管理中心、金融机构等单位的信息共享协作，实施市场主体间不动产交易、缴税、登记一窗受理、并行办理。 -/
def norm_fdb5285a6d90_46 : Norm := ⟨"不动产登记机构", "按照规定优化不动产登记办理流程和压缩不动产登记办理时限，加强与住房城乡建设、税务、公安、民政等部门和社会保险基金管理中心、金融机构等单位的信息共享协作，实施市场主体间不动产交易、缴税、登记一窗受理、并行办理", .require⟩
theorem cases_fdb5285a6d90_46 : Cases norm_fdb5285a6d90_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　税务机关应当按照国家和省有关规定推行相关税费合并申报以及缴纳，精简办税缴费资料和流程，压减纳税次数和缴纳税费时间。 -/
def norm_fdb5285a6d90_47 : Norm := ⟨"税务机关", "按照国家和省有关规定推行相关税费合并申报以及缴纳，精简办税缴费资料和流程，压减纳税次数和缴纳税费时间", .require⟩
theorem cases_fdb5285a6d90_47 : Cases norm_fdb5285a6d90_47 .aligned .opposed := obligation _ _

/- 原文节选　第八十二条　有关部门应当按照“谁执法谁普法”的原则，加强优化营商环境法治宣传工作，探索适合市场主体的法治宣传新模式，引导市场主体合法经营、依法维护自身合法权益。 -/
def norm_fdb5285a6d90_82 : Norm := ⟨"有关部门", "按照“谁执法谁普法”的原则，加强优化营商环境法治宣传工作，探索适合市场主体的法治宣传新模式，引导市场主体合法经营、依法维护自身合法权益", .require⟩
theorem cases_fdb5285a6d90_82 : Cases norm_fdb5285a6d90_82 .aligned .opposed := obligation _ _

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
-/
/- 原文节选　第四条　市人民政府应当加强对低空经济发展工作的领导，将低空经济发展纳入国民经济和社会发展规划，统筹协调全市低空经济发展，加强低空安全监管和服务保障能力建设，建立健全低空安全运行管理体系，研究解决低空经济发展中的重大问题。 -/
def norm_87fabaf35add_4 : Norm := ⟨"市人民政府", "加强对低空经济发展工作的领导，将低空经济发展纳入国民经济和社会发展规划，统筹协调全市低空经济发展，加强低空安全监管和服务保障能力建设，建立健全低空安全运行管理体系，研究解决低空经济发展中的重大问题", .require⟩
theorem cases_87fabaf35add_4 : Cases norm_87fabaf35add_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府及其有关部门应当按照长三角一体化发展等国家战略要求，推进低空飞行基础设施建设、应用场景开放、低空经济产业协同发展等方面的沟通协作。 -/
def norm_87fabaf35add_8 : Norm := ⟨"市人民政府及其有关部门", "按照长三角一体化发展等国家战略要求，推进低空飞行基础设施建设、应用场景开放、低空经济产业协同发展等方面的沟通协作", .require⟩
theorem cases_87fabaf35add_8 : Cases norm_87fabaf35add_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当统筹低空飞行基础设施的规划、建设和运营管理，推动构建本市低空飞行基础设施体系。 -/
def norm_87fabaf35add_9 : Norm := ⟨"市人民政府", "统筹低空飞行基础设施的规划、建设和运营管理，推动构建本市低空飞行基础设施体系", .require⟩
theorem cases_87fabaf35add_9 : Cases norm_87fabaf35add_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市发展改革部门应当会同交通运输、工业和信息化、自然资源规划等部门编制低空飞行基础设施规划，报市人民政府批准后实施。 -/
def norm_87fabaf35add_10 : Norm := ⟨"市发展改革部门", "会同交通运输、工业和信息化、自然资源规划等部门编制低空飞行基础设施规划，报市人民政府批准后实施", .require⟩
theorem cases_87fabaf35add_10 : Cases norm_87fabaf35add_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　行政审批部门应当会同自然资源规划部门，依法将符合条件的航空器起降、货物装卸等低空飞行起降设施建设纳入规划审批简化程序管理。 -/
def norm_87fabaf35add_13 : Norm := ⟨"行政审批部门", "会同自然资源规划部门，依法将符合条件的航空器起降、货物装卸等低空飞行起降设施建设纳入规划审批简化程序管理", .require⟩
theorem cases_87fabaf35add_13 : Cases norm_87fabaf35add_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当组织发展改革、自然资源规划、住房城乡建设、数据等部门，汇聚实景三维、低空空域等数据，构建本市低空数字底座，为低空飞行管理服务提供数字化基础支撑。 -/
def norm_87fabaf35add_15 : Norm := ⟨"市人民政府", "组织发展改革、自然资源规划、住房城乡建设、数据等部门，汇聚实景三维、低空空域等数据，构建本市低空数字底座，为低空飞行管理服务提供数字化基础支撑", .require⟩
theorem cases_87fabaf35add_15 : Cases norm_87fabaf35add_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当依托省低空空域协同管理机制，推动低空空域分类划设、运行管理、飞行保障等工作。 -/
def norm_87fabaf35add_17 : Norm := ⟨"市人民政府", "依托省低空空域协同管理机制，推动低空空域分类划设、运行管理、飞行保障等工作", .require⟩
theorem cases_87fabaf35add_17 : Cases norm_87fabaf35add_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当推动低空公共航路航线的统筹规划和科学设置。 -/
def norm_87fabaf35add_18 : Norm := ⟨"市人民政府", "推动低空公共航路航线的统筹规划和科学设置", .require⟩
theorem cases_87fabaf35add_18 : Cases norm_87fabaf35add_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市交通运输部门应当依托市低空智能网联系统，组织建设全市统一的低空飞行服务平台，与上级低空飞行服务平台进行信息和服务对接。 -/
def norm_87fabaf35add_19 : Norm := ⟨"市交通运输部门", "依托市低空智能网联系统，组织建设全市统一的低空飞行服务平台，与上级低空飞行服务平台进行信息和服务对接", .require⟩
theorem cases_87fabaf35add_19 : Cases norm_87fabaf35add_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　交通运输部门应当稳妥有序推进市内、城际等载人运输航线的运营，推动在重要枢纽港站、核心商务区、重点景区之间和跨江河湖海等低空飞行联程接驳，以及空中通勤、商务出行等低空业态。 -/
def norm_87fabaf35add_24 : Norm := ⟨"交通运输部门", "稳妥有序推进市内、城际等载人运输航线的运营，推动在重要枢纽港站、核心商务区、重点景区之间和跨江河湖海等低空飞行联程接驳，以及空中通勤、商务出行等低空业态", .require⟩
theorem cases_87fabaf35add_24 : Cases norm_87fabaf35add_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　卫生健康部门应当推动低空飞行在医疗救护、医疗配送、医疗转运等领域的应用。 -/
def norm_87fabaf35add_25 : Norm := ⟨"卫生健康部门", "推动低空飞行在医疗救护、医疗配送、医疗转运等领域的应用", .require⟩
theorem cases_87fabaf35add_25 : Cases norm_87fabaf35add_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当根据本市低空经济产业发展水平和禀赋条件，结合全球低空经济技术、产业发展趋势，围绕低空经济核心产业，制定低空经济产业发展规划。 -/
def norm_87fabaf35add_30 : Norm := ⟨"市人民政府", "根据本市低空经济产业发展水平和禀赋条件，结合全球低空经济技术、产业发展趋势，围绕低空经济核心产业，制定低空经济产业发展规划", .require⟩
theorem cases_87fabaf35add_30 : Cases norm_87fabaf35add_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当推动与空中交通管理机构、民用航空管理部门建立健全信息互通、协同配合的低空飞行联合监管、应急处置、安全评估工作机制，协同开展低空飞行安全威胁、事件的监测预警通报和安全保障服务。 -/
def norm_87fabaf35add_45 : Norm := ⟨"市人民政府", "推动与空中交通管理机构、民用航空管理部门建立健全信息互通、协同配合的低空飞行联合监管、应急处置、安全评估工作机制，协同开展低空飞行安全威胁、事件的监测预警通报和安全保障服务", .require⟩
theorem cases_87fabaf35add_45 : Cases norm_87fabaf35add_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　公安机关应当根据公布的管制空域具体范围，对低空航空器在管制空域及其周边飞行时实施分级管控，采取预警、警告、限制飞行等措施。 -/
def norm_87fabaf35add_50 : Norm := ⟨"公安机关", "根据公布的管制空域具体范围，对低空航空器在管制空域及其周边飞行时实施分级管控，采取预警、警告、限制飞行等措施", .require⟩
theorem cases_87fabaf35add_50 : Cases norm_87fabaf35add_50 .aligned .opposed := obligation _ _

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
-/
/- 原文节选　第十八条　本市各级人民政府应当加强农村供水设施改造工作，编制农村供水设施改造计划并组织实施。 -/
def norm_6c0c2b241c1d_18 : Norm := ⟨"本市各级人民政府", "加强农村供水设施改造工作，编制农村供水设施改造计划并组织实施", .require⟩
theorem cases_6c0c2b241c1d_18 : Cases norm_6c0c2b241c1d_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　供水企业应当建立、健全水质检测制度，按照相关的技术标准和规范对水源水、出厂水、管网水等进行水质检测，并每月向市、县级市供水行政主管部门报告检测结果。 -/
def norm_6c0c2b241c1d_23 : Norm := ⟨"供水企业", "建立、健全水质检测制度，按照相关的技术标准和规范对水源水、出厂水、管网水等进行水质检测，并每月向市、县级市供水行政主管部门报告检测结果", .require⟩
theorem cases_6c0c2b241c1d_23 : Cases norm_6c0c2b241c1d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　二次供水设施管理者应当加强对供水设施的管理，定期对水质进行检测，每半年至少一次对供水设施进行清洗、消毒，确保二次供水的水质符合国家生活饮用水卫生标准。 -/
def norm_6c0c2b241c1d_24 : Norm := ⟨"二次供水设施管理者", "加强对供水设施的管理，定期对水质进行检测，每半年至少一次对供水设施进行清洗、消毒，确保二次供水的水质符合国家生活饮用水卫生标准", .require⟩
theorem cases_6c0c2b241c1d_24 : Cases norm_6c0c2b241c1d_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　供水企业应当按照国家或者地方有关水质、水压的标准和规范向用户供水。 -/
def norm_6c0c2b241c1d_33 : Norm := ⟨"供水企业", "按照国家或者地方有关水质、水压的标准和规范向用户供水", .require⟩
theorem cases_6c0c2b241c1d_33 : Cases norm_6c0c2b241c1d_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　供水企业应当制定各类突发事件和公共安全事故应急预案，建立应急救援组织，配备救援器材设备，并定期组织演练。 -/
def norm_6c0c2b241c1d_39 : Norm := ⟨"供水企业", "制定各类突发事件和公共安全事故应急预案，建立应急救援组织，配备救援器材设备，并定期组织演练", .require⟩
theorem cases_6c0c2b241c1d_39 : Cases norm_6c0c2b241c1d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　供水行政主管部门应当建立健全节水统计制度。 -/
def norm_6c0c2b241c1d_49 : Norm := ⟨"供水行政主管部门", "建立健全节水统计制度", .require⟩
theorem cases_6c0c2b241c1d_49 : Cases norm_6c0c2b241c1d_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　供水企业应当加强生产工艺水的回收利用和供水管网的维护管理，避免水资源的浪费。 -/
def norm_6c0c2b241c1d_54 : Norm := ⟨"供水企业", "加强生产工艺水的回收利用和供水管网的维护管理，避免水资源的浪费", .require⟩
theorem cases_6c0c2b241c1d_54 : Cases norm_6c0c2b241c1d_54 .aligned .opposed := obligation _ _

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
-/
/- 原文节选　第三十八条　人力资源社会保障部门应当建立和完善人才引进服务机制，加强人力资源和用工信息网络建设，为中小企业提供服务。 -/
def norm_f3e718aa6b43_38 : Norm := ⟨"人力资源社会保障部门", "建立和完善人才引进服务机制，加强人力资源和用工信息网络建设，为中小企业提供服务", .require⟩
theorem cases_f3e718aa6b43_38 : Cases norm_f3e718aa6b43_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　统计部门应当会同有关部门定期发布对中小企业的分类统计、监测、分析等信息，准确反映中小企业发展运行情况。 -/
def norm_f3e718aa6b43_42 : Norm := ⟨"统计部门", "会同有关部门定期发布对中小企业的分类统计、监测、分析等信息，准确反映中小企业发展运行情况", .require⟩
theorem cases_f3e718aa6b43_42 : Cases norm_f3e718aa6b43_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　各级人民政府和有关部门应当通过购买服务、资助或者奖励等方式，鼓励各类社会组织、社会服务机构为中小企业提供优惠服务。 -/
def norm_f3e718aa6b43_43 : Norm := ⟨"各级人民政府和有关部门", "通过购买服务、资助或者奖励等方式，鼓励各类社会组织、社会服务机构为中小企业提供优惠服务", .require⟩
theorem cases_f3e718aa6b43_43 : Cases norm_f3e718aa6b43_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　各级人民政府应当营造企业家健康成长的环境，依法保护中小企业及其出资人财产权、经营自主权、经营场所使用权、公平竞争与交易权等合法权益。 -/
def norm_f3e718aa6b43_44 : Norm := ⟨"各级人民政府", "营造企业家健康成长的环境，依法保护中小企业及其出资人财产权、经营自主权、经营场所使用权、公平竞争与交易权等合法权益", .require⟩
theorem cases_f3e718aa6b43_44 : Cases norm_f3e718aa6b43_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　中小企业的有关行业组织应当依法维护会员的合法权益，反映会员诉求，加强自律管理，为中小企业创新创业、开拓市场等提供服务。 -/
def norm_f3e718aa6b43_45 : Norm := ⟨"中小企业的有关行业组织", "依法维护会员的合法权益，反映会员诉求，加强自律管理，为中小企业创新创业、开拓市场等提供服务", .require⟩
theorem cases_f3e718aa6b43_45 : Cases norm_f3e718aa6b43_45 .aligned .opposed := obligation _ _

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
-/
/- 原文节选　第四条　各级人民政府应当扶持和促进行业协会的发展，依照法律、法规和本条例的规定，支持行业协会自主办会，保障行业协会独立开展工作。 -/
def norm_67a330f6da48_4 : Norm := ⟨"各级人民政府", "扶持和促进行业协会的发展，依照法律、法规和本条例的规定，支持行业协会自主办会，保障行业协会独立开展工作", .require⟩
theorem cases_67a330f6da48_4 : Cases norm_67a330f6da48_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　设立行业协会应当制定行业协会章程。 -/
def norm_67a330f6da48_6 : Norm := ⟨"设立行业协会", "制定行业协会章程", .require⟩
theorem cases_67a330f6da48_6 : Cases norm_67a330f6da48_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当推进职能转变，将适宜由行业协会承接的行业管理与协调、社会事务服务与管理、技术和市场服务等职能或者事项转移或者委托给具备条件的行业协会。 -/
def norm_67a330f6da48_15 : Norm := ⟨"各级人民政府", "推进职能转变，将适宜由行业协会承接的行业管理与协调、社会事务服务与管理、技术和市场服务等职能或者事项转移或者委托给具备条件的行业协会", .require⟩
theorem cases_67a330f6da48_15 : Cases norm_67a330f6da48_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　政府有关工作部门应当为行业协会提供行业信息和咨询，并向上级机关反映行业的要求。 -/
def norm_67a330f6da48_16 : Norm := ⟨"政府有关工作部门", "为行业协会提供行业信息和咨询，并向上级机关反映行业的要求", .require⟩
theorem cases_67a330f6da48_16 : Cases norm_67a330f6da48_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当编制向行业协会等社会组织购买公共服务目录，明确政府购买服务的种类、性质和内容，向社会公布，并适时调整。 -/
def norm_67a330f6da48_18 : Norm := ⟨"各级人民政府", "编制向行业协会等社会组织购买公共服务目录，明确政府购买服务的种类、性质和内容，向社会公布，并适时调整", .require⟩
theorem cases_67a330f6da48_18 : Cases norm_67a330f6da48_18 .aligned .opposed := obligation _ _

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
-/
/- 原文节选　第十五条　任何单位和个人不得擅自拆除、迁移、占用公共交通设施。 -/
def norm_2d1b19d5a5cd_15 : Norm := ⟨"任何单位和个人", "擅自拆除、迁移、占用公共交通设施", .forbid⟩
theorem cases_2d1b19d5a5cd_15 : Cases norm_2d1b19d5a5cd_15 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　市交通运输行政主管部门应当加强公共汽车运营的管理、指导和监督，会同相关部门制定公共汽车运营服务规范和乘车守则，并向社会公布。 -/
def norm_2d1b19d5a5cd_17 : Norm := ⟨"市交通运输行政主管部门", "加强公共汽车运营的管理、指导和监督，会同相关部门制定公共汽车运营服务规范和乘车守则，并向社会公布", .require⟩
theorem cases_2d1b19d5a5cd_17 : Cases norm_2d1b19d5a5cd_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　公共汽车经营企业应当按照公共汽车线路经营权许可决定明确的线路走向、站点、时间和班次运营。 -/
def norm_2d1b19d5a5cd_23 : Norm := ⟨"公共汽车经营企业", "按照公共汽车线路经营权许可决定明确的线路走向、站点、时间和班次运营", .require⟩
theorem cases_2d1b19d5a5cd_23 : Cases norm_2d1b19d5a5cd_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　公共交通卡经营企业应当为设备使用者提供技术培训和设备维护服务，提供卡内余额和消费信息查询、自助充值等服务，实现公共交通卡记名挂失功能，及时向道路运输管理机构以及相关部门提供所需的信息和数据。 -/
def norm_2d1b19d5a5cd_34 : Norm := ⟨"公共交通卡经营企业", "为设备使用者提供技术培训和设备维护服务，提供卡内余额和消费信息查询、自助充值等服务，实现公共交通卡记名挂失功能，及时向道路运输管理机构以及相关部门提供所需的信息和数据", .require⟩
theorem cases_2d1b19d5a5cd_34 : Cases norm_2d1b19d5a5cd_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市价格部门应当会同交通运输等部门根据服务质量、运营距离、营运成本等因素，合理确定公共交通多层次、差别化的票价体系。 -/
def norm_2d1b19d5a5cd_46 : Norm := ⟨"市价格部门", "会同交通运输等部门根据服务质量、运营距离、营运成本等因素，合理确定公共交通多层次、差别化的票价体系", .require⟩
theorem cases_2d1b19d5a5cd_46 : Cases norm_2d1b19d5a5cd_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　公共交通经营企业应当结合岗位劳动强度和技术要求，建立从业人员工资收入正常调整机制，为从业人员缴纳社会保险费，保障从业人员法定休息权利。 -/
def norm_2d1b19d5a5cd_49 : Norm := ⟨"公共交通经营企业", "结合岗位劳动强度和技术要求，建立从业人员工资收入正常调整机制，为从业人员缴纳社会保险费，保障从业人员法定休息权利", .require⟩
theorem cases_2d1b19d5a5cd_49 : Cases norm_2d1b19d5a5cd_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　交通运输行政主管部门应当对公共交通运营服务状况定期组织评议，并向社会公布评议结果。 -/
def norm_2d1b19d5a5cd_52 : Norm := ⟨"交通运输行政主管部门", "对公共交通运营服务状况定期组织评议，并向社会公布评议结果", .require⟩
theorem cases_2d1b19d5a5cd_52 : Cases norm_2d1b19d5a5cd_52 .aligned .opposed := obligation _ _

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
-/
/- 原文节选　第十条　交通运输主管部门应当制定公路突发事件应急预案，报本级人民政府批准后实施。 -/
def norm_583625fa1c80_10 : Norm := ⟨"交通运输主管部门", "制定公路突发事件应急预案，报本级人民政府批准后实施", .require⟩
theorem cases_583625fa1c80_10 : Cases norm_583625fa1c80_10 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　交通运输主管部门应当按照国家和省有关规定，建立健全公路重要节点、路段运行监测系统，做好公路路网监测、调度、应急处置、出行服务等路网运行管理工作。 -/
def norm_583625fa1c80_48 : Norm := ⟨"交通运输主管部门", "按照国家和省有关规定，建立健全公路重要节点、路段运行监测系统，做好公路路网监测、调度、应急处置、出行服务等路网运行管理工作", .require⟩
theorem cases_583625fa1c80_48 : Cases norm_583625fa1c80_48 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　交通运输主管部门应当会同公安等部门按照公路超限超载运输治理信用管理制度的规定，依法对有关单位和个人实施信用管理。 -/
def norm_583625fa1c80_60 : Norm := ⟨"交通运输主管部门", "会同公安等部门按照公路超限超载运输治理信用管理制度的规定，依法对有关单位和个人实施信用管理", .require⟩
theorem cases_583625fa1c80_60 : Cases norm_583625fa1c80_60 .aligned .opposed := obligation _ _

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
-/
/- 原文节选　第三十六条　养犬行业协会应当强化行业自律，规范养犬行为，协助做好养犬管理工作。 -/
def norm_5109e43796b2_36 : Norm := ⟨"养犬行业协会", "强化行业自律，规范养犬行为，协助做好养犬管理工作", .require⟩
theorem cases_5109e43796b2_36 : Cases norm_5109e43796b2_36 .aligned .opposed := obligation _ _

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
-/
/- 原文节选　第七条　出租汽车经营者及其从业人员应当依法经营、文明服务。 -/
def norm_75b813b18933_7 : Norm := ⟨"出租汽车经营者及其从业人员", "依法经营、文明服务", .require⟩
theorem cases_75b813b18933_7 : Cases norm_75b813b18933_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　交通行政管理部门应当会同建设、规划、公安等部门在机场、车站、码头、旅游景点等公共场所规划、设置免费的客运出租汽车停车候客站点。 -/
def norm_75b813b18933_25 : Norm := ⟨"交通行政管理部门", "会同建设、规划、公安等部门在机场、车站、码头、旅游景点等公共场所规划、设置免费的客运出租汽车停车候客站点", .require⟩
theorem cases_75b813b18933_25 : Cases norm_75b813b18933_25 .aligned .opposed := obligation _ _

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
-/
/- 原文节选　第三十四条　常务委员会应当组织市人民代表大会代表参与法规草案征求意见活动。 -/
def norm_277a9dd402aa_34 : Norm := ⟨"常务委员会", "组织市人民代表大会代表参与法规草案征求意见活动", .require⟩
theorem cases_277a9dd402aa_34 : Cases norm_277a9dd402aa_34 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　常务委员会应当健全公众意见采纳情况反馈机制，地方性法规经江苏省人民代表大会常务委员会批准后，将公众意见采纳情况以书面回复、网上公布等方式进行反馈。 -/
def norm_277a9dd402aa_57 : Norm := ⟨"常务委员会", "健全公众意见采纳情况反馈机制，地方性法规经江苏省人民代表大会常务委员会批准后，将公众意见采纳情况以书面回复、网上公布等方式进行反馈", .require⟩
theorem cases_277a9dd402aa_57 : Cases norm_277a9dd402aa_57 .aligned .opposed := obligation _ _

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
-/
/- 原文节选　第六条　村（居）民委员会应当依法配合和支持和美乡村工作，维护村（居）民的合法权益。 -/
def norm_11cef00b7965_6 : Norm := ⟨"村（居）民委员会", "依法配合和支持和美乡村工作，维护村（居）民的合法权益", .require⟩
theorem cases_11cef00b7965_6 : Cases norm_11cef00b7965_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及有关部门应当采取多种形式，广泛宣传和美乡村相关法律、法规和政策。 -/
def norm_11cef00b7965_7 : Norm := ⟨"各级人民政府及有关部门", "采取多种形式，广泛宣传和美乡村相关法律、法规和政策", .require⟩
theorem cases_11cef00b7965_7 : Cases norm_11cef00b7965_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当组织农业农村等部门结合地方自然风貌、特色产业、人文历史、交通廓线等编制农业农村专项规划。 -/
def norm_11cef00b7965_11 : Norm := ⟨"市人民政府", "组织农业农村等部门结合地方自然风貌、特色产业、人文历史、交通廓线等编制农业农村专项规划", .require⟩
theorem cases_11cef00b7965_11 : Cases norm_11cef00b7965_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　住房城乡建设部门应当牵头做好国家、省级传统村落的推荐申报工作。 -/
def norm_11cef00b7965_14 : Norm := ⟨"住房城乡建设部门", "牵头做好国家、省级传统村落的推荐申报工作", .require⟩
theorem cases_11cef00b7965_14 : Cases norm_11cef00b7965_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当加强历史文化名村、传统村落保护，维护历史文化名村、传统村落的历史风貌，促进历史文化名村、传统村落的发展。 -/
def norm_11cef00b7965_16 : Norm := ⟨"各级人民政府", "加强历史文化名村、传统村落保护，维护历史文化名村、传统村落的历史风貌，促进历史文化名村、传统村落的发展", .require⟩
theorem cases_11cef00b7965_16 : Cases norm_11cef00b7965_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当加强农村生态保护与污染防治，持续推进山水林田湖草一体化保护和系统治理，加强国土空间生态保护和修复，建立健全源头治理和末端治理机制，推行绿色低碳生产生活方式，促进人与自然和谐共生。 -/
def norm_11cef00b7965_17 : Norm := ⟨"各级人民政府", "加强农村生态保护与污染防治，持续推进山水林田湖草一体化保护和系统治理，加强国土空间生态保护和修复，建立健全源头治理和末端治理机制，推行绿色低碳生产生活方式，促进人与自然和谐共生", .require⟩
theorem cases_11cef00b7965_17 : Cases norm_11cef00b7965_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当持续推进农村人居环境整治提升，开展农村垃圾、污水、河塘整治，实现厕所净化、道路优化、路灯亮化、村庄绿化，并建立管理长效化制度。 -/
def norm_11cef00b7965_18 : Norm := ⟨"各级人民政府", "持续推进农村人居环境整治提升，开展农村垃圾、污水、河塘整治，实现厕所净化、道路优化、路灯亮化、村庄绿化，并建立管理长效化制度", .require⟩
theorem cases_11cef00b7965_18 : Cases norm_11cef00b7965_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当依法有序开展乡村公共空间治理，开展乡村公共资源本底调查，厘清权属并规范管理，优化乡村山水、田园、村落等空间要素，提高公共空间利用效率。 -/
def norm_11cef00b7965_19 : Norm := ⟨"各级人民政府", "依法有序开展乡村公共空间治理，开展乡村公共资源本底调查，厘清权属并规范管理，优化乡村山水、田园、村落等空间要素，提高公共空间利用效率", .require⟩
theorem cases_11cef00b7965_19 : Cases norm_11cef00b7965_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当深化美丽幸福河湖建设，全面落实河长制，推进农村河道综合整治，建立健全农村河道轮浚等机制，加强农村水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复，改善农村水环境。 -/
def norm_11cef00b7965_22 : Norm := ⟨"各级人民政府", "深化美丽幸福河湖建设，全面落实河长制，推进农村河道综合整治，建立健全农村河道轮浚等机制，加强农村水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复，改善农村水环境", .require⟩
theorem cases_11cef00b7965_22 : Cases norm_11cef00b7965_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当加强村庄片林、道路林网、水系林网、农田林网建设，推进村旁、路旁、水旁、宅旁绿化，开展村庄小微公园、小微湿地和公共绿地建设。 -/
def norm_11cef00b7965_26 : Norm := ⟨"各级人民政府", "加强村庄片林、道路林网、水系林网、农田林网建设，推进村旁、路旁、水旁、宅旁绿化，开展村庄小微公园、小微湿地和公共绿地建设", .require⟩
theorem cases_11cef00b7965_26 : Cases norm_11cef00b7965_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当整区域推进高标准农田建设，开展田容田貌整治，规范农业废弃物管理，优化农田生态环境。 -/
def norm_11cef00b7965_27 : Norm := ⟨"各级人民政府", "整区域推进高标准农田建设，开展田容田貌整治，规范农业废弃物管理，优化农田生态环境", .require⟩
theorem cases_11cef00b7965_27 : Cases norm_11cef00b7965_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当统筹推进现代美丽农居建设，改善农村住房条件。 -/
def norm_11cef00b7965_28 : Norm := ⟨"各级人民政府", "统筹推进现代美丽农居建设，改善农村住房条件", .require⟩
theorem cases_11cef00b7965_28 : Cases norm_11cef00b7965_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当以普惠性、基础性、兜底性民生建设为重点，加强农村基础设施和公共服务体系建设，改善和提高农村生活条件。 -/
def norm_11cef00b7965_29 : Norm := ⟨"各级人民政府", "以普惠性、基础性、兜底性民生建设为重点，加强农村基础设施和公共服务体系建设，改善和提高农村生活条件", .require⟩
theorem cases_11cef00b7965_29 : Cases norm_11cef00b7965_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当加强农村供水设施改造，编制农村供水设施改造计划并组织实施，推进供水管网向农村地区全覆盖，构建同网、同质、同服务的城乡供水一体化体系。 -/
def norm_11cef00b7965_31 : Norm := ⟨"各级人民政府", "加强农村供水设施改造，编制农村供水设施改造计划并组织实施，推进供水管网向农村地区全覆盖，构建同网、同质、同服务的城乡供水一体化体系", .require⟩
theorem cases_11cef00b7965_31 : Cases norm_11cef00b7965_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当完善社会保障体系，加强对农村留守妇女儿童、老年人以及残疾人、困境儿童等群体的关爱服务。 -/
def norm_11cef00b7965_35 : Norm := ⟨"各级人民政府", "完善社会保障体系，加强对农村留守妇女儿童、老年人以及残疾人、困境儿童等群体的关爱服务", .require⟩
theorem cases_11cef00b7965_35 : Cases norm_11cef00b7965_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当优先推进公益性骨灰堂以及节地生态安葬项目的建设，统筹安排公益性公墓建设项目，鼓励将农村散坟迁至公益性公墓、骨灰堂或者节地生态安葬地。 -/
def norm_11cef00b7965_37 : Norm := ⟨"各级人民政府", "优先推进公益性骨灰堂以及节地生态安葬项目的建设，统筹安排公益性公墓建设项目，鼓励将农村散坟迁至公益性公墓、骨灰堂或者节地生态安葬地", .require⟩
theorem cases_11cef00b7965_37 : Cases norm_11cef00b7965_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级人民政府应当建立健全农村突发事件联动工作体系，加强农村应急管理基础能力建设，开展防汛防台、交通、燃气、消防、经营性自建房、危旧农房等重点领域安全风险隐患排查治理。 -/
def norm_11cef00b7965_38 : Norm := ⟨"各级人民政府", "建立健全农村突发事件联动工作体系，加强农村应急管理基础能力建设，开展防汛防台、交通、燃气、消防、经营性自建房、危旧农房等重点领域安全风险隐患排查治理", .require⟩
theorem cases_11cef00b7965_38 : Cases norm_11cef00b7965_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　各级人民政府应当建立政府主导、多方参与、市场运作的农村公共基础设施管护机制，编制管护责任清单，明晰管护主体和责任，明确管护标准和规范，并予以公示。 -/
def norm_11cef00b7965_39 : Norm := ⟨"各级人民政府", "建立政府主导、多方参与、市场运作的农村公共基础设施管护机制，编制管护责任清单，明晰管护主体和责任，明确管护标准和规范，并予以公示", .require⟩
theorem cases_11cef00b7965_39 : Cases norm_11cef00b7965_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　各级人民政府应当坚持社会主义核心价值观，建立完善社会公德、职业道德、家庭美德、个人品德多维度道德教育体系，加强农村精神文明和农民思想道德建设。 -/
def norm_11cef00b7965_43 : Norm := ⟨"各级人民政府", "坚持社会主义核心价值观，建立完善社会公德、职业道德、家庭美德、个人品德多维度道德教育体系，加强农村精神文明和农民思想道德建设", .require⟩
theorem cases_11cef00b7965_43 : Cases norm_11cef00b7965_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　各级人民政府应当坚持和发展新时代“枫桥经验”，构建完善有机衔接、协调联动、高效便捷的矛盾纠纷多元化解体系，全面加强矛盾纠纷化解平台、制度机制和队伍能力等建设，引导社会力量参与矛盾纠纷化解，推动矛盾纠纷源头预防、前端化解、实质解纷。 -/
def norm_11cef00b7965_45 : Norm := ⟨"各级人民政府", "坚持和发展新时代“枫桥经验”，构建完善有机衔接、协调联动、高效便捷的矛盾纠纷多元化解体系，全面加强矛盾纠纷化解平台、制度机制和队伍能力等建设，引导社会力量参与矛盾纠纷化解，推动矛盾纠纷源头预防、前端化解、实质解纷", .require⟩
theorem cases_11cef00b7965_45 : Cases norm_11cef00b7965_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　各级人民政府应当加强新时代文明实践载体建设，按照国家和省有关规定开展文明村镇、文明家庭等群众性精神文明创建活动。 -/
def norm_11cef00b7965_48 : Norm := ⟨"各级人民政府", "加强新时代文明实践载体建设，按照国家和省有关规定开展文明村镇、文明家庭等群众性精神文明创建活动", .require⟩
theorem cases_11cef00b7965_48 : Cases norm_11cef00b7965_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　各级人民政府应当健全乡村公共文化体育设施网络和服务运行机制，因地制宜建设文化广场、健身广场、乡村戏台、非物质文化遗产传习场所等主题功能空间，加大农村文化体育设施建设和资源配送力度，丰富乡村文化体育生活。 -/
def norm_11cef00b7965_49 : Norm := ⟨"各级人民政府", "健全乡村公共文化体育设施网络和服务运行机制，因地制宜建设文化广场、健身广场、乡村戏台、非物质文化遗产传习场所等主题功能空间，加大农村文化体育设施建设和资源配送力度，丰富乡村文化体育生活", .require⟩
theorem cases_11cef00b7965_49 : Cases norm_11cef00b7965_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　各级人民政府应当依法保护农业文化遗产和非物质文化遗产，加强对农业文化遗产的挖掘、传承和利用，支持开展当地戏曲、节庆、民俗、传统技艺等非物质文化遗产的普查以及相关资料和实物收集整理，支持开展农民丰收节等形式多样的节日民俗活动，传承和发展特色乡村文化。 -/
def norm_11cef00b7965_50 : Norm := ⟨"各级人民政府", "依法保护农业文化遗产和非物质文化遗产，加强对农业文化遗产的挖掘、传承和利用，支持开展当地戏曲、节庆、民俗、传统技艺等非物质文化遗产的普查以及相关资料和实物收集整理，支持开展农民丰收节等形式多样的节日民俗活动，传承和发展特色乡村文化", .require⟩
theorem cases_11cef00b7965_50 : Cases norm_11cef00b7965_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　各级人民政府应当按照规定统筹各种资金渠道支持和美乡村建设和管理，确保投入力度不断增强，总量持续增加。 -/
def norm_11cef00b7965_53 : Norm := ⟨"各级人民政府", "按照规定统筹各种资金渠道支持和美乡村建设和管理，确保投入力度不断增强，总量持续增加", .require⟩
theorem cases_11cef00b7965_53 : Cases norm_11cef00b7965_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　各级人民政府应当加强粮食生产和粮食安全工作，优化农村产业结构，支持发展农业主导产业和特色项目，做优做强农业产业链，因地制宜发展田园综合体。 -/
def norm_11cef00b7965_57 : Norm := ⟨"各级人民政府", "加强粮食生产和粮食安全工作，优化农村产业结构，支持发展农业主导产业和特色项目，做优做强农业产业链，因地制宜发展田园综合体", .require⟩
theorem cases_11cef00b7965_57 : Cases norm_11cef00b7965_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　各级人民政府应当将和美乡村工作情况纳入乡村振兴年度考核，将考核结果作为相关单位及其负责人综合考核评价的重要内容。 -/
def norm_11cef00b7965_62 : Norm := ⟨"各级人民政府", "将和美乡村工作情况纳入乡村振兴年度考核，将考核结果作为相关单位及其负责人综合考核评价的重要内容", .require⟩
theorem cases_11cef00b7965_62 : Cases norm_11cef00b7965_62 .aligned .opposed := obligation _ _

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
-/
/- 原文节选　第三十六条　地名主管部门应当根据地名档案管理有关规定，加强地名档案管理工作，建立、完善地名档案。 -/
def norm_38bfce2b8504_36 : Norm := ⟨"地名主管部门", "根据地名档案管理有关规定，加强地名档案管理工作，建立、完善地名档案", .require⟩
theorem cases_38bfce2b8504_36 : Cases norm_38bfce2b8504_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　有关部门应当加强本系统标准地名出版物的编纂和发行，配合地名主管部门共同做好标准地名服务工作。 -/
def norm_38bfce2b8504_38 : Norm := ⟨"有关部门", "加强本系统标准地名出版物的编纂和发行，配合地名主管部门共同做好标准地名服务工作", .require⟩
theorem cases_38bfce2b8504_38 : Cases norm_38bfce2b8504_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　地名主管部门应当加强历史地名普查和资料收集、记录、统计等工作，建立历史地名档案。 -/
def norm_38bfce2b8504_49 : Norm := ⟨"地名主管部门", "加强历史地名普查和资料收集、记录、统计等工作，建立历史地名档案", .require⟩
theorem cases_38bfce2b8504_49 : Cases norm_38bfce2b8504_49 .aligned .opposed := obligation _ _

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
-/
/- 原文节选　第四条　各级人民政府应当加强对城市照明工作的领导，确保资金投入、专款专用，保障城市照明工作健康发展。 -/
def norm_40e31bcb6950_4 : Norm := ⟨"各级人民政府", "加强对城市照明工作的领导，确保资金投入、专款专用，保障城市照明工作健康发展", .require⟩
theorem cases_40e31bcb6950_4 : Cases norm_40e31bcb6950_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　城市照明设施的建设单位应当依法办理工程质量监督手续。 -/
def norm_40e31bcb6950_17 : Norm := ⟨"城市照明设施的建设单位", "依法办理工程质量监督手续", .require⟩
theorem cases_40e31bcb6950_17 : Cases norm_40e31bcb6950_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市照明行政主管部门应当按照职责分工，建立健全规章制度，加强城市照明设施监管和故障处理监督检查，保证城市照明设施完好和正常运行。 -/
def norm_40e31bcb6950_20 : Norm := ⟨"城市照明行政主管部门", "按照职责分工，建立健全规章制度，加强城市照明设施监管和故障处理监督检查，保证城市照明设施完好和正常运行", .require⟩
theorem cases_40e31bcb6950_20 : Cases norm_40e31bcb6950_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市照明设施维护单位应当严格执行城市照明设施维护技术规范，及时排除城市照明设施隐患、故障，保障城市照明设施安全、正常运行。 -/
def norm_40e31bcb6950_23 : Norm := ⟨"城市照明设施维护单位", "严格执行城市照明设施维护技术规范，及时排除城市照明设施隐患、故障，保障城市照明设施安全、正常运行", .require⟩
theorem cases_40e31bcb6950_23 : Cases norm_40e31bcb6950_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城市照明行政主管部门应当依据城市照明专项规划开展能源节约工作，制定城市照明节能计划和节能技术措施，优先发展和建设功能照明，严格控制公用设施和大型建筑物装饰性景观照明亮度和能耗。 -/
def norm_40e31bcb6950_33 : Norm := ⟨"城市照明行政主管部门", "依据城市照明专项规划开展能源节约工作，制定城市照明节能计划和节能技术措施，优先发展和建设功能照明，严格控制公用设施和大型建筑物装饰性景观照明亮度和能耗", .require⟩
theorem cases_40e31bcb6950_33 : Cases norm_40e31bcb6950_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市照明行政主管部门应当开展城市照明节能宣传、教育、培训等工作，提高城市照明节能水平。 -/
def norm_40e31bcb6950_34 : Norm := ⟨"城市照明行政主管部门", "开展城市照明节能宣传、教育、培训等工作，提高城市照明节能水平", .require⟩
theorem cases_40e31bcb6950_34 : Cases norm_40e31bcb6950_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城市照明管理机构应当建立和完善分区、分时、分级的照明节能控制措施，按照平时、一般节假日、重大节庆活动建立景观照明三级控制模式。 -/
def norm_40e31bcb6950_38 : Norm := ⟨"城市照明管理机构", "建立和完善分区、分时、分级的照明节能控制措施，按照平时、一般节假日、重大节庆活动建立景观照明三级控制模式", .require⟩
theorem cases_40e31bcb6950_38 : Cases norm_40e31bcb6950_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　城市照明行政主管部门应当建立城市照明能耗考核和节能奖惩制度，定期对城市照明能耗等情况进行监督、检查和考核。 -/
def norm_40e31bcb6950_40 : Norm := ⟨"城市照明行政主管部门", "建立城市照明能耗考核和节能奖惩制度，定期对城市照明能耗等情况进行监督、检查和考核", .require⟩
theorem cases_40e31bcb6950_40 : Cases norm_40e31bcb6950_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市城市照明行政主管部门应当根据国家、省城市绿色照明评价方法和标准，定期组织开展绿色照明评价工作。 -/
def norm_40e31bcb6950_41 : Norm := ⟨"市城市照明行政主管部门", "根据国家、省城市绿色照明评价方法和标准，定期组织开展绿色照明评价工作", .require⟩
theorem cases_40e31bcb6950_41 : Cases norm_40e31bcb6950_41 .aligned .opposed := obligation _ _

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
-/
/- 原文节选　第五条　各级人民政府应当把城市绿化建设纳入国民经济和社会发展计划，并统筹安排城市绿化建设和管理养护资金。 -/
def norm_de93a6ce8d7a_5 : Norm := ⟨"各级人民政府", "把城市绿化建设纳入国民经济和社会发展计划，并统筹安排城市绿化建设和管理养护资金", .require⟩
theorem cases_de93a6ce8d7a_5 : Cases norm_de93a6ce8d7a_5 .aligned .opposed := obligation _ _

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
-/
/- 原文节选　第十三条　市政行政主管部门应当定期组织城市道路的检测和普查，并按照城市道路的等级、数量及养护、维修定额，编制所管理的城市道路的年度养护、维修计划和经费预算，经会同有关部门综合平衡后，合理安排使用城市道路年度养护、维修资金。 -/
def norm_c208b48f7dc5_13 : Norm := ⟨"市政行政主管部门", "定期组织城市道路的检测和普查，并按照城市道路的等级、数量及养护、维修定额，编制所管理的城市道路的年度养护、维修计划和经费预算，经会同有关部门综合平衡后，合理安排使用城市道路年度养护、维修资金", .require⟩
theorem cases_c208b48f7dc5_13 : Cases norm_c208b48f7dc5_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市政行政主管部门应当加强对城市道路养护、维修作业单位的考核和监督，并按照城市道路养护、维修技术标准，及时对城市道路的养护、维修质量进行监管。 -/
def norm_c208b48f7dc5_15 : Norm := ⟨"市政行政主管部门", "加强对城市道路养护、维修作业单位的考核和监督，并按照城市道路养护、维修技术标准，及时对城市道路的养护、维修质量进行监管", .require⟩
theorem cases_c208b48f7dc5_15 : Cases norm_c208b48f7dc5_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市政行政主管部门应当根据不同结构、不同类型的城市桥梁、隧道专业技术论证数据，划定城市桥梁、隧道安全保护区域的实际范围，并向社会公布。 -/
def norm_c208b48f7dc5_35 : Norm := ⟨"市政行政主管部门", "根据不同结构、不同类型的城市桥梁、隧道专业技术论证数据，划定城市桥梁、隧道安全保护区域的实际范围，并向社会公布", .require⟩
theorem cases_c208b48f7dc5_35 : Cases norm_c208b48f7dc5_35 .aligned .opposed := obligation _ _

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
-/
/- 原文节选　第七条　外送快餐生产经营者应当建立健全食品安全管理制度，配备食品安全管理员。 -/
def norm_4d530027a2df_7 : Norm := ⟨"外送快餐生产经营者", "建立健全食品安全管理制度，配备食品安全管理员", .require⟩
theorem cases_4d530027a2df_7 : Cases norm_4d530027a2df_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　外送快餐生产经营者应当对其生产加工的外送快餐及其食品用工具、容器的卫生状况进行检查和检验，并做好记录。 -/
def norm_4d530027a2df_18 : Norm := ⟨"外送快餐生产经营者", "对其生产加工的外送快餐及其食品用工具、容器的卫生状况进行检查和检验，并做好记录", .require⟩
theorem cases_4d530027a2df_18 : Cases norm_4d530027a2df_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　外送快餐生产经营者应当建立每日生产销售情况等信息台账，并保存三个月备查。 -/
def norm_4d530027a2df_19 : Norm := ⟨"外送快餐生产经营者", "建立每日生产销售情况等信息台账，并保存三个月备查", .require⟩
theorem cases_4d530027a2df_19 : Cases norm_4d530027a2df_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　食品药品监督管理部门应当定期向社会公布取得集体用餐配送食品经营许可的生产经营者的基本情况和监督检查相关信息。 -/
def norm_4d530027a2df_22 : Norm := ⟨"食品药品监督管理部门", "定期向社会公布取得集体用餐配送食品经营许可的生产经营者的基本情况和监督检查相关信息", .require⟩
theorem cases_4d530027a2df_22 : Cases norm_4d530027a2df_22 .aligned .opposed := obligation _ _

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
-/
/- 原文节选　第四条　市人民政府应当加强统一领导，统筹推进滨水公共空间规划、建设、开放、保护和管理工作，建立议事协调机制，研究解决重大问题。 -/
def norm_411d801f030f_4 : Norm := ⟨"市人民政府", "加强统一领导，统筹推进滨水公共空间规划、建设、开放、保护和管理工作，建立议事协调机制，研究解决重大问题", .require⟩
theorem cases_411d801f030f_4 : Cases norm_411d801f030f_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当推动滨水公共空间智慧城市的建设，依托市城市运行管理平台，利用视频监控、物联网监测等技术，实现集感知、分析、服务、指挥为一体的智慧化管理。 -/
def norm_411d801f030f_6 : Norm := ⟨"市人民政府", "推动滨水公共空间智慧城市的建设，依托市城市运行管理平台，利用视频监控、物联网监测等技术，实现集感知、分析、服务、指挥为一体的智慧化管理", .require⟩
theorem cases_411d801f030f_6 : Cases norm_411d801f030f_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建立与大运河沿线相关城市沟通协调机制，加强大运河文化遗产保护、生态环境保护提升、沿线名城名镇名村以及历史文化街区的保护修复、文化旅游融合发展、运河航运转型提升等方面的交流协作。 -/
def norm_411d801f030f_9 : Norm := ⟨"市人民政府", "建立与大运河沿线相关城市沟通协调机制，加强大运河文化遗产保护、生态环境保护提升、沿线名城名镇名村以及历史文化街区的保护修复、文化旅游融合发展、运河航运转型提升等方面的交流协作", .require⟩
theorem cases_411d801f030f_9 : Cases norm_411d801f030f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市自然资源规划部门应当会同住房城乡建设、水利、市政园林、文广旅游、体育等部门和两河沿岸区人民政府、园区管理机构，编制滨水公共空间专项规划，报市人民政府批准后公布，并纳入国土空间规划体系。 -/
def norm_411d801f030f_10 : Norm := ⟨"市自然资源规划部门", "会同住房城乡建设、水利、市政园林、文广旅游、体育等部门和两河沿岸区人民政府、园区管理机构，编制滨水公共空间专项规划，报市人民政府批准后公布，并纳入国土空间规划体系", .require⟩
theorem cases_411d801f030f_10 : Cases norm_411d801f030f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市住房城乡建设部门应当组织两河沿岸区人民政府、园区管理机构及相关建设单位，根据滨水公共空间专项规划和建设计划编制滨水公共空间项目年度建设计划，报市人民政府批准。 -/
def norm_411d801f030f_13 : Norm := ⟨"市住房城乡建设部门", "组织两河沿岸区人民政府、园区管理机构及相关建设单位，根据滨水公共空间专项规划和建设计划编制滨水公共空间项目年度建设计划，报市人民政府批准", .require⟩
theorem cases_411d801f030f_13 : Cases norm_411d801f030f_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当组织自然资源规划、文广旅游、市政园林、生态环境、水利、工业和信息化等有关部门以及两河沿岸区人民政府，建立滨水公共空间内历史文化保护名录和分级保护制度，并向社会公布。 -/
def norm_411d801f030f_39 : Norm := ⟨"市人民政府", "组织自然资源规划、文广旅游、市政园林、生态环境、水利、工业和信息化等有关部门以及两河沿岸区人民政府，建立滨水公共空间内历史文化保护名录和分级保护制度，并向社会公布", .require⟩
theorem cases_411d801f030f_39 : Cases norm_411d801f030f_39 .aligned .opposed := obligation _ _

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
-/
/- 原文节选　第十一条　生产经营单位应当将安全生产管理贯穿于生产经营全过程，建立健全包括主要负责人和所有从业人员的全员安全生产责任制，落实一岗一责，并进行公示。 -/
def norm_3f1138a69e6d_11 : Norm := ⟨"生产经营单位", "将安全生产管理贯穿于生产经营全过程，建立健全包括主要负责人和所有从业人员的全员安全生产责任制，落实一岗一责，并进行公示", .require⟩
theorem cases_3f1138a69e6d_11 : Cases norm_3f1138a69e6d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　生产经营单位应当每年对在岗的从业人员进行安全生产教育和培训，对新进、换岗或者离岗六个月以上和采用新工艺、新技术、新材料或者使用新设备后的有关从业人员按照规定进行教育和培训。 -/
def norm_3f1138a69e6d_19 : Norm := ⟨"生产经营单位", "每年对在岗的从业人员进行安全生产教育和培训，对新进、换岗或者离岗六个月以上和采用新工艺、新技术、新材料或者使用新设备后的有关从业人员按照规定进行教育和培训", .require⟩
theorem cases_3f1138a69e6d_19 : Cases norm_3f1138a69e6d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　生产经营单位应当加强安全风险辨识管控，落实安全风险管理制度，开展安全风险辨识和评估，制定分类分级风险管控措施，并向从业人员公布安全生产主要风险点、风险类别、风险等级、管控措施和应急措施。 -/
def norm_3f1138a69e6d_20 : Norm := ⟨"生产经营单位", "加强安全风险辨识管控，落实安全风险管理制度，开展安全风险辨识和评估，制定分类分级风险管控措施，并向从业人员公布安全生产主要风险点、风险类别、风险等级、管控措施和应急措施", .require⟩
theorem cases_3f1138a69e6d_20 : Cases norm_3f1138a69e6d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　生产经营单位应当按照安全生产法律、法规、规章和国家、省、市有关要求，加强安全生产标准化建设，自愿申请安全生产标准化定级。 -/
def norm_3f1138a69e6d_23 : Norm := ⟨"生产经营单位", "按照安全生产法律、法规、规章和国家、省、市有关要求，加强安全生产标准化建设，自愿申请安全生产标准化定级", .require⟩
theorem cases_3f1138a69e6d_23 : Cases norm_3f1138a69e6d_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　生产经营单位应当为从业人员提供符合国家标准或者行业标准的劳动防护用品，并教育、督促从业人员正确佩戴、使用。 -/
def norm_3f1138a69e6d_33 : Norm := ⟨"生产经营单位", "为从业人员提供符合国家标准或者行业标准的劳动防护用品，并教育、督促从业人员正确佩戴、使用", .require⟩
theorem cases_3f1138a69e6d_33 : Cases norm_3f1138a69e6d_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　负有安全生产监督管理职责的部门应当根据安全生产分类分级监督管理要求，制定年度安全生产监督管理计划，明确监督检查的对象、频次和内容。 -/
def norm_3f1138a69e6d_40 : Norm := ⟨"负有安全生产监督管理职责的部门", "根据安全生产分类分级监督管理要求，制定年度安全生产监督管理计划，明确监督检查的对象、频次和内容", .require⟩
theorem cases_3f1138a69e6d_40 : Cases norm_3f1138a69e6d_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　负有安全生产监督管理职责的部门应当采取开展安全宣讲、政府购买服务委托第三方社会组织实施等方式，为生产经营单位的主要负责人、专职安全生产分管负责人、其他分管负责人和安全生产管理人员提供学习安全生产知识和技能的服务。 -/
def norm_3f1138a69e6d_42 : Norm := ⟨"负有安全生产监督管理职责的部门", "采取开展安全宣讲、政府购买服务委托第三方社会组织实施等方式，为生产经营单位的主要负责人、专职安全生产分管负责人、其他分管负责人和安全生产管理人员提供学习安全生产知识和技能的服务", .require⟩
theorem cases_3f1138a69e6d_42 : Cases norm_3f1138a69e6d_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　应急管理部门应当建立重大危险源信息管理系统，对重大危险源监控异常情形进行提示、汇总和分析，并加强运用监督管理。 -/
def norm_3f1138a69e6d_48 : Norm := ⟨"应急管理部门", "建立重大危险源信息管理系统，对重大危险源监控异常情形进行提示、汇总和分析，并加强运用监督管理", .require⟩
theorem cases_3f1138a69e6d_48 : Cases norm_3f1138a69e6d_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　各级人民政府应当建立健全重大事故隐患督办制度，形成重大事故隐患登记、督办、销号机制，明确整改责任主体、责任期限和督办部门。 -/
def norm_3f1138a69e6d_49 : Norm := ⟨"各级人民政府", "建立健全重大事故隐患督办制度，形成重大事故隐患登记、督办、销号机制，明确整改责任主体、责任期限和督办部门", .require⟩
theorem cases_3f1138a69e6d_49 : Cases norm_3f1138a69e6d_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　各级人民政府应当加强安全生产管理工作落实情况的监督检查，将安全生产纳入高质量发展考核体系，督促有关部门和地区履行安全生产监管职责。 -/
def norm_3f1138a69e6d_52 : Norm := ⟨"各级人民政府", "加强安全生产管理工作落实情况的监督检查，将安全生产纳入高质量发展考核体系，督促有关部门和地区履行安全生产监管职责", .require⟩
theorem cases_3f1138a69e6d_52 : Cases norm_3f1138a69e6d_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　负有安全生产监督管理职责的部门应当加强执法检查跨部门协同配合，建立完善联合执法机制，增强执法合力。 -/
def norm_3f1138a69e6d_54 : Norm := ⟨"负有安全生产监督管理职责的部门", "加强执法检查跨部门协同配合，建立完善联合执法机制，增强执法合力", .require⟩
theorem cases_3f1138a69e6d_54 : Cases norm_3f1138a69e6d_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　相关部门应当依照法律、法规的规定，对存在失信行为的生产经营单位及其有关从业人员实施联合惩戒。 -/
def norm_3f1138a69e6d_59 : Norm := ⟨"相关部门", "依照法律、法规的规定，对存在失信行为的生产经营单位及其有关从业人员实施联合惩戒", .require⟩
theorem cases_3f1138a69e6d_59 : Cases norm_3f1138a69e6d_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　有关协会组织应当依照法律、法规和章程，加强行业自律和诚信建设，在制定标准、提供培训、场景推广运用、配合安全风险辨识、评估和监测等方面开展工作，促进行业安全生产水平提升。 -/
def norm_3f1138a69e6d_60 : Norm := ⟨"有关协会组织", "依照法律、法规和章程，加强行业自律和诚信建设，在制定标准、提供培训、场景推广运用、配合安全风险辨识、评估和监测等方面开展工作，促进行业安全生产水平提升", .require⟩
theorem cases_3f1138a69e6d_60 : Cases norm_3f1138a69e6d_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　生产经营单位应当制定本单位生产安全事故应急救援预案，与所在地市、县级市、区人民政府的生产安全事故应急救援预案相衔接，并按照国家规定定期开展演练。 -/
def norm_3f1138a69e6d_68 : Norm := ⟨"生产经营单位", "制定本单位生产安全事故应急救援预案，与所在地市、县级市、区人民政府的生产安全事故应急救援预案相衔接，并按照国家规定定期开展演练", .require⟩
theorem cases_3f1138a69e6d_68 : Cases norm_3f1138a69e6d_68 .aligned .opposed := obligation _ _

/- 原文节选　第七十六条　负有安全生产监督管理职责的部门应当按照职责分工，统计本行业、领域生产安全事故情况，分析事故特点，完善事故预防机制，并定期向本级应急管理部门通报。 -/
def norm_3f1138a69e6d_76 : Norm := ⟨"负有安全生产监督管理职责的部门", "按照职责分工，统计本行业、领域生产安全事故情况，分析事故特点，完善事故预防机制，并定期向本级应急管理部门通报", .require⟩
theorem cases_3f1138a69e6d_76 : Cases norm_3f1138a69e6d_76 .aligned .opposed := obligation _ _

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
-/
/- 原文节选　第七条　宜兴市人民政府应当建立健全多元化资金投入和保障机制，统筹相关专项资金，用于宜兴紫砂文化保护传承、人才培养、宣传推广等相关工作。 -/
def norm_922c826c40d6_7 : Norm := ⟨"宜兴市人民政府", "建立健全多元化资金投入和保障机制，统筹相关专项资金，用于宜兴紫砂文化保护传承、人才培养、宣传推广等相关工作", .require⟩
theorem cases_922c826c40d6_7 : Cases norm_922c826c40d6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　宜兴市人民政府应当加强对与宜兴紫砂相关的具有历史、科学、艺术、文学和社会价值的物质、非物质文化遗产和相关表现形式等宜兴紫砂文化资源的保护，并按照国家和省有关规定，组织开展宜兴紫砂文化资源普查，将符合条件的宜兴紫砂文化资源纳入宜兴陶瓷文化资源保护名录进行保护。 -/
def norm_922c826c40d6_11 : Norm := ⟨"宜兴市人民政府", "加强对与宜兴紫砂相关的具有历史、科学、艺术、文学和社会价值的物质、非物质文化遗产和相关表现形式等宜兴紫砂文化资源的保护，并按照国家和省有关规定，组织开展宜兴紫砂文化资源普查，将符合条件的宜兴紫砂文化资源纳入宜兴陶瓷文化资源保护名录进行保护", .require⟩
theorem cases_922c826c40d6_11 : Cases norm_922c826c40d6_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　宜兴市人民政府及其有关部门应当构建以信用为基础的新型监管机制，建立对宜兴紫砂生产经营主体的信用承诺、信用公示、信用评价、信用风险管理等制度，依法开展分级分类精细化管理。 -/
def norm_922c826c40d6_23 : Norm := ⟨"宜兴市人民政府及其有关部门", "构建以信用为基础的新型监管机制，建立对宜兴紫砂生产经营主体的信用承诺、信用公示、信用评价、信用风险管理等制度，依法开展分级分类精细化管理", .require⟩
theorem cases_922c826c40d6_23 : Cases norm_922c826c40d6_23 .aligned .opposed := obligation _ _

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
-/
/- 原文节选　第三条　各级人民政府应当保障公民依法行使集会、游行、示威的权利。 -/
def norm_f5dd9a29fb18_3 : Norm := ⟨"各级人民政府", "保障公民依法行使集会、游行、示威的权利", .require⟩
theorem cases_f5dd9a29fb18_3 : Cases norm_f5dd9a29fb18_3 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　外地公民不得在本市发动、组织、参加集会、游行、示威。 -/
def norm_f5dd9a29fb18_13 : Norm := ⟨"外地公民", "在本市发动、组织、参加集会、游行、示威", .forbid⟩
theorem cases_f5dd9a29fb18_13 : Cases norm_f5dd9a29fb18_13 .opposed .aligned := prohibition _ _

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
-/
/- 原文节选　第十六条　任何组织和个人不得侵占、擅自拆除社区居家养老服务设施或者改变其用途。 -/
def norm_61d4f2868fa2_16 : Norm := ⟨"任何组织和个人", "侵占、擅自拆除社区居家养老服务设施或者改变其用途", .forbid⟩
theorem cases_61d4f2868fa2_16 : Cases norm_61d4f2868fa2_16 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　各级人民政府应当整合利用社区综合服务设施、社会公共服务设施和社会福利设施，为老年人提供居家养老服务便利。 -/
def norm_61d4f2868fa2_17 : Norm := ⟨"各级人民政府", "整合利用社区综合服务设施、社会公共服务设施和社会福利设施，为老年人提供居家养老服务便利", .require⟩
theorem cases_61d4f2868fa2_17 : Cases norm_61d4f2868fa2_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　居家养老服务机构应当按照规定建立健全规章制度，配备与服务规模相适应的场所、设施设备和从业人员，规范服务流程，在服务场所显著位置公示服务项目、服务内容、收费标准、投诉举报方式等。 -/
def norm_61d4f2868fa2_28 : Norm := ⟨"居家养老服务机构", "按照规定建立健全规章制度，配备与服务规模相适应的场所、设施设备和从业人员，规范服务流程，在服务场所显著位置公示服务项目、服务内容、收费标准、投诉举报方式等", .require⟩
theorem cases_61d4f2868fa2_28 : Cases norm_61d4f2868fa2_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市民政部门应当会同市市场监管等部门推进居家养老服务标准体系建设，组织制定居家养老服务地方标准。 -/
def norm_61d4f2868fa2_44 : Norm := ⟨"市民政部门", "会同市市场监管等部门推进居家养老服务标准体系建设，组织制定居家养老服务地方标准", .require⟩
theorem cases_61d4f2868fa2_44 : Cases norm_61d4f2868fa2_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　民政部门应当会同发展改革部门建立健全居家养老服务行业信用管理制度。 -/
def norm_61d4f2868fa2_51 : Norm := ⟨"民政部门", "会同发展改革部门建立健全居家养老服务行业信用管理制度", .require⟩
theorem cases_61d4f2868fa2_51 : Cases norm_61d4f2868fa2_51 .aligned .opposed := obligation _ _

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
-/
/- 原文节选　第二十条　用人单位应当支持劳动者依法参加工会组织，与工会就劳动关系和涉及劳动者合法权益的事项进行平等协商，并自觉全面履行依法订立的集体合同和劳动合同。 -/
def norm_1537a836cdbf_20 : Norm := ⟨"用人单位", "支持劳动者依法参加工会组织，与工会就劳动关系和涉及劳动者合法权益的事项进行平等协商，并自觉全面履行依法订立的集体合同和劳动合同", .require⟩
theorem cases_1537a836cdbf_20 : Cases norm_1537a836cdbf_20 .aligned .opposed := obligation _ _

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
-/
/- 原文节选　第十七条　各级人民政府应当根据机动车停车设施专项规划，推动公共停车设施建设。 -/
def norm_c19bf90261c5_17 : Norm := ⟨"各级人民政府", "根据机动车停车设施专项规划，推动公共停车设施建设", .require⟩
theorem cases_c19bf90261c5_17 : Cases norm_c19bf90261c5_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得擅自占用城市道路和其他公共场地设置停车设施。 -/
def norm_c19bf90261c5_18 : Norm := ⟨"任何单位和个人", "擅自占用城市道路和其他公共场地设置停车设施", .forbid⟩
theorem cases_c19bf90261c5_18 : Cases norm_c19bf90261c5_18 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　城市管理部门应当会同公安机关交通管理、市政园林等部门根据城市道路交通状况、周边停车设施增减等情况定期开展城市道路停车泊位评估，并根据评估结果调整或者撤除停车泊位。 -/
def norm_c19bf90261c5_19 : Norm := ⟨"城市管理部门", "会同公安机关交通管理、市政园林等部门根据城市道路交通状况、周边停车设施增减等情况定期开展城市道路停车泊位评估，并根据评估结果调整或者撤除停车泊位", .require⟩
theorem cases_c19bf90261c5_19 : Cases norm_c19bf90261c5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市城市管理部门应当建立全市统一的机动车停车管理服务信息平台，实时向社会发布公共停车分布位置、泊位数量、使用状况和收费标准等信息，提供信息查询、停车引导、车位预约、电子支付、服务监督等服务，推动停车资源共享和供需快速匹配。 -/
def norm_c19bf90261c5_20 : Norm := ⟨"市城市管理部门", "建立全市统一的机动车停车管理服务信息平台，实时向社会发布公共停车分布位置、泊位数量、使用状况和收费标准等信息，提供信息查询、停车引导、车位预约、电子支付、服务监督等服务，推动停车资源共享和供需快速匹配", .require⟩
theorem cases_c19bf90261c5_20 : Cases norm_c19bf90261c5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市城市管理部门应当会同公安机关交通管理、市政园林等部门制定公共场所非机动车停车设施设置规范，明确非机动车停车设施设置选址、布局、形式和附属设施的要求。 -/
def norm_c19bf90261c5_22 : Norm := ⟨"市城市管理部门", "会同公安机关交通管理、市政园林等部门制定公共场所非机动车停车设施设置规范，明确非机动车停车设施设置选址、布局、形式和附属设施的要求", .require⟩
theorem cases_c19bf90261c5_22 : Cases norm_c19bf90261c5_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　互联网租赁车辆运营企业应当履行企业主体责任，遵守市、县级市、区人民政府及其有关部门允许的投放范围、数量和相关管理要求，有序投放车辆，对车辆规范停放实施跟踪管理，加强车辆日常养护，及时回收故障、破损、废弃车辆。 -/
def norm_c19bf90261c5_23 : Norm := ⟨"互联网租赁车辆运营企业", "履行企业主体责任，遵守市、县级市、区人民政府及其有关部门允许的投放范围、数量和相关管理要求，有序投放车辆，对车辆规范停放实施跟踪管理，加强车辆日常养护，及时回收故障、破损、废弃车辆", .require⟩
theorem cases_c19bf90261c5_23 : Cases norm_c19bf90261c5_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　环境卫生设施的管理运营和使用单位应当做好环境卫生设施的维修、养护工作。 -/
def norm_c19bf90261c5_29 : Norm := ⟨"环境卫生设施的管理运营和使用单位", "做好环境卫生设施的维修、养护工作", .require⟩
theorem cases_c19bf90261c5_29 : Cases norm_c19bf90261c5_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市容环卫作业服务企业应当具备相应的资金、技术、人员、装备等条件，按照作业规范和环境卫生标准，履行定时清扫、保洁和生活垃圾分类收集的责任，并减少对道路交通和居民正常生活的影响。 -/
def norm_c19bf90261c5_35 : Norm := ⟨"市容环卫作业服务企业", "具备相应的资金、技术、人员、装备等条件，按照作业规范和环境卫生标准，履行定时清扫、保洁和生活垃圾分类收集的责任，并减少对道路交通和居民正常生活的影响", .require⟩
theorem cases_c19bf90261c5_35 : Cases norm_c19bf90261c5_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　城市管理部门应当建立健全城市管理数据安全制度，落实城市管理数据安全保护责任。 -/
def norm_c19bf90261c5_40 : Norm := ⟨"城市管理部门", "建立健全城市管理数据安全制度，落实城市管理数据安全保护责任", .require⟩
theorem cases_c19bf90261c5_40 : Cases norm_c19bf90261c5_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　城市管理部门应当结合市容环卫事业发展需要，会同其他有关部门编制户外广告设施、机动车停车设施、环境卫生等市容环卫相关专项规划，报本级人民政府批准后实施。 -/
def norm_c19bf90261c5_41 : Norm := ⟨"城市管理部门", "结合市容环卫事业发展需要，会同其他有关部门编制户外广告设施、机动车停车设施、环境卫生等市容环卫相关专项规划，报本级人民政府批准后实施", .require⟩
theorem cases_c19bf90261c5_41 : Cases norm_c19bf90261c5_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　城市管理部门应当会同其他有关部门，结合市容环卫专业领域特点制定应对突发事件的市容环卫应急预案，报本级人民政府批准后实施。 -/
def norm_c19bf90261c5_42 : Norm := ⟨"城市管理部门", "会同其他有关部门，结合市容环卫专业领域特点制定应对突发事件的市容环卫应急预案，报本级人民政府批准后实施", .require⟩
theorem cases_c19bf90261c5_42 : Cases norm_c19bf90261c5_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　城市管理部门应当建立健全市容环卫公众参与机制，依法保障公众在市容环卫工作中的知情权、参与权、表达权和监督权。 -/
def norm_c19bf90261c5_43 : Norm := ⟨"城市管理部门", "建立健全市容环卫公众参与机制，依法保障公众在市容环卫工作中的知情权、参与权、表达权和监督权", .require⟩
theorem cases_c19bf90261c5_43 : Cases norm_c19bf90261c5_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市容环卫有关行业组织应当加强行业自律管理，参与制定并推动实施市容环卫管理标准、技术规范，开展行业培训和评价，共同推进市容环卫管理工作。 -/
def norm_c19bf90261c5_46 : Norm := ⟨"市容环卫有关行业组织", "加强行业自律管理，参与制定并推动实施市容环卫管理标准、技术规范，开展行业培训和评价，共同推进市容环卫管理工作", .require⟩
theorem cases_c19bf90261c5_46 : Cases norm_c19bf90261c5_46 .aligned .opposed := obligation _ _

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
-/
/- 原文节选　第十四条　建设单位应当明确建筑垃圾源头减量目标和措施，按照规定将建筑垃圾污染防治费用列入工程造价，在施工合同中明确工程施工单位的建筑垃圾污染防治责任。 -/
def norm_48608b8dc31b_14 : Norm := ⟨"建设单位", "明确建筑垃圾源头减量目标和措施，按照规定将建筑垃圾污染防治费用列入工程造价，在施工合同中明确工程施工单位的建筑垃圾污染防治责任", .require⟩
theorem cases_48608b8dc31b_14 : Cases norm_48608b8dc31b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　工程施工单位应当编制建筑垃圾处理方案，采取污染防治措施，并在工程项目开工前，报工程所在地城市管理部门备案。 -/
def norm_48608b8dc31b_15 : Norm := ⟨"工程施工单位", "编制建筑垃圾处理方案，采取污染防治措施，并在工程项目开工前，报工程所在地城市管理部门备案", .require⟩
theorem cases_48608b8dc31b_15 : Cases norm_48608b8dc31b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　产生装修垃圾的单位和个人应当在装修施工前将装修时间、地点、规模等信息告知装修垃圾投放管理责任人，并及时将装修垃圾投放到装修垃圾收集点，或者直接交由经依法核准的运输单位运输。 -/
def norm_48608b8dc31b_19 : Norm := ⟨"产生装修垃圾的单位和个人", "在装修施工前将装修时间、地点、规模等信息告知装修垃圾投放管理责任人，并及时将装修垃圾投放到装修垃圾收集点，或者直接交由经依法核准的运输单位运输", .require⟩
theorem cases_48608b8dc31b_19 : Cases norm_48608b8dc31b_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市管理部门应当会同住房城乡建设、交通运输、市政园林、水利、公安、生态环境、市场监管等部门建立联动执法机制，及时查处违法处理建筑垃圾的行为。 -/
def norm_48608b8dc31b_34 : Norm := ⟨"城市管理部门", "会同住房城乡建设、交通运输、市政园林、水利、公安、生态环境、市场监管等部门建立联动执法机制，及时查处违法处理建筑垃圾的行为", .require⟩
theorem cases_48608b8dc31b_34 : Cases norm_48608b8dc31b_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市城市管理部门应当会同有关部门建立健全建筑垃圾联单管理机制，按照规定实行建筑垃圾电子联单管理。 -/
def norm_48608b8dc31b_36 : Norm := ⟨"市城市管理部门", "会同有关部门建立健全建筑垃圾联单管理机制，按照规定实行建筑垃圾电子联单管理", .require⟩
theorem cases_48608b8dc31b_36 : Cases norm_48608b8dc31b_36 .aligned .opposed := obligation _ _

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
-/
/- 原文节选　第十条　建设单位应当向勘察、设计、施工图审查、工程监理、检验检测、施工等单位提供与建设工程有关的原始资料。 -/
def norm_ba9e1a2068c9_10 : Norm := ⟨"建设单位", "向勘察、设计、施工图审查、工程监理、检验检测、施工等单位提供与建设工程有关的原始资料", .require⟩
theorem cases_ba9e1a2068c9_10 : Cases norm_ba9e1a2068c9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　设计单位应当按照法律、法规和工程建设强制性标准进行设计。 -/
def norm_ba9e1a2068c9_14 : Norm := ⟨"设计单位", "按照法律、法规和工程建设强制性标准进行设计", .require⟩
theorem cases_ba9e1a2068c9_14 : Cases norm_ba9e1a2068c9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　工程监理单位应当配备与建设工程项目相适应的专业监理人员，按照法律、法规以及有关技术标准、设计文件和建设工程承包合同，对工程安全生产实施监理，承担监理责任。 -/
def norm_ba9e1a2068c9_15 : Norm := ⟨"工程监理单位", "配备与建设工程项目相适应的专业监理人员，按照法律、法规以及有关技术标准、设计文件和建设工程承包合同，对工程安全生产实施监理，承担监理责任", .require⟩
theorem cases_ba9e1a2068c9_15 : Cases norm_ba9e1a2068c9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　工程监理单位应当根据国家规定审查施工组织设计中安全技术措施或者专项施工方案，并对审查同意的专项施工方案实施跟踪监理。 -/
def norm_ba9e1a2068c9_16 : Norm := ⟨"工程监理单位", "根据国家规定审查施工组织设计中安全技术措施或者专项施工方案，并对审查同意的专项施工方案实施跟踪监理", .require⟩
theorem cases_ba9e1a2068c9_16 : Cases norm_ba9e1a2068c9_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　施工单位应当建立健全安全生产保证体系，制定、完善安全生产规章制度和操作规程。 -/
def norm_ba9e1a2068c9_22 : Norm := ⟨"施工单位", "建立健全安全生产保证体系，制定、完善安全生产规章制度和操作规程", .require⟩
theorem cases_ba9e1a2068c9_22 : Cases norm_ba9e1a2068c9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　承包建设工程的单位应当持有依法取得的资质证书和安全生产许可证，并在其资质等级许可的业务范围内承揽工程。 -/
def norm_ba9e1a2068c9_25 : Norm := ⟨"承包建设工程的单位", "持有依法取得的资质证书和安全生产许可证，并在其资质等级许可的业务范围内承揽工程", .require⟩
theorem cases_ba9e1a2068c9_25 : Cases norm_ba9e1a2068c9_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　施工单位应当根据建设工程特点编制施工组织设计或者专项施工方案，制定相应的安全技术措施。 -/
def norm_ba9e1a2068c9_29 : Norm := ⟨"施工单位", "根据建设工程特点编制施工组织设计或者专项施工方案，制定相应的安全技术措施", .require⟩
theorem cases_ba9e1a2068c9_29 : Cases norm_ba9e1a2068c9_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　施工单位应当编制施工现场消防安全保障方案，并将其列入施工组织设计或者施工方案，施工现场按照方案配备相应的消防器材。 -/
def norm_ba9e1a2068c9_31 : Norm := ⟨"施工单位", "编制施工现场消防安全保障方案，并将其列入施工组织设计或者施工方案，施工现场按照方案配备相应的消防器材", .require⟩
theorem cases_ba9e1a2068c9_31 : Cases norm_ba9e1a2068c9_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　施工单位应当建立施工现场重大危险源登记制度，建立与落实施工现场生产安全事故的应急救援预案，在现场进行公示，并做好监控。 -/
def norm_ba9e1a2068c9_33 : Norm := ⟨"施工单位", "建立施工现场重大危险源登记制度，建立与落实施工现场生产安全事故的应急救援预案，在现场进行公示，并做好监控", .require⟩
theorem cases_ba9e1a2068c9_33 : Cases norm_ba9e1a2068c9_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　施工单位应当按照有关规定，做好施工安全记录，建立安全管理资料档案。 -/
def norm_ba9e1a2068c9_34 : Norm := ⟨"施工单位", "按照有关规定，做好施工安全记录，建立安全管理资料档案", .require⟩
theorem cases_ba9e1a2068c9_34 : Cases norm_ba9e1a2068c9_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　施工单位应当实施安全质量标准化管理，建立施工安全检查考核制度，按照国家有关规定定期对建筑施工安全工作进行事故隐患的排查与评价，对存在的事故隐患及时整改。 -/
def norm_ba9e1a2068c9_35 : Norm := ⟨"施工单位", "实施安全质量标准化管理，建立施工安全检查考核制度，按照国家有关规定定期对建筑施工安全工作进行事故隐患的排查与评价，对存在的事故隐患及时整改", .require⟩
theorem cases_ba9e1a2068c9_35 : Cases norm_ba9e1a2068c9_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　施工单位应当依法投保安全生产责任保险，为从业人员办理工伤保险。 -/
def norm_ba9e1a2068c9_38 : Norm := ⟨"施工单位", "依法投保安全生产责任保险，为从业人员办理工伤保险", .require⟩
theorem cases_ba9e1a2068c9_38 : Cases norm_ba9e1a2068c9_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　住房城乡建设和其他有关部门应当建立健全建设工程安全监督管理制度，加强对建设工程安全生产工作的监督检查，并将监督检查结果作为建设工程有关单位及从业人员考核管理的依据。 -/
def norm_ba9e1a2068c9_40 : Norm := ⟨"住房城乡建设和其他有关部门", "建立健全建设工程安全监督管理制度，加强对建设工程安全生产工作的监督检查，并将监督检查结果作为建设工程有关单位及从业人员考核管理的依据", .require⟩
theorem cases_ba9e1a2068c9_40 : Cases norm_ba9e1a2068c9_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　应急管理部门应当对建设工程安全工作提出指导性意见，依法做好建设工程生产安全事故的调查处理和协调工作。 -/
def norm_ba9e1a2068c9_41 : Norm := ⟨"应急管理部门", "对建设工程安全工作提出指导性意见，依法做好建设工程生产安全事故的调查处理和协调工作", .require⟩
theorem cases_ba9e1a2068c9_41 : Cases norm_ba9e1a2068c9_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　住房城乡建设部门应当参加建设工程生产安全事故的调查分析，对事故责任单位和责任人提出处理意见。 -/
def norm_ba9e1a2068c9_43 : Norm := ⟨"住房城乡建设部门", "参加建设工程生产安全事故的调查分析，对事故责任单位和责任人提出处理意见", .require⟩
theorem cases_ba9e1a2068c9_43 : Cases norm_ba9e1a2068c9_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　住房城乡建设部门应当建立建设工程安全生产形势分析制度和建设工程安全生产联络员制度，定期对本行政区域职责范围内建设工程安全生产状况进行分析，研究控制事故的对策、措施，部署和安排安全生产工作。 -/
def norm_ba9e1a2068c9_44 : Norm := ⟨"住房城乡建设部门", "建立建设工程安全生产形势分析制度和建设工程安全生产联络员制度，定期对本行政区域职责范围内建设工程安全生产状况进行分析，研究控制事故的对策、措施，部署和安排安全生产工作", .require⟩
theorem cases_ba9e1a2068c9_44 : Cases norm_ba9e1a2068c9_44 .aligned .opposed := obligation _ _

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
-/
/- 原文节选　第十条　建设工程相关行业协会应当建立行业自律制度，引导会员单位、从业人员依法从事工程建设活动，提供优质服务，维护行业秩序，提升建设工程质量。 -/
def norm_baea46f1855e_10 : Norm := ⟨"建设工程相关行业协会", "建立行业自律制度，引导会员单位、从业人员依法从事工程建设活动，提供优质服务，维护行业秩序，提升建设工程质量", .require⟩
theorem cases_baea46f1855e_10 : Cases norm_baea46f1855e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　建设工程有关单位应当建立建设工程质量保证体系，落实建设工程质量责任，按照各自责任对建设工程活动进行管理。 -/
def norm_baea46f1855e_12 : Norm := ⟨"建设工程有关单位", "建立建设工程质量保证体系，落实建设工程质量责任，按照各自责任对建设工程活动进行管理", .require⟩
theorem cases_baea46f1855e_12 : Cases norm_baea46f1855e_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　建设单位应当按照建设工程质量要求、技术标准、工程造价管理规定和工程计价依据，合理确定工程建设费用。 -/
def norm_baea46f1855e_26 : Norm := ⟨"建设单位", "按照建设工程质量要求、技术标准、工程造价管理规定和工程计价依据，合理确定工程建设费用", .require⟩
theorem cases_baea46f1855e_26 : Cases norm_baea46f1855e_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　建设单位应当委托具有相应资质等级的勘察、设计、施工、监理和工程质量检测等单位承担工程业务。 -/
def norm_baea46f1855e_27 : Norm := ⟨"建设单位", "委托具有相应资质等级的勘察、设计、施工、监理和工程质量检测等单位承担工程业务", .require⟩
theorem cases_baea46f1855e_27 : Cases norm_baea46f1855e_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　勘察单位应当解决建设工程勘察、设计及施工中与勘察工作有关的问题。 -/
def norm_baea46f1855e_39 : Norm := ⟨"勘察单位", "解决建设工程勘察、设计及施工中与勘察工作有关的问题", .require⟩
theorem cases_baea46f1855e_39 : Cases norm_baea46f1855e_39 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　建设单位应当在建设工程质量保修范围和保修期限内履行质量保修义务。 -/
def norm_baea46f1855e_50 : Norm := ⟨"建设单位", "在建设工程质量保修范围和保修期限内履行质量保修义务", .require⟩
theorem cases_baea46f1855e_50 : Cases norm_baea46f1855e_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　市住房城乡建设部门应当建设全市统一的建设工程质量信息化管理平台，建立建设工程质量差别化管理制度，健全建设工程质量管理工作机制。 -/
def norm_baea46f1855e_53 : Norm := ⟨"市住房城乡建设部门", "建设全市统一的建设工程质量信息化管理平台，建立建设工程质量差别化管理制度，健全建设工程质量管理工作机制", .require⟩
theorem cases_baea46f1855e_53 : Cases norm_baea46f1855e_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　市住房城乡建设部门应当会同市政园林、人民防空等相关部门根据法律、法规和有关规定、标准，制定全市统一的建设工程质量监督工作标准。 -/
def norm_baea46f1855e_54 : Norm := ⟨"市住房城乡建设部门", "会同市政园林、人民防空等相关部门根据法律、法规和有关规定、标准，制定全市统一的建设工程质量监督工作标准", .require⟩
theorem cases_baea46f1855e_54 : Cases norm_baea46f1855e_54 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　建设工程有关单位应当向全市统一的建设工程质量信息化管理平台报送真实准确的工程信息。 -/
def norm_baea46f1855e_61 : Norm := ⟨"建设工程有关单位", "向全市统一的建设工程质量信息化管理平台报送真实准确的工程信息", .require⟩
theorem cases_baea46f1855e_61 : Cases norm_baea46f1855e_61 .aligned .opposed := obligation _ _

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
-/
/- 原文节选　第六条　各级人民政府和相关部门应当组织开展房屋安全宣传教育，普及房屋安全知识，提高社会公众房屋安全意识。 -/
def norm_f073d67d341c_6 : Norm := ⟨"各级人民政府和相关部门", "组织开展房屋安全宣传教育，普及房屋安全知识，提高社会公众房屋安全意识", .require⟩
theorem cases_f073d67d341c_6 : Cases norm_f073d67d341c_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　房屋安全鉴定单位应当及时将房屋安全鉴定报告告知鉴定委托人。 -/
def norm_f073d67d341c_25 : Norm := ⟨"房屋安全鉴定单位", "及时将房屋安全鉴定报告告知鉴定委托人", .require⟩
theorem cases_f073d67d341c_25 : Cases norm_f073d67d341c_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　住房城乡建设部门应当将房屋安全管理中获得的房屋主体结构改造信息抄送不动产登记部门。 -/
def norm_f073d67d341c_39 : Norm := ⟨"住房城乡建设部门", "将房屋安全管理中获得的房屋主体结构改造信息抄送不动产登记部门", .require⟩
theorem cases_f073d67d341c_39 : Cases norm_f073d67d341c_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　住房城乡建设部门应当建立投诉、举报制度。 -/
def norm_f073d67d341c_41 : Norm := ⟨"住房城乡建设部门", "建立投诉、举报制度", .require⟩
theorem cases_f073d67d341c_41 : Cases norm_f073d67d341c_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　住房城乡建设部门应当会同自然资源规划、城市管理、公安以及镇人民政府、街道办事处、开发区（园区）管理机构，建立房屋安全联合执法机制，依法查处危害或者可能危害房屋安全的违法行为。 -/
def norm_f073d67d341c_42 : Norm := ⟨"住房城乡建设部门", "会同自然资源规划、城市管理、公安以及镇人民政府、街道办事处、开发区（园区）管理机构，建立房屋安全联合执法机制，依法查处危害或者可能危害房屋安全的违法行为", .require⟩
theorem cases_f073d67d341c_42 : Cases norm_f073d67d341c_42 .aligned .opposed := obligation _ _

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
-/
/- 原文节选　第六条　各级人民政府应当按照各自职责，保障本市公共排水设施建设、运行和管理的各项资金投入。 -/
def norm_949201351e5f_6 : Norm := ⟨"各级人民政府", "按照各自职责，保障本市公共排水设施建设、运行和管理的各项资金投入", .require⟩
theorem cases_949201351e5f_6 : Cases norm_949201351e5f_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市排水行政主管部门应当会同有关部门，根据国民经济和社会发展规划、国土空间总体规划组织编制市排水规划，报市人民政府批准后实施。 -/
def norm_949201351e5f_9 : Norm := ⟨"市排水行政主管部门", "会同有关部门，根据国民经济和社会发展规划、国土空间总体规划组织编制市排水规划，报市人民政府批准后实施", .require⟩
theorem cases_949201351e5f_9 : Cases norm_949201351e5f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级排水行政主管部门应当依据排水规划分期安排公共排水设施的建设计划。 -/
def norm_949201351e5f_15 : Norm := ⟨"各级排水行政主管部门", "依据排水规划分期安排公共排水设施的建设计划", .require⟩
theorem cases_949201351e5f_15 : Cases norm_949201351e5f_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　排水管理机构应当建立检查监测制度，定期对排水户排放污水的情况进行检查和监测。 -/
def norm_949201351e5f_29 : Norm := ⟨"排水管理机构", "建立检查监测制度，定期对排水户排放污水的情况进行检查和监测", .require⟩
theorem cases_949201351e5f_29 : Cases norm_949201351e5f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市排水行政主管部门应当按照国家、行业和省有关技术标准，制定排水设施的运行维护技术规范。 -/
def norm_949201351e5f_31 : Norm := ⟨"市排水行政主管部门", "按照国家、行业和省有关技术标准，制定排水设施的运行维护技术规范", .require⟩
theorem cases_949201351e5f_31 : Cases norm_949201351e5f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　公共排水设施运行维护单位应当建立水质检测化验制度，并按照有关规定向排水管理机构及时、准确报送污水处理水量、主要污染物削减等数据信息。 -/
def norm_949201351e5f_39 : Norm := ⟨"公共排水设施运行维护单位", "建立水质检测化验制度，并按照有关规定向排水管理机构及时、准确报送污水处理水量、主要污染物削减等数据信息", .require⟩
theorem cases_949201351e5f_39 : Cases norm_949201351e5f_39 .aligned .opposed := obligation _ _

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
-/
/- 原文节选　第九条　教育督导主管部门应当建立健全督学管理机制，强化督学培训、考核和激励，提升督学队伍专业水平。 -/
def norm_a851c0dc8868_9 : Norm := ⟨"教育督导主管部门", "建立健全督学管理机制，强化督学培训、考核和激励，提升督学队伍专业水平", .require⟩
theorem cases_a851c0dc8868_9 : Cases norm_a851c0dc8868_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　教育督导主管部门应当建立统一管理、多方参与的教育评估监测机制，完善教育评估监测标准和规程，通过政府购买服务或者自行组织等方式开展教育评估监测工作。 -/
def norm_a851c0dc8868_14 : Norm := ⟨"教育督导主管部门", "建立统一管理、多方参与的教育评估监测机制，完善教育评估监测标准和规程，通过政府购买服务或者自行组织等方式开展教育评估监测工作", .require⟩
theorem cases_a851c0dc8868_14 : Cases norm_a851c0dc8868_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　教育督导主管部门应当根据区域内学校布局、办学规模等情况科学合理划分教育督导责任区，明确责任督学，制定责任督学重点任务清单，并对责任督学进行业务指导和工作考核。 -/
def norm_a851c0dc8868_18 : Norm := ⟨"教育督导主管部门", "根据区域内学校布局、办学规模等情况科学合理划分教育督导责任区，明确责任督学，制定责任督学重点任务清单，并对责任督学进行业务指导和工作考核", .require⟩
theorem cases_a851c0dc8868_18 : Cases norm_a851c0dc8868_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　被督导单位应当根据督导意见书或者整改通知书的要求进行整改，并在规定时间内将整改情况报告教育督导主管部门。 -/
def norm_a851c0dc8868_21 : Norm := ⟨"被督导单位", "根据督导意见书或者整改通知书的要求进行整改，并在规定时间内将整改情况报告教育督导主管部门", .require⟩
theorem cases_a851c0dc8868_21 : Cases norm_a851c0dc8868_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　学校应当明确专门工作人员，对教育教学质量、师德师风、招生、学籍、安全、卫生、师生身体和心理健康等情况开展内部监督。 -/
def norm_a851c0dc8868_22 : Norm := ⟨"学校", "明确专门工作人员，对教育教学质量、师德师风、招生、学籍、安全、卫生、师生身体和心理健康等情况开展内部监督", .require⟩
theorem cases_a851c0dc8868_22 : Cases norm_a851c0dc8868_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　教育督导主管部门应当整合教育监管力量，建立教育督导与教育行政审批、执法、处罚的联动机制。 -/
def norm_a851c0dc8868_26 : Norm := ⟨"教育督导主管部门", "整合教育监管力量，建立教育督导与教育行政审批、执法、处罚的联动机制", .require⟩
theorem cases_a851c0dc8868_26 : Cases norm_a851c0dc8868_26 .aligned .opposed := obligation _ _

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
-/
/- 原文节选　第四条　市人民政府应当加强对数字化转型工作的领导，将数字化转型工作纳入国民经济和社会发展规划，保障数字化转型投入，制定数字化转型工作行动方案，建立议事协调机制，协调解决数字化转型中的重大问题。 -/
def norm_0274cc242b2c_4 : Norm := ⟨"市人民政府", "加强对数字化转型工作的领导，将数字化转型工作纳入国民经济和社会发展规划，保障数字化转型投入，制定数字化转型工作行动方案，建立议事协调机制，协调解决数字化转型中的重大问题", .require⟩
theorem cases_0274cc242b2c_4 : Cases norm_0274cc242b2c_4 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　数据主管部门应当会同有关部门推动建设全市统一的城市数字生活服务平台，支撑各类数字生活场景高效建设、弹性部署、快速迭代和持续稳定运营，提供个性化、实时化、场景化、内容化、互动化的消费和服务体验。 -/
def norm_0274cc242b2c_30 : Norm := ⟨"数据主管部门", "会同有关部门推动建设全市统一的城市数字生活服务平台，支撑各类数字生活场景高效建设、弹性部署、快速迭代和持续稳定运营，提供个性化、实时化、场景化、内容化、互动化的消费和服务体验", .require⟩
theorem cases_0274cc242b2c_30 : Cases norm_0274cc242b2c_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府及其有关部门应当推动建设社会公众数字身份管理体系，持续拓展数字身份在交通出行、医疗健康、文化旅游等公共管理和服务领域的功能，推动“多卡合一”“多码合一”“一码通城”，推进数字身份跨域互认。 -/
def norm_0274cc242b2c_31 : Norm := ⟨"市人民政府及其有关部门", "推动建设社会公众数字身份管理体系，持续拓展数字身份在交通出行、医疗健康、文化旅游等公共管理和服务领域的功能，推动“多卡合一”“多码合一”“一码通城”，推进数字身份跨域互认", .require⟩
theorem cases_0274cc242b2c_31 : Cases norm_0274cc242b2c_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　数据主管部门应当统筹推进各行业各领域一体规划建设政务应用系统，实现经济运行监测分析、智慧监管、市域治理、利企便民、生态环境等信息系统集约建设、集成管理、协同联动。 -/
def norm_0274cc242b2c_35 : Norm := ⟨"数据主管部门", "统筹推进各行业各领域一体规划建设政务应用系统，实现经济运行监测分析、智慧监管、市域治理、利企便民、生态环境等信息系统集约建设、集成管理、协同联动", .require⟩
theorem cases_0274cc242b2c_35 : Cases norm_0274cc242b2c_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府应当按照国家和省有关规定，探索建立公共数据授权运营机制，提高公共数据社会化开发利用水平。 -/
def norm_0274cc242b2c_42 : Norm := ⟨"市人民政府", "按照国家和省有关规定，探索建立公共数据授权运营机制，提高公共数据社会化开发利用水平", .require⟩
theorem cases_0274cc242b2c_42 : Cases norm_0274cc242b2c_42 .aligned .opposed := obligation _ _

end LocalLaw.Duty
