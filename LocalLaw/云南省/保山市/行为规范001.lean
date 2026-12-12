import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
-/
/- 原文节选　第八条　村（居）民委员会应当通过村规民约（居民公约）制定乡村清洁管理制度，落实乡村清洁责任制，做好辖区范围内的乡村清洁工作。 -/
def norm_84cd01a5f514_8 : Norm := ⟨"村（居）民委员会", "通过村规民约（居民公约）制定乡村清洁管理制度，落实乡村清洁责任制，做好辖区范围内的乡村清洁工作", .require⟩
theorem cases_84cd01a5f514_8 : Cases norm_84cd01a5f514_8 .aligned .opposed := obligation _ _

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_6ff3f224b483_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_6ff3f224b483_6 : Cases norm_6ff3f224b483_6 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　常务委员会应当加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_6ff3f224b483_53 : Norm := ⟨"常务委员会", "加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_6ff3f224b483_53 : Cases norm_6ff3f224b483_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　常务委员会应当加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力。 -/
def norm_6ff3f224b483_54 : Norm := ⟨"常务委员会", "加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力", .require⟩
theorem cases_6ff3f224b483_54 : Cases norm_6ff3f224b483_54 .aligned .opposed := obligation _ _

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
-/
/- 原文节选　第二十条　养老机构应当履行安全生产主体责任，按照国家有关规定，建立健全消防、安全值守、设施设备、食品药品、卫生消毒、传染病防治等安全管理制度，明确安全责任制，加强安全教育培训，完善安全保障措施，定期开展安全检查，及时消除安全隐患。 -/
def norm_a71f237d9f2d_20 : Norm := ⟨"养老机构", "履行安全生产主体责任，按照国家有关规定，建立健全消防、安全值守、设施设备、食品药品、卫生消毒、传染病防治等安全管理制度，明确安全责任制，加强安全教育培训，完善安全保障措施，定期开展安全检查，及时消除安全隐患", .require⟩
theorem cases_a71f237d9f2d_20 : Cases norm_a71f237d9f2d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　养老机构应当配备与服务、运营相适应的从业人员。 -/
def norm_a71f237d9f2d_21 : Norm := ⟨"养老机构", "配备与服务、运营相适应的从业人员", .require⟩
theorem cases_a71f237d9f2d_21 : Cases norm_a71f237d9f2d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　养老机构应当根据老年人照料护理等级评估标准，对收住老年人的身体状况进行评估，确定照料护理等级。 -/
def norm_a71f237d9f2d_22 : Norm := ⟨"养老机构", "根据老年人照料护理等级评估标准，对收住老年人的身体状况进行评估，确定照料护理等级", .require⟩
theorem cases_a71f237d9f2d_22 : Cases norm_a71f237d9f2d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　养老机构应当与收住的老年人或者其代理人订立养老服务合同，明确双方的权利和义务。 -/
def norm_a71f237d9f2d_23 : Norm := ⟨"养老机构", "与收住的老年人或者其代理人订立养老服务合同，明确双方的权利和义务", .require⟩
theorem cases_a71f237d9f2d_23 : Cases norm_a71f237d9f2d_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　医保部门应当推进实施长期护理保险制度，探索建立互助共济、责任共担的多渠道筹资机制，解决符合条件的失能老年人的医疗护理保障需求。 -/
def norm_a71f237d9f2d_31 : Norm := ⟨"医保部门", "推进实施长期护理保险制度，探索建立互助共济、责任共担的多渠道筹资机制，解决符合条件的失能老年人的医疗护理保障需求", .require⟩
theorem cases_a71f237d9f2d_31 : Cases norm_a71f237d9f2d_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　民政部门应当建立养老服务举报投诉机制，公布举报投诉联系方式，受理相关举报和投诉。 -/
def norm_a71f237d9f2d_43 : Norm := ⟨"民政部门", "建立养老服务举报投诉机制，公布举报投诉联系方式，受理相关举报和投诉", .require⟩
theorem cases_a71f237d9f2d_43 : Cases norm_a71f237d9f2d_43 .aligned .opposed := obligation _ _

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
-/
/- 原文节选　第五条　保山市人民政府应当加强对和顺古镇保护工作的指导和监督。 -/
def norm_28c0b26859f3_5 : Norm := ⟨"保山市人民政府", "加强对和顺古镇保护工作的指导和监督", .require⟩
theorem cases_28c0b26859f3_5 : Cases norm_28c0b26859f3_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　腾冲市人民政府应当开展和顺古镇保护的宣传教育活动。 -/
def norm_28c0b26859f3_9 : Norm := ⟨"腾冲市人民政府", "开展和顺古镇保护的宣传教育活动", .require⟩
theorem cases_28c0b26859f3_9 : Cases norm_28c0b26859f3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　腾冲市人民政府应当依法组织执行和顺古镇保护规划，编制、修订和顺古镇保护详细规划。 -/
def norm_28c0b26859f3_10 : Norm := ⟨"腾冲市人民政府", "依法组织执行和顺古镇保护规划，编制、修订和顺古镇保护详细规划", .require⟩
theorem cases_28c0b26859f3_10 : Cases norm_28c0b26859f3_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　腾冲市人民政府应当制定并向社会公布和顺古镇建筑物、构筑物维修规范。 -/
def norm_28c0b26859f3_12 : Norm := ⟨"腾冲市人民政府", "制定并向社会公布和顺古镇建筑物、构筑物维修规范", .require⟩
theorem cases_28c0b26859f3_12 : Cases norm_28c0b26859f3_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　腾冲市人民政府应当建立和顺古镇保护名录制度，定期对和顺古镇保护对象进行普查登记，编制保护名录，并向社会公布。 -/
def norm_28c0b26859f3_13 : Norm := ⟨"腾冲市人民政府", "建立和顺古镇保护名录制度，定期对和顺古镇保护对象进行普查登记，编制保护名录，并向社会公布", .require⟩
theorem cases_28c0b26859f3_13 : Cases norm_28c0b26859f3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　腾冲市人民政府应当统筹和顺古镇保护范围内的经营业态，制定并发布鼓励、限制经营的项目目录，合理安排市场布局，重点发展具有和顺文化旅游特色的产业。 -/
def norm_28c0b26859f3_14 : Norm := ⟨"腾冲市人民政府", "统筹和顺古镇保护范围内的经营业态，制定并发布鼓励、限制经营的项目目录，合理安排市场布局，重点发展具有和顺文化旅游特色的产业", .require⟩
theorem cases_28c0b26859f3_14 : Cases norm_28c0b26859f3_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　腾冲市人民政府应当根据本条例规定制定具体实施办法。 -/
def norm_28c0b26859f3_31 : Norm := ⟨"腾冲市人民政府", "根据本条例规定制定具体实施办法", .require⟩
theorem cases_28c0b26859f3_31 : Cases norm_28c0b26859f3_31 .aligned .opposed := obligation _ _

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
-/
/- 原文节选　第六条　城市环境卫生行政主管部门和城市管理综合行政执法部门应当加强队伍建设，依法履行职责，遵守法定程序，做到严格、公正、文明执法。 -/
def norm_d7c4982696b7_6 : Norm := ⟨"城市环境卫生行政主管部门和城市管理综合行政执法部门", "加强队伍建设，依法履行职责，遵守法定程序，做到严格、公正、文明执法", .require⟩
theorem cases_d7c4982696b7_6 : Cases norm_d7c4982696b7_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　城市环境卫生行政主管部门和城市管理综合行政执法部门应当创新城市环境卫生管理方式，鼓励社区居民委员会根据相关规定组织辖区内的单位、居民制定维护城市环境卫生公约，动员社会组织和居民积极参加城市环境卫生治理工作，倡导城市环境卫生志愿行为、公益行动。 -/
def norm_d7c4982696b7_7 : Norm := ⟨"城市环境卫生行政主管部门和城市管理综合行政执法部门", "创新城市环境卫生管理方式，鼓励社区居民委员会根据相关规定组织辖区内的单位、居民制定维护城市环境卫生公约，动员社会组织和居民积极参加城市环境卫生治理工作，倡导城市环境卫生志愿行为、公益行动", .require⟩
theorem cases_d7c4982696b7_7 : Cases norm_d7c4982696b7_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　单位和个人应当按照规定将生活垃圾分类投放到指定的垃圾容器或者收集场所。 -/
def norm_d7c4982696b7_15 : Norm := ⟨"单位和个人", "按照规定将生活垃圾分类投放到指定的垃圾容器或者收集场所", .require⟩
theorem cases_d7c4982696b7_15 : Cases norm_d7c4982696b7_15 .aligned .opposed := obligation _ _

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
-/
/- 原文节选　第二十九条　相关行政执法部门应当公开和畅通对不文明行为的举报投诉渠道，接受对不文明行为的举报投诉，对举报投诉及时依法依规办理，向举报人、投诉人反馈办理结果，对举报人、投诉人的身份信息予以保密。 -/
def norm_124ce75c09d8_29 : Norm := ⟨"相关行政执法部门", "公开和畅通对不文明行为的举报投诉渠道，接受对不文明行为的举报投诉，对举报投诉及时依法依规办理，向举报人、投诉人反馈办理结果，对举报人、投诉人的身份信息予以保密", .require⟩
theorem cases_124ce75c09d8_29 : Cases norm_124ce75c09d8_29 .aligned .opposed := obligation _ _

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
-/
/- 原文节选　第十三条　昌宁县人民政府及其有关部门应当支持保护区内的村庄按照规划要求，建设污水和垃圾处理设施，完善村庄道路，提升人居环境。 -/
def norm_d7ca7bd1ef78_13 : Norm := ⟨"昌宁县人民政府及其有关部门", "支持保护区内的村庄按照规划要求，建设污水和垃圾处理设施，完善村庄道路，提升人居环境", .require⟩
theorem cases_d7ca7bd1ef78_13 : Cases norm_d7ca7bd1ef78_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　昌宁县人民政府及其有关部门应当加强保护区环境保护和生态恢复治理，实施国土整治和地质灾害防治，推广使用清洁能源。 -/
def norm_d7ca7bd1ef78_17 : Norm := ⟨"昌宁县人民政府及其有关部门", "加强保护区环境保护和生态恢复治理，实施国土整治和地质灾害防治，推广使用清洁能源", .require⟩
theorem cases_d7ca7bd1ef78_17 : Cases norm_d7ca7bd1ef78_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　昌宁县人民政府应当按照殡葬管理的有关规定对保护区内的墓葬进行统一规划和管理。 -/
def norm_d7ca7bd1ef78_19 : Norm := ⟨"昌宁县人民政府", "按照殡葬管理的有关规定对保护区内的墓葬进行统一规划和管理", .require⟩
theorem cases_d7ca7bd1ef78_19 : Cases norm_d7ca7bd1ef78_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　昌宁县人民政府应当根据本条例制定具体实施办法。 -/
def norm_d7ca7bd1ef78_31 : Norm := ⟨"昌宁县人民政府", "根据本条例制定具体实施办法", .require⟩
theorem cases_d7ca7bd1ef78_31 : Cases norm_d7ca7bd1ef78_31 .aligned .opposed := obligation _ _

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
-/
/- 原文节选　第七条　各级人民政府及有关部门应当组织开展多种形式的集中式饮用水水源地保护和节约水资源宣传教育，增强公众参与保护集中式饮用水水源地的意识。 -/
def norm_98ccfe2faed2_7 : Norm := ⟨"各级人民政府及有关部门", "组织开展多种形式的集中式饮用水水源地保护和节约水资源宣传教育，增强公众参与保护集中式饮用水水源地的意识", .require⟩
theorem cases_98ccfe2faed2_7 : Cases norm_98ccfe2faed2_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当建立跨县（市、区）的集中式饮用水水源地保护联防联控和执法协作机制，提高跨县（市、区）集中式饮用水水污染防治监督管理水平。 -/
def norm_98ccfe2faed2_29 : Norm := ⟨"市人民政府", "建立跨县（市、区）的集中式饮用水水源地保护联防联控和执法协作机制，提高跨县（市、区）集中式饮用水水污染防治监督管理水平", .require⟩
theorem cases_98ccfe2faed2_29 : Cases norm_98ccfe2faed2_29 .aligned .opposed := obligation _ _

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
-/
/- 原文节选　第六条　保山市人民政府及其相关部门应当加强对松山战役战场遗址保护工作的领导和监督检查。 -/
def norm_43f55ebdc6cc_6 : Norm := ⟨"保山市人民政府及其相关部门", "加强对松山战役战场遗址保护工作的领导和监督检查", .require⟩
theorem cases_43f55ebdc6cc_6 : Cases norm_43f55ebdc6cc_6 .aligned .opposed := obligation _ _

end LocalLaw.Duty
