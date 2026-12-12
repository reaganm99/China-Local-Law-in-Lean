import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
-/
/- 原文节选　第十四条　人力资源和社会保障等相关部门应当根据社会用工岗位的需求情况，有计划地组织失业妇女接受职业教育、实用技术技能和创新创业培训，提高劳动技能，增强就业能力。 -/
def norm_ccfc7a60feb6_14 : Norm := ⟨"人力资源和社会保障等相关部门", "根据社会用工岗位的需求情况，有计划地组织失业妇女接受职业教育、实用技术技能和创新创业培训，提高劳动技能，增强就业能力", .require⟩
theorem cases_ccfc7a60feb6_14 : Cases norm_ccfc7a60feb6_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　用人单位不得以协议或者承诺书等形式作出不符合法律、法规规定的限制女职工结婚、生育的内容。 -/
def norm_ccfc7a60feb6_15 : Norm := ⟨"用人单位", "以协议或者承诺书等形式作出不符合法律、法规规定的限制女职工结婚、生育的内容", .forbid⟩
theorem cases_ccfc7a60feb6_15 : Cases norm_ccfc7a60feb6_15 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　用人单位不得因结婚、怀孕、休产假、哺乳等情形，降低女职工的工资、单方解除与女职工的劳动合同，限制女职工晋职、晋级、评聘专业技术职务，或者辞退女职工。 -/
def norm_ccfc7a60feb6_17 : Norm := ⟨"用人单位", "因结婚、怀孕、休产假、哺乳等情形，降低女职工的工资、单方解除与女职工的劳动合同，限制女职工晋职、晋级、评聘专业技术职务，或者辞退女职工", .forbid⟩
theorem cases_ccfc7a60feb6_17 : Cases norm_ccfc7a60feb6_17 .opposed .aligned := prohibition _ _

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
-/
/- 原文节选　第三条　任何单位和个人不得挪用或者侵占社会保险基金。 -/
def norm_dca747e4086d_3 : Norm := ⟨"任何单位和个人", "挪用或者侵占社会保险基金", .forbid⟩
theorem cases_dca747e4086d_3 : Cases norm_dca747e4086d_3 .opposed .aligned := prohibition _ _

/- 原文节选　第十条　市社会保险行政部门应当对社会保险基金进行分析评估，监督社会保险基金的收益情况、资产质量、基金结余的使用情况。 -/
def norm_dca747e4086d_10 : Norm := ⟨"市社会保险行政部门", "对社会保险基金进行分析评估，监督社会保险基金的收益情况、资产质量、基金结余的使用情况", .require⟩
theorem cases_dca747e4086d_10 : Cases norm_dca747e4086d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市审计部门应当每年对社会保险基金的财务收支预算执行情况和决算进行审计，审计情况报市人民政府，并报市人民代表大会常务委员会备案。 -/
def norm_dca747e4086d_14 : Norm := ⟨"市审计部门", "每年对社会保险基金的财务收支预算执行情况和决算进行审计，审计情况报市人民政府，并报市人民代表大会常务委员会备案", .require⟩
theorem cases_dca747e4086d_14 : Cases norm_dca747e4086d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当组织市社会保险行政部门等有关部门对社会保险经办机构、社会保险费征收机构及财政部门进行有关社会保险基金业务的执法检查。 -/
def norm_dca747e4086d_15 : Norm := ⟨"市人民政府", "组织市社会保险行政部门等有关部门对社会保险经办机构、社会保险费征收机构及财政部门进行有关社会保险基金业务的执法检查", .require⟩
theorem cases_dca747e4086d_15 : Cases norm_dca747e4086d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　社会保险经办机构应当每年向社会公布社会保险费的征收和支付情况，接受社会监督。 -/
def norm_dca747e4086d_19 : Norm := ⟨"社会保险经办机构", "每年向社会公布社会保险费的征收和支付情况，接受社会监督", .require⟩
theorem cases_dca747e4086d_19 : Cases norm_dca747e4086d_19 .aligned .opposed := obligation _ _

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
-/
/- 原文节选　第十条　市人民政府应当于每年十月底前向市人民代表大会常务委员会提出下一年度的立法计划建议。 -/
def norm_4bf95396d49a_10 : Norm := ⟨"市人民政府", "于每年十月底前向市人民代表大会常务委员会提出下一年度的立法计划建议", .require⟩
theorem cases_4bf95396d49a_10 : Cases norm_4bf95396d49a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　有关部门和单位应当根据立法计划的安排，及时组织起草法规草案。 -/
def norm_4bf95396d49a_13 : Norm := ⟨"有关部门和单位", "根据立法计划的安排，及时组织起草法规草案", .require⟩
theorem cases_4bf95396d49a_13 : Cases norm_4bf95396d49a_13 .aligned .opposed := obligation _ _

