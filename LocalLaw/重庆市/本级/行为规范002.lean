import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。首句定义不拆解句内各行为，部分条号另在本文件末尾列出已复核分支，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
-/
/- 原文节选　第十一条　市民政部门应当会同有关部门建立健全地名命名、更名的综合评估、专家论证、征求意见制度，编制地名命名、更名等事项的办事指南和示范文本，并向社会公布。 -/
def norm_57ba35863e8a_11 : Norm := ⟨"市民政部门", "会同有关部门建立健全地名命名、更名的综合评估、专家论证、征求意见制度，编制地名命名、更名等事项的办事指南和示范文本，并向社会公布", .require⟩
theorem cases_57ba35863e8a_11 : Cases norm_57ba35863e8a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市民政部门应当会同有关部门，根据相关规定并结合工作实际，明确地名命名、更名的审核、征求意见、作出批准或者不予批准决定的期限。 -/
def norm_57ba35863e8a_15 : Norm := ⟨"市民政部门", "会同有关部门，根据相关规定并结合工作实际，明确地名命名、更名的审核、征求意见、作出批准或者不予批准决定的期限", .require⟩
theorem cases_57ba35863e8a_15 : Cases norm_57ba35863e8a_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　民政部门和其他有关部门应当按照国家有关规定，加强对地名信息数据存储、传输、应用等的管理，确保数据安全。 -/
def norm_57ba35863e8a_30 : Norm := ⟨"民政部门和其他有关部门", "按照国家有关规定，加强对地名信息数据存储、传输、应用等的管理，确保数据安全", .require⟩
theorem cases_57ba35863e8a_30 : Cases norm_57ba35863e8a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　民政部门和其他有关部门应当加强对地名命名、更名、使用、标志设置、文化保护等工作的日常监督管理。 -/
def norm_57ba35863e8a_32 : Norm := ⟨"民政部门和其他有关部门", "加强对地名命名、更名、使用、标志设置、文化保护等工作的日常监督管理", .require⟩
theorem cases_57ba35863e8a_32 : Cases norm_57ba35863e8a_32 .aligned .opposed := obligation _ _

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
-/
/- 原文节选　第七十九条　市人民代表大会常务委员会应当建立区县（自治县）人民代表大会参与地方立法工作机制，通过委托立法调研、书面征求意见、听取立法建议等形式，推进区县（自治县）人民代表大会常务委员会参与地方立法工作。 -/
def norm_6e1533977beb_79 : Norm := ⟨"市人民代表大会常务委员会", "建立区县（自治县）人民代表大会参与地方立法工作机制，通过委托立法调研、书面征求意见、听取立法建议等形式，推进区县（自治县）人民代表大会常务委员会参与地方立法工作", .require⟩
theorem cases_6e1533977beb_79 : Cases norm_6e1533977beb_79 .aligned .opposed := obligation _ _

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
-/
/- 原文节选　第四条　市人民政府应当建立健全地方金融工作机制，加强地方金融工作保障，协调解决地方金融工作中的重大问题，依法履行地方金融监督管理、风险防范与处置责任，促进地方金融高质量发展。 -/
def norm_c676c9272f7e_4 : Norm := ⟨"市人民政府", "建立健全地方金融工作机制，加强地方金融工作保障，协调解决地方金融工作中的重大问题，依法履行地方金融监督管理、风险防范与处置责任，促进地方金融高质量发展", .require⟩
theorem cases_c676c9272f7e_4 : Cases norm_c676c9272f7e_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市地方金融管理部门应当会同有关部门加强地方金融数字化建设，推进大数据、云计算、人工智能、区块链等信息技术的运用，强化信息共享，提高地方金融监督管理和服务实体经济水平。 -/
def norm_c676c9272f7e_6 : Norm := ⟨"市地方金融管理部门", "会同有关部门加强地方金融数字化建设，推进大数据、云计算、人工智能、区块链等信息技术的运用，强化信息共享，提高地方金融监督管理和服务实体经济水平", .require⟩
theorem cases_c676c9272f7e_6 : Cases norm_c676c9272f7e_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　地方金融有关行业协会应当按照法律、法规和章程规定开展工作，发挥服务、协调和行业自律作用，促进地方金融组织合法经营、公平竞争。 -/
def norm_c676c9272f7e_7 : Norm := ⟨"地方金融有关行业协会", "按照法律、法规和章程规定开展工作，发挥服务、协调和行业自律作用，促进地方金融组织合法经营、公平竞争", .require⟩
theorem cases_c676c9272f7e_7 : Cases norm_c676c9272f7e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　地方金融组织应当加强公司治理，建立健全并严格遵守风险管理、内部控制、资产质量、关联交易、金融消费者权益保护、信息披露、反洗钱和反恐怖融资等方面的业务规则和管理制度。 -/
def norm_c676c9272f7e_12 : Norm := ⟨"地方金融组织", "加强公司治理，建立健全并严格遵守风险管理、内部控制、资产质量、关联交易、金融消费者权益保护、信息披露、反洗钱和反恐怖融资等方面的业务规则和管理制度", .require⟩
theorem cases_c676c9272f7e_12 : Cases norm_c676c9272f7e_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　地方金融组织应当建立健全客户交易档案管理制度，按照国家规定保存开户资料、委托记录、交易记录等各种原始凭证以及登记、交易、存管、结算、交割、交收等资料。 -/
def norm_c676c9272f7e_15 : Norm := ⟨"地方金融组织", "建立健全客户交易档案管理制度，按照国家规定保存开户资料、委托记录、交易记录等各种原始凭证以及登记、交易、存管、结算、交割、交收等资料", .require⟩
theorem cases_c676c9272f7e_15 : Cases norm_c676c9272f7e_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　地方金融组织应当按照国家和本市规定向地方金融管理部门报送财务会计报告、经营报告、审计报告等文件、资料，并确保报送的文件和资料真实、准确、完整。 -/
def norm_c676c9272f7e_16 : Norm := ⟨"地方金融组织", "按照国家和本市规定向地方金融管理部门报送财务会计报告、经营报告、审计报告等文件、资料，并确保报送的文件和资料真实、准确、完整", .require⟩
theorem cases_c676c9272f7e_16 : Cases norm_c676c9272f7e_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市地方金融管理部门应当建立地方金融组织信息公示制度，公布并及时更新地方金融组织设立、变更、终止等信息。 -/
def norm_c676c9272f7e_18 : Norm := ⟨"市地方金融管理部门", "建立地方金融组织信息公示制度，公布并及时更新地方金融组织设立、变更、终止等信息", .require⟩
theorem cases_c676c9272f7e_18 : Cases norm_c676c9272f7e_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　地方金融管理部门应当强化机构监管、行为监管、功能监管、穿透式监管、持续监管，提高地方金融监督管理的前瞻性、精准性、有效性、协同性。 -/
def norm_c676c9272f7e_19 : Norm := ⟨"地方金融管理部门", "强化机构监管、行为监管、功能监管、穿透式监管、持续监管，提高地方金融监督管理的前瞻性、精准性、有效性、协同性", .require⟩
theorem cases_c676c9272f7e_19 : Cases norm_c676c9272f7e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市地方金融管理部门应当根据地方金融组织的类型、经营范围、经营规模、内控机制、风险状况、信用等级等情况，建立健全分级分类监督管理机制。 -/
def norm_c676c9272f7e_20 : Norm := ⟨"市地方金融管理部门", "根据地方金融组织的类型、经营范围、经营规模、内控机制、风险状况、信用等级等情况，建立健全分级分类监督管理机制", .require⟩
theorem cases_c676c9272f7e_20 : Cases norm_c676c9272f7e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　地方金融管理部门应当对地方金融组织的业务活动及其风险状况进行非现场监管，加强监管信息的汇聚和共享，开展实时监测、数据分析、风险预警和评估处置等工作。 -/
def norm_c676c9272f7e_22 : Norm := ⟨"地方金融管理部门", "对地方金融组织的业务活动及其风险状况进行非现场监管，加强监管信息的汇聚和共享，开展实时监测、数据分析、风险预警和评估处置等工作", .require⟩
theorem cases_c676c9272f7e_22 : Cases norm_c676c9272f7e_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市地方金融管理部门应当依法将地方金融组织及相关人员信用情况纳入社会信用体系，实施信用监督管理。 -/
def norm_c676c9272f7e_24 : Norm := ⟨"市地方金融管理部门", "依法将地方金融组织及相关人员信用情况纳入社会信用体系，实施信用监督管理", .require⟩
theorem cases_c676c9272f7e_24 : Cases norm_c676c9272f7e_24 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府及有关部门应当制定完善金融人才培养集聚、评价激励、服务保障等政策措施，对符合条件的金融人才在住房、子女教育、医疗保障、金融服务和出入境等方面提供便利。 -/
def norm_c676c9272f7e_41 : Norm := ⟨"市人民政府及有关部门", "制定完善金融人才培养集聚、评价激励、服务保障等政策措施，对符合条件的金融人才在住房、子女教育、医疗保障、金融服务和出入境等方面提供便利", .require⟩
theorem cases_c676c9272f7e_41 : Cases norm_c676c9272f7e_41 .aligned .opposed := obligation _ _

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
-/
/- 原文节选　第十条　各级人民政府及其有关部门应当组织开展地质灾害防治知识的宣传教育和应急演练，提高公众的地质灾害防治意识和自救、互救能力。 -/
def norm_f7dc296989df_10 : Norm := ⟨"各级人民政府及其有关部门", "组织开展地质灾害防治知识的宣传教育和应急演练，提高公众的地质灾害防治意识和自救、互救能力", .require⟩
theorem cases_f7dc296989df_10 : Cases norm_f7dc296989df_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　规划自然资源主管部门应当将划定的地质灾害易发区和地质灾害风险区纳入地质灾害数据信息系统，并向社会公告。 -/
def norm_f7dc296989df_15 : Norm := ⟨"规划自然资源主管部门", "将划定的地质灾害易发区和地质灾害风险区纳入地质灾害数据信息系统，并向社会公告", .require⟩
theorem cases_f7dc296989df_15 : Cases norm_f7dc296989df_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市规划自然资源主管部门应当指导区县（自治县）人民政府建立区县（自治县）人民政府、乡（镇）人民政府、街道办事处、村（居）民委员会群测群防体系，落实群测群防员、片区负责人、驻守地质队员、区县技术管理员岗位职责，组织、协调、调度开展群测群防工作。 -/
def norm_f7dc296989df_20 : Norm := ⟨"市规划自然资源主管部门", "指导区县（自治县）人民政府建立区县（自治县）人民政府、乡（镇）人民政府、街道办事处、村（居）民委员会群测群防体系，落实群测群防员、片区负责人、驻守地质队员、区县技术管理员岗位职责，组织、协调、调度开展群测群防工作", .require⟩
theorem cases_f7dc296989df_20 : Cases norm_f7dc296989df_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　区县（自治县）人民政府应当组织有关部门及时采取监测、搬迁或者治理措施，保护地质灾害危险区内人员的生命和财产安全。 -/
def norm_f7dc296989df_25 : Norm := ⟨"区县（自治县）人民政府", "组织有关部门及时采取监测、搬迁或者治理措施，保护地质灾害危险区内人员的生命和财产安全", .require⟩
theorem cases_f7dc296989df_25 : Cases norm_f7dc296989df_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　规划自然资源主管部门应当会同相关部门加强地质灾害危险性评估的监督管理工作。 -/
def norm_f7dc296989df_31 : Norm := ⟨"规划自然资源主管部门", "会同相关部门加强地质灾害危险性评估的监督管理工作", .require⟩
theorem cases_f7dc296989df_31 : Cases norm_f7dc296989df_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　任何单位和个人不得侵占、损毁或者损坏地质灾害治理工程设施。 -/
def norm_f7dc296989df_46 : Norm := ⟨"任何单位和个人", "侵占、损毁或者损坏地质灾害治理工程设施", .forbid⟩
theorem cases_f7dc296989df_46 : Cases norm_f7dc296989df_46 .opposed .aligned := prohibition _ _

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
-/
/- 原文节选　第九条　本市各级人民政府应当将城乡规划编制和管理的经费纳入本级财政预算，配备与城乡规划管理工作相适应的人员。 -/
def norm_be7bfb6ca5d0_9 : Norm := ⟨"本市各级人民政府", "将城乡规划编制和管理的经费纳入本级财政预算，配备与城乡规划管理工作相适应的人员", .require⟩
theorem cases_be7bfb6ca5d0_9 : Cases norm_be7bfb6ca5d0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　城乡规划主管部门应当开展规划研究，鼓励采用先进技术，加强地理信息和各类城乡规划数据库的建设和管理，加强城乡规划档案管理，提高城乡规划实施及监督管理的效能。 -/
def norm_be7bfb6ca5d0_12 : Norm := ⟨"城乡规划主管部门", "开展规划研究，鼓励采用先进技术，加强地理信息和各类城乡规划数据库的建设和管理，加强城乡规划档案管理，提高城乡规划实施及监督管理的效能", .require⟩
theorem cases_be7bfb6ca5d0_12 : Cases norm_be7bfb6ca5d0_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城乡规划主管部门应当按照城乡总体规划、城市总体规划，组织编制综合交通规划、综合管线规划等专项规划，协调交通及管线设施建设与其他建设、地面建设与地下管线综合利用的关系，对重大交通设施、重大公用设施、重大公共服务设施等进行统筹安排。 -/
def norm_be7bfb6ca5d0_21 : Norm := ⟨"城乡规划主管部门", "按照城乡总体规划、城市总体规划，组织编制综合交通规划、综合管线规划等专项规划，协调交通及管线设施建设与其他建设、地面建设与地下管线综合利用的关系，对重大交通设施、重大公用设施、重大公共服务设施等进行统筹安排", .require⟩
theorem cases_be7bfb6ca5d0_21 : Cases norm_be7bfb6ca5d0_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　本市各级人民政府应当按照统筹城乡发展的要求，建立规划编制与实施动态管理制度，统筹规划和调控城镇建设用地及城镇与乡村建设用地布局，合理引导和规范城镇建设用地和农村建设用地，并按照经批准的详细规划、乡规划、村规划组织实施。 -/
def norm_be7bfb6ca5d0_32 : Norm := ⟨"本市各级人民政府", "按照统筹城乡发展的要求，建立规划编制与实施动态管理制度，统筹规划和调控城镇建设用地及城镇与乡村建设用地布局，合理引导和规范城镇建设用地和农村建设用地，并按照经批准的详细规划、乡规划、村规划组织实施", .require⟩
theorem cases_be7bfb6ca5d0_32 : Cases norm_be7bfb6ca5d0_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　本市各级人民政府应当根据城乡总体规划、城市总体规划、镇总体规划、土地利用总体规划、国民经济和社会发展规划，制定近期建设规划，报总体规划审批机关备案。 -/
def norm_be7bfb6ca5d0_38 : Norm := ⟨"本市各级人民政府", "根据城乡总体规划、城市总体规划、镇总体规划、土地利用总体规划、国民经济和社会发展规划，制定近期建设规划，报总体规划审批机关备案", .require⟩
theorem cases_be7bfb6ca5d0_38 : Cases norm_be7bfb6ca5d0_38 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　城乡规划主管部门应当根据区域位置、景观敏感程度以及建设项目类型，对城市空间形态实施分级管理。 -/
def norm_be7bfb6ca5d0_68 : Norm := ⟨"城乡规划主管部门", "根据区域位置、景观敏感程度以及建设项目类型，对城市空间形态实施分级管理", .require⟩
theorem cases_be7bfb6ca5d0_68 : Cases norm_be7bfb6ca5d0_68 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　本市各级人民政府应当向本级人民代表大会及其常务委员会报告城乡规划工作，接受监督。 -/
def norm_be7bfb6ca5d0_70 : Norm := ⟨"本市各级人民政府", "向本级人民代表大会及其常务委员会报告城乡规划工作，接受监督", .require⟩
theorem cases_be7bfb6ca5d0_70 : Cases norm_be7bfb6ca5d0_70 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　上级人民政府及其城乡规划主管部门应当对下级人民政府及其城乡规划主管部门执行本条例的情况进行监督检查。 -/
def norm_be7bfb6ca5d0_71 : Norm := ⟨"上级人民政府及其城乡规划主管部门", "对下级人民政府及其城乡规划主管部门执行本条例的情况进行监督检查", .require⟩
theorem cases_be7bfb6ca5d0_71 : Cases norm_be7bfb6ca5d0_71 .aligned .opposed := obligation _ _

