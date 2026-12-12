import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_ac889c8e4b5b_4 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_ac889c8e4b5b_4 : Cases norm_ac889c8e4b5b_4 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　市人民代表大会常务委员会法制工作机构应当定期将已公布施行的法规汇编成册。 -/
def norm_ac889c8e4b5b_66 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "定期将已公布施行的法规汇编成册", .require⟩
theorem cases_ac889c8e4b5b_66 : Cases norm_ac889c8e4b5b_66 .aligned .opposed := obligation _ _

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
-/
/- 原文节选　第四条　鹰潭市人民政府应当协调解决江西阳际峰保护区的保护和管理等工作中的重大问题，安排适当的保护资金。 -/
def norm_af16bb8c4a13_4 : Norm := ⟨"鹰潭市人民政府", "协调解决江西阳际峰保护区的保护和管理等工作中的重大问题，安排适当的保护资金", .require⟩
theorem cases_af16bb8c4a13_4 : Cases norm_af16bb8c4a13_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　贵溪市人民政府应当加强对江西阳际峰保护区工作的领导，将江西阳际峰保护区的保护和管理纳入国民经济和社会发展规划，制定并组织实施江西阳际峰保护区的保护和管理措施，将江西阳际峰保护区的保护和管理工作经费列入本级财政预算。 -/
def norm_af16bb8c4a13_5 : Norm := ⟨"贵溪市人民政府", "加强对江西阳际峰保护区工作的领导，将江西阳际峰保护区的保护和管理纳入国民经济和社会发展规划，制定并组织实施江西阳际峰保护区的保护和管理措施，将江西阳际峰保护区的保护和管理工作经费列入本级财政预算", .require⟩
theorem cases_af16bb8c4a13_5 : Cases norm_af16bb8c4a13_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　贵溪市人民政府应当建立健全江西阳际峰保护区联合保护机制，将保护区管理机构、林业、公安及其他有关部门，文坊镇、冷水镇、樟坪畲族乡人民政府，以及冷水林场、双圳林场等纳入成员单位，明确责任主体，加强工作协调。 -/
def norm_af16bb8c4a13_8 : Norm := ⟨"贵溪市人民政府", "建立健全江西阳际峰保护区联合保护机制，将保护区管理机构、林业、公安及其他有关部门，文坊镇、冷水镇、樟坪畲族乡人民政府，以及冷水林场、双圳林场等纳入成员单位，明确责任主体，加强工作协调", .require⟩
theorem cases_af16bb8c4a13_8 : Cases norm_af16bb8c4a13_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　贵溪市人民政府应当加强江西阳际峰保护区森林防灭火工作，落实森林防灭火属地责任，将江西阳际峰保护区森林防灭火纳入本级森林火灾防治方案。 -/
def norm_af16bb8c4a13_23 : Norm := ⟨"贵溪市人民政府", "加强江西阳际峰保护区森林防灭火工作，落实森林防灭火属地责任，将江西阳际峰保护区森林防灭火纳入本级森林火灾防治方案", .require⟩
theorem cases_af16bb8c4a13_23 : Cases norm_af16bb8c4a13_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　保护区管理机构应当建立完善巡护制度，组织巡护人员开展日常巡查工作，加强巡护站点建设。 -/
def norm_af16bb8c4a13_25 : Norm := ⟨"保护区管理机构", "建立完善巡护制度，组织巡护人员开展日常巡查工作，加强巡护站点建设", .require⟩
theorem cases_af16bb8c4a13_25 : Cases norm_af16bb8c4a13_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　保护区管理机构应当采取措施，加强对外来物种入侵的防范和应对，并做好动植物疫病监测，及时处置、报告疫情，严防带有疫病的动植物及其制品进出江西阳际峰保护区。 -/
def norm_af16bb8c4a13_26 : Norm := ⟨"保护区管理机构", "采取措施，加强对外来物种入侵的防范和应对，并做好动植物疫病监测，及时处置、报告疫情，严防带有疫病的动植物及其制品进出江西阳际峰保护区", .require⟩
theorem cases_af16bb8c4a13_26 : Cases norm_af16bb8c4a13_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　保护区管理机构应当加强江西阳际峰保护区访客管理和服务，合理确定访客容量，明确访客行为规范，按照国家有关规定提供必要的无障碍服务，完善访客安全保障和紧急救助等相关机制。 -/
def norm_af16bb8c4a13_29 : Norm := ⟨"保护区管理机构", "加强江西阳际峰保护区访客管理和服务，合理确定访客容量，明确访客行为规范，按照国家有关规定提供必要的无障碍服务，完善访客安全保障和紧急救助等相关机制", .require⟩
theorem cases_af16bb8c4a13_29 : Cases norm_af16bb8c4a13_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　保护区管理机构应当根据江西阳际峰保护区规划和周边居民生产生活状况，指导周边居民和经营者开展符合生态保护要求的生产经营活动。 -/
def norm_af16bb8c4a13_32 : Norm := ⟨"保护区管理机构", "根据江西阳际峰保护区规划和周边居民生产生活状况，指导周边居民和经营者开展符合生态保护要求的生产经营活动", .require⟩
theorem cases_af16bb8c4a13_32 : Cases norm_af16bb8c4a13_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　保护区管理机构应当加强科普教育场馆建设，编制具有江西阳际峰保护区特色的科普教材和视听资料，定期开展生态环境教育和科普教育活动。 -/
def norm_af16bb8c4a13_34 : Norm := ⟨"保护区管理机构", "加强科普教育场馆建设，编制具有江西阳际峰保护区特色的科普教材和视听资料，定期开展生态环境教育和科普教育活动", .require⟩
theorem cases_af16bb8c4a13_34 : Cases norm_af16bb8c4a13_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　保护区管理机构应当依法及时公开江西阳际峰保护区的保护和管理等工作情况，自觉接受社会监督和舆论监督。 -/
def norm_af16bb8c4a13_35 : Norm := ⟨"保护区管理机构", "依法及时公开江西阳际峰保护区的保护和管理等工作情况，自觉接受社会监督和舆论监督", .require⟩
theorem cases_af16bb8c4a13_35 : Cases norm_af16bb8c4a13_35 .aligned .opposed := obligation _ _