/- 《珠海市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7
-/
/- 原文节选　第四条　市人民政府应当加强对前山河流域保护工作的组织领导，开展协同保护的相关工作，统筹解决流域保护重大问题。 -/
def norm_c3a431782db0_4 : Norm := ⟨"市人民政府", "加强对前山河流域保护工作的组织领导，开展协同保护的相关工作，统筹解决流域保护重大问题", .require⟩
theorem cases_c3a431782db0_4 : Cases norm_c3a431782db0_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当会同中山市人民政府加大对前山河流域水污染、土壤污染、固体废物污染等的防治和监管力度，严控工业污染，防治农业面源污染，提高城乡生活垃圾、生活污水集中收集和处理能力。 -/
def norm_c3a431782db0_9 : Norm := ⟨"市人民政府", "会同中山市人民政府加大对前山河流域水污染、土壤污染、固体废物污染等的防治和监管力度，严控工业污染，防治农业面源污染，提高城乡生活垃圾、生活污水集中收集和处理能力", .require⟩
theorem cases_c3a431782db0_9 : Cases norm_c3a431782db0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府有关部门应当会同中山市人民政府有关部门建立前山河流域协同防洪排涝减灾机制，共享防洪调度、抢险救灾信息。 -/
def norm_c3a431782db0_10 : Norm := ⟨"市人民政府有关部门", "会同中山市人民政府有关部门建立前山河流域协同防洪排涝减灾机制，共享防洪调度、抢险救灾信息", .require⟩
theorem cases_c3a431782db0_10 : Cases norm_c3a431782db0_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当会同中山市人民政府共同建立水量调度机制和咸潮防御机制，保障前山河流域内生活生产生态用水。 -/
def norm_c3a431782db0_11 : Norm := ⟨"市人民政府", "会同中山市人民政府共同建立水量调度机制和咸潮防御机制，保障前山河流域内生活生产生态用水", .require⟩
theorem cases_c3a431782db0_11 : Cases norm_c3a431782db0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当会同中山市人民政府建立前山河流域跨界河涌保洁机制，落实河涌养护队伍和经费，定期联合开展水面漂浮物清理专项行动。 -/
def norm_c3a431782db0_12 : Norm := ⟨"市人民政府", "会同中山市人民政府建立前山河流域跨界河涌保洁机制，落实河涌养护队伍和经费，定期联合开展水面漂浮物清理专项行动", .require⟩
theorem cases_c3a431782db0_12 : Cases norm_c3a431782db0_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当会同中山市人民政府建立前山河流域联合巡河机制，每年组织开展不少于两次联合巡河，会商解决巡河中发现的问题。 -/
def norm_c3a431782db0_14 : Norm := ⟨"市人民政府", "会同中山市人民政府建立前山河流域联合巡河机制，每年组织开展不少于两次联合巡河，会商解决巡河中发现的问题", .require⟩
theorem cases_c3a431782db0_14 : Cases norm_c3a431782db0_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当会同中山市人民政府共同建立信息共享机制，健全前山河流域水利设施运行、水质、水量、水文、气象、自然灾害等监测网络体系，实现监测数据共享。 -/
def norm_c3a431782db0_15 : Norm := ⟨"市人民政府", "会同中山市人民政府共同建立信息共享机制，健全前山河流域水利设施运行、水质、水量、水文、气象、自然灾害等监测网络体系，实现监测数据共享", .require⟩
theorem cases_c3a431782db0_15 : Cases norm_c3a431782db0_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当会同中山市人民政府共同建立联防联控机制，健全前山河流域保护应急预案，实行水生态环境风险联合预防预警，开展突发水污染事件应急演练、联动处置、事后恢复等活动，通报可能或者已经发生的跨界突发水污染事件情况，协同预防和控制污染。 -/
def norm_c3a431782db0_17 : Norm := ⟨"市人民政府", "会同中山市人民政府共同建立联防联控机制，健全前山河流域保护应急预案，实行水生态环境风险联合预防预警，开展突发水污染事件应急演练、联动处置、事后恢复等活动，通报可能或者已经发生的跨界突发水污染事件情况，协同预防和控制污染", .require⟩
theorem cases_c3a431782db0_17 : Cases norm_c3a431782db0_17 .aligned .opposed := obligation _ _

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
-/
/- 原文节选　第四条　各级人民政府应当在统筹规划、合理布局、活跃流通、有利生产、方便生活、讲求效益的原则下，支持社会各方投资建设市场，组织、协调、督促有关部门做好市场管理工作。 -/
def norm_301cf70e3713_4 : Norm := ⟨"各级人民政府", "在统筹规划、合理布局、活跃流通、有利生产、方便生活、讲求效益的原则下，支持社会各方投资建设市场，组织、协调、督促有关部门做好市场管理工作", .require⟩
theorem cases_301cf70e3713_4 : Cases norm_301cf70e3713_4 .aligned .opposed := obligation _ _

