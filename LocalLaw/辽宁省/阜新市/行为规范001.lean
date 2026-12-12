import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
-/
/- 原文节选　第四条　各级人民政府应当加强对优化营商环境工作的组织领导，持续完善优化营商环境政策措施，建立健全工作协调机制和与市场主体互动沟通机制，增强行政行为的公开透明度和可预期性，及时协调解决优化营商环境工作中的重大问题。 -/
def norm_be9b4bb2d1ff_4 : Norm := ⟨"各级人民政府", "加强对优化营商环境工作的组织领导，持续完善优化营商环境政策措施，建立健全工作协调机制和与市场主体互动沟通机制，增强行政行为的公开透明度和可预期性，及时协调解决优化营商环境工作中的重大问题", .require⟩
theorem cases_be9b4bb2d1ff_4 : Cases norm_be9b4bb2d1ff_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当建立健全公共资源交易统一平台，实行目录清单管理，优化招标投标服务，及时发布各类公共资源交易信息。 -/
def norm_be9b4bb2d1ff_12 : Norm := ⟨"市人民政府", "建立健全公共资源交易统一平台，实行目录清单管理，优化招标投标服务，及时发布各类公共资源交易信息", .require⟩
theorem cases_be9b4bb2d1ff_12 : Cases norm_be9b4bb2d1ff_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府有关部门应当制定市场主体轻微违法行为从轻、减轻行政处罚清单，不予行政处罚清单和不予实施行政强制措施清单，并向社会公开。 -/
def norm_be9b4bb2d1ff_22 : Norm := ⟨"市人民政府有关部门", "制定市场主体轻微违法行为从轻、减轻行政处罚清单，不予行政处罚清单和不予实施行政强制措施清单，并向社会公开", .require⟩
theorem cases_be9b4bb2d1ff_22 : Cases norm_be9b4bb2d1ff_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　监察机关应当加强对公职人员履行优化营商环境工作职责的监督，依法查处破坏营商环境的行为。 -/
def norm_be9b4bb2d1ff_28 : Norm := ⟨"监察机关", "加强对公职人员履行优化营商环境工作职责的监督，依法查处破坏营商环境的行为", .require⟩
theorem cases_be9b4bb2d1ff_28 : Cases norm_be9b4bb2d1ff_28 .aligned .opposed := obligation _ _

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
-/
/- 原文节选　第十五条　市环境卫生行政主管部门应当制定农村生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范，公布农村生活垃圾分类指导目录，加强监督管理。 -/
def norm_d37c537ce573_15 : Norm := ⟨"市环境卫生行政主管部门", "制定农村生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范，公布农村生活垃圾分类指导目录，加强监督管理", .require⟩
theorem cases_d37c537ce573_15 : Cases norm_d37c537ce573_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　环卫保洁人员应当将分类投放的生活垃圾分类收集至指定地点。 -/
def norm_d37c537ce573_17 : Norm := ⟨"环卫保洁人员", "将分类投放的生活垃圾分类收集至指定地点", .require⟩
theorem cases_d37c537ce573_17 : Cases norm_d37c537ce573_17 .aligned .opposed := obligation _ _

