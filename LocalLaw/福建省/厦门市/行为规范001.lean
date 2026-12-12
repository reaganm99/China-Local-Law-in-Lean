import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
-/
/- 原文节选　第九条　代表应当代表人民的利益和意志，通过参加专题调研、视察、代表小组活动和深入代表联系群众活动室（站）等形式，与原选举单位和人民群众保持密切联系，听取并反映意见和要求，积极提出建议、批评和意见。 -/
def norm_f8b6c7fc22d6_9 : Norm := ⟨"代表", "代表人民的利益和意志，通过参加专题调研、视察、代表小组活动和深入代表联系群众活动室（站）等形式，与原选举单位和人民群众保持密切联系，听取并反映意见和要求，积极提出建议、批评和意见", .require⟩
theorem cases_f8b6c7fc22d6_9 : Cases norm_f8b6c7fc22d6_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　承办单位应当重视代表建议、批评和意见的办理工作，列入本单位的议事日程，确定主管领导和承办人员，认真研究处理，保证办理质量。 -/
def norm_f8b6c7fc22d6_21 : Norm := ⟨"承办单位", "重视代表建议、批评和意见的办理工作，列入本单位的议事日程，确定主管领导和承办人员，认真研究处理，保证办理质量", .require⟩
theorem cases_f8b6c7fc22d6_21 : Cases norm_f8b6c7fc22d6_21 .aligned .opposed := obligation _ _

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
-/
/- 原文节选　第八条　市人民代表大会及其常务委员会应当发挥在立法工作中的主导作用，加强对立法工作的组织协调，统筹各方力量有序参与立法活动。 -/
def norm_1da5582e4105_8 : Norm := ⟨"市人民代表大会及其常务委员会", "发挥在立法工作中的主导作用，加强对立法工作的组织协调，统筹各方力量有序参与立法活动", .require⟩
theorem cases_1da5582e4105_8 : Cases norm_1da5582e4105_8 .aligned .opposed := obligation _ _

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
-/
/- 原文节选　第五条　企业应当依法建立本单位的工资支付制度。 -/
def norm_6a04c9e59538_5 : Norm := ⟨"企业", "依法建立本单位的工资支付制度", .require⟩
theorem cases_6a04c9e59538_5 : Cases norm_6a04c9e59538_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　用人单位应当与劳动者依法签订劳动合同。 -/
def norm_6a04c9e59538_7 : Norm := ⟨"用人单位", "与劳动者依法签订劳动合同", .require⟩
theorem cases_6a04c9e59538_7 : Cases norm_6a04c9e59538_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　用人单位应当每月至少支付一次工资。 -/
def norm_6a04c9e59538_9 : Norm := ⟨"用人单位", "每月至少支付一次工资", .require⟩
theorem cases_6a04c9e59538_9 : Cases norm_6a04c9e59538_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　用人单位应当自与劳动者建立劳动关系之日起计发劳动者工资。 -/
def norm_6a04c9e59538_12 : Norm := ⟨"用人单位", "自与劳动者建立劳动关系之日起计发劳动者工资", .require⟩
theorem cases_6a04c9e59538_12 : Cases norm_6a04c9e59538_12 .aligned .opposed := obligation _ _

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
-/
/- 原文节选　第五条　农村审计机构应当配备专职审计人员。 -/
def norm_3e68379f5f17_5 : Norm := ⟨"农村审计机构", "配备专职审计人员", .require⟩
theorem cases_3e68379f5f17_5 : Cases norm_3e68379f5f17_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　区农业行政主管部门应当将审计结论、审计意见书报市农业行政主管部门备案。 -/
def norm_3e68379f5f17_19 : Norm := ⟨"区农业行政主管部门", "将审计结论、审计意见书报市农业行政主管部门备案", .require⟩
theorem cases_3e68379f5f17_19 : Cases norm_3e68379f5f17_19 .aligned .opposed := obligation _ _

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
-/
/- 原文节选　第五条　各级人民政府应当支持、鼓励和保护华侨捐赠活动，对在捐赠兴办公益事业中作出贡献的应予以表彰。 -/
def norm_0d49b7259674_5 : Norm := ⟨"各级人民政府", "支持、鼓励和保护华侨捐赠活动，对在捐赠兴办公益事业中作出贡献的应予以表彰", .require⟩
theorem cases_0d49b7259674_5 : Cases norm_0d49b7259674_5 .aligned .opposed := obligation _ _

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
-/
/- 原文节选　第六条　市人民政府应当根据城乡规划管理的需要加强规划编制、规划展示和规划信息工作建设。 -/
def norm_480b70ef33e5_6 : Norm := ⟨"市人民政府", "根据城乡规划管理的需要加强规划编制、规划展示和规划信息工作建设", .require⟩
theorem cases_480b70ef33e5_6 : Cases norm_480b70ef33e5_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当对经批准实施的城市总体规划每五年进行一次评估，采取论证会、听证会或者其他方式公开征求意见，并将附具征求意见情况的评估报告报市人民代表大会常务委员会和原审批机关。 -/
def norm_480b70ef33e5_17 : Norm := ⟨"市人民政府", "对经批准实施的城市总体规划每五年进行一次评估，采取论证会、听证会或者其他方式公开征求意见，并将附具征求意见情况的评估报告报市人民代表大会常务委员会和原审批机关", .require⟩
theorem cases_480b70ef33e5_17 : Cases norm_480b70ef33e5_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市城乡规划主管部门应当根据城乡发展需要，开展城市发展战略规划、项目概念咨询规划以及行动规划等规划研究工作。 -/
def norm_480b70ef33e5_21 : Norm := ⟨"市城乡规划主管部门", "根据城乡发展需要，开展城市发展战略规划、项目概念咨询规划以及行动规划等规划研究工作", .require⟩
theorem cases_480b70ef33e5_21 : Cases norm_480b70ef33e5_21 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市人民政府应当向本级人民代表大会常务委员会报告城乡规划的制定和实施情况，并接受监督。 -/
def norm_480b70ef33e5_52 : Norm := ⟨"市人民政府", "向本级人民代表大会常务委员会报告城乡规划的制定和实施情况，并接受监督", .require⟩
theorem cases_480b70ef33e5_52 : Cases norm_480b70ef33e5_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　市人民政府应当加强对规划、国土资源等行政主管部门和下级政府实施有关城乡规划的监督检查，及时处理城乡规划的制定与修改、实施中的违法或者不当行为。 -/
def norm_480b70ef33e5_53 : Norm := ⟨"市人民政府", "加强对规划、国土资源等行政主管部门和下级政府实施有关城乡规划的监督检查，及时处理城乡规划的制定与修改、实施中的违法或者不当行为", .require⟩
theorem cases_480b70ef33e5_53 : Cases norm_480b70ef33e5_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市城乡规划主管部门应当将规划实施过程中建设、设计、测绘等单位及个人的不良行为予以记录并公布。 -/
def norm_480b70ef33e5_56 : Norm := ⟨"市城乡规划主管部门", "将规划实施过程中建设、设计、测绘等单位及个人的不良行为予以记录并公布", .require⟩
theorem cases_480b70ef33e5_56 : Cases norm_480b70ef33e5_56 .aligned .opposed := obligation _ _

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
-/
/- 原文节选　第三条　各级人民政府应当加强对市容环境卫生工作的领导、组织、协调和监督。 -/
def norm_d60bbb56fa37_3 : Norm := ⟨"各级人民政府", "加强对市容环境卫生工作的领导、组织、协调和监督", .require⟩
theorem cases_d60bbb56fa37_3 : Cases norm_d60bbb56fa37_3 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市容环境卫生行政主管部门应当加强对市容环境卫生责任区制度实施的指导、监督、检查和考评。 -/
def norm_d60bbb56fa37_14 : Norm := ⟨"市容环境卫生行政主管部门", "加强对市容环境卫生责任区制度实施的指导、监督、检查和考评", .require⟩
theorem cases_d60bbb56fa37_14 : Cases norm_d60bbb56fa37_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得占用城镇地区桥梁、人行天桥、地下通道设摊经营、兜售物品，影响市容环境卫生。 -/
def norm_d60bbb56fa37_21 : Norm := ⟨"任何单位和个人", "占用城镇地区桥梁、人行天桥、地下通道设摊经营、兜售物品，影响市容环境卫生", .forbid⟩
theorem cases_d60bbb56fa37_21 : Cases norm_d60bbb56fa37_21 .opposed .aligned := prohibition _ _