/- 《鹰潭市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
-/
/- 原文节选　第四条　市人民政府应当完善政务数据归集、共享、交换和应用机制。 -/
def norm_cb71a0211777_4 : Norm := ⟨"市人民政府", "完善政务数据归集、共享、交换和应用机制", .require⟩
theorem cases_cb71a0211777_4 : Cases norm_cb71a0211777_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当建立产品和服务标准化奖励制度，设立专项资金，推动市场主体、科研机构、教育机构和社会团体等单位以及个人开展或者参与相关领域标准化工作，提升市场主体竞争力。 -/
def norm_cb71a0211777_10 : Norm := ⟨"市人民政府", "建立产品和服务标准化奖励制度，设立专项资金，推动市场主体、科研机构、教育机构和社会团体等单位以及个人开展或者参与相关领域标准化工作，提升市场主体竞争力", .require⟩
theorem cases_cb71a0211777_10 : Cases norm_cb71a0211777_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当建立并完善促进知识产权发展的激励机制，设立专项资金，支持市场主体创造、保护和运用知识产权。 -/
def norm_cb71a0211777_11 : Norm := ⟨"市人民政府", "建立并完善促进知识产权发展的激励机制，设立专项资金，支持市场主体创造、保护和运用知识产权", .require⟩
theorem cases_cb71a0211777_11 : Cases norm_cb71a0211777_11 .aligned .opposed := obligation _ _

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
-/
/- 原文节选　第二十二条　水环境重点排污单位应当安装水污染物排放自动监测设备，与生态环境主管部门的监测设备联网，并保证监测设备正常运行。 -/
def norm_b61346a612a5_22 : Norm := ⟨"水环境重点排污单位", "安装水污染物排放自动监测设备，与生态环境主管部门的监测设备联网，并保证监测设备正常运行", .require⟩
theorem cases_b61346a612a5_22 : Cases norm_b61346a612a5_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　可能发生污染信江饮用水水源事故的企业事业单位应当编制应急预案，储备应急物资，定期进行演练。 -/
def norm_b61346a612a5_25 : Norm := ⟨"可能发生污染信江饮用水水源事故的企业事业单位", "编制应急预案，储备应急物资，定期进行演练", .require⟩
theorem cases_b61346a612a5_25 : Cases norm_b61346a612a5_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　鹰潭市生态环境主管部门应当会同有关部门，根据信江水环境承载能力、饮用水环境质量改善要求，企业事业单位排放污染物的种类、数量和浓度等因素，以及规定的筛选条件，于每年3月底前确定本行政区域内的水环境重点排污单位名录，并向社会公布。 -/
def norm_b61346a612a5_28 : Norm := ⟨"鹰潭市生态环境主管部门", "会同有关部门，根据信江水环境承载能力、饮用水环境质量改善要求，企业事业单位排放污染物的种类、数量和浓度等因素，以及规定的筛选条件，于每年3月底前确定本行政区域内的水环境重点排污单位名录，并向社会公布", .require⟩
theorem cases_b61346a612a5_28 : Cases norm_b61346a612a5_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　鹰潭市应急管理部门应当根据信江水环境质量状况，协调信江界牌航电枢纽管理机构开闸放水清库，净化水质。 -/
def norm_b61346a612a5_32 : Norm := ⟨"鹰潭市应急管理部门", "根据信江水环境质量状况，协调信江界牌航电枢纽管理机构开闸放水清库，净化水质", .require⟩
theorem cases_b61346a612a5_32 : Cases norm_b61346a612a5_32 .aligned .opposed := obligation _ _

