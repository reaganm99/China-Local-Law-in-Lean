import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_9585e9b28bbf_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_9585e9b28bbf_6 : Cases norm_9585e9b28bbf_6 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　常务委员会应当建立健全立法专家顾问制度，完善立法专家结构和管理办法。 -/
def norm_9585e9b28bbf_48 : Norm := ⟨"常务委员会", "建立健全立法专家顾问制度，完善立法专家结构和管理办法", .require⟩
theorem cases_9585e9b28bbf_48 : Cases norm_9585e9b28bbf_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　常务委员会应当加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_9585e9b28bbf_53 : Norm := ⟨"常务委员会", "加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_9585e9b28bbf_53 : Cases norm_9585e9b28bbf_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　常务委员会应当加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力。 -/
def norm_9585e9b28bbf_54 : Norm := ⟨"常务委员会", "加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力", .require⟩
theorem cases_9585e9b28bbf_54 : Cases norm_9585e9b28bbf_54 .aligned .opposed := obligation _ _

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
-/
/- 原文节选　第四条　市人民政府应当加强对全市农村人居环境治理工作的组织领导，建立统筹协调和督促落实工作机制，研究解决农村人居环境治理中的重大事项和重大问题。 -/
def norm_2d4b794c1475_4 : Norm := ⟨"市人民政府", "加强对全市农村人居环境治理工作的组织领导，建立统筹协调和督促落实工作机制，研究解决农村人居环境治理中的重大事项和重大问题", .require⟩
theorem cases_2d4b794c1475_4 : Cases norm_2d4b794c1475_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　村（居）民委员会应当协助和配合乡（镇）人民政府、街道办事处组织开展农村人居环境治理工作。 -/
def norm_2d4b794c1475_6 : Norm := ⟨"村（居）民委员会", "协助和配合乡（镇）人民政府、街道办事处组织开展农村人居环境治理工作", .require⟩
theorem cases_2d4b794c1475_6 : Cases norm_2d4b794c1475_6 .aligned .opposed := obligation _ _

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
-/
/- 原文节选　第二十六条　任何单位和个人不得擅自占用绿地。 -/
def norm_841d63c6c2e1_26 : Norm := ⟨"任何单位和个人", "擅自占用绿地", .forbid⟩
theorem cases_841d63c6c2e1_26 : Cases norm_841d63c6c2e1_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　城镇绿化行政主管部门应当加强日常巡查和监督检查，及时查处损坏绿化及其设施的行为。 -/
def norm_841d63c6c2e1_29 : Norm := ⟨"城镇绿化行政主管部门", "加强日常巡查和监督检查，及时查处损坏绿化及其设施的行为", .require⟩
theorem cases_841d63c6c2e1_29 : Cases norm_841d63c6c2e1_29 .aligned .opposed := obligation _ _

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
-/
/- 原文节选　第三十七条　市人民政府应当根据本条例制定实施细则。 -/
def norm_ebc49b155cab_37 : Norm := ⟨"市人民政府", "根据本条例制定实施细则", .require⟩
theorem cases_ebc49b155cab_37 : Cases norm_ebc49b155cab_37 .aligned .opposed := obligation _ _

/- 《玉溪市易门铜矿国家工业遗产保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa
-/
/- 原文节选　第十一条　易门县人民政府工业和信息化主管部门应当指导、督促工业遗产所有权人划定保护范围，会同自然资源、住房城乡建设、文化和旅游、国资等部门和消防救援机构定期对工业遗产保护和利用工作进行检查，对发现的问题，及时纠正、处理。 -/
def norm_b6de7b4ee791_11 : Norm := ⟨"易门县人民政府工业和信息化主管部门", "指导、督促工业遗产所有权人划定保护范围，会同自然资源、住房城乡建设、文化和旅游、国资等部门和消防救援机构定期对工业遗产保护和利用工作进行检查，对发现的问题，及时纠正、处理", .require⟩
theorem cases_b6de7b4ee791_11 : Cases norm_b6de7b4ee791_11 .aligned .opposed := obligation _ _

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
-/
/- 原文节选　第八条　各级人民政府应当建立森林防火责任制度，签订森林防火责任书，将森林防火工作纳入考核管理。 -/
def norm_0fb1064fbee3_8 : Norm := ⟨"各级人民政府", "建立森林防火责任制度，签订森林防火责任书，将森林防火工作纳入考核管理", .require⟩
theorem cases_0fb1064fbee3_8 : Cases norm_0fb1064fbee3_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府和森林防火指挥机构以及森林防火主管部门应当组织开展森林防火宣传教育，普及森林防火安全知识，提高公民的森林防火意识和自我保护能力。 -/
def norm_0fb1064fbee3_17 : Norm := ⟨"各级人民政府和森林防火指挥机构以及森林防火主管部门", "组织开展森林防火宣传教育，普及森林防火安全知识，提高公民的森林防火意识和自我保护能力", .require⟩
theorem cases_0fb1064fbee3_17 : Cases norm_0fb1064fbee3_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县（区）人民政府应当根据实际制定烧除计划，有效预防森林火灾的发生。 -/
def norm_0fb1064fbee3_25 : Norm := ⟨"县（区）人民政府", "根据实际制定烧除计划，有效预防森林火灾的发生", .require⟩
theorem cases_0fb1064fbee3_25 : Cases norm_0fb1064fbee3_25 .aligned .opposed := obligation _ _

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
-/
/- 原文节选　第四条　市人民政府应当加强对名城保护工作的领导，统筹协调和研究解决名城保护的重大事项和重大问题，相关保护资金列入本级财政预算。 -/
def norm_6b0a80e7f27c_4 : Norm := ⟨"市人民政府", "加强对名城保护工作的领导，统筹协调和研究解决名城保护的重大事项和重大问题，相关保护资金列入本级财政预算", .require⟩
theorem cases_6b0a80e7f27c_4 : Cases norm_6b0a80e7f27c_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县人民政府应当建设名城保护数字化动态监测系统，在名城保护范围内重点保护区域、重点保护对象配备相关设施设备，提升消防、安防、智能巡查、数据监测、信息反馈、为民服务等智慧化管理水平。 -/
def norm_6b0a80e7f27c_20 : Norm := ⟨"县人民政府", "建设名城保护数字化动态监测系统，在名城保护范围内重点保护区域、重点保护对象配备相关设施设备，提升消防、安防、智能巡查、数据监测、信息反馈、为民服务等智慧化管理水平", .require⟩
theorem cases_6b0a80e7f27c_20 : Cases norm_6b0a80e7f27c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县人民政府应当统筹推进保护规划的组织实施，定期对保护规划实施情况进行监督检查，对名城保护状况进行评估，发现问题及时纠正、处理。 -/
def norm_6b0a80e7f27c_21 : Norm := ⟨"县人民政府", "统筹推进保护规划的组织实施，定期对保护规划实施情况进行监督检查，对名城保护状况进行评估，发现问题及时纠正、处理", .require⟩
theorem cases_6b0a80e7f27c_21 : Cases norm_6b0a80e7f27c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县人民政府应当保护传统街市文化习俗，支持开展民俗文化活动。 -/
def norm_6b0a80e7f27c_25 : Norm := ⟨"县人民政府", "保护传统街市文化习俗，支持开展民俗文化活动", .require⟩
theorem cases_6b0a80e7f27c_25 : Cases norm_6b0a80e7f27c_25 .aligned .opposed := obligation _ _

end LocalLaw.Duty
