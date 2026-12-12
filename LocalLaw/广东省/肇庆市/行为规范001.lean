import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
-/
/- 原文节选　第十三条　水产养殖经营者应当科学确定养殖品种、规模、密度和养殖方式，建设与养殖水体和生产能力相适应的尾水处理设施，采取物理、生物等方法进行生态化处理，确保水产养殖尾水排放符合国家和省的标准。 -/
def norm_9a6424013e15_13 : Norm := ⟨"水产养殖经营者", "科学确定养殖品种、规模、密度和养殖方式，建设与养殖水体和生产能力相适应的尾水处理设施，采取物理、生物等方法进行生态化处理，确保水产养殖尾水排放符合国家和省的标准", .require⟩
theorem cases_9a6424013e15_13 : Cases norm_9a6424013e15_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　农业生产经营者应当科学、合理地施用化肥、农药。 -/
def norm_9a6424013e15_16 : Norm := ⟨"农业生产经营者", "科学、合理地施用化肥、农药", .require⟩
theorem cases_9a6424013e15_16 : Cases norm_9a6424013e15_16 .aligned .opposed := obligation _ _

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
-/
/- 原文节选　第四条　市人民政府和端砚石资源所在地县级人民政府应当加强端砚石资源的保护工作，将端砚石资源保护和管理工作纳入国民经济和社会发展规划，每年将端砚石资源保护经费纳入财政预算。 -/
def norm_a743344a668c_4 : Norm := ⟨"市人民政府和端砚石资源所在地县级人民政府", "加强端砚石资源的保护工作，将端砚石资源保护和管理工作纳入国民经济和社会发展规划，每年将端砚石资源保护经费纳入财政预算", .require⟩
theorem cases_a743344a668c_4 : Cases norm_a743344a668c_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　端砚行业组织应当发挥行业自律和监督作用，配合政府有关部门做好端砚石资源保护工作。 -/
def norm_a743344a668c_6 : Norm := ⟨"端砚行业组织", "发挥行业自律和监督作用，配合政府有关部门做好端砚石资源保护工作", .require⟩
theorem cases_a743344a668c_6 : Cases norm_a743344a668c_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市自然资源主管部门应当依据市矿产资源总体规划编制端砚石资源专项规划，设立端砚石资源保护区，经市人民政府审核，并报经省自然资源主管部门同意后公布实施。 -/
def norm_a743344a668c_8 : Norm := ⟨"市自然资源主管部门", "依据市矿产资源总体规划编制端砚石资源专项规划，设立端砚石资源保护区，经市人民政府审核，并报经省自然资源主管部门同意后公布实施", .require⟩
theorem cases_a743344a668c_8 : Cases norm_a743344a668c_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市自然资源主管部门应当在端砚石资源保护区的显著位置设立保护标识，并进行维护。 -/
def norm_a743344a668c_9 : Norm := ⟨"市自然资源主管部门", "在端砚石资源保护区的显著位置设立保护标识，并进行维护", .require⟩
theorem cases_a743344a668c_9 : Cases norm_a743344a668c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市自然资源主管部门应当根据端砚石资源专项规划，组织制定限制开采区端砚石资源年度开采计划，报市人民政府批准实施。 -/
def norm_a743344a668c_14 : Norm := ⟨"市自然资源主管部门", "根据端砚石资源专项规划，组织制定限制开采区端砚石资源年度开采计划，报市人民政府批准实施", .require⟩
theorem cases_a743344a668c_14 : Cases norm_a743344a668c_14 .aligned .opposed := obligation _ _

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
-/
/- 原文节选　第三十二条　行政执法机关应当根据不同领域特点、风险等级和市场主体信用水平采取分类监管措施。 -/
def norm_6712f5221ae7_32 : Norm := ⟨"行政执法机关", "根据不同领域特点、风险等级和市场主体信用水平采取分类监管措施", .require⟩
theorem cases_6712f5221ae7_32 : Cases norm_6712f5221ae7_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　行政机关应当根据违法行为的事实、性质、情节以及社会危害程度等，制定行政处罚裁量基准并向社会公布。 -/
def norm_6712f5221ae7_33 : Norm := ⟨"行政机关", "根据违法行为的事实、性质、情节以及社会危害程度等，制定行政处罚裁量基准并向社会公布", .require⟩
theorem cases_6712f5221ae7_33 : Cases norm_6712f5221ae7_33 .aligned .opposed := obligation _ _

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
-/
/- 原文节选　第六条　供电企业应当根据本市国民经济和社会发展需要开展供电设施建设与改造工作，支持和配合地方重大项目建设的用电需求，依法保障电力供应。 -/
def norm_0ce5bdf6fc37_6 : Norm := ⟨"供电企业", "根据本市国民经济和社会发展需要开展供电设施建设与改造工作，支持和配合地方重大项目建设的用电需求，依法保障电力供应", .require⟩
theorem cases_0ce5bdf6fc37_6 : Cases norm_0ce5bdf6fc37_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　供电企业应当按照法律法规和供用电合同约定，对本供电营业区内的用户安全用电进行抽查。 -/
def norm_0ce5bdf6fc37_22 : Norm := ⟨"供电企业", "按照法律法规和供用电合同约定，对本供电营业区内的用户安全用电进行抽查", .require⟩
theorem cases_0ce5bdf6fc37_22 : Cases norm_0ce5bdf6fc37_22 .aligned .opposed := obligation _ _

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
-/
/- 原文节选　第五条　市人民政府应当制定并公布本市基本养老服务清单，根据不同老年人群体，分类提供养老保障、生活照料、康复照护、社会救助等服务。 -/
def norm_f491f052fffd_5 : Norm := ⟨"市人民政府", "制定并公布本市基本养老服务清单，根据不同老年人群体，分类提供养老保障、生活照料、康复照护、社会救助等服务", .require⟩
theorem cases_f491f052fffd_5 : Cases norm_f491f052fffd_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　住宅建设项目的建设单位应当按照核准的规划条件要求配套建设社区养老服务设施，与住宅建设项目同步规划、同步建设、同步验收、同步交付使用。 -/
def norm_f491f052fffd_10 : Norm := ⟨"住宅建设项目的建设单位", "按照核准的规划条件要求配套建设社区养老服务设施，与住宅建设项目同步规划、同步建设、同步验收、同步交付使用", .require⟩
theorem cases_f491f052fffd_10 : Cases norm_f491f052fffd_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　政府设立的养老机构应当优先保障经济困难的孤寡、失能或者部分失能、高龄、计划生育特殊家庭老年人以及特困老年人、最低生活保障家庭老年人、低收入老年人等特殊困难老年人养老服务需求。 -/
def norm_f491f052fffd_27 : Norm := ⟨"政府设立的养老机构", "优先保障经济困难的孤寡、失能或者部分失能、高龄、计划生育特殊家庭老年人以及特困老年人、最低生活保障家庭老年人、低收入老年人等特殊困难老年人养老服务需求", .require⟩
theorem cases_f491f052fffd_27 : Cases norm_f491f052fffd_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　养老机构应当建立入院评估制度，对入住老年人的身心状况进行测评，制订分级照护服务计划，并根据老年人的身心变化动态调整。 -/
def norm_f491f052fffd_29 : Norm := ⟨"养老机构", "建立入院评估制度，对入住老年人的身心状况进行测评，制订分级照护服务计划，并根据老年人的身心变化动态调整", .require⟩
theorem cases_f491f052fffd_29 : Cases norm_f491f052fffd_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　养老机构应当配备与服务、运营相适应的管理人员和专业技术人员，聘请具备相应从业条件的人员，按照不同护理等级配备规定数量的养老护理人员。 -/
def norm_f491f052fffd_30 : Norm := ⟨"养老机构", "配备与服务、运营相适应的管理人员和专业技术人员，聘请具备相应从业条件的人员，按照不同护理等级配备规定数量的养老护理人员", .require⟩
theorem cases_f491f052fffd_30 : Cases norm_f491f052fffd_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　养老机构应当根据实际成本、社会承受能力等，遵循公平、合法和诚实信用的原则，合理确定收费。 -/
def norm_f491f052fffd_31 : Norm := ⟨"养老机构", "根据实际成本、社会承受能力等，遵循公平、合法和诚实信用的原则，合理确定收费", .require⟩
theorem cases_f491f052fffd_31 : Cases norm_f491f052fffd_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　养老机构应当建立老年人健康和信息档案，收集并妥善保管服务合同等相关资料。 -/
def norm_f491f052fffd_32 : Norm := ⟨"养老机构", "建立老年人健康和信息档案，收集并妥善保管服务合同等相关资料", .require⟩
theorem cases_f491f052fffd_32 : Cases norm_f491f052fffd_32 .aligned .opposed := obligation _ _

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
-/
/- 原文节选　第六条　村民委员会应当协助和配合乡镇人民政府（街道办事处）组织开展农村人居环境治理工作。 -/
def norm_2049b3595901_6 : Norm := ⟨"村民委员会", "协助和配合乡镇人民政府（街道办事处）组织开展农村人居环境治理工作", .require⟩
theorem cases_2049b3595901_6 : Cases norm_2049b3595901_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当以污水减量化、分类就地处理、循环利用为导向，健全农村生活污水治理机制，明确重点区域，因地制宜实施治理管控，强化建设运维管理，统筹推进农村生活污水治理。 -/
def norm_2049b3595901_30 : Norm := ⟨"各级人民政府", "以污水减量化、分类就地处理、循环利用为导向，健全农村生活污水治理机制，明确重点区域，因地制宜实施治理管控，强化建设运维管理，统筹推进农村生活污水治理", .require⟩
theorem cases_2049b3595901_30 : Cases norm_2049b3595901_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　乡镇人民政府（街道办事处）和村民委员会应当按照规划保障公共绿地用地，鼓励和组织村民选用乡土树种、林木良种在农户房前屋后院内、村道巷道、村边水边、空地闲地开展村庄绿化美化活动，引导形成兼具生产性和观赏性的特色乡村景观。 -/
def norm_2049b3595901_41 : Norm := ⟨"乡镇人民政府（街道办事处）和村民委员会", "按照规划保障公共绿地用地，鼓励和组织村民选用乡土树种、林木良种在农户房前屋后院内、村道巷道、村边水边、空地闲地开展村庄绿化美化活动，引导形成兼具生产性和观赏性的特色乡村景观", .require⟩
theorem cases_2049b3595901_41 : Cases norm_2049b3595901_41 .aligned .opposed := obligation _ _

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
-/
/- 原文节选　第十五条　市人民代表大会常务委员会法制工作机构应当综合研究代表议案、建议、有关方面意见和论证情况，根据经济社会发展和民主法治建设的需要，提出立法规划草案和立法计划草案。 -/
def norm_b2c79f8cedf7_15 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "综合研究代表议案、建议、有关方面意见和论证情况，根据经济社会发展和民主法治建设的需要，提出立法规划草案和立法计划草案", .require⟩
theorem cases_b2c79f8cedf7_15 : Cases norm_b2c79f8cedf7_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　有关部门和单位应当根据立法计划的安排，按照起草工作要求，做好有关地方性法规草案的起草工作，按时提出地方性法规草案稿。 -/
def norm_b2c79f8cedf7_19 : Norm := ⟨"有关部门和单位", "根据立法计划的安排，按照起草工作要求，做好有关地方性法规草案的起草工作，按时提出地方性法规草案稿", .require⟩
theorem cases_b2c79f8cedf7_19 : Cases norm_b2c79f8cedf7_19 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　市人民代表大会常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_b2c79f8cedf7_60 : Norm := ⟨"市人民代表大会常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_b2c79f8cedf7_60 : Cases norm_b2c79f8cedf7_60 .aligned .opposed := obligation _ _

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
-/
/- 原文节选　第六条　市人民政府应当设立历史文化名城保护专家库，参与历史文化名城保护对象的认定、调整、撤销和保护规划的评审以及其他历史文化名城保护相关事项的专业论证，为市、县（市、区）人民政府及其相关部门决策提供咨询意见。 -/
def norm_89a2459f3a48_6 : Norm := ⟨"市人民政府", "设立历史文化名城保护专家库，参与历史文化名城保护对象的认定、调整、撤销和保护规划的评审以及其他历史文化名城保护相关事项的专业论证，为市、县（市、区）人民政府及其相关部门决策提供咨询意见", .require⟩
theorem cases_89a2459f3a48_6 : Cases norm_89a2459f3a48_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　保护对象主管部门应当建立保护对象档案，进行数字化管理并动态维护更新。 -/
def norm_89a2459f3a48_21 : Norm := ⟨"保护对象主管部门", "建立保护对象档案，进行数字化管理并动态维护更新", .require⟩
theorem cases_89a2459f3a48_21 : Cases norm_89a2459f3a48_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　保护对象主管部门应当利用视频监控、遥感监测等手段对保护对象进行监测，及时发现、依法制止和处理破坏保护对象或者擅自设置、移动、涂改、损毁保护标志等违法行为。 -/
def norm_89a2459f3a48_25 : Norm := ⟨"保护对象主管部门", "利用视频监控、遥感监测等手段对保护对象进行监测，及时发现、依法制止和处理破坏保护对象或者擅自设置、移动、涂改、损毁保护标志等违法行为", .require⟩
theorem cases_89a2459f3a48_25 : Cases norm_89a2459f3a48_25 .aligned .opposed := obligation _ _

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
-/
/- 原文节选　第二十条　任何单位和个人不得破坏城市道路上设置的各种井盖、沟盖及其他市政设施。 -/
def norm_6d9a4a2ff15a_20 : Norm := ⟨"任何单位和个人", "破坏城市道路上设置的各种井盖、沟盖及其他市政设施", .forbid⟩
theorem cases_6d9a4a2ff15a_20 : Cases norm_6d9a4a2ff15a_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　任何单位和个人不得在城市建（构）筑物、设施以及树木上涂写、刻画。 -/
def norm_6d9a4a2ff15a_25 : Norm := ⟨"任何单位和个人", "在城市建（构）筑物、设施以及树木上涂写、刻画", .forbid⟩
theorem cases_6d9a4a2ff15a_25 : Cases norm_6d9a4a2ff15a_25 .opposed .aligned := prohibition _ _

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
-/
/- 原文节选　第七条　居（村）民委员会应当协助做好城市生活垃圾分类管理工作，宣传、引导辖区内的单位和个人参与生活垃圾分类投放、源头减量工作。 -/
def norm_6b16d6615c3e_7 : Norm := ⟨"居（村）民委员会", "协助做好城市生活垃圾分类管理工作，宣传、引导辖区内的单位和个人参与生活垃圾分类投放、源头减量工作", .require⟩
theorem cases_6b16d6615c3e_7 : Cases norm_6b16d6615c3e_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　单位和个人应当践行简约适度、绿色低碳的生活工作方式，增强生态环境保护意识，养成生活垃圾分类投放和源头减量习惯，承担生活垃圾产生者责任。 -/
def norm_6b16d6615c3e_9 : Norm := ⟨"单位和个人", "践行简约适度、绿色低碳的生活工作方式，增强生态环境保护意识，养成生活垃圾分类投放和源头减量习惯，承担生活垃圾产生者责任", .require⟩
theorem cases_6b16d6615c3e_9 : Cases norm_6b16d6615c3e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　单位和个人应当按照分类投放规定把生活垃圾投放到指定的收集容器。 -/
def norm_6b16d6615c3e_14 : Norm := ⟨"单位和个人", "按照分类投放规定把生活垃圾投放到指定的收集容器", .require⟩
theorem cases_6b16d6615c3e_14 : Cases norm_6b16d6615c3e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　城市生活垃圾收集单位应当按照国家和省、市环境卫生作业标准和规范对生活垃圾进行分类收集。 -/
def norm_6b16d6615c3e_17 : Norm := ⟨"城市生活垃圾收集单位", "按照国家和省、市环境卫生作业标准和规范对生活垃圾进行分类收集", .require⟩
theorem cases_6b16d6615c3e_17 : Cases norm_6b16d6615c3e_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得破坏生活垃圾收集、转运和处理设施。 -/
def norm_6b16d6615c3e_23 : Norm := ⟨"任何单位和个人", "破坏生活垃圾收集、转运和处理设施", .forbid⟩
theorem cases_6b16d6615c3e_23 : Cases norm_6b16d6615c3e_23 .opposed .aligned := prohibition _ _

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
-/
/- 原文节选　第六条　市人民政府应当建立健全扬尘污染防治监督管理投诉、举报和奖励工作制度。 -/
def norm_7915c59f7f4d_6 : Norm := ⟨"市人民政府", "建立健全扬尘污染防治监督管理投诉、举报和奖励工作制度", .require⟩
theorem cases_7915c59f7f4d_6 : Cases norm_7915c59f7f4d_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及其有关行政主管部门应当加强扬尘污染防治法律法规的宣传教育，增强公众自觉遵守扬尘污染防治法律法规的意识。 -/
def norm_7915c59f7f4d_7 : Norm := ⟨"各级人民政府及其有关行政主管部门", "加强扬尘污染防治法律法规的宣传教育，增强公众自觉遵守扬尘污染防治法律法规的意识", .require⟩
theorem cases_7915c59f7f4d_7 : Cases norm_7915c59f7f4d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当将扬尘污染防治纳入环境监管网格化管理，按照属地管理、分级负责、全面覆盖、责任到人的原则，实行市、县（市、区）、镇（街）、村（社区）四级网格化监管，明确各级网格监管对象、监管责任人、监管任务和职责。 -/
def norm_7915c59f7f4d_10 : Norm := ⟨"各级人民政府", "将扬尘污染防治纳入环境监管网格化管理，按照属地管理、分级负责、全面覆盖、责任到人的原则，实行市、县（市、区）、镇（街）、村（社区）四级网格化监管，明确各级网格监管对象、监管责任人、监管任务和职责", .require⟩
theorem cases_7915c59f7f4d_10 : Cases norm_7915c59f7f4d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　负有扬尘污染防治监督管理职责的行政主管部门应当根据当地扬尘污染防治要求，按照各自职责制定实施方案并组织落实，依法加强扬尘污染监管，在建设项目生态环境影响评价、施工许可等审批环节督促责任单位完善扬尘污染防治方案、落实扬尘污染防治措施、确定扬尘污染防治费用。 -/
def norm_7915c59f7f4d_13 : Norm := ⟨"负有扬尘污染防治监督管理职责的行政主管部门", "根据当地扬尘污染防治要求，按照各自职责制定实施方案并组织落实，依法加强扬尘污染监管，在建设项目生态环境影响评价、施工许可等审批环节督促责任单位完善扬尘污染防治方案、落实扬尘污染防治措施、确定扬尘污染防治费用", .require⟩
theorem cases_7915c59f7f4d_13 : Cases norm_7915c59f7f4d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生态环境主管部门应当结合城市大气质量管理的要求，会同交通运输、住房和城乡建设、城市管理和综合执法等行政主管部门建立施工工地管理清单，将施工工地扬尘防治纳入文明施工管理范畴，确定并公布本行政区域内重点扬尘污染工地名录。 -/
def norm_7915c59f7f4d_15 : Norm := ⟨"生态环境主管部门", "结合城市大气质量管理的要求，会同交通运输、住房和城乡建设、城市管理和综合执法等行政主管部门建立施工工地管理清单，将施工工地扬尘防治纳入文明施工管理范畴，确定并公布本行政区域内重点扬尘污染工地名录", .require⟩
theorem cases_7915c59f7f4d_15 : Cases norm_7915c59f7f4d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　负有扬尘污染防治监督管理职责的行政主管部门应当及时向社会公开扬尘污染信息。 -/
def norm_7915c59f7f4d_16 : Norm := ⟨"负有扬尘污染防治监督管理职责的行政主管部门", "及时向社会公开扬尘污染信息", .require⟩
theorem cases_7915c59f7f4d_16 : Cases norm_7915c59f7f4d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　负有扬尘污染防治监督管理职责的行政主管部门应当建立日常巡查制度，加强对扬尘污染防治的日常监督和现场检查。 -/
def norm_7915c59f7f4d_17 : Norm := ⟨"负有扬尘污染防治监督管理职责的行政主管部门", "建立日常巡查制度，加强对扬尘污染防治的日常监督和现场检查", .require⟩
theorem cases_7915c59f7f4d_17 : Cases norm_7915c59f7f4d_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　施工单位应当制定具体扬尘污染防治实施方案、扬尘污染防治应急方案和扬尘污染防治费用支出明细预算，落实扬尘污染防治措施，建立扬尘污染防治措施的实施情况台账，并将扬尘污染防治费用专项使用。 -/
def norm_7915c59f7f4d_20 : Norm := ⟨"施工单位", "制定具体扬尘污染防治实施方案、扬尘污染防治应急方案和扬尘污染防治费用支出明细预算，落实扬尘污染防治措施，建立扬尘污染防治措施的实施情况台账，并将扬尘污染防治费用专项使用", .require⟩
theorem cases_7915c59f7f4d_20 : Cases norm_7915c59f7f4d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　监理单位应当将施工扬尘污染防治纳入监理范围，对施工单位扬尘设施设置和防治措施落实情况进行监理。 -/
def norm_7915c59f7f4d_21 : Norm := ⟨"监理单位", "将施工扬尘污染防治纳入监理范围，对施工单位扬尘设施设置和防治措施落实情况进行监理", .require⟩
theorem cases_7915c59f7f4d_21 : Cases norm_7915c59f7f4d_21 .aligned .opposed := obligation _ _

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
-/
/- 原文节选　第十一条　全市各级行政机关应当依法行政，实施简政放权、放管结合、优化服务，提高行政效能，在文明行为促进工作中发挥引领示范作用。 -/
def norm_72aa8655c830_11 : Norm := ⟨"全市各级行政机关", "依法行政，实施简政放权、放管结合、优化服务，提高行政效能，在文明行为促进工作中发挥引领示范作用", .require⟩
theorem cases_72aa8655c830_11 : Cases norm_72aa8655c830_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　医疗卫生机构应当加强医务人员职业道德建设，优化工作流程，落实便民措施，加强医患沟通，提升服务质量。 -/
def norm_72aa8655c830_17 : Norm := ⟨"医疗卫生机构", "加强医务人员职业道德建设，优化工作流程，落实便民措施，加强医患沟通，提升服务质量", .require⟩
theorem cases_72aa8655c830_17 : Cases norm_72aa8655c830_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当制定激励措施，对因文明行为或者在文明行为促进工作中受到县级以上表彰或者奖励的公民在信用查询、公共服务、创新创业、民生保障、生活服务和评先评优等方面实施联合激励。 -/
def norm_72aa8655c830_32 : Norm := ⟨"市人民政府", "制定激励措施，对因文明行为或者在文明行为促进工作中受到县级以上表彰或者奖励的公民在信用查询、公共服务、创新创业、民生保障、生活服务和评先评优等方面实施联合激励", .require⟩
theorem cases_72aa8655c830_32 : Cases norm_72aa8655c830_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　全市各级人民政府及有关部门应当培育乡风文明，推进美丽乡村建设。 -/
def norm_72aa8655c830_37 : Norm := ⟨"全市各级人民政府及有关部门", "培育乡风文明，推进美丽乡村建设", .require⟩
theorem cases_72aa8655c830_37 : Cases norm_72aa8655c830_37 .aligned .opposed := obligation _ _

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
-/
/- 原文节选　第四条　市人民政府应当将七星岩景区保护管理工作纳入国民经济和社会发展规划，所需经费列入本级财政预算予以保障，统筹协调好城市建设与保护风景名胜资源及自然环境永续利用之间的关系。 -/
def norm_ee056cda4e03_4 : Norm := ⟨"市人民政府", "将七星岩景区保护管理工作纳入国民经济和社会发展规划，所需经费列入本级财政预算予以保障，统筹协调好城市建设与保护风景名胜资源及自然环境永续利用之间的关系", .require⟩
theorem cases_ee056cda4e03_4 : Cases norm_ee056cda4e03_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　七星岩景区周边的居民委员会应当协助星湖风景名胜区管理机构和相关行政管理部门做好景区的保护、监督管理工作，鼓励将保护景区周边环境整洁、生态优美等内容列入居民公约，予以规范。 -/
def norm_ee056cda4e03_7 : Norm := ⟨"七星岩景区周边的居民委员会", "协助星湖风景名胜区管理机构和相关行政管理部门做好景区的保护、监督管理工作，鼓励将保护景区周边环境整洁、生态优美等内容列入居民公约，予以规范", .require⟩
theorem cases_ee056cda4e03_7 : Cases norm_ee056cda4e03_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　星湖风景名胜区管理机构应当建立风景名胜资源保护管理制度，制定具体保护措施，落实保护责任。 -/
def norm_ee056cda4e03_15 : Norm := ⟨"星湖风景名胜区管理机构", "建立风景名胜资源保护管理制度，制定具体保护措施，落实保护责任", .require⟩
theorem cases_ee056cda4e03_15 : Cases norm_ee056cda4e03_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当组织相关部门和星湖风景名胜区管理机构编制七星岩景区湖泊水质综合整治方案，采取完善管网设施、清淤、引水补水、生态修复等措施，持续改进景区湖泊水质。 -/
def norm_ee056cda4e03_17 : Norm := ⟨"市人民政府", "组织相关部门和星湖风景名胜区管理机构编制七星岩景区湖泊水质综合整治方案，采取完善管网设施、清淤、引水补水、生态修复等措施，持续改进景区湖泊水质", .require⟩
theorem cases_ee056cda4e03_17 : Cases norm_ee056cda4e03_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　星湖风景名胜区管理机构应当会同市林业主管部门保护湿地的自然环境和自然地貌，保护、修复和改善景区内野生动物生存环境，维护生物多样性。 -/
def norm_ee056cda4e03_19 : Norm := ⟨"星湖风景名胜区管理机构", "会同市林业主管部门保护湿地的自然环境和自然地貌，保护、修复和改善景区内野生动物生存环境，维护生物多样性", .require⟩
theorem cases_ee056cda4e03_19 : Cases norm_ee056cda4e03_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　星湖风景名胜区管理机构应当会同相关行政主管部门建立健全景区的各项管理制度，规范设置标志标牌，加强治安、卫生和安全管理，维护游览秩序，保护游客合法权益。 -/
def norm_ee056cda4e03_22 : Norm := ⟨"星湖风景名胜区管理机构", "会同相关行政主管部门建立健全景区的各项管理制度，规范设置标志标牌，加强治安、卫生和安全管理，维护游览秩序，保护游客合法权益", .require⟩
theorem cases_ee056cda4e03_22 : Cases norm_ee056cda4e03_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　星湖风景名胜区管理机构应当核定景区游客最大承载量，并向社会公布。 -/
def norm_ee056cda4e03_23 : Norm := ⟨"星湖风景名胜区管理机构", "核定景区游客最大承载量，并向社会公布", .require⟩
theorem cases_ee056cda4e03_23 : Cases norm_ee056cda4e03_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　星湖风景名胜区管理机构应当制定七星岩景区经营服务网点规划。 -/
def norm_ee056cda4e03_28 : Norm := ⟨"星湖风景名胜区管理机构", "制定七星岩景区经营服务网点规划", .require⟩
theorem cases_ee056cda4e03_28 : Cases norm_ee056cda4e03_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　星湖风景名胜区管理机构应当会同有关行政主管部门根据规划和景区功能特点，研究、挖掘七星岩景区人文内涵，开展科普宣传教育和健康有益的游览观光、文化娱乐活动，开发特色旅游产品。 -/
def norm_ee056cda4e03_30 : Norm := ⟨"星湖风景名胜区管理机构", "会同有关行政主管部门根据规划和景区功能特点，研究、挖掘七星岩景区人文内涵，开展科普宣传教育和健康有益的游览观光、文化娱乐活动，开发特色旅游产品", .require⟩
theorem cases_ee056cda4e03_30 : Cases norm_ee056cda4e03_30 .aligned .opposed := obligation _ _

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
-/
/- 原文节选　第七条　三防指挥机构应当建立防汛责任人制度。 -/
def norm_05738ec084b0_7 : Norm := ⟨"三防指挥机构", "建立防汛责任人制度", .require⟩
theorem cases_05738ec084b0_7 : Cases norm_05738ec084b0_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当组织教育、气象、应急管理等部门和单位编写制作全市统一的暴雨灾害防御知识宣传读本和科普视频。 -/
def norm_05738ec084b0_8 : Norm := ⟨"市人民政府", "组织教育、气象、应急管理等部门和单位编写制作全市统一的暴雨灾害防御知识宣传读本和科普视频", .require⟩
theorem cases_05738ec084b0_8 : Cases norm_05738ec084b0_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　三防指挥机构应当编制本行政区域的暴雨灾害应急预案，经本级人民政府批准后发布，并报上一级三防指挥机构备案。 -/
def norm_05738ec084b0_13 : Norm := ⟨"三防指挥机构", "编制本行政区域的暴雨灾害应急预案，经本级人民政府批准后发布，并报上一级三防指挥机构备案", .require⟩
theorem cases_05738ec084b0_13 : Cases norm_05738ec084b0_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　暴雨灾害发生地的单位应当服从所在地人民政府及其部门发布的决定、命令，迅速组织本单位应急救援队伍和工作人员及时疏散、撤离、安置人员。 -/
def norm_05738ec084b0_38 : Norm := ⟨"暴雨灾害发生地的单位", "服从所在地人民政府及其部门发布的决定、命令，迅速组织本单位应急救援队伍和工作人员及时疏散、撤离、安置人员", .require⟩
theorem cases_05738ec084b0_38 : Cases norm_05738ec084b0_38 .aligned .opposed := obligation _ _

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
-/
/- 原文节选　第八条　市燃气主管部门应当加强燃气服务安全监管信息化建设，建立统一的燃气信息化监督管理平台，并与省级平台实现对接，运用智能化信息技术手段对燃气经营使用实行动态监管。 -/
def norm_bffdb70d1a41_8 : Norm := ⟨"市燃气主管部门", "加强燃气服务安全监管信息化建设，建立统一的燃气信息化监督管理平台，并与省级平台实现对接，运用智能化信息技术手段对燃气经营使用实行动态监管", .require⟩
theorem cases_bffdb70d1a41_8 : Cases norm_bffdb70d1a41_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　燃气行业协会应当依照法律、法规和章程的规定，建立健全行业自律机制，提供行业信息、咨询、培训等服务，建立健全从业人员档案和诚信管理体系，接受燃气主管部门的指导和监督。 -/
def norm_bffdb70d1a41_9 : Norm := ⟨"燃气行业协会", "依照法律、法规和章程的规定，建立健全行业自律机制，提供行业信息、咨询、培训等服务，建立健全从业人员档案和诚信管理体系，接受燃气主管部门的指导和监督", .require⟩
theorem cases_bffdb70d1a41_9 : Cases norm_bffdb70d1a41_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市燃气主管部门应当建立特许经营评价制度，对管道燃气特许经营项目投资建设、经营服务、安全维护、财务信用、用户满意度等情况进行监测分析，会同有关部门、行业专家、燃气用户代表等进行绩效评价，并建立根据绩效评价结果、按照特许经营协议约定对价格进行调整的机制。 -/
def norm_bffdb70d1a41_20 : Norm := ⟨"市燃气主管部门", "建立特许经营评价制度，对管道燃气特许经营项目投资建设、经营服务、安全维护、财务信用、用户满意度等情况进行监测分析，会同有关部门、行业专家、燃气用户代表等进行绩效评价，并建立根据绩效评价结果、按照特许经营协议约定对价格进行调整的机制", .require⟩
theorem cases_bffdb70d1a41_20 : Cases norm_bffdb70d1a41_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　瓶装燃气经营企业应当实行实名制销售，建立用户档案，对气瓶充装、检验、运输、储存、配送、使用等环节进行全过程管理，通过电子标签对气瓶进行识别和追溯，并定期向燃气主管部门报送用户管理等信息。 -/
def norm_bffdb70d1a41_23 : Norm := ⟨"瓶装燃气经营企业", "实行实名制销售，建立用户档案，对气瓶充装、检验、运输、储存、配送、使用等环节进行全过程管理，通过电子标签对气瓶进行识别和追溯，并定期向燃气主管部门报送用户管理等信息", .require⟩
theorem cases_bffdb70d1a41_23 : Cases norm_bffdb70d1a41_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　瓶装燃气经营企业应当规范瓶装燃气配送，实行扫码领瓶、凭单配送、配送到户。 -/
def norm_bffdb70d1a41_24 : Norm := ⟨"瓶装燃气经营企业", "规范瓶装燃气配送，实行扫码领瓶、凭单配送、配送到户", .require⟩
theorem cases_bffdb70d1a41_24 : Cases norm_bffdb70d1a41_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　瓶装燃气经营者应当如实记录燃气用户的基本信息，以及使用气瓶的数量、定期检验周期和报废期限等情况。 -/
def norm_bffdb70d1a41_26 : Norm := ⟨"瓶装燃气经营者", "如实记录燃气用户的基本信息，以及使用气瓶的数量、定期检验周期和报废期限等情况", .require⟩
theorem cases_bffdb70d1a41_26 : Cases norm_bffdb70d1a41_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　管道燃气经营企业应当每年为用户免费提供至少一次入户燃气设施安全检查，建立完整的检查档案。 -/
def norm_bffdb70d1a41_28 : Norm := ⟨"管道燃气经营企业", "每年为用户免费提供至少一次入户燃气设施安全检查，建立完整的检查档案", .require⟩
theorem cases_bffdb70d1a41_28 : Cases norm_bffdb70d1a41_28 .aligned .opposed := obligation _ _

end LocalLaw.Duty