/- 原文节选　第七十二条　城乡规划主管部门应当采取验核放线报告、基础竣工测量报告和工程竣工测量报告等措施，加强对建设工程的监督管理。 -/
def norm_be7bfb6ca5d0_72 : Norm := ⟨"城乡规划主管部门", "采取验核放线报告、基础竣工测量报告和工程竣工测量报告等措施，加强对建设工程的监督管理", .require⟩
theorem cases_be7bfb6ca5d0_72 : Cases norm_be7bfb6ca5d0_72 .aligned .opposed := obligation _ _

/- 原文节选　第七十八条　本市各级人民政府及城乡规划主管部门应当接受公众对城乡规划工作的监督，及时处理单位和个人提出的意见和建议。 -/
def norm_be7bfb6ca5d0_78 : Norm := ⟨"本市各级人民政府及城乡规划主管部门", "接受公众对城乡规划工作的监督，及时处理单位和个人提出的意见和建议", .require⟩
theorem cases_be7bfb6ca5d0_78 : Cases norm_be7bfb6ca5d0_78 .aligned .opposed := obligation _ _

/- 原文节选　第七十九条　市人民政府应当将区县（自治县）人民政府和市级有关部门制定、实施城乡规划情况纳入督察、考核和对主要领导审计监督内容。 -/
def norm_be7bfb6ca5d0_79 : Norm := ⟨"市人民政府", "将区县（自治县）人民政府和市级有关部门制定、实施城乡规划情况纳入督察、考核和对主要领导审计监督内容", .require⟩
theorem cases_be7bfb6ca5d0_79 : Cases norm_be7bfb6ca5d0_79 .aligned .opposed := obligation _ _

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
-/
/- 原文节选　第七条　本市各级人民政府和有关部门应当加强节水宣传。 -/
def norm_53c41b5a7915_7 : Norm := ⟨"本市各级人民政府和有关部门", "加强节水宣传", .require⟩
theorem cases_53c41b5a7915_7 : Cases norm_53c41b5a7915_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市城市供水节水主管部门应当结合本市经济社会发展需要，按照统一规划、合理布局的原则，编制中心城区供水专项规划，经市规划自然资源部门综合平衡后报市人民政府批准，并纳入国土空间规划。 -/
def norm_53c41b5a7915_8 : Norm := ⟨"市城市供水节水主管部门", "结合本市经济社会发展需要，按照统一规划、合理布局的原则，编制中心城区供水专项规划，经市规划自然资源部门综合平衡后报市人民政府批准，并纳入国土空间规划", .require⟩
theorem cases_53c41b5a7915_8 : Cases norm_53c41b5a7915_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　城市供水节水主管部门应当根据城市供水专项规划制定年度建设计划。 -/
def norm_53c41b5a7915_9 : Norm := ⟨"城市供水节水主管部门", "根据城市供水专项规划制定年度建设计划", .require⟩
theorem cases_53c41b5a7915_9 : Cases norm_53c41b5a7915_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　城市供水企业应当为用水人建立方便、快捷的服务系统，并与政务服务平台相连接，主动公开办事指南、材料清单、承诺时限信息，提供咨询、指导、协调等便民服务，优化服务流程，提高服务质量。 -/
def norm_53c41b5a7915_15 : Norm := ⟨"城市供水企业", "为用水人建立方便、快捷的服务系统，并与政务服务平台相连接，主动公开办事指南、材料清单、承诺时限信息，提供咨询、指导、协调等便民服务，优化服务流程，提高服务质量", .require⟩
theorem cases_53c41b5a7915_15 : Cases norm_53c41b5a7915_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　城市供水企业应当建立供水设施、水质、水压以及用水人等供水、用水信息库，通过科学布置监测点、智能化管理和大数据分析等措施，及时监控供水设施、水质、水量、水压等动态运行信息。 -/
def norm_53c41b5a7915_16 : Norm := ⟨"城市供水企业", "建立供水设施、水质、水压以及用水人等供水、用水信息库，通过科学布置监测点、智能化管理和大数据分析等措施，及时监控供水设施、水质、水量、水压等动态运行信息", .require⟩
theorem cases_53c41b5a7915_16 : Cases norm_53c41b5a7915_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　城市供水企业应当建立健全水质检测制度，加强水质检测能力建设，按照国家和本市规定的检测项目、频次、方法和标准，对原水、出厂水、管网水、管网末梢水进行水质检测，确保供水水质符合国家生活饮用水卫生标准。 -/
def norm_53c41b5a7915_17 : Norm := ⟨"城市供水企业", "建立健全水质检测制度，加强水质检测能力建设，按照国家和本市规定的检测项目、频次、方法和标准，对原水、出厂水、管网水、管网末梢水进行水质检测，确保供水水质符合国家生活饮用水卫生标准", .require⟩
theorem cases_53c41b5a7915_17 : Cases norm_53c41b5a7915_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城市供水节水主管部门应当对原水、出厂水、管网水、管网末梢水的水质加强监督管理。 -/
def norm_53c41b5a7915_18 : Norm := ⟨"城市供水节水主管部门", "对原水、出厂水、管网水、管网末梢水的水质加强监督管理", .require⟩
theorem cases_53c41b5a7915_18 : Cases norm_53c41b5a7915_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　二次供水设施维护管理单位应当采取安全保障措施，落实卫生管理制度，配备专职或者兼职卫生管理人员。 -/
def norm_53c41b5a7915_23 : Norm := ⟨"二次供水设施维护管理单位", "采取安全保障措施，落实卫生管理制度，配备专职或者兼职卫生管理人员", .require⟩
theorem cases_53c41b5a7915_23 : Cases norm_53c41b5a7915_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　二次供水设施维护管理单位应当按照规范要求对设施、设备进行维护保养，确保二次供水设施正常供水。 -/
def norm_53c41b5a7915_24 : Norm := ⟨"二次供水设施维护管理单位", "按照规范要求对设施、设备进行维护保养，确保二次供水设施正常供水", .require⟩
theorem cases_53c41b5a7915_24 : Cases norm_53c41b5a7915_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　二次供水设施维护管理单位应当建立水质管理制度，加强水质管理，每半年进行不少于一次的水质检测和对各类储水设施的清洗消毒。 -/
def norm_53c41b5a7915_25 : Norm := ⟨"二次供水设施维护管理单位", "建立水质管理制度，加强水质管理，每半年进行不少于一次的水质检测和对各类储水设施的清洗消毒", .require⟩
theorem cases_53c41b5a7915_25 : Cases norm_53c41b5a7915_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　区县（自治县）城市供水节水主管部门应当建立二次供水设施维护管理、更新改造、水质检测公示等制度，对本行政区域内二次供水设施和水质进行定期检测。 -/
def norm_53c41b5a7915_26 : Norm := ⟨"区县（自治县）城市供水节水主管部门", "建立二次供水设施维护管理、更新改造、水质检测公示等制度，对本行政区域内二次供水设施和水质进行定期检测", .require⟩
theorem cases_53c41b5a7915_26 : Cases norm_53c41b5a7915_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市供水企业应当根据国家和本市规定的服务标准，按照不同用水性质与用水人依法签订《城市供用水合同》，明确双方权利义务和违约责任。 -/
def norm_53c41b5a7915_27 : Norm := ⟨"城市供水企业", "根据国家和本市规定的服务标准，按照不同用水性质与用水人依法签订《城市供用水合同》，明确双方权利义务和违约责任", .require⟩
theorem cases_53c41b5a7915_27 : Cases norm_53c41b5a7915_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城市供水企业应当及时通知用水人交纳水费。 -/
def norm_53c41b5a7915_33 : Norm := ⟨"城市供水企业", "及时通知用水人交纳水费", .require⟩
theorem cases_53c41b5a7915_33 : Cases norm_53c41b5a7915_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府应当推进节约用水，全面建设节水型城市。 -/
def norm_53c41b5a7915_34 : Norm := ⟨"各级人民政府", "推进节约用水，全面建设节水型城市", .require⟩
theorem cases_53c41b5a7915_34 : Cases norm_53c41b5a7915_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市供水节水主管部门应当结合本地区水资源承载能力，制定节约用水发展规划，并根据节约用水发展规划制定年度计划。 -/
def norm_53c41b5a7915_35 : Norm := ⟨"城市供水节水主管部门", "结合本地区水资源承载能力，制定节约用水发展规划，并根据节约用水发展规划制定年度计划", .require⟩
theorem cases_53c41b5a7915_35 : Cases norm_53c41b5a7915_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市级相关行业主管部门应当制订行业用水定额，从严控制钢铁、火力发电、选煤、洗浴、洗车、高尔夫球场、人工滑雪场、洗涤、宾馆、水上娱乐场所等高耗水行业用水定额，积极推广循环用水技术、设备与工艺，降低用水消耗，提高水的重复利用率。 -/
def norm_53c41b5a7915_37 : Norm := ⟨"市级相关行业主管部门", "制订行业用水定额，从严控制钢铁、火力发电、选煤、洗浴、洗车、高尔夫球场、人工滑雪场、洗涤、宾馆、水上娱乐场所等高耗水行业用水定额，积极推广循环用水技术、设备与工艺，降低用水消耗，提高水的重复利用率", .require⟩
theorem cases_53c41b5a7915_37 : Cases norm_53c41b5a7915_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城市供水节水主管部门应当建立使用城市供水的重点用水人名录，每年对重点用水人核定年度用水计划，实施超计划用水管理。 -/
def norm_53c41b5a7915_38 : Norm := ⟨"城市供水节水主管部门", "建立使用城市供水的重点用水人名录，每年对重点用水人核定年度用水计划，实施超计划用水管理", .require⟩
theorem cases_53c41b5a7915_38 : Cases norm_53c41b5a7915_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　区县（自治县）城市供水节水主管部门应当建立健全城市供水管网漏损控制制度，完善漏损考核体系，不断提升城市供水管网漏损控制水平。 -/
def norm_53c41b5a7915_41 : Norm := ⟨"区县（自治县）城市供水节水主管部门", "建立健全城市供水管网漏损控制制度，完善漏损考核体系，不断提升城市供水管网漏损控制水平", .require⟩
theorem cases_53c41b5a7915_41 : Cases norm_53c41b5a7915_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　城市供水企业应当建立健全供水安全管理制度，加强对供水设施的巡查和经常性维护。 -/
def norm_53c41b5a7915_42 : Norm := ⟨"城市供水企业", "建立健全供水安全管理制度，加强对供水设施的巡查和经常性维护", .require⟩
theorem cases_53c41b5a7915_42 : Cases norm_53c41b5a7915_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　城市供水节水主管部门应当制定城市供水应急预案，并报本级人民政府批准。 -/
def norm_53c41b5a7915_44 : Norm := ⟨"城市供水节水主管部门", "制定城市供水应急预案，并报本级人民政府批准", .require⟩
theorem cases_53c41b5a7915_44 : Cases norm_53c41b5a7915_44 .aligned .opposed := obligation _ _

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
-/
/- 原文节选　第六条　城市园林绿化主管部门应当开展并组织、指导城市园林绿化科学研究和成果转化，每年制定计划增加优质植物品种，推广先进技术和材料，加强生物多样性保护，提高城市园林绿化水平。 -/
def norm_11d468cecb90_6 : Norm := ⟨"城市园林绿化主管部门", "开展并组织、指导城市园林绿化科学研究和成果转化，每年制定计划增加优质植物品种，推广先进技术和材料，加强生物多样性保护，提高城市园林绿化水平", .require⟩
theorem cases_11d468cecb90_6 : Cases norm_11d468cecb90_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　城市园林绿化主管部门应当研究制定产业政策，编制城市苗圃产业发展规划，组织指导园林绿化苗木生产。 -/
def norm_11d468cecb90_7 : Norm := ⟨"城市园林绿化主管部门", "研究制定产业政策，编制城市苗圃产业发展规划，组织指导园林绿化苗木生产", .require⟩
theorem cases_11d468cecb90_7 : Cases norm_11d468cecb90_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　城市园林绿化主管部门应当依据批准的国土空间规划、城市绿化规划编制城市绿地系统规划。 -/
def norm_11d468cecb90_10 : Norm := ⟨"城市园林绿化主管部门", "依据批准的国土空间规划、城市绿化规划编制城市绿地系统规划", .require⟩
theorem cases_11d468cecb90_10 : Cases norm_11d468cecb90_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市城市园林绿化主管部门应当会同市规划自然资源部门确定永久保护绿地，向社会公布，并在永久保护绿地的显著位置设立告示牌。 -/
def norm_11d468cecb90_13 : Norm := ⟨"市城市园林绿化主管部门", "会同市规划自然资源部门确定永久保护绿地，向社会公布，并在永久保护绿地的显著位置设立告示牌", .require⟩
theorem cases_11d468cecb90_13 : Cases norm_11d468cecb90_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　规划自然资源部门应当将本条例规定的绿地率、绿化空间控制要求等内容纳入国土空间详细规划，作为确定规划条件的依据。 -/
def norm_11d468cecb90_17 : Norm := ⟨"规划自然资源部门", "将本条例规定的绿地率、绿化空间控制要求等内容纳入国土空间详细规划，作为确定规划条件的依据", .require⟩
theorem cases_11d468cecb90_17 : Cases norm_11d468cecb90_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市园林绿化主管部门应当加强对本行政区域内城市园林绿化工程地形整理、苗木栽植、种植土壤等质量安全监督管理，建立工程质量安全监管机制。 -/
def norm_11d468cecb90_27 : Norm := ⟨"城市园林绿化主管部门", "加强对本行政区域内城市园林绿化工程地形整理、苗木栽植、种植土壤等质量安全监督管理，建立工程质量安全监管机制", .require⟩
theorem cases_11d468cecb90_27 : Cases norm_11d468cecb90_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市园林绿化主管部门应当对城市园林绿地的养护管理给予技术指导。 -/
def norm_11d468cecb90_29 : Norm := ⟨"城市园林绿化主管部门", "对城市园林绿地的养护管理给予技术指导", .require⟩
theorem cases_11d468cecb90_29 : Cases norm_11d468cecb90_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市园林绿化主管部门应当对古树名木进行调查、鉴定、定级、登记、编号，建立档案，设立标志。 -/
def norm_11d468cecb90_37 : Norm := ⟨"城市园林绿化主管部门", "对古树名木进行调查、鉴定、定级、登记、编号，建立档案，设立标志", .require⟩
theorem cases_11d468cecb90_37 : Cases norm_11d468cecb90_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　城市园林绿化主管部门应当加强地方园林特色传统技艺的保护和传承工作，鼓励创新和推广地方传统园林技艺。 -/
def norm_11d468cecb90_39 : Norm := ⟨"城市园林绿化主管部门", "加强地方园林特色传统技艺的保护和传承工作，鼓励创新和推广地方传统园林技艺", .require⟩
theorem cases_11d468cecb90_39 : Cases norm_11d468cecb90_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　城市园林绿化主管部门应当按照有关规定，根据职责加强对城市园林绿地的土壤监测。 -/
def norm_11d468cecb90_43 : Norm := ⟨"城市园林绿化主管部门", "按照有关规定，根据职责加强对城市园林绿地的土壤监测", .require⟩
theorem cases_11d468cecb90_43 : Cases norm_11d468cecb90_43 .aligned .opposed := obligation _ _

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
-/
/- 原文节选　第十五条　房地产开发企业应当按照土地使用权出让合同约定的土地用途、动工开发期限进行项目开发建设。 -/
def norm_3f74a22250d8_15 : Norm := ⟨"房地产开发企业", "按照土地使用权出让合同约定的土地用途、动工开发期限进行项目开发建设", .require⟩
theorem cases_3f74a22250d8_15 : Cases norm_3f74a22250d8_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　房地产开发企业应当按照开发建设方案对开发项目配套设施的建设内容、建设期限、产权界定、移交使用等事项作出书面承诺，并在办理预售许可手续之前填写房地产开发项目配套设施建设承诺书，自预售当日起在销售现场显著位置张贴公示。 -/
def norm_3f74a22250d8_17 : Norm := ⟨"房地产开发企业", "按照开发建设方案对开发项目配套设施的建设内容、建设期限、产权界定、移交使用等事项作出书面承诺，并在办理预售许可手续之前填写房地产开发项目配套设施建设承诺书，自预售当日起在销售现场显著位置张贴公示", .require⟩
theorem cases_3f74a22250d8_17 : Cases norm_3f74a22250d8_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市住房城乡建设主管部门应当建立房地产开发企业信用档案，并会同相关管理部门建立房地产开发行业信用管理和服务网络平台，构建房地产开发行业信用体系。 -/
def norm_3f74a22250d8_30 : Norm := ⟨"市住房城乡建设主管部门", "建立房地产开发企业信用档案，并会同相关管理部门建立房地产开发行业信用管理和服务网络平台，构建房地产开发行业信用体系", .require⟩
theorem cases_3f74a22250d8_30 : Cases norm_3f74a22250d8_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　房地产开发企业应当如实填报企业信用信息资料和统计报表资料。 -/
def norm_3f74a22250d8_32 : Norm := ⟨"房地产开发企业", "如实填报企业信用信息资料和统计报表资料", .require⟩
theorem cases_3f74a22250d8_32 : Cases norm_3f74a22250d8_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　住房城乡建设主管部门应当依据房地产开发企业信用档案进行企业信用状况综合评价，并将评价情况向社会公布。 -/
def norm_3f74a22250d8_33 : Norm := ⟨"住房城乡建设主管部门", "依据房地产开发企业信用档案进行企业信用状况综合评价，并将评价情况向社会公布", .require⟩
theorem cases_3f74a22250d8_33 : Cases norm_3f74a22250d8_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　相关管理部门应当根据企业信用状况建立惩戒机制。 -/
def norm_3f74a22250d8_34 : Norm := ⟨"相关管理部门", "根据企业信用状况建立惩戒机制", .require⟩
theorem cases_3f74a22250d8_34 : Cases norm_3f74a22250d8_34 .aligned .opposed := obligation _ _

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
-/
/- 原文节选　第七条　管线行业主管部门应当会同相关部门，根据国土空间总体规划和行业发展规划，组织管线权属、管理单位编制各行业城市管线专项规划，报规划自然资源主管部门综合平衡。 -/
def norm_7b5d1b11c9b6_7 : Norm := ⟨"管线行业主管部门", "会同相关部门，根据国土空间总体规划和行业发展规划，组织管线权属、管理单位编制各行业城市管线专项规划，报规划自然资源主管部门综合平衡", .require⟩
theorem cases_7b5d1b11c9b6_7 : Cases norm_7b5d1b11c9b6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　管线行业主管部门应当根据管线专项规划和相关详细规划、城市道路年度建设计划，组织编制本行业城市管线年度建设计划，并报城市管线综合管理部门。 -/
def norm_7b5d1b11c9b6_10 : Norm := ⟨"管线行业主管部门", "根据管线专项规划和相关详细规划、城市道路年度建设计划，组织编制本行业城市管线年度建设计划，并报城市管线综合管理部门", .require⟩
theorem cases_7b5d1b11c9b6_10 : Cases norm_7b5d1b11c9b6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　建设单位应当通过查询城市数字管线应用系统、有关档案资料等方式，依法开展管线调查，对拟建范围内地下管线进行详查，探明地下管线现状，向工程设计、施工单位提供真实、准确、完整的地下管线现状资料。 -/
def norm_7b5d1b11c9b6_12 : Norm := ⟨"建设单位", "通过查询城市数字管线应用系统、有关档案资料等方式，依法开展管线调查，对拟建范围内地下管线进行详查，探明地下管线现状，向工程设计、施工单位提供真实、准确、完整的地下管线现状资料", .require⟩
theorem cases_7b5d1b11c9b6_12 : Cases norm_7b5d1b11c9b6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　建设单位应当根据建设项目所在区域的管线实际情况，组织施工单位和相关管线权属、管理单位进行现场技术资料交底，会签管线现状总平面图，并形成交底记录。 -/
def norm_7b5d1b11c9b6_14 : Norm := ⟨"建设单位", "根据建设项目所在区域的管线实际情况，组织施工单位和相关管线权属、管理单位进行现场技术资料交底，会签管线现状总平面图，并形成交底记录", .require⟩
theorem cases_7b5d1b11c9b6_14 : Cases norm_7b5d1b11c9b6_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　规划自然资源主管部门应当依法对管线建设工程是否符合规划条件予以核实。 -/
def norm_7b5d1b11c9b6_19 : Norm := ⟨"规划自然资源主管部门", "依法对管线建设工程是否符合规划条件予以核实", .require⟩
theorem cases_7b5d1b11c9b6_19 : Cases norm_7b5d1b11c9b6_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　住房城乡建设主管部门应当会同规划自然资源等相关部门组织编制综合管廊专项规划，按照法定程序报批后纳入国土空间规划管控。 -/
def norm_7b5d1b11c9b6_31 : Norm := ⟨"住房城乡建设主管部门", "会同规划自然资源等相关部门组织编制综合管廊专项规划，按照法定程序报批后纳入国土空间规划管控", .require⟩
theorem cases_7b5d1b11c9b6_31 : Cases norm_7b5d1b11c9b6_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　住房城乡建设主管部门应当结合综合管廊专项规划、城市道路年度建设计划和城市管线年度建设计划等，组织编制综合管廊年度建设计划，并及时告知管线行业主管部门和规划自然资源主管部门。 -/
def norm_7b5d1b11c9b6_32 : Norm := ⟨"住房城乡建设主管部门", "结合综合管廊专项规划、城市道路年度建设计划和城市管线年度建设计划等，组织编制综合管廊年度建设计划，并及时告知管线行业主管部门和规划自然资源主管部门", .require⟩
theorem cases_7b5d1b11c9b6_32 : Cases norm_7b5d1b11c9b6_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　规划自然资源主管部门应当依法有序开展综合管廊所涉建设用地使用权以及建筑物、构筑物所有权等不动产登记工作。 -/
def norm_7b5d1b11c9b6_34 : Norm := ⟨"规划自然资源主管部门", "依法有序开展综合管廊所涉建设用地使用权以及建筑物、构筑物所有权等不动产登记工作", .require⟩
theorem cases_7b5d1b11c9b6_34 : Cases norm_7b5d1b11c9b6_34 .aligned .opposed := obligation _ _

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
-/
/- 原文节选　第五条　房地产行业组织应当加强行业自律、规范行业行为、制定行业标准、培训从业人员，提高房地产行业服务水平，促进行业健康发展。 -/
def norm_5ac1555f3637_5 : Norm := ⟨"房地产行业组织", "加强行业自律、规范行业行为、制定行业标准、培训从业人员，提高房地产行业服务水平，促进行业健康发展", .require⟩
theorem cases_5ac1555f3637_5 : Cases norm_5ac1555f3637_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　房地产转让当事人应当向房屋所在地房地产交易管理机构申请登记并如实申报成交价格，按照国家及本市的规定缴纳税费。 -/
def norm_5ac1555f3637_8 : Norm := ⟨"房地产转让当事人", "向房屋所在地房地产交易管理机构申请登记并如实申报成交价格，按照国家及本市的规定缴纳税费", .require⟩
theorem cases_5ac1555f3637_8 : Cases norm_5ac1555f3637_8 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　物业服务企业应当配合住房城乡建设等部门对出租房屋的管理。 -/
def norm_5ac1555f3637_41 : Norm := ⟨"物业服务企业", "配合住房城乡建设等部门对出租房屋的管理", .require⟩
theorem cases_5ac1555f3637_41 : Cases norm_5ac1555f3637_41 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　住房城乡建设主管部门应当建立举报投诉制度。 -/
def norm_5ac1555f3637_52 : Norm := ⟨"住房城乡建设主管部门", "建立举报投诉制度", .require⟩
theorem cases_5ac1555f3637_52 : Cases norm_5ac1555f3637_52 .aligned .opposed := obligation _ _

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
-/
/- 原文节选　第三十六条　司法行政部门应当加强对基层法律服务所的业务指导、监督，并对其遵守法律、法规、规章、执业规范等进行年度考核。 -/
def norm_6ddbca4bca15_36 : Norm := ⟨"司法行政部门", "加强对基层法律服务所的业务指导、监督，并对其遵守法律、法规、规章、执业规范等进行年度考核", .require⟩
theorem cases_6ddbca4bca15_36 : Cases norm_6ddbca4bca15_36 .aligned .opposed := obligation _ _

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
-/
/- 原文节选　第八条　公民应当增强大气环境保护意识，采取文明、低碳、节俭的生活方式，自觉履行大气环境保护义务。 -/
def norm_01c5111672d9_8 : Norm := ⟨"公民", "增强大气环境保护意识，采取文明、低碳、节俭的生活方式，自觉履行大气环境保护义务", .require⟩
theorem cases_01c5111672d9_8 : Cases norm_01c5111672d9_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　实行排污许可管理的企业事业单位和其他生产经营者应当按照规定向社会公开污染物排放种类、排放浓度和排放量，以及污染防治设施的建设运行情况、自行监测数据等污染物排放信息，接受社会监督。 -/
def norm_01c5111672d9_20 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照规定向社会公开污染物排放种类、排放浓度和排放量，以及污染防治设施的建设运行情况、自行监测数据等污染物排放信息，接受社会监督", .require⟩
theorem cases_01c5111672d9_20 : Cases norm_01c5111672d9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市生态环境主管部门应当建立大气环境质量和大气污染源监测网络，组织开展大气环境质量和大气污染源监测，及时发布大气环境质量相关信息。 -/
def norm_01c5111672d9_21 : Norm := ⟨"市生态环境主管部门", "建立大气环境质量和大气污染源监测网络，组织开展大气环境质量和大气污染源监测，及时发布大气环境质量相关信息", .require⟩
theorem cases_01c5111672d9_21 : Cases norm_01c5111672d9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　有发生大气污染事故可能性的企业事业单位和其他生产经营者应当按照规定编制突发生态环境事件应急预案，报当地生态环境主管部门和有关部门备案。 -/
def norm_01c5111672d9_25 : Norm := ⟨"有发生大气污染事故可能性的企业事业单位和其他生产经营者", "按照规定编制突发生态环境事件应急预案，报当地生态环境主管部门和有关部门备案", .require⟩
theorem cases_01c5111672d9_25 : Cases norm_01c5111672d9_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　任何单位和个人不得生产、销售或者进口不符合大气污染物排放标准的机动车船、非道路移动机械及其发动机。 -/
def norm_01c5111672d9_36 : Norm := ⟨"任何单位和个人", "生产、销售或者进口不符合大气污染物排放标准的机动车船、非道路移动机械及其发动机", .forbid⟩
theorem cases_01c5111672d9_36 : Cases norm_01c5111672d9_36 .opposed .aligned := prohibition _ _

