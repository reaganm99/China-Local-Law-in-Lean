import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
-/
/- 原文节选　第九条　苏木乡镇人民政府应当按照农牧主管部门指导意见，组织建设苏木乡镇废旧地膜贮运站、嘎查村回收网点。 -/
def norm_011a6b502191_9 : Norm := ⟨"苏木乡镇人民政府", "按照农牧主管部门指导意见，组织建设苏木乡镇废旧地膜贮运站、嘎查村回收网点", .require⟩
theorem cases_011a6b502191_9 : Cases norm_011a6b502191_9 .aligned .opposed := obligation _ _

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
-/
/- 原文节选　第七条　居民委员会应当做好生活垃圾分类的宣传、指导工作，协助组织辖区内的单位、家庭和个人参与生活垃圾分类工作。 -/
def norm_233a3a071395_7 : Norm := ⟨"居民委员会", "做好生活垃圾分类的宣传、指导工作，协助组织辖区内的单位、家庭和个人参与生活垃圾分类工作", .require⟩
theorem cases_233a3a071395_7 : Cases norm_233a3a071395_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府生活垃圾主管部门应当制定生活垃圾分类指导目录并向社会公布。 -/
def norm_233a3a071395_17 : Norm := ⟨"市人民政府生活垃圾主管部门", "制定生活垃圾分类指导目录并向社会公布", .require⟩
theorem cases_233a3a071395_17 : Cases norm_233a3a071395_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　生活垃圾管理部门应当加强信息化建设，建立、完善有关生活垃圾分类全过程管理制度和生活垃圾分类投放、分类收集、分类运输、分类处理管理信息系统，提高生活垃圾分类管理科技化水平。 -/
def norm_233a3a071395_25 : Norm := ⟨"生活垃圾管理部门", "加强信息化建设，建立、完善有关生活垃圾分类全过程管理制度和生活垃圾分类投放、分类收集、分类运输、分类处理管理信息系统，提高生活垃圾分类管理科技化水平", .require⟩
theorem cases_233a3a071395_25 : Cases norm_233a3a071395_25 .aligned .opposed := obligation _ _

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
-/
/- 原文节选　第七条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局。 -/
def norm_0250b44c6cf1_7 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局", .require⟩
theorem cases_0250b44c6cf1_7 : Cases norm_0250b44c6cf1_7 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　常务委员会应当健全地方性法规清理工作长效机制。 -/
def norm_0250b44c6cf1_59 : Norm := ⟨"常务委员会", "健全地方性法规清理工作长效机制", .require⟩
theorem cases_0250b44c6cf1_59 : Cases norm_0250b44c6cf1_59 .aligned .opposed := obligation _ _

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
-/
/- 原文节选　第九条　各级人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。 -/
def norm_4e29d5ce8ad7_9 : Norm := ⟨"各级人民政府", "将城乡规划的编制和管理经费纳入本级财政预算", .require⟩
theorem cases_4e29d5ce8ad7_9 : Cases norm_4e29d5ce8ad7_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城乡规划组织编制机关应当委托具有相应资质等级的单位承担城乡规划的具体编制工作。 -/
def norm_4e29d5ce8ad7_18 : Norm := ⟨"城乡规划组织编制机关", "委托具有相应资质等级的单位承担城乡规划的具体编制工作", .require⟩
theorem cases_4e29d5ce8ad7_18 : Cases norm_4e29d5ce8ad7_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　建设单位应当按照市、旗县人民政府城乡规划行政主管部门确定的规划条件进行开发建设。 -/
def norm_4e29d5ce8ad7_27 : Norm := ⟨"建设单位", "按照市、旗县人民政府城乡规划行政主管部门确定的规划条件进行开发建设", .require⟩
theorem cases_4e29d5ce8ad7_27 : Cases norm_4e29d5ce8ad7_27 .aligned .opposed := obligation _ _

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
-/
/- 原文节选　第九条　任何单位和个人不得擅自改变城市绿地系统规划、绿线和绿地性质、用途。 -/
def norm_3b4c1bf9b062_9 : Norm := ⟨"任何单位和个人", "擅自改变城市绿地系统规划、绿线和绿地性质、用途", .forbid⟩
theorem cases_3b4c1bf9b062_9 : Cases norm_3b4c1bf9b062_9 .opposed .aligned := prohibition _ _

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
-/
/- 原文节选　第六条　两湖自然保护区管理机构应当配合两湖保护主管机构依法履行两湖自然保护区的监督管理职责。 -/
def norm_2eef9ef52d6b_6 : Norm := ⟨"两湖自然保护区管理机构", "配合两湖保护主管机构依法履行两湖自然保护区的监督管理职责", .require⟩
theorem cases_2eef9ef52d6b_6 : Cases norm_2eef9ef52d6b_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市以及两湖流域所在地旗县级人民政府应当将两湖保护纳入本级国民经济和社会发展规划，将两湖保护所需经费列入本级财政预算。 -/
def norm_2eef9ef52d6b_8 : Norm := ⟨"市以及两湖流域所在地旗县级人民政府", "将两湖保护纳入本级国民经济和社会发展规划，将两湖保护所需经费列入本级财政预算", .require⟩
theorem cases_2eef9ef52d6b_8 : Cases norm_2eef9ef52d6b_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市以及两湖流域所在地旗县级人民政府应当建立两湖保护的举报和奖励制度。 -/
def norm_2eef9ef52d6b_9 : Norm := ⟨"市以及两湖流域所在地旗县级人民政府", "建立两湖保护的举报和奖励制度", .require⟩
theorem cases_2eef9ef52d6b_9 : Cases norm_2eef9ef52d6b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　两湖保护主管机构应当会同市以及两湖流域所在地旗县级人民政府的自然资源、生态环境、水行政、农牧、林业草原等主管部门开展两湖流域生态环境调查，制定修复方案，报本级人民政府批准后实施。 -/
def norm_2eef9ef52d6b_14 : Norm := ⟨"两湖保护主管机构", "会同市以及两湖流域所在地旗县级人民政府的自然资源、生态环境、水行政、农牧、林业草原等主管部门开展两湖流域生态环境调查，制定修复方案，报本级人民政府批准后实施", .require⟩
theorem cases_2eef9ef52d6b_14 : Cases norm_2eef9ef52d6b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　两湖保护主管机构应当会同两湖流域所在地旗县级人民政府有关部门，在市人民政府的组织下建立流域生态补水协调机制，保障流域生态用水需求。 -/
def norm_2eef9ef52d6b_15 : Norm := ⟨"两湖保护主管机构", "会同两湖流域所在地旗县级人民政府有关部门，在市人民政府的组织下建立流域生态补水协调机制，保障流域生态用水需求", .require⟩
theorem cases_2eef9ef52d6b_15 : Cases norm_2eef9ef52d6b_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市以及两湖流域所在地旗县级人民政府应当实行水资源刚性约束制度，开展节水型社会建设，实施农业节水、工业用水置换措施，减少新水取用量，提升流域用水效率。 -/
def norm_2eef9ef52d6b_20 : Norm := ⟨"市以及两湖流域所在地旗县级人民政府", "实行水资源刚性约束制度，开展节水型社会建设，实施农业节水、工业用水置换措施，减少新水取用量，提升流域用水效率", .require⟩
theorem cases_2eef9ef52d6b_20 : Cases norm_2eef9ef52d6b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市以及两湖流域所在地旗县级人民政府应当统筹安排建设城乡垃圾收集、运输、处置设施，在嘎查村设置垃圾收集点，对化肥、农药、除草剂等包装物分类处理，提高垃圾处理的减量化、无害化和资源化水平。 -/
def norm_2eef9ef52d6b_21 : Norm := ⟨"市以及两湖流域所在地旗县级人民政府", "统筹安排建设城乡垃圾收集、运输、处置设施，在嘎查村设置垃圾收集点，对化肥、农药、除草剂等包装物分类处理，提高垃圾处理的减量化、无害化和资源化水平", .require⟩
theorem cases_2eef9ef52d6b_21 : Cases norm_2eef9ef52d6b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　两湖保护主管机构应当根据流域生态环境功能需要，组织有关部门开展河流、湖泊、湿地保护与修复，因地制宜建设人工湿地、水源涵养林、沿河沿湖植被缓冲带和隔离带等生态环境治理与保护工程，整治黑臭水体，提高流域环境资源承载能力。 -/
def norm_2eef9ef52d6b_22 : Norm := ⟨"两湖保护主管机构", "根据流域生态环境功能需要，组织有关部门开展河流、湖泊、湿地保护与修复，因地制宜建设人工湿地、水源涵养林、沿河沿湖植被缓冲带和隔离带等生态环境治理与保护工程，整治黑臭水体，提高流域环境资源承载能力", .require⟩
theorem cases_2eef9ef52d6b_22 : Cases norm_2eef9ef52d6b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　两湖流域所在地旗县级人民政府应当组织生态环境、水行政等主管部门编制湖泊水污染突发事件应急预案，定期开展应急演练，做好应急准备、应急处置和事后恢复等工作。 -/
def norm_2eef9ef52d6b_25 : Norm := ⟨"两湖流域所在地旗县级人民政府", "组织生态环境、水行政等主管部门编制湖泊水污染突发事件应急预案，定期开展应急演练，做好应急准备、应急处置和事后恢复等工作", .require⟩
theorem cases_2eef9ef52d6b_25 : Cases norm_2eef9ef52d6b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　两湖保护主管机构应当每年向市人民政府报告两湖流域保护管理情况，并向流域所在地旗县级人民政府通报。 -/
def norm_2eef9ef52d6b_27 : Norm := ⟨"两湖保护主管机构", "每年向市人民政府报告两湖流域保护管理情况，并向流域所在地旗县级人民政府通报", .require⟩
theorem cases_2eef9ef52d6b_27 : Cases norm_2eef9ef52d6b_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当按照国家规定设立河湖长，实行河湖长负责制，逐级落实两湖保护责任。 -/
def norm_2eef9ef52d6b_28 : Norm := ⟨"各级人民政府", "按照国家规定设立河湖长，实行河湖长负责制，逐级落实两湖保护责任", .require⟩
theorem cases_2eef9ef52d6b_28 : Cases norm_2eef9ef52d6b_28 .aligned .opposed := obligation _ _

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
-/
/- 原文节选　第六条　物业服务行业协会应当依法制定和组织实施自律性规范，实行自律管理，编制团体标准，调解行业纠纷，组织业务培训，维护物业服务人合法权益。 -/
def norm_2220f4bfd8f0_6 : Norm := ⟨"物业服务行业协会", "依法制定和组织实施自律性规范，实行自律管理，编制团体标准，调解行业纠纷，组织业务培训，维护物业服务人合法权益", .require⟩
theorem cases_2220f4bfd8f0_6 : Cases norm_2220f4bfd8f0_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　建设单位应当按照规划无偿配置物业服务用房。 -/
def norm_2220f4bfd8f0_22 : Norm := ⟨"建设单位", "按照规划无偿配置物业服务用房", .require⟩
theorem cases_2220f4bfd8f0_22 : Cases norm_2220f4bfd8f0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　建设单位应当在房屋销售现场向房屋买受人明示前期物业服务合同和临时管理规约，并予以说明。 -/
def norm_2220f4bfd8f0_25 : Norm := ⟨"建设单位", "在房屋销售现场向房屋买受人明示前期物业服务合同和临时管理规约，并予以说明", .require⟩
theorem cases_2220f4bfd8f0_25 : Cases norm_2220f4bfd8f0_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　旗县级人民政府应当根据市人民政府确定的老旧住宅小区改造计划，制定实施方案，并组织实施。 -/
def norm_2220f4bfd8f0_34 : Norm := ⟨"旗县级人民政府", "根据市人民政府确定的老旧住宅小区改造计划，制定实施方案，并组织实施", .require⟩
theorem cases_2220f4bfd8f0_34 : Cases norm_2220f4bfd8f0_34 .aligned .opposed := obligation _ _

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
-/
/- 原文节选　第八条　市人民政府应当根据工作需要，合理划定粉尘污染防治重点区域和高污染燃料禁燃区范围，并适时予以调整。 -/
def norm_0caaa235db99_8 : Norm := ⟨"市人民政府", "根据工作需要，合理划定粉尘污染防治重点区域和高污染燃料禁燃区范围，并适时予以调整", .require⟩
theorem cases_0caaa235db99_8 : Cases norm_0caaa235db99_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　非煤矿山企业应当硬化运输道路，在生产过程中采取喷雾、洒水、湿式凿岩、临时封闭、设置除尘器等措施，防治采选过程中产生的粉尘。 -/
def norm_0caaa235db99_12 : Norm := ⟨"非煤矿山企业", "硬化运输道路，在生产过程中采取喷雾、洒水、湿式凿岩、临时封闭、设置除尘器等措施，防治采选过程中产生的粉尘", .require⟩
theorem cases_0caaa235db99_12 : Cases norm_0caaa235db99_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　负有粉尘污染防治监督管理职责的部门应当建立日常巡查制度，依法对容易产生污染物的企业事业单位和其他生产经营者进行现场检查。 -/
def norm_0caaa235db99_18 : Norm := ⟨"负有粉尘污染防治监督管理职责的部门", "建立日常巡查制度，依法对容易产生污染物的企业事业单位和其他生产经营者进行现场检查", .require⟩
theorem cases_0caaa235db99_18 : Cases norm_0caaa235db99_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　负有粉尘污染监督管理职责的部门应当建立粉尘污染投诉和举报制度，向社会公布投诉和举报电话、网站、电子邮箱等。 -/
def norm_0caaa235db99_19 : Norm := ⟨"负有粉尘污染监督管理职责的部门", "建立粉尘污染投诉和举报制度，向社会公布投诉和举报电话、网站、电子邮箱等", .require⟩
theorem cases_0caaa235db99_19 : Cases norm_0caaa235db99_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　负有粉尘污染防治监督管理职责的部门应当建立健全守信激励和失信惩戒机制，依法将粉尘污染的违法信息录入公共信用信息系统，向社会公布，并对粉尘污染防治成绩突出的单位和个人，予以守信激励。 -/
def norm_0caaa235db99_20 : Norm := ⟨"负有粉尘污染防治监督管理职责的部门", "建立健全守信激励和失信惩戒机制，依法将粉尘污染的违法信息录入公共信用信息系统，向社会公布，并对粉尘污染防治成绩突出的单位和个人，予以守信激励", .require⟩
theorem cases_0caaa235db99_20 : Cases norm_0caaa235db99_20 .aligned .opposed := obligation _ _

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
-/
/- 原文节选　第五条　市人民政府应当将辉腾锡勒草原保护纳入国民经济和社会发展规划，并将草原生态保护管理经费列入财政预算。 -/
def norm_7453f5508b8e_5 : Norm := ⟨"市人民政府", "将辉腾锡勒草原保护纳入国民经济和社会发展规划，并将草原生态保护管理经费列入财政预算", .require⟩
theorem cases_7453f5508b8e_5 : Cases norm_7453f5508b8e_5 .aligned .opposed := obligation _ _

end LocalLaw.Duty
