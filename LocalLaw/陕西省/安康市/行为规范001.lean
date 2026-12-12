import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
-/
/- 原文节选　第四十七条　市人民政府应当组织建立健全生态文明建设制度，构建产权清晰、多元参与、激励约束并重、系统完整的生态文明建设制度体系，推动各项制度相互衔接，增强生态文明建设制度体系的系统性、整体性、协同性。 -/
def norm_5d7e0c0b3893_47 : Norm := ⟨"市人民政府", "组织建立健全生态文明建设制度，构建产权清晰、多元参与、激励约束并重、系统完整的生态文明建设制度体系，推动各项制度相互衔接，增强生态文明建设制度体系的系统性、整体性、协同性", .require⟩
theorem cases_5d7e0c0b3893_47 : Cases norm_5d7e0c0b3893_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　审计机关应当按照规定对承担自然资源资产管理和生态环境保护工作的主要领导干部开展自然资源资产离任审计。 -/
def norm_5d7e0c0b3893_52 : Norm := ⟨"审计机关", "按照规定对承担自然资源资产管理和生态环境保护工作的主要领导干部开展自然资源资产离任审计", .require⟩
theorem cases_5d7e0c0b3893_52 : Cases norm_5d7e0c0b3893_52 .aligned .opposed := obligation _ _

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
-/
/- 原文节选　第十四条　中小学校应当按照国家规定将劳动教育纳入培养方案和课程方案，结合当地资源以及学校自身条件，建立综合性、实践性、开放性、针对性的劳动教育课程体系。 -/
def norm_5861900f2674_14 : Norm := ⟨"中小学校", "按照国家规定将劳动教育纳入培养方案和课程方案，结合当地资源以及学校自身条件，建立综合性、实践性、开放性、针对性的劳动教育课程体系", .require⟩
theorem cases_5861900f2674_14 : Cases norm_5861900f2674_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　中小学校应当根据学生身心发展特征，制定劳动教育项目清单，组建劳动兴趣小组、社团，组织学生参与绿化养护、卫生保洁、垃圾分类、手工制作、家务劳动、电器维修等实践活动，开展劳动技能、劳动成果展示和劳动竞赛。 -/
def norm_5861900f2674_15 : Norm := ⟨"中小学校", "根据学生身心发展特征，制定劳动教育项目清单，组建劳动兴趣小组、社团，组织学生参与绿化养护、卫生保洁、垃圾分类、手工制作、家务劳动、电器维修等实践活动，开展劳动技能、劳动成果展示和劳动竞赛", .require⟩
theorem cases_5861900f2674_15 : Cases norm_5861900f2674_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　中小学校应当根据学生数量配备专兼职劳动教育教师，开展培训工作，提升教师专业能力和素养。 -/
def norm_5861900f2674_16 : Norm := ⟨"中小学校", "根据学生数量配备专兼职劳动教育教师，开展培训工作，提升教师专业能力和素养", .require⟩
theorem cases_5861900f2674_16 : Cases norm_5861900f2674_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　中小学校应当每学年设立劳动周，组织学生参加集体劳动教育实践活动。 -/
def norm_5861900f2674_18 : Norm := ⟨"中小学校", "每学年设立劳动周，组织学生参加集体劳动教育实践活动", .require⟩
theorem cases_5861900f2674_18 : Cases norm_5861900f2674_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　中小学校应当关注残疾、情绪行为障碍以及有其他特殊情况的学生，为其安排适宜的劳动任务。 -/
def norm_5861900f2674_19 : Norm := ⟨"中小学校", "关注残疾、情绪行为障碍以及有其他特殊情况的学生，为其安排适宜的劳动任务", .require⟩
theorem cases_5861900f2674_19 : Cases norm_5861900f2674_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　中小学校应当加强劳动教育安全管理，合理安排劳动项目的强度、时长，配备劳动安全设备设施，保障学生人身安全。 -/
def norm_5861900f2674_22 : Norm := ⟨"中小学校", "加强劳动教育安全管理，合理安排劳动项目的强度、时长，配备劳动安全设备设施，保障学生人身安全", .require⟩
theorem cases_5861900f2674_22 : Cases norm_5861900f2674_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　中小学校应当加强校园劳动文化建设，利用校园文化载体，宣传技术能手、能工巧匠、劳动模范等先进人物事迹，结合植树节、劳动节、丰收节、劳动周等开展劳动教育主题活动，营造校园劳动文化氛围。 -/
def norm_5861900f2674_23 : Norm := ⟨"中小学校", "加强校园劳动文化建设，利用校园文化载体，宣传技术能手、能工巧匠、劳动模范等先进人物事迹，结合植树节、劳动节、丰收节、劳动周等开展劳动教育主题活动，营造校园劳动文化氛围", .require⟩
theorem cases_5861900f2674_23 : Cases norm_5861900f2674_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　中小学校应当通过家长会、家访以及邀请家长参加主题活动等方式，开展劳动教育的宣传和指导，引导家长形成正确的劳动教育认知，促进家庭与学校共同教育。 -/
def norm_5861900f2674_24 : Norm := ⟨"中小学校", "通过家长会、家访以及邀请家长参加主题活动等方式，开展劳动教育的宣传和指导，引导家长形成正确的劳动教育认知，促进家庭与学校共同教育", .require⟩
theorem cases_5861900f2674_24 : Cases norm_5861900f2674_24 .aligned .opposed := obligation _ _

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
-/
/- 原文节选　第七条　市人民政府应当依法加强对化龙山保护区保护和管理工作的领导，将化龙山保护区的保护和管理纳入本市国民经济和社会发展规划，并将保护、科研、建设、管理经费纳入本级政府财政预算。 -/
def norm_bc198767c740_7 : Norm := ⟨"市人民政府", "依法加强对化龙山保护区保护和管理工作的领导，将化龙山保护区的保护和管理纳入本市国民经济和社会发展规划，并将保护、科研、建设、管理经费纳入本级政府财政预算", .require⟩
theorem cases_bc198767c740_7 : Cases norm_bc198767c740_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　化龙山保护区管理机构应当根据保护和管理需要在核心保护区和一般控制区的界线上及时设置自然保护区界碑界桩、电子标识或者电子围栏等界线标志。 -/
def norm_bc198767c740_13 : Norm := ⟨"化龙山保护区管理机构", "根据保护和管理需要在核心保护区和一般控制区的界线上及时设置自然保护区界碑界桩、电子标识或者电子围栏等界线标志", .require⟩
theorem cases_bc198767c740_13 : Cases norm_bc198767c740_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　化龙山保护区管理机构应当在确保生态得到保护的前提下，完善化龙山保护区公共服务体系，提升公共服务功能。 -/
def norm_bc198767c740_18 : Norm := ⟨"化龙山保护区管理机构", "在确保生态得到保护的前提下，完善化龙山保护区公共服务体系，提升公共服务功能", .require⟩
theorem cases_bc198767c740_18 : Cases norm_bc198767c740_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　化龙山保护区管理机构应当与化龙山保护区内集体所有林地的管护者签订保护管理协议，按照国家法律法规和政策兑现生态效益补偿资金。 -/
def norm_bc198767c740_24 : Norm := ⟨"化龙山保护区管理机构", "与化龙山保护区内集体所有林地的管护者签订保护管理协议，按照国家法律法规和政策兑现生态效益补偿资金", .require⟩
theorem cases_bc198767c740_24 : Cases norm_bc198767c740_24 .aligned .opposed := obligation _ _

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
-/
/- 原文节选　第五条　发展改革部门应当加强对反餐饮浪费工作的组织协调，会同相关部门部署反餐饮浪费工作。 -/
def norm_c455d5cc0af8_5 : Norm := ⟨"发展改革部门", "加强对反餐饮浪费工作的组织协调，会同相关部门部署反餐饮浪费工作", .require⟩
theorem cases_c455d5cc0af8_5 : Cases norm_c455d5cc0af8_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　设有食堂的单位应当建立健全食堂餐饮管理制度和监督机制，加强食品采购、储存和加工管理，科学评估用餐需求，合理采购、制餐、配餐，健康、经济、规范提供餐食。 -/
def norm_c455d5cc0af8_14 : Norm := ⟨"设有食堂的单位", "建立健全食堂餐饮管理制度和监督机制，加强食品采购、储存和加工管理，科学评估用餐需求，合理采购、制餐、配餐，健康、经济、规范提供餐食", .require⟩
theorem cases_c455d5cc0af8_14 : Cases norm_c455d5cc0af8_14 .aligned .opposed := obligation _ _

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
-/
/- 原文节选　第五十二条　市人民政府应当加强对征集立法建议项目和执行立法规划、立法计划的统筹协调。 -/
def norm_3ecba978946f_52 : Norm := ⟨"市人民政府", "加强对征集立法建议项目和执行立法规划、立法计划的统筹协调", .require⟩
theorem cases_3ecba978946f_52 : Cases norm_3ecba978946f_52 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　市人民代表大会常务委员会应当建立立法专家咨询制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制。 -/
def norm_3ecba978946f_61 : Norm := ⟨"市人民代表大会常务委员会", "建立立法专家咨询制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制", .require⟩
theorem cases_3ecba978946f_61 : Cases norm_3ecba978946f_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　市人民代表大会常务委员会应当根据国家、省立法情况、全国和省人大常务委员会要求以及本市经济社会发展需要或者执法检查、立法后评估的情况以及有关的专门委员会和工作委员会的建议，组织开展市地方性法规的清理工作。 -/
def norm_3ecba978946f_63 : Norm := ⟨"市人民代表大会常务委员会", "根据国家、省立法情况、全国和省人大常务委员会要求以及本市经济社会发展需要或者执法检查、立法后评估的情况以及有关的专门委员会和工作委员会的建议，组织开展市地方性法规的清理工作", .require⟩
theorem cases_3ecba978946f_63 : Cases norm_3ecba978946f_63 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　市人民代表大会常务委员会工作委员会和办事机构应当在立项、调研、起草、审议、公布、实施等各个环节，适时组织开展立法宣传工作，通过多种途径和方式发布立法信息、介绍情况、回应关切。 -/
def norm_3ecba978946f_65 : Norm := ⟨"市人民代表大会常务委员会工作委员会和办事机构", "在立项、调研、起草、审议、公布、实施等各个环节，适时组织开展立法宣传工作，通过多种途径和方式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_3ecba978946f_65 : Cases norm_3ecba978946f_65 .aligned .opposed := obligation _ _

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
-/
/- 原文节选　第六条　住房和城乡建设主管部门应当加强城市排水与污水处理设施信息系统建设与管理，建立信息动态更新和共享机制，提升城市排水与污水处理的监督管理水平。 -/
def norm_9aef9bf942a0_6 : Norm := ⟨"住房和城乡建设主管部门", "加强城市排水与污水处理设施信息系统建设与管理，建立信息动态更新和共享机制，提升城市排水与污水处理的监督管理水平", .require⟩
theorem cases_9aef9bf942a0_6 : Cases norm_9aef9bf942a0_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　住房和城乡建设主管部门和相关部门应当加强城市排水与污水处理相关法律法规的宣传，提高全社会科学、安全、规范排水和生态环境保护意识。 -/
def norm_9aef9bf942a0_8 : Norm := ⟨"住房和城乡建设主管部门和相关部门", "加强城市排水与污水处理相关法律法规的宣传，提高全社会科学、安全、规范排水和生态环境保护意识", .require⟩
theorem cases_9aef9bf942a0_8 : Cases norm_9aef9bf942a0_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　住房和城乡建设主管部门应当会同有关部门编制本行政区域城市排水与污水处理规划，报本级人民政府批准后实施，并报上一级人民政府城市排水主管部门备案。 -/
def norm_9aef9bf942a0_9 : Norm := ⟨"住房和城乡建设主管部门", "会同有关部门编制本行政区域城市排水与污水处理规划，报本级人民政府批准后实施，并报上一级人民政府城市排水主管部门备案", .require⟩
theorem cases_9aef9bf942a0_9 : Cases norm_9aef9bf942a0_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　住房和城乡建设主管部门应当因地制宜，按照排水行为影响城市排水与污水处理设施安全运行的程度，对排水户进行分级分类管理。 -/
def norm_9aef9bf942a0_22 : Norm := ⟨"住房和城乡建设主管部门", "因地制宜，按照排水行为影响城市排水与污水处理设施安全运行的程度，对排水户进行分级分类管理", .require⟩
theorem cases_9aef9bf942a0_22 : Cases norm_9aef9bf942a0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　住房和城乡建设主管部门应当按照国家有关规定建立城市排涝风险评估制度和灾害后评估制度，在汛前对城市排水设施进行全面检查，重点加强广场、立交桥下、地下构筑物、棚户区等易涝点的治理，对发现的问题，责成有关单位限期处理，强化排涝措施，增加必要的强制排水设施和装备。 -/
def norm_9aef9bf942a0_27 : Norm := ⟨"住房和城乡建设主管部门", "按照国家有关规定建立城市排涝风险评估制度和灾害后评估制度，在汛前对城市排水设施进行全面检查，重点加强广场、立交桥下、地下构筑物、棚户区等易涝点的治理，对发现的问题，责成有关单位限期处理，强化排涝措施，增加必要的强制排水设施和装备", .require⟩
theorem cases_9aef9bf942a0_27 : Cases norm_9aef9bf942a0_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　住房和城乡建设主管部门应当与城市污水处理设施维护运营单位签订维护运营合同，明确双方权利义务。 -/
def norm_9aef9bf942a0_28 : Norm := ⟨"住房和城乡建设主管部门", "与城市污水处理设施维护运营单位签订维护运营合同，明确双方权利义务", .require⟩
theorem cases_9aef9bf942a0_28 : Cases norm_9aef9bf942a0_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　排水单位和个人应当按照国家有关规定缴纳污水处理费，污水处理费按用水量逐月计收。 -/
def norm_9aef9bf942a0_31 : Norm := ⟨"排水单位和个人", "按照国家有关规定缴纳污水处理费，污水处理费按用水量逐月计收", .require⟩
theorem cases_9aef9bf942a0_31 : Cases norm_9aef9bf942a0_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　住房和城乡建设主管部门应当会同有关部门，加强对城市排水与污水处理设施运行维护和保护的监督检查，并将检查情况及结果向社会公开。 -/
def norm_9aef9bf942a0_37 : Norm := ⟨"住房和城乡建设主管部门", "会同有关部门，加强对城市排水与污水处理设施运行维护和保护的监督检查，并将检查情况及结果向社会公开", .require⟩
theorem cases_9aef9bf942a0_37 : Cases norm_9aef9bf942a0_37 .aligned .opposed := obligation _ _

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
-/
/- 原文节选　第九条　市公安机关应当建立统一的养犬管理信息系统，并对接在线政务服务平台。 -/
def norm_8bed1bcc9ebe_9 : Norm := ⟨"市公安机关", "建立统一的养犬管理信息系统，并对接在线政务服务平台", .require⟩
theorem cases_8bed1bcc9ebe_9 : Cases norm_8bed1bcc9ebe_9 .aligned .opposed := obligation _ _

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
-/
/- 原文节选　第八条　家庭成员应当尊重、关心和照料老年人。 -/
def norm_7b9186209e1a_8 : Norm := ⟨"家庭成员", "尊重、关心和照料老年人", .require⟩
theorem cases_7b9186209e1a_8 : Cases norm_7b9186209e1a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　养老服务行业协会应当按照章程，加强行业自律和诚信建设，发挥在业务培训、信息咨询、第三方评估等方面的作用，建立健全行业规范，制定和推动实施居家养老服务相关标准，促进居家养老服务行业规范发展。 -/
def norm_7b9186209e1a_10 : Norm := ⟨"养老服务行业协会", "按照章程，加强行业自律和诚信建设，发挥在业务培训、信息咨询、第三方评估等方面的作用，建立健全行业规范，制定和推动实施居家养老服务相关标准，促进居家养老服务行业规范发展", .require⟩
theorem cases_7b9186209e1a_10 : Cases norm_7b9186209e1a_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　民政部门应当会同相关部门推进涉老信息的互联互通，实现与户籍、医疗、社会保险、社会救助等信息资源对接，推进养老服务与管理的智慧化应用。 -/
def norm_7b9186209e1a_25 : Norm := ⟨"民政部门", "会同相关部门推进涉老信息的互联互通，实现与户籍、医疗、社会保险、社会救助等信息资源对接，推进养老服务与管理的智慧化应用", .require⟩
theorem cases_7b9186209e1a_25 : Cases norm_7b9186209e1a_25 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　民政部门应当对居家养老服务机构服务流程、人员资质、服务质量、安全应急等进行监督管理。 -/
def norm_7b9186209e1a_41 : Norm := ⟨"民政部门", "对居家养老服务机构服务流程、人员资质、服务质量、安全应急等进行监督管理", .require⟩
theorem cases_7b9186209e1a_41 : Cases norm_7b9186209e1a_41 .aligned .opposed := obligation _ _

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
-/
/- 原文节选　第二十二条　城市管理行政主管部门应当建立检查、巡查制度，依法履行对户外广告设施的安全监督管理责任，及时查处户外广告设施设置违法行为。 -/
def norm_551502af1f56_22 : Norm := ⟨"城市管理行政主管部门", "建立检查、巡查制度，依法履行对户外广告设施的安全监督管理责任，及时查处户外广告设施设置违法行为", .require⟩
theorem cases_551502af1f56_22 : Cases norm_551502af1f56_22 .aligned .opposed := obligation _ _

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
-/
/- 原文节选　第六条　各级人民政府应当加强文明行为宣传教育，普及文明行为规范，引导全社会提高文明行为意识。 -/
def norm_a08ed858e78d_6 : Norm := ⟨"各级人民政府", "加强文明行为宣传教育，普及文明行为规范，引导全社会提高文明行为意识", .require⟩
theorem cases_a08ed858e78d_6 : Cases norm_a08ed858e78d_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　公民应当践行社会主义核心价值观，恪守社会公德、职业道德、家庭美德和个人品德，遵守宪法、法律、法规和公序良俗。 -/
def norm_a08ed858e78d_7 : Norm := ⟨"公民", "践行社会主义核心价值观，恪守社会公德、职业道德、家庭美德和个人品德，遵守宪法、法律、法规和公序良俗", .require⟩
theorem cases_a08ed858e78d_7 : Cases norm_a08ed858e78d_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市管理执法行政主管部门应当文明执法、加强监督管理，及时劝阻、有效制止城市市容管理中的不文明行为，依法查处违法行为。 -/
def norm_a08ed858e78d_22 : Norm := ⟨"城市管理执法行政主管部门", "文明执法、加强监督管理，及时劝阻、有效制止城市市容管理中的不文明行为，依法查处违法行为", .require⟩
theorem cases_a08ed858e78d_22 : Cases norm_a08ed858e78d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　卫生健康行政主管部门应当组织开展爱国卫生运动，实施病媒生物综合预防控制措施，将依法行医、文明行医、文明就医纳入医疗管理工作规范，促进医疗机构、医疗场所的文明行为。 -/
def norm_a08ed858e78d_23 : Norm := ⟨"卫生健康行政主管部门", "组织开展爱国卫生运动，实施病媒生物综合预防控制措施，将依法行医、文明行医、文明就医纳入医疗管理工作规范，促进医疗机构、医疗场所的文明行为", .require⟩
theorem cases_a08ed858e78d_23 : Cases norm_a08ed858e78d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　生态环境行政主管部门应当加强监督管理，采取有效措施，及时制止污染水质、大气、土壤等破坏生态的不文明行为，依法查处违法行为。 -/
def norm_a08ed858e78d_24 : Norm := ⟨"生态环境行政主管部门", "加强监督管理，采取有效措施，及时制止污染水质、大气、土壤等破坏生态的不文明行为，依法查处违法行为", .require⟩
theorem cases_a08ed858e78d_24 : Cases norm_a08ed858e78d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　社会行政事务主管部门应当加强社会组织管理，加强志愿服务行政管理及流浪乞讨人员救助管理，推进婚俗和殡葬改革，依法制止和纠正不文明行为，倡导文明新风。 -/
def norm_a08ed858e78d_26 : Norm := ⟨"社会行政事务主管部门", "加强社会组织管理，加强志愿服务行政管理及流浪乞讨人员救助管理，推进婚俗和殡葬改革，依法制止和纠正不文明行为，倡导文明新风", .require⟩
theorem cases_a08ed858e78d_26 : Cases norm_a08ed858e78d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　文化旅游行政主管部门应当加强旅游行业监管，规范旅行社、景区管理机构等旅游经营者及其从业人员的行为，促进文明旅游。 -/
def norm_a08ed858e78d_27 : Norm := ⟨"文化旅游行政主管部门", "加强旅游行业监管，规范旅行社、景区管理机构等旅游经营者及其从业人员的行为，促进文明旅游", .require⟩
theorem cases_a08ed858e78d_27 : Cases norm_a08ed858e78d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　教育行政主管部门应当指导、督促学校及其他教育机构开展文明行为规范、文明礼仪教育。 -/
def norm_a08ed858e78d_28 : Norm := ⟨"教育行政主管部门", "指导、督促学校及其他教育机构开展文明行为规范、文明礼仪教育", .require⟩
theorem cases_a08ed858e78d_28 : Cases norm_a08ed858e78d_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　互联网信息主管部门应当加强网络空间治理，净化网络环境，完善互联网信息内容管理和监督机制，制定互联网文明行为规范，加强对网络不文明行为的监管。 -/
def norm_a08ed858e78d_29 : Norm := ⟨"互联网信息主管部门", "加强网络空间治理，净化网络环境，完善互联网信息内容管理和监督机制，制定互联网文明行为规范，加强对网络不文明行为的监管", .require⟩
theorem cases_a08ed858e78d_29 : Cases norm_a08ed858e78d_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　应急管理行政主管部门应当依法履行突发自然灾害、安全生产领域与文明行为促进相关的监管职责。 -/
def norm_a08ed858e78d_31 : Norm := ⟨"应急管理行政主管部门", "依法履行突发自然灾害、安全生产领域与文明行为促进相关的监管职责", .require⟩
theorem cases_a08ed858e78d_31 : Cases norm_a08ed858e78d_31 .aligned .opposed := obligation _ _

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
-/
/- 原文节选　第六条　市人民政府应当建立全市统一的智慧停车公共服务系统，实现数据采集、智能停车、收费管理的综合开发利用，提供停车引导、泊位共享、服务评价、违停投诉等便捷服务。 -/
def norm_70263bde4585_6 : Norm := ⟨"市人民政府", "建立全市统一的智慧停车公共服务系统，实现数据采集、智能停车、收费管理的综合开发利用，提供停车引导、泊位共享、服务评价、违停投诉等便捷服务", .require⟩
theorem cases_70263bde4585_6 : Cases norm_70263bde4585_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　非经营性的临时停车场管理者应当在停车场出入口设置停车场标志，并公示停车场的使用时间、停车类型和其他有关事项。 -/
def norm_70263bde4585_29 : Norm := ⟨"非经营性的临时停车场管理者", "在停车场出入口设置停车场标志，并公示停车场的使用时间、停车类型和其他有关事项", .require⟩
theorem cases_70263bde4585_29 : Cases norm_70263bde4585_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　停车场经营者应当按照法律法规规定，在消防救援机构的指导下划设消防通道禁停区域，设置消防通道标志标识。 -/
def norm_70263bde4585_32 : Norm := ⟨"停车场经营者", "按照法律法规规定，在消防救援机构的指导下划设消防通道禁停区域，设置消防通道标志标识", .require⟩
theorem cases_70263bde4585_32 : Cases norm_70263bde4585_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　任何单位和个人不得将废弃的机动车在道路、广场等公共区域停放。 -/
def norm_70263bde4585_39 : Norm := ⟨"任何单位和个人", "将废弃的机动车在道路、广场等公共区域停放", .forbid⟩
theorem cases_70263bde4585_39 : Cases norm_70263bde4585_39 .opposed .aligned := prohibition _ _

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
-/
/- 原文节选　第十九条　市人民政府应当根据国家规定，制定和调整生态环境分区管控方案，报省生态环境主管部门备案后公布实施。 -/
def norm_cd8b0bce80e4_19 : Norm := ⟨"市人民政府", "根据国家规定，制定和调整生态环境分区管控方案，报省生态环境主管部门备案后公布实施", .require⟩
theorem cases_cd8b0bce80e4_19 : Cases norm_cd8b0bce80e4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　排放工业废水的企业应当采取有效措施，收集和处理产生的废水，防止污染环境。 -/
def norm_cd8b0bce80e4_26 : Norm := ⟨"排放工业废水的企业", "采取有效措施，收集和处理产生的废水，防止污染环境", .require⟩
theorem cases_cd8b0bce80e4_26 : Cases norm_cd8b0bce80e4_26 .aligned .opposed := obligation _ _

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
-/
/- 原文节选　第四条　市人民政府应当加强对凤堰梯田保护利用工作的领导，协调解决工作中的重大问题。 -/
def norm_f31e7a2909a0_4 : Norm := ⟨"市人民政府", "加强对凤堰梯田保护利用工作的领导，协调解决工作中的重大问题", .require⟩
theorem cases_f31e7a2909a0_4 : Cases norm_f31e7a2909a0_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　汉阴县人民政府应当组织编制凤堰梯田保护专项规划，依法报经批准后实施。 -/
def norm_f31e7a2909a0_12 : Norm := ⟨"汉阴县人民政府", "组织编制凤堰梯田保护专项规划，依法报经批准后实施", .require⟩
theorem cases_f31e7a2909a0_12 : Cases norm_f31e7a2909a0_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　汉阴县人民政府有关主管部门应当会同凤堰梯田管理机构对凤堰梯田保护区域内的重要景观进行调查、认定，做好保护和管理工作。 -/
def norm_f31e7a2909a0_17 : Norm := ⟨"汉阴县人民政府有关主管部门", "会同凤堰梯田管理机构对凤堰梯田保护区域内的重要景观进行调查、认定，做好保护和管理工作", .require⟩
theorem cases_f31e7a2909a0_17 : Cases norm_f31e7a2909a0_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　汉阴县人民政府应当按照凤堰梯田保护专项规划，有效利用凤堰梯田资源，开展健康有益的游览观光度假和文化娱乐活动，普及历史文化和科学知识，对凤堰梯田保护区域内开发利用项目依法给予政策支持。 -/
def norm_f31e7a2909a0_26 : Norm := ⟨"汉阴县人民政府", "按照凤堰梯田保护专项规划，有效利用凤堰梯田资源，开展健康有益的游览观光度假和文化娱乐活动，普及历史文化和科学知识，对凤堰梯田保护区域内开发利用项目依法给予政策支持", .require⟩
theorem cases_f31e7a2909a0_26 : Cases norm_f31e7a2909a0_26 .aligned .opposed := obligation _ _

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
-/
/- 原文节选　第三十五条　水行政主管部门应当在重要河道和重要河段设立固定观测断面，对河道断面、水位、冲淤、河势变化及堤防、护岸、护滩、险工等进行定期观测记载。 -/
def norm_37668a2b39dc_35 : Norm := ⟨"水行政主管部门", "在重要河道和重要河段设立固定观测断面，对河道断面、水位、冲淤、河势变化及堤防、护岸、护滩、险工等进行定期观测记载", .require⟩
theorem cases_37668a2b39dc_35 : Cases norm_37668a2b39dc_35 .aligned .opposed := obligation _ _

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
-/
/- 原文节选　第五条　物业服务行业协会应当加强行业自律管理，依法制定行业服务规范，建立健全服务质量评价体系，维护物业服务人及其从业人员的合法权益，推动物业服务行业健康有序发展。 -/
def norm_653562bb8a03_5 : Norm := ⟨"物业服务行业协会", "加强行业自律管理，依法制定行业服务规范，建立健全服务质量评价体系，维护物业服务人及其从业人员的合法权益，推动物业服务行业健康有序发展", .require⟩
theorem cases_653562bb8a03_5 : Cases norm_653562bb8a03_5 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　业主应当根据物业服务合同的约定或者相关规定交纳物业服务费。 -/
def norm_653562bb8a03_59 : Norm := ⟨"业主", "根据物业服务合同的约定或者相关规定交纳物业服务费", .require⟩
theorem cases_653562bb8a03_59 : Cases norm_653562bb8a03_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　单位和个人不得擅自占用、挖掘物业服务区域内的道路、场地，损害业主的共同利益。 -/
def norm_653562bb8a03_67 : Norm := ⟨"单位和个人", "擅自占用、挖掘物业服务区域内的道路、场地，损害业主的共同利益", .forbid⟩
theorem cases_653562bb8a03_67 : Cases norm_653562bb8a03_67 .opposed .aligned := prohibition _ _