/- 原文节选　第三十五条　市市容环境卫生行政主管部门应当会同发展改革等部门，依据市容环境卫生专项规划制定环境卫生设施建设计划。 -/
def norm_d60bbb56fa37_35 : Norm := ⟨"市市容环境卫生行政主管部门", "会同发展改革等部门，依据市容环境卫生专项规划制定环境卫生设施建设计划", .require⟩
theorem cases_d60bbb56fa37_35 : Cases norm_d60bbb56fa37_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市容环境卫生专业管理部门应当按照国家有关规定进行公共厕所建设和管理，并指导辖区内有关单位建设、改造、管理单位内的公共厕所。 -/
def norm_d60bbb56fa37_38 : Norm := ⟨"市容环境卫生专业管理部门", "按照国家有关规定进行公共厕所建设和管理，并指导辖区内有关单位建设、改造、管理单位内的公共厕所", .require⟩
theorem cases_d60bbb56fa37_38 : Cases norm_d60bbb56fa37_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市市容环境卫生行政主管部门应当会同有关部门制定城市生活垃圾清扫、收集、运输和处置应急预案，建立城市生活垃圾应急处理系统，确保紧急或者特殊情况下城市生活垃圾的清扫、收集、运输和处置。 -/
def norm_d60bbb56fa37_45 : Norm := ⟨"市市容环境卫生行政主管部门", "会同有关部门制定城市生活垃圾清扫、收集、运输和处置应急预案，建立城市生活垃圾应急处理系统，确保紧急或者特殊情况下城市生活垃圾的清扫、收集、运输和处置", .require⟩
theorem cases_d60bbb56fa37_45 : Cases norm_d60bbb56fa37_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市市容环境卫生行政主管部门应当委托具有计量认证资质的机构，定期对生活垃圾处理场站的垃圾处置数量、质量和环境影响进行监测。 -/
def norm_d60bbb56fa37_47 : Norm := ⟨"市市容环境卫生行政主管部门", "委托具有计量认证资质的机构，定期对生活垃圾处理场站的垃圾处置数量、质量和环境影响进行监测", .require⟩
theorem cases_d60bbb56fa37_47 : Cases norm_d60bbb56fa37_47 .aligned .opposed := obligation _ _

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
-/
/- 原文节选　第二十二条　市政行政主管部门应当加强城市道路的管理和养护，保持道路设施完好。 -/
def norm_18b1a9e58074_22 : Norm := ⟨"市政行政主管部门", "加强城市道路的管理和养护，保持道路设施完好", .require⟩
theorem cases_18b1a9e58074_22 : Cases norm_18b1a9e58074_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自占用城市道路。 -/
def norm_18b1a9e58074_25 : Norm := ⟨"任何单位和个人", "擅自占用城市道路", .forbid⟩
theorem cases_18b1a9e58074_25 : Cases norm_18b1a9e58074_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自挖掘城市道路。 -/
def norm_18b1a9e58074_27 : Norm := ⟨"任何单位和个人", "擅自挖掘城市道路", .forbid⟩
theorem cases_18b1a9e58074_27 : Cases norm_18b1a9e58074_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　市政行政主管部门和各排水单位应当搞好各自的城市排水设施的管理、养护，保持其完好畅通。 -/
def norm_18b1a9e58074_30 : Norm := ⟨"市政行政主管部门和各排水单位", "搞好各自的城市排水设施的管理、养护，保持其完好畅通", .require⟩
theorem cases_18b1a9e58074_30 : Cases norm_18b1a9e58074_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　任何单位和个人不得擅自占用、挖掘城市防洪防海潮设施。 -/
def norm_18b1a9e58074_41 : Norm := ⟨"任何单位和个人", "擅自占用、挖掘城市防洪防海潮设施", .forbid⟩
theorem cases_18b1a9e58074_41 : Cases norm_18b1a9e58074_41 .opposed .aligned := prohibition _ _

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
-/
/- 原文节选　第十六条　被督导单位应当建立对教育工作的自查、自评制度，主动配合督导机构依法从事督导工作。 -/
def norm_1a50c49f72fd_16 : Norm := ⟨"被督导单位", "建立对教育工作的自查、自评制度，主动配合督导机构依法从事督导工作", .require⟩
theorem cases_1a50c49f72fd_16 : Cases norm_1a50c49f72fd_16 .aligned .opposed := obligation _ _

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
-/
/- 原文节选　第九条　各级人民政府应当采取措施，保护无居民海岛的自然资源、自然景观以及历史、人文遗迹。 -/
def norm_43da844c8fe7_9 : Norm := ⟨"各级人民政府", "采取措施，保护无居民海岛的自然资源、自然景观以及历史、人文遗迹", .require⟩
theorem cases_43da844c8fe7_9 : Cases norm_43da844c8fe7_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　利用无居民海岛的单位和个人应当按照保护方案保护海岛自然资源与生态环境，接受市海洋与渔业行政主管部门和其他有关行政管理部门的监督检查。 -/
def norm_43da844c8fe7_13 : Norm := ⟨"利用无居民海岛的单位和个人", "按照保护方案保护海岛自然资源与生态环境，接受市海洋与渔业行政主管部门和其他有关行政管理部门的监督检查", .require⟩
theorem cases_43da844c8fe7_13 : Cases norm_43da844c8fe7_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市海洋与渔业行政主管部门应当根据无居民海岛自然环境，采取科学方法，保护和增加无居民海岛的植被，防止水土流失。 -/
def norm_43da844c8fe7_14 : Norm := ⟨"市海洋与渔业行政主管部门", "根据无居民海岛自然环境，采取科学方法，保护和增加无居民海岛的植被，防止水土流失", .require⟩
theorem cases_43da844c8fe7_14 : Cases norm_43da844c8fe7_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市海洋与渔业行政主管部门应当组织进行无居民海岛调查，建立健全无居民海岛保护与利用信息资料管理和统计制度，加强对无居民海岛的巡护检查。 -/
def norm_43da844c8fe7_15 : Norm := ⟨"市海洋与渔业行政主管部门", "组织进行无居民海岛调查，建立健全无居民海岛保护与利用信息资料管理和统计制度，加强对无居民海岛的巡护检查", .require⟩
theorem cases_43da844c8fe7_15 : Cases norm_43da844c8fe7_15 .aligned .opposed := obligation _ _

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
-/
/- 原文节选　第五条　市人民政府应当建立申请最低生活保障家庭经济状况核对机制，为审核认定最低生活保障对象提供依据。 -/
def norm_1ae0a8d58382_5 : Norm := ⟨"市人民政府", "建立申请最低生活保障家庭经济状况核对机制，为审核认定最低生活保障对象提供依据", .require⟩
theorem cases_1ae0a8d58382_5 : Cases norm_1ae0a8d58382_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　人力资源和社会保障等有关部门应当对在法定劳动年龄内、有劳动能力的无业人员组织培训和就业服务，并将组织培训和就业服务情况告知民政部门。 -/
def norm_1ae0a8d58382_19 : Norm := ⟨"人力资源和社会保障等有关部门", "对在法定劳动年龄内、有劳动能力的无业人员组织培训和就业服务，并将组织培训和就业服务情况告知民政部门", .require⟩
theorem cases_1ae0a8d58382_19 : Cases norm_1ae0a8d58382_19 .aligned .opposed := obligation _ _

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
-/
/- 原文节选　第十四条　码头经营人应当根据航道状况、设计靠泊能力，安排具有足够水深、长度和相应设施、条件的泊位供船舶停泊。 -/
def norm_476dde04e2fc_14 : Norm := ⟨"码头经营人", "根据航道状况、设计靠泊能力，安排具有足够水深、长度和相应设施、条件的泊位供船舶停泊", .require⟩
theorem cases_476dde04e2fc_14 : Cases norm_476dde04e2fc_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　航道管理机构应当加强航道管理和养护，保持航道及其设施处于良好技术状态，保障航道畅通。 -/
def norm_476dde04e2fc_21 : Norm := ⟨"航道管理机构", "加强航道管理和养护，保持航道及其设施处于良好技术状态，保障航道畅通", .require⟩
theorem cases_476dde04e2fc_21 : Cases norm_476dde04e2fc_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当根据防御台风和港口发展实际，统筹规划建设避风坞和锚地。 -/
def norm_476dde04e2fc_32 : Norm := ⟨"市人民政府", "根据防御台风和港口发展实际，统筹规划建设避风坞和锚地", .require⟩
theorem cases_476dde04e2fc_32 : Cases norm_476dde04e2fc_32 .aligned .opposed := obligation _ _

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
-/
/- 原文节选　第二十条　使用海域的单位和个人应当承担保护海洋资源与生态环境的义务，接受市海洋行政主管部门和有关涉海管理部门的监督、检查。 -/
def norm_f2cb1e6fbf80_20 : Norm := ⟨"使用海域的单位和个人", "承担保护海洋资源与生态环境的义务，接受市海洋行政主管部门和有关涉海管理部门的监督、检查", .require⟩
theorem cases_f2cb1e6fbf80_20 : Cases norm_f2cb1e6fbf80_20 .aligned .opposed := obligation _ _

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
-/
/- 原文节选　第三条　市人民政府应当加强对海洋生态环境保护工作的领导，组织生态环境、自然资源和规划、海洋发展、港口、海事、海警等部门和机构建立跨部门协同监管工作机制，及时协调解决海洋生态环境保护工作中的重大事项。 -/
def norm_e3ad5a99602b_3 : Norm := ⟨"市人民政府", "加强对海洋生态环境保护工作的领导，组织生态环境、自然资源和规划、海洋发展、港口、海事、海警等部门和机构建立跨部门协同监管工作机制，及时协调解决海洋生态环境保护工作中的重大事项", .require⟩
theorem cases_e3ad5a99602b_3 : Cases norm_e3ad5a99602b_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当支持厦金海域生态环境协作保护，推进与金门合作开展海洋生态环境监测、预警与信息共享、应急处置、海洋生物多样性养护、海洋垃圾治理等工作。 -/
def norm_e3ad5a99602b_7 : Norm := ⟨"市人民政府", "支持厦金海域生态环境协作保护，推进与金门合作开展海洋生态环境监测、预警与信息共享、应急处置、海洋生物多样性养护、海洋垃圾治理等工作", .require⟩
theorem cases_e3ad5a99602b_7 : Cases norm_e3ad5a99602b_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当加强海洋生态环境保护对外合作与交流，健全国际海洋合作机制，促进海洋科学研究、海洋技术开发和转让的国际合作，提供海洋合作公共产品，支持参与国际海洋事务，建设国际特色海洋中心城市。 -/
def norm_e3ad5a99602b_8 : Norm := ⟨"市人民政府", "加强海洋生态环境保护对外合作与交流，健全国际海洋合作机制，促进海洋科学研究、海洋技术开发和转让的国际合作，提供海洋合作公共产品，支持参与国际海洋事务，建设国际特色海洋中心城市", .require⟩
theorem cases_e3ad5a99602b_8 : Cases norm_e3ad5a99602b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市自然资源和规划主管部门应当根据国土空间总体规划和保护海洋生态环境的需要，制定海岸带及海洋空间规划，并按照程序报市人民政府批准后组织实施。 -/
def norm_e3ad5a99602b_11 : Norm := ⟨"市自然资源和规划主管部门", "根据国土空间总体规划和保护海洋生态环境的需要，制定海岸带及海洋空间规划，并按照程序报市人民政府批准后组织实施", .require⟩
theorem cases_e3ad5a99602b_11 : Cases norm_e3ad5a99602b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　海岸工程和海洋工程建设项目的建设单位应当根据生态环境影响报告书、生态环境影响报告表以及审批意见，采用实施生态保护修复工程或者缴交海洋生态损失补偿金的方式进行海洋生态损失补偿。 -/
def norm_e3ad5a99602b_16 : Norm := ⟨"海岸工程和海洋工程建设项目的建设单位", "根据生态环境影响报告书、生态环境影响报告表以及审批意见，采用实施生态保护修复工程或者缴交海洋生态损失补偿金的方式进行海洋生态损失补偿", .require⟩
theorem cases_e3ad5a99602b_16 : Cases norm_e3ad5a99602b_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府及有关部门应当制定赤潮、风暴潮等海洋灾害应急预案和海上溢油等海洋污染事件应急预案，在发生海洋灾害或者海洋污染事件时，按照各自职责及时启动应急预案，采取有效措施，解除或者减轻危害。 -/
def norm_e3ad5a99602b_31 : Norm := ⟨"市人民政府及有关部门", "制定赤潮、风暴潮等海洋灾害应急预案和海上溢油等海洋污染事件应急预案，在发生海洋灾害或者海洋污染事件时，按照各自职责及时启动应急预案，采取有效措施，解除或者减轻危害", .require⟩
theorem cases_e3ad5a99602b_31 : Cases norm_e3ad5a99602b_31 .aligned .opposed := obligation _ _

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
-/
/- 原文节选　第六条　市物业管理协会应当加强行业指导和行业自律，规范行业经营行为，维护会员合法权益，组织物业服务行业从业人员的业务培训，促进物业服务企业依法、诚信经营，促进行业健康发展。 -/
def norm_19c266686d9d_6 : Norm := ⟨"市物业管理协会", "加强行业指导和行业自律，规范行业经营行为，维护会员合法权益，组织物业服务行业从业人员的业务培训，促进物业服务企业依法、诚信经营，促进行业健康发展", .require⟩
theorem cases_19c266686d9d_6 : Cases norm_19c266686d9d_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　建设单位应当在工程竣工验收备案之日起一年内向物业所在地的街道办事处（镇人民政府）提供业主清册、物业总建筑面积、各独立产权建筑面积、物业出售并交付使用时间及物业管理用房的位置、面积等资料。 -/
def norm_19c266686d9d_8 : Norm := ⟨"建设单位", "在工程竣工验收备案之日起一年内向物业所在地的街道办事处（镇人民政府）提供业主清册、物业总建筑面积、各独立产权建筑面积、物业出售并交付使用时间及物业管理用房的位置、面积等资料", .require⟩
theorem cases_19c266686d9d_8 : Cases norm_19c266686d9d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　业主委员会应当及时受理和处理业主投诉，并将处理情况及时反馈业主。 -/
def norm_19c266686d9d_17 : Norm := ⟨"业主委员会", "及时受理和处理业主投诉，并将处理情况及时反馈业主", .require⟩
theorem cases_19c266686d9d_17 : Cases norm_19c266686d9d_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　业主委员会应当依法按时组织召开业主大会会议。 -/
def norm_19c266686d9d_19 : Norm := ⟨"业主委员会", "依法按时组织召开业主大会会议", .require⟩
theorem cases_19c266686d9d_19 : Cases norm_19c266686d9d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　物业服务企业应当依照物业服务合同约定和物业的使用性质，妥善维修、养护、清洁、绿化和经营管理物业服务区域内的业主共有部分，维护物业服务区域内的基本秩序，采取合理措施保护业主的人身、财产安全，并接受业主和业主委员会对其履行物业服务合同的监督。 -/
def norm_19c266686d9d_21 : Norm := ⟨"物业服务企业", "依照物业服务合同约定和物业的使用性质，妥善维修、养护、清洁、绿化和经营管理物业服务区域内的业主共有部分，维护物业服务区域内的基本秩序，采取合理措施保护业主的人身、财产安全，并接受业主和业主委员会对其履行物业服务合同的监督", .require⟩
theorem cases_19c266686d9d_21 : Cases norm_19c266686d9d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　建设行政主管部门应当加强对物业服务企业及物业服务从业人员、业主委员会聘用的专职工作人员的信用评价和监管，建立诚信档案。 -/
def norm_19c266686d9d_23 : Norm := ⟨"建设行政主管部门", "加强对物业服务企业及物业服务从业人员、业主委员会聘用的专职工作人员的信用评价和监管，建立诚信档案", .require⟩
theorem cases_19c266686d9d_23 : Cases norm_19c266686d9d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市价格行政主管部门应当会同市建设行政主管部门按照质价相符的原则，制订物业服务等级标准和收费指导价，并向社会公布。 -/
def norm_19c266686d9d_24 : Norm := ⟨"市价格行政主管部门", "会同市建设行政主管部门按照质价相符的原则，制订物业服务等级标准和收费指导价，并向社会公布", .require⟩
theorem cases_19c266686d9d_24 : Cases norm_19c266686d9d_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　建设行政主管部门应当在银行设立专项维修资金专户，遵循专户存储、核算到户、专款专用、统一监管的原则，对专项维修资金的收取、存储、使用、增值和查询等进行统一监督管理。 -/
def norm_19c266686d9d_34 : Norm := ⟨"建设行政主管部门", "在银行设立专项维修资金专户，遵循专户存储、核算到户、专款专用、统一监管的原则，对专项维修资金的收取、存储、使用、增值和查询等进行统一监督管理", .require⟩
theorem cases_19c266686d9d_34 : Cases norm_19c266686d9d_34 .aligned .opposed := obligation _ _

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
-/
/- 原文节选　第九条　市生态环境主管部门应当会同有关部门建立生态环境监测网络，组织开展生态环境质量监测、污染源监督性监测和突发生态环境事件的应急监测。 -/
def norm_993539fdd7ec_9 : Norm := ⟨"市生态环境主管部门", "会同有关部门建立生态环境监测网络，组织开展生态环境质量监测、污染源监督性监测和突发生态环境事件的应急监测", .require⟩
theorem cases_993539fdd7ec_9 : Cases norm_993539fdd7ec_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　区人民政府和相关部门应当强化饮用水水源地环境日常监管，加强饮用水水源地及其沿途输送管网环境风险防控，建立水质监测预警和快速响应机制。 -/
def norm_993539fdd7ec_17 : Norm := ⟨"区人民政府和相关部门", "强化饮用水水源地环境日常监管，加强饮用水水源地及其沿途输送管网环境风险防控，建立水质监测预警和快速响应机制", .require⟩
theorem cases_993539fdd7ec_17 : Cases norm_993539fdd7ec_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　生态环境主管部门应当加强海洋垃圾综合治理的统筹协调。 -/
def norm_993539fdd7ec_22 : Norm := ⟨"生态环境主管部门", "加强海洋垃圾综合治理的统筹协调", .require⟩
theorem cases_993539fdd7ec_22 : Cases norm_993539fdd7ec_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当加强农村生态环境保护设施建设、农业农村污染防治和生态环境保护，推广生态循环农业和农业生态环境保护新技术，推进种养业废弃物资源化利用和无害化处理，加强对农业农村污染源的监测预警，保护和改善农村生态环境。 -/
def norm_993539fdd7ec_23 : Norm := ⟨"各级人民政府", "加强农村生态环境保护设施建设、农业农村污染防治和生态环境保护，推广生态循环农业和农业生态环境保护新技术，推进种养业废弃物资源化利用和无害化处理，加强对农业农村污染源的监测预警，保护和改善农村生态环境", .require⟩
theorem cases_993539fdd7ec_23 : Cases norm_993539fdd7ec_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　企业事业单位和其他生产经营者应当按照规定建设符合技术规范的排污口，确保排污口具备日常监督检查、采集样品、测速测流、污染物自动监测设备安装等条件。 -/
def norm_993539fdd7ec_32 : Norm := ⟨"企业事业单位和其他生产经营者", "按照规定建设符合技术规范的排污口，确保排污口具备日常监督检查、采集样品、测速测流、污染物自动监测设备安装等条件", .require⟩
theorem cases_993539fdd7ec_32 : Cases norm_993539fdd7ec_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　施工单位应当在施工现场周边设置围挡设施，实行封闭或者隔离施工，防止粉尘污染。 -/
def norm_993539fdd7ec_36 : Norm := ⟨"施工单位", "在施工现场周边设置围挡设施，实行封闭或者隔离施工，防止粉尘污染", .require⟩
theorem cases_993539fdd7ec_36 : Cases norm_993539fdd7ec_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　工程建设主管部门应当将施工现场的粉尘污染防治纳入工地文明施工管理。 -/
def norm_993539fdd7ec_37 : Norm := ⟨"工程建设主管部门", "将施工现场的粉尘污染防治纳入工地文明施工管理", .require⟩
theorem cases_993539fdd7ec_37 : Cases norm_993539fdd7ec_37 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　企业事业单位和其他生产经营者应当按照国家有关规定，开展突发生态环境事件风险评估和应急资源调查，对生态环境风险和环境安全隐患进行排查，并制定相应的风险防控措施和应急预案。 -/
def norm_993539fdd7ec_52 : Norm := ⟨"企业事业单位和其他生产经营者", "按照国家有关规定，开展突发生态环境事件风险评估和应急资源调查，对生态环境风险和环境安全隐患进行排查，并制定相应的风险防控措施和应急预案", .require⟩
theorem cases_993539fdd7ec_52 : Cases norm_993539fdd7ec_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　市生态环境主管部门和其他负有生态环境保护监督管理职能的部门应当健全生态环境信息公开制度，依法公开生态环境信息。 -/
def norm_993539fdd7ec_53 : Norm := ⟨"市生态环境主管部门和其他负有生态环境保护监督管理职能的部门", "健全生态环境信息公开制度，依法公开生态环境信息", .require⟩
theorem cases_993539fdd7ec_53 : Cases norm_993539fdd7ec_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　生态环境主管部门和其他负有生态环境保护监督管理职能的部门应当推动生态环境监测设施、危险废物和废弃电器电子产品处理设施、城市污水处理设施、垃圾处理设施等环保设施向社会公众开放。 -/
def norm_993539fdd7ec_54 : Norm := ⟨"生态环境主管部门和其他负有生态环境保护监督管理职能的部门", "推动生态环境监测设施、危险废物和废弃电器电子产品处理设施、城市污水处理设施、垃圾处理设施等环保设施向社会公众开放", .require⟩
theorem cases_993539fdd7ec_54 : Cases norm_993539fdd7ec_54 .aligned .opposed := obligation _ _

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
-/
/- 原文节选　第十一条　采矿权人必须按照开采与治理并重、边开采边治理的原则，严格依照开采方案和治理方案开采。 -/
def norm_ec0c86a69adf_11 : Norm := ⟨"采矿权人", "按照开采与治理并重、边开采边治理的原则，严格依照开采方案和治理方案开采", .require⟩
theorem cases_ec0c86a69adf_11 : Cases norm_ec0c86a69adf_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市资源规划管理部门应当会同相关行政管理部门对持证的采矿权人进行年审，年审结果应予公告。 -/
def norm_ec0c86a69adf_12 : Norm := ⟨"市资源规划管理部门", "会同相关行政管理部门对持证的采矿权人进行年审，年审结果应予公告", .require⟩
theorem cases_ec0c86a69adf_12 : Cases norm_ec0c86a69adf_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　任何单位和个人不得贩卖、承运无证开采的砂、石、土。 -/
def norm_ec0c86a69adf_13 : Norm := ⟨"任何单位和个人", "贩卖、承运无证开采的砂、石、土", .forbid⟩
theorem cases_ec0c86a69adf_13 : Cases norm_ec0c86a69adf_13 .opposed .aligned := prohibition _ _

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
-/
/- 原文节选　第七条　市人民政府应当编制社会保障性住房发展规划、年度计划，纳入国民经济和社会发展规划、年度计划，并向社会公布。 -/
def norm_8714938a5e45_7 : Norm := ⟨"市人民政府", "编制社会保障性住房发展规划、年度计划，纳入国民经济和社会发展规划、年度计划，并向社会公布", .require⟩
theorem cases_8714938a5e45_7 : Cases norm_8714938a5e45_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市住房保障行政管理部门应当加强对社会保障性住房使用情况的监督管理。 -/
def norm_8714938a5e45_32 : Norm := ⟨"市住房保障行政管理部门", "加强对社会保障性住房使用情况的监督管理", .require⟩
theorem cases_8714938a5e45_32 : Cases norm_8714938a5e45_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市住房保障行政管理部门应当建立社会保障性住房申请家庭信用档案，并将有关标准和程序向社会公开。 -/
def norm_8714938a5e45_37 : Norm := ⟨"市住房保障行政管理部门", "建立社会保障性住房申请家庭信用档案，并将有关标准和程序向社会公开", .require⟩
theorem cases_8714938a5e45_37 : Cases norm_8714938a5e45_37 .aligned .opposed := obligation _ _

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
-/
/- 原文节选　第七条　各级人民政府及有关部门应当加强节能宣传和教育工作，普及节能科学知识，增强全民的节能意识，提倡节约型的消费方式。 -/
def norm_ea9fad361c4a_7 : Norm := ⟨"各级人民政府及有关部门", "加强节能宣传和教育工作，普及节能科学知识，增强全民的节能意识，提倡节约型的消费方式", .require⟩
theorem cases_ea9fad361c4a_7 : Cases norm_ea9fad361c4a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　重点用能单位应当在每年第一季度向市节能行政主管部门报送上年度的能源利用状况报告。 -/
def norm_ea9fad361c4a_17 : Norm := ⟨"重点用能单位", "在每年第一季度向市节能行政主管部门报送上年度的能源利用状况报告", .require⟩
theorem cases_ea9fad361c4a_17 : Cases norm_ea9fad361c4a_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市节能行政主管部门应当对重点用能单位报送的能源利用状况报告进行审查。 -/
def norm_ea9fad361c4a_18 : Norm := ⟨"市节能行政主管部门", "对重点用能单位报送的能源利用状况报告进行审查", .require⟩
theorem cases_ea9fad361c4a_18 : Cases norm_ea9fad361c4a_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　重点用能单位应当设立能源管理岗位，聘任能源管理负责人，并向市节能行政主管部门备案。 -/
def norm_ea9fad361c4a_19 : Norm := ⟨"重点用能单位", "设立能源管理岗位，聘任能源管理负责人，并向市节能行政主管部门备案", .require⟩
theorem cases_ea9fad361c4a_19 : Cases norm_ea9fad361c4a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　公共机构应当实行节能目标责任制，制定节电、节油、节气等年度节能目标和实施方案，加强能源消费计量和监测管理，向市管理机关事务工作的部门报送上年度的能源消费状况报告。 -/
def norm_ea9fad361c4a_23 : Norm := ⟨"公共机构", "实行节能目标责任制，制定节电、节油、节气等年度节能目标和实施方案，加强能源消费计量和监测管理，向市管理机关事务工作的部门报送上年度的能源消费状况报告", .require⟩
theorem cases_ea9fad361c4a_23 : Cases norm_ea9fad361c4a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　建筑项目设计单位应当依据建筑节能标准和建筑节能专项规划确定的要求进行设计。 -/
def norm_ea9fad361c4a_27 : Norm := ⟨"建筑项目设计单位", "依据建筑节能标准和建筑节能专项规划确定的要求进行设计", .require⟩
theorem cases_ea9fad361c4a_27 : Cases norm_ea9fad361c4a_27 .aligned .opposed := obligation _ _

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
-/
/- 原文节选　第十条　市商务主管部门应当在本市主要媒体公示拟认定的厦门老字号名单，公示期不少于三十日。 -/
def norm_43d34c56fa59_10 : Norm := ⟨"市商务主管部门", "在本市主要媒体公示拟认定的厦门老字号名单，公示期不少于三十日", .require⟩
theorem cases_43d34c56fa59_10 : Cases norm_43d34c56fa59_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市质量技术监督部门应当指导厦门老字号开展标准化活动，支持厦门老字号参与地方标准、行业标准、国家标准制定。 -/
def norm_43d34c56fa59_19 : Norm := ⟨"市质量技术监督部门", "指导厦门老字号开展标准化活动，支持厦门老字号参与地方标准、行业标准、国家标准制定", .require⟩
theorem cases_43d34c56fa59_19 : Cases norm_43d34c56fa59_19 .aligned .opposed := obligation _ _

end LocalLaw.Duty
