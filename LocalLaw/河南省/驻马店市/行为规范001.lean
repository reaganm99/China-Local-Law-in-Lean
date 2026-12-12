import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
-/
/- 原文节选　第二十七条　自然资源和规划部门应当对开发建设单位配套建设的中小学校、幼儿园是否符合规划条件进行核实。 -/
def norm_2e9d104412a2_27 : Norm := ⟨"自然资源和规划部门", "对开发建设单位配套建设的中小学校、幼儿园是否符合规划条件进行核实", .require⟩
theorem cases_2e9d104412a2_27 : Cases norm_2e9d104412a2_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当组织有关部门编制中小学校、幼儿园建设需要缴纳的行政事业性收费、服务性收费和政府性基金清单，并向社会公布。 -/
def norm_2e9d104412a2_32 : Norm := ⟨"市人民政府", "组织有关部门编制中小学校、幼儿园建设需要缴纳的行政事业性收费、服务性收费和政府性基金清单，并向社会公布", .require⟩
theorem cases_2e9d104412a2_32 : Cases norm_2e9d104412a2_32 .aligned .opposed := obligation _ _

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
-/
/- 原文节选　第九条　供餐单位应当依法取得食品经营许可证，严格按照食品经营许可证载明的经营项目进行经营，并在显著位置悬挂或者摆放。 -/
def norm_1074fba9df06_9 : Norm := ⟨"供餐单位", "依法取得食品经营许可证，严格按照食品经营许可证载明的经营项目进行经营，并在显著位置悬挂或者摆放", .require⟩
theorem cases_1074fba9df06_9 : Cases norm_1074fba9df06_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　教育行政部门应当遵循公开、公平、公正原则，通过招投标程序选定入围校外供餐单位，并将名单向社会公布。 -/
def norm_1074fba9df06_11 : Norm := ⟨"教育行政部门", "遵循公开、公平、公正原则，通过招投标程序选定入围校外供餐单位，并将名单向社会公布", .require⟩
theorem cases_1074fba9df06_11 : Cases norm_1074fba9df06_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　供餐单位应当建立并执行从业人员健康管理制度。 -/
def norm_1074fba9df06_14 : Norm := ⟨"供餐单位", "建立并执行从业人员健康管理制度", .require⟩
theorem cases_1074fba9df06_14 : Cases norm_1074fba9df06_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　供餐单位应当根据卫生健康部门发布的学生餐营养指南等标准，科学制定供餐食谱。 -/
def norm_1074fba9df06_15 : Norm := ⟨"供餐单位", "根据卫生健康部门发布的学生餐营养指南等标准，科学制定供餐食谱", .require⟩
theorem cases_1074fba9df06_15 : Cases norm_1074fba9df06_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　供餐单位应当建立食品、食品添加剂和食品相关产品进货查验记录制度。 -/
def norm_1074fba9df06_19 : Norm := ⟨"供餐单位", "建立食品、食品添加剂和食品相关产品进货查验记录制度", .require⟩
theorem cases_1074fba9df06_19 : Cases norm_1074fba9df06_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　供餐单位应当按照保证食品安全的要求贮存食品，定期检查库存，及时清理变质或者超过保质期的食品。 -/
def norm_1074fba9df06_20 : Norm := ⟨"供餐单位", "按照保证食品安全的要求贮存食品，定期检查库存，及时清理变质或者超过保质期的食品", .require⟩
theorem cases_1074fba9df06_20 : Cases norm_1074fba9df06_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　供餐单位应当严格遵守法律、法规和食品安全标准，采用新鲜食材，当餐加工制作，确保食品安全、营养、健康。 -/
def norm_1074fba9df06_21 : Norm := ⟨"供餐单位", "严格遵守法律、法规和食品安全标准，采用新鲜食材，当餐加工制作，确保食品安全、营养、健康", .require⟩
theorem cases_1074fba9df06_21 : Cases norm_1074fba9df06_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　供餐单位应当使用符合食品安全国家标准的餐饮具。 -/
def norm_1074fba9df06_24 : Norm := ⟨"供餐单位", "使用符合食品安全国家标准的餐饮具", .require⟩
theorem cases_1074fba9df06_24 : Cases norm_1074fba9df06_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　供餐单位应当做到明厨亮灶，通过视频、透明玻璃窗、玻璃墙等方式，实现加工、操作可视化、透明化和全程公开。 -/
def norm_1074fba9df06_25 : Norm := ⟨"供餐单位", "做到明厨亮灶，通过视频、透明玻璃窗、玻璃墙等方式，实现加工、操作可视化、透明化和全程公开", .require⟩
theorem cases_1074fba9df06_25 : Cases norm_1074fba9df06_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　供餐单位应当制定食品安全事故处置方案，定期开展应急演练。 -/
def norm_1074fba9df06_29 : Norm := ⟨"供餐单位", "制定食品安全事故处置方案，定期开展应急演练", .require⟩
theorem cases_1074fba9df06_29 : Cases norm_1074fba9df06_29 .aligned .opposed := obligation _ _

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
-/
/- 原文节选　第四条　各级人民政府应当加强优化营商环境工作的组织领导，建立健全优化营商环境工作协调机制，解决优化营商环境工作中的重大问题。 -/
def norm_d031c4f9c2b2_4 : Norm := ⟨"各级人民政府", "加强优化营商环境工作的组织领导，建立健全优化营商环境工作协调机制，解决优化营商环境工作中的重大问题", .require⟩
theorem cases_d031c4f9c2b2_4 : Cases norm_d031c4f9c2b2_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　村（居）民委员会应当根据政府规划和招商引资需要，协助政府相关部门，为企业经营提供便利服务。 -/
def norm_d031c4f9c2b2_5 : Norm := ⟨"村（居）民委员会", "根据政府规划和招商引资需要，协助政府相关部门，为企业经营提供便利服务", .require⟩
theorem cases_d031c4f9c2b2_5 : Cases norm_d031c4f9c2b2_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当严格落实节约集约用地制度，完善土地储备制度，加强土地利用年度计划和土地供应计划管理，优化用地审批供应方式，提高项目用地审批供应效率，有效保障重点建设项目、基础设施项目和民生工程用地需求。 -/
def norm_d031c4f9c2b2_8 : Norm := ⟨"各级人民政府", "严格落实节约集约用地制度，完善土地储备制度，加强土地利用年度计划和土地供应计划管理，优化用地审批供应方式，提高项目用地审批供应效率，有效保障重点建设项目、基础设施项目和民生工程用地需求", .require⟩
theorem cases_d031c4f9c2b2_8 : Cases norm_d031c4f9c2b2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府政务服务和大数据管理部门应当组织建立全市统一的一体化在线政务服务平台，整合数据资源、优化业务流程、强化部门协同，实现政务服务线上线下融合互通、数据共享。 -/
def norm_d031c4f9c2b2_18 : Norm := ⟨"市人民政府政务服务和大数据管理部门", "组织建立全市统一的一体化在线政务服务平台，整合数据资源、优化业务流程、强化部门协同，实现政务服务线上线下融合互通、数据共享", .require⟩
theorem cases_d031c4f9c2b2_18 : Cases norm_d031c4f9c2b2_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　行政执法机关应当创新监管方式，梳理市场主体法律风险点，综合运用信息引导、劝告、指导、提醒、建议等非强制方式，强化市场主体法律风险防控。 -/
def norm_d031c4f9c2b2_26 : Norm := ⟨"行政执法机关", "创新监管方式，梳理市场主体法律风险点，综合运用信息引导、劝告、指导、提醒、建议等非强制方式，强化市场主体法律风险防控", .require⟩
theorem cases_d031c4f9c2b2_26 : Cases norm_d031c4f9c2b2_26 .aligned .opposed := obligation _ _

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
-/
/- 原文节选　第四条　市人民政府应当统筹协调全市农村生活垃圾治理工作，将农村生活垃圾治理纳入国民经济和社会发展规划，确定治理目标，制定促进农村生活垃圾减量化、资源化、无害化的政策，建立协调、监督机制。 -/
def norm_31768060d934_4 : Norm := ⟨"市人民政府", "统筹协调全市农村生活垃圾治理工作，将农村生活垃圾治理纳入国民经济和社会发展规划，确定治理目标，制定促进农村生活垃圾减量化、资源化、无害化的政策，建立协调、监督机制", .require⟩
theorem cases_31768060d934_4 : Cases norm_31768060d934_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及有关部门应当加强农村生活垃圾治理宣传教育，弘扬社会主义核心价值观，倡导绿色、文明、健康的生产生活方式，形成全社会共同参与的良好氛围。 -/
def norm_31768060d934_7 : Norm := ⟨"各级人民政府及有关部门", "加强农村生活垃圾治理宣传教育，弘扬社会主义核心价值观，倡导绿色、文明、健康的生产生活方式，形成全社会共同参与的良好氛围", .require⟩
theorem cases_31768060d934_7 : Cases norm_31768060d934_7 .aligned .opposed := obligation _ _

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
-/
/- 原文节选　第二十一条　城市供水行政主管部门应当会同自然资源和规划、生态环境等部门依法划定城市供水管道及其附属设施安全保护范围。 -/
def norm_065526bfbc6a_21 : Norm := ⟨"城市供水行政主管部门", "会同自然资源和规划、生态环境等部门依法划定城市供水管道及其附属设施安全保护范围", .require⟩
theorem cases_065526bfbc6a_21 : Cases norm_065526bfbc6a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市公共供水企业和自建设施供水单位应当按照国家规定的水质标准供水，严格按照国家标准要求的检测方式、检测指标、检测频率，对出厂水和供水管网末梢水水质进行检测，建立检测档案，按照要求向城市供水和卫生健康行政主管部门报送水质检测资料，并定期向社会公开供水水质信息。 -/
def norm_065526bfbc6a_26 : Norm := ⟨"城市公共供水企业和自建设施供水单位", "按照国家规定的水质标准供水，严格按照国家标准要求的检测方式、检测指标、检测频率，对出厂水和供水管网末梢水水质进行检测，建立检测档案，按照要求向城市供水和卫生健康行政主管部门报送水质检测资料，并定期向社会公开供水水质信息", .require⟩
theorem cases_065526bfbc6a_26 : Cases norm_065526bfbc6a_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市公共供水企业应当与用户签订供水用水合同，明确供水和用水双方的权利和义务。 -/
def norm_065526bfbc6a_30 : Norm := ⟨"城市公共供水企业", "与用户签订供水用水合同，明确供水和用水双方的权利和义务", .require⟩
theorem cases_065526bfbc6a_30 : Cases norm_065526bfbc6a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市公共供水企业应当保持不间断供水并确保水压达标。 -/
def norm_065526bfbc6a_31 : Norm := ⟨"城市公共供水企业", "保持不间断供水并确保水压达标", .require⟩
theorem cases_065526bfbc6a_31 : Cases norm_065526bfbc6a_31 .aligned .opposed := obligation _ _

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
-/
/- 原文节选　第六条　交通运输主管部门应当会同有关部门根据国土空间规划和城市综合交通体系规划，编制城市公共汽车客运专项规划，报本级人民政府批准。 -/
def norm_a33f5a33cc2b_6 : Norm := ⟨"交通运输主管部门", "会同有关部门根据国土空间规划和城市综合交通体系规划，编制城市公共汽车客运专项规划，报本级人民政府批准", .require⟩
theorem cases_a33f5a33cc2b_6 : Cases norm_a33f5a33cc2b_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　任何单位和个人不得擅自占用、移动、拆除、损毁城市公共汽车客运设施。 -/
def norm_a33f5a33cc2b_11 : Norm := ⟨"任何单位和个人", "擅自占用、移动、拆除、损毁城市公共汽车客运设施", .forbid⟩
theorem cases_a33f5a33cc2b_11 : Cases norm_a33f5a33cc2b_11 .opposed .aligned := prohibition _ _

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
-/
/- 原文节选　第七条　各级人民政府应当加强市容环境卫生知识的宣传教育，营造维护市容环境卫生的良好风气。 -/
def norm_6e0584873b33_7 : Norm := ⟨"各级人民政府", "加强市容环境卫生知识的宣传教育，营造维护市容环境卫生的良好风气", .require⟩
theorem cases_6e0584873b33_7 : Cases norm_6e0584873b33_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　城市管理综合执法部门应当建立市容环境卫生责任考评制度，加强对责任区市容环境卫生的监督管理。 -/
def norm_6e0584873b33_13 : Norm := ⟨"城市管理综合执法部门", "建立市容环境卫生责任考评制度，加强对责任区市容环境卫生的监督管理", .require⟩
theorem cases_6e0584873b33_13 : Cases norm_6e0584873b33_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得擅自占用城市道路、人行过街天桥以及其他公共场所设摊经营、兜售物品、举办大型活动。 -/
def norm_6e0584873b33_18 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、人行过街天桥以及其他公共场所设摊经营、兜售物品、举办大型活动", .forbid⟩
theorem cases_6e0584873b33_18 : Cases norm_6e0584873b33_18 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　自然资源和规划主管部门应当按照城市停车场设计标准和规范要求，合理规划公共停车场。 -/
def norm_6e0584873b33_19 : Norm := ⟨"自然资源和规划主管部门", "按照城市停车场设计标准和规范要求，合理规划公共停车场", .require⟩
theorem cases_6e0584873b33_19 : Cases norm_6e0584873b33_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当组织有关部门制定户外广告、牌匾、标识设置的管理规定，并向社会公布。 -/
def norm_6e0584873b33_23 : Norm := ⟨"市人民政府", "组织有关部门制定户外广告、牌匾、标识设置的管理规定，并向社会公布", .require⟩
theorem cases_6e0584873b33_23 : Cases norm_6e0584873b33_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得损坏或者擅自关闭、闲置、拆除环境卫生公共设施和生活垃圾处置设施。 -/
def norm_6e0584873b33_27 : Norm := ⟨"任何单位和个人", "损坏或者擅自关闭、闲置、拆除环境卫生公共设施和生活垃圾处置设施", .forbid⟩
theorem cases_6e0584873b33_27 : Cases norm_6e0584873b33_27 .opposed .aligned := prohibition _ _

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
-/
/- 原文节选　第八条　任何单位和个人不得擅自改变绿地系统规划、绿线和绿地性质、用途。 -/
def norm_7b62e7946981_8 : Norm := ⟨"任何单位和个人", "擅自改变绿地系统规划、绿线和绿地性质、用途", .forbid⟩
theorem cases_7b62e7946981_8 : Cases norm_7b62e7946981_8 .opposed .aligned := prohibition _ _