/- 《阜新市清洁取暖促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497
-/
/- 原文节选　第五条　各级人民政府及其有关部门应当组织开展清洁取暖促进工作的宣传和培训，提高公众的清洁取暖意识。 -/
def norm_272fcc10bcc2_5 : Norm := ⟨"各级人民政府及其有关部门", "组织开展清洁取暖促进工作的宣传和培训，提高公众的清洁取暖意识", .require⟩
theorem cases_272fcc10bcc2_5 : Cases norm_272fcc10bcc2_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当制定促进清洁取暖的财政政策、产业政策、技术开发和推广利用政策。 -/
def norm_272fcc10bcc2_8 : Norm := ⟨"市人民政府", "制定促进清洁取暖的财政政策、产业政策、技术开发和推广利用政策", .require⟩
theorem cases_272fcc10bcc2_8 : Cases norm_272fcc10bcc2_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当支持高等院校、科研单位、企业开展清洁取暖技术研究，培养和引进技术人才，推广使用新技术、新设备、新工艺、新材料。 -/
def norm_272fcc10bcc2_9 : Norm := ⟨"市人民政府", "支持高等院校、科研单位、企业开展清洁取暖技术研究，培养和引进技术人才，推广使用新技术、新设备、新工艺、新材料", .require⟩
theorem cases_272fcc10bcc2_9 : Cases norm_272fcc10bcc2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当按照国家有关规定，划定高污染燃料禁燃区，并向社会公布。 -/
def norm_272fcc10bcc2_11 : Norm := ⟨"市人民政府", "按照国家有关规定，划定高污染燃料禁燃区，并向社会公布", .require⟩
theorem cases_272fcc10bcc2_11 : Cases norm_272fcc10bcc2_11 .aligned .opposed := obligation _ _

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
-/
/- 原文节选　第二十一条　有关部门和单位应当根据年度立法计划的安排，按照保证立法质量的要求，组织法规案的起草工作，按时提出地方性法规草案。 -/
def norm_d7aad9c26b2b_21 : Norm := ⟨"有关部门和单位", "根据年度立法计划的安排，按照保证立法质量的要求，组织法规案的起草工作，按时提出地方性法规草案", .require⟩
theorem cases_d7aad9c26b2b_21 : Cases norm_d7aad9c26b2b_21 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_d7aad9c26b2b_73 : Norm := ⟨"常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_d7aad9c26b2b_73 : Cases norm_d7aad9c26b2b_73 .aligned .opposed := obligation _ _

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
-/
/- 原文节选　第八条　各级人民政府应当加强城市市容和环境卫生科学知识、法律法规的宣传教育，培育文明行为，践行社会主义核心价值观。 -/
def norm_7e4537d1923e_8 : Norm := ⟨"各级人民政府", "加强城市市容和环境卫生科学知识、法律法规的宣传教育，培育文明行为，践行社会主义核心价值观", .require⟩
theorem cases_7e4537d1923e_8 : Cases norm_7e4537d1923e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市政道路设施管理单位应当有计划维修、养护道路及附属设施，保持其整洁、完好。 -/
def norm_7e4537d1923e_14 : Norm := ⟨"市政道路设施管理单位", "有计划维修、养护道路及附属设施，保持其整洁、完好", .require⟩
theorem cases_7e4537d1923e_14 : Cases norm_7e4537d1923e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当按照城市规划，严格控制新设架空管线。 -/
def norm_7e4537d1923e_16 : Norm := ⟨"各级人民政府", "按照城市规划，严格控制新设架空管线", .require⟩
theorem cases_7e4537d1923e_16 : Cases norm_7e4537d1923e_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市容环卫主管部门应当制定城市公共厕所建设规划，并按照规定的标准，建设、改造或者支持有关单位建设、改造公共厕所，设置规范、统一的标识，配备专业人员或者委托有关单位和个人负责公共厕所的保洁和管理，对公众免费开放。 -/
def norm_7e4537d1923e_19 : Norm := ⟨"市容环卫主管部门", "制定城市公共厕所建设规划，并按照规定的标准，建设、改造或者支持有关单位建设、改造公共厕所，设置规范、统一的标识，配备专业人员或者委托有关单位和个人负责公共厕所的保洁和管理，对公众免费开放", .require⟩
theorem cases_7e4537d1923e_19 : Cases norm_7e4537d1923e_19 .aligned .opposed := obligation _ _

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
-/
/- 原文节选　第四条　市人民政府应当加强对机动车停车管理工作的领导，建立综合协调机制，保障资金投入，推进停车设施建设，解决机动车停车管理工作中的重大问题。 -/
def norm_51a6279df315_4 : Norm := ⟨"市人民政府", "加强对机动车停车管理工作的领导，建立综合协调机制，保障资金投入，推进停车设施建设，解决机动车停车管理工作中的重大问题", .require⟩
theorem cases_51a6279df315_4 : Cases norm_51a6279df315_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当组织有关部门推进机动车停车管理和服务的智能化、信息化建设，引导停车服务主体利用互联网技术提高服务水平。 -/
def norm_51a6279df315_7 : Norm := ⟨"市人民政府", "组织有关部门推进机动车停车管理和服务的智能化、信息化建设，引导停车服务主体利用互联网技术提高服务水平", .require⟩
theorem cases_51a6279df315_7 : Cases norm_51a6279df315_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市住房城乡建设部门应当依据国土空间总体规划和城市综合交通体系规划，会同自然资源、公安、发展改革、交通运输、应急管理等部门组织编制停车设施专项规划和年度建设计划，报请市人民政府批准后实施。 -/
def norm_51a6279df315_8 : Norm := ⟨"市住房城乡建设部门", "依据国土空间总体规划和城市综合交通体系规划，会同自然资源、公安、发展改革、交通运输、应急管理等部门组织编制停车设施专项规划和年度建设计划，报请市人民政府批准后实施", .require⟩
theorem cases_51a6279df315_8 : Cases norm_51a6279df315_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市住房城乡建设部门应当会同市自然资源、公安、交通运输、消防救援等部门和单位制定停车设施建设标准，报请市人民政府批准后实施。 -/
def norm_51a6279df315_9 : Norm := ⟨"市住房城乡建设部门", "会同市自然资源、公安、交通运输、消防救援等部门和单位制定停车设施建设标准，报请市人民政府批准后实施", .require⟩
theorem cases_51a6279df315_9 : Cases norm_51a6279df315_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当按照停车设施专项规划和年度建设计划加强公共停车场建设。 -/
def norm_51a6279df315_11 : Norm := ⟨"市人民政府", "按照停车设施专项规划和年度建设计划加强公共停车场建设", .require⟩
theorem cases_51a6279df315_11 : Cases norm_51a6279df315_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　停车设施经营单位应当按照规定实行明码标价制度，在经营场所显著位置设置统一标价牌，标明机动车停车服务收费定价主体、收费标准、计费办法、收费依据、免费停车事项、投诉举报电话等，并依法提供停车票据，自觉接受有关部门检查和社会监督。 -/
def norm_51a6279df315_21 : Norm := ⟨"停车设施经营单位", "按照规定实行明码标价制度，在经营场所显著位置设置统一标价牌，标明机动车停车服务收费定价主体、收费标准、计费办法、收费依据、免费停车事项、投诉举报电话等，并依法提供停车票据，自觉接受有关部门检查和社会监督", .require⟩
theorem cases_51a6279df315_21 : Cases norm_51a6279df315_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市住房城乡建设部门应当会同有关部门建立智慧停车管理系统，实现全市停车位一网统管，向公众提供停车位实时发布、停车引导、收费信息等服务。 -/
def norm_51a6279df315_22 : Norm := ⟨"市住房城乡建设部门", "会同有关部门建立智慧停车管理系统，实现全市停车位一网统管，向公众提供停车位实时发布、停车引导、收费信息等服务", .require⟩
theorem cases_51a6279df315_22 : Cases norm_51a6279df315_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自在公共停车位设置地桩、地锁等障碍物，妨碍机动车停放。 -/
def norm_51a6279df315_23 : Norm := ⟨"任何单位和个人", "擅自在公共停车位设置地桩、地锁等障碍物，妨碍机动车停放", .forbid⟩
theorem cases_51a6279df315_23 : Cases norm_51a6279df315_23 .opposed .aligned := prohibition _ _

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
-/
/- 原文节选　第九条　市工信部门应当会同有关部门组织编制工业遗产保护和利用规划，报市人民政府批准后实施。 -/
def norm_4ce0517cf3b1_9 : Norm := ⟨"市工信部门", "会同有关部门组织编制工业遗产保护和利用规划，报市人民政府批准后实施", .require⟩
theorem cases_4ce0517cf3b1_9 : Cases norm_4ce0517cf3b1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市工信部门应当会同文物、国有资产、住房城乡建设、自然资源、档案等部门开展工业遗产调查。 -/
def norm_4ce0517cf3b1_11 : Norm := ⟨"市工信部门", "会同文物、国有资产、住房城乡建设、自然资源、档案等部门开展工业遗产调查", .require⟩
theorem cases_4ce0517cf3b1_11 : Cases norm_4ce0517cf3b1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市工信部门应当组织成立工业遗产评审专家委员会。 -/
def norm_4ce0517cf3b1_14 : Norm := ⟨"市工信部门", "组织成立工业遗产评审专家委员会", .require⟩
theorem cases_4ce0517cf3b1_14 : Cases norm_4ce0517cf3b1_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市工信部门应当按照管理权限，定期组织工业遗产评审专家委员会对申请项目进行评审和现场核查，经审查合格并公示后，公布市级工业遗产名单并授牌。 -/
def norm_4ce0517cf3b1_15 : Norm := ⟨"市工信部门", "按照管理权限，定期组织工业遗产评审专家委员会对申请项目进行评审和现场核查，经审查合格并公示后，公布市级工业遗产名单并授牌", .require⟩
theorem cases_4ce0517cf3b1_15 : Cases norm_4ce0517cf3b1_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市工信部门应当建立阜新市工业遗产保护名录，实行动态管理，及时向社会公布，并建立和完善工业遗产档案数据库。 -/
def norm_4ce0517cf3b1_16 : Norm := ⟨"市工信部门", "建立阜新市工业遗产保护名录，实行动态管理，及时向社会公布，并建立和完善工业遗产档案数据库", .require⟩
theorem cases_4ce0517cf3b1_16 : Cases norm_4ce0517cf3b1_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市工信部门应当定期组织开展工业遗产保护和利用情况检查评估。 -/
def norm_4ce0517cf3b1_19 : Norm := ⟨"市工信部门", "定期组织开展工业遗产保护和利用情况检查评估", .require⟩
theorem cases_4ce0517cf3b1_19 : Cases norm_4ce0517cf3b1_19 .aligned .opposed := obligation _ _

