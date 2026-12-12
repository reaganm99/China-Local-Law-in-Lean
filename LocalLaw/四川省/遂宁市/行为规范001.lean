import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
-/
/- 原文节选　第六条　养老机构应当依法办理设立、变更、注销手续，按照养老机构相关规范和标准，开展管理、服务、运营等活动。 -/
def norm_5c7da169b3a0_6 : Norm := ⟨"养老机构", "依法办理设立、变更、注销手续，按照养老机构相关规范和标准，开展管理、服务、运营等活动", .require⟩
theorem cases_5c7da169b3a0_6 : Cases norm_5c7da169b3a0_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　养老机构应当对入住老年人身心状况进行评估。 -/
def norm_5c7da169b3a0_7 : Norm := ⟨"养老机构", "对入住老年人身心状况进行评估", .require⟩
theorem cases_5c7da169b3a0_7 : Cases norm_5c7da169b3a0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　养老机构应当根据服务类型、运营规模和老年人能力等级，配备必要的管理、专业技术、工勤技能等工作人员。 -/
def norm_5c7da169b3a0_13 : Norm := ⟨"养老机构", "根据服务类型、运营规模和老年人能力等级，配备必要的管理、专业技术、工勤技能等工作人员", .require⟩
theorem cases_5c7da169b3a0_13 : Cases norm_5c7da169b3a0_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　养老机构应当依法履行食品安全主体责任，建立健全食品安全管理制度，定期开展自查，及时消除安全隐患。 -/
def norm_5c7da169b3a0_14 : Norm := ⟨"养老机构", "依法履行食品安全主体责任，建立健全食品安全管理制度，定期开展自查，及时消除安全隐患", .require⟩
theorem cases_5c7da169b3a0_14 : Cases norm_5c7da169b3a0_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　养老机构应当依法履行消防安全主体责任，建立健全消防安全管理制度，开展防火巡查、检查，定期维护消防设施，组织消防安全教育培训，加强对入住老年人的消防安全引导。 -/
def norm_5c7da169b3a0_15 : Norm := ⟨"养老机构", "依法履行消防安全主体责任，建立健全消防安全管理制度，开展防火巡查、检查，定期维护消防设施，组织消防安全教育培训，加强对入住老年人的消防安全引导", .require⟩
theorem cases_5c7da169b3a0_15 : Cases norm_5c7da169b3a0_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　养老机构应当依法履行安全生产主体责任，建立健全突发事件应急管理制度，制定综合性应急预案，开展风险预判、安全预警、事故预防、应急预备、实战预练等相关工作。 -/
def norm_5c7da169b3a0_16 : Norm := ⟨"养老机构", "依法履行安全生产主体责任，建立健全突发事件应急管理制度，制定综合性应急预案，开展风险预判、安全预警、事故预防、应急预备、实战预练等相关工作", .require⟩
theorem cases_5c7da169b3a0_16 : Cases norm_5c7da169b3a0_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　养老机构应当依法规范用工，保障从业人员合法权益，建立与职业技能等级相适应的薪酬增长机制。 -/
def norm_5c7da169b3a0_20 : Norm := ⟨"养老机构", "依法规范用工，保障从业人员合法权益，建立与职业技能等级相适应的薪酬增长机制", .require⟩
theorem cases_5c7da169b3a0_20 : Cases norm_5c7da169b3a0_20 .aligned .opposed := obligation _ _

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
-/
/- 原文节选　第八条　商务部门应当会同有关部门，按照合理布局、方便群众、利于交易的原则编制农贸市场专项规划，报本级人民政府批准后实施。 -/
def norm_e89975e9bbcb_8 : Norm := ⟨"商务部门", "会同有关部门，按照合理布局、方便群众、利于交易的原则编制农贸市场专项规划，报本级人民政府批准后实施", .require⟩
theorem cases_e89975e9bbcb_8 : Cases norm_e89975e9bbcb_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市商务部门应当会同有关部门制定农贸市场建设规范，报市人民政府批准后实施。 -/
def norm_e89975e9bbcb_9 : Norm := ⟨"市商务部门", "会同有关部门制定农贸市场建设规范，报市人民政府批准后实施", .require⟩
theorem cases_e89975e9bbcb_9 : Cases norm_e89975e9bbcb_9 .aligned .opposed := obligation _ _

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
-/
/- 原文节选　第七条　住房和城乡建设部门应当会同自然资源和规划、公安机关交通管理、城管执法等部门组织编制停车设施专项规划，并根据停车设施专项规划，制定建设计划，经同级人民政府批准后实施。 -/
def norm_fe72df39421f_7 : Norm := ⟨"住房和城乡建设部门", "会同自然资源和规划、公安机关交通管理、城管执法等部门组织编制停车设施专项规划，并根据停车设施专项规划，制定建设计划，经同级人民政府批准后实施", .require⟩
theorem cases_fe72df39421f_7 : Cases norm_fe72df39421f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　政务服务和数据部门应当会同住房和城乡建设、公安机关交通管理、城管执法等部门建设智慧化城市停车信息综合管理服务平台，收集并向社会公布停车场分布位置、使用状况、收费标准、车位数量和余量等信息，实时更新数据，提供智能化、便捷化停车信息服务。 -/
def norm_fe72df39421f_13 : Norm := ⟨"政务服务和数据部门", "会同住房和城乡建设、公安机关交通管理、城管执法等部门建设智慧化城市停车信息综合管理服务平台，收集并向社会公布停车场分布位置、使用状况、收费标准、车位数量和余量等信息，实时更新数据，提供智能化、便捷化停车信息服务", .require⟩
theorem cases_fe72df39421f_13 : Cases norm_fe72df39421f_13 .aligned .opposed := obligation _ _

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
-/
/- 原文节选　第九条　主管部门应当会同有关部门，编制生活垃圾治理规划，报同级人民政府批准后实施。 -/
def norm_b6a3b6533ec8_9 : Norm := ⟨"主管部门", "会同有关部门，编制生活垃圾治理规划，报同级人民政府批准后实施", .require⟩
theorem cases_b6a3b6533ec8_9 : Cases norm_b6a3b6533ec8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　商务部门应当会同有关部门，合理规划可回收物回收网点。 -/
def norm_b6a3b6533ec8_14 : Norm := ⟨"商务部门", "会同有关部门，合理规划可回收物回收网点", .require⟩
theorem cases_b6a3b6533ec8_14 : Cases norm_b6a3b6533ec8_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　主管部门应当制定生活垃圾分类投放指南和收集容器规范，公布废弃家具、电器电子产品等生活垃圾的收集运输单位名单和联系方式，为生活垃圾分类管理提供便捷查询服务。 -/
def norm_b6a3b6533ec8_16 : Norm := ⟨"主管部门", "制定生活垃圾分类投放指南和收集容器规范，公布废弃家具、电器电子产品等生活垃圾的收集运输单位名单和联系方式，为生活垃圾分类管理提供便捷查询服务", .require⟩
theorem cases_b6a3b6533ec8_16 : Cases norm_b6a3b6533ec8_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　商务部门应当将可回收物的回收利用纳入再生资源回收利用体系，发布可回收物目录，制定低价值可回收物回收扶持政策。 -/
def norm_b6a3b6533ec8_25 : Norm := ⟨"商务部门", "将可回收物的回收利用纳入再生资源回收利用体系，发布可回收物目录，制定低价值可回收物回收扶持政策", .require⟩
theorem cases_b6a3b6533ec8_25 : Cases norm_b6a3b6533ec8_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　主管部门应当会同有关部门，建立生活垃圾分类投放的激励机制。 -/
def norm_b6a3b6533ec8_30 : Norm := ⟨"主管部门", "会同有关部门，建立生活垃圾分类投放的激励机制", .require⟩
theorem cases_b6a3b6533ec8_30 : Cases norm_b6a3b6533ec8_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　主管部门应当编制生活垃圾分类管理应急预案，建立生活垃圾应急处理机制，确保紧急或者特殊情况下生活垃圾分类投放、收集、运输、处理正常进行。 -/
def norm_b6a3b6533ec8_33 : Norm := ⟨"主管部门", "编制生活垃圾分类管理应急预案，建立生活垃圾应急处理机制，确保紧急或者特殊情况下生活垃圾分类投放、收集、运输、处理正常进行", .require⟩
theorem cases_b6a3b6533ec8_33 : Cases norm_b6a3b6533ec8_33 .aligned .opposed := obligation _ _

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
-/
/- 原文节选　第七条　村（居）民委员会应当通过制定和实施村（居）民公约等方式，增强在城市管理中的自治功能，组织、动员辖区内机关、企事业单位和村（居）民参与城市管理活动。 -/
def norm_7a4e2b8569ae_7 : Norm := ⟨"村（居）民委员会", "通过制定和实施村（居）民公约等方式，增强在城市管理中的自治功能，组织、动员辖区内机关、企事业单位和村（居）民参与城市管理活动", .require⟩
theorem cases_7a4e2b8569ae_7 : Cases norm_7a4e2b8569ae_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得擅自占用或者挖掘城市道路、桥涵、隧道、广场、公园、公共绿地等市政公用设施。 -/
def norm_7a4e2b8569ae_14 : Norm := ⟨"任何单位和个人", "擅自占用或者挖掘城市道路、桥涵、隧道、广场、公园、公共绿地等市政公用设施", .forbid⟩
theorem cases_7a4e2b8569ae_14 : Cases norm_7a4e2b8569ae_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　县（区）人民政府和市人民政府派出机构应当合理布局垃圾中转站等环卫设施，负责本区域内环卫作业，组织统一清扫、收集、运输和处置垃圾。 -/
def norm_7a4e2b8569ae_17 : Norm := ⟨"县（区）人民政府和市人民政府派出机构", "合理布局垃圾中转站等环卫设施，负责本区域内环卫作业，组织统一清扫、收集、运输和处置垃圾", .require⟩
theorem cases_7a4e2b8569ae_17 : Cases norm_7a4e2b8569ae_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市管理综合行政执法部门应当根据需要设置张贴栏，满足公众发布信息需要，并负责日常管理。 -/
def norm_7a4e2b8569ae_27 : Norm := ⟨"城市管理综合行政执法部门", "根据需要设置张贴栏，满足公众发布信息需要，并负责日常管理", .require⟩
theorem cases_7a4e2b8569ae_27 : Cases norm_7a4e2b8569ae_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　住房和城乡建设主管部门应当采取措施，确保已建成的城市污水处理厂正常运转。 -/
def norm_7a4e2b8569ae_38 : Norm := ⟨"住房和城乡建设主管部门", "采取措施，确保已建成的城市污水处理厂正常运转", .require⟩
theorem cases_7a4e2b8569ae_38 : Cases norm_7a4e2b8569ae_38 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　城市管理综合行政执法部门应当合理配置执法人员，提高一线执法人员比例。 -/
def norm_7a4e2b8569ae_64 : Norm := ⟨"城市管理综合行政执法部门", "合理配置执法人员，提高一线执法人员比例", .require⟩
theorem cases_7a4e2b8569ae_64 : Cases norm_7a4e2b8569ae_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　城市管理综合行政执法人员应当严格履行执法程序，执法时主动出示行政执法证件，着装整齐、用语规范、举止文明，自觉接受社会监督。 -/
def norm_7a4e2b8569ae_65 : Norm := ⟨"城市管理综合行政执法人员", "严格履行执法程序，执法时主动出示行政执法证件，着装整齐、用语规范、举止文明，自觉接受社会监督", .require⟩
theorem cases_7a4e2b8569ae_65 : Cases norm_7a4e2b8569ae_65 .aligned .opposed := obligation _ _

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
-/
/- 原文节选　第二十五条　教育行政部门和学校应当组织开展文明行为教育和实践活动，提升学生文明素养。 -/
def norm_5414b83900be_25 : Norm := ⟨"教育行政部门和学校", "组织开展文明行为教育和实践活动，提升学生文明素养", .require⟩
theorem cases_5414b83900be_25 : Cases norm_5414b83900be_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　行政执法部门应当坚持教育与处罚相结合，依法制止、查处不文明行为，教育引导公民、法人或者其他组织正确行使权利，自觉遵纪守法。 -/
def norm_5414b83900be_30 : Norm := ⟨"行政执法部门", "坚持教育与处罚相结合，依法制止、查处不文明行为，教育引导公民、法人或者其他组织正确行使权利，自觉遵纪守法", .require⟩
theorem cases_5414b83900be_30 : Cases norm_5414b83900be_30 .aligned .opposed := obligation _ _

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
-/
/- 原文节选　第十一条　施工图审查机构应当对施工图设计的海绵城市专篇进行审查。 -/
def norm_e854c666f069_11 : Norm := ⟨"施工图审查机构", "对施工图设计的海绵城市专篇进行审查", .require⟩
theorem cases_e854c666f069_11 : Cases norm_e854c666f069_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　运营维护单位应当对海绵城市设施进行登记，对隐蔽建设和存在安全风险的海绵城市设施进行标识，并开展定期巡查、养护和维修，制定应急处理预案，保障海绵城市设施正常运行。 -/
def norm_e854c666f069_23 : Norm := ⟨"运营维护单位", "对海绵城市设施进行登记，对隐蔽建设和存在安全风险的海绵城市设施进行标识，并开展定期巡查、养护和维修，制定应急处理预案，保障海绵城市设施正常运行", .require⟩
theorem cases_e854c666f069_23 : Cases norm_e854c666f069_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　住房城乡建设部门应当建立海绵城市设施运营维护的检查和考核制度，监督运营维护单位对海绵城市设施进行日常维护。 -/
def norm_e854c666f069_24 : Norm := ⟨"住房城乡建设部门", "建立海绵城市设施运营维护的检查和考核制度，监督运营维护单位对海绵城市设施进行日常维护", .require⟩
theorem cases_e854c666f069_24 : Cases norm_e854c666f069_24 .aligned .opposed := obligation _ _

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
-/
/- 原文节选　第八条　物业服务行业组织应当在住房城乡建设主管部门的指导和监督下，加强行业自律，促进行业规范发展。 -/
def norm_8fcc0df56b5b_8 : Norm := ⟨"物业服务行业组织", "在住房城乡建设主管部门的指导和监督下，加强行业自律，促进行业规范发展", .require⟩
theorem cases_8fcc0df56b5b_8 : Cases norm_8fcc0df56b5b_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　业主应当按照约定向物业服务人支付物业费。 -/
def norm_8fcc0df56b5b_31 : Norm := ⟨"业主", "按照约定向物业服务人支付物业费", .require⟩
theorem cases_8fcc0df56b5b_31 : Cases norm_8fcc0df56b5b_31 .aligned .opposed := obligation _ _

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
-/
/- 原文节选　第五条　市人民政府应当加强对观音湖规划、建设、保护和管理的领导，市城市管理行政执法局负责观音湖保护的统一监督和综合协调。 -/
def norm_9e0923b58264_5 : Norm := ⟨"市人民政府", "加强对观音湖规划、建设、保护和管理的领导，市城市管理行政执法局负责观音湖保护的统一监督和综合协调", .require⟩
theorem cases_9e0923b58264_5 : Cases norm_9e0923b58264_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当组织市级有关部门、船山区人民政府和三园区管委会编制观音湖保护规划，并依法公布实施。 -/
def norm_9e0923b58264_9 : Norm := ⟨"市人民政府", "组织市级有关部门、船山区人民政府和三园区管委会编制观音湖保护规划，并依法公布实施", .require⟩
theorem cases_9e0923b58264_9 : Cases norm_9e0923b58264_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当适时组织实施观音湖疏浚、清障工作，保障河道、航道畅通。 -/
def norm_9e0923b58264_19 : Norm := ⟨"市人民政府", "适时组织实施观音湖疏浚、清障工作，保障河道、航道畅通", .require⟩
theorem cases_9e0923b58264_19 : Cases norm_9e0923b58264_19 .aligned .opposed := obligation _ _

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
-/
/- 原文节选　第六条　村（居）民委员会应当协助乡（镇）人民政府、街道办事处做好集中式饮用水水源保护工作，将集中式饮用水水源保护依法纳入村规民约和居民公约，开展宣传教育，增强保护意识。 -/
def norm_8b097fe53623_6 : Norm := ⟨"村（居）民委员会", "协助乡（镇）人民政府、街道办事处做好集中式饮用水水源保护工作，将集中式饮用水水源保护依法纳入村规民约和居民公约，开展宣传教育，增强保护意识", .require⟩
theorem cases_8b097fe53623_6 : Cases norm_8b097fe53623_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　单一水源供水城市的人民政府应当建设集中式饮用水备用水源或者应急水源。 -/
def norm_8b097fe53623_15 : Norm := ⟨"单一水源供水城市的人民政府", "建设集中式饮用水备用水源或者应急水源", .require⟩
theorem cases_8b097fe53623_15 : Cases norm_8b097fe53623_15 .aligned .opposed := obligation _ _

end LocalLaw.Duty