/- 原文节选　第十二条　自然资源和规划主管部门应当将工程建设项目的附属绿化工程的设计方案作为规划审核的内容。 -/
def norm_7b62e7946981_12 : Norm := ⟨"自然资源和规划主管部门", "将工程建设项目的附属绿化工程的设计方案作为规划审核的内容", .require⟩
theorem cases_7b62e7946981_12 : Cases norm_7b62e7946981_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_7b62e7946981_23 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_7b62e7946981_23 : Cases norm_7b62e7946981_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自移植、砍伐树木。 -/
def norm_7b62e7946981_25 : Norm := ⟨"任何单位和个人", "擅自移植、砍伐树木", .forbid⟩
theorem cases_7b62e7946981_25 : Cases norm_7b62e7946981_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　城市绿化主管部门应当会同林业等有关部门建立植物疫情监测预报网络，健全有害生物预警预防控制体系，加强植物检疫和有害生物防治。 -/
def norm_7b62e7946981_28 : Norm := ⟨"城市绿化主管部门", "会同林业等有关部门建立植物疫情监测预报网络，健全有害生物预警预防控制体系，加强植物检疫和有害生物防治", .require⟩
theorem cases_7b62e7946981_28 : Cases norm_7b62e7946981_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市绿化主管部门应当加强绿化资源调查、监测和监控，建立全市绿化管理信息系统，公布绿化建设、养护和管理的信息。 -/
def norm_7b62e7946981_30 : Norm := ⟨"城市绿化主管部门", "加强绿化资源调查、监测和监控，建立全市绿化管理信息系统，公布绿化建设、养护和管理的信息", .require⟩
theorem cases_7b62e7946981_30 : Cases norm_7b62e7946981_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市绿化主管部门应当建立城市绿化企业的守法和诚信档案，将企业守法和诚信情况作为绿化工程招投标活动和行业管理的重要依据。 -/
def norm_7b62e7946981_31 : Norm := ⟨"城市绿化主管部门", "建立城市绿化企业的守法和诚信档案，将企业守法和诚信情况作为绿化工程招投标活动和行业管理的重要依据", .require⟩
theorem cases_7b62e7946981_31 : Cases norm_7b62e7946981_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　有关行政主管部门应当建立监督机制，向社会公布受理投诉、举报电话，接受社会公众和新闻媒体监督。 -/
def norm_7b62e7946981_32 : Norm := ⟨"有关行政主管部门", "建立监督机制，向社会公布受理投诉、举报电话，接受社会公众和新闻媒体监督", .require⟩
theorem cases_7b62e7946981_32 : Cases norm_7b62e7946981_32 .aligned .opposed := obligation _ _

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
-/
/- 原文节选　第三条　各级人民政府应当对本行政区域内的大气环境质量负责。 -/
def norm_814908832c88_3 : Norm := ⟨"各级人民政府", "对本行政区域内的大气环境质量负责", .require⟩
theorem cases_814908832c88_3 : Cases norm_814908832c88_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　企事业单位和其他生产经营者应当采取有效措施，履行大气环境保护义务，防止、减少大气污染，对所造成的损害依法承担责任。 -/
def norm_814908832c88_5 : Norm := ⟨"企事业单位和其他生产经营者", "采取有效措施，履行大气环境保护义务，防止、减少大气污染，对所造成的损害依法承担责任", .require⟩
theorem cases_814908832c88_5 : Cases norm_814908832c88_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当组织县（区）人民政府开展大气污染联合防治，建立大气污染预警联动应对响应机制，定期召开联席会议，协商解决大气污染防治重大问题。 -/
def norm_814908832c88_6 : Norm := ⟨"市人民政府", "组织县（区）人民政府开展大气污染联合防治，建立大气污染预警联动应对响应机制，定期召开联席会议，协商解决大气污染防治重大问题", .require⟩
theorem cases_814908832c88_6 : Cases norm_814908832c88_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市生态环境主管部门应当建立大气污染防治大数据平台。 -/
def norm_814908832c88_9 : Norm := ⟨"市生态环境主管部门", "建立大气污染防治大数据平台", .require⟩
theorem cases_814908832c88_9 : Cases norm_814908832c88_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市生态环境主管部门应当按照有关规定，对非道路移动机械进行编码，实施高排放控制区管理，减少污染物排放。 -/
def norm_814908832c88_27 : Norm := ⟨"市生态环境主管部门", "按照有关规定，对非道路移动机械进行编码，实施高排放控制区管理，减少污染物排放", .require⟩
theorem cases_814908832c88_27 : Cases norm_814908832c88_27 .aligned .opposed := obligation _ _

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
-/
/- 原文节选　第八条　居民住宅区消防供水设施的维护单位应当保持消防供水设施的水压和水量。 -/
def norm_3a3abd587f2f_8 : Norm := ⟨"居民住宅区消防供水设施的维护单位", "保持消防供水设施的水压和水量", .require⟩
theorem cases_3a3abd587f2f_8 : Cases norm_3a3abd587f2f_8 .aligned .opposed := obligation _ _

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
-/
/- 原文节选　第七条　市人民政府自然资源和规划主管部门应当建立山体保护工作信息平台，与相关县（区）人民政府和负有山体保护管理职责的有关部门共享山体保护信息。 -/
def norm_5feb71f4ca71_7 : Norm := ⟨"市人民政府自然资源和规划主管部门", "建立山体保护工作信息平台，与相关县（区）人民政府和负有山体保护管理职责的有关部门共享山体保护信息", .require⟩
theorem cases_5feb71f4ca71_7 : Cases norm_5feb71f4ca71_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府以及有关部门应当开展山体保护的宣传教育，增强公众山体保护意识。 -/
def norm_5feb71f4ca71_9 : Norm := ⟨"各级人民政府以及有关部门", "开展山体保护的宣传教育，增强公众山体保护意识", .require⟩
theorem cases_5feb71f4ca71_9 : Cases norm_5feb71f4ca71_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府自然资源和规划主管部门应当依据国土空间总体规划，编制山体保护规划，报市人民政府批准并公布实施。 -/
def norm_5feb71f4ca71_11 : Norm := ⟨"市人民政府自然资源和规划主管部门", "依据国土空间总体规划，编制山体保护规划，报市人民政府批准并公布实施", .require⟩
theorem cases_5feb71f4ca71_11 : Cases norm_5feb71f4ca71_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　任何单位和个人不得擅自改变经依法批准的山体保护规划。 -/
def norm_5feb71f4ca71_13 : Norm := ⟨"任何单位和个人", "擅自改变经依法批准的山体保护规划", .forbid⟩
theorem cases_5feb71f4ca71_13 : Cases norm_5feb71f4ca71_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　市人民政府自然资源和规划主管部门应当会同有关部门对本市行政区域内的山体资源情况进行普查、登记，建立山体保护名录，并向社会公布。 -/
def norm_5feb71f4ca71_14 : Norm := ⟨"市人民政府自然资源和规划主管部门", "会同有关部门对本市行政区域内的山体资源情况进行普查、登记，建立山体保护名录，并向社会公布", .require⟩
theorem cases_5feb71f4ca71_14 : Cases norm_5feb71f4ca71_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　相关县（区）人民政府应当依据山体保护控制线埋设保护界桩、设立保护标志，标明保护范围、责任单位和举报电话。 -/
def norm_5feb71f4ca71_16 : Norm := ⟨"相关县（区）人民政府", "依据山体保护控制线埋设保护界桩、设立保护标志，标明保护范围、责任单位和举报电话", .require⟩
theorem cases_5feb71f4ca71_16 : Cases norm_5feb71f4ca71_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　相关县（区）人民政府应当对山体保护范围内已建的宾馆、招待所、培训中心、疗养院、商品住宅以及与山体保护无关的其他建筑开展专项调查，依据山体保护规划制定分类处置方案。 -/
def norm_5feb71f4ca71_22 : Norm := ⟨"相关县（区）人民政府", "对山体保护范围内已建的宾馆、招待所、培训中心、疗养院、商品住宅以及与山体保护无关的其他建筑开展专项调查，依据山体保护规划制定分类处置方案", .require⟩
theorem cases_5feb71f4ca71_22 : Cases norm_5feb71f4ca71_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　相关县（区）人民政府应当对本行政区域范围内遭到破坏的山体进行普查，制定修复计划。 -/
def norm_5feb71f4ca71_23 : Norm := ⟨"相关县（区）人民政府", "对本行政区域范围内遭到破坏的山体进行普查，制定修复计划", .require⟩
theorem cases_5feb71f4ca71_23 : Cases norm_5feb71f4ca71_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　相关县（区）人民政府应当制定废石、矿渣等固体废物综合利用计划和优惠政策，推动社会资本投资开展废石、矿渣等固体废物综合利用。 -/
def norm_5feb71f4ca71_28 : Norm := ⟨"相关县（区）人民政府", "制定废石、矿渣等固体废物综合利用计划和优惠政策，推动社会资本投资开展废石、矿渣等固体废物综合利用", .require⟩
theorem cases_5feb71f4ca71_28 : Cases norm_5feb71f4ca71_28 .aligned .opposed := obligation _ _

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
-/
/- 原文节选　第十五条　市政设施主管部门应当对市政设施养护、维修单位进行监督检查和日常考核。 -/
def norm_6bfc63f50cca_15 : Norm := ⟨"市政设施主管部门", "对市政设施养护、维修单位进行监督检查和日常考核", .require⟩
theorem cases_6bfc63f50cca_15 : Cases norm_6bfc63f50cca_15 .aligned .opposed := obligation _ _

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
-/
/- 原文节选　第十六条　医疗机构应当保持诊疗场所整洁，规范就医秩序，提高服务质量，为行动不便及其他危急重病人提供便利服务。 -/
def norm_106b3a7d4343_16 : Norm := ⟨"医疗机构", "保持诊疗场所整洁，规范就医秩序，提高服务质量，为行动不便及其他危急重病人提供便利服务", .require⟩
theorem cases_106b3a7d4343_16 : Cases norm_106b3a7d4343_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当严格执行抚恤优待规定。 -/
def norm_106b3a7d4343_19 : Norm := ⟨"各级人民政府", "严格执行抚恤优待规定", .require⟩
theorem cases_106b3a7d4343_19 : Cases norm_106b3a7d4343_19 .aligned .opposed := obligation _ _

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
-/
/- 原文节选　第十四条　燃气工程的建设单位应当按照有关档案管理的规定，建立健全项目建设档案，并在项目竣工验收合格后三个月内向城市建设档案管理部门移交项目建设档案。 -/
def norm_7a125f218c58_14 : Norm := ⟨"燃气工程的建设单位", "按照有关档案管理的规定，建立健全项目建设档案，并在项目竣工验收合格后三个月内向城市建设档案管理部门移交项目建设档案", .require⟩
theorem cases_7a125f218c58_14 : Cases norm_7a125f218c58_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　燃气经营者应当设立安全员，负责燃气设施的日常运营维护、安全巡查和宣传燃气安全知识等工作。 -/
def norm_7a125f218c58_31 : Norm := ⟨"燃气经营者", "设立安全员，负责燃气设施的日常运营维护、安全巡查和宣传燃气安全知识等工作", .require⟩
theorem cases_7a125f218c58_31 : Cases norm_7a125f218c58_31 .aligned .opposed := obligation _ _

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
-/
/- 原文节选　第十七条　电梯维护保养单位不得将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包。 -/
def norm_a070b3695fb3_17 : Norm := ⟨"电梯维护保养单位", "将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包", .forbid⟩
theorem cases_a070b3695fb3_17 : Cases norm_a070b3695fb3_17 .opposed .aligned := prohibition _ _

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
-/
/- 原文节选　第五条　市人民政府和饮用水水源所在地县级人民政府应当将饮用水水源保护纳入国民经济和社会发展规划，加大公共财政的投入，促进经济建设和饮用水水源保护协调发展。 -/
def norm_21aab0de83b8_5 : Norm := ⟨"市人民政府和饮用水水源所在地县级人民政府", "将饮用水水源保护纳入国民经济和社会发展规划，加大公共财政的投入，促进经济建设和饮用水水源保护协调发展", .require⟩
theorem cases_21aab0de83b8_5 : Cases norm_21aab0de83b8_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府和饮用水水源所在地县级人民政府及其有关部门应当加强饮用水水源保护的宣传，普及保护知识，增强保护意识。 -/
def norm_21aab0de83b8_6 : Norm := ⟨"市人民政府和饮用水水源所在地县级人民政府及其有关部门", "加强饮用水水源保护的宣传，普及保护知识，增强保护意识", .require⟩
theorem cases_21aab0de83b8_6 : Cases norm_21aab0de83b8_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　生态环境主管部门应当会同有关部门编制饮用水水源保护专项规划，报同级人民政府批准，并报同级人民代表大会常务委员会备案。 -/
def norm_21aab0de83b8_9 : Norm := ⟨"生态环境主管部门", "会同有关部门编制饮用水水源保护专项规划，报同级人民政府批准，并报同级人民代表大会常务委员会备案", .require⟩
theorem cases_21aab0de83b8_9 : Cases norm_21aab0de83b8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府和饮用水水源所在地县级人民政府应当按照规范的标准和技术要求，在饮用水水源保护区的边界，设立明确的地理界标和明显的警示标志，并在一级保护区边界设置隔离防护设施，实行封闭式管理。 -/
def norm_21aab0de83b8_10 : Norm := ⟨"市人民政府和饮用水水源所在地县级人民政府", "按照规范的标准和技术要求，在饮用水水源保护区的边界，设立明确的地理界标和明显的警示标志，并在一级保护区边界设置隔离防护设施，实行封闭式管理", .require⟩
theorem cases_21aab0de83b8_10 : Cases norm_21aab0de83b8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　属地县级公安机关应当在饮用水水源保护区划定危险化学品、有毒有害物质运输车辆限制通行的区域，并设置限行标志。 -/
def norm_21aab0de83b8_13 : Norm := ⟨"属地县级公安机关", "在饮用水水源保护区划定危险化学品、有毒有害物质运输车辆限制通行的区域，并设置限行标志", .require⟩
theorem cases_21aab0de83b8_13 : Cases norm_21aab0de83b8_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　水库管理机构应当建立健全巡查制度，定期对饮用水水源保护区及其相关设施进行巡查。 -/
def norm_21aab0de83b8_24 : Norm := ⟨"水库管理机构", "建立健全巡查制度，定期对饮用水水源保护区及其相关设施进行巡查", .require⟩
theorem cases_21aab0de83b8_24 : Cases norm_21aab0de83b8_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府和饮用水水源所在地县级人民政府应当组织制定饮用水安全突发事件应急预案，配备应急救援设施设备和应急物资，建立应急救援队伍。 -/
def norm_21aab0de83b8_25 : Norm := ⟨"市人民政府和饮用水水源所在地县级人民政府", "组织制定饮用水安全突发事件应急预案，配备应急救援设施设备和应急物资，建立应急救援队伍", .require⟩
theorem cases_21aab0de83b8_25 : Cases norm_21aab0de83b8_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府和饮用水水源所在地县级人民政府应当每年向同级人民代表大会常务委员会报告饮用水水源保护工作情况。 -/
def norm_21aab0de83b8_27 : Norm := ⟨"市人民政府和饮用水水源所在地县级人民政府", "每年向同级人民代表大会常务委员会报告饮用水水源保护工作情况", .require⟩
theorem cases_21aab0de83b8_27 : Cases norm_21aab0de83b8_27 .aligned .opposed := obligation _ _

end LocalLaw.Duty