/- 《阜新市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47
-/
/- 原文节选　第五条　公民应当热爱家乡、宣传家乡，维护城市良好形象。 -/
def norm_a14bdb803209_5 : Norm := ⟨"公民", "热爱家乡、宣传家乡，维护城市良好形象", .require⟩
theorem cases_a14bdb803209_5 : Cases norm_a14bdb803209_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　公民应当维护乡风文明，遵守村规民约，邻里和谐互助，倡导通过人民调解、评理说事等方式化解矛盾纠纷。 -/
def norm_a14bdb803209_6 : Norm := ⟨"公民", "维护乡风文明，遵守村规民约，邻里和谐互助，倡导通过人民调解、评理说事等方式化解矛盾纠纷", .require⟩
theorem cases_a14bdb803209_6 : Cases norm_a14bdb803209_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　公民应当遵守居民公约，自觉维护社区文明，爱护社区环境，保持公共空间整洁有序，停放车辆不占用消防通道，安全规范使用充电设施。 -/
def norm_a14bdb803209_7 : Norm := ⟨"公民", "遵守居民公约，自觉维护社区文明，爱护社区环境，保持公共空间整洁有序，停放车辆不占用消防通道，安全规范使用充电设施", .require⟩
theorem cases_a14bdb803209_7 : Cases norm_a14bdb803209_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公民应当文明旅游，遵守景区管理制度，爱护文物古迹、自然景观及旅游设施，自觉保护景区内的动植物。 -/
def norm_a14bdb803209_13 : Norm := ⟨"公民", "文明旅游，遵守景区管理制度，爱护文物古迹、自然景观及旅游设施，自觉保护景区内的动植物", .require⟩
theorem cases_a14bdb803209_13 : Cases norm_a14bdb803209_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　公民应当遵守医疗机构诊疗制度，尊重医护人员，配合诊疗工作，遇有医疗纠纷，通过合法途径解决。 -/
def norm_a14bdb803209_14 : Norm := ⟨"公民", "遵守医疗机构诊疗制度，尊重医护人员，配合诊疗工作，遇有医疗纠纷，通过合法途径解决", .require⟩
theorem cases_a14bdb803209_14 : Cases norm_a14bdb803209_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　学校应当坚持立德树人，关爱未成年人健康成长，加强学生文明行为习惯养成、礼仪礼节和心理健康教育。 -/
def norm_a14bdb803209_15 : Norm := ⟨"学校", "坚持立德树人，关爱未成年人健康成长，加强学生文明行为习惯养成、礼仪礼节和心理健康教育", .require⟩
theorem cases_a14bdb803209_15 : Cases norm_a14bdb803209_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公民应当文明用餐，遵守餐桌礼仪，珍惜粮食，践行光盘行动，提倡分餐制，使用公勺公筷。 -/
def norm_a14bdb803209_17 : Norm := ⟨"公民", "文明用餐，遵守餐桌礼仪，珍惜粮食，践行光盘行动，提倡分餐制，使用公勺公筷", .require⟩
theorem cases_a14bdb803209_17 : Cases norm_a14bdb803209_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公民应当文明上网，遵守网络秩序，抵制网络欺诈、低俗炒作等不良行为，主动举报网络违法不良信息，使用文明语言，理性互动表达，拒绝网络暴力。 -/
def norm_a14bdb803209_18 : Norm := ⟨"公民", "文明上网，遵守网络秩序，抵制网络欺诈、低俗炒作等不良行为，主动举报网络违法不良信息，使用文明语言，理性互动表达，拒绝网络暴力", .require⟩
theorem cases_a14bdb803209_18 : Cases norm_a14bdb803209_18 .aligned .opposed := obligation _ _

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
-/
/- 原文节选　第十四条　文物行政主管部门应当按照管理权限，根据文物普查、专项调查、考古发掘等结果，拟定查海文化遗址保护名录，由市文物行政主管部门统一汇总，经市人民政府批准后，向社会公布。 -/
def norm_f1358fea9ff0_14 : Norm := ⟨"文物行政主管部门", "按照管理权限，根据文物普查、专项调查、考古发掘等结果，拟定查海文化遗址保护名录，由市文物行政主管部门统一汇总，经市人民政府批准后，向社会公布", .require⟩
theorem cases_f1358fea9ff0_14 : Cases norm_f1358fea9ff0_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　文物行政主管部门应当建立查海文化遗址保护志愿服务机制。 -/
def norm_f1358fea9ff0_18 : Norm := ⟨"文物行政主管部门", "建立查海文化遗址保护志愿服务机制", .require⟩
theorem cases_f1358fea9ff0_18 : Cases norm_f1358fea9ff0_18 .aligned .opposed := obligation _ _

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
-/
/- 原文节选　第十一条　气象主管机构应当根据气象灾害防御规划，完善气象综合监测、预报和预警信息发布系统，建设应急移动气象灾害监测设施、气象灾害预警信号接收和播发设施。 -/
def norm_8191661c3847_11 : Norm := ⟨"气象主管机构", "根据气象灾害防御规划，完善气象综合监测、预报和预警信息发布系统，建设应急移动气象灾害监测设施、气象灾害预警信号接收和播发设施", .require⟩
theorem cases_8191661c3847_11 : Cases norm_8191661c3847_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府及有关部门应当加强防护林和紧急避难场所等建设，并定期组织开展建筑物、构筑物防风避险的监督检查。 -/
def norm_8191661c3847_17 : Norm := ⟨"各级人民政府及有关部门", "加强防护林和紧急避难场所等建设，并定期组织开展建筑物、构筑物防风避险的监督检查", .require⟩
theorem cases_8191661c3847_17 : Cases norm_8191661c3847_17 .aligned .opposed := obligation _ _