/- 《珠海市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd94ce60d3355
-/
/- 原文节选　第四条　市人民政府应当加强对固体废物污染防治工作的领导，与中山市、江门市人民政府建立协同防治合作机制，组织开展固体废物污染协同防治的有关工作。 -/
def norm_03ce6f31901d_4 : Norm := ⟨"市人民政府", "加强对固体废物污染防治工作的领导，与中山市、江门市人民政府建立协同防治合作机制，组织开展固体废物污染协同防治的有关工作", .require⟩
theorem cases_03ce6f31901d_4 : Cases norm_03ce6f31901d_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当组织有关部门加强固体废物集中处置设施建设，推动固体废物处置能力与产生量总体匹配。 -/
def norm_03ce6f31901d_9 : Norm := ⟨"市人民政府", "组织有关部门加强固体废物集中处置设施建设，推动固体废物处置能力与产生量总体匹配", .require⟩
theorem cases_03ce6f31901d_9 : Cases norm_03ce6f31901d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府有关部门应当加强固体废物信息化管理，与中山市、江门市人民政府有关部门建立固体废物污染协同防治的信息共享机制，通过实时共享数据，推进固体废物收集、转移、处置等全过程监控和信息化追溯。 -/
def norm_03ce6f31901d_10 : Norm := ⟨"市人民政府有关部门", "加强固体废物信息化管理，与中山市、江门市人民政府有关部门建立固体废物污染协同防治的信息共享机制，通过实时共享数据，推进固体废物收集、转移、处置等全过程监控和信息化追溯", .require⟩
theorem cases_03ce6f31901d_10 : Cases norm_03ce6f31901d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府有关部门应当推动危险废物、城镇生活污水处理厂污泥、建筑垃圾、一般工业固体废物等固体废物转移电子化管理，会同中山市、江门市人民政府有关部门加强固体废物转移信息电子化共享。 -/
def norm_03ce6f31901d_11 : Norm := ⟨"市人民政府有关部门", "推动危险废物、城镇生活污水处理厂污泥、建筑垃圾、一般工业固体废物等固体废物转移电子化管理，会同中山市、江门市人民政府有关部门加强固体废物转移信息电子化共享", .require⟩
theorem cases_03ce6f31901d_11 : Cases norm_03ce6f31901d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当健全突发生态环境事件应急预案，建立与中山市、江门市人民政府在固体废物突发生态环境事件应急准备、应急处置和事后恢复等方面的协同机制。 -/
def norm_03ce6f31901d_14 : Norm := ⟨"市人民政府", "健全突发生态环境事件应急预案，建立与中山市、江门市人民政府在固体废物突发生态环境事件应急准备、应急处置和事后恢复等方面的协同机制", .require⟩
theorem cases_03ce6f31901d_14 : Cases norm_03ce6f31901d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府有关部门应当与中山市、江门市人民政府有关部门建立跨区域行政执法联动响应和对口协作机制，加强违法线索移送、案件移送、联合执法、执法协助、信息共享等工作的协同。 -/
def norm_03ce6f31901d_15 : Norm := ⟨"市人民政府有关部门", "与中山市、江门市人民政府有关部门建立跨区域行政执法联动响应和对口协作机制，加强违法线索移送、案件移送、联合执法、执法协助、信息共享等工作的协同", .require⟩
theorem cases_03ce6f31901d_15 : Cases norm_03ce6f31901d_15 .aligned .opposed := obligation _ _

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
-/
/- 原文节选　第六条　任何单位和个人不得损毁、侵占、破坏地下管线设施，并有权对上述行为进行制止和举报。 -/
def norm_e5f1db6603dc_6 : Norm := ⟨"任何单位和个人", "损毁、侵占、破坏地下管线设施，并有权对上述行为进行制止和举报", .forbid⟩
theorem cases_e5f1db6603dc_6 : Cases norm_e5f1db6603dc_6 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　地下管线建设单位应当向设计、施工单位提供真实、准确、完整的地下管线现状资料，督促和检查测绘单位在管线覆土前完成测量工作，并做好地下管线工程的资料收集和归档工作。 -/
def norm_e5f1db6603dc_20 : Norm := ⟨"地下管线建设单位", "向设计、施工单位提供真实、准确、完整的地下管线现状资料，督促和检查测绘单位在管线覆土前完成测量工作，并做好地下管线工程的资料收集和归档工作", .require⟩
theorem cases_e5f1db6603dc_20 : Cases norm_e5f1db6603dc_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　地下管线建设单位应当在开工前到市城市建设档案管理机构办理建档手续，与市城市建设档案管理机构签订地下管线档案移交责任书。 -/
def norm_e5f1db6603dc_23 : Norm := ⟨"地下管线建设单位", "在开工前到市城市建设档案管理机构办理建档手续，与市城市建设档案管理机构签订地下管线档案移交责任书", .require⟩
theorem cases_e5f1db6603dc_23 : Cases norm_e5f1db6603dc_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　地下管线建设单位应当组织管线工程勘察、测绘、设计、施工、监理等相关单位进行管线工程竣工验收。 -/
def norm_e5f1db6603dc_28 : Norm := ⟨"地下管线建设单位", "组织管线工程勘察、测绘、设计、施工、监理等相关单位进行管线工程竣工验收", .require⟩
theorem cases_e5f1db6603dc_28 : Cases norm_e5f1db6603dc_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当将各部门、各专业系统的地下管线信息资源纳入数字化城市管理。 -/
def norm_e5f1db6603dc_37 : Norm := ⟨"市人民政府", "将各部门、各专业系统的地下管线信息资源纳入数字化城市管理", .require⟩
theorem cases_e5f1db6603dc_37 : Cases norm_e5f1db6603dc_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市城市建设档案管理机构应当会同相关部门组织建立地下管线信息管理系统。 -/
def norm_e5f1db6603dc_38 : Norm := ⟨"市城市建设档案管理机构", "会同相关部门组织建立地下管线信息管理系统", .require⟩
theorem cases_e5f1db6603dc_38 : Cases norm_e5f1db6603dc_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　管线建设单位应当在新建、改建、扩建的地下管线工程竣工验收合格后三个月内，按照有关规定向市城市建设档案管理机构移交有关档案资料及其电子文件。 -/
def norm_e5f1db6603dc_41 : Norm := ⟨"管线建设单位", "在新建、改建、扩建的地下管线工程竣工验收合格后三个月内，按照有关规定向市城市建设档案管理机构移交有关档案资料及其电子文件", .require⟩
theorem cases_e5f1db6603dc_41 : Cases norm_e5f1db6603dc_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当组织相关部门制定本市地下管线普查实施方案，编制管线普查工作的技术规程、规范和标准，并组织相关部门及管线产权、管理单位对已有的地下管线开展普查和补测补绘工作。 -/
def norm_e5f1db6603dc_45 : Norm := ⟨"市人民政府", "组织相关部门制定本市地下管线普查实施方案，编制管线普查工作的技术规程、规范和标准，并组织相关部门及管线产权、管理单位对已有的地下管线开展普查和补测补绘工作", .require⟩
theorem cases_e5f1db6603dc_45 : Cases norm_e5f1db6603dc_45 .aligned .opposed := obligation _ _

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
-/
/- 原文节选　第六条　公安机关及其他政府有关部门应当采取多种形式，加强与大型活动安全有关的法律、法规和安全知识的宣传，增强有关单位、个人以及社会公众的安全意识和安全防范能力。 -/
def norm_c0a529df17ad_6 : Norm := ⟨"公安机关及其他政府有关部门", "采取多种形式，加强与大型活动安全有关的法律、法规和安全知识的宣传，增强有关单位、个人以及社会公众的安全意识和安全防范能力", .require⟩
theorem cases_c0a529df17ad_6 : Cases norm_c0a529df17ad_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公安机关应当及时对大型活动场所进行安全检查，填写《大型群众性活动安全检查登记表》，记录安全检查的情况和处理结果，并由公安机关检查人员和大型活动承办者、场所提供者签字归档。 -/
def norm_c0a529df17ad_24 : Norm := ⟨"公安机关", "及时对大型活动场所进行安全检查，填写《大型群众性活动安全检查登记表》，记录安全检查的情况和处理结果，并由公安机关检查人员和大型活动承办者、场所提供者签字归档", .require⟩
theorem cases_c0a529df17ad_24 : Cases norm_c0a529df17ad_24 .aligned .opposed := obligation _ _

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
-/
/- 原文节选　第五条　国家机关及有关单位应当在各自的职责范围内为律师依法执业提供保障和便利。 -/
def norm_13467acd212a_5 : Norm := ⟨"国家机关及有关单位", "在各自的职责范围内为律师依法执业提供保障和便利", .require⟩
theorem cases_13467acd212a_5 : Cases norm_13467acd212a_5 .aligned .opposed := obligation _ _

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
-/
/- 原文节选　第四条　各级人民政府应当加强对政府非税收入管理工作的领导，严格实施法律、法规中有关政府非税收入管理的规定，推进政府非税收入管理信息化建设，提高政府非税收入管理效率。 -/
def norm_020f70037f84_4 : Norm := ⟨"各级人民政府", "加强对政府非税收入管理工作的领导，严格实施法律、法规中有关政府非税收入管理的规定，推进政府非税收入管理信息化建设，提高政府非税收入管理效率", .require⟩
theorem cases_020f70037f84_4 : Cases norm_020f70037f84_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　财政部门应当公开选定政府非税收入收款银行，并在选定的收款银行开设政府非税收入汇缴结算账户，用于归集、记录、结算政府非税收入资金。 -/
def norm_020f70037f84_10 : Norm := ⟨"财政部门", "公开选定政府非税收入收款银行，并在选定的收款银行开设政府非税收入汇缴结算账户，用于归集、记录、结算政府非税收入资金", .require⟩
theorem cases_020f70037f84_10 : Cases norm_020f70037f84_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当采取措施，降低政府非税收入征收或者收取成本，改进征收或者收取方式，方便缴款义务人。 -/
def norm_020f70037f84_14 : Norm := ⟨"各级人民政府", "采取措施，降低政府非税收入征收或者收取成本，改进征收或者收取方式，方便缴款义务人", .require⟩
theorem cases_020f70037f84_14 : Cases norm_020f70037f84_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市财政部门应当按规定建立健全政府非税收入票据管理制度，统一管理政府非税收入票据。 -/
def norm_020f70037f84_20 : Norm := ⟨"市财政部门", "按规定建立健全政府非税收入票据管理制度，统一管理政府非税收入票据", .require⟩
theorem cases_020f70037f84_20 : Cases norm_020f70037f84_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当定期向本级人民代表大会常务委员会报告政府非税收入征收、管理、审计情况，接受其检查监督。 -/
def norm_020f70037f84_23 : Norm := ⟨"各级人民政府", "定期向本级人民代表大会常务委员会报告政府非税收入征收、管理、审计情况，接受其检查监督", .require⟩
theorem cases_020f70037f84_23 : Cases norm_020f70037f84_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　财政部门应当加强对政府非税收入征收或者收取、汇缴、划解及其他管理事务的日常监督、专项稽查，依法查处政府非税收入管理中的违法行为。 -/
def norm_020f70037f84_26 : Norm := ⟨"财政部门", "加强对政府非税收入征收或者收取、汇缴、划解及其他管理事务的日常监督、专项稽查，依法查处政府非税收入管理中的违法行为", .require⟩
theorem cases_020f70037f84_26 : Cases norm_020f70037f84_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　执收单位应当自觉接受财政、审计、监察、物价等部门的监督检查，如实提供账证、报表、政府非税收入票据等有关资料，真实反映有关情况。 -/
def norm_020f70037f84_27 : Norm := ⟨"执收单位", "自觉接受财政、审计、监察、物价等部门的监督检查，如实提供账证、报表、政府非税收入票据等有关资料，真实反映有关情况", .require⟩
theorem cases_020f70037f84_27 : Cases norm_020f70037f84_27 .aligned .opposed := obligation _ _

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
-/
/- 原文节选　第三十五条　互联网信息管理部门应当制定互联网文明行为规范，强化网络空间管理、内容建设，加强网上正面宣传，丰富网上道德实践，发展积极向上的网络文化。 -/
def norm_a7368e6db50d_35 : Norm := ⟨"互联网信息管理部门", "制定互联网文明行为规范，强化网络空间管理、内容建设，加强网上正面宣传，丰富网上道德实践，发展积极向上的网络文化", .require⟩
theorem cases_a7368e6db50d_35 : Cases norm_a7368e6db50d_35 .aligned .opposed := obligation _ _

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
-/
/- 原文节选　第二十六条　执法部门应当根据服务项目的规模大小、造成污染的程度等情节，确定违法者所应承担的法律责任。 -/
def norm_6fe909cd165b_26 : Norm := ⟨"执法部门", "根据服务项目的规模大小、造成污染的程度等情节，确定违法者所应承担的法律责任", .require⟩
theorem cases_6fe909cd165b_26 : Cases norm_6fe909cd165b_26 .aligned .opposed := obligation _ _

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
-/
/- 原文节选　第四条　各级人民政府应当加强对档案工作的领导，保障档案事业与经济和社会发展相适应，与社会主义先进文化发展要求相适应。 -/
def norm_fe9a5c343e04_4 : Norm := ⟨"各级人民政府", "加强对档案工作的领导，保障档案事业与经济和社会发展相适应，与社会主义先进文化发展要求相适应", .require⟩
theorem cases_fe9a5c343e04_4 : Cases norm_fe9a5c343e04_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　档案机构应当注意收集、整理名人档案资料和实物档案。 -/
def norm_fe9a5c343e04_26 : Norm := ⟨"档案机构", "注意收集、整理名人档案资料和实物档案", .require⟩
theorem cases_fe9a5c343e04_26 : Cases norm_fe9a5c343e04_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　档案机构应当建立档案信息资源数据库和档案信息网络，采用数字技术管理、开发和利用档案、文件。 -/
def norm_fe9a5c343e04_36 : Norm := ⟨"档案机构", "建立档案信息资源数据库和档案信息网络，采用数字技术管理、开发和利用档案、文件", .require⟩
theorem cases_fe9a5c343e04_36 : Cases norm_fe9a5c343e04_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　档案机构应当采用先进技术、设备和符合国家标准的档案装具保管档案、文件。 -/
def norm_fe9a5c343e04_37 : Norm := ⟨"档案机构", "采用先进技术、设备和符合国家标准的档案装具保管档案、文件", .require⟩
theorem cases_fe9a5c343e04_37 : Cases norm_fe9a5c343e04_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　档案机构应当对破损、霉变、字迹褪变等受损档案、文件，及时采取修复、复制等措施，保持档案、文件的完整。 -/
def norm_fe9a5c343e04_38 : Norm := ⟨"档案机构", "对破损、霉变、字迹褪变等受损档案、文件，及时采取修复、复制等措施，保持档案、文件的完整", .require⟩
theorem cases_fe9a5c343e04_38 : Cases norm_fe9a5c343e04_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　档案机构应当按照规定向社会开放档案、文件。 -/
def norm_fe9a5c343e04_40 : Norm := ⟨"档案机构", "按照规定向社会开放档案、文件", .require⟩
theorem cases_fe9a5c343e04_40 : Cases norm_fe9a5c343e04_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　档案机构应当加强对档案信息的开发，有计划、有组织地开展档案信息的研究开发和出版工作。 -/
def norm_fe9a5c343e04_43 : Norm := ⟨"档案机构", "加强对档案信息的开发，有计划、有组织地开展档案信息的研究开发和出版工作", .require⟩
theorem cases_fe9a5c343e04_43 : Cases norm_fe9a5c343e04_43 .aligned .opposed := obligation _ _

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
-/
/- 原文节选　第十八条　渡口所在地的区人民政府应当建立针对渡口紧急情况的应急预案，成立事故应急小组，定期组织应急演练。 -/
def norm_3c4dcfe661fa_18 : Norm := ⟨"渡口所在地的区人民政府", "建立针对渡口紧急情况的应急预案，成立事故应急小组，定期组织应急演练", .require⟩
theorem cases_3c4dcfe661fa_18 : Cases norm_3c4dcfe661fa_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　桥梁的管理维护单位应当将桥梁的防撞设施、助航标志的定期检测结果通报海事机构、航道部门。 -/
def norm_3c4dcfe661fa_22 : Norm := ⟨"桥梁的管理维护单位", "将桥梁的防撞设施、助航标志的定期检测结果通报海事机构、航道部门", .require⟩
theorem cases_3c4dcfe661fa_22 : Cases norm_3c4dcfe661fa_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　搜救成员单位应当建立健全与市海上搜救应急预案相衔接的应急反应机制，按规定的职责做好海上搜救工作。 -/
def norm_3c4dcfe661fa_31 : Norm := ⟨"搜救成员单位", "建立健全与市海上搜救应急预案相衔接的应急反应机制，按规定的职责做好海上搜救工作", .require⟩
theorem cases_3c4dcfe661fa_31 : Cases norm_3c4dcfe661fa_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　卫生行政管理部门指定的医疗机构应当承担海上医疗咨询、援助和救治任务。 -/
def norm_3c4dcfe661fa_41 : Norm := ⟨"卫生行政管理部门指定的医疗机构", "承担海上医疗咨询、援助和救治任务", .require⟩
theorem cases_3c4dcfe661fa_41 : Cases norm_3c4dcfe661fa_41 .aligned .opposed := obligation _ _

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
-/
/- 原文节选　第十九条　港口主管部门及其他在港口执行公务的国家机关及其工作人员必须依法履行职责，提供服务。 -/
def norm_4ad8bd349c7e_19 : Norm := ⟨"港口主管部门及其他在港口执行公务的国家机关及其工作人员", "依法履行职责，提供服务", .require⟩
theorem cases_4ad8bd349c7e_19 : Cases norm_4ad8bd349c7e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　港口主管部门应当根据港口的生产需要和港区布局设置港口引航机构。 -/
def norm_4ad8bd349c7e_24 : Norm := ⟨"港口主管部门", "根据港口的生产需要和港区布局设置港口引航机构", .require⟩
theorem cases_4ad8bd349c7e_24 : Cases norm_4ad8bd349c7e_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　港口经营人应当按照批准的港口业务经营范围和期限从事港口业务。 -/
def norm_4ad8bd349c7e_30 : Norm := ⟨"港口经营人", "按照批准的港口业务经营范围和期限从事港口业务", .require⟩
theorem cases_4ad8bd349c7e_30 : Cases norm_4ad8bd349c7e_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　港口经营人必须遵守法律、法规、规章及各项作业规范，服从港口主管部门的监督管理。 -/
def norm_4ad8bd349c7e_31 : Norm := ⟨"港口经营人", "遵守法律、法规、规章及各项作业规范，服从港口主管部门的监督管理", .require⟩
theorem cases_4ad8bd349c7e_31 : Cases norm_4ad8bd349c7e_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　港口经营人不得强制他人接受指定的服务。 -/
def norm_4ad8bd349c7e_32 : Norm := ⟨"港口经营人", "强制他人接受指定的服务", .forbid⟩
theorem cases_4ad8bd349c7e_32 : Cases norm_4ad8bd349c7e_32 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　港口经营人必须遵守国家和地方的经营价格规定，接受政府职能部门的监督。 -/
def norm_4ad8bd349c7e_33 : Norm := ⟨"港口经营人", "遵守国家和地方的经营价格规定，接受政府职能部门的监督", .require⟩
theorem cases_4ad8bd349c7e_33 : Cases norm_4ad8bd349c7e_33 .aligned .opposed := obligation _ _

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
-/
/- 原文节选　第三十九条　市人民政府应当制定水域船舶污染应急预案。 -/
def norm_0624062ffdf0_39 : Norm := ⟨"市人民政府", "制定水域船舶污染应急预案", .require⟩
theorem cases_0624062ffdf0_39 : Cases norm_0624062ffdf0_39 .aligned .opposed := obligation _ _

end LocalLaw.Duty
