import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
-/
/- 原文节选　第四条　市人民政府应当统筹协调全市农村生活垃圾治理工作，将农村生活垃圾治理纳入国民经济和社会发展规划，确定治理目标，完善考核、监督和激励机制。 -/
def norm_c1ef0ed3419a_4 : Norm := ⟨"市人民政府", "统筹协调全市农村生活垃圾治理工作，将农村生活垃圾治理纳入国民经济和社会发展规划，确定治理目标，完善考核、监督和激励机制", .require⟩
theorem cases_c1ef0ed3419a_4 : Cases norm_c1ef0ed3419a_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　村民委员会应当组织开展本村生活垃圾的清扫、分类、投放、收集工作，组织村民修改完善村规民约，保护和改善农村生态环境，协助人民政府及其相关部门做好农村生活垃圾收运处理等工作。 -/
def norm_c1ef0ed3419a_6 : Norm := ⟨"村民委员会", "组织开展本村生活垃圾的清扫、分类、投放、收集工作，组织村民修改完善村规民约，保护和改善农村生态环境，协助人民政府及其相关部门做好农村生活垃圾收运处理等工作", .require⟩
theorem cases_c1ef0ed3419a_6 : Cases norm_c1ef0ed3419a_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当加大对农村生活垃圾治理的财政投入，将农村生活垃圾治理经费纳入本级政府财政预算，建立资金保障和补偿补贴机制。 -/
def norm_c1ef0ed3419a_7 : Norm := ⟨"市人民政府", "加大对农村生活垃圾治理的财政投入，将农村生活垃圾治理经费纳入本级政府财政预算，建立资金保障和补偿补贴机制", .require⟩
theorem cases_c1ef0ed3419a_7 : Cases norm_c1ef0ed3419a_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　单位和个人应当爱护农村生态环境，减少农村生活垃圾的产生，并有权对污染农村生态环境的行为进行检举和控告。 -/
def norm_c1ef0ed3419a_9 : Norm := ⟨"单位和个人", "爱护农村生态环境，减少农村生活垃圾的产生，并有权对污染农村生态环境的行为进行检举和控告", .require⟩
theorem cases_c1ef0ed3419a_9 : Cases norm_c1ef0ed3419a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府和村民委员会应当加强农村生活垃圾治理的宣传教育，增强公众生活垃圾减量、分类、回收利用和无害化处理等意识，倡导绿色生活方式。 -/
def norm_c1ef0ed3419a_10 : Norm := ⟨"各级人民政府和村民委员会", "加强农村生活垃圾治理的宣传教育，增强公众生活垃圾减量、分类、回收利用和无害化处理等意识，倡导绿色生活方式", .require⟩
theorem cases_c1ef0ed3419a_10 : Cases norm_c1ef0ed3419a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　村民委员会应当依法履行农村生活垃圾分类管理责任人责任，建立农村生活垃圾日常分类管理制度，指导和监督农村生活垃圾的分类、收集与投放等工作，对不符合规定的收集、投放行为予以劝告、制止。 -/
def norm_c1ef0ed3419a_16 : Norm := ⟨"村民委员会", "依法履行农村生活垃圾分类管理责任人责任，建立农村生活垃圾日常分类管理制度，指导和监督农村生活垃圾的分类、收集与投放等工作，对不符合规定的收集、投放行为予以劝告、制止", .require⟩
theorem cases_c1ef0ed3419a_16 : Cases norm_c1ef0ed3419a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧农村生活垃圾。 -/
def norm_c1ef0ed3419a_19 : Norm := ⟨"任何单位和个人", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧农村生活垃圾", .forbid⟩
theorem cases_c1ef0ed3419a_19 : Cases norm_c1ef0ed3419a_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自将市外的生活垃圾转移到本市行政区域内倾倒或者处理。 -/
def norm_c1ef0ed3419a_21 : Norm := ⟨"任何单位和个人", "擅自将市外的生活垃圾转移到本市行政区域内倾倒或者处理", .forbid⟩
theorem cases_c1ef0ed3419a_21 : Cases norm_c1ef0ed3419a_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　县（区）农村环境卫生主管部门应当编制本行政区域内城乡生活垃圾处理专项规划，报本级人民政府批准后组织实施，并上报市农村环境卫生主管部门备案。 -/
def norm_c1ef0ed3419a_22 : Norm := ⟨"县（区）农村环境卫生主管部门", "编制本行政区域内城乡生活垃圾处理专项规划，报本级人民政府批准后组织实施，并上报市农村环境卫生主管部门备案", .require⟩
theorem cases_c1ef0ed3419a_22 : Cases norm_c1ef0ed3419a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县（区）人民政府应当根据城乡生活垃圾处理专项规划的要求，负责生活垃圾处理设施的选址。 -/
def norm_c1ef0ed3419a_23 : Norm := ⟨"县（区）人民政府", "根据城乡生活垃圾处理专项规划的要求，负责生活垃圾处理设施的选址", .require⟩
theorem cases_c1ef0ed3419a_23 : Cases norm_c1ef0ed3419a_23 .aligned .opposed := obligation _ _

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
-/
/- 原文节选　第十六条　教育主管部门应当完善教师人才培养机制，支持中小学省市教研基地、名校长工作室、名班主任工作室和名教师工作室的建设，并给予财政资金支持。 -/
def norm_f33efc3ecf96_16 : Norm := ⟨"教育主管部门", "完善教师人才培养机制，支持中小学省市教研基地、名校长工作室、名班主任工作室和名教师工作室的建设，并给予财政资金支持", .require⟩
theorem cases_f33efc3ecf96_16 : Cases norm_f33efc3ecf96_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　卫生健康主管部门应当完善医疗卫生人才培养机制，支持建立高层次医疗卫生专业人才培养基地、名中医工作室，加强重点学科带头人和中医药人才培养。 -/
def norm_f33efc3ecf96_17 : Norm := ⟨"卫生健康主管部门", "完善医疗卫生人才培养机制，支持建立高层次医疗卫生专业人才培养基地、名中医工作室，加强重点学科带头人和中医药人才培养", .require⟩
theorem cases_f33efc3ecf96_17 : Cases norm_f33efc3ecf96_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人才工作综合主管部门应当会同市人力资源社会保障主管部门根据经济社会发展需要，定期发布或者更新急需紧缺人才目录，确保人才引进与产业发展、岗位需求的紧密对接。 -/
def norm_f33efc3ecf96_21 : Norm := ⟨"市人才工作综合主管部门", "会同市人力资源社会保障主管部门根据经济社会发展需要，定期发布或者更新急需紧缺人才目录，确保人才引进与产业发展、岗位需求的紧密对接", .require⟩
theorem cases_f33efc3ecf96_21 : Cases norm_f33efc3ecf96_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　人力资源社会保障等主管部门应当对接用人单位人才需求，组织开展人才交流对接会、创新创业大赛等招才引智活动，精准引进各类人才。 -/
def norm_f33efc3ecf96_25 : Norm := ⟨"人力资源社会保障等主管部门", "对接用人单位人才需求，组织开展人才交流对接会、创新创业大赛等招才引智活动，精准引进各类人才", .require⟩
theorem cases_f33efc3ecf96_25 : Cases norm_f33efc3ecf96_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　人力资源社会保障主管部门应当按照国家和省有关规定推进职业资格、技能等级衔接职称制度，推进技能人才与专业技术人才职业资格互通。 -/
def norm_f33efc3ecf96_31 : Norm := ⟨"人力资源社会保障主管部门", "按照国家和省有关规定推进职业资格、技能等级衔接职称制度，推进技能人才与专业技术人才职业资格互通", .require⟩
theorem cases_f33efc3ecf96_31 : Cases norm_f33efc3ecf96_31 .aligned .opposed := obligation _ _

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
-/
/- 原文节选　第六条　各级人民政府及有关主管部门应当加强农业气候资源保护和开发利用的宣传、教育与培训，提升农业生产经营主体利用农业气候资源能力，引导农业生产经营主体根据气候变化调整种养模式、选择适宜的种养品种等。 -/
def norm_efb98bcf45d6_6 : Norm := ⟨"各级人民政府及有关主管部门", "加强农业气候资源保护和开发利用的宣传、教育与培训，提升农业生产经营主体利用农业气候资源能力，引导农业生产经营主体根据气候变化调整种养模式、选择适宜的种养品种等", .require⟩
theorem cases_efb98bcf45d6_6 : Cases norm_efb98bcf45d6_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当组织气象主管机构、农业农村等主管部门对本市农业气候资源状况开展调查和评估，编制以灯塔盆地为重点的本市农业气候资源区划，为保护和开发利用农业气候资源、促进农业高质量发展提供科学决策依据。 -/
def norm_efb98bcf45d6_8 : Norm := ⟨"市人民政府", "组织气象主管机构、农业农村等主管部门对本市农业气候资源状况开展调查和评估，编制以灯塔盆地为重点的本市农业气候资源区划，为保护和开发利用农业气候资源、促进农业高质量发展提供科学决策依据", .require⟩
theorem cases_efb98bcf45d6_8 : Cases norm_efb98bcf45d6_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当依据本市农业气候资源区划，合理规划农业气候资源开发利用发展方向，统筹开发利用区域农业气候资源，推进灯塔盆地国家现代农业示范区建设。 -/
def norm_efb98bcf45d6_9 : Norm := ⟨"市人民政府", "依据本市农业气候资源区划，合理规划农业气候资源开发利用发展方向，统筹开发利用区域农业气候资源，推进灯塔盆地国家现代农业示范区建设", .require⟩
theorem cases_efb98bcf45d6_9 : Cases norm_efb98bcf45d6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市气象主管机构应当加强气候变化和极端气候事件的监测，会同市农业农村主管部门组织开展气候变化对农业气候资源的影响评估，对本市行政区域未来一段时间内农业气候资源的拥有状况、分布和可利用程度、气候灾害的类型和出现机率等内容作出评估。 -/
def norm_efb98bcf45d6_11 : Norm := ⟨"市气象主管机构", "加强气候变化和极端气候事件的监测，会同市农业农村主管部门组织开展气候变化对农业气候资源的影响评估，对本市行政区域未来一段时间内农业气候资源的拥有状况、分布和可利用程度、气候灾害的类型和出现机率等内容作出评估", .require⟩
theorem cases_efb98bcf45d6_11 : Cases norm_efb98bcf45d6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市气象主管机构应当会同市农业农村等主管部门于每年第一季度向社会公开发布本市上一年度农业气候公报。 -/
def norm_efb98bcf45d6_12 : Norm := ⟨"市气象主管机构", "会同市农业农村等主管部门于每年第一季度向社会公开发布本市上一年度农业气候公报", .require⟩
theorem cases_efb98bcf45d6_12 : Cases norm_efb98bcf45d6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　气象主管机构应当加强农业气象灾害监测预报预警能力建设，会同农业农村、林业等主管部门建立联合调查会商和信息共享机制，开展农作物、畜牧水产等农业气象条件分析，及时发送气象预报预警信息，为农业生产经营主体提供分区域、分作物、分灾种的精细化特色农业气象服务。 -/
def norm_efb98bcf45d6_15 : Norm := ⟨"气象主管机构", "加强农业气象灾害监测预报预警能力建设，会同农业农村、林业等主管部门建立联合调查会商和信息共享机制，开展农作物、畜牧水产等农业气象条件分析，及时发送气象预报预警信息，为农业生产经营主体提供分区域、分作物、分灾种的精细化特色农业气象服务", .require⟩
theorem cases_efb98bcf45d6_15 : Cases norm_efb98bcf45d6_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　气象主管机构应当会同有关主管部门，收集、加工处理农产品生产区域的有关历史气象资料、现场气象资料、农作物生育期资料、地理信息资料等农产品气候品质评价资料。 -/
def norm_efb98bcf45d6_22 : Norm := ⟨"气象主管机构", "会同有关主管部门，收集、加工处理农产品生产区域的有关历史气象资料、现场气象资料、农作物生育期资料、地理信息资料等农产品气候品质评价资料", .require⟩
theorem cases_efb98bcf45d6_22 : Cases norm_efb98bcf45d6_22 .aligned .opposed := obligation _ _

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
-/
/- 原文节选　第九条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_e7f25b64f67b_9 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_e7f25b64f67b_9 : Cases norm_e7f25b64f67b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民代表大会常务委员会法制工作机构应当认真研究代表议案、建议、有关方面意见和论证情况，根据本市经济社会发展和民主法治建设的需要，按照加强重点领域、新兴领域等立法的要求，提出年度立法计划草案。 -/
def norm_e7f25b64f67b_15 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "认真研究代表议案、建议、有关方面意见和论证情况，根据本市经济社会发展和民主法治建设的需要，按照加强重点领域、新兴领域等立法的要求，提出年度立法计划草案", .require⟩
theorem cases_e7f25b64f67b_15 : Cases norm_e7f25b64f67b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　有关部门和单位应当根据年度立法计划的安排，按照起草工作要求，做好有关地方性法规草案的起草工作。 -/
def norm_e7f25b64f67b_19 : Norm := ⟨"有关部门和单位", "根据年度立法计划的安排，按照起草工作要求，做好有关地方性法规草案的起草工作", .require⟩
theorem cases_e7f25b64f67b_19 : Cases norm_e7f25b64f67b_19 .aligned .opposed := obligation _ _

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
-/
/- 原文节选　第十三条　市自然资源主管部门应当组织开展恐龙地质遗迹资源普查，查明恐龙地质遗迹赋存的地理范围、地质层位等情况。 -/
def norm_ba3344b437b2_13 : Norm := ⟨"市自然资源主管部门", "组织开展恐龙地质遗迹资源普查，查明恐龙地质遗迹赋存的地理范围、地质层位等情况", .require⟩
theorem cases_ba3344b437b2_13 : Cases norm_ba3344b437b2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市自然资源主管部门应当组织制定恐龙地质遗迹规范图解说明，为恐龙化石等地质遗迹的鉴别提供技术指引。 -/
def norm_ba3344b437b2_14 : Norm := ⟨"市自然资源主管部门", "组织制定恐龙地质遗迹规范图解说明，为恐龙化石等地质遗迹的鉴别提供技术指引", .require⟩
theorem cases_ba3344b437b2_14 : Cases norm_ba3344b437b2_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　恐龙化石收藏单位应当符合有关法律法规规定的条件，保障所收藏的恐龙化石安全。 -/
def norm_ba3344b437b2_19 : Norm := ⟨"恐龙化石收藏单位", "符合有关法律法规规定的条件，保障所收藏的恐龙化石安全", .require⟩
theorem cases_ba3344b437b2_19 : Cases norm_ba3344b437b2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　恐龙化石收藏单位应当建立本单位收藏的恐龙化石档案并对其真实性负责，如实对恐龙化石作出描述和标注，根据收藏情况变化及时更新档案。 -/
def norm_ba3344b437b2_20 : Norm := ⟨"恐龙化石收藏单位", "建立本单位收藏的恐龙化石档案并对其真实性负责，如实对恐龙化石作出描述和标注，根据收藏情况变化及时更新档案", .require⟩
theorem cases_ba3344b437b2_20 : Cases norm_ba3344b437b2_20 .aligned .opposed := obligation _ _

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
-/
/- 原文节选　第六条　市人民政府应当建立健全扬尘污染防治监督管理投诉和举报工作制度，向社会公布统一的投诉和举报电话、电子邮箱等，明确受理范围和职责。 -/
def norm_e5f345f5d0d8_6 : Norm := ⟨"市人民政府", "建立健全扬尘污染防治监督管理投诉和举报工作制度，向社会公布统一的投诉和举报电话、电子邮箱等，明确受理范围和职责", .require⟩
theorem cases_e5f345f5d0d8_6 : Cases norm_e5f345f5d0d8_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　负有扬尘污染防治监督管理职责的部门应当支持法律规定的机关或者有关组织提起环境公益诉讼，为环境公益诉讼提起人查询、复制相关材料等提供便利。 -/
def norm_e5f345f5d0d8_9 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "支持法律规定的机关或者有关组织提起环境公益诉讼，为环境公益诉讼提起人查询、复制相关材料等提供便利", .require⟩
theorem cases_e5f345f5d0d8_9 : Cases norm_e5f345f5d0d8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　施工单位应当就施工项目制定具体的扬尘污染防治实施方案，在方案中明确施工工地周围的保洁责任区。 -/
def norm_e5f345f5d0d8_11 : Norm := ⟨"施工单位", "就施工项目制定具体的扬尘污染防治实施方案，在方案中明确施工工地周围的保洁责任区", .require⟩
theorem cases_e5f345f5d0d8_11 : Cases norm_e5f345f5d0d8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　监理单位应当将施工扬尘污染防治纳入监理范围，对施工单位扬尘设施设置和防治措施落实情况进行监理。 -/
def norm_e5f345f5d0d8_12 : Norm := ⟨"监理单位", "将施工扬尘污染防治纳入监理范围，对施工单位扬尘设施设置和防治措施落实情况进行监理", .require⟩
theorem cases_e5f345f5d0d8_12 : Cases norm_e5f345f5d0d8_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当将扬尘污染防治纳入环境监管网格化管理，按照属地管理、分级负责、全面覆盖、责任到人的原则，实行基层网格化监管，明确各级网格监管对象、监管责任人、监管任务和职责。 -/
def norm_e5f345f5d0d8_21 : Norm := ⟨"各级人民政府", "将扬尘污染防治纳入环境监管网格化管理，按照属地管理、分级负责、全面覆盖、责任到人的原则，实行基层网格化监管，明确各级网格监管对象、监管责任人、监管任务和职责", .require⟩
theorem cases_e5f345f5d0d8_21 : Cases norm_e5f345f5d0d8_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　负有扬尘污染防治监督管理职责的部门应当建立日常巡查制度，加强对扬尘污染的日常监督和现场检查。 -/
def norm_e5f345f5d0d8_23 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "建立日常巡查制度，加强对扬尘污染的日常监督和现场检查", .require⟩
theorem cases_e5f345f5d0d8_23 : Cases norm_e5f345f5d0d8_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　负有扬尘污染防治监督管理职责的主管部门应当依法及时向社会公开扬尘污染信息。 -/
def norm_e5f345f5d0d8_26 : Norm := ⟨"负有扬尘污染防治监督管理职责的主管部门", "依法及时向社会公开扬尘污染信息", .require⟩
theorem cases_e5f345f5d0d8_26 : Cases norm_e5f345f5d0d8_26 .aligned .opposed := obligation _ _

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
-/
/- 原文节选　第十七条　农业农村主管部门应当指导渔业产业结构、布局调整和标准化工作，指导水产健康养殖，通过定期和随机抽查等方式对渔业生产中投料施肥用药等投入品进行检查。 -/
def norm_55b6f8f85cc9_17 : Norm := ⟨"农业农村主管部门", "指导渔业产业结构、布局调整和标准化工作，指导水产健康养殖，通过定期和随机抽查等方式对渔业生产中投料施肥用药等投入品进行检查", .require⟩
theorem cases_55b6f8f85cc9_17 : Cases norm_55b6f8f85cc9_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当依据新丰江水库水生态环境质量状况和承载能力，在编制船舶总量控制有关规划或者方案时明确各类船舶数量控制、投放实施步骤等内容，并向社会公布。 -/
def norm_55b6f8f85cc9_21 : Norm := ⟨"市人民政府", "依据新丰江水库水生态环境质量状况和承载能力，在编制船舶总量控制有关规划或者方案时明确各类船舶数量控制、投放实施步骤等内容，并向社会公布", .require⟩
theorem cases_55b6f8f85cc9_21 : Cases norm_55b6f8f85cc9_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当会同韶关市人民政府共同建立联席会议制度，统筹协调新丰江流域饮用水水源保护、生态补偿、水污染突发事件等重大事项，协商解决新丰江流域保护重大问题。 -/
def norm_55b6f8f85cc9_30 : Norm := ⟨"市人民政府", "会同韶关市人民政府共同建立联席会议制度，统筹协调新丰江流域饮用水水源保护、生态补偿、水污染突发事件等重大事项，协商解决新丰江流域保护重大问题", .require⟩
theorem cases_55b6f8f85cc9_30 : Cases norm_55b6f8f85cc9_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当会同韶关市人民政府建立新丰江流域生态环境、水文、气象、自然灾害等信息共享机制，加强水质、水量等监测站点的统筹布局和联合监测，实现信息共享。 -/
def norm_55b6f8f85cc9_31 : Norm := ⟨"市人民政府", "会同韶关市人民政府建立新丰江流域生态环境、水文、气象、自然灾害等信息共享机制，加强水质、水量等监测站点的统筹布局和联合监测，实现信息共享", .require⟩
theorem cases_55b6f8f85cc9_31 : Cases norm_55b6f8f85cc9_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当会同韶关市人民政府共同加强新丰江流域水质、自然资源、生态环境保护等的联动执法，协调处理跨行政区域的水污染纠纷。 -/
def norm_55b6f8f85cc9_33 : Norm := ⟨"市人民政府", "会同韶关市人民政府共同加强新丰江流域水质、自然资源、生态环境保护等的联动执法，协调处理跨行政区域的水污染纠纷", .require⟩
theorem cases_55b6f8f85cc9_33 : Cases norm_55b6f8f85cc9_33 .aligned .opposed := obligation _ _

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
-/
/- 原文节选　第九条　各级人民政府及其有关部门应当采取多种形式加强向社会宣传普及暴雨灾害预警与响应知识，提高公众应对暴雨灾害的意识和能力。 -/
def norm_6d983bd94006_9 : Norm := ⟨"各级人民政府及其有关部门", "采取多种形式加强向社会宣传普及暴雨灾害预警与响应知识，提高公众应对暴雨灾害的意识和能力", .require⟩
theorem cases_6d983bd94006_9 : Cases norm_6d983bd94006_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级三防指挥部及其成员单位应当根据暴雨天气预警及灾情发展，加强值班值守，按照应急预案及时采取相应的响应措施，做好防御工作。 -/
def norm_6d983bd94006_15 : Norm := ⟨"各级三防指挥部及其成员单位", "根据暴雨天气预警及灾情发展，加强值班值守，按照应急预案及时采取相应的响应措施，做好防御工作", .require⟩
theorem cases_6d983bd94006_15 : Cases norm_6d983bd94006_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　企业应当根据险情采取必要措施，妥善做好危险化学品、工业废水等管理及防泄漏污染工作，切实保障生命财产安全，保护生态环境。 -/
def norm_6d983bd94006_21 : Norm := ⟨"企业", "根据险情采取必要措施，妥善做好危险化学品、工业废水等管理及防泄漏污染工作，切实保障生命财产安全，保护生态环境", .require⟩
theorem cases_6d983bd94006_21 : Cases norm_6d983bd94006_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当组建应急救援队伍，配备交通、通信、照明、救生器材等必要的救援装备。 -/
def norm_6d983bd94006_24 : Norm := ⟨"各级人民政府", "组建应急救援队伍，配备交通、通信、照明、救生器材等必要的救援装备", .require⟩
theorem cases_6d983bd94006_24 : Cases norm_6d983bd94006_24 .aligned .opposed := obligation _ _

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
-/
/- 原文节选　第八条　电力行政主管部门应当会同自然资源、生态环境、住房城乡建设、交通运输、水务、农业农村、林业等主管部门和供电企业，按照有关规定组织编制电网专项规划，报人民政府批准后依法公布实施，并在政府网站长期公告，供社会公众查询。 -/
def norm_b7c49c099cb0_8 : Norm := ⟨"电力行政主管部门", "会同自然资源、生态环境、住房城乡建设、交通运输、水务、农业农村、林业等主管部门和供电企业，按照有关规定组织编制电网专项规划，报人民政府批准后依法公布实施，并在政府网站长期公告，供社会公众查询", .require⟩
theorem cases_b7c49c099cb0_8 : Cases norm_b7c49c099cb0_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　电力行政主管部门应当引导各类电源项目安全、有序、多元、协同发展，合理安排电源、电网项目的时序进度，为电源、电网工程同步规划、同步实施、同步投产创造条件。 -/
def norm_b7c49c099cb0_9 : Norm := ⟨"电力行政主管部门", "引导各类电源项目安全、有序、多元、协同发展，合理安排电源、电网项目的时序进度，为电源、电网工程同步规划、同步实施、同步投产创造条件", .require⟩
theorem cases_b7c49c099cb0_9 : Cases norm_b7c49c099cb0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　自然资源主管部门应当按照规划土地行政审批体制改革的基本要求，精简电网建设项目用地、规划审批事项，优化审批流程。 -/
def norm_b7c49c099cb0_12 : Norm := ⟨"自然资源主管部门", "按照规划土地行政审批体制改革的基本要求，精简电网建设项目用地、规划审批事项，优化审批流程", .require⟩
theorem cases_b7c49c099cb0_12 : Cases norm_b7c49c099cb0_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　道路主管部门应当在新建、改建、扩建道路时同步建设综合管廊或者预留电力管沟，合理安排管线工程施工时序，避免重复挖掘道路。 -/
def norm_b7c49c099cb0_16 : Norm := ⟨"道路主管部门", "在新建、改建、扩建道路时同步建设综合管廊或者预留电力管沟，合理安排管线工程施工时序，避免重复挖掘道路", .require⟩
theorem cases_b7c49c099cb0_16 : Cases norm_b7c49c099cb0_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　行政机关不得要求供电企业对居民生活采取停止供电措施强制居民用户履行相关行政决定。 -/
def norm_b7c49c099cb0_27 : Norm := ⟨"行政机关", "要求供电企业对居民生活采取停止供电措施强制居民用户履行相关行政决定", .forbid⟩
theorem cases_b7c49c099cb0_27 : Cases norm_b7c49c099cb0_27 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　供电企业应当对其产权范围内的供电设施履行安全运行维护义务，定期进行巡检，及时消除设备缺陷和隐患，并做好工作记录。 -/
def norm_b7c49c099cb0_28 : Norm := ⟨"供电企业", "对其产权范围内的供电设施履行安全运行维护义务，定期进行巡检，及时消除设备缺陷和隐患，并做好工作记录", .require⟩
theorem cases_b7c49c099cb0_28 : Cases norm_b7c49c099cb0_28 .aligned .opposed := obligation _ _

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
-/
/- 原文节选　第八条　市人民政府应当设立革命旧址保护专家委员会，负责提供与革命旧址保护、管理和利用工作有关的咨询、论证、评审服务和专业指导。 -/
def norm_3639ae57cd04_8 : Norm := ⟨"市人民政府", "设立革命旧址保护专家委员会，负责提供与革命旧址保护、管理和利用工作有关的咨询、论证、评审服务和专业指导", .require⟩
theorem cases_3639ae57cd04_8 : Cases norm_3639ae57cd04_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县（区）文化行政主管部门应当根据保护名录，建立革命旧址档案和信息管理数据库，报市文化行政主管部门备案。 -/
def norm_3639ae57cd04_19 : Norm := ⟨"县（区）文化行政主管部门", "根据保护名录，建立革命旧址档案和信息管理数据库，报市文化行政主管部门备案", .require⟩
theorem cases_3639ae57cd04_19 : Cases norm_3639ae57cd04_19 .aligned .opposed := obligation _ _

end LocalLaw.Duty