/- 《阜新市温泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927
-/
/- 原文节选　第六条　市发展和改革部门应当会同相关部门编制温泉水资源保护和开发利用规划，报市人民政府批准。 -/
def norm_690f2cf3bbcb_6 : Norm := ⟨"市发展和改革部门", "会同相关部门编制温泉水资源保护和开发利用规划，报市人民政府批准", .require⟩
theorem cases_690f2cf3bbcb_6 : Cases norm_690f2cf3bbcb_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　水行政主管部门应当制定温泉水资源年度取水计划，核定取水人的开采总量和日最大取水量，并按实际取水量依法征收水资源费。 -/
def norm_690f2cf3bbcb_10 : Norm := ⟨"水行政主管部门", "制定温泉水资源年度取水计划，核定取水人的开采总量和日最大取水量，并按实际取水量依法征收水资源费", .require⟩
theorem cases_690f2cf3bbcb_10 : Cases norm_690f2cf3bbcb_10 .aligned .opposed := obligation _ _

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
-/
/- 原文节选　第九条　细河流域各级人民政府及政府有关部门应当加强细河流域生态保护和高质量发展宣传教育工作，提高城乡居民对细河流域生态环境、资源禀赋的认识，支持、引导公众形成绿色低碳的生活方式。 -/
def norm_99b2301e1739_9 : Norm := ⟨"细河流域各级人民政府及政府有关部门", "加强细河流域生态保护和高质量发展宣传教育工作，提高城乡居民对细河流域生态环境、资源禀赋的认识，支持、引导公众形成绿色低碳的生活方式", .require⟩
theorem cases_99b2301e1739_9 : Cases norm_99b2301e1739_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当建立以国民经济和社会发展规划为统领，以国土空间规划为基础，以综合规划、专项规划、区域规划为支撑的细河流域规划体系，发挥规划对推进细河流域生态保护和高质量发展的引领、指导和约束作用。 -/
def norm_99b2301e1739_11 : Norm := ⟨"市人民政府", "建立以国民经济和社会发展规划为统领，以国土空间规划为基础，以综合规划、专项规划、区域规划为支撑的细河流域规划体系，发挥规划对推进细河流域生态保护和高质量发展的引领、指导和约束作用", .require⟩
theorem cases_99b2301e1739_11 : Cases norm_99b2301e1739_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市水行政主管部门应当会同生态环境、自然资源、发展改革、住房城乡建设、财政等主管部门和细河流域县人民政府编制细河流域综合规划，报市人民政府批准后实施，并报省水行政主管部门备案。 -/
def norm_99b2301e1739_12 : Norm := ⟨"市水行政主管部门", "会同生态环境、自然资源、发展改革、住房城乡建设、财政等主管部门和细河流域县人民政府编制细河流域综合规划，报市人民政府批准后实施，并报省水行政主管部门备案", .require⟩
theorem cases_99b2301e1739_12 : Cases norm_99b2301e1739_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当加强细河源头和细河流域生态环境敏感脆弱区保护和治理，对耕地、林地、草地、湿地实施严格管护，建立水土流失预防和监督管理机制，提高水源涵养能力。 -/
def norm_99b2301e1739_15 : Norm := ⟨"市人民政府", "加强细河源头和细河流域生态环境敏感脆弱区保护和治理，对耕地、林地、草地、湿地实施严格管护，建立水土流失预防和监督管理机制，提高水源涵养能力", .require⟩
theorem cases_99b2301e1739_15 : Cases norm_99b2301e1739_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市水行政主管部门应当建立细河生态补水机制，统筹实施水量调度，保障细河生态流量。 -/
def norm_99b2301e1739_19 : Norm := ⟨"市水行政主管部门", "建立细河生态补水机制，统筹实施水量调度，保障细河生态流量", .require⟩
theorem cases_99b2301e1739_19 : Cases norm_99b2301e1739_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　细河流域各级人民政府及政府有关部门应当建立健全再生水利用激励机制，鼓励工业生产、湿地、建筑施工及城市绿化、观赏性景观、道路清扫、车辆冲洗、水冲厕所等用水使用再生水。 -/
def norm_99b2301e1739_24 : Norm := ⟨"细河流域各级人民政府及政府有关部门", "建立健全再生水利用激励机制，鼓励工业生产、湿地、建筑施工及城市绿化、观赏性景观、道路清扫、车辆冲洗、水冲厕所等用水使用再生水", .require⟩
theorem cases_99b2301e1739_24 : Cases norm_99b2301e1739_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当依法组织划定细河河道管理范围，并向社会公开。 -/
def norm_99b2301e1739_25 : Norm := ⟨"市人民政府", "依法组织划定细河河道管理范围，并向社会公开", .require⟩
theorem cases_99b2301e1739_25 : Cases norm_99b2301e1739_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市农业农村主管部门应当会同有关部门和细河流域县人民政府建立细河流域水生生物完整性指数评价体系，组织开展细河流域水生生物完整性评价，并将结果作为评估细河流域生态系统总体状况的重要依据。 -/
def norm_99b2301e1739_33 : Norm := ⟨"市农业农村主管部门", "会同有关部门和细河流域县人民政府建立细河流域水生生物完整性指数评价体系，组织开展细河流域水生生物完整性评价，并将结果作为评估细河流域生态系统总体状况的重要依据", .require⟩
theorem cases_99b2301e1739_33 : Cases norm_99b2301e1739_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市林业和草原主管部门应当会同有关部门和细河流域县人民政府建立细河流域鸟类及其他陆生野生动物科研监测和救护机制，及时受理有关救护报告并采取救护措施。 -/
def norm_99b2301e1739_34 : Norm := ⟨"市林业和草原主管部门", "会同有关部门和细河流域县人民政府建立细河流域鸟类及其他陆生野生动物科研监测和救护机制，及时受理有关救护报告并采取救护措施", .require⟩
theorem cases_99b2301e1739_34 : Cases norm_99b2301e1739_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市生态环境主管部门应当定期对细河流域县交界断面的水质进行监测，并公布监测结果。 -/
def norm_99b2301e1739_35 : Norm := ⟨"市生态环境主管部门", "定期对细河流域县交界断面的水质进行监测，并公布监测结果", .require⟩
theorem cases_99b2301e1739_35 : Cases norm_99b2301e1739_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市生态环境主管部门应当建立细河重点排污单位名录，实行动态管理，并向社会公布。 -/
def norm_99b2301e1739_37 : Norm := ⟨"市生态环境主管部门", "建立细河重点排污单位名录，实行动态管理，并向社会公布", .require⟩
theorem cases_99b2301e1739_37 : Cases norm_99b2301e1739_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　细河流域各级人民政府及政府有关部门应当加强细河流域农村垃圾治理，防止污染细河河道和水体。 -/
def norm_99b2301e1739_39 : Norm := ⟨"细河流域各级人民政府及政府有关部门", "加强细河流域农村垃圾治理，防止污染细河河道和水体", .require⟩
theorem cases_99b2301e1739_39 : Cases norm_99b2301e1739_39 .aligned .opposed := obligation _ _

