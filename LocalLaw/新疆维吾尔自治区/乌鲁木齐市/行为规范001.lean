import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
-/
/- 原文节选　第四条　代表应当坚持以人民为中心的发展思想，通过专题调研、视察、代表小组活动、座谈走访和进人大代表联络站等途径，深入基层，了解本行政区域内的重要情况和问题，听取原选举单位和人民群众的意见和要求提出建议，充分发挥代表作为党和国家联系人民群众的桥梁纽带作用。 -/
def norm_03b132b1d4ce_4 : Norm := ⟨"代表", "坚持以人民为中心的发展思想，通过专题调研、视察、代表小组活动、座谈走访和进人大代表联络站等途径，深入基层，了解本行政区域内的重要情况和问题，听取原选举单位和人民群众的意见和要求提出建议，充分发挥代表作为党和国家联系人民群众的桥梁纽带作用", .require⟩
theorem cases_03b132b1d4ce_4 : Cases norm_03b132b1d4ce_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　代表应当围绕新时代党的治疆方略，围绕市委工作安排，围绕关系乌鲁木齐市改革发展稳定和人民群众切身利益、社会普遍关注的重大问题，对市人民代表大会及其常务委员会、市人民政府及其组成部门、市监察委员会、市中级人民法院、市人民检察院和有关部门、组织的工作提出建议。 -/
def norm_03b132b1d4ce_5 : Norm := ⟨"代表", "围绕新时代党的治疆方略，围绕市委工作安排，围绕关系乌鲁木齐市改革发展稳定和人民群众切身利益、社会普遍关注的重大问题，对市人民代表大会及其常务委员会、市人民政府及其组成部门、市监察委员会、市中级人民法院、市人民检察院和有关部门、组织的工作提出建议", .require⟩
theorem cases_03b132b1d4ce_5 : Cases norm_03b132b1d4ce_5 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　承办单位应当加强与提出建议代表沟通、联系，通过走访、调研、座谈等方式，邀请代表参与研究，充分听取代表意见。 -/
def norm_03b132b1d4ce_13 : Norm := ⟨"承办单位", "加强与提出建议代表沟通、联系，通过走访、调研、座谈等方式，邀请代表参与研究，充分听取代表意见", .require⟩
theorem cases_03b132b1d4ce_13 : Cases norm_03b132b1d4ce_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民代表大会专门委员会应当邀请代表参与代表建议办理情况的督促检查，通过调研询问，实地查看，召开督办会，听取承办单位代表建议办理工作情况的汇报等方式，加大督办力度。 -/
def norm_03b132b1d4ce_20 : Norm := ⟨"市人民代表大会专门委员会", "邀请代表参与代表建议办理情况的督促检查，通过调研询问，实地查看，召开督办会，听取承办单位代表建议办理工作情况的汇报等方式，加大督办力度", .require⟩
theorem cases_03b132b1d4ce_20 : Cases norm_03b132b1d4ce_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民代表大会常务委员会办事机构应当向市人民代表大会常务委员会报告代表建议办理情况，市人民代表大会常务委员会审议后印发市人民代表大会下一次会议。 -/
def norm_03b132b1d4ce_23 : Norm := ⟨"市人民代表大会常务委员会办事机构", "向市人民代表大会常务委员会报告代表建议办理情况，市人民代表大会常务委员会审议后印发市人民代表大会下一次会议", .require⟩
theorem cases_03b132b1d4ce_23 : Cases norm_03b132b1d4ce_23 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128645dfe234e
-/
/- 原文节选　第十五条　各级人民政府应当将国防教育经费列入本级财政预算。 -/
def norm_2d0e696a0b54_15 : Norm := ⟨"各级人民政府", "将国防教育经费列入本级财政预算", .require⟩
theorem cases_2d0e696a0b54_15 : Cases norm_2d0e696a0b54_15 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
-/
/- 原文节选　第二十条　市卫生健康部门应当组织研究突发公共卫生事件应急医疗救治方案，并按照方案建立分级、分层、分流的应急医疗救治体系，开展医疗救治的指导培训。 -/
def norm_69ddfbab9c65_20 : Norm := ⟨"市卫生健康部门", "组织研究突发公共卫生事件应急医疗救治方案，并按照方案建立分级、分层、分流的应急医疗救治体系，开展医疗救治的指导培训", .require⟩
theorem cases_69ddfbab9c65_20 : Cases norm_69ddfbab9c65_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市卫生健康部门应当组建由公共卫生、临床医疗、应急管理、食品安全、卫生检验检疫、心理干预、法律、新闻传播等领域专家组成的顾问组，为突发公共卫生事件应急处置提供决策支持。 -/
def norm_69ddfbab9c65_21 : Norm := ⟨"市卫生健康部门", "组建由公共卫生、临床医疗、应急管理、食品安全、卫生检验检疫、心理干预、法律、新闻传播等领域专家组成的顾问组，为突发公共卫生事件应急处置提供决策支持", .require⟩
theorem cases_69ddfbab9c65_21 : Cases norm_69ddfbab9c65_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　卫生健康部门应当建立完善中医药参与突发公共卫生事件医疗救治的中西医协同救治机制，加强相关专业中医药临床救治专家团队建设，组织制定中医药防治技术指南，开展中医药防治技术培训，提高中医药防治水平。 -/
def norm_69ddfbab9c65_35 : Norm := ⟨"卫生健康部门", "建立完善中医药参与突发公共卫生事件医疗救治的中西医协同救治机制，加强相关专业中医药临床救治专家团队建设，组织制定中医药防治技术指南，开展中医药防治技术培训，提高中医药防治水平", .require⟩
theorem cases_69ddfbab9c65_35 : Cases norm_69ddfbab9c65_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　个人应当遵守法律法规和突发公共卫生事件应急处置的有关规定，积极参与应急防控，增强自我防范意识和防护能力，履行防控义务。 -/
def norm_69ddfbab9c65_39 : Norm := ⟨"个人", "遵守法律法规和突发公共卫生事件应急处置的有关规定，积极参与应急防控，增强自我防范意识和防护能力，履行防控义务", .require⟩
theorem cases_69ddfbab9c65_39 : Cases norm_69ddfbab9c65_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　负有突发公共卫生事件监督管理职责的部门应当加强对妨害突发公共卫生事件应急管理秩序行为的监督检查，及时查处、纠正有关单位和个人的违法行为。 -/
def norm_69ddfbab9c65_45 : Norm := ⟨"负有突发公共卫生事件监督管理职责的部门", "加强对妨害突发公共卫生事件应急管理秩序行为的监督检查，及时查处、纠正有关单位和个人的违法行为", .require⟩
theorem cases_69ddfbab9c65_45 : Cases norm_69ddfbab9c65_45 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
-/
/- 原文节选　第十条　高新区的企业事业单位和机关团体职工应当依法建立工会组织，开展工会活动，维护职工合法权益。 -/
def norm_e0ec2a3c178f_10 : Norm := ⟨"高新区的企业事业单位和机关团体职工", "依法建立工会组织，开展工会活动，维护职工合法权益", .require⟩
theorem cases_e0ec2a3c178f_10 : Cases norm_e0ec2a3c178f_10 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
-/
/- 原文节选　第八条　代表应当通过视察、专题调研、联系原选举单位和人民群众等多种形式，围绕经济社会发展重大问题和人民群众普遍关心的问题，深入基层广泛听取意见，在认真酝酿并充分准备的基础上提出议案。 -/
def norm_6c0ccca11d67_8 : Norm := ⟨"代表", "通过视察、专题调研、联系原选举单位和人民群众等多种形式，围绕经济社会发展重大问题和人民群众普遍关心的问题，深入基层广泛听取意见，在认真酝酿并充分准备的基础上提出议案", .require⟩
theorem cases_6c0ccca11d67_8 : Cases norm_6c0ccca11d67_8 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
-/
/- 原文节选　第九条　公民不得在互联网、手机等媒体以各种方式传播虚假、有害信息，不造谣、不传谣、不信谣。 -/
def norm_e38a1a1b5c30_9 : Norm := ⟨"公民", "在互联网、手机等媒体以各种方式传播虚假、有害信息，不造谣、不传谣、不信谣", .forbid⟩
theorem cases_e38a1a1b5c30_9 : Cases norm_e38a1a1b5c30_9 .opposed .aligned := prohibition _ _

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
-/
/- 原文节选　第十一条　饲养犬只的个人应当具有完全民事行为能力，在本市有固定居所。 -/
def norm_9526c430861e_11 : Norm := ⟨"饲养犬只的个人", "具有完全民事行为能力，在本市有固定居所", .require⟩
theorem cases_9526c430861e_11 : Cases norm_9526c430861e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公安机关应当建立养犬管理信息系统和养犬管理电子档案，与农业农村、城市管理、市场监督管理、卫生健康等部门实行登记、免疫和监管等信息共享，为公众提供相关管理和服务信息。 -/
def norm_9526c430861e_17 : Norm := ⟨"公安机关", "建立养犬管理信息系统和养犬管理电子档案，与农业农村、城市管理、市场监督管理、卫生健康等部门实行登记、免疫和监管等信息共享，为公众提供相关管理和服务信息", .require⟩
theorem cases_9526c430861e_17 : Cases norm_9526c430861e_17 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
-/
/- 原文节选　第八条　市人民代表大会及其常务委员会应当坚持党委领导、人大主导、政府依托、各方参与的立法工作格局，完善立法制度，健全立法机制，推进科学立法、民主立法、依法立法。 -/
def norm_4fb05441b184_8 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持党委领导、人大主导、政府依托、各方参与的立法工作格局，完善立法制度，健全立法机制，推进科学立法、民主立法、依法立法", .require⟩
theorem cases_4fb05441b184_8 : Cases norm_4fb05441b184_8 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　常务委员会工作机构应当加强地方性法规的宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_4fb05441b184_62 : Norm := ⟨"常务委员会工作机构", "加强地方性法规的宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_4fb05441b184_62 : Cases norm_4fb05441b184_62 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
-/
/- 原文节选　第十四条　市人民代表大会财政经济委员会应当召开全体会议，对计划和预决算草案进行审议。 -/
def norm_55f0e797b17b_14 : Norm := ⟨"市人民代表大会财政经济委员会", "召开全体会议，对计划和预决算草案进行审议", .require⟩
theorem cases_55f0e797b17b_14 : Cases norm_55f0e797b17b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当将上年度计划和预算执行情况和本年度计划和预算草案的报告于市人民代表大会会议举行的十日前，五年规划草案应于会议举行的二十日前提交市人大常委会，由市人大常委会送发给全体代表。 -/
def norm_55f0e797b17b_16 : Norm := ⟨"市人民政府", "将上年度计划和预算执行情况和本年度计划和预算草案的报告于市人民代表大会会议举行的十日前，五年规划草案应于会议举行的二十日前提交市人大常委会，由市人大常委会送发给全体代表", .require⟩
theorem cases_55f0e797b17b_16 : Cases norm_55f0e797b17b_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当在市人大常委会举行会议的三十日前，将五年规划、计划、预算调整方案送交市人大常委会进行审查。 -/
def norm_55f0e797b17b_32 : Norm := ⟨"市人民政府", "在市人大常委会举行会议的三十日前，将五年规划、计划、预算调整方案送交市人大常委会进行审查", .require⟩
theorem cases_55f0e797b17b_32 : Cases norm_55f0e797b17b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当在每年六月至九月期间，将上一年度的本级决算草案提请市人大常委会审查和批准。 -/
def norm_55f0e797b17b_33 : Norm := ⟨"市人民政府", "在每年六月至九月期间，将上一年度的本级决算草案提请市人大常委会审查和批准", .require⟩
theorem cases_55f0e797b17b_33 : Cases norm_55f0e797b17b_33 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
-/
/- 原文节选　第八条　市城乡规划主管部门应当会同发展和改革、自然资源、建设、城市管理、水务等部门，组织编制管廊专项规划，依法报请市人民政府批准实施。 -/
def norm_34e5a026d9a4_8 : Norm := ⟨"市城乡规划主管部门", "会同发展和改革、自然资源、建设、城市管理、水务等部门，组织编制管廊专项规划，依法报请市人民政府批准实施", .require⟩
theorem cases_34e5a026d9a4_8 : Cases norm_34e5a026d9a4_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　管廊运营单位应当建立管廊信息管理系统，负责管廊及入廊管线空间地理信息的收集、储存，以及系统的运行维护和动态管理。 -/
def norm_34e5a026d9a4_17 : Norm := ⟨"管廊运营单位", "建立管廊信息管理系统，负责管廊及入廊管线空间地理信息的收集、储存，以及系统的运行维护和动态管理", .require⟩
theorem cases_34e5a026d9a4_17 : Cases norm_34e5a026d9a4_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　管廊运营单位应当与入廊管线单位签订协议，明确入廊管线的种类、时间、费用、安全管理职责及相关权利义务等内容。 -/
def norm_34e5a026d9a4_18 : Norm := ⟨"管廊运营单位", "与入廊管线单位签订协议，明确入廊管线的种类、时间、费用、安全管理职责及相关权利义务等内容", .require⟩
theorem cases_34e5a026d9a4_18 : Cases norm_34e5a026d9a4_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市建设主管部门应当会同相关主管部门，在管廊及其周边区域按照国家规定标准划定管廊安全保护范围、安全控制区，向社会公布。 -/
def norm_34e5a026d9a4_22 : Norm := ⟨"市建设主管部门", "会同相关主管部门，在管廊及其周边区域按照国家规定标准划定管廊安全保护范围、安全控制区，向社会公布", .require⟩
theorem cases_34e5a026d9a4_22 : Cases norm_34e5a026d9a4_22 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
-/
/- 原文节选　第十三条　城乡规划组织编制机关应当依法通过公开招标或者其他竞争方式委托具备相应资质等级的单位承担城乡规划的具体编制工作。 -/
def norm_4c38efe96492_13 : Norm := ⟨"城乡规划组织编制机关", "依法通过公开招标或者其他竞争方式委托具备相应资质等级的单位承担城乡规划的具体编制工作", .require⟩
theorem cases_4c38efe96492_13 : Cases norm_4c38efe96492_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市城乡规划主管部门应当根据国家、自治区城乡规划标准和技术规范，结合本市实际，会同有关部门制定本市城乡规划管理技术规定，报市人民政府批准。 -/
def norm_4c38efe96492_15 : Norm := ⟨"市城乡规划主管部门", "根据国家、自治区城乡规划标准和技术规范，结合本市实际，会同有关部门制定本市城乡规划管理技术规定，报市人民政府批准", .require⟩
theorem cases_4c38efe96492_15 : Cases norm_4c38efe96492_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　测量单位应当按照国家、自治区有关测量技术规范和规划许可证的规定开展建设工程放线和竣工测绘，并对其成果的真实性、准确性负责。 -/
def norm_4c38efe96492_38 : Norm := ⟨"测量单位", "按照国家、自治区有关测量技术规范和规划许可证的规定开展建设工程放线和竣工测绘，并对其成果的真实性、准确性负责", .require⟩
theorem cases_4c38efe96492_38 : Cases norm_4c38efe96492_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　城乡规划主管部门应当接受社会公众对城乡规划制定、修改和实施的监督。 -/
def norm_4c38efe96492_44 : Norm := ⟨"城乡规划主管部门", "接受社会公众对城乡规划制定、修改和实施的监督", .require⟩
theorem cases_4c38efe96492_44 : Cases norm_4c38efe96492_44 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
-/
/- 原文节选　第六条　市人民政府应当将城市供水事业纳入国民经济和社会发展规划。 -/
def norm_59caad0b5898_6 : Norm := ⟨"市人民政府", "将城市供水事业纳入国民经济和社会发展规划", .require⟩
theorem cases_59caad0b5898_6 : Cases norm_59caad0b5898_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市供水企业应当制定供水应急预案，并定期进行演练。 -/
def norm_59caad0b5898_25 : Norm := ⟨"城市供水企业", "制定供水应急预案，并定期进行演练", .require⟩
theorem cases_59caad0b5898_25 : Cases norm_59caad0b5898_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市供水企业应当与最终用水户签订供用水合同，约定双方的权利、义务和违约责任，并建立用户档案。 -/
def norm_59caad0b5898_29 : Norm := ⟨"城市供水企业", "与最终用水户签订供用水合同，约定双方的权利、义务和违约责任，并建立用户档案", .require⟩
theorem cases_59caad0b5898_29 : Cases norm_59caad0b5898_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城市供水企业应当对其负责管理的城市供水设施定期进行检查维护，并按照规定进行巡检，确保城市供水设施安全运行。 -/
def norm_59caad0b5898_38 : Norm := ⟨"城市供水企业", "对其负责管理的城市供水设施定期进行检查维护，并按照规定进行巡检，确保城市供水设施安全运行", .require⟩
theorem cases_59caad0b5898_38 : Cases norm_59caad0b5898_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　任何单位和个人不得擅自改装、迁移、占压、损坏或者拆除城市供水设施。 -/
def norm_59caad0b5898_43 : Norm := ⟨"任何单位和个人", "擅自改装、迁移、占压、损坏或者拆除城市供水设施", .forbid⟩
theorem cases_59caad0b5898_43 : Cases norm_59caad0b5898_43 .opposed .aligned := prohibition _ _

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
-/
/- 原文节选　第十二条　任何单位和个人不得占用城市道路摆摊设点或从事其他活动。 -/
def norm_c566d4a0ec6d_12 : Norm := ⟨"任何单位和个人", "占用城市道路摆摊设点或从事其他活动", .forbid⟩
theorem cases_c566d4a0ec6d_12 : Cases norm_c566d4a0ec6d_12 .opposed .aligned := prohibition _ _

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
-/
/- 原文节选　第十六条　城市热力设施养护维修的责任单位应当履行养护维修责任，保证城市热力设施安全、稳定、正常运行。 -/
def norm_b5316fb27c78_16 : Norm := ⟨"城市热力设施养护维修的责任单位", "履行养护维修责任，保证城市热力设施安全、稳定、正常运行", .require⟩
theorem cases_b5316fb27c78_16 : Cases norm_b5316fb27c78_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　供热企业应当与用热户签订供用热合同。 -/
def norm_b5316fb27c78_24 : Norm := ⟨"供热企业", "与用热户签订供用热合同", .require⟩
theorem cases_b5316fb27c78_24 : Cases norm_b5316fb27c78_24 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当建立城市供热保障体系，设立城市供热保障金，保证困难群众冬季采暖。 -/
def norm_b5316fb27c78_45 : Norm := ⟨"市人民政府", "建立城市供热保障体系，设立城市供热保障金，保证困难群众冬季采暖", .require⟩
theorem cases_b5316fb27c78_45 : Cases norm_b5316fb27c78_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　供热企业应当制定供热应急预案，建立与保障供热安全相适应的应急抢修队伍，配备应急抢修设备、物资、车辆以及通讯设备，在采暖期内实行二十四小时应急备勤。 -/
def norm_b5316fb27c78_47 : Norm := ⟨"供热企业", "制定供热应急预案，建立与保障供热安全相适应的应急抢修队伍，配备应急抢修设备、物资、车辆以及通讯设备，在采暖期内实行二十四小时应急备勤", .require⟩
theorem cases_b5316fb27c78_47 : Cases norm_b5316fb27c78_47 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
-/
/- 原文节选　第七条　城市管理行政综合执法人员应当经过法律知识和业务知识培训并依法取得行政执法证后方可上岗。 -/
def norm_bc659efdb77f_7 : Norm := ⟨"城市管理行政综合执法人员", "经过法律知识和业务知识培训并依法取得行政执法证后方可上岗", .require⟩
theorem cases_bc659efdb77f_7 : Cases norm_bc659efdb77f_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市管理行政综合执法机关应当将职责范围、执法依据、处罚标准、执法程序等予以公开，自觉接受社会和公民的监督。 -/
def norm_bc659efdb77f_27 : Norm := ⟨"城市管理行政综合执法机关", "将职责范围、执法依据、处罚标准、执法程序等予以公开，自觉接受社会和公民的监督", .require⟩
theorem cases_bc659efdb77f_27 : Cases norm_bc659efdb77f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城市管理行政综合执法机关应当建立和完善内部行政执法监督机制，保障和监督城市管理行政综合执法机关及其执法人员依法履行职责。 -/
def norm_bc659efdb77f_28 : Norm := ⟨"城市管理行政综合执法机关", "建立和完善内部行政执法监督机制，保障和监督城市管理行政综合执法机关及其执法人员依法履行职责", .require⟩
theorem cases_bc659efdb77f_28 : Cases norm_bc659efdb77f_28 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
-/
/- 原文节选　第十七条　市城市绿化行政主管部门应当加强城市绿化工程建设的监管，建立工程质量安全和诚信行为动态监管体制。 -/
def norm_ac4ce39fa7fc_17 : Norm := ⟨"市城市绿化行政主管部门", "加强城市绿化工程建设的监管，建立工程质量安全和诚信行为动态监管体制", .require⟩
theorem cases_ac4ce39fa7fc_17 : Cases norm_ac4ce39fa7fc_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自占用和破坏城市绿化用地。 -/
def norm_ac4ce39fa7fc_23 : Norm := ⟨"任何单位和个人", "擅自占用和破坏城市绿化用地", .forbid⟩
theorem cases_ac4ce39fa7fc_23 : Cases norm_ac4ce39fa7fc_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自迁移或者砍伐树木。 -/
def norm_ac4ce39fa7fc_25 : Norm := ⟨"任何单位和个人", "擅自迁移或者砍伐树木", .forbid⟩
theorem cases_ac4ce39fa7fc_25 : Cases norm_ac4ce39fa7fc_25 .opposed .aligned := prohibition _ _

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
-/
/- 原文节选　第八条　市人民政府对在城市节约用水工作中做出显著成绩的单位和个人应当给予表彰奖励。 -/
def norm_e2be91c522d3_8 : Norm := ⟨"市人民政府对在城市节约用水工作中做出显著成绩的单位和个人", "给予表彰奖励", .require⟩
theorem cases_e2be91c522d3_8 : Cases norm_e2be91c522d3_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市供水企业和用水单位应当加强对供水、用水和节水设施、设备、器具的管理和维护，避免或减少漏损。 -/
def norm_e2be91c522d3_22 : Norm := ⟨"城市供水企业和用水单位", "加强对供水、用水和节水设施、设备、器具的管理和维护，避免或减少漏损", .require⟩
theorem cases_e2be91c522d3_22 : Cases norm_e2be91c522d3_22 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
-/
/- 原文节选　第十条　任何单位和个人不得擅自以任何形式堵塞城市道路或在城市道路上设置障碍。 -/
def norm_5263dfcf94ea_10 : Norm := ⟨"任何单位和个人", "擅自以任何形式堵塞城市道路或在城市道路上设置障碍", .forbid⟩
theorem cases_5263dfcf94ea_10 : Cases norm_5263dfcf94ea_10 .opposed .aligned := prohibition _ _

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
-/
/- 原文节选　第六条　客运出租汽车行业协会应当加强行业自律，调解行业矛盾纠纷，组织开展培训教育，促进行业健康发展。 -/
def norm_1593c14a785c_6 : Norm := ⟨"客运出租汽车行业协会", "加强行业自律，调解行业矛盾纠纷，组织开展培训教育，促进行业健康发展", .require⟩
theorem cases_1593c14a785c_6 : Cases norm_1593c14a785c_6 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
-/
/- 原文节选　第十二条　居家养老服务组织及其从业人员不得侵害老年人的合法权益。 -/
def norm_8bd8b17d80c3_12 : Norm := ⟨"居家养老服务组织及其从业人员", "侵害老年人的合法权益", .forbid⟩
theorem cases_8bd8b17d80c3_12 : Cases norm_8bd8b17d80c3_12 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　民政主管部门应当建立健全居家养老服务评估体系，按照招投标方式引入第三方社会组织对社区养老服务设施和服务项目的情况进行评估。 -/
def norm_8bd8b17d80c3_15 : Norm := ⟨"民政主管部门", "建立健全居家养老服务评估体系，按照招投标方式引入第三方社会组织对社区养老服务设施和服务项目的情况进行评估", .require⟩
theorem cases_8bd8b17d80c3_15 : Cases norm_8bd8b17d80c3_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市卫生部门应当完善基层医疗卫生服务网络。 -/
def norm_8bd8b17d80c3_16 : Norm := ⟨"市卫生部门", "完善基层医疗卫生服务网络", .require⟩
theorem cases_8bd8b17d80c3_16 : Cases norm_8bd8b17d80c3_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　居家养老服务组织应当建立服务档案，公开服务项目、服务内容以及收费标准等，接受社会公众的监督。 -/
def norm_8bd8b17d80c3_19 : Norm := ⟨"居家养老服务组织", "建立服务档案，公开服务项目、服务内容以及收费标准等，接受社会公众的监督", .require⟩
theorem cases_8bd8b17d80c3_19 : Cases norm_8bd8b17d80c3_19 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
-/
/- 原文节选　第八条　建设单位应当按照建筑节能的法律、法规和标准，委托工程项目的设计、施工和监理，并在施工现场显著位置公布建筑节能相关信息。 -/
def norm_fcff33f0bec0_8 : Norm := ⟨"建设单位", "按照建筑节能的法律、法规和标准，委托工程项目的设计、施工和监理，并在施工现场显著位置公布建筑节能相关信息", .require⟩
theorem cases_fcff33f0bec0_8 : Cases norm_fcff33f0bec0_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　建设工程质量监督机构应当将民用建筑节能纳入建设工程质量监督范围，依照民用建筑节能强制性标准、节能设计和施工技术要求，对建筑工程实施质量监督。 -/
def norm_fcff33f0bec0_12 : Norm := ⟨"建设工程质量监督机构", "将民用建筑节能纳入建设工程质量监督范围，依照民用建筑节能强制性标准、节能设计和施工技术要求，对建筑工程实施质量监督", .require⟩
theorem cases_fcff33f0bec0_12 : Cases norm_fcff33f0bec0_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市建设行政主管部门应当组织编制本市民用建筑节能标准通用设计图集、工程验收规程，按规定程序报批后实施。 -/
def norm_fcff33f0bec0_23 : Norm := ⟨"市建设行政主管部门", "组织编制本市民用建筑节能标准通用设计图集、工程验收规程，按规定程序报批后实施", .require⟩
theorem cases_fcff33f0bec0_23 : Cases norm_fcff33f0bec0_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　建设行政主管部门应当对本行政区域内机关办公建筑和大型公共建筑的用电及供热单位的能源消耗情况进行监测、统计和分析评价，并将能耗情况向社会公布。 -/
def norm_fcff33f0bec0_31 : Norm := ⟨"建设行政主管部门", "对本行政区域内机关办公建筑和大型公共建筑的用电及供热单位的能源消耗情况进行监测、统计和分析评价，并将能耗情况向社会公布", .require⟩
theorem cases_fcff33f0bec0_31 : Cases norm_fcff33f0bec0_31 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
-/
/- 原文节选　第六条　市城市管理行政主管部门应当会同市城乡规划行政主管部门组织编制户外广告设置规划，报市人民政府批准施行后公布。 -/
def norm_b8a3b682fcd5_6 : Norm := ⟨"市城市管理行政主管部门", "会同市城乡规划行政主管部门组织编制户外广告设置规划，报市人民政府批准施行后公布", .require⟩
theorem cases_b8a3b682fcd5_6 : Cases norm_b8a3b682fcd5_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市城市管理行政主管部门应当会同相关部门根据户外广告设置规划和城市容貌标准制定户外广告设施设置技术规范，报市人民政府批准施行后公布。 -/
def norm_b8a3b682fcd5_7 : Norm := ⟨"市城市管理行政主管部门", "会同相关部门根据户外广告设置规划和城市容貌标准制定户外广告设施设置技术规范，报市人民政府批准施行后公布", .require⟩
theorem cases_b8a3b682fcd5_7 : Cases norm_b8a3b682fcd5_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市管理行政主管部门应当建立巡查机制，及时查处户外广告设施设置违法行为。 -/
def norm_b8a3b682fcd5_23 : Norm := ⟨"城市管理行政主管部门", "建立巡查机制，及时查处户外广告设施设置违法行为", .require⟩
theorem cases_b8a3b682fcd5_23 : Cases norm_b8a3b682fcd5_23 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
-/
/- 原文节选　第五条　行政机关应当将其依法管理的经济发展信息以及与投资事项有关的信息向社会公开。 -/
def norm_55bb1cc815a9_5 : Norm := ⟨"行政机关", "将其依法管理的经济发展信息以及与投资事项有关的信息向社会公开", .require⟩
theorem cases_55bb1cc815a9_5 : Cases norm_55bb1cc815a9_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　行政机关应当实行行政执法责任制和执法责任过错追究制。 -/
def norm_55bb1cc815a9_11 : Norm := ⟨"行政机关", "实行行政执法责任制和执法责任过错追究制", .require⟩
theorem cases_55bb1cc815a9_11 : Cases norm_55bb1cc815a9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　行政机关不得因开会、学习等理由影响正常办公。 -/
def norm_55bb1cc815a9_12 : Norm := ⟨"行政机关", "因开会、学习等理由影响正常办公", .forbid⟩
theorem cases_55bb1cc815a9_12 : Cases norm_55bb1cc815a9_12 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　行政机关应当征询、听取投资者和企业对行政执法的意见，及时提供法律、政策、信息等咨询服务。 -/
def norm_55bb1cc815a9_15 : Norm := ⟨"行政机关", "征询、听取投资者和企业对行政执法的意见，及时提供法律、政策、信息等咨询服务", .require⟩
theorem cases_55bb1cc815a9_15 : Cases norm_55bb1cc815a9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　行政机关应当依法对中介机构进行管理、监督和指导，促进中介机构独立、客观、公正、诚信执业，为投资者和企业提供优质服务。 -/
def norm_55bb1cc815a9_16 : Norm := ⟨"行政机关", "依法对中介机构进行管理、监督和指导，促进中介机构独立、客观、公正、诚信执业，为投资者和企业提供优质服务", .require⟩
theorem cases_55bb1cc815a9_16 : Cases norm_55bb1cc815a9_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　行政管理部门应当提供办事指南。 -/
def norm_55bb1cc815a9_18 : Norm := ⟨"行政管理部门", "提供办事指南", .require⟩
theorem cases_55bb1cc815a9_18 : Cases norm_55bb1cc815a9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　行政管理部门应当根据法律、法规、规章的规定和管理工作需要进行行政检查。 -/
def norm_55bb1cc815a9_26 : Norm := ⟨"行政管理部门", "根据法律、法规、规章的规定和管理工作需要进行行政检查", .require⟩
theorem cases_55bb1cc815a9_26 : Cases norm_55bb1cc815a9_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　实施行政事业性收费的行政管理部门应当依法取得《收费许可证》。 -/
def norm_55bb1cc815a9_38 : Norm := ⟨"实施行政事业性收费的行政管理部门", "依法取得《收费许可证》", .require⟩
theorem cases_55bb1cc815a9_38 : Cases norm_55bb1cc815a9_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　司法机关应当依法打击危害公共安全、扰乱社会秩序和破坏社会主义市场经济秩序的违法犯罪活动，维护良好的社会治安环境和社会主义市场经济秩序。 -/
def norm_55bb1cc815a9_44 : Norm := ⟨"司法机关", "依法打击危害公共安全、扰乱社会秩序和破坏社会主义市场经济秩序的违法犯罪活动，维护良好的社会治安环境和社会主义市场经济秩序", .require⟩
theorem cases_55bb1cc815a9_44 : Cases norm_55bb1cc815a9_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　人民代表大会及其常务委员会应当对本级行政机关、司法机关贯彻实施本条例的情况开展调查、视察、执法检查。 -/
def norm_55bb1cc815a9_52 : Norm := ⟨"人民代表大会及其常务委员会", "对本级行政机关、司法机关贯彻实施本条例的情况开展调查、视察、执法检查", .require⟩
theorem cases_55bb1cc815a9_52 : Cases norm_55bb1cc815a9_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　各级人民政府应当对所属管理部门及其下级人民政府实施本条例情况进行监督检查，对存在的问题及时依法纠正。 -/
def norm_55bb1cc815a9_53 : Norm := ⟨"各级人民政府", "对所属管理部门及其下级人民政府实施本条例情况进行监督检查，对存在的问题及时依法纠正", .require⟩
theorem cases_55bb1cc815a9_53 : Cases norm_55bb1cc815a9_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　新闻单位应当对贯彻执行本条例的工作进行舆论监督。 -/
def norm_55bb1cc815a9_55 : Norm := ⟨"新闻单位", "对贯彻执行本条例的工作进行舆论监督", .require⟩
theorem cases_55bb1cc815a9_55 : Cases norm_55bb1cc815a9_55 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
-/
/- 原文节选　第七条　市城市管理委员会应当会同有关部门组织停车引导系统等公共停车信息系统的建设。 -/
def norm_3d742c8d7643_7 : Norm := ⟨"市城市管理委员会", "会同有关部门组织停车引导系统等公共停车信息系统的建设", .require⟩
theorem cases_3d742c8d7643_7 : Cases norm_3d742c8d7643_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市城市管理委员会应当会同发展和改革、规划、建设、公安等部门，根据城市总体规划和城市建设发展需要编制机动车停车场专项规划，报市人民政府批准后实施。 -/
def norm_3d742c8d7643_8 : Norm := ⟨"市城市管理委员会", "会同发展和改革、规划、建设、公安等部门，根据城市总体规划和城市建设发展需要编制机动车停车场专项规划，报市人民政府批准后实施", .require⟩
theorem cases_3d742c8d7643_8 : Cases norm_3d742c8d7643_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　开发建设单位应当按照批准的机动车停车场设计方案进行施工。 -/
def norm_3d742c8d7643_11 : Norm := ⟨"开发建设单位", "按照批准的机动车停车场设计方案进行施工", .require⟩
theorem cases_3d742c8d7643_11 : Cases norm_3d742c8d7643_11 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
-/
/- 原文节选　第四条　市人民政府应当将机动车和非道路移动机械排气污染防治工作纳入年度环境保护目标责任和考核评价体系，保障经费投入，健全监督管理体系，加强人员、装备、设施的配备，保障机构履职能力。 -/
def norm_bb0aee8de5a2_4 : Norm := ⟨"市人民政府", "将机动车和非道路移动机械排气污染防治工作纳入年度环境保护目标责任和考核评价体系，保障经费投入，健全监督管理体系，加强人员、装备、设施的配备，保障机构履职能力", .require⟩
theorem cases_bb0aee8de5a2_4 : Cases norm_bb0aee8de5a2_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当加强机动车和非道路移动机械排气污染防治法律、法规宣传教育。 -/
def norm_bb0aee8de5a2_6 : Norm := ⟨"各级人民政府", "加强机动车和非道路移动机械排气污染防治法律、法规宣传教育", .require⟩
theorem cases_bb0aee8de5a2_6 : Cases norm_bb0aee8de5a2_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当优化道路建设和管理，改善道路交通状况，减少机动车怠速和低速行驶造成的污染。 -/
def norm_bb0aee8de5a2_8 : Norm := ⟨"各级人民政府", "优化道路建设和管理，改善道路交通状况，减少机动车怠速和低速行驶造成的污染", .require⟩
theorem cases_bb0aee8de5a2_8 : Cases norm_bb0aee8de5a2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　车用燃料的经营者应当销售符合本市执行标准的车用燃料，并明示燃料质量标准，配套供应符合标准的车用氮氧化物还原剂。 -/
def norm_bb0aee8de5a2_16 : Norm := ⟨"车用燃料的经营者", "销售符合本市执行标准的车用燃料，并明示燃料质量标准，配套供应符合标准的车用氮氧化物还原剂", .require⟩
theorem cases_bb0aee8de5a2_16 : Cases norm_bb0aee8de5a2_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　环境保护行政主管部门应当会同公安机关交通管理部门通过信息联网实现数据共享，完善机动车排放检验信息核查机制。 -/
def norm_bb0aee8de5a2_23 : Norm := ⟨"环境保护行政主管部门", "会同公安机关交通管理部门通过信息联网实现数据共享，完善机动车排放检验信息核查机制", .require⟩
theorem cases_bb0aee8de5a2_23 : Cases norm_bb0aee8de5a2_23 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
-/
/- 原文节选　第十六条　水行政主管部门应当建立和保护水资源监测信息系统。 -/
def norm_d381e2ed950a_16 : Norm := ⟨"水行政主管部门", "建立和保护水资源监测信息系统", .require⟩
theorem cases_d381e2ed950a_16 : Cases norm_d381e2ed950a_16 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
-/
/- 原文节选　第七条　各级人民政府应当根据本地实际，制定并组织实施年度消防宣传教育计划，宣传消防安全知识，培育消防安全文化，提高全社会的消防安全意识和素质。 -/
def norm_1750f1c76530_7 : Norm := ⟨"各级人民政府", "根据本地实际，制定并组织实施年度消防宣传教育计划，宣传消防安全知识，培育消防安全文化，提高全社会的消防安全意识和素质", .require⟩
theorem cases_1750f1c76530_7 : Cases norm_1750f1c76530_7 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
-/
/- 原文节选　第二十八条　物业服务企业应当具有依法核发的物业服务企业资质证书，并按照核定的资质等级承揽相应的物业服务业务。 -/
def norm_5a700e25ed78_28 : Norm := ⟨"物业服务企业", "具有依法核发的物业服务企业资质证书，并按照核定的资质等级承揽相应的物业服务业务", .require⟩
theorem cases_5a700e25ed78_28 : Cases norm_5a700e25ed78_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　开发建设单位应当按照国家规定和房屋买卖合同约定的保修期限、范围等承担建筑物及附属设施设备的保修责任。 -/
def norm_5a700e25ed78_39 : Norm := ⟨"开发建设单位", "按照国家规定和房屋买卖合同约定的保修期限、范围等承担建筑物及附属设施设备的保修责任", .require⟩
theorem cases_5a700e25ed78_39 : Cases norm_5a700e25ed78_39 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　业主应当根据物业服务合同的约定交纳物业服务费用。 -/
def norm_5a700e25ed78_52 : Norm := ⟨"业主", "根据物业服务合同的约定交纳物业服务费用", .require⟩
theorem cases_5a700e25ed78_52 : Cases norm_5a700e25ed78_52 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
-/
/- 原文节选　第十五条　水行政部门应当做好节约用水统计工作。 -/
def norm_6ecc7719b904_15 : Norm := ⟨"水行政部门", "做好节约用水统计工作", .require⟩
theorem cases_6ecc7719b904_15 : Cases norm_6ecc7719b904_15 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
-/
/- 原文节选　第四条　市人民政府应当加强对城市轨道交通工作的领导，统筹协调城市轨道交通管理中的重大问题。 -/
def norm_5c8ff840c3c6_4 : Norm := ⟨"市人民政府", "加强对城市轨道交通工作的领导，统筹协调城市轨道交通管理中的重大问题", .require⟩
theorem cases_5c8ff840c3c6_4 : Cases norm_5c8ff840c3c6_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市人民政府应当做好城市轨道交通建设运营资金保障，促进城市轨道交通可持续发展。 -/
def norm_5c8ff840c3c6_5 : Norm := ⟨"市人民政府", "做好城市轨道交通建设运营资金保障，促进城市轨道交通可持续发展", .require⟩
theorem cases_5c8ff840c3c6_5 : Cases norm_5c8ff840c3c6_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市自然资源主管部门应当按照城市轨道交通规划，做好城市轨道交通沿线用地的控制管理。 -/
def norm_5c8ff840c3c6_8 : Norm := ⟨"市自然资源主管部门", "按照城市轨道交通规划，做好城市轨道交通沿线用地的控制管理", .require⟩
theorem cases_5c8ff840c3c6_8 : Cases norm_5c8ff840c3c6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　城市轨道交通经营单位应当在城市轨道交通线路安全保护区设置安全警示标志。 -/
def norm_5c8ff840c3c6_14 : Norm := ⟨"城市轨道交通经营单位", "在城市轨道交通线路安全保护区设置安全警示标志", .require⟩
theorem cases_5c8ff840c3c6_14 : Cases norm_5c8ff840c3c6_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市交通运输主管部门应当加强对城市轨道交通经营单位运营安全管理工作的监督检查，定期委托第三方机构组织专家开展运营安全评估工作。 -/
def norm_5c8ff840c3c6_29 : Norm := ⟨"市交通运输主管部门", "加强对城市轨道交通经营单位运营安全管理工作的监督检查，定期委托第三方机构组织专家开展运营安全评估工作", .require⟩
theorem cases_5c8ff840c3c6_29 : Cases norm_5c8ff840c3c6_29 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6
-/
/- 原文节选　第二条　市人民政府应当加强道路交通安全管理工作，完善道路交通安全管理工作机制，组织制定道路交通安全管理规划，将道路交通安全管理工作纳入国民经济和社会发展计划。 -/
def norm_3be8499e9693_2 : Norm := ⟨"市人民政府", "加强道路交通安全管理工作，完善道路交通安全管理工作机制，组织制定道路交通安全管理规划，将道路交通安全管理工作纳入国民经济和社会发展计划", .require⟩
theorem cases_3be8499e9693_2 : Cases norm_3be8499e9693_2 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当经常组织开展道路交通安全教育，将道路交通安全法律、法规纳入普法教育规划，增强公民的道路交通安全意识。 -/
def norm_3be8499e9693_6 : Norm := ⟨"各级人民政府", "经常组织开展道路交通安全教育，将道路交通安全法律、法规纳入普法教育规划，增强公民的道路交通安全意识", .require⟩
theorem cases_3be8499e9693_6 : Cases norm_3be8499e9693_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各类媒体及通讯单位应当依法履行道路交通安全宣传教育义务，发布道路交通安全公益广告和信息。 -/
def norm_3be8499e9693_11 : Norm := ⟨"各类媒体及通讯单位", "依法履行道路交通安全宣传教育义务，发布道路交通安全公益广告和信息", .require⟩
theorem cases_3be8499e9693_11 : Cases norm_3be8499e9693_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公安机关交通管理部门应当建立机动车违法行为抄告制度。 -/
def norm_3be8499e9693_17 : Norm := ⟨"公安机关交通管理部门", "建立机动车违法行为抄告制度", .require⟩
theorem cases_3be8499e9693_17 : Cases norm_3be8499e9693_17 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
-/
/- 原文节选　第八条　乡（镇）人民政府应当设置村邮站，并纳入村级公共服务平台。 -/
def norm_eb4dafc7cff9_8 : Norm := ⟨"乡（镇）人民政府", "设置村邮站，并纳入村级公共服务平台", .require⟩
theorem cases_eb4dafc7cff9_8 : Cases norm_eb4dafc7cff9_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　社区居民委员会应当根据实际需要设立邮政服务站，确定专人代办邮政业务，邮政企业按照规定支付代办人员业务酬金。 -/
def norm_eb4dafc7cff9_9 : Norm := ⟨"社区居民委员会", "根据实际需要设立邮政服务站，确定专人代办邮政业务，邮政企业按照规定支付代办人员业务酬金", .require⟩
theorem cases_eb4dafc7cff9_9 : Cases norm_eb4dafc7cff9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　邮政企业应当负责对村邮站、社区邮政服务站的业务指导和培训。 -/
def norm_eb4dafc7cff9_10 : Norm := ⟨"邮政企业", "负责对村邮站、社区邮政服务站的业务指导和培训", .require⟩
theorem cases_eb4dafc7cff9_10 : Cases norm_eb4dafc7cff9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当建立健全本行政区域内邮政业安全管理工作协调机制，市邮政管理机构做好邮政业安全监督管理工作。 -/
def norm_eb4dafc7cff9_18 : Norm := ⟨"市人民政府", "建立健全本行政区域内邮政业安全管理工作协调机制，市邮政管理机构做好邮政业安全监督管理工作", .require⟩
theorem cases_eb4dafc7cff9_18 : Cases norm_eb4dafc7cff9_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市邮政管理机构应当制定突发事件应急预案，建立突发事件应急机制。 -/
def norm_eb4dafc7cff9_19 : Norm := ⟨"市邮政管理机构", "制定突发事件应急预案，建立突发事件应急机制", .require⟩
theorem cases_eb4dafc7cff9_19 : Cases norm_eb4dafc7cff9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市邮政管理机构应当建立服务质量社会监督体系，聘请社会监督员对邮政、快递服务质量进行监督和评议。 -/
def norm_eb4dafc7cff9_24 : Norm := ⟨"市邮政管理机构", "建立服务质量社会监督体系，聘请社会监督员对邮政、快递服务质量进行监督和评议", .require⟩
theorem cases_eb4dafc7cff9_24 : Cases norm_eb4dafc7cff9_24 .aligned .opposed := obligation _ _

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
-/
/- 原文节选　第七条　气象主管机构应当根据雷电灾害防御规划，按照布局合理、信息共享、有效利用的原则，加强雷电监测网和预警系统建设，健全雷电灾害防御体系。 -/
def norm_4dbf274a3075_7 : Norm := ⟨"气象主管机构", "根据雷电灾害防御规划，按照布局合理、信息共享、有效利用的原则，加强雷电监测网和预警系统建设，健全雷电灾害防御体系", .require⟩
theorem cases_4dbf274a3075_7 : Cases norm_4dbf274a3075_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市气象主管机构应当按照雷电监测资料共享、共用的原则，根据国家有关规定，与其他从事雷电监测的机构交换雷电监测资料。 -/
def norm_4dbf274a3075_9 : Norm := ⟨"市气象主管机构", "按照雷电监测资料共享、共用的原则，根据国家有关规定，与其他从事雷电监测的机构交换雷电监测资料", .require⟩
theorem cases_4dbf274a3075_9 : Cases norm_4dbf274a3075_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　防雷装置的施工单位应当按照审核同意的设计方案进行施工，并接受气象主管机构的监督管理。 -/
def norm_4dbf274a3075_16 : Norm := ⟨"防雷装置的施工单位", "按照审核同意的设计方案进行施工，并接受气象主管机构的监督管理", .require⟩
theorem cases_4dbf274a3075_16 : Cases norm_4dbf274a3075_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　防雷装置所有者应当主动申报年度检测，委托具有防雷装置检测资质的单位对投入使用后的防雷装置进行检测。 -/
def norm_4dbf274a3075_20 : Norm := ⟨"防雷装置所有者", "主动申报年度检测，委托具有防雷装置检测资质的单位对投入使用后的防雷装置进行检测", .require⟩
theorem cases_4dbf274a3075_20 : Cases norm_4dbf274a3075_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　气象主管机构应当及时开展雷电灾害调查和鉴定，查清雷电灾害的原因和性质，提出整改措施。 -/
def norm_4dbf274a3075_26 : Norm := ⟨"气象主管机构", "及时开展雷电灾害调查和鉴定，查清雷电灾害的原因和性质，提出整改措施", .require⟩
theorem cases_4dbf274a3075_26 : Cases norm_4dbf274a3075_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　气象主管机构应当及时向本级人民政府和上级气象主管机构上报本行政区域内的重大雷电灾害和年度雷电灾害情况，并根据雷电灾害情况及时提出防雷减灾建议。 -/
def norm_4dbf274a3075_27 : Norm := ⟨"气象主管机构", "及时向本级人民政府和上级气象主管机构上报本行政区域内的重大雷电灾害和年度雷电灾害情况，并根据雷电灾害情况及时提出防雷减灾建议", .require⟩
theorem cases_4dbf274a3075_27 : Cases norm_4dbf274a3075_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　气象主管机构应当组织对本行政区域内的大型建设工程、重点工程、爆炸危险环境等建设项目进行雷击风险评估，确保公共安全。 -/
def norm_4dbf274a3075_28 : Norm := ⟨"气象主管机构", "组织对本行政区域内的大型建设工程、重点工程、爆炸危险环境等建设项目进行雷击风险评估，确保公共安全", .require⟩
theorem cases_4dbf274a3075_28 : Cases norm_4dbf274a3075_28 .aligned .opposed := obligation _ _

end LocalLaw.Duty