/- 原文节选　第四十四条　生态环境主管部门应当将机动车排放定期检验、道路抽检或者遥感监测发现的排放不达标的重点车型纳入机动车重点监控名单，公安、交通等部门按照各自职责进行监督管理。 -/
def norm_01c5111672d9_44 : Norm := ⟨"生态环境主管部门", "将机动车排放定期检验、道路抽检或者遥感监测发现的排放不达标的重点车型纳入机动车重点监控名单，公安、交通等部门按照各自职责进行监督管理", .require⟩
theorem cases_01c5111672d9_44 : Cases norm_01c5111672d9_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市城市管理部门应当按照有关规定制定道路清扫冲洗保洁标准。 -/
def norm_01c5111672d9_52 : Norm := ⟨"市城市管理部门", "按照有关规定制定道路清扫冲洗保洁标准", .require⟩
theorem cases_01c5111672d9_52 : Cases norm_01c5111672d9_52 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　农业农村部门应当指导农业生产经营者科学处置秸秆、落叶等产生烟尘污染的物质，鼓励农业生产经营者和有关企业采用先进或者适用技术，对秸秆、落叶等进行综合利用，开发利用沼气等生物质能源。 -/
def norm_01c5111672d9_64 : Norm := ⟨"农业农村部门", "指导农业生产经营者科学处置秸秆、落叶等产生烟尘污染的物质，鼓励农业生产经营者和有关企业采用先进或者适用技术，对秸秆、落叶等进行综合利用，开发利用沼气等生物质能源", .require⟩
theorem cases_01c5111672d9_64 : Cases norm_01c5111672d9_64 .aligned .opposed := obligation _ _

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
-/
/- 原文节选　第六条　市级行政执法部门应当按照有关规定编制、调整本行业领域内覆盖市、区县（自治县）、乡镇（街道）三级的行政执法事项清单。 -/
def norm_e4b13ef22c8d_6 : Norm := ⟨"市级行政执法部门", "按照有关规定编制、调整本行业领域内覆盖市、区县（自治县）、乡镇（街道）三级的行政执法事项清单", .require⟩
theorem cases_e4b13ef22c8d_6 : Cases norm_e4b13ef22c8d_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市司法行政部门应当审核各行业领域的行政执法事项清单，汇总形成本市行政执法事项总清单，并分类形成综合行政执法事项清单和部门行政执法事项清单。 -/
def norm_e4b13ef22c8d_7 : Norm := ⟨"市司法行政部门", "审核各行业领域的行政执法事项清单，汇总形成本市行政执法事项总清单，并分类形成综合行政执法事项清单和部门行政执法事项清单", .require⟩
theorem cases_e4b13ef22c8d_7 : Cases norm_e4b13ef22c8d_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市司法行政部门应当会同市级行政执法部门、区县（自治县）人民政府定期对行政执法事项运行效能开展评估。 -/
def norm_e4b13ef22c8d_8 : Norm := ⟨"市司法行政部门", "会同市级行政执法部门、区县（自治县）人民政府定期对行政执法事项运行效能开展评估", .require⟩
theorem cases_e4b13ef22c8d_8 : Cases norm_e4b13ef22c8d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　行政执法机关应当建立健全跨部门、跨区域、跨层级的行政执法协同工作机制，完善联合监管、联合执法、执法协助等工作，共享监督管理、行政处罚、专项整治等信息，推进违法线索、证据材料、执法标准、处理结果的互通、互认。 -/
def norm_e4b13ef22c8d_10 : Norm := ⟨"行政执法机关", "建立健全跨部门、跨区域、跨层级的行政执法协同工作机制，完善联合监管、联合执法、执法协助等工作，共享监督管理、行政处罚、专项整治等信息，推进违法线索、证据材料、执法标准、处理结果的互通、互认", .require⟩
theorem cases_e4b13ef22c8d_10 : Cases norm_e4b13ef22c8d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市级行政执法部门应当落实行业监管主体责任，制定并公开行业监管规则和监管标准，重点明确行业监管的对象、内容、方法、频次等要求，增强行业监管的稳定性、可预期性。 -/
def norm_e4b13ef22c8d_15 : Norm := ⟨"市级行政执法部门", "落实行业监管主体责任，制定并公开行业监管规则和监管标准，重点明确行业监管的对象、内容、方法、频次等要求，增强行业监管的稳定性、可预期性", .require⟩
theorem cases_e4b13ef22c8d_15 : Cases norm_e4b13ef22c8d_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　行政执法人员应当依法取得行政执法资格，并参加执法培训。 -/
def norm_e4b13ef22c8d_20 : Norm := ⟨"行政执法人员", "依法取得行政执法资格，并参加执法培训", .require⟩
theorem cases_e4b13ef22c8d_20 : Cases norm_e4b13ef22c8d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　行政执法机关应当向社会公开其职责范围、执法依据、执法程序、投诉举报渠道等事项，加强与企业、行业协会商会、新闻媒体和社会公众的交流互动，接受社会监督。 -/
def norm_e4b13ef22c8d_23 : Norm := ⟨"行政执法机关", "向社会公开其职责范围、执法依据、执法程序、投诉举报渠道等事项，加强与企业、行业协会商会、新闻媒体和社会公众的交流互动，接受社会监督", .require⟩
theorem cases_e4b13ef22c8d_23 : Cases norm_e4b13ef22c8d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　司法行政部门应当加强对行政执法活动的指导监督，发挥行政执法协调监督对行政执法工作的统筹协调、规范管理、指导监督、激励保障作用。 -/
def norm_e4b13ef22c8d_24 : Norm := ⟨"司法行政部门", "加强对行政执法活动的指导监督，发挥行政执法协调监督对行政执法工作的统筹协调、规范管理、指导监督、激励保障作用", .require⟩
theorem cases_e4b13ef22c8d_24 : Cases norm_e4b13ef22c8d_24 .aligned .opposed := obligation _ _

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
-/
/- 原文节选　第四条　市人民政府应当加强对大足石刻保护工作的领导。 -/
def norm_b84bd87824c1_4 : Norm := ⟨"市人民政府", "加强对大足石刻保护工作的领导", .require⟩
theorem cases_b84bd87824c1_4 : Cases norm_b84bd87824c1_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　大足石刻保护管理机构应当依据大足石刻保护规划，制定大足石刻年度保养、修缮计划以及自然灾害和突发事件的预防、处置方案，并报市文物行政部门备案。 -/
def norm_b84bd87824c1_8 : Norm := ⟨"大足石刻保护管理机构", "依据大足石刻保护规划，制定大足石刻年度保养、修缮计划以及自然灾害和突发事件的预防、处置方案，并报市文物行政部门备案", .require⟩
theorem cases_b84bd87824c1_8 : Cases norm_b84bd87824c1_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当根据世界文化遗产和全国重点文物保护单位的保护要求划定并公布大足石刻保护范围和建设控制地带，设置世界文化遗产和全国重点文物保护单位保护标志、保护范围和建设控制地带界碑界桩。 -/
def norm_b84bd87824c1_9 : Norm := ⟨"市人民政府", "根据世界文化遗产和全国重点文物保护单位的保护要求划定并公布大足石刻保护范围和建设控制地带，设置世界文化遗产和全国重点文物保护单位保护标志、保护范围和建设控制地带界碑界桩", .require⟩
theorem cases_b84bd87824c1_9 : Cases norm_b84bd87824c1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　大足石刻保护管理机构应当对大足石刻保护范围内的林木植被、山形水系等生态系统信息进行记录，并采取有效措施保持良好生态系统。 -/
def norm_b84bd87824c1_12 : Norm := ⟨"大足石刻保护管理机构", "对大足石刻保护范围内的林木植被、山形水系等生态系统信息进行记录，并采取有效措施保持良好生态系统", .require⟩
theorem cases_b84bd87824c1_12 : Cases norm_b84bd87824c1_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　大足石刻保护管理机构应当加强对大足石刻的除尘、龛檐维护、生物病害清除等日常保养维护。 -/
def norm_b84bd87824c1_15 : Norm := ⟨"大足石刻保护管理机构", "加强对大足石刻的除尘、龛檐维护、生物病害清除等日常保养维护", .require⟩
theorem cases_b84bd87824c1_15 : Cases norm_b84bd87824c1_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　大足石刻保护管理机构应当建立大足石刻监测制度，配备监测专业人员和设施设备，对影响大足石刻保护的各种因素进行监测，并建立监测日志。 -/
def norm_b84bd87824c1_16 : Norm := ⟨"大足石刻保护管理机构", "建立大足石刻监测制度，配备监测专业人员和设施设备，对影响大足石刻保护的各种因素进行监测，并建立监测日志", .require⟩
theorem cases_b84bd87824c1_16 : Cases norm_b84bd87824c1_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　大足石刻保护管理机构应当建立健全安全防护和消防管理制度，配备防火、防盗、防雷的器材和设施，并对相关人员进行培训。 -/
def norm_b84bd87824c1_17 : Norm := ⟨"大足石刻保护管理机构", "建立健全安全防护和消防管理制度，配备防火、防盗、防雷的器材和设施，并对相关人员进行培训", .require⟩
theorem cases_b84bd87824c1_17 : Cases norm_b84bd87824c1_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　大足石刻保护管理机构应当加强同有关科研单位和组织的交流与合作，开展石刻风化、渗水、裂隙治理和病虫害防治等项目的科学研究和应用。 -/
def norm_b84bd87824c1_21 : Norm := ⟨"大足石刻保护管理机构", "加强同有关科研单位和组织的交流与合作，开展石刻风化、渗水、裂隙治理和病虫害防治等项目的科学研究和应用", .require⟩
theorem cases_b84bd87824c1_21 : Cases norm_b84bd87824c1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　大足石刻保护管理机构应当对在大足石刻保护范围和建设控制地带内的商业业态、经营服务网点统一规划，使店铺招牌、门面装修等与大足石刻整体风貌相协调。 -/
def norm_b84bd87824c1_26 : Norm := ⟨"大足石刻保护管理机构", "对在大足石刻保护范围和建设控制地带内的商业业态、经营服务网点统一规划，使店铺招牌、门面装修等与大足石刻整体风貌相协调", .require⟩
theorem cases_b84bd87824c1_26 : Cases norm_b84bd87824c1_26 .aligned .opposed := obligation _ _

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
-/
/- 原文节选　第五条　天然气经营企业应当依法经营、安全运营、注重民生、公平竞争、诚实守信，提升服务质量，接受相关部门和社会公众的监督。 -/
def norm_bb459f0b56b4_5 : Norm := ⟨"天然气经营企业", "依法经营、安全运营、注重民生、公平竞争、诚实守信，提升服务质量，接受相关部门和社会公众的监督", .require⟩
theorem cases_bb459f0b56b4_5 : Cases norm_bb459f0b56b4_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　天然气管理部门和天然气经营企业应当定期开展天然气安全宣传教育，普及天然气安全知识，提高天然气用户安全用气意识。 -/
def norm_bb459f0b56b4_6 : Norm := ⟨"天然气管理部门和天然气经营企业", "定期开展天然气安全宣传教育，普及天然气安全知识，提高天然气用户安全用气意识", .require⟩
theorem cases_bb459f0b56b4_6 : Cases norm_bb459f0b56b4_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　天然气行业协会应当根据法律法规和章程规定，加强行业自律管理，制定行业行为准则和服务规范，提供行业信息、咨询、培训等服务，促进天然气经营企业提高安全、技术和服务管理水平。 -/
def norm_bb459f0b56b4_8 : Norm := ⟨"天然气行业协会", "根据法律法规和章程规定，加强行业自律管理，制定行业行为准则和服务规范，提供行业信息、咨询、培训等服务，促进天然气经营企业提高安全、技术和服务管理水平", .require⟩
theorem cases_bb459f0b56b4_8 : Cases norm_bb459f0b56b4_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　天然气经营企业应当向天然气用户持续、稳定、安全供应符合国家质量标准的天然气，指导天然气用户安全用气、节约用气，并对天然气设施定期进行安全检查。 -/
def norm_bb459f0b56b4_26 : Norm := ⟨"天然气经营企业", "向天然气用户持续、稳定、安全供应符合国家质量标准的天然气，指导天然气用户安全用气、节约用气，并对天然气设施定期进行安全检查", .require⟩
theorem cases_bb459f0b56b4_26 : Cases norm_bb459f0b56b4_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　天然气经营企业应当按照国家《燃气服务导则》提供诚信、文明、规范的服务，提升服务意识，提高服务质量。 -/
def norm_bb459f0b56b4_29 : Norm := ⟨"天然气经营企业", "按照国家《燃气服务导则》提供诚信、文明、规范的服务，提升服务意识，提高服务质量", .require⟩
theorem cases_bb459f0b56b4_29 : Cases norm_bb459f0b56b4_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　天然气管理部门应当根据国家《燃气服务导则》要求，定期对天然气经营企业的服务质量进行考核，并将考核结果作为缩短特许经营期限、终止特许经营协议的重要依据。 -/
def norm_bb459f0b56b4_30 : Norm := ⟨"天然气管理部门", "根据国家《燃气服务导则》要求，定期对天然气经营企业的服务质量进行考核，并将考核结果作为缩短特许经营期限、终止特许经营协议的重要依据", .require⟩
theorem cases_bb459f0b56b4_30 : Cases norm_bb459f0b56b4_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　管道天然气经营企业应当与天然气用户签订供用气合同，并建立用户档案。 -/
def norm_bb459f0b56b4_31 : Norm := ⟨"管道天然气经营企业", "与天然气用户签订供用气合同，并建立用户档案", .require⟩
theorem cases_bb459f0b56b4_31 : Cases norm_bb459f0b56b4_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　管道天然气经营企业应当每两年为天然气居民用户免费提供至少一次入户安全检查，并建立安全检查档案。 -/
def norm_bb459f0b56b4_33 : Norm := ⟨"管道天然气经营企业", "每两年为天然气居民用户免费提供至少一次入户安全检查，并建立安全检查档案", .require⟩
theorem cases_bb459f0b56b4_33 : Cases norm_bb459f0b56b4_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　天然气经营企业应当向天然气管理部门报送天然气管网设施现状图、储气设施基本情况和月度经营信息、年度报告。 -/
def norm_bb459f0b56b4_35 : Norm := ⟨"天然气经营企业", "向天然气管理部门报送天然气管网设施现状图、储气设施基本情况和月度经营信息、年度报告", .require⟩
theorem cases_bb459f0b56b4_35 : Cases norm_bb459f0b56b4_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　天然气经营企业应当对责任范围内的天然气设施进行定期巡查、检测、维修和维护等，确保安全运行。 -/
def norm_bb459f0b56b4_45 : Norm := ⟨"天然气经营企业", "对责任范围内的天然气设施进行定期巡查、检测、维修和维护等，确保安全运行", .require⟩
theorem cases_bb459f0b56b4_45 : Cases norm_bb459f0b56b4_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　天然气管理部门应当会同城乡规划等有关部门按照国家有关标准和规定划定天然气设施保护范围，并向社会公布。 -/
def norm_bb459f0b56b4_46 : Norm := ⟨"天然气管理部门", "会同城乡规划等有关部门按照国家有关标准和规定划定天然气设施保护范围，并向社会公布", .require⟩
theorem cases_bb459f0b56b4_46 : Cases norm_bb459f0b56b4_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　天然气经营企业应当履行安全生产主体责任，建立健全安全生产责任制，制定天然气安全评估和风险管理体系，实行安全生产规范化管理，采取措施及时消除安全隐患。 -/
def norm_bb459f0b56b4_50 : Norm := ⟨"天然气经营企业", "履行安全生产主体责任，建立健全安全生产责任制，制定天然气安全评估和风险管理体系，实行安全生产规范化管理，采取措施及时消除安全隐患", .require⟩
theorem cases_bb459f0b56b4_50 : Cases norm_bb459f0b56b4_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　天然气管理部门应当会同有关部门制定天然气安全事故应急预案。 -/
def norm_bb459f0b56b4_52 : Norm := ⟨"天然气管理部门", "会同有关部门制定天然气安全事故应急预案", .require⟩
theorem cases_bb459f0b56b4_52 : Cases norm_bb459f0b56b4_52 .aligned .opposed := obligation _ _

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
-/
/- 原文节选　第六条　失业保险经办机构应当建立健全内部审计制度，每年至少向社会公布一次失业保险基金收支情况。 -/
def norm_e06597f54209_6 : Norm := ⟨"失业保险经办机构", "建立健全内部审计制度，每年至少向社会公布一次失业保险基金收支情况", .require⟩
theorem cases_e06597f54209_6 : Cases norm_e06597f54209_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　单位必须按规定向失业保险经办机构办理单位和职工失业保险登记，申报缴纳失业保险费基数。 -/
def norm_e06597f54209_8 : Norm := ⟨"单位", "按规定向失业保险经办机构办理单位和职工失业保险登记，申报缴纳失业保险费基数", .require⟩
theorem cases_e06597f54209_8 : Cases norm_e06597f54209_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　单位及职工应当以货币形式按月全额缴纳失业保险费。 -/
def norm_e06597f54209_11 : Norm := ⟨"单位及职工", "以货币形式按月全额缴纳失业保险费", .require⟩
theorem cases_e06597f54209_11 : Cases norm_e06597f54209_11 .aligned .opposed := obligation _ _

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
-/
/- 原文节选　第十六条　各级人民政府应当重视和帮助文化、教育、科研部门发展妇女的文化、教育事业和科研事业，提高妇女的自身素质。 -/
def norm_9d665c54bbbc_16 : Norm := ⟨"各级人民政府", "重视和帮助文化、教育、科研部门发展妇女的文化、教育事业和科研事业，提高妇女的自身素质", .require⟩
theorem cases_9d665c54bbbc_16 : Cases norm_9d665c54bbbc_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当加强妇女文化教育事业，督促有关部门将扫除妇女文盲、半文盲的工作纳入成人教育总体规划，制定年度实施计划，为女性文盲、半文盲脱盲创造条件。 -/
def norm_9d665c54bbbc_18 : Norm := ⟨"各级人民政府", "加强妇女文化教育事业，督促有关部门将扫除妇女文盲、半文盲的工作纳入成人教育总体规划，制定年度实施计划，为女性文盲、半文盲脱盲创造条件", .require⟩
theorem cases_9d665c54bbbc_18 : Cases norm_9d665c54bbbc_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当保障贫困女性少年儿童接受义务教育。 -/
def norm_9d665c54bbbc_22 : Norm := ⟨"各级人民政府", "保障贫困女性少年儿童接受义务教育", .require⟩
theorem cases_9d665c54bbbc_22 : Cases norm_9d665c54bbbc_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　学校应当加强男女平等教育。 -/
def norm_9d665c54bbbc_23 : Norm := ⟨"学校", "加强男女平等教育", .require⟩
theorem cases_9d665c54bbbc_23 : Cases norm_9d665c54bbbc_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当保障妇女享有平等的就业机会。 -/
def norm_9d665c54bbbc_24 : Norm := ⟨"各级人民政府", "保障妇女享有平等的就业机会", .require⟩
theorem cases_9d665c54bbbc_24 : Cases norm_9d665c54bbbc_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　用人单位应当严格遵守和执行国家在劳动保障、劳动保险、生育保险、劳动保护和妇女保健等方面的规定，不断改善劳动环境和劳动条件。 -/
def norm_9d665c54bbbc_25 : Norm := ⟨"用人单位", "严格遵守和执行国家在劳动保障、劳动保险、生育保险、劳动保护和妇女保健等方面的规定，不断改善劳动环境和劳动条件", .require⟩
theorem cases_9d665c54bbbc_25 : Cases norm_9d665c54bbbc_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当采取措施保障妇女享有社会保险、社会救助、社会福利和卫生保健等权益。 -/
def norm_9d665c54bbbc_30 : Norm := ⟨"各级人民政府", "采取措施保障妇女享有社会保险、社会救助、社会福利和卫生保健等权益", .require⟩
theorem cases_9d665c54bbbc_30 : Cases norm_9d665c54bbbc_30 .aligned .opposed := obligation _ _

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
-/
/- 原文节选　第九条　生产经营单位应当执行保障安全生产的国家标准或者行业标准，实现安全管理、操作行为、设备设施和作业环境的标准化。 -/
def norm_a76a38920ba6_9 : Norm := ⟨"生产经营单位", "执行保障安全生产的国家标准或者行业标准，实现安全管理、操作行为、设备设施和作业环境的标准化", .require⟩
theorem cases_a76a38920ba6_9 : Cases norm_a76a38920ba6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市级负有安全生产监督管理职责的部门应当加强安全生产数字化建设，推进有关安全生产信息系统建设，加强数据共享和业务协同，提升安全生产监督管理的数字化水平。 -/
def norm_a76a38920ba6_10 : Norm := ⟨"市级负有安全生产监督管理职责的部门", "加强安全生产数字化建设，推进有关安全生产信息系统建设，加强数据共享和业务协同，提升安全生产监督管理的数字化水平", .require⟩
theorem cases_a76a38920ba6_10 : Cases norm_a76a38920ba6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府及有关部门应当采取多种形式普及安全生产法律法规和安全生产知识，开展安全生产宣传教育，增强全社会的安全生产意识，提高事故预防和自救互救能力。 -/
def norm_a76a38920ba6_12 : Norm := ⟨"各级人民政府及有关部门", "采取多种形式普及安全生产法律法规和安全生产知识，开展安全生产宣传教育，增强全社会的安全生产意识，提高事故预防和自救互救能力", .require⟩
theorem cases_a76a38920ba6_12 : Cases norm_a76a38920ba6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　有关协会组织应当加强行业自律，为生产经营单位提供安全生产信息咨询、技术交流等服务，促进生产经营单位加强安全生产管理，提升行业安全生产水平。 -/
def norm_a76a38920ba6_13 : Norm := ⟨"有关协会组织", "加强行业自律，为生产经营单位提供安全生产信息咨询、技术交流等服务，促进生产经营单位加强安全生产管理，提升行业安全生产水平", .require⟩
theorem cases_a76a38920ba6_13 : Cases norm_a76a38920ba6_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　生产经营单位应当运用岗位风险清单、职责清单、操作卡、应急处置卡等，标明主要危险因素、岗位职责、可能引发生产安全事故类型、事故后果、应急措施等内容，明确直接从事生产作业活动的一线岗位从业人员安全生产责任。 -/
def norm_a76a38920ba6_22 : Norm := ⟨"生产经营单位", "运用岗位风险清单、职责清单、操作卡、应急处置卡等，标明主要危险因素、岗位职责、可能引发生产安全事故类型、事故后果、应急措施等内容，明确直接从事生产作业活动的一线岗位从业人员安全生产责任", .require⟩
theorem cases_a76a38920ba6_22 : Cases norm_a76a38920ba6_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　生产经营单位应当依法对从业人员进行安全生产教育和培训，并做好记录和考核。 -/
def norm_a76a38920ba6_23 : Norm := ⟨"生产经营单位", "依法对从业人员进行安全生产教育和培训，并做好记录和考核", .require⟩
theorem cases_a76a38920ba6_23 : Cases norm_a76a38920ba6_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　生产经营单位应当建立安全风险分级管控制度，针对本单位生产工艺、设备、物品、场所、岗位及人员等可能存在安全风险的因素，定期开展风险辨识、评估和分级，并按照安全风险分级明确风险管控层级、责任人和管控措施。 -/
def norm_a76a38920ba6_24 : Norm := ⟨"生产经营单位", "建立安全风险分级管控制度，针对本单位生产工艺、设备、物品、场所、岗位及人员等可能存在安全风险的因素，定期开展风险辨识、评估和分级，并按照安全风险分级明确风险管控层级、责任人和管控措施", .require⟩
theorem cases_a76a38920ba6_24 : Cases norm_a76a38920ba6_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　生产经营单位应当建立健全并落实生产安全事故隐患排查治理制度，开展日、周、月定期排查，及时发现并消除事故隐患。 -/
def norm_a76a38920ba6_25 : Norm := ⟨"生产经营单位", "建立健全并落实生产安全事故隐患排查治理制度，开展日、周、月定期排查，及时发现并消除事故隐患", .require⟩
theorem cases_a76a38920ba6_25 : Cases norm_a76a38920ba6_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　物业服务企业应当对物业服务区域的人流干道、游乐健身设施、化粪池、地下车库、充电桩、建筑外墙等重点部位和重要设施开展检查，对装饰装修区域开展巡查。 -/
def norm_a76a38920ba6_33 : Norm := ⟨"物业服务企业", "对物业服务区域的人流干道、游乐健身设施、化粪池、地下车库、充电桩、建筑外墙等重点部位和重要设施开展检查，对装饰装修区域开展巡查", .require⟩
theorem cases_a76a38920ba6_33 : Cases norm_a76a38920ba6_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　生产经营单位不得使用明令淘汰的危及生产安全的工艺、设备。 -/
def norm_a76a38920ba6_36 : Norm := ⟨"生产经营单位", "使用明令淘汰的危及生产安全的工艺、设备", .forbid⟩
theorem cases_a76a38920ba6_36 : Cases norm_a76a38920ba6_36 .opposed .aligned := prohibition _ _