/- 《鹰潭市大上清宫遗址保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9
-/
/- 原文节选　第八条　市人民政府应当将大上清宫遗址保护管理经费列入本级财政预算。 -/
def norm_af2cd6381c2d_8 : Norm := ⟨"市人民政府", "将大上清宫遗址保护管理经费列入本级财政预算", .require⟩
theorem cases_af2cd6381c2d_8 : Cases norm_af2cd6381c2d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当合理利用大上清宫遗址资源，在确保遗址安全的前提下，按照国家和省有关规定适度发展旅游，严格控制环境容量和游客接待规模。 -/
def norm_af2cd6381c2d_9 : Norm := ⟨"市人民政府", "合理利用大上清宫遗址资源，在确保遗址安全的前提下，按照国家和省有关规定适度发展旅游，严格控制环境容量和游客接待规模", .require⟩
theorem cases_af2cd6381c2d_9 : Cases norm_af2cd6381c2d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府文物主管部门应当加强对大上清宫遗址考古成果的整理、阐释、宣传，增强社会公众的历史文化认同感。 -/
def norm_af2cd6381c2d_10 : Norm := ⟨"市人民政府文物主管部门", "加强对大上清宫遗址考古成果的整理、阐释、宣传，增强社会公众的历史文化认同感", .require⟩
theorem cases_af2cd6381c2d_10 : Cases norm_af2cd6381c2d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　大上清宫遗址保护管理机构应当依法制定安全保护应急预案，建立健全管理制度，加强日常监测、巡查和维护，发现问题及时处置报告，确保大上清宫遗址的安全。 -/
def norm_af2cd6381c2d_11 : Norm := ⟨"大上清宫遗址保护管理机构", "依法制定安全保护应急预案，建立健全管理制度，加强日常监测、巡查和维护，发现问题及时处置报告，确保大上清宫遗址的安全", .require⟩
theorem cases_af2cd6381c2d_11 : Cases norm_af2cd6381c2d_11 .aligned .opposed := obligation _ _

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
-/
/- 原文节选　第七条　公民应当遵守法律法规、文明行为规范，恪守社会公德、职业道德、家庭美德和个人品德，维护社会公序良俗。 -/
def norm_5847a1d72e0f_7 : Norm := ⟨"公民", "遵守法律法规、文明行为规范，恪守社会公德、职业道德、家庭美德和个人品德，维护社会公序良俗", .require⟩
theorem cases_5847a1d72e0f_7 : Cases norm_5847a1d72e0f_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　窗口服务单位应当根据服务对象、服务范围等制定文明服务行为规范和管理办法，提供优质服务，树立窗口文明形象。 -/
def norm_5847a1d72e0f_25 : Norm := ⟨"窗口服务单位", "根据服务对象、服务范围等制定文明服务行为规范和管理办法，提供优质服务，树立窗口文明形象", .require⟩
theorem cases_5847a1d72e0f_25 : Cases norm_5847a1d72e0f_25 .aligned .opposed := obligation _ _

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
-/
/- 原文节选　第九条　市人民政府智慧城市主管部门应当会同有关部门，遵循突出特色、适度超前的原则，编制全市智慧城市发展总体规划以及信息基础设施、数字经济等跨部门、跨领域的智慧城市发展专项规划，报市人民政府批准后实施。 -/
def norm_bc6261e59dc5_9 : Norm := ⟨"市人民政府智慧城市主管部门", "会同有关部门，遵循突出特色、适度超前的原则，编制全市智慧城市发展总体规划以及信息基础设施、数字经济等跨部门、跨领域的智慧城市发展专项规划，报市人民政府批准后实施", .require⟩
theorem cases_bc6261e59dc5_9 : Cases norm_bc6261e59dc5_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当建设移动物联网等数字经济公共服务平台，提升数字经济产业服务能力，推进数字经济成果转化。 -/
def norm_bc6261e59dc5_22 : Norm := ⟨"市人民政府", "建设移动物联网等数字经济公共服务平台，提升数字经济产业服务能力，推进数字经济成果转化", .require⟩
theorem cases_bc6261e59dc5_22 : Cases norm_bc6261e59dc5_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府智慧城市主管部门应当会同有关部门，根据智慧城市发展总体规划，确立智能化社会治理的阶段性目标和重点领域，报市人民政府批准后实施，并组织推广智能化社会治理重点项目。 -/
def norm_bc6261e59dc5_29 : Norm := ⟨"市人民政府智慧城市主管部门", "会同有关部门，根据智慧城市发展总体规划，确立智能化社会治理的阶段性目标和重点领域，报市人民政府批准后实施，并组织推广智能化社会治理重点项目", .require⟩
theorem cases_bc6261e59dc5_29 : Cases norm_bc6261e59dc5_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当建设智慧城市决策指挥等综合性平台，整合公共安全、政务服务、市政管理等领域信息资源，促进城市治理智能化。 -/
def norm_bc6261e59dc5_31 : Norm := ⟨"市人民政府", "建设智慧城市决策指挥等综合性平台，整合公共安全、政务服务、市政管理等领域信息资源，促进城市治理智能化", .require⟩
theorem cases_bc6261e59dc5_31 : Cases norm_bc6261e59dc5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　公安机关应当加快构建城乡一体的公共安防视频监控体系，建设覆盖全市的智能监控网络，拓展监控网络覆盖面。 -/
def norm_bc6261e59dc5_34 : Norm := ⟨"公安机关", "加快构建城乡一体的公共安防视频监控体系，建设覆盖全市的智能监控网络，拓展监控网络覆盖面", .require⟩
theorem cases_bc6261e59dc5_34 : Cases norm_bc6261e59dc5_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　公安机关应当构建交通监测体系，开展交通运行状态监测预警、趋势分析以及智能管理决策，推广交通信息服务等智慧交通应用。 -/
def norm_bc6261e59dc5_35 : Norm := ⟨"公安机关", "构建交通监测体系，开展交通运行状态监测预警、趋势分析以及智能管理决策，推广交通信息服务等智慧交通应用", .require⟩
theorem cases_bc6261e59dc5_35 : Cases norm_bc6261e59dc5_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　应急管理和市场监督管理等负有安全生产监督管理职责的部门应当在职责范围内，构建安全生产、市场监督管理智能监管体系，加强对安全生产的全程监管。 -/
def norm_bc6261e59dc5_36 : Norm := ⟨"应急管理和市场监督管理等负有安全生产监督管理职责的部门", "在职责范围内，构建安全生产、市场监督管理智能监管体系，加强对安全生产的全程监管", .require⟩
theorem cases_bc6261e59dc5_36 : Cases norm_bc6261e59dc5_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　消防救援机构应当建立分级预警的消防大数据应用平台，构建火灾防控、应急响应的智能监控及指挥体系，推动重点场所消防设施进行物联网改造升级和智慧消防产品的普及应用，提高公共安全和应急处置水平。 -/
def norm_bc6261e59dc5_37 : Norm := ⟨"消防救援机构", "建立分级预警的消防大数据应用平台，构建火灾防控、应急响应的智能监控及指挥体系，推动重点场所消防设施进行物联网改造升级和智慧消防产品的普及应用，提高公共安全和应急处置水平", .require⟩
theorem cases_bc6261e59dc5_37 : Cases norm_bc6261e59dc5_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　生态环境主管部门应当建设覆盖全市的生态环境监测网络，构建企业污染物排放在线监测体系，实现生态环境监测、环境信息分析、环境质量管理智能化。 -/
def norm_bc6261e59dc5_38 : Norm := ⟨"生态环境主管部门", "建设覆盖全市的生态环境监测网络，构建企业污染物排放在线监测体系，实现生态环境监测、环境信息分析、环境质量管理智能化", .require⟩
theorem cases_bc6261e59dc5_38 : Cases norm_bc6261e59dc5_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　教育主管部门应当推广智慧教育，完善教育信息基础设施，创新教学模式、提升管理水平，实现优质教育资源共享。 -/
def norm_bc6261e59dc5_39 : Norm := ⟨"教育主管部门", "推广智慧教育，完善教育信息基础设施，创新教学模式、提升管理水平，实现优质教育资源共享", .require⟩
theorem cases_bc6261e59dc5_39 : Cases norm_bc6261e59dc5_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　卫生健康和医疗保障主管部门应当建立居民电子健康档案、电子病历等基础数据库，完善区域人口健康信息平台，统筹推进公共卫生、医疗服务、医疗保障、药品供应保障、人口计生等业务应用系统。 -/
def norm_bc6261e59dc5_40 : Norm := ⟨"卫生健康和医疗保障主管部门", "建立居民电子健康档案、电子病历等基础数据库，完善区域人口健康信息平台，统筹推进公共卫生、医疗服务、医疗保障、药品供应保障、人口计生等业务应用系统", .require⟩
theorem cases_bc6261e59dc5_40 : Cases norm_bc6261e59dc5_40 .aligned .opposed := obligation _ _

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
-/
/- 原文节选　第八条　自然资源部门应当在出具的规划设计条件通知书和核发的选址意见书、建设用地规划许可证、建设工程规划许可证中，列明建设项目的年径流总量控制率等海绵城市建设控制指标。 -/
def norm_d0f5bd8db979_8 : Norm := ⟨"自然资源部门", "在出具的规划设计条件通知书和核发的选址意见书、建设用地规划许可证、建设工程规划许可证中，列明建设项目的年径流总量控制率等海绵城市建设控制指标", .require⟩
theorem cases_d0f5bd8db979_8 : Cases norm_d0f5bd8db979_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　任何单位和个人不得非法侵占、损毁海绵城市设施。 -/
def norm_d0f5bd8db979_13 : Norm := ⟨"任何单位和个人", "非法侵占、损毁海绵城市设施", .forbid⟩
theorem cases_d0f5bd8db979_13 : Cases norm_d0f5bd8db979_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　市市场监管部门应当根据工作需要，报经省人民政府标准化主管部门批准，组织市住房和城乡建设、发展改革、自然资源、林业、水利、城市管理等部门，制定海绵城市建设地方标准。 -/
def norm_d0f5bd8db979_18 : Norm := ⟨"市市场监管部门", "根据工作需要，报经省人民政府标准化主管部门批准，组织市住房和城乡建设、发展改革、自然资源、林业、水利、城市管理等部门，制定海绵城市建设地方标准", .require⟩
theorem cases_d0f5bd8db979_18 : Cases norm_d0f5bd8db979_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市住房和城乡建设部门应当建立海绵城市建设专家库，组织专家参与海绵城市技术研究、技术指导、技术评审、人员培训和论证等工作。 -/
def norm_d0f5bd8db979_19 : Norm := ⟨"市住房和城乡建设部门", "建立海绵城市建设专家库，组织专家参与海绵城市技术研究、技术指导、技术评审、人员培训和论证等工作", .require⟩
theorem cases_d0f5bd8db979_19 : Cases norm_d0f5bd8db979_19 .aligned .opposed := obligation _ _

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
-/
/- 原文节选　第三条　各级人民政府应当对本行政区域内耕地污染防治和安全利用负责。 -/
def norm_b9c1d544fdb0_3 : Norm := ⟨"各级人民政府", "对本行政区域内耕地污染防治和安全利用负责", .require⟩
theorem cases_b9c1d544fdb0_3 : Cases norm_b9c1d544fdb0_3 .aligned .opposed := obligation _ _

/- 原文节选　第八条　采矿权人应当在开采、选矿、运输、仓储等活动中，按照矿山地质环境保护、恢复治理与土地复垦方案和水土保持方案、环境影响评价文件等要求，实施各项污染防治措施，防止废气、废水、尾矿、废石等对周边耕地造成污染。 -/
def norm_b9c1d544fdb0_8 : Norm := ⟨"采矿权人", "在开采、选矿、运输、仓储等活动中，按照矿山地质环境保护、恢复治理与土地复垦方案和水土保持方案、环境影响评价文件等要求，实施各项污染防治措施，防止废气、废水、尾矿、废石等对周边耕地造成污染", .require⟩
theorem cases_b9c1d544fdb0_8 : Cases norm_b9c1d544fdb0_8 .aligned .opposed := obligation _ _

end LocalLaw.Duty
