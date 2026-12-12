import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
-/
/- 原文节选　第二十条　市住房和城乡建设主管部门应当会同城乡规划、文化（文物）旅游等主管部门，组织编制传统村落保护利用技术导则，引导传统建筑、道路街巷肌理和历史环境要素修复。 -/
def norm_7902e4e621f0_20 : Norm := ⟨"市住房和城乡建设主管部门", "会同城乡规划、文化（文物）旅游等主管部门，组织编制传统村落保护利用技术导则，引导传统建筑、道路街巷肌理和历史环境要素修复", .require⟩
theorem cases_7902e4e621f0_20 : Cases norm_7902e4e621f0_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市住房和城乡建设主管部门应当会同市人力资源和社会保障等部门建立传统建筑工匠人才评价体系。 -/
def norm_7902e4e621f0_25 : Norm := ⟨"市住房和城乡建设主管部门", "会同市人力资源和社会保障等部门建立传统建筑工匠人才评价体系", .require⟩
theorem cases_7902e4e621f0_25 : Cases norm_7902e4e621f0_25 .aligned .opposed := obligation _ _

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
-/
/- 原文节选　第九条　科技主管部门应当围绕重点产业，经征求企业、高等学校、科学技术研究开发机构（以下简称科研机构）等主体意见，制定科技支撑需求清单并定期发布，引导相关主体有针对性地开展研发活动。 -/
def norm_c473d4a755b9_9 : Norm := ⟨"科技主管部门", "围绕重点产业，经征求企业、高等学校、科学技术研究开发机构（以下简称科研机构）等主体意见，制定科技支撑需求清单并定期发布，引导相关主体有针对性地开展研发活动", .require⟩
theorem cases_c473d4a755b9_9 : Cases norm_c473d4a755b9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当统筹本行政区域人才科创平台建设，科学布局浙西南科创中心，推动各区域平台开放共享、联动发展，整体提升区域人才资源和科技创新要素集聚能力。 -/
def norm_c473d4a755b9_12 : Norm := ⟨"市人民政府", "统筹本行政区域人才科创平台建设，科学布局浙西南科创中心，推动各区域平台开放共享、联动发展，整体提升区域人才资源和科技创新要素集聚能力", .require⟩
theorem cases_c473d4a755b9_12 : Cases norm_c473d4a755b9_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　人力资源和社会保障主管部门应当制定政策，发挥丽水生态康养等优势，招引市内外退休高层次人才，并发挥其在决策咨询、科技创新、科学普及等方面作用，服务本市经济社会发展。 -/
def norm_c473d4a755b9_22 : Norm := ⟨"人力资源和社会保障主管部门", "制定政策，发挥丽水生态康养等优势，招引市内外退休高层次人才，并发挥其在决策咨询、科技创新、科学普及等方面作用，服务本市经济社会发展", .require⟩
theorem cases_c473d4a755b9_22 : Cases norm_c473d4a755b9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　科技主管部门应当完善多元化科技成果转化机制，鼓励高等学校、企业、投融资机构、社会组织和科研人员通过概念验证中心、科技成果转化中试平台、科技市场等渠道，实现科技成果转化。 -/
def norm_c473d4a755b9_26 : Norm := ⟨"科技主管部门", "完善多元化科技成果转化机制，鼓励高等学校、企业、投融资机构、社会组织和科研人员通过概念验证中心、科技成果转化中试平台、科技市场等渠道，实现科技成果转化", .require⟩
theorem cases_c473d4a755b9_26 : Cases norm_c473d4a755b9_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市科技主管部门应当会同相关部门整合各类科技资源，推进重大科技基础设施、大型科学仪器设备以及科技信息等开放共享。 -/
def norm_c473d4a755b9_29 : Norm := ⟨"市科技主管部门", "会同相关部门整合各类科技资源，推进重大科技基础设施、大型科学仪器设备以及科技信息等开放共享", .require⟩
theorem cases_c473d4a755b9_29 : Cases norm_c473d4a755b9_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人才科技融合工作机构应当会同相关主管部门统筹运用有关人才科技数字平台，实现数据共享、信息互通和业务协同，为人才、企业、高等学校、科研机构等提供高效、优质、便捷的公共服务。 -/
def norm_c473d4a755b9_30 : Norm := ⟨"市人才科技融合工作机构", "会同相关主管部门统筹运用有关人才科技数字平台，实现数据共享、信息互通和业务协同，为人才、企业、高等学校、科研机构等提供高效、优质、便捷的公共服务", .require⟩
theorem cases_c473d4a755b9_30 : Cases norm_c473d4a755b9_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　机构编制管理部门应当创新人才编制管理方式，发挥编制周转等统筹使用机制作用，保障重点产业紧缺急需人才的引进。 -/
def norm_c473d4a755b9_31 : Norm := ⟨"机构编制管理部门", "创新人才编制管理方式，发挥编制周转等统筹使用机制作用，保障重点产业紧缺急需人才的引进", .require⟩
theorem cases_c473d4a755b9_31 : Cases norm_c473d4a755b9_31 .aligned .opposed := obligation _ _

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用。 -/
def norm_e412f7978218_5 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_e412f7978218_5 : Cases norm_e412f7978218_5 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　市人民代表大会常务委员会应当根据需要及时组织开展地方性法规清理工作。 -/
def norm_e412f7978218_57 : Norm := ⟨"市人民代表大会常务委员会", "根据需要及时组织开展地方性法规清理工作", .require⟩
theorem cases_e412f7978218_57 : Cases norm_e412f7978218_57 .aligned .opposed := obligation _ _

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
-/
/- 原文节选　第四条　市人民政府应当建立南明湖综合管理协调机制，综合协调南明湖规划、建设、保护、管理和利用中的重大事项。 -/
def norm_2e6147f04e90_4 : Norm := ⟨"市人民政府", "建立南明湖综合管理协调机制，综合协调南明湖规划、建设、保护、管理和利用中的重大事项", .require⟩
theorem cases_2e6147f04e90_4 : Cases norm_2e6147f04e90_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　南明湖保护管理部门应当组织制定南明湖突发生态环境事件应急预案。 -/
def norm_2e6147f04e90_13 : Norm := ⟨"南明湖保护管理部门", "组织制定南明湖突发生态环境事件应急预案", .require⟩
theorem cases_2e6147f04e90_13 : Cases norm_2e6147f04e90_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　南明湖保护管理部门应当对南明湖范围内的排污（水）口进行调查登记，实行目录化管理。 -/
def norm_2e6147f04e90_14 : Norm := ⟨"南明湖保护管理部门", "对南明湖范围内的排污（水）口进行调查登记，实行目录化管理", .require⟩
theorem cases_2e6147f04e90_14 : Cases norm_2e6147f04e90_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　交通运输主管部门应当根据南明湖保护规划，对南明湖船舶、浮动设施的总量进行控制，并通过依法划定或者调整禁航区、交通管制区、停泊区和安全作业区等措施，加强南明湖水上交通安全管理。 -/
def norm_2e6147f04e90_16 : Norm := ⟨"交通运输主管部门", "根据南明湖保护规划，对南明湖船舶、浮动设施的总量进行控制，并通过依法划定或者调整禁航区、交通管制区、停泊区和安全作业区等措施，加强南明湖水上交通安全管理", .require⟩
theorem cases_2e6147f04e90_16 : Cases norm_2e6147f04e90_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　渔业渔政主管部门应当科学开展水生生物的增殖放流工作，保障渔业资源的可持续利用和水生态环境质量。 -/
def norm_2e6147f04e90_18 : Norm := ⟨"渔业渔政主管部门", "科学开展水生生物的增殖放流工作，保障渔业资源的可持续利用和水生态环境质量", .require⟩
theorem cases_2e6147f04e90_18 : Cases norm_2e6147f04e90_18 .aligned .opposed := obligation _ _

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
-/
/- 原文节选　第九条　街道办事处和乡（镇）人民政府应当配合有关部门做好养犬管理工作。 -/
def norm_839a5fcdf7d8_9 : Norm := ⟨"街道办事处和乡（镇）人民政府", "配合有关部门做好养犬管理工作", .require⟩
theorem cases_839a5fcdf7d8_9 : Cases norm_839a5fcdf7d8_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　综合行政执法部门应当建立养犬管理信息系统，并与公安、农业农村、市场监督管理、卫生健康等部门实现信息共享。 -/
def norm_839a5fcdf7d8_20 : Norm := ⟨"综合行政执法部门", "建立养犬管理信息系统，并与公安、农业农村、市场监督管理、卫生健康等部门实现信息共享", .require⟩
theorem cases_839a5fcdf7d8_20 : Cases norm_839a5fcdf7d8_20 .aligned .opposed := obligation _ _

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
-/
/- 原文节选　第五条　市人民政府应当加强对大窑龙泉窑遗址保护管理工作的统一领导，建立大窑龙泉窑遗址保护管理协调机制，研究解决大窑龙泉窑遗址保护管理工作的重大问题。 -/
def norm_81adc6cd3826_5 : Norm := ⟨"市人民政府", "加强对大窑龙泉窑遗址保护管理工作的统一领导，建立大窑龙泉窑遗址保护管理协调机制，研究解决大窑龙泉窑遗址保护管理工作的重大问题", .require⟩
theorem cases_81adc6cd3826_5 : Cases norm_81adc6cd3826_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县（市）人民政府应当将大窑龙泉窑遗址保护管理经费纳入年度财政预算，市人民政府予以适当补助。 -/
def norm_81adc6cd3826_7 : Norm := ⟨"县（市）人民政府", "将大窑龙泉窑遗址保护管理经费纳入年度财政预算，市人民政府予以适当补助", .require⟩
theorem cases_81adc6cd3826_7 : Cases norm_81adc6cd3826_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县（市）人民政府应当逐步建立遗址保护补偿机制（包括但不限于林地保护补偿机制），对遗址保护范围和建设控制地带内因文物保护造成的单位和个人的合法权益损失给予补偿。 -/
def norm_81adc6cd3826_17 : Norm := ⟨"县（市）人民政府", "逐步建立遗址保护补偿机制（包括但不限于林地保护补偿机制），对遗址保护范围和建设控制地带内因文物保护造成的单位和个人的合法权益损失给予补偿", .require⟩
theorem cases_81adc6cd3826_17 : Cases norm_81adc6cd3826_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　遗址所在地乡镇人民政府应当将建房申请的条件和流程、遗址保护规划对村镇建设活动的相应要求等予以公布，并在当地文物行政主管部门的指导下，就建设控制地带的具体管理规定和要求、工程设计方案等对申请人给予指导。 -/
def norm_81adc6cd3826_18 : Norm := ⟨"遗址所在地乡镇人民政府", "将建房申请的条件和流程、遗址保护规划对村镇建设活动的相应要求等予以公布，并在当地文物行政主管部门的指导下，就建设控制地带的具体管理规定和要求、工程设计方案等对申请人给予指导", .require⟩
theorem cases_81adc6cd3826_18 : Cases norm_81adc6cd3826_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　大窑龙泉窑遗址保护机构应当建立健全日常检查巡查制度和安全技术防范体系，按照国家规定和遗址保护规划，配备防火、防盗、防自然损坏的设备设施，加强安全防范。 -/
def norm_81adc6cd3826_21 : Norm := ⟨"大窑龙泉窑遗址保护机构", "建立健全日常检查巡查制度和安全技术防范体系，按照国家规定和遗址保护规划，配备防火、防盗、防自然损坏的设备设施，加强安全防范", .require⟩
theorem cases_81adc6cd3826_21 : Cases norm_81adc6cd3826_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县（市）文物行政主管部门应当组织制定应急预案，健全应急体系。 -/
def norm_81adc6cd3826_22 : Norm := ⟨"县（市）文物行政主管部门", "组织制定应急预案，健全应急体系", .require⟩
theorem cases_81adc6cd3826_22 : Cases norm_81adc6cd3826_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县（市）人民政府应当按照相关规划，加强遗址基础设施、保护利用设施、公共服务设施建设，组织实施国家考古遗址公园建设和管理，促进考古遗址的保护和利用。 -/
def norm_81adc6cd3826_26 : Norm := ⟨"县（市）人民政府", "按照相关规划，加强遗址基础设施、保护利用设施、公共服务设施建设，组织实施国家考古遗址公园建设和管理，促进考古遗址的保护和利用", .require⟩
theorem cases_81adc6cd3826_26 : Cases norm_81adc6cd3826_26 .aligned .opposed := obligation _ _

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
-/
/- 原文节选　第十四条　建设单位应当自竣工验收合格之日起三个月内，按照土地使用权出让合同等约定协助办理不动产登记，并将居家养老服务用房以及有关建设资料无偿移交所在地乡（镇）人民政府、街道办事处。 -/
def norm_30d928cca349_14 : Norm := ⟨"建设单位", "自竣工验收合格之日起三个月内，按照土地使用权出让合同等约定协助办理不动产登记，并将居家养老服务用房以及有关建设资料无偿移交所在地乡（镇）人民政府、街道办事处", .require⟩
theorem cases_30d928cca349_14 : Cases norm_30d928cca349_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　卫生健康部门应当会同民政、医疗保障等部门建立医养结合机制，协调有关部门为开展居家医疗服务创造有利条件。 -/
def norm_30d928cca349_24 : Norm := ⟨"卫生健康部门", "会同民政、医疗保障等部门建立医养结合机制，协调有关部门为开展居家医疗服务创造有利条件", .require⟩
theorem cases_30d928cca349_24 : Cases norm_30d928cca349_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　卫生健康和医疗保障部门应当完善社区用药、医保报销政策，保障基层医疗卫生服务机构药物供应，为老年人在社区治疗常见病、慢性病用药、家庭病床配药、居家结算医疗费用提供便利服务。 -/
def norm_30d928cca349_26 : Norm := ⟨"卫生健康和医疗保障部门", "完善社区用药、医保报销政策，保障基层医疗卫生服务机构药物供应，为老年人在社区治疗常见病、慢性病用药、家庭病床配药、居家结算医疗费用提供便利服务", .require⟩
theorem cases_30d928cca349_26 : Cases norm_30d928cca349_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市民政部门应当会同市市场监督管理等部门完善居家养老服务质量规范。 -/
def norm_30d928cca349_35 : Norm := ⟨"市民政部门", "会同市市场监督管理等部门完善居家养老服务质量规范", .require⟩
theorem cases_30d928cca349_35 : Cases norm_30d928cca349_35 .aligned .opposed := obligation _ _

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
-/
/- 原文节选　第六条　负有扬尘污染防治监督管理职责的部门应当建立日常巡查制度，加强对扬尘污染防治的日常监督和现场检查。 -/
def norm_dcc52cd1a220_6 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "建立日常巡查制度，加强对扬尘污染防治的日常监督和现场检查", .require⟩
theorem cases_dcc52cd1a220_6 : Cases norm_dcc52cd1a220_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　建设单位应当将扬尘污染防治、监测等费用列入工程造价，在施工承包合同中明确施工单位的扬尘污染防治责任，并督促施工单位履行扬尘污染防治责任。 -/
def norm_dcc52cd1a220_7 : Norm := ⟨"建设单位", "将扬尘污染防治、监测等费用列入工程造价，在施工承包合同中明确施工单位的扬尘污染防治责任，并督促施工单位履行扬尘污染防治责任", .require⟩
theorem cases_dcc52cd1a220_7 : Cases norm_dcc52cd1a220_7 .aligned .opposed := obligation _ _

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
-/
/- 原文节选　第十六条　互联网租赁车辆经营管理单位应当科学有序投放车辆，规范停放秩序，加强车辆的停放管理，及时清理随意停放影响通行或者市容市貌的车辆，及时维修故障车辆。 -/
def norm_7526da03158f_16 : Norm := ⟨"互联网租赁车辆经营管理单位", "科学有序投放车辆，规范停放秩序，加强车辆的停放管理，及时清理随意停放影响通行或者市容市貌的车辆，及时维修故障车辆", .require⟩
theorem cases_7526da03158f_16 : Cases norm_7526da03158f_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　精神文明建设指导机构应当建立文明行为评价制度，定期开展测评工作，公布评价结果。 -/
def norm_7526da03158f_24 : Norm := ⟨"精神文明建设指导机构", "建立文明行为评价制度，定期开展测评工作，公布评价结果", .require⟩
theorem cases_7526da03158f_24 : Cases norm_7526da03158f_24 .aligned .opposed := obligation _ _

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
-/
/- 原文节选　第六条　物业管理行业协会应当加强行业自律管理，建立和完善自律惩戒、行业调解等制度，推进物业服务标准化建设，组织开展业务培训，促进物业服务人依法诚信经营和行业健康有序发展。 -/
def norm_515ba591fc22_6 : Norm := ⟨"物业管理行业协会", "加强行业自律管理，建立和完善自律惩戒、行业调解等制度，推进物业服务标准化建设，组织开展业务培训，促进物业服务人依法诚信经营和行业健康有序发展", .require⟩
theorem cases_515ba591fc22_6 : Cases norm_515ba591fc22_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　业主委员会应当在任期届满二个月前，向所在地的街道办事处、乡（镇）人民政府书面报告届满日期等情况，并按照议事规则组织召开业主大会会议，进行换届选举。 -/
def norm_515ba591fc22_26 : Norm := ⟨"业主委员会", "在任期届满二个月前，向所在地的街道办事处、乡（镇）人民政府书面报告届满日期等情况，并按照议事规则组织召开业主大会会议，进行换届选举", .require⟩
theorem cases_515ba591fc22_26 : Cases norm_515ba591fc22_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　业主委员会应当建立规范的财务管理制度。 -/
def norm_515ba591fc22_29 : Norm := ⟨"业主委员会", "建立规范的财务管理制度", .require⟩
theorem cases_515ba591fc22_29 : Cases norm_515ba591fc22_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　建设单位应当在取得商品房预售许可证前，依法通过公开招投标方式选聘前期物业服务人。 -/
def norm_515ba591fc22_32 : Norm := ⟨"建设单位", "在取得商品房预售许可证前，依法通过公开招投标方式选聘前期物业服务人", .require⟩
theorem cases_515ba591fc22_32 : Cases norm_515ba591fc22_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　建设单位应当与物业服务企业就前期物业服务的启动经费进行约定，用于物业服务用房装修、办公设施以及相关设备购置等。 -/
def norm_515ba591fc22_34 : Norm := ⟨"建设单位", "与物业服务企业就前期物业服务的启动经费进行约定，用于物业服务用房装修、办公设施以及相关设备购置等", .require⟩
theorem cases_515ba591fc22_34 : Cases norm_515ba591fc22_34 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　市人民政府应当根据本条例制定物业专项维修资金管理使用办法和二次供水管理办法。 -/
def norm_515ba591fc22_60 : Norm := ⟨"市人民政府", "根据本条例制定物业专项维修资金管理使用办法和二次供水管理办法", .require⟩
theorem cases_515ba591fc22_60 : Cases norm_515ba591fc22_60 .aligned .opposed := obligation _ _

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
-/
/- 原文节选　第五条　电梯行业协会应当加强行业诚信体系建设和行业自律，促进行业有序竞争和规范经营，推动电梯维护保养价格公开透明。 -/
def norm_3a127ea42977_5 : Norm := ⟨"电梯行业协会", "加强行业诚信体系建设和行业自律，促进行业有序竞争和规范经营，推动电梯维护保养价格公开透明", .require⟩
theorem cases_3a127ea42977_5 : Cases norm_3a127ea42977_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市场监督管理部门和其他有关部门应当加强电梯安全法律、法规宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识。 -/
def norm_3a127ea42977_6 : Norm := ⟨"市场监督管理部门和其他有关部门", "加强电梯安全法律、法规宣传教育，普及电梯安全知识，增强社会公众的电梯安全意识", .require⟩
theorem cases_3a127ea42977_6 : Cases norm_3a127ea42977_6 .aligned .opposed := obligation _ _

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
-/
/- 原文节选　第四条　市人民政府应当加强青田稻鱼共生系统保护利用工作的领导和统筹协调。 -/
def norm_5fe519a4b377_4 : Norm := ⟨"市人民政府", "加强青田稻鱼共生系统保护利用工作的领导和统筹协调", .require⟩
theorem cases_5fe519a4b377_4 : Cases norm_5fe519a4b377_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　遗产所在地乡镇人民政府应当建立日常巡护制度，做好青田稻鱼共生系统保护相关工作。 -/
def norm_5fe519a4b377_7 : Norm := ⟨"遗产所在地乡镇人民政府", "建立日常巡护制度，做好青田稻鱼共生系统保护相关工作", .require⟩
theorem cases_5fe519a4b377_7 : Cases norm_5fe519a4b377_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　青田县人民政府应当建立青田稻鱼共生系统专家咨询工作制度。 -/
def norm_5fe519a4b377_8 : Norm := ⟨"青田县人民政府", "建立青田稻鱼共生系统专家咨询工作制度", .require⟩
theorem cases_5fe519a4b377_8 : Cases norm_5fe519a4b377_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　青田县人民政府应当建立遗产动态监测信息系统，监测遗产所在地的农业资源、稻鱼文化、农耕知识、传统技艺、生态环境等现状及变化情况，并制作、保存档案，按规定报告遗产保护情况。 -/
def norm_5fe519a4b377_14 : Norm := ⟨"青田县人民政府", "建立遗产动态监测信息系统，监测遗产所在地的农业资源、稻鱼文化、农耕知识、传统技艺、生态环境等现状及变化情况，并制作、保存档案，按规定报告遗产保护情况", .require⟩
theorem cases_5fe519a4b377_14 : Cases norm_5fe519a4b377_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　青田县人民政府应当组织收集、挖掘、整理与稻鱼文化有关的历史材料，保护青田稻鱼共生系统有关的文物、传统建筑等物质文化遗产和“青田鱼灯舞”等非物质文化遗产。 -/
def norm_5fe519a4b377_16 : Norm := ⟨"青田县人民政府", "组织收集、挖掘、整理与稻鱼文化有关的历史材料，保护青田稻鱼共生系统有关的文物、传统建筑等物质文化遗产和“青田鱼灯舞”等非物质文化遗产", .require⟩
theorem cases_5fe519a4b377_16 : Cases norm_5fe519a4b377_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　农业农村主管部门应当结合实际，组织调查整理稻鱼共生种养技术相关的农业资源、农业文化、传统知识和技术体系并建立档案，保护传统的稻鱼共生种养技术，鼓励与现代农业技术相结合，推动技术传承与社会共享。 -/
def norm_5fe519a4b377_18 : Norm := ⟨"农业农村主管部门", "结合实际，组织调查整理稻鱼共生种养技术相关的农业资源、农业文化、传统知识和技术体系并建立档案，保护传统的稻鱼共生种养技术，鼓励与现代农业技术相结合，推动技术传承与社会共享", .require⟩
theorem cases_5fe519a4b377_18 : Cases norm_5fe519a4b377_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　农业农村主管部门应当组织行业协会、相关研究机构开展田鱼传统孵化技术研究和田鱼传统品种种质资源调查、原种保护、良种选育，引进推广适宜稻鱼种养的水稻新品种。 -/
def norm_5fe519a4b377_20 : Norm := ⟨"农业农村主管部门", "组织行业协会、相关研究机构开展田鱼传统孵化技术研究和田鱼传统品种种质资源调查、原种保护、良种选育，引进推广适宜稻鱼种养的水稻新品种", .require⟩
theorem cases_5fe519a4b377_20 : Cases norm_5fe519a4b377_20 .aligned .opposed := obligation _ _

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
-/
/- 原文节选　第十三条　市人民政府应当建立革命遗址保护名录，将批准认定的革命遗址列入保护名录，并向社会公布。 -/
def norm_73fbb7c1012e_13 : Norm := ⟨"市人民政府", "建立革命遗址保护名录，将批准认定的革命遗址列入保护名录，并向社会公布", .require⟩
theorem cases_73fbb7c1012e_13 : Cases norm_73fbb7c1012e_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　文化（文物）行政主管部门应当建立革命遗址数据库，掌握革命遗址保护状况和保护需求，实施动态管理和信息共享。 -/
def norm_73fbb7c1012e_32 : Norm := ⟨"文化（文物）行政主管部门", "建立革命遗址数据库，掌握革命遗址保护状况和保护需求，实施动态管理和信息共享", .require⟩
theorem cases_73fbb7c1012e_32 : Cases norm_73fbb7c1012e_32 .aligned .opposed := obligation _ _

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
-/
/- 原文节选　第七条　村（居）民委员会应当做好本区域内的饮用水水源保护工作，引导村（居）民参与饮用水水源保护工作，鼓励将饮用水水源保护相关要求纳入村规民约、居民公约。 -/
def norm_e73df4ca2105_7 : Norm := ⟨"村（居）民委员会", "做好本区域内的饮用水水源保护工作，引导村（居）民参与饮用水水源保护工作，鼓励将饮用水水源保护相关要求纳入村规民约、居民公约", .require⟩
theorem cases_e73df4ca2105_7 : Cases norm_e73df4ca2105_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当做好水污染防治和生态环境保护工作，确保饮用水水源的水质达到规定标准。 -/
def norm_e73df4ca2105_22 : Norm := ⟨"各级人民政府", "做好水污染防治和生态环境保护工作，确保饮用水水源的水质达到规定标准", .require⟩
theorem cases_e73df4ca2105_22 : Cases norm_e73df4ca2105_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当加强饮用水水源保护区和保护范围以及相关流域、区域的生态环境建设，加强水源涵养林、人工湿地建设和水土保持工作。 -/
def norm_e73df4ca2105_23 : Norm := ⟨"各级人民政府", "加强饮用水水源保护区和保护范围以及相关流域、区域的生态环境建设，加强水源涵养林、人工湿地建设和水土保持工作", .require⟩
theorem cases_e73df4ca2105_23 : Cases norm_e73df4ca2105_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当加强饮用水水源保护区和保护范围以及周边城乡环境综合整治，加强城乡生活垃圾处理设施和生活污水集中处理设施以及其配套管网的建设和维护，防止生活垃圾、生活污水污染饮用水水源。 -/
def norm_e73df4ca2105_24 : Norm := ⟨"各级人民政府", "加强饮用水水源保护区和保护范围以及周边城乡环境综合整治，加强城乡生活垃圾处理设施和生活污水集中处理设施以及其配套管网的建设和维护，防止生活垃圾、生活污水污染饮用水水源", .require⟩
theorem cases_e73df4ca2105_24 : Cases norm_e73df4ca2105_24 .aligned .opposed := obligation _ _

end LocalLaw.Duty