/- 原文节选　第四十一条　生产经营单位应当依法参加工伤保险，为从业人员缴纳保险费。 -/
def norm_a76a38920ba6_41 : Norm := ⟨"生产经营单位", "依法参加工伤保险，为从业人员缴纳保险费", .require⟩
theorem cases_a76a38920ba6_41 : Cases norm_a76a38920ba6_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　负有安全生产监督管理职责的部门应当利用相关安全生产数据，对有关行业、领域定期开展安全风险辨识分析、评估控制，及时发布预警提示信息，开展风险防控信息交流和成果运用，强化综合管控和源头治理。 -/
def norm_a76a38920ba6_45 : Norm := ⟨"负有安全生产监督管理职责的部门", "利用相关安全生产数据，对有关行业、领域定期开展安全风险辨识分析、评估控制，及时发布预警提示信息，开展风险防控信息交流和成果运用，强化综合管控和源头治理", .require⟩
theorem cases_a76a38920ba6_45 : Cases norm_a76a38920ba6_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　负有安全生产监督管理职责的部门应当在重大活动、重要会议、重大节假日等重要节点和重要时段，组织开展专项监督检查。 -/
def norm_a76a38920ba6_48 : Norm := ⟨"负有安全生产监督管理职责的部门", "在重大活动、重要会议、重大节假日等重要节点和重要时段，组织开展专项监督检查", .require⟩
theorem cases_a76a38920ba6_48 : Cases norm_a76a38920ba6_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　学校以及其他教育机构应当结合不同年龄段学生特点，对学生开展各种形式的安全教育，组织师生定期开展应急疏散演练。 -/
def norm_a76a38920ba6_50 : Norm := ⟨"学校以及其他教育机构", "结合不同年龄段学生特点，对学生开展各种形式的安全教育，组织师生定期开展应急疏散演练", .require⟩
theorem cases_a76a38920ba6_50 : Cases norm_a76a38920ba6_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　生产经营单位应当结合事故风险辨识、评估等情况，制定、公布、实施本单位生产安全事故应急救援预案，与所在地区县（自治县）人民政府组织制定的生产安全事故应急救援预案相衔接，并按照有关规定进行备案和定期演练。 -/
def norm_a76a38920ba6_54 : Norm := ⟨"生产经营单位", "结合事故风险辨识、评估等情况，制定、公布、实施本单位生产安全事故应急救援预案，与所在地区县（自治县）人民政府组织制定的生产安全事故应急救援预案相衔接，并按照有关规定进行备案和定期演练", .require⟩
theorem cases_a76a38920ba6_54 : Cases norm_a76a38920ba6_54 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　负有安全生产监督管理职责的部门应当根据生产经营单位安全生产违法行为的事实、性质、情节以及社会危害程度，依法从轻、减轻、免除处罚。 -/
def norm_a76a38920ba6_64 : Norm := ⟨"负有安全生产监督管理职责的部门", "根据生产经营单位安全生产违法行为的事实、性质、情节以及社会危害程度，依法从轻、减轻、免除处罚", .require⟩
theorem cases_a76a38920ba6_64 : Cases norm_a76a38920ba6_64 .aligned .opposed := obligation _ _

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
-/
/- 原文节选　第五条　本市各级人民代表大会代表应当坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督。 -/
def norm_a75e051f3c19_5 : Norm := ⟨"本市各级人民代表大会代表", "坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督", .require⟩
theorem cases_a75e051f3c19_5 : Cases norm_a75e051f3c19_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　本市各级人民代表大会代表应当忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量。 -/
def norm_a75e051f3c19_6 : Norm := ⟨"本市各级人民代表大会代表", "忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量", .require⟩
theorem cases_a75e051f3c19_6 : Cases norm_a75e051f3c19_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　代表应当按时出席本级人民代表大会会议。 -/
def norm_a75e051f3c19_14 : Norm := ⟨"代表", "按时出席本级人民代表大会会议", .require⟩
theorem cases_a75e051f3c19_14 : Cases norm_a75e051f3c19_14 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　一切组织和个人必须尊重代表的权利，支持代表执行代表职务。 -/
def norm_a75e051f3c19_67 : Norm := ⟨"一切组织和个人", "尊重代表的权利，支持代表执行代表职务", .require⟩
theorem cases_a75e051f3c19_67 : Cases norm_a75e051f3c19_67 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　代表应当坚定政治立场，履行政治责任，加强思想作风建设，自觉接受监督，自觉维护代表形象。 -/
def norm_a75e051f3c19_69 : Norm := ⟨"代表", "坚定政治立场，履行政治责任，加强思想作风建设，自觉接受监督，自觉维护代表形象", .require⟩
theorem cases_a75e051f3c19_69 : Cases norm_a75e051f3c19_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　代表应当采取多种方式经常听取人民群众对代表履职的意见，回答原选区选民或者原选举单位对代表工作和代表活动的询问，接受监督。 -/
def norm_a75e051f3c19_70 : Norm := ⟨"代表", "采取多种方式经常听取人民群众对代表履职的意见，回答原选区选民或者原选举单位对代表工作和代表活动的询问，接受监督", .require⟩
theorem cases_a75e051f3c19_70 : Cases norm_a75e051f3c19_70 .aligned .opposed := obligation _ _

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
-/
/- 原文节选　第四十一条　选举委员会应当根据各选区选民分布状况，按照方便选民投票的原则设立投票站，进行选举。 -/
def norm_2a1150c521ab_41 : Norm := ⟨"选举委员会", "根据各选区选民分布状况，按照方便选民投票的原则设立投票站，进行选举", .require⟩
theorem cases_2a1150c521ab_41 : Cases norm_2a1150c521ab_41 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　公民不得同时担任两个以上无隶属关系的行政区域的人民代表大会代表。 -/
def norm_2a1150c521ab_52 : Norm := ⟨"公民", "同时担任两个以上无隶属关系的行政区域的人民代表大会代表", .forbid⟩
theorem cases_2a1150c521ab_52 : Cases norm_2a1150c521ab_52 .opposed .aligned := prohibition _ _

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
-/
/- 原文节选　第五条　市人民政府应当根据国家基本公共文化服务指导标准，结合本市实际需求、财政能力和文化特色，制定和调整本市基本公共文化服务实施标准。 -/
def norm_e5e70d0fa486_5 : Norm := ⟨"市人民政府", "根据国家基本公共文化服务指导标准，结合本市实际需求、财政能力和文化特色，制定和调整本市基本公共文化服务实施标准", .require⟩
theorem cases_e5e70d0fa486_5 : Cases norm_e5e70d0fa486_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当根据未成年人、老年人、残疾人以及流动人口等群体的特点和需求，提供相应的公共文化服务。 -/
def norm_e5e70d0fa486_7 : Norm := ⟨"各级人民政府", "根据未成年人、老年人、残疾人以及流动人口等群体的特点和需求，提供相应的公共文化服务", .require⟩
theorem cases_e5e70d0fa486_7 : Cases norm_e5e70d0fa486_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当加强公共文化资源的共建共享，推动跨区域文化交流，创建区域公共文化品牌，促进公共文化服务一体化发展。 -/
def norm_e5e70d0fa486_8 : Norm := ⟨"各级人民政府", "加强公共文化资源的共建共享，推动跨区域文化交流，创建区域公共文化品牌，促进公共文化服务一体化发展", .require⟩
theorem cases_e5e70d0fa486_8 : Cases norm_e5e70d0fa486_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当在务工人员较为集中的区域、留守老年人和妇女儿童较为集中的农村地区，以及机场、车站、码头、广场等人员流动较大的公共场所，配备公共文化信息发布窗口、阅报栏（屏）等设施设备，采取多种形式，提供便利可及的公共文化服务。 -/
def norm_e5e70d0fa486_16 : Norm := ⟨"各级人民政府", "在务工人员较为集中的区域、留守老年人和妇女儿童较为集中的农村地区，以及机场、车站、码头、广场等人员流动较大的公共场所，配备公共文化信息发布窗口、阅报栏（屏）等设施设备，采取多种形式，提供便利可及的公共文化服务", .require⟩
theorem cases_e5e70d0fa486_16 : Cases norm_e5e70d0fa486_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公共文化设施管理单位应当按照国家和本市有关标准，配备和更新必需的服务内容和设备，加强公共文化设施经常性维护管理工作，保障公共文化设施的正常使用和运转。 -/
def norm_e5e70d0fa486_19 : Norm := ⟨"公共文化设施管理单位", "按照国家和本市有关标准，配备和更新必需的服务内容和设备，加强公共文化设施经常性维护管理工作，保障公共文化设施的正常使用和运转", .require⟩
theorem cases_e5e70d0fa486_19 : Cases norm_e5e70d0fa486_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公共文化设施管理单位应当在服务场所显著位置公示电子邮箱、电话等意见反馈渠道，接受公众的意见建议和监督投诉。 -/
def norm_e5e70d0fa486_20 : Norm := ⟨"公共文化设施管理单位", "在服务场所显著位置公示电子邮箱、电话等意见反馈渠道，接受公众的意见建议和监督投诉", .require⟩
theorem cases_e5e70d0fa486_20 : Cases norm_e5e70d0fa486_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当根据国家基本公共文化服务指导标准和本市基本公共文化服务实施标准，促进优秀公共文化产品的提供和传播，支持开展全民公共文化活动。 -/
def norm_e5e70d0fa486_23 : Norm := ⟨"市人民政府", "根据国家基本公共文化服务指导标准和本市基本公共文化服务实施标准，促进优秀公共文化产品的提供和传播，支持开展全民公共文化活动", .require⟩
theorem cases_e5e70d0fa486_23 : Cases norm_e5e70d0fa486_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公益性文化单位应当根据公共文化设施功能特点，丰富文化产品和服务内容，向公众免费提供符合社会主义核心价值观的文艺演出、陈列展览、电影放映、广播电视节目收听收看、阅读、艺术培训等服务，并为公众开展文化活动提供支持和帮助。 -/
def norm_e5e70d0fa486_28 : Norm := ⟨"公益性文化单位", "根据公共文化设施功能特点，丰富文化产品和服务内容，向公众免费提供符合社会主义核心价值观的文艺演出、陈列展览、电影放映、广播电视节目收听收看、阅读、艺术培训等服务，并为公众开展文化活动提供支持和帮助", .require⟩
theorem cases_e5e70d0fa486_28 : Cases norm_e5e70d0fa486_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府以及有关部门应当积极推进全民阅读，完善并充分利用全民阅读设施，组织开展全民阅读活动，提供全民阅读服务，培养公众阅读习惯。 -/
def norm_e5e70d0fa486_34 : Norm := ⟨"各级人民政府以及有关部门", "积极推进全民阅读，完善并充分利用全民阅读设施，组织开展全民阅读活动，提供全民阅读服务，培养公众阅读习惯", .require⟩
theorem cases_e5e70d0fa486_34 : Cases norm_e5e70d0fa486_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府应当举办全民艺术普及活动，提高公民艺术素养。 -/
def norm_e5e70d0fa486_36 : Norm := ⟨"各级人民政府", "举办全民艺术普及活动，提高公民艺术素养", .require⟩
theorem cases_e5e70d0fa486_36 : Cases norm_e5e70d0fa486_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当健全中华优秀传统文化传承发展体系，开展中华优秀传统文化传承活动。 -/
def norm_e5e70d0fa486_37 : Norm := ⟨"各级人民政府", "健全中华优秀传统文化传承发展体系，开展中华优秀传统文化传承活动", .require⟩
theorem cases_e5e70d0fa486_37 : Cases norm_e5e70d0fa486_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　各级人民政府应当按照公共文化设施的功能、任务和服务人口规模，合理设置公共文化服务岗位数量、分布、聘任条件和岗位说明书，并按照有关规定，配备相应专业人员。 -/
def norm_e5e70d0fa486_42 : Norm := ⟨"各级人民政府", "按照公共文化设施的功能、任务和服务人口规模，合理设置公共文化服务岗位数量、分布、聘任条件和岗位说明书，并按照有关规定，配备相应专业人员", .require⟩
theorem cases_e5e70d0fa486_42 : Cases norm_e5e70d0fa486_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　各级人民政府应当建立有公众参与的公共文化设施使用效能考核评价制度与公共文化服务考核评价制度，建立健全第三方评价机制，加强对公共文化服务工作的监督检查，定期组织开展本行政区域内公共文化服务的考核评价工作，并将考核评价结果向社会公布。 -/
def norm_e5e70d0fa486_45 : Norm := ⟨"各级人民政府", "建立有公众参与的公共文化设施使用效能考核评价制度与公共文化服务考核评价制度，建立健全第三方评价机制，加强对公共文化服务工作的监督检查，定期组织开展本行政区域内公共文化服务的考核评价工作，并将考核评价结果向社会公布", .require⟩
theorem cases_e5e70d0fa486_45 : Cases norm_e5e70d0fa486_45 .aligned .opposed := obligation _ _

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
-/
/- 原文节选　第五条　各级人民政府应当支持农民专业合作社规范发展和质量提升，健全运行管理制度，提高民主管理水平，保障成员权利，增强经济实力。 -/
def norm_e7d876fb22de_5 : Norm := ⟨"各级人民政府", "支持农民专业合作社规范发展和质量提升，健全运行管理制度，提高民主管理水平，保障成员权利，增强经济实力", .require⟩
theorem cases_e7d876fb22de_5 : Cases norm_e7d876fb22de_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市农业农村主管部门应当建立健全农民专业合作社辅导员制度，明确辅导员职责，规范辅导员的选聘、培训、考核等工作。 -/
def norm_e7d876fb22de_6 : Norm := ⟨"市农业农村主管部门", "建立健全农民专业合作社辅导员制度，明确辅导员职责，规范辅导员的选聘、培训、考核等工作", .require⟩
theorem cases_e7d876fb22de_6 : Cases norm_e7d876fb22de_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　税务部门应当主动指导和帮助农民专业合作社申报纳税、享受税收优惠政策，在办理相关涉税事务时，提供快捷、便利的服务。 -/
def norm_e7d876fb22de_21 : Norm := ⟨"税务部门", "主动指导和帮助农民专业合作社申报纳税、享受税收优惠政策，在办理相关涉税事务时，提供快捷、便利的服务", .require⟩
theorem cases_e7d876fb22de_21 : Cases norm_e7d876fb22de_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　涉农政策性担保机构应当为农民专业合作社提供贷款担保服务。 -/
def norm_e7d876fb22de_23 : Norm := ⟨"涉农政策性担保机构", "为农民专业合作社提供贷款担保服务", .require⟩
theorem cases_e7d876fb22de_23 : Cases norm_e7d876fb22de_23 .aligned .opposed := obligation _ _

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
-/
/- 原文节选　第十三条　民政部门应当指导婚姻登记机关对婚姻登记、离婚冷静期内的当事人开展家庭美德和反家庭暴力宣传教育，预防家庭矛盾纠纷。 -/
def norm_dc0456dfb0b0_13 : Norm := ⟨"民政部门", "指导婚姻登记机关对婚姻登记、离婚冷静期内的当事人开展家庭美德和反家庭暴力宣传教育，预防家庭矛盾纠纷", .require⟩
theorem cases_dc0456dfb0b0_13 : Cases norm_dc0456dfb0b0_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　教育部门应当指导学校、幼儿园等教育机构根据不同年龄阶段学生、幼儿特点，定期开展反家庭暴力宣传教育，提高其自我保护意识和能力。 -/
def norm_dc0456dfb0b0_14 : Norm := ⟨"教育部门", "指导学校、幼儿园等教育机构根据不同年龄阶段学生、幼儿特点，定期开展反家庭暴力宣传教育，提高其自我保护意识和能力", .require⟩
theorem cases_dc0456dfb0b0_14 : Cases norm_dc0456dfb0b0_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　司法行政部门应当将预防家庭暴力工作纳入基层公共法律服务范围，会同妇女联合会推进婚姻家庭矛盾纠纷人民调解组织建设，选聘相关领域专家、实务工作者等担任人民调解员，依法调解婚姻家庭矛盾纠纷。 -/
def norm_dc0456dfb0b0_15 : Norm := ⟨"司法行政部门", "将预防家庭暴力工作纳入基层公共法律服务范围，会同妇女联合会推进婚姻家庭矛盾纠纷人民调解组织建设，选聘相关领域专家、实务工作者等担任人民调解员，依法调解婚姻家庭矛盾纠纷", .require⟩
theorem cases_dc0456dfb0b0_15 : Cases norm_dc0456dfb0b0_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　用人单位应当加强对本单位职工反家庭暴力的宣传教育，及时开展家庭矛盾纠纷的调解、化解工作，引导职工建立和谐家庭关系。 -/
def norm_dc0456dfb0b0_18 : Norm := ⟨"用人单位", "加强对本单位职工反家庭暴力的宣传教育，及时开展家庭矛盾纠纷的调解、化解工作，引导职工建立和谐家庭关系", .require⟩
theorem cases_dc0456dfb0b0_18 : Cases norm_dc0456dfb0b0_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公安机关应当将告诫书送达加害人、受害人，并通知加害人、受害人住所地或者经常居住地的村（居）民委员会、基层妇联组织。 -/
def norm_dc0456dfb0b0_27 : Norm := ⟨"公安机关", "将告诫书送达加害人、受害人，并通知加害人、受害人住所地或者经常居住地的村（居）民委员会、基层妇联组织", .require⟩
theorem cases_dc0456dfb0b0_27 : Cases norm_dc0456dfb0b0_27 .aligned .opposed := obligation _ _

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
-/
/- 原文节选　第二十六条　人民政府应当在每年六月至九月期间，将上一年度的本级决算草案提请本级人大常委会审查和批准，并报告本年度上一阶段的国民经济和社会发展计划、预算的执行情况。 -/
def norm_5da8a2c44507_26 : Norm := ⟨"人民政府", "在每年六月至九月期间，将上一年度的本级决算草案提请本级人大常委会审查和批准，并报告本年度上一阶段的国民经济和社会发展计划、预算的执行情况", .require⟩
theorem cases_5da8a2c44507_26 : Cases norm_5da8a2c44507_26 .aligned .opposed := obligation _ _

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
-/
/- 原文节选　第五条　各级人民政府及其有关部门应当加强《中华人民共和国国旗法》的宣传教育。 -/
def norm_493407d72339_5 : Norm := ⟨"各级人民政府及其有关部门", "加强《中华人民共和国国旗法》的宣传教育", .require⟩
theorem cases_493407d72339_5 : Cases norm_493407d72339_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当定期对本行政区域内的个人和单位升挂、使用国旗的情况进行检查。 -/
def norm_493407d72339_19 : Norm := ⟨"各级人民政府", "定期对本行政区域内的个人和单位升挂、使用国旗的情况进行检查", .require⟩
theorem cases_493407d72339_19 : Cases norm_493407d72339_19 .aligned .opposed := obligation _ _

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
-/
/- 原文节选　第四条　市和区县（自治县）人民政府应当重视和加强归侨、侨眷合法权益保护工作，并将侨务工作经费列入本级财政预算，予以保障。 -/
def norm_9c2f813d52fd_4 : Norm := ⟨"市和区县（自治县）人民政府", "重视和加强归侨、侨眷合法权益保护工作，并将侨务工作经费列入本级财政预算，予以保障", .require⟩
theorem cases_9c2f813d52fd_4 : Cases norm_9c2f813d52fd_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当鼓励、支持和引导归侨、侨眷以各种形式依法投资兴办产业，特别是高新技术产业，其合法权益受法律保护。 -/
def norm_9c2f813d52fd_8 : Norm := ⟨"各级人民政府", "鼓励、支持和引导归侨、侨眷以各种形式依法投资兴办产业，特别是高新技术产业，其合法权益受法律保护", .require⟩
theorem cases_9c2f813d52fd_8 : Cases norm_9c2f813d52fd_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当将扶持农村归侨、侨眷脱贫工作纳入本级政府的扶贫计划，并在项目、资金等方面给予优先扶持。 -/
def norm_9c2f813d52fd_18 : Norm := ⟨"各级人民政府", "将扶持农村归侨、侨眷脱贫工作纳入本级政府的扶贫计划，并在项目、资金等方面给予优先扶持", .require⟩
theorem cases_9c2f813d52fd_18 : Cases norm_9c2f813d52fd_18 .aligned .opposed := obligation _ _

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
-/
/- 原文节选　第四条　市和区县（自治县）人民政府应当将文物保护事业纳入本级国民经济和社会发展规划，所需经费列入本级财政预算。 -/
def norm_03ddb6e88d9a_4 : Norm := ⟨"市和区县（自治县）人民政府", "将文物保护事业纳入本级国民经济和社会发展规划，所需经费列入本级财政预算", .require⟩
theorem cases_03ddb6e88d9a_4 : Cases norm_03ddb6e88d9a_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市和区县（自治县）人民政府应当建立文物普查制度，定期组织开展文物普查工作。 -/
def norm_03ddb6e88d9a_6 : Norm := ⟨"市和区县（自治县）人民政府", "建立文物普查制度，定期组织开展文物普查工作", .require⟩
theorem cases_03ddb6e88d9a_6 : Cases norm_03ddb6e88d9a_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　区县（自治县）人民政府应当对本行政区域内的不可移动文物进行登记，并向市文物行政部门备案。 -/
def norm_03ddb6e88d9a_8 : Norm := ⟨"区县（自治县）人民政府", "对本行政区域内的不可移动文物进行登记，并向市文物行政部门备案", .require⟩
theorem cases_03ddb6e88d9a_8 : Cases norm_03ddb6e88d9a_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当加强对大足石刻等世界文化遗产的保护和管理，按照世界文化遗产保护国际公约和国家有关规定制定保护规划和专项保护管理规定，并公布施行。 -/
def norm_03ddb6e88d9a_13 : Norm := ⟨"市人民政府", "加强对大足石刻等世界文化遗产的保护和管理，按照世界文化遗产保护国际公约和国家有关规定制定保护规划和专项保护管理规定，并公布施行", .require⟩
theorem cases_03ddb6e88d9a_13 : Cases norm_03ddb6e88d9a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市文物行政部门应当根据全市地下文物分布状况，结合城市总体规划、历史文化名城保护规划和城镇体系规划，会同市规划行政部门划定地下文物保护控制地带，报市人民政府批准公布。 -/
def norm_03ddb6e88d9a_17 : Norm := ⟨"市文物行政部门", "根据全市地下文物分布状况，结合城市总体规划、历史文化名城保护规划和城镇体系规划，会同市规划行政部门划定地下文物保护控制地带，报市人民政府批准公布", .require⟩
theorem cases_03ddb6e88d9a_17 : Cases norm_03ddb6e88d9a_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　文物行政部门应当加强对文物鉴定和定级工作的管理。 -/
def norm_03ddb6e88d9a_22 : Norm := ⟨"文物行政部门", "加强对文物鉴定和定级工作的管理", .require⟩
theorem cases_03ddb6e88d9a_22 : Cases norm_03ddb6e88d9a_22 .aligned .opposed := obligation _ _

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
-/
/- 原文节选　第十三条　村民代表应当向本村民小组的村民负责。 -/
def norm_ec5f7c1f0bbc_13 : Norm := ⟨"村民代表", "向本村民小组的村民负责", .require⟩
theorem cases_ec5f7c1f0bbc_13 : Cases norm_ec5f7c1f0bbc_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　村民委员会和村务监督委员会应当建立本村村务档案并妥善保管。 -/
def norm_ec5f7c1f0bbc_38 : Norm := ⟨"村民委员会和村务监督委员会", "建立本村村务档案并妥善保管", .require⟩
theorem cases_ec5f7c1f0bbc_38 : Cases norm_ec5f7c1f0bbc_38 .aligned .opposed := obligation _ _

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
-/
/- 原文节选　第八条　医疗保健机构应当通过讲课、播放录像、录音等多种形式，向准备结婚的男女双方进行与结婚、生育保健以及预防病残儿出生等生殖健康有关的教育。 -/
def norm_e957d3c4857e_8 : Norm := ⟨"医疗保健机构", "通过讲课、播放录像、录音等多种形式，向准备结婚的男女双方进行与结婚、生育保健以及预防病残儿出生等生殖健康有关的教育", .require⟩
theorem cases_e957d3c4857e_8 : Cases norm_e957d3c4857e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　婚前医学检查单位应当向接受婚前医学检查的当事人出具《婚前医学检查证明》。 -/
def norm_e957d3c4857e_11 : Norm := ⟨"婚前医学检查单位", "向接受婚前医学检查的当事人出具《婚前医学检查证明》", .require⟩
theorem cases_e957d3c4857e_11 : Cases norm_e957d3c4857e_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　母婴保健医学技术鉴定委员会成员必须具有临床经验和医学遗传学知识，具备中级以上专业技术职务。 -/
def norm_e957d3c4857e_29 : Norm := ⟨"母婴保健医学技术鉴定委员会成员", "具有临床经验和医学遗传学知识，具备中级以上专业技术职务", .require⟩
theorem cases_e957d3c4857e_29 : Cases norm_e957d3c4857e_29 .aligned .opposed := obligation _ _

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
-/
/- 原文节选　第四条　民族自治地方的自治机关必须维护国家统一，促进民族团结，保证宪法、法律和国家政策在本地方的执行。 -/
def norm_637354c87c7d_4 : Norm := ⟨"民族自治地方的自治机关", "维护国家统一，促进民族团结，保证宪法、法律和国家政策在本地方的执行", .require⟩
theorem cases_637354c87c7d_4 : Cases norm_637354c87c7d_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市级国家机关应当认真履行《中华人民共和国民族区域自治法》规定的职责，充分尊重和保障民族自治地方的自治权。 -/
def norm_637354c87c7d_5 : Norm := ⟨"市级国家机关", "认真履行《中华人民共和国民族区域自治法》规定的职责，充分尊重和保障民族自治地方的自治权", .require⟩
theorem cases_637354c87c7d_5 : Cases norm_637354c87c7d_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府及其有关行政主管部门应当根据民族自治地方的实际，优先在民族自治地方安排交通、水利、能源、通讯、邮政、广播电视等基础设施建设项目、资源开发项目和深加工项目。 -/
def norm_637354c87c7d_8 : Norm := ⟨"市人民政府及其有关行政主管部门", "根据民族自治地方的实际，优先在民族自治地方安排交通、水利、能源、通讯、邮政、广播电视等基础设施建设项目、资源开发项目和深加工项目", .require⟩
theorem cases_637354c87c7d_8 : Cases norm_637354c87c7d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市级有关行政主管部门应当指导和帮助民族自治地方编制区域城镇体系规划、城镇总体规划、历史文化名镇保护规划及其他规划，并在资金、技术上给予支持。 -/
def norm_637354c87c7d_9 : Norm := ⟨"市级有关行政主管部门", "指导和帮助民族自治地方编制区域城镇体系规划、城镇总体规划、历史文化名镇保护规划及其他规划，并在资金、技术上给予支持", .require⟩
theorem cases_637354c87c7d_9 : Cases norm_637354c87c7d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府及其有关行政主管部门应当组织、协调市内外企业、大专院校、科研机构以及经济、文化发达地区与民族自治地方开展经济技术协作。 -/
def norm_637354c87c7d_11 : Norm := ⟨"市人民政府及其有关行政主管部门", "组织、协调市内外企业、大专院校、科研机构以及经济、文化发达地区与民族自治地方开展经济技术协作", .require⟩
theorem cases_637354c87c7d_11 : Cases norm_637354c87c7d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府及其有关行政主管部门应当积极为民族自治地方争取政策性贷款，引导金融机构信贷投向，鼓励金融机构向民族自治地方投放贷款。 -/
def norm_637354c87c7d_13 : Norm := ⟨"市人民政府及其有关行政主管部门", "积极为民族自治地方争取政策性贷款，引导金融机构信贷投向，鼓励金融机构向民族自治地方投放贷款", .require⟩
theorem cases_637354c87c7d_13 : Cases norm_637354c87c7d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当通过一般性财政转移支付、专项财政转移支付以及国家确定的其他方式，加大对民族自治地方财政转移支付的力度。 -/
def norm_637354c87c7d_14 : Norm := ⟨"市人民政府", "通过一般性财政转移支付、专项财政转移支付以及国家确定的其他方式，加大对民族自治地方财政转移支付的力度", .require⟩
theorem cases_637354c87c7d_14 : Cases norm_637354c87c7d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当支持民族自治地方财政保证民族自治地方的国家机关正常运转、财政供养人员工资按时足额发放。 -/
def norm_637354c87c7d_16 : Norm := ⟨"市人民政府", "支持民族自治地方财政保证民族自治地方的国家机关正常运转、财政供养人员工资按时足额发放", .require⟩
theorem cases_637354c87c7d_16 : Cases norm_637354c87c7d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府及其有关行政主管部门应当加大对民族自治地方土地开发整理和地质灾害防治的资金投入。 -/
def norm_637354c87c7d_18 : Norm := ⟨"市人民政府及其有关行政主管部门", "加大对民族自治地方土地开发整理和地质灾害防治的资金投入", .require⟩
theorem cases_637354c87c7d_18 : Cases norm_637354c87c7d_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市国土资源行政主管部门应当加强对民族自治地方矿产资源远景调查评价工作。 -/
def norm_637354c87c7d_19 : Norm := ⟨"市国土资源行政主管部门", "加强对民族自治地方矿产资源远景调查评价工作", .require⟩
theorem cases_637354c87c7d_19 : Cases norm_637354c87c7d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府及其有关行政主管部门应当加大对民族自治地方生态建设项目、重大环境保护项目的投资，建立和完善生态补偿机制，对在生态建设和环境保护方面作出贡献的民族自治地方，给予合理补偿。 -/
def norm_637354c87c7d_20 : Norm := ⟨"市人民政府及其有关行政主管部门", "加大对民族自治地方生态建设项目、重大环境保护项目的投资，建立和完善生态补偿机制，对在生态建设和环境保护方面作出贡献的民族自治地方，给予合理补偿", .require⟩
theorem cases_637354c87c7d_20 : Cases norm_637354c87c7d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府及其有关行政主管部门应当对民族自治地方的林业基础设施建设、森林资源培育以及野生动植物的保护给予重点扶持。 -/
def norm_637354c87c7d_21 : Norm := ⟨"市人民政府及其有关行政主管部门", "对民族自治地方的林业基础设施建设、森林资源培育以及野生动植物的保护给予重点扶持", .require⟩
theorem cases_637354c87c7d_21 : Cases norm_637354c87c7d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府及其有关行政主管部门应当加大对民族自治地方教育的投入，帮助民族自治地方巩固提高九年义务教育普及水平，加快发展高中阶段教育，重点发展中等职业教育，推进区域性职业教育中心建设，加强技能型人才培养和劳动力职业技术培训。 -/
def norm_637354c87c7d_25 : Norm := ⟨"市人民政府及其有关行政主管部门", "加大对民族自治地方教育的投入，帮助民族自治地方巩固提高九年义务教育普及水平，加快发展高中阶段教育，重点发展中等职业教育，推进区域性职业教育中心建设，加强技能型人才培养和劳动力职业技术培训", .require⟩
theorem cases_637354c87c7d_25 : Cases norm_637354c87c7d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市教育行政主管部门应当帮助民族自治地方办好寄宿制中小学。 -/
def norm_637354c87c7d_26 : Norm := ⟨"市教育行政主管部门", "帮助民族自治地方办好寄宿制中小学", .require⟩
theorem cases_637354c87c7d_26 : Cases norm_637354c87c7d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市教育行政主管部门应当积极组织本市发达地区各级各类学校对口支援民族自治地方的学校。 -/
def norm_637354c87c7d_27 : Norm := ⟨"市教育行政主管部门", "积极组织本市发达地区各级各类学校对口支援民族自治地方的学校", .require⟩
theorem cases_637354c87c7d_27 : Cases norm_637354c87c7d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市文化行政主管部门应当支持民族自治地方建设民族艺术之乡以及图书馆、文化馆（站）等文化设施，指导和帮助民族自治地方加强对民族民间传统文化的收集、整理、抢救、保护、研究和开发利用工作。 -/
def norm_637354c87c7d_28 : Norm := ⟨"市文化行政主管部门", "支持民族自治地方建设民族艺术之乡以及图书馆、文化馆（站）等文化设施，指导和帮助民族自治地方加强对民族民间传统文化的收集、整理、抢救、保护、研究和开发利用工作", .require⟩
theorem cases_637354c87c7d_28 : Cases norm_637354c87c7d_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府及其有关行政主管部门应当支持民族自治地方发展医疗卫生事业，加强医疗卫生技术人员培养，优先安排医疗卫生基础设施建设和设备购置，建立和完善医疗卫生体系。 -/
def norm_637354c87c7d_29 : Norm := ⟨"市人民政府及其有关行政主管部门", "支持民族自治地方发展医疗卫生事业，加强医疗卫生技术人员培养，优先安排医疗卫生基础设施建设和设备购置，建立和完善医疗卫生体系", .require⟩
theorem cases_637354c87c7d_29 : Cases norm_637354c87c7d_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府及其有关行政主管部门应当制定有利于人口和计划生育工作的优惠政策，鼓励民族自治地方实行计划生育和优生优育，提高各民族人口素质。 -/
def norm_637354c87c7d_30 : Norm := ⟨"市人民政府及其有关行政主管部门", "制定有利于人口和计划生育工作的优惠政策，鼓励民族自治地方实行计划生育和优生优育，提高各民族人口素质", .require⟩
theorem cases_637354c87c7d_30 : Cases norm_637354c87c7d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市体育行政主管部门应当指导和帮助民族自治地方发展体育事业，扶持和加强体育基础设施建设，培养体育人才，加强少数民族传统体育项目的挖掘、整理和推广工作，广泛开展少数民族传统体育活动。 -/
def norm_637354c87c7d_31 : Norm := ⟨"市体育行政主管部门", "指导和帮助民族自治地方发展体育事业，扶持和加强体育基础设施建设，培养体育人才，加强少数民族传统体育项目的挖掘、整理和推广工作，广泛开展少数民族传统体育活动", .require⟩
theorem cases_637354c87c7d_31 : Cases norm_637354c87c7d_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人力资源和社会保障行政主管部门应当指导和帮助民族自治地方建立健全公共就业服务体系，完善公共就业服务制度和劳动保障监察制度。 -/
def norm_637354c87c7d_33 : Norm := ⟨"市人力资源和社会保障行政主管部门", "指导和帮助民族自治地方建立健全公共就业服务体系，完善公共就业服务制度和劳动保障监察制度", .require⟩
theorem cases_637354c87c7d_33 : Cases norm_637354c87c7d_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府及其有关行政主管部门应当指导和帮助民族自治地方制定防灾救灾应急预案，建立相应的应急反应机制，强化灾害的预防和紧急救助措施，并在资金和技术上给予扶持。 -/
def norm_637354c87c7d_34 : Norm := ⟨"市人民政府及其有关行政主管部门", "指导和帮助民族自治地方制定防灾救灾应急预案，建立相应的应急反应机制，强化灾害的预防和紧急救助措施，并在资金和技术上给予扶持", .require⟩
theorem cases_637354c87c7d_34 : Cases norm_637354c87c7d_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市级有关行政主管部门应当合理配备少数民族领导干部。 -/
def norm_637354c87c7d_36 : Norm := ⟨"市级有关行政主管部门", "合理配备少数民族领导干部", .require⟩
theorem cases_637354c87c7d_36 : Cases norm_637354c87c7d_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市级有关行政主管部门应当有计划地选派民族自治地方的干部到市级机关或经济发达地区挂职，开展各类形式的培训，提高民族自治地方干部的政治、文化和业务素质。 -/
def norm_637354c87c7d_37 : Norm := ⟨"市级有关行政主管部门", "有计划地选派民族自治地方的干部到市级机关或经济发达地区挂职，开展各类形式的培训，提高民族自治地方干部的政治、文化和业务素质", .require⟩
theorem cases_637354c87c7d_37 : Cases norm_637354c87c7d_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府及其有关行政主管部门应当帮助民族自治地方制定人才发展专项规划，组织、选派和鼓励、支持各类人才到民族自治地方发展创业。 -/
def norm_637354c87c7d_39 : Norm := ⟨"市人民政府及其有关行政主管部门", "帮助民族自治地方制定人才发展专项规划，组织、选派和鼓励、支持各类人才到民族自治地方发展创业", .require⟩
theorem cases_637354c87c7d_39 : Cases norm_637354c87c7d_39 .aligned .opposed := obligation _ _

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
-/
/- 原文节选　第九条　市水行政主管部门应当每五年组织开展一次全市水土流失调查并公告调查结果。 -/
def norm_8216a44c56b8_9 : Norm := ⟨"市水行政主管部门", "每五年组织开展一次全市水土流失调查并公告调查结果", .require⟩
theorem cases_8216a44c56b8_9 : Cases norm_8216a44c56b8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市水行政主管部门应当会同市政府有关部门根据水土流失调查结果划分市级水土流失重点预防区和重点治理区，报市人民政府审定并公告。 -/
def norm_8216a44c56b8_10 : Norm := ⟨"市水行政主管部门", "会同市政府有关部门根据水土流失调查结果划分市级水土流失重点预防区和重点治理区，报市人民政府审定并公告", .require⟩
theorem cases_8216a44c56b8_10 : Cases norm_8216a44c56b8_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　生产建设单位应当采取拦、挡、排、蓄、覆盖和植树种草等措施对项目开发建设过程中产生的水土流失进行有效防治。 -/
def norm_8216a44c56b8_29 : Norm := ⟨"生产建设单位", "采取拦、挡、排、蓄、覆盖和植树种草等措施对项目开发建设过程中产生的水土流失进行有效防治", .require⟩
theorem cases_8216a44c56b8_29 : Cases norm_8216a44c56b8_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当根据国家规定，建立水土保持生态效益补偿机制，多渠道筹集水土保持专项资金，用于水土流失的预防和治理。 -/
def norm_8216a44c56b8_30 : Norm := ⟨"市人民政府", "根据国家规定，建立水土保持生态效益补偿机制，多渠道筹集水土保持专项资金，用于水土流失的预防和治理", .require⟩
theorem cases_8216a44c56b8_30 : Cases norm_8216a44c56b8_30 .aligned .opposed := obligation _ _

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
-/
/- 原文节选　第五条　渔业行政主管部门及其所属的渔政渔港监督管理机构及其工作人员不得参与和从事渔业生产经营活动。 -/
def norm_d8770e9b5b00_5 : Norm := ⟨"渔业行政主管部门及其所属的渔政渔港监督管理机构及其工作人员", "参与和从事渔业生产经营活动", .forbid⟩
theorem cases_d8770e9b5b00_5 : Cases norm_d8770e9b5b00_5 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　市和区县（自治县）人民政府应当把渔港（包括码头）建设纳入本地区国民经济发展规划。 -/
def norm_d8770e9b5b00_19 : Norm := ⟨"市和区县（自治县）人民政府", "把渔港（包括码头）建设纳入本地区国民经济发展规划", .require⟩
theorem cases_d8770e9b5b00_19 : Cases norm_d8770e9b5b00_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市和区县（自治县）人民政府渔业行政主管部门及其所属的渔政渔港监督管理机构应当按规定配备渔业行政执法人员。 -/
def norm_d8770e9b5b00_21 : Norm := ⟨"市和区县（自治县）人民政府渔业行政主管部门及其所属的渔政渔港监督管理机构", "按规定配备渔业行政执法人员", .require⟩
theorem cases_d8770e9b5b00_21 : Cases norm_d8770e9b5b00_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市和区县（自治县）人民政府渔业行政主管部门应当对渔业水域统一规划，采取人工增殖放流以及其他措施，增殖和保护渔业资源。 -/
def norm_d8770e9b5b00_24 : Norm := ⟨"市和区县（自治县）人民政府渔业行政主管部门", "对渔业水域统一规划，采取人工增殖放流以及其他措施，增殖和保护渔业资源", .require⟩
theorem cases_d8770e9b5b00_24 : Cases norm_d8770e9b5b00_24 .aligned .opposed := obligation _ _

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
-/
/- 原文节选　第三条　各级人民政府应当依法保障公民行使集会、游行、示威的权利。 -/
def norm_bdcd4dad9c90_3 : Norm := ⟨"各级人民政府", "依法保障公民行使集会、游行、示威的权利", .require⟩
theorem cases_bdcd4dad9c90_3 : Cases norm_bdcd4dad9c90_3 .aligned .opposed := obligation _ _

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
-/
/- 原文节选　第七条　审计机关应当加强审计数字化建设，构建审计数字化工作体系，运用数字技术进行问题查核、评价判断和宏观分析，推进全过程数字化审计监督。 -/
def norm_81c1be8200d1_7 : Norm := ⟨"审计机关", "加强审计数字化建设，构建审计数字化工作体系，运用数字技术进行问题查核、评价判断和宏观分析，推进全过程数字化审计监督", .require⟩
theorem cases_81c1be8200d1_7 : Cases norm_81c1be8200d1_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　审计机关应当通过教育培训、业务交流、业绩评价考核等方式，建设信念坚定、为民服务、业务精通、作风务实、敢于担当、清正廉洁的高素质专业化审计队伍。 -/
def norm_81c1be8200d1_11 : Norm := ⟨"审计机关", "通过教育培训、业务交流、业绩评价考核等方式，建设信念坚定、为民服务、业务精通、作风务实、敢于担当、清正廉洁的高素质专业化审计队伍", .require⟩
theorem cases_81c1be8200d1_11 : Cases norm_81c1be8200d1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　审计机关应当建立审计人员回避制度。 -/
def norm_81c1be8200d1_13 : Norm := ⟨"审计机关", "建立审计人员回避制度", .require⟩
theorem cases_81c1be8200d1_13 : Cases norm_81c1be8200d1_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　审计机关应当建立健全干预审计工作行为登记报告制度。 -/
def norm_81c1be8200d1_16 : Norm := ⟨"审计机关", "建立健全干预审计工作行为登记报告制度", .require⟩
theorem cases_81c1be8200d1_16 : Cases norm_81c1be8200d1_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　被审计单位应当加强对内部审计工作的领导，建立健全内部审计制度，明确内部审计机构和人员，并保障内部审计机构依法依规独立履行职责。 -/
def norm_81c1be8200d1_20 : Norm := ⟨"被审计单位", "加强对内部审计工作的领导，建立健全内部审计制度，明确内部审计机构和人员，并保障内部审计机构依法依规独立履行职责", .require⟩
theorem cases_81c1be8200d1_20 : Cases norm_81c1be8200d1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　审计机关应当加强对被审计单位内部审计工作的指导监督和内部审计人员的业务培训，提高内部审计质量。 -/
def norm_81c1be8200d1_21 : Norm := ⟨"审计机关", "加强对被审计单位内部审计工作的指导监督和内部审计人员的业务培训，提高内部审计质量", .require⟩
theorem cases_81c1be8200d1_21 : Cases norm_81c1be8200d1_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　审计机关应当将审计机关的审计报告和审计决定送达被审计单位和有关主管机关、单位，并报上一级审计机关。 -/
def norm_81c1be8200d1_35 : Norm := ⟨"审计机关", "将审计机关的审计报告和审计决定送达被审计单位和有关主管机关、单位，并报上一级审计机关", .require⟩
theorem cases_81c1be8200d1_35 : Cases norm_81c1be8200d1_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　审计机关应当建立健全审计质量控制制度。 -/
def norm_81c1be8200d1_36 : Norm := ⟨"审计机关", "建立健全审计质量控制制度", .require⟩
theorem cases_81c1be8200d1_36 : Cases norm_81c1be8200d1_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　审计机关应当依法向本级人民政府提出年度本级预算执行、决算草案和其他财政收支的审计结果报告、专项审计调查报告以及本级人民政府要求的其他审计结果报告，并同时报告上一级审计机关。 -/
def norm_81c1be8200d1_37 : Norm := ⟨"审计机关", "依法向本级人民政府提出年度本级预算执行、决算草案和其他财政收支的审计结果报告、专项审计调查报告以及本级人民政府要求的其他审计结果报告，并同时报告上一级审计机关", .require⟩
theorem cases_81c1be8200d1_37 : Cases norm_81c1be8200d1_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　审计机关应当对审计整改情况进行跟踪检查，督促被审计单位根据审计结果分类进行整改。 -/
def norm_81c1be8200d1_41 : Norm := ⟨"审计机关", "对审计整改情况进行跟踪检查，督促被审计单位根据审计结果分类进行整改", .require⟩
theorem cases_81c1be8200d1_41 : Cases norm_81c1be8200d1_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　审计机关应当加强对审计整改数据的综合利用，及时跟踪整改进度、实时了解整改成效、适时进行风险预警，发挥数据在审计整改工作中的作用。 -/
def norm_81c1be8200d1_42 : Norm := ⟨"审计机关", "加强对审计整改数据的综合利用，及时跟踪整改进度、实时了解整改成效、适时进行风险预警，发挥数据在审计整改工作中的作用", .require⟩
theorem cases_81c1be8200d1_42 : Cases norm_81c1be8200d1_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　审计机关应当加强与发展改革、财政、规划自然资源等部门以及监察机关、审判机关、检察机关的沟通协调和信息共享，根据工作需要利用各单位已有的监督检查结果，推动问题整改。 -/
def norm_81c1be8200d1_45 : Norm := ⟨"审计机关", "加强与发展改革、财政、规划自然资源等部门以及监察机关、审判机关、检察机关的沟通协调和信息共享，根据工作需要利用各单位已有的监督检查结果，推动问题整改", .require⟩
theorem cases_81c1be8200d1_45 : Cases norm_81c1be8200d1_45 .aligned .opposed := obligation _ _

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
-/
/- 原文节选　第二十七条　人力资源和社会保障行政部门应当加强对公共就业服务机构的指导和管理，督促公共就业服务机构改进服务质量和提高工作效率。 -/
def norm_e3ea40d64a96_27 : Norm := ⟨"人力资源和社会保障行政部门", "加强对公共就业服务机构的指导和管理，督促公共就业服务机构改进服务质量和提高工作效率", .require⟩
theorem cases_e3ea40d64a96_27 : Cases norm_e3ea40d64a96_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　公共就业服务机构应当设立专门服务场所，公布用工备案和失业登记服务流程。 -/
def norm_e3ea40d64a96_29 : Norm := ⟨"公共就业服务机构", "设立专门服务场所，公布用工备案和失业登记服务流程", .require⟩
theorem cases_e3ea40d64a96_29 : Cases norm_e3ea40d64a96_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　用人单位应当按规定提取职工教育经费。 -/
def norm_e3ea40d64a96_35 : Norm := ⟨"用人单位", "按规定提取职工教育经费", .require⟩
theorem cases_e3ea40d64a96_35 : Cases norm_e3ea40d64a96_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　人力资源和社会保障行政部门应当采取招（投）标等公开、公平的方式，确定职业培训机构，实施培训质量考核。 -/
def norm_e3ea40d64a96_40 : Norm := ⟨"人力资源和社会保障行政部门", "采取招（投）标等公开、公平的方式，确定职业培训机构，实施培训质量考核", .require⟩
theorem cases_e3ea40d64a96_40 : Cases norm_e3ea40d64a96_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　公共就业服务机构应当建立就业困难人员申报登记制度，建立健全就业困难人员信息数据库，形成就业困难人员动态管理机制。 -/
def norm_e3ea40d64a96_42 : Norm := ⟨"公共就业服务机构", "建立就业困难人员申报登记制度，建立健全就业困难人员信息数据库，形成就业困难人员动态管理机制", .require⟩
theorem cases_e3ea40d64a96_42 : Cases norm_e3ea40d64a96_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　公共就业服务机构应当收集公益性岗位信息，优先组织安置符合岗位要求的就业困难人员。 -/
def norm_e3ea40d64a96_43 : Norm := ⟨"公共就业服务机构", "收集公益性岗位信息，优先组织安置符合岗位要求的就业困难人员", .require⟩
theorem cases_e3ea40d64a96_43 : Cases norm_e3ea40d64a96_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　司法行政部门和相关行业协会应当做好对就业困难人员的法律服务工作。 -/
def norm_e3ea40d64a96_45 : Norm := ⟨"司法行政部门和相关行业协会", "做好对就业困难人员的法律服务工作", .require⟩
theorem cases_e3ea40d64a96_45 : Cases norm_e3ea40d64a96_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　人力资源和社会保障行政部门应当会同相关部门整理促进就业的相关规定，依法向社会公开。 -/
def norm_e3ea40d64a96_51 : Norm := ⟨"人力资源和社会保障行政部门", "会同相关部门整理促进就业的相关规定，依法向社会公开", .require⟩
theorem cases_e3ea40d64a96_51 : Cases norm_e3ea40d64a96_51 .aligned .opposed := obligation _ _

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
-/
/- 原文节选　第二十二条　居民选举委员会应当组织候选人与居民见面，由候选人介绍履行职责的设想，回答居民提出的问题。 -/
def norm_5dc78122069b_22 : Norm := ⟨"居民选举委员会", "组织候选人与居民见面，由候选人介绍履行职责的设想，回答居民提出的问题", .require⟩
theorem cases_5dc78122069b_22 : Cases norm_5dc78122069b_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　居民委员会应当自觉接受社区党组织的领导，向居民会议、居民代表会议负责并报告工作，接受居民和居务监督委员会监督。 -/
def norm_5dc78122069b_41 : Norm := ⟨"居民委员会", "自觉接受社区党组织的领导，向居民会议、居民代表会议负责并报告工作，接受居民和居务监督委员会监督", .require⟩
theorem cases_5dc78122069b_41 : Cases norm_5dc78122069b_41 .aligned .opposed := obligation _ _

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
-/
/- 原文节选　第五条　市人民政府应当加强对川剧保护传承工作的组织领导，将川剧保护传承纳入国民经济和社会发展规划，制定川剧保护传承专项规划，研究解决川剧保护传承中的体制创新、人才培养、经费保障等重大问题。 -/
def norm_4efb20da22f9_5 : Norm := ⟨"市人民政府", "加强对川剧保护传承工作的组织领导，将川剧保护传承纳入国民经济和社会发展规划，制定川剧保护传承专项规划，研究解决川剧保护传承中的体制创新、人才培养、经费保障等重大问题", .require⟩
theorem cases_4efb20da22f9_5 : Cases norm_4efb20da22f9_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市文化和旅游主管部门应当组织开展川剧资源调查，认定、记录、收集具有历史、文学、艺术、美学价值的档案资料、口述史、实物等，编制川剧保护传承目录清单并向社会公开。 -/
def norm_4efb20da22f9_9 : Norm := ⟨"市文化和旅游主管部门", "组织开展川剧资源调查，认定、记录、收集具有历史、文学、艺术、美学价值的档案资料、口述史、实物等，编制川剧保护传承目录清单并向社会公开", .require⟩
theorem cases_4efb20da22f9_9 : Cases norm_4efb20da22f9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　川剧艺术表演团体应当按照国家有关规定为职工办理社会保险。 -/
def norm_4efb20da22f9_15 : Norm := ⟨"川剧艺术表演团体", "按照国家有关规定为职工办理社会保险", .require⟩
theorem cases_4efb20da22f9_15 : Cases norm_4efb20da22f9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　川剧艺术表演团体应当深入生活、扎根人民，创作面向群众、面向基层、面向市场，体现优秀传统文化和时代特征的优秀剧目。 -/
def norm_4efb20da22f9_18 : Norm := ⟨"川剧艺术表演团体", "深入生活、扎根人民，创作面向群众、面向基层、面向市场，体现优秀传统文化和时代特征的优秀剧目", .require⟩
theorem cases_4efb20da22f9_18 : Cases norm_4efb20da22f9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市文化和旅游主管部门应当统筹部署全市川剧科研规划，设立川剧理论研究规划项目，推动川剧科研成果的转化利用。 -/
def norm_4efb20da22f9_26 : Norm := ⟨"市文化和旅游主管部门", "统筹部署全市川剧科研规划，设立川剧理论研究规划项目，推动川剧科研成果的转化利用", .require⟩
theorem cases_4efb20da22f9_26 : Cases norm_4efb20da22f9_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　川剧相关行业协会应当建立健全行业规范，加强行业自律，开展行业发展规律性研究，为川剧艺术表演团体和从业人员提供创作表演、宣传培训、权益保护等服务，促进行业健康发展。 -/
def norm_4efb20da22f9_28 : Norm := ⟨"川剧相关行业协会", "建立健全行业规范，加强行业自律，开展行业发展规律性研究，为川剧艺术表演团体和从业人员提供创作表演、宣传培训、权益保护等服务，促进行业健康发展", .require⟩
theorem cases_4efb20da22f9_28 : Cases norm_4efb20da22f9_28 .aligned .opposed := obligation _ _

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
-/
/- 原文节选　第七条　工业设计相关社会组织应当加强行业服务、行业协调和行业自律，依法开展行业研究、合作交流、教育培训、宣传推广、标准制定和权益保护等活动。 -/
def norm_0603ba94536e_7 : Norm := ⟨"工业设计相关社会组织", "加强行业服务、行业协调和行业自律，依法开展行业研究、合作交流、教育培训、宣传推广、标准制定和权益保护等活动", .require⟩
theorem cases_0603ba94536e_7 : Cases norm_0603ba94536e_7 .aligned .opposed := obligation _ _

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
-/
/- 已复核分支 · 原文节选　第五十四条　生产经营规模较小的，可以不建立应急救援组织，但应当指定兼职的应急救援人员。 -/
/- 对前文所列小规模单位，仅核对未指定兼职应急救援人员的情形。可以不建立应急救援组织不免除这项义务，规模由外部认定。各输入均为已查明事实，未命中不推出其他分支的结论。 -/
def partTimeGap_a76a38920ba6_54 (coveredUnit smallScale assignedPartTime : Bool) : Bool :=
  coveredUnit && (smallScale && !assignedPartTime)
theorem partTimeGap_a76a38920ba6_54_iff (coveredUnit smallScale assignedPartTime : Bool) :
    partTimeGap_a76a38920ba6_54 coveredUnit smallScale assignedPartTime = true ↔
      coveredUnit = true ∧ (smallScale = true ∧ assignedPartTime = false) := by
  simp [partTimeGap_a76a38920ba6_54]
example : partTimeGap_a76a38920ba6_54 true true false = true := by decide
example : partTimeGap_a76a38920ba6_54 false true false = false := by decide
example : partTimeGap_a76a38920ba6_54 true false false = false := by decide
example : partTimeGap_a76a38920ba6_54 true true true = false := by decide

end LocalLaw.Duty