/- 《阜新市草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f
-/
/- 原文节选　第七条　县人民政府应当组织林业和草原、自然资源、农业农村等行政主管部门依法确定本行政区域内的草原权属。 -/
def norm_bdeef2c0502c_7 : Norm := ⟨"县人民政府", "组织林业和草原、自然资源、农业农村等行政主管部门依法确定本行政区域内的草原权属", .require⟩
theorem cases_bdeef2c0502c_7 : Cases norm_bdeef2c0502c_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县人民政府应当依法向草原承包方颁发草原承包经营权证，并登记造册，确认草原承包经营权。 -/
def norm_bdeef2c0502c_8 : Norm := ⟨"县人民政府", "依法向草原承包方颁发草原承包经营权证，并登记造册，确认草原承包经营权", .require⟩
theorem cases_bdeef2c0502c_8 : Cases norm_bdeef2c0502c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当实行草原防火工作行政首长负责制，并制定草原火灾应急预案。 -/
def norm_bdeef2c0502c_10 : Norm := ⟨"各级人民政府", "实行草原防火工作行政首长负责制，并制定草原火灾应急预案", .require⟩
theorem cases_bdeef2c0502c_10 : Cases norm_bdeef2c0502c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　草原生态恢复示范区所在地的县人民政府应当组织编制草原生态恢复示范区建设规划。 -/
def norm_bdeef2c0502c_14 : Norm := ⟨"草原生态恢复示范区所在地的县人民政府", "组织编制草原生态恢复示范区建设规划", .require⟩
theorem cases_bdeef2c0502c_14 : Cases norm_bdeef2c0502c_14 .aligned .opposed := obligation _ _

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
-/
/- 原文节选　第五条　市人民政府应当加强对辽代城址、塔、墓葬保护工作的领导，协调解决有关重大问题。 -/
def norm_4552e5af0e39_5 : Norm := ⟨"市人民政府", "加强对辽代城址、塔、墓葬保护工作的领导，协调解决有关重大问题", .require⟩
theorem cases_4552e5af0e39_5 : Cases norm_4552e5af0e39_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县人民政府应当将辽代城墙作为重点保护对象，在城墙两侧依法设立界桩或者必要的保护设施。 -/
def norm_4552e5af0e39_12 : Norm := ⟨"县人民政府", "将辽代城墙作为重点保护对象，在城墙两侧依法设立界桩或者必要的保护设施", .require⟩
theorem cases_4552e5af0e39_12 : Cases norm_4552e5af0e39_12 .aligned .opposed := obligation _ _

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
-/
/- 原文节选　第九条　各级人民政府应当组织有关部门开展防沙治沙宣传教育，弘扬防沙治沙精神，增强全民防沙治沙意识，引导和动员社会各界关心、支持和参与防沙治沙事业。 -/
def norm_b8d03d69c54a_9 : Norm := ⟨"各级人民政府", "组织有关部门开展防沙治沙宣传教育，弘扬防沙治沙精神，增强全民防沙治沙意识，引导和动员社会各界关心、支持和参与防沙治沙事业", .require⟩
theorem cases_b8d03d69c54a_9 : Cases norm_b8d03d69c54a_9 .aligned .opposed := obligation _ _

end LocalLaw.Duty
