import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
-/
/- 原文节选　第六条　市人民政府应当加强与周边区域的沟通协作，统筹跨区域旅游资源开发，建立健全区域旅游合作和数据共享机制，推进跨区域旅游宣传推广、产品开发、市场共建、品牌共育等合作。 -/
def norm_97b272618250_6 : Norm := ⟨"市人民政府", "加强与周边区域的沟通协作，统筹跨区域旅游资源开发，建立健全区域旅游合作和数据共享机制，推进跨区域旅游宣传推广、产品开发、市场共建、品牌共育等合作", .require⟩
theorem cases_97b272618250_6 : Cases norm_97b272618250_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当围绕太行山水、晋城古堡、炎帝文化等特色旅游资源，确定本市旅游品牌形象，建立跨部门、跨行业的旅游品牌形象推广机制。 -/
def norm_97b272618250_7 : Norm := ⟨"市人民政府", "围绕太行山水、晋城古堡、炎帝文化等特色旅游资源，确定本市旅游品牌形象，建立跨部门、跨行业的旅游品牌形象推广机制", .require⟩
theorem cases_97b272618250_7 : Cases norm_97b272618250_7 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府文化和旅游主管部门应当会同统计部门完善旅游统计指标和调查方法，开展全域旅游运行监测，及时向社会发布相关旅游统计信息。 -/
def norm_97b272618250_41 : Norm := ⟨"市人民政府文化和旅游主管部门", "会同统计部门完善旅游统计指标和调查方法，开展全域旅游运行监测，及时向社会发布相关旅游统计信息", .require⟩
theorem cases_97b272618250_41 : Cases norm_97b272618250_41 .aligned .opposed := obligation _ _

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
-/
/- 原文节选　第十条　市人民政府应当按照国家规定建设单项或者综合类体育场馆。 -/
def norm_3d0e9796345c_10 : Norm := ⟨"市人民政府", "按照国家规定建设单项或者综合类体育场馆", .require⟩
theorem cases_3d0e9796345c_10 : Cases norm_3d0e9796345c_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　全民健身场地设施管理单位应当向公众公示其服务内容和开放时间。 -/
def norm_3d0e9796345c_20 : Norm := ⟨"全民健身场地设施管理单位", "向公众公示其服务内容和开放时间", .require⟩
theorem cases_3d0e9796345c_20 : Cases norm_3d0e9796345c_20 .aligned .opposed := obligation _ _

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
-/
/- 原文节选　第十八条　任何单位和个人不得擅自拆除、迁移、占用公共交通设施。 -/
def norm_efc1c5e5ae5d_18 : Norm := ⟨"任何单位和个人", "擅自拆除、迁移、占用公共交通设施", .forbid⟩
theorem cases_efc1c5e5ae5d_18 : Cases norm_efc1c5e5ae5d_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　交通运输主管部门应当与取得线路经营权的经营企业签订公共交通线路特许经营协议，并向社会公开。 -/
def norm_efc1c5e5ae5d_23 : Norm := ⟨"交通运输主管部门", "与取得线路经营权的经营企业签订公共交通线路特许经营协议，并向社会公开", .require⟩
theorem cases_efc1c5e5ae5d_23 : Cases norm_efc1c5e5ae5d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　交通运输主管部门应当会同公安机关交通管理部门、公共交通经营企业，广泛听取公众、专家和相关部门的意见，确定公共交通线路并向社会公告。 -/
def norm_efc1c5e5ae5d_28 : Norm := ⟨"交通运输主管部门", "会同公安机关交通管理部门、公共交通经营企业，广泛听取公众、专家和相关部门的意见，确定公共交通线路并向社会公告", .require⟩
theorem cases_efc1c5e5ae5d_28 : Cases norm_efc1c5e5ae5d_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　交通运输主管部门应当定期组织公共交通客流调查和线路普查，通过论证会、听证会或者其他形式，征求有关部门、公众、专家和经营者对线路、站点设置的意见，对线网布局状况进行评估。 -/
def norm_efc1c5e5ae5d_31 : Norm := ⟨"交通运输主管部门", "定期组织公共交通客流调查和线路普查，通过论证会、听证会或者其他形式，征求有关部门、公众、专家和经营者对线路、站点设置的意见，对线网布局状况进行评估", .require⟩
theorem cases_efc1c5e5ae5d_31 : Cases norm_efc1c5e5ae5d_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　交通运输主管部门应当会同发展和改革、财政、国有资产管理等部门，建立公共交通综合考核和评议制度，每年对公共交通经营企业进行年度考核和评议，考核和评议结果作为衡量其运营绩效、发放政府补贴以及公共交通经营企业经营权期限届满重新授予经营权的重要依据，并向社会公布。 -/
def norm_efc1c5e5ae5d_39 : Norm := ⟨"交通运输主管部门", "会同发展和改革、财政、国有资产管理等部门，建立公共交通综合考核和评议制度，每年对公共交通经营企业进行年度考核和评议，考核和评议结果作为衡量其运营绩效、发放政府补贴以及公共交通经营企业经营权期限届满重新授予经营权的重要依据，并向社会公布", .require⟩
theorem cases_efc1c5e5ae5d_39 : Cases norm_efc1c5e5ae5d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　公安部门应当明确专门机构，负责维护城市公共交通及其停车场（站、点）、区间等范围的治安秩序，打击违法犯罪活动，保障乘客和客运从业人员的生命财产以及其他合法权益不受侵害。 -/
def norm_efc1c5e5ae5d_41 : Norm := ⟨"公安部门", "明确专门机构，负责维护城市公共交通及其停车场（站、点）、区间等范围的治安秩序，打击违法犯罪活动，保障乘客和客运从业人员的生命财产以及其他合法权益不受侵害", .require⟩
theorem cases_efc1c5e5ae5d_41 : Cases norm_efc1c5e5ae5d_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　公安机关交通管理部门应当会同交通运输主管部门完善公交车视频监控系统，对违法占用公共交通道路的行为及时取证，保障公共交通车辆通畅运行。 -/
def norm_efc1c5e5ae5d_42 : Norm := ⟨"公安机关交通管理部门", "会同交通运输主管部门完善公交车视频监控系统，对违法占用公共交通道路的行为及时取证，保障公共交通车辆通畅运行", .require⟩
theorem cases_efc1c5e5ae5d_42 : Cases norm_efc1c5e5ae5d_42 .aligned .opposed := obligation _ _

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
-/
/- 原文节选　第二十四条　设立养老机构应当依法办理登记，并到民政部门进行备案。 -/
def norm_63739f6a5d7f_24 : Norm := ⟨"设立养老机构", "依法办理登记，并到民政部门进行备案", .require⟩
theorem cases_63739f6a5d7f_24 : Cases norm_63739f6a5d7f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　养老机构应当按照建筑、消防、食品安全、医疗卫生、特种设备等法律、法规和强制性标准开展服务活动。 -/
def norm_63739f6a5d7f_25 : Norm := ⟨"养老机构", "按照建筑、消防、食品安全、医疗卫生、特种设备等法律、法规和强制性标准开展服务活动", .require⟩
theorem cases_63739f6a5d7f_25 : Cases norm_63739f6a5d7f_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　养老机构应当建立入院评估制度，根据老年人能力评估标准，对入住老年人的健康状况进行评估，实施分级分类服务。 -/
def norm_63739f6a5d7f_27 : Norm := ⟨"养老机构", "建立入院评估制度，根据老年人能力评估标准，对入住老年人的健康状况进行评估，实施分级分类服务", .require⟩
theorem cases_63739f6a5d7f_27 : Cases norm_63739f6a5d7f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　养老机构应当与养老服务工作人员依法签订聘用合同或者劳动合同，改善工作条件，加强劳动保护和职业防护，依法为养老服务从业人员缴纳社会保险费，并安排其定期进行健康检查。 -/
def norm_63739f6a5d7f_28 : Norm := ⟨"养老机构", "与养老服务工作人员依法签订聘用合同或者劳动合同，改善工作条件，加强劳动保护和职业防护，依法为养老服务从业人员缴纳社会保险费，并安排其定期进行健康检查", .require⟩
theorem cases_63739f6a5d7f_28 : Cases norm_63739f6a5d7f_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　养老机构应当依法建立健全消防、安全值守、设施设备、食品药品、卫生消毒、传染病防治等安全管理制度，开展经常性安全检查，制定突发事件应急预案，定期组织应急演练，及时消除安全隐患。 -/
def norm_63739f6a5d7f_30 : Norm := ⟨"养老机构", "依法建立健全消防、安全值守、设施设备、食品药品、卫生消毒、传染病防治等安全管理制度，开展经常性安全检查，制定突发事件应急预案，定期组织应急演练，及时消除安全隐患", .require⟩
theorem cases_63739f6a5d7f_30 : Cases norm_63739f6a5d7f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　养老机构不得以还本付息、给付回报或者约定回购等涉嫌非法集资的方式，开展养老服务产品、养老公寓、预售卡、优惠卡，或者投资养老服务项目的销售活动。 -/
def norm_63739f6a5d7f_32 : Norm := ⟨"养老机构", "以还本付息、给付回报或者约定回购等涉嫌非法集资的方式，开展养老服务产品、养老公寓、预售卡、优惠卡，或者投资养老服务项目的销售活动", .forbid⟩
theorem cases_63739f6a5d7f_32 : Cases norm_63739f6a5d7f_32 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　养老机构应当提高护理型床位比例，科学配备护理人员。 -/
def norm_63739f6a5d7f_33 : Norm := ⟨"养老机构", "提高护理型床位比例，科学配备护理人员", .require⟩
theorem cases_63739f6a5d7f_33 : Cases norm_63739f6a5d7f_33 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　养老服务行业组织应当加强行业自律和诚信建设，制定行业服务规范，推动养老服务标准实施，规范服务行为，提升服务质量。 -/
def norm_63739f6a5d7f_55 : Norm := ⟨"养老服务行业组织", "加强行业自律和诚信建设，制定行业服务规范，推动养老服务标准实施，规范服务行为，提升服务质量", .require⟩
theorem cases_63739f6a5d7f_55 : Cases norm_63739f6a5d7f_55 .aligned .opposed := obligation _ _

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
-/
/- 原文节选　第十九条　市人民政府住房和城乡建设主管部门应当会同规划和自然资源、农业农村等部门因地制宜编制农村自建房通用设计图集，注重体现乡村建筑风格和风貌特色，供农村村民免费使用。 -/
def norm_f22978287496_19 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "会同规划和自然资源、农业农村等部门因地制宜编制农村自建房通用设计图集，注重体现乡村建筑风格和风貌特色，供农村村民免费使用", .require⟩
theorem cases_f22978287496_19 : Cases norm_f22978287496_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　施工单位不得为未取得集体建设用地审批和乡村建设规划许可的建房人提供施工服务。 -/
def norm_f22978287496_24 : Norm := ⟨"施工单位", "为未取得集体建设用地审批和乡村建设规划许可的建房人提供施工服务", .forbid⟩
theorem cases_f22978287496_24 : Cases norm_f22978287496_24 .opposed .aligned := prohibition _ _

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
-/
/- 原文节选　第九条　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。 -/
def norm_a4984693d1e8_9 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_a4984693d1e8_9 : Cases norm_a4984693d1e8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当将立法经费列入本级财政预算，并予以保障。 -/
def norm_a4984693d1e8_10 : Norm := ⟨"市人民政府", "将立法经费列入本级财政预算，并予以保障", .require⟩
theorem cases_a4984693d1e8_10 : Cases norm_a4984693d1e8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民代表大会常务委员会应当在本届任期第一年的上半年编制五年立法规划，在每年的第四季度编制下年度立法计划，加强对立法工作的统筹安排。 -/
def norm_a4984693d1e8_17 : Norm := ⟨"市人民代表大会常务委员会", "在本届任期第一年的上半年编制五年立法规划，在每年的第四季度编制下年度立法计划，加强对立法工作的统筹安排", .require⟩
theorem cases_a4984693d1e8_17 : Cases norm_a4984693d1e8_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民代表大会常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_a4984693d1e8_26 : Norm := ⟨"市人民代表大会常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_a4984693d1e8_26 : Cases norm_a4984693d1e8_26 .aligned .opposed := obligation _ _

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
-/
/- 原文节选　第九条　公共供水单位应当对城市供水水质负责，确保供水设施安全可靠运行。 -/
def norm_5800c291cb21_9 : Norm := ⟨"公共供水单位", "对城市供水水质负责，确保供水设施安全可靠运行", .require⟩
theorem cases_5800c291cb21_9 : Cases norm_5800c291cb21_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公共供水单位应当建立健全水质检测和报告制度，根据供水规模设立标准化检测机构，配备专职检测人员，按照国家规定的检测标准和程序对原水、工序水、出厂水、管网水、用户终端水的水质进行检测。 -/
def norm_5800c291cb21_11 : Norm := ⟨"公共供水单位", "建立健全水质检测和报告制度，根据供水规模设立标准化检测机构，配备专职检测人员，按照国家规定的检测标准和程序对原水、工序水、出厂水、管网水、用户终端水的水质进行检测", .require⟩
theorem cases_5800c291cb21_11 : Cases norm_5800c291cb21_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　城市供水行政主管部门应当会同同级发展和改革、规划和自然资源、生态环境、水行政等部门共同编制城市供水专项规划，报本级人民政府批准后，由城市供水行政主管部门组织实施。 -/
def norm_5800c291cb21_12 : Norm := ⟨"城市供水行政主管部门", "会同同级发展和改革、规划和自然资源、生态环境、水行政等部门共同编制城市供水专项规划，报本级人民政府批准后，由城市供水行政主管部门组织实施", .require⟩
theorem cases_5800c291cb21_12 : Cases norm_5800c291cb21_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公共供水单位应当按照国家有关技术标准要求设置公共消火栓（含消防水鹤）。 -/
def norm_5800c291cb21_19 : Norm := ⟨"公共供水单位", "按照国家有关技术标准要求设置公共消火栓（含消防水鹤）", .require⟩
theorem cases_5800c291cb21_19 : Cases norm_5800c291cb21_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市供水行政主管部门应当建立健全城市公共供水管网漏损控制制度，完善漏损考核体系，不断提升城市公共供水管网漏损控制水平。 -/
def norm_5800c291cb21_20 : Norm := ⟨"城市供水行政主管部门", "建立健全城市公共供水管网漏损控制制度，完善漏损考核体系，不断提升城市公共供水管网漏损控制水平", .require⟩
theorem cases_5800c291cb21_20 : Cases norm_5800c291cb21_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公共供水单位应当按照国家规定设置城市公共供水管网测压点，做好水压监测，确保城市供水管网压力符合国家规定的标准。 -/
def norm_5800c291cb21_22 : Norm := ⟨"公共供水单位", "按照国家规定设置城市公共供水管网测压点，做好水压监测，确保城市供水管网压力符合国家规定的标准", .require⟩
theorem cases_5800c291cb21_22 : Cases norm_5800c291cb21_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公共供水单位应当将服务区域以及服务项目名称、办理程序、期限、需提交的资料、收费项目名称、标准等事项，在互联网以及营业场所公示。 -/
def norm_5800c291cb21_24 : Norm := ⟨"公共供水单位", "将服务区域以及服务项目名称、办理程序、期限、需提交的资料、收费项目名称、标准等事项，在互联网以及营业场所公示", .require⟩
theorem cases_5800c291cb21_24 : Cases norm_5800c291cb21_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公共供水单位应当为用户安装检定合格的结算水表，并按照国家规定的周期进行检定或者到期轮换。 -/
def norm_5800c291cb21_28 : Norm := ⟨"公共供水单位", "为用户安装检定合格的结算水表，并按照国家规定的周期进行检定或者到期轮换", .require⟩
theorem cases_5800c291cb21_28 : Cases norm_5800c291cb21_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公共供水单位应当建立健全供水安全管理制度，加强对供水设施的巡查和经常性维护。 -/
def norm_5800c291cb21_33 : Norm := ⟨"公共供水单位", "建立健全供水安全管理制度，加强对供水设施的巡查和经常性维护", .require⟩
theorem cases_5800c291cb21_33 : Cases norm_5800c291cb21_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　居民二次供水设施管理和维护单位应当按照规定的供水水压标准，保持不间断供水。 -/
def norm_5800c291cb21_44 : Norm := ⟨"居民二次供水设施管理和维护单位", "按照规定的供水水压标准，保持不间断供水", .require⟩
theorem cases_5800c291cb21_44 : Cases norm_5800c291cb21_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　居民二次供水设施管理和维护单位应当保证二次供水水质符合国家规定的饮用水卫生标准。 -/
def norm_5800c291cb21_45 : Norm := ⟨"居民二次供水设施管理和维护单位", "保证二次供水水质符合国家规定的饮用水卫生标准", .require⟩
theorem cases_5800c291cb21_45 : Cases norm_5800c291cb21_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　居民二次供水设施管理和维护人员应当具备相应的专业技能，熟悉设施的技术性能和运行要求，严格遵守操作规程。 -/
def norm_5800c291cb21_47 : Norm := ⟨"居民二次供水设施管理和维护人员", "具备相应的专业技能，熟悉设施的技术性能和运行要求，严格遵守操作规程", .require⟩
theorem cases_5800c291cb21_47 : Cases norm_5800c291cb21_47 .aligned .opposed := obligation _ _

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
-/
/- 原文节选　第二十条　任何单位和个人不得擅自改变城市绿化规划用地性质或者破坏绿化规划用地的地形、地貌、水体和植被。 -/
def norm_2d6f0502d85c_20 : Norm := ⟨"任何单位和个人", "擅自改变城市绿化规划用地性质或者破坏绿化规划用地的地形、地貌、水体和植被", .forbid⟩
theorem cases_2d6f0502d85c_20 : Cases norm_2d6f0502d85c_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　城市绿化主管部门应当建立虫情、病情和疫情的测报、防治制度，对病虫害进行综合防治。 -/
def norm_2d6f0502d85c_22 : Norm := ⟨"城市绿化主管部门", "建立虫情、病情和疫情的测报、防治制度，对病虫害进行综合防治", .require⟩
theorem cases_2d6f0502d85c_22 : Cases norm_2d6f0502d85c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自砍伐、迁移、损害城市规划区内的树木。 -/
def norm_2d6f0502d85c_24 : Norm := ⟨"任何单位和个人", "擅自砍伐、迁移、损害城市规划区内的树木", .forbid⟩
theorem cases_2d6f0502d85c_24 : Cases norm_2d6f0502d85c_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　城市绿化主管部门和城市管理部门应当定期对附属绿地建设进行监督巡查，发现未按规定进行建设的行为，及时告知项目单位进行整改，拒不整改的，由城市管理部门处理。 -/
def norm_2d6f0502d85c_28 : Norm := ⟨"城市绿化主管部门和城市管理部门", "定期对附属绿地建设进行监督巡查，发现未按规定进行建设的行为，及时告知项目单位进行整改，拒不整改的，由城市管理部门处理", .require⟩
theorem cases_2d6f0502d85c_28 : Cases norm_2d6f0502d85c_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市绿化主管部门应当加强本行政区域内城市绿化工程建设的事中事后监管，建立工程质量安全和诚信行为动态监管体制，并做好绿化市场信用的归集、认定、公开、评价和使用等相关工作。 -/
def norm_2d6f0502d85c_29 : Norm := ⟨"城市绿化主管部门", "加强本行政区域内城市绿化工程建设的事中事后监管，建立工程质量安全和诚信行为动态监管体制，并做好绿化市场信用的归集、认定、公开、评价和使用等相关工作", .require⟩
theorem cases_2d6f0502d85c_29 : Cases norm_2d6f0502d85c_29 .aligned .opposed := obligation _ _

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
-/
/- 原文节选　第八条　公立基层医疗卫生机构应当对医疗技术人员实行岗位设置管理制度和全员聘用制度，并按照规定特设全科医生岗位。 -/
def norm_e566fd6e885a_8 : Norm := ⟨"公立基层医疗卫生机构", "对医疗技术人员实行岗位设置管理制度和全员聘用制度，并按照规定特设全科医生岗位", .require⟩
theorem cases_e566fd6e885a_8 : Cases norm_e566fd6e885a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　基层医疗卫生机构应当按照国家和省有关规定，提供常见病、多发病的诊疗和部分疾病的康复、护理，接收医院转诊患者，向医院转诊超出自身服务能力的患者等基本医疗服务。 -/
def norm_e566fd6e885a_18 : Norm := ⟨"基层医疗卫生机构", "按照国家和省有关规定，提供常见病、多发病的诊疗和部分疾病的康复、护理，接收医院转诊患者，向医院转诊超出自身服务能力的患者等基本医疗服务", .require⟩
theorem cases_e566fd6e885a_18 : Cases norm_e566fd6e885a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　基层医疗卫生机构应当坚持中西医并重，扩大中医药服务供给，在治未病、疾病治疗、康复等领域规范开展中医药服务。 -/
def norm_e566fd6e885a_21 : Norm := ⟨"基层医疗卫生机构", "坚持中西医并重，扩大中医药服务供给，在治未病、疾病治疗、康复等领域规范开展中医药服务", .require⟩
theorem cases_e566fd6e885a_21 : Cases norm_e566fd6e885a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　基层医疗卫生机构应当坚持基本药物主导地位。 -/
def norm_e566fd6e885a_22 : Norm := ⟨"基层医疗卫生机构", "坚持基本药物主导地位", .require⟩
theorem cases_e566fd6e885a_22 : Cases norm_e566fd6e885a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　基层医疗卫生机构应当按照国家相关规定建立家庭医生团队，开展家庭医生签约服务，满足群众差别化、个性化的服务需求。 -/
def norm_e566fd6e885a_23 : Norm := ⟨"基层医疗卫生机构", "按照国家相关规定建立家庭医生团队，开展家庭医生签约服务，满足群众差别化、个性化的服务需求", .require⟩
theorem cases_e566fd6e885a_23 : Cases norm_e566fd6e885a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　基层医疗卫生机构应当严格按照核准的诊疗科目和执业范围从事诊疗活动，预防医疗过错和医疗事故，确保医疗安全。 -/
def norm_e566fd6e885a_26 : Norm := ⟨"基层医疗卫生机构", "严格按照核准的诊疗科目和执业范围从事诊疗活动，预防医疗过错和医疗事故，确保医疗安全", .require⟩
theorem cases_e566fd6e885a_26 : Cases norm_e566fd6e885a_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　基层医疗卫生机构应当按照国家和省有关规定，免费向辖区内公民提供居民健康档案管理、健康教育、重点人群的健康管理等基本公共卫生服务。 -/
def norm_e566fd6e885a_27 : Norm := ⟨"基层医疗卫生机构", "按照国家和省有关规定，免费向辖区内公民提供居民健康档案管理、健康教育、重点人群的健康管理等基本公共卫生服务", .require⟩
theorem cases_e566fd6e885a_27 : Cases norm_e566fd6e885a_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　基层医疗卫生机构应当严格执行国家和省基本公共卫生服务规范，接受疾病预防控制、妇幼保健、精神卫生、职业病防治、卫生监督等机构的相关业务指导，提供均等、便民、优质的基本公共卫生服务。 -/
def norm_e566fd6e885a_28 : Norm := ⟨"基层医疗卫生机构", "严格执行国家和省基本公共卫生服务规范，接受疾病预防控制、妇幼保健、精神卫生、职业病防治、卫生监督等机构的相关业务指导，提供均等、便民、优质的基本公共卫生服务", .require⟩
theorem cases_e566fd6e885a_28 : Cases norm_e566fd6e885a_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　基层医疗卫生机构应当为辖区内常住居民及常住6个月以上的流动人口，建立城乡居民电子健康档案，负责健康档案的维护、更新及管理。 -/
def norm_e566fd6e885a_29 : Norm := ⟨"基层医疗卫生机构", "为辖区内常住居民及常住6个月以上的流动人口，建立城乡居民电子健康档案，负责健康档案的维护、更新及管理", .require⟩
theorem cases_e566fd6e885a_29 : Cases norm_e566fd6e885a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　基层医疗卫生机构应当采取多种形式开展健康教育，宣传普及健康知识和技能，弘扬中医药文化，引导居民养成文明健康生活方式，提高居民健康素养水平。 -/
def norm_e566fd6e885a_30 : Norm := ⟨"基层医疗卫生机构", "采取多种形式开展健康教育，宣传普及健康知识和技能，弘扬中医药文化，引导居民养成文明健康生活方式，提高居民健康素养水平", .require⟩
theorem cases_e566fd6e885a_30 : Cases norm_e566fd6e885a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　基层医疗卫生机构应当以六周岁以下儿童、孕产妇、老年人、高血压患者、II型糖尿病患者、严重精神障碍患者和肺结核患者等人群为重点，定期开展随访、宣教、体检、评估等健康管理服务，实施健康信息监测和动态跟踪管理。 -/
def norm_e566fd6e885a_31 : Norm := ⟨"基层医疗卫生机构", "以六周岁以下儿童、孕产妇、老年人、高血压患者、II型糖尿病患者、严重精神障碍患者和肺结核患者等人群为重点，定期开展随访、宣教、体检、评估等健康管理服务，实施健康信息监测和动态跟踪管理", .require⟩
theorem cases_e566fd6e885a_31 : Cases norm_e566fd6e885a_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　基层医疗卫生机构应当按照要求设置规范化的预防接种门诊，推行分时段预约服务，加强风险防范与应急处置，统筹做好传染病暴发流行期间的应急接种和日常预防接种工作。 -/
def norm_e566fd6e885a_32 : Norm := ⟨"基层医疗卫生机构", "按照要求设置规范化的预防接种门诊，推行分时段预约服务，加强风险防范与应急处置，统筹做好传染病暴发流行期间的应急接种和日常预防接种工作", .require⟩
theorem cases_e566fd6e885a_32 : Cases norm_e566fd6e885a_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　基层医疗卫生机构应当按照国家和省有关法律法规，协助专业公共卫生机构等单位开展传染病疫情和突发公共卫生事件的风险排查、信息收集报告、健康监测、社区防控、流行病学调查等处置工作。 -/
def norm_e566fd6e885a_33 : Norm := ⟨"基层医疗卫生机构", "按照国家和省有关法律法规，协助专业公共卫生机构等单位开展传染病疫情和突发公共卫生事件的风险排查、信息收集报告、健康监测、社区防控、流行病学调查等处置工作", .require⟩
theorem cases_e566fd6e885a_33 : Cases norm_e566fd6e885a_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　基层医疗卫生机构应当在专业公共卫生机构的指导下，按照工作要求开展肿瘤筛查、慢性疾病危险因素调查等其他公共卫生服务。 -/
def norm_e566fd6e885a_34 : Norm := ⟨"基层医疗卫生机构", "在专业公共卫生机构的指导下，按照工作要求开展肿瘤筛查、慢性疾病危险因素调查等其他公共卫生服务", .require⟩
theorem cases_e566fd6e885a_34 : Cases norm_e566fd6e885a_34 .aligned .opposed := obligation _ _

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
-/
/- 原文节选　第七条　市人民政府应当根据省人民政府确定的重点大气污染物排放总量控制指标，结合本市环境质量状况、产业结构，制定重点大气污染物排放总量削减计划。 -/
def norm_4a6dbf91c731_7 : Norm := ⟨"市人民政府", "根据省人民政府确定的重点大气污染物排放总量控制指标，结合本市环境质量状况、产业结构，制定重点大气污染物排放总量削减计划", .require⟩
theorem cases_4a6dbf91c731_7 : Cases norm_4a6dbf91c731_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　环境保护主管部门和其他负有大气环境保护监督管理职责的部门应当将企业事业单位和其他生产经营者的大气环境违法信息纳入社会诚信档案。 -/
def norm_4a6dbf91c731_10 : Norm := ⟨"环境保护主管部门和其他负有大气环境保护监督管理职责的部门", "将企业事业单位和其他生产经营者的大气环境违法信息纳入社会诚信档案", .require⟩
theorem cases_4a6dbf91c731_10 : Cases norm_4a6dbf91c731_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　重点排污单位应当根据市、县（市、区）人民政府制定的重污染天气应急预案，制定重污染天气应对方案，并按规定向企业所在地的市、县（市、区）环境保护主管部门备案。 -/
def norm_4a6dbf91c731_15 : Norm := ⟨"重点排污单位", "根据市、县（市、区）人民政府制定的重污染天气应急预案，制定重污染天气应对方案，并按规定向企业所在地的市、县（市、区）环境保护主管部门备案", .require⟩
theorem cases_4a6dbf91c731_15 : Cases norm_4a6dbf91c731_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染。 -/
def norm_4a6dbf91c731_31 : Norm := ⟨"排放油烟的餐饮服务业经营者", "安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_4a6dbf91c731_31 : Cases norm_4a6dbf91c731_31 .aligned .opposed := obligation _ _

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
-/
/- 原文节选　第九条　市人民政府应当组织编制太行古堡群保护总体规划。 -/
def norm_ac4325271650_9 : Norm := ⟨"市人民政府", "组织编制太行古堡群保护总体规划", .require⟩
theorem cases_ac4325271650_9 : Cases norm_ac4325271650_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当建立太行古堡群保护名录，制发统一的保护标志。 -/
def norm_ac4325271650_17 : Norm := ⟨"市人民政府", "建立太行古堡群保护名录，制发统一的保护标志", .require⟩
theorem cases_ac4325271650_17 : Cases norm_ac4325271650_17 .aligned .opposed := obligation _ _

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
-/
/- 原文节选　第八条　市人民政府水行政主管部门应当会同有关部门编制泉域水资源保护规划和保护方案，经市人民政府批准后公布实施，并按照规定备案。 -/
def norm_9391715c42a3_8 : Norm := ⟨"市人民政府水行政主管部门", "会同有关部门编制泉域水资源保护规划和保护方案，经市人民政府批准后公布实施，并按照规定备案", .require⟩
theorem cases_9391715c42a3_8 : Cases norm_9391715c42a3_8 .aligned .opposed := obligation _ _

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
-/
/- 原文节选　第二十条　学校应当加强文明校园建设，营造文明养成教育氛围，保障学生健康成长。 -/
def norm_e810d1c5a589_20 : Norm := ⟨"学校", "加强文明校园建设，营造文明养成教育氛围，保障学生健康成长", .require⟩
theorem cases_e810d1c5a589_20 : Cases norm_e810d1c5a589_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　行政执法部门应当健全完善岗位工作规范，提高行政效能，提升服务质量和文明执法水平。 -/
def norm_e810d1c5a589_22 : Norm := ⟨"行政执法部门", "健全完善岗位工作规范，提高行政效能，提升服务质量和文明执法水平", .require⟩
theorem cases_e810d1c5a589_22 : Cases norm_e810d1c5a589_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　政务服务中心等窗口行业部门应当文明服务，制定相关文明行为规范，保持卫生整洁，秩序井然。 -/
def norm_e810d1c5a589_23 : Norm := ⟨"政务服务中心等窗口行业部门", "文明服务，制定相关文明行为规范，保持卫生整洁，秩序井然", .require⟩
theorem cases_e810d1c5a589_23 : Cases norm_e810d1c5a589_23 .aligned .opposed := obligation _ _

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
-/
/- 原文节选　第九条　停车管理主管部门应当根据国土空间总体规划，结合城市建设发展和道路交通安全管理要求，会同发展和改革、规划和自然资源、住房和城乡建设、交通运输等部门，科学合理编制停车场专项规划，报本级人民政府批准后纳入控制性详细规划。 -/
def norm_75f9b2eea2da_9 : Norm := ⟨"停车管理主管部门", "根据国土空间总体规划，结合城市建设发展和道路交通安全管理要求，会同发展和改革、规划和自然资源、住房和城乡建设、交通运输等部门，科学合理编制停车场专项规划，报本级人民政府批准后纳入控制性详细规划", .require⟩
theorem cases_75f9b2eea2da_9 : Cases norm_75f9b2eea2da_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　停车管理主管部门应当根据停车场专项规划，编制公共停车场年度建设计划，报本级人民政府批准。 -/
def norm_75f9b2eea2da_10 : Norm := ⟨"停车管理主管部门", "根据停车场专项规划，编制公共停车场年度建设计划，报本级人民政府批准", .require⟩
theorem cases_75f9b2eea2da_10 : Cases norm_75f9b2eea2da_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　规划和自然资源部门应当根据停车场专项规划和公共停车场年度建设计划，将公共停车场土地供应纳入年度建设用地供应计划，保障公共停车场建设用地。 -/
def norm_75f9b2eea2da_12 : Norm := ⟨"规划和自然资源部门", "根据停车场专项规划和公共停车场年度建设计划，将公共停车场土地供应纳入年度建设用地供应计划，保障公共停车场建设用地", .require⟩
theorem cases_75f9b2eea2da_12 : Cases norm_75f9b2eea2da_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公安机关交通管理部门应当遵循严格控制、逐步缩减的原则设置道路临时停车泊位，并向社会公示。 -/
def norm_75f9b2eea2da_21 : Norm := ⟨"公安机关交通管理部门", "遵循严格控制、逐步缩减的原则设置道路临时停车泊位，并向社会公示", .require⟩
theorem cases_75f9b2eea2da_21 : Cases norm_75f9b2eea2da_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自将公共停车场改作他用或者停止使用。 -/
def norm_75f9b2eea2da_24 : Norm := ⟨"任何单位和个人", "擅自将公共停车场改作他用或者停止使用", .forbid⟩
theorem cases_75f9b2eea2da_24 : Cases norm_75f9b2eea2da_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　停车场经营管理者应当将停车信息接入全市智慧停车管理信息系统，实现停车数据的实时在线传输和更新。 -/
def norm_75f9b2eea2da_29 : Norm := ⟨"停车场经营管理者", "将停车信息接入全市智慧停车管理信息系统，实现停车数据的实时在线传输和更新", .require⟩
theorem cases_75f9b2eea2da_29 : Cases norm_75f9b2eea2da_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　任何单位和个人不得将废弃的机动车在道路临时停车泊位停放。 -/
def norm_75f9b2eea2da_38 : Norm := ⟨"任何单位和个人", "将废弃的机动车在道路临时停车泊位停放", .forbid⟩
theorem cases_75f9b2eea2da_38 : Cases norm_75f9b2eea2da_38 .opposed .aligned := prohibition _ _

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
-/
/- 原文节选　第二十三条　乡（镇）人民政府（街道办事处）和村民委员会应当按照村庄与自然有机融合的要求，组织和引导村民在村庄周边、河边、道路两旁、房前屋后和庭院植树、种花，推进村庄绿化、美化。 -/
def norm_f1fafba5e8d3_23 : Norm := ⟨"乡（镇）人民政府（街道办事处）和村民委员会", "按照村庄与自然有机融合的要求，组织和引导村民在村庄周边、河边、道路两旁、房前屋后和庭院植树、种花，推进村庄绿化、美化", .require⟩
theorem cases_f1fafba5e8d3_23 : Cases norm_f1fafba5e8d3_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　乡（镇）人民政府（街道办事处）和村民委员会应当规范各类线缆架设，推进村庄危房改造，整治村庄公共空间和各种小微水体，开展农村建筑垃圾和农业废弃物治理，保持村庄环境整洁有序。 -/
def norm_f1fafba5e8d3_28 : Norm := ⟨"乡（镇）人民政府（街道办事处）和村民委员会", "规范各类线缆架设，推进村庄危房改造，整治村庄公共空间和各种小微水体，开展农村建筑垃圾和农业废弃物治理，保持村庄环境整洁有序", .require⟩
theorem cases_f1fafba5e8d3_28 : Cases norm_f1fafba5e8d3_28 .aligned .opposed := obligation _ _

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
-/
/- 原文节选　第十九条　民宿经营者应当将相关证照、住宿须知、投诉方式以及紧急避难逃生位置图等置于经营场所醒目位置，并公示服务项目和收费标准。 -/
def norm_2f93ba61a67d_19 : Norm := ⟨"民宿经营者", "将相关证照、住宿须知、投诉方式以及紧急避难逃生位置图等置于经营场所醒目位置，并公示服务项目和收费标准", .require⟩
theorem cases_2f93ba61a67d_19 : Cases norm_2f93ba61a67d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　民宿经营者应当依法从事经营活动，公平竞争、诚实守信，遵守市场规则，维护市场秩序。 -/
def norm_2f93ba61a67d_22 : Norm := ⟨"民宿经营者", "依法从事经营活动，公平竞争、诚实守信，遵守市场规则，维护市场秩序", .require⟩
theorem cases_2f93ba61a67d_22 : Cases norm_2f93ba61a67d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　民宿经营者应当承担安全生产管理和消防安全管理的主体责任，配备必要的安全防范设施设备。 -/
def norm_2f93ba61a67d_23 : Norm := ⟨"民宿经营者", "承担安全生产管理和消防安全管理的主体责任，配备必要的安全防范设施设备", .require⟩
theorem cases_2f93ba61a67d_23 : Cases norm_2f93ba61a67d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　民宿经营者应当按照有关规定在公共区域安装视频监控设备，并确保视频监控设备正常运行，视频监控资料保存期限不少于三十日。 -/
def norm_2f93ba61a67d_25 : Norm := ⟨"民宿经营者", "按照有关规定在公共区域安装视频监控设备，并确保视频监控设备正常运行，视频监控资料保存期限不少于三十日", .require⟩
theorem cases_2f93ba61a67d_25 : Cases norm_2f93ba61a67d_25 .aligned .opposed := obligation _ _

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
-/
/- 原文节选　第九条　各级人民政府应当加强流域生态保护与修复的宣传教育，普及相关科学知识和法律法规。 -/
def norm_597826c4111f_9 : Norm := ⟨"各级人民政府", "加强流域生态保护与修复的宣传教育，普及相关科学知识和法律法规", .require⟩
theorem cases_597826c4111f_9 : Cases norm_597826c4111f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当在省人民政府统一领导下，与上游同级人民政府协商，建立上、下游流域生态保护与修复协同共治机制，通过建立联席会议、签订协议等方式，推动流域生态环境的系统保护和综合治理，协调解决流域生态保护与修复中的重大问题。 -/
def norm_597826c4111f_10 : Norm := ⟨"市人民政府", "在省人民政府统一领导下，与上游同级人民政府协商，建立上、下游流域生态保护与修复协同共治机制，通过建立联席会议、签订协议等方式，推动流域生态环境的系统保护和综合治理，协调解决流域生态保护与修复中的重大问题", .require⟩
theorem cases_597826c4111f_10 : Cases norm_597826c4111f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当与上游同级人民政府建立流域信息共享机制，实现跨界河流水质和水量监测结果、自然资源、生态环境等方面的信息共享。 -/
def norm_597826c4111f_12 : Norm := ⟨"市人民政府", "与上游同级人民政府建立流域信息共享机制，实现跨界河流水质和水量监测结果、自然资源、生态环境等方面的信息共享", .require⟩
theorem cases_597826c4111f_12 : Cases norm_597826c4111f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当与上游同级人民政府协商建立健全生态环境联合预防预警机制，完善相关生态环境风险预警和报告制度。 -/
def norm_597826c4111f_13 : Norm := ⟨"市人民政府", "与上游同级人民政府协商建立健全生态环境联合预防预警机制，完善相关生态环境风险预警和报告制度", .require⟩
theorem cases_597826c4111f_13 : Cases norm_597826c4111f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当与上游同级人民政府协商建立突发生态环境事件协同处置机制，强化突发事件应急准备、应急处置和事后恢复等方面的协同，实现生态环境风险联防联控。 -/
def norm_597826c4111f_14 : Norm := ⟨"市人民政府", "与上游同级人民政府协商建立突发生态环境事件协同处置机制，强化突发事件应急准备、应急处置和事后恢复等方面的协同，实现生态环境风险联防联控", .require⟩
theorem cases_597826c4111f_14 : Cases norm_597826c4111f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当与上游同级人民政府协同建立沁河流域生态保护与修复责任共担、流域环境共治、生态效益共享的生态保护补偿机制。 -/
def norm_597826c4111f_15 : Norm := ⟨"市人民政府", "与上游同级人民政府协同建立沁河流域生态保护与修复责任共担、流域环境共治、生态效益共享的生态保护补偿机制", .require⟩
theorem cases_597826c4111f_15 : Cases norm_597826c4111f_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当与临汾市人民政府协商建立张峰水库饮用水水源保护区协同保护机制，加强张峰水库饮用水水源地的协同保护和管理。 -/
def norm_597826c4111f_22 : Norm := ⟨"市人民政府", "与临汾市人民政府协商建立张峰水库饮用水水源保护区协同保护机制，加强张峰水库饮用水水源地的协同保护和管理", .require⟩
theorem cases_597826c4111f_22 : Cases norm_597826c4111f_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　水电站经营单位应当根据河流生态流量和生态水位保障实施方案，将生态用水调度纳入日常运行调度规程，维持河流生态流量。 -/
def norm_597826c4111f_44 : Norm := ⟨"水电站经营单位", "根据河流生态流量和生态水位保障实施方案，将生态用水调度纳入日常运行调度规程，维持河流生态流量", .require⟩
theorem cases_597826c4111f_44 : Cases norm_597826c4111f_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当按照沁河流域生态保护与修复目标，对县（市、区）人民政府生态保护与修复工作进行监督检查和考核评价。 -/
def norm_597826c4111f_45 : Norm := ⟨"市人民政府", "按照沁河流域生态保护与修复目标，对县（市、区）人民政府生态保护与修复工作进行监督检查和考核评价", .require⟩
theorem cases_597826c4111f_45 : Cases norm_597826c4111f_45 .aligned .opposed := obligation _ _

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
-/
/- 原文节选　第四条　市人民政府应当加强海绵城市建设管理，统筹海绵城市建设，建立健全海绵城市建设管理体制机制，协调解决海绵城市建设管理工作中的重大问题，将海绵城市建设管理工作纳入市政府对各县（市、区）人民政府和相关部门考核内容。 -/
def norm_018d9e7c0ba6_4 : Norm := ⟨"市人民政府", "加强海绵城市建设管理，统筹海绵城市建设，建立健全海绵城市建设管理体制机制，协调解决海绵城市建设管理工作中的重大问题，将海绵城市建设管理工作纳入市政府对各县（市、区）人民政府和相关部门考核内容", .require⟩
theorem cases_018d9e7c0ba6_4 : Cases norm_018d9e7c0ba6_4 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　建设单位应当在竣工验收合格后，及时向住房和城乡建设主管部门移交符合规定的海绵城市建设工程档案资料。 -/
def norm_018d9e7c0ba6_18 : Norm := ⟨"建设单位", "在竣工验收合格后，及时向住房和城乡建设主管部门移交符合规定的海绵城市建设工程档案资料", .require⟩
theorem cases_018d9e7c0ba6_18 : Cases norm_018d9e7c0ba6_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　海绵城市设施运行和维护单位应当在城市雨水行泄通道、易发生内涝的路段、下沉式立交桥、城市绿地中湿塘、雨水湿地等设置海绵城市设施的区域，设置必要的警示标识、预警系统，制定应急处理措施。 -/
def norm_018d9e7c0ba6_23 : Norm := ⟨"海绵城市设施运行和维护单位", "在城市雨水行泄通道、易发生内涝的路段、下沉式立交桥、城市绿地中湿塘、雨水湿地等设置海绵城市设施的区域，设置必要的警示标识、预警系统，制定应急处理措施", .require⟩
theorem cases_018d9e7c0ba6_23 : Cases norm_018d9e7c0ba6_23 .aligned .opposed := obligation _ _

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
-/
/- 原文节选　第五条　湿地公园所在地村（居）民委员会应当协助做好湿地公园保护工作。 -/
def norm_2b42f313ba9f_5 : Norm := ⟨"湿地公园所在地村（居）民委员会", "协助做好湿地公园保护工作", .require⟩
theorem cases_2b42f313ba9f_5 : Cases norm_2b42f313ba9f_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　湿地公园管理机构应当按照湿地公园总体规划确定的范围进行标桩定界。 -/
def norm_2b42f313ba9f_11 : Norm := ⟨"湿地公园管理机构", "按照湿地公园总体规划确定的范围进行标桩定界", .require⟩
theorem cases_2b42f313ba9f_11 : Cases norm_2b42f313ba9f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　湿地公园管理机构应当对湿地公园范围内的珍贵或濒危野生动物和具有重要生态、科学、社会价值的野生动物实施重点保护，及时对受伤、搁浅或者被困的野生动物采取紧急救护措施。 -/
def norm_2b42f313ba9f_14 : Norm := ⟨"湿地公园管理机构", "对湿地公园范围内的珍贵或濒危野生动物和具有重要生态、科学、社会价值的野生动物实施重点保护，及时对受伤、搁浅或者被困的野生动物采取紧急救护措施", .require⟩
theorem cases_2b42f313ba9f_14 : Cases norm_2b42f313ba9f_14 .aligned .opposed := obligation _ _

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
-/
/- 原文节选　第三十七条　业主应当按照物业服务合同约定向物业服务人支付物业服务费。 -/
def norm_c1de956f4ed7_37 : Norm := ⟨"业主", "按照物业服务合同约定向物业服务人支付物业服务费", .require⟩
theorem cases_c1de956f4ed7_37 : Cases norm_c1de956f4ed7_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　购买商品房的业主应当按照国家有关规定交纳专项维修资金。 -/
def norm_c1de956f4ed7_45 : Norm := ⟨"购买商品房的业主", "按照国家有关规定交纳专项维修资金", .require⟩
theorem cases_c1de956f4ed7_45 : Cases norm_c1de956f4ed7_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　建设单位应当按照国家和省有关规定的保修期限和范围，承担物业的保修责任。 -/
def norm_c1de956f4ed7_47 : Norm := ⟨"建设单位", "按照国家和省有关规定的保修期限和范围，承担物业的保修责任", .require⟩
theorem cases_c1de956f4ed7_47 : Cases norm_c1de956f4ed7_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　居（村）民委员会应当协助街道办事处、乡（镇）人民政府做好物业服务人的日常监管，对物业服务人的服务事项、服务质量进行监督和考评。 -/
def norm_c1de956f4ed7_51 : Norm := ⟨"居（村）民委员会", "协助街道办事处、乡（镇）人民政府做好物业服务人的日常监管，对物业服务人的服务事项、服务质量进行监督和考评", .require⟩
theorem cases_c1de956f4ed7_51 : Cases norm_c1de956f4ed7_51 .aligned .opposed := obligation _ _

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
-/
/- 原文节选　第十条　市人民政府应当按照产生者付费原则，研究制定差异化的生活垃圾处理收费办法。 -/
def norm_f9da8cd4ec11_10 : Norm := ⟨"市人民政府", "按照产生者付费原则，研究制定差异化的生活垃圾处理收费办法", .require⟩
theorem cases_f9da8cd4ec11_10 : Cases norm_f9da8cd4ec11_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府确定的生活垃圾分类管理部门应当会同市规划和自然资源、发展和改革、住房和城乡建设等部门，组织编制建设工程配套生活垃圾分类设施建设规范，并纳入本市建设项目公共服务设施配套的规划。 -/
def norm_f9da8cd4ec11_18 : Norm := ⟨"市人民政府确定的生活垃圾分类管理部门", "会同市规划和自然资源、发展和改革、住房和城乡建设等部门，组织编制建设工程配套生活垃圾分类设施建设规范，并纳入本市建设项目公共服务设施配套的规划", .require⟩
theorem cases_f9da8cd4ec11_18 : Cases norm_f9da8cd4ec11_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府确定的生活垃圾分类管理部门应当根据国家和省有关规定，结合本市实际，制定生活垃圾分类指南和生活垃圾分类收集容器设置规范，明确生活垃圾分类的具体目录、标志、标识、投放规则等，并向社会公布。 -/
def norm_f9da8cd4ec11_28 : Norm := ⟨"市人民政府确定的生活垃圾分类管理部门", "根据国家和省有关规定，结合本市实际，制定生活垃圾分类指南和生活垃圾分类收集容器设置规范，明确生活垃圾分类的具体目录、标志、标识、投放规则等，并向社会公布", .require⟩
theorem cases_f9da8cd4ec11_28 : Cases norm_f9da8cd4ec11_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府确定的生活垃圾分类管理部门应当制定生活垃圾收集、运输和处理设施、场所建设运行规范，加强监督管理。 -/
def norm_f9da8cd4ec11_36 : Norm := ⟨"市人民政府确定的生活垃圾分类管理部门", "制定生活垃圾收集、运输和处理设施、场所建设运行规范，加强监督管理", .require⟩
theorem cases_f9da8cd4ec11_36 : Cases norm_f9da8cd4ec11_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　生活垃圾分类管理部门应当会同公安机关交通管理部门，协商确定城市化管理区域生活垃圾车的道路通行时间和路线，并向社会公布。 -/
def norm_f9da8cd4ec11_38 : Norm := ⟨"生活垃圾分类管理部门", "会同公安机关交通管理部门，协商确定城市化管理区域生活垃圾车的道路通行时间和路线，并向社会公布", .require⟩
theorem cases_f9da8cd4ec11_38 : Cases norm_f9da8cd4ec11_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市人民政府确定的生活垃圾分类管理部门应当逐步建立生活垃圾分类投放质量第三方评估机制，对生活垃圾源头减量、分类投放质量等进行评估，并公开评估结果。 -/
def norm_f9da8cd4ec11_46 : Norm := ⟨"市人民政府确定的生活垃圾分类管理部门", "逐步建立生活垃圾分类投放质量第三方评估机制，对生活垃圾源头减量、分类投放质量等进行评估，并公开评估结果", .require⟩
theorem cases_f9da8cd4ec11_46 : Cases norm_f9da8cd4ec11_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市人民政府确定的生活垃圾分类管理部门应当会同生态环境、商务等部门，建立生活垃圾分类管理信息平台，采集生活垃圾分类收集、运输、处理等信息，定期向社会发布生活垃圾的种类、产生量、处理能力、利用处理状况等信息。 -/
def norm_f9da8cd4ec11_49 : Norm := ⟨"市人民政府确定的生活垃圾分类管理部门", "会同生态环境、商务等部门，建立生活垃圾分类管理信息平台，采集生活垃圾分类收集、运输、处理等信息，定期向社会发布生活垃圾的种类、产生量、处理能力、利用处理状况等信息", .require⟩
theorem cases_f9da8cd4ec11_49 : Cases norm_f9da8cd4ec11_49 .aligned .opposed := obligation _ _

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
-/
/- 原文节选　第五条　市人民政府应当加强对充电基础设施建设管理工作的领导，建立充电基础设施工作协调机制，及时解决充电基础设施建设管理工作中出现的重大问题。 -/
def norm_9fda3f706ca9_5 : Norm := ⟨"市人民政府", "加强对充电基础设施建设管理工作的领导，建立充电基础设施工作协调机制，及时解决充电基础设施建设管理工作中出现的重大问题", .require⟩
theorem cases_9fda3f706ca9_5 : Cases norm_9fda3f706ca9_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　充电基础设施相关行业协会应当建立健全行业规范，加强行业自律，促进行业的公平竞争和有序发展。 -/
def norm_9fda3f706ca9_7 : Norm := ⟨"充电基础设施相关行业协会", "建立健全行业规范，加强行业自律，促进行业的公平竞争和有序发展", .require⟩
theorem cases_9fda3f706ca9_7 : Cases norm_9fda3f706ca9_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府能源主管部门应当会同发展和改革、规划和自然资源、住房和城乡建设、交通运输等部门编制市级充电基础设施建设专项规划，报市人民政府批准后组织实施。 -/
def norm_9fda3f706ca9_8 : Norm := ⟨"市人民政府能源主管部门", "会同发展和改革、规划和自然资源、住房和城乡建设、交通运输等部门编制市级充电基础设施建设专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_9fda3f706ca9_8 : Cases norm_9fda3f706ca9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府能源主管部门应当建设市级充电基础设施监测服务平台，完善安全监管、运行分析等功能，为用户提供充电导航、状态查询等服务。 -/
def norm_9fda3f706ca9_14 : Norm := ⟨"市人民政府能源主管部门", "建设市级充电基础设施监测服务平台，完善安全监管、运行分析等功能，为用户提供充电导航、状态查询等服务", .require⟩
theorem cases_9fda3f706ca9_14 : Cases norm_9fda3f706ca9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　充电基础设施运营企业应当建立突发事件应急预案，报所在地应急主管部门备案，同时报送能源主管部门，并定期开展应急培训、演练和评估。 -/
def norm_9fda3f706ca9_17 : Norm := ⟨"充电基础设施运营企业", "建立突发事件应急预案，报所在地应急主管部门备案，同时报送能源主管部门，并定期开展应急培训、演练和评估", .require⟩
theorem cases_9fda3f706ca9_17 : Cases norm_9fda3f706ca9_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府能源主管部门应当会同相关部门制定居民住宅区充电基础设施建设管理指南，细化完善报装、建设、验收、管理等有关要求，指引单位和个人申请安装充电基础设施。 -/
def norm_9fda3f706ca9_20 : Norm := ⟨"市人民政府能源主管部门", "会同相关部门制定居民住宅区充电基础设施建设管理指南，细化完善报装、建设、验收、管理等有关要求，指引单位和个人申请安装充电基础设施", .require⟩
theorem cases_9fda3f706ca9_20 : Cases norm_9fda3f706ca9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　供电企业应当做好充电基础设施电网配套工程建设与改造，为充电基础设施接入电网提供便利条件。 -/
def norm_9fda3f706ca9_22 : Norm := ⟨"供电企业", "做好充电基础设施电网配套工程建设与改造，为充电基础设施接入电网提供便利条件", .require⟩
theorem cases_9fda3f706ca9_22 : Cases norm_9fda3f706ca9_22 .aligned .opposed := obligation _ _

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
-/
/- 原文节选　第二十一条　公安机关交通管理部门应当采取增设登记办理点、简化办理程序、逐步推行带牌销售等方式，为电动车所有人办理电动车登记提供便利。 -/
def norm_148d9875ddd9_21 : Norm := ⟨"公安机关交通管理部门", "采取增设登记办理点、简化办理程序、逐步推行带牌销售等方式，为电动车所有人办理电动车登记提供便利", .require⟩
theorem cases_148d9875ddd9_21 : Cases norm_148d9875ddd9_21 .aligned .opposed := obligation _ _

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
-/
/- 原文节选　第七条　市场监督管理部门和有关部门应当建立电梯安全投诉举报制度，公布投诉举报电话，受理投诉举报并及时处理。 -/
def norm_902c95b2f951_7 : Norm := ⟨"市场监督管理部门和有关部门", "建立电梯安全投诉举报制度，公布投诉举报电话，受理投诉举报并及时处理", .require⟩
theorem cases_902c95b2f951_7 : Cases norm_902c95b2f951_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市场监督管理部门及其他有关部门应当开展电梯安全知识的宣传教育，增强公众安全意识和自我保护能力。 -/
def norm_902c95b2f951_8 : Norm := ⟨"市场监督管理部门及其他有关部门", "开展电梯安全知识的宣传教育，增强公众安全意识和自我保护能力", .require⟩
theorem cases_902c95b2f951_8 : Cases norm_902c95b2f951_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　电梯销售单位应当建立并且执行检查验收和销售记录制度，随附其产品质量合格证、安装以及使用维护保养说明等相关技术资料。 -/
def norm_902c95b2f951_11 : Norm := ⟨"电梯销售单位", "建立并且执行检查验收和销售记录制度，随附其产品质量合格证、安装以及使用维护保养说明等相关技术资料", .require⟩
theorem cases_902c95b2f951_11 : Cases norm_902c95b2f951_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　电梯使用单位应当制定本单位电梯事故应急专项预案，按照安全技术规范要求每年至少演练一次。 -/
def norm_902c95b2f951_19 : Norm := ⟨"电梯使用单位", "制定本单位电梯事故应急专项预案，按照安全技术规范要求每年至少演练一次", .require⟩
theorem cases_902c95b2f951_19 : Cases norm_902c95b2f951_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　维护保养单位应当建立电梯维护保养和故障处理记录，如实记载维护保养和故障处置情况。 -/
def norm_902c95b2f951_26 : Norm := ⟨"维护保养单位", "建立电梯维护保养和故障处理记录，如实记载维护保养和故障处置情况", .require⟩
theorem cases_902c95b2f951_26 : Cases norm_902c95b2f951_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市市场监督管理部门应当建设电梯安全信息化系统，采集、统计、分析电梯故障等有关数据，开展电梯全生命周期大数据风险监测，及时发布预警信息。 -/
def norm_902c95b2f951_33 : Norm := ⟨"市市场监督管理部门", "建设电梯安全信息化系统，采集、统计、分析电梯故障等有关数据，开展电梯全生命周期大数据风险监测，及时发布预警信息", .require⟩
theorem cases_902c95b2f951_33 : Cases norm_902c95b2f951_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市市场监督管理部门应当建设全市统一的电梯应急处置指挥平台，组织协调电梯事故应急处置工作。 -/
def norm_902c95b2f951_34 : Norm := ⟨"市市场监督管理部门", "建设全市统一的电梯应急处置指挥平台，组织协调电梯事故应急处置工作", .require⟩
theorem cases_902c95b2f951_34 : Cases norm_902c95b2f951_34 .aligned .opposed := obligation _ _

end LocalLaw.Duty