/- 原文节选　第七十三条　建设单位和业主应当按照有关规定缴存维修资金。 -/
def norm_653562bb8a03_73 : Norm := ⟨"建设单位和业主", "按照有关规定缴存维修资金", .require⟩
theorem cases_653562bb8a03_73 : Cases norm_653562bb8a03_73 .aligned .opposed := obligation _ _

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
-/
/- 原文节选　第五条　市人民政府应当制定硒资源保护与利用的配套政策，建立地方性政策支持体系。 -/
def norm_cb192b0190a6_5 : Norm := ⟨"市人民政府", "制定硒资源保护与利用的配套政策，建立地方性政策支持体系", .require⟩
theorem cases_cb192b0190a6_5 : Cases norm_cb192b0190a6_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当依法推动建立本市硒产品质量安全标准体系。 -/
def norm_cb192b0190a6_19 : Norm := ⟨"市人民政府", "依法推动建立本市硒产品质量安全标准体系", .require⟩
theorem cases_cb192b0190a6_19 : Cases norm_cb192b0190a6_19 .aligned .opposed := obligation _ _

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
-/
/- 原文节选　第十五条　市文物行政主管部门应当加强红色文化遗存数字化建设及成果运用，提高红色文化遗存采集、管理和利用的信息化水平。 -/
def norm_279066df337a_15 : Norm := ⟨"市文物行政主管部门", "加强红色文化遗存数字化建设及成果运用，提高红色文化遗存采集、管理和利用的信息化水平", .require⟩
theorem cases_279066df337a_15 : Cases norm_279066df337a_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　红色文化遗存保护相关部门应当与保护管理责任人签订保护协议，定期对保护管理责任人进行技术指导、专业培训，提高保护管理能力。 -/
def norm_279066df337a_25 : Norm := ⟨"红色文化遗存保护相关部门", "与保护管理责任人签订保护协议，定期对保护管理责任人进行技术指导、专业培训，提高保护管理能力", .require⟩
theorem cases_279066df337a_25 : Cases norm_279066df337a_25 .aligned .opposed := obligation _ _

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
-/
/- 原文节选　第六条　街道居民议事会成员应当具有广泛的代表性，一般由工作生活在本街道辖区内的人大代表、政协委员和社会各方面人士组成。 -/
def norm_f027bfb22b4c_6 : Norm := ⟨"街道居民议事会成员", "具有广泛的代表性，一般由工作生活在本街道辖区内的人大代表、政协委员和社会各方面人士组成", .require⟩
theorem cases_f027bfb22b4c_6 : Cases norm_f027bfb22b4c_6 .aligned .opposed := obligation _ _

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
-/
/- 原文节选　第九条　市文化主管部门应当编制陕南民歌保护传承发展规划，报市人民政府批准后实施。 -/
def norm_335dc8225a58_9 : Norm := ⟨"市文化主管部门", "编制陕南民歌保护传承发展规划，报市人民政府批准后实施", .require⟩
theorem cases_335dc8225a58_9 : Cases norm_335dc8225a58_9 .aligned .opposed := obligation _ _

end LocalLaw.Duty
