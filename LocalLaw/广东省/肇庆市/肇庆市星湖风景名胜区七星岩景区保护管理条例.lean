import Std

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
肇庆市人民代表大会常务委员会 · 索引公布日 2020-12-07，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
-/

namespace LocalLaw.«广东省».«肇庆市».«肇庆市星湖风景名胜区七星岩景区保护管理条例»

/- 原文
第六条　市林业主管部门是本市风景名胜区主管部门，负责七星岩景区的监督管理工作。
市发展和改革、公安、财政、自然资源、生态环境、住房和城乡建设、水利、农业农村、文化广电旅游体育、应急管理、国有资产管理、市场监督、城市管理和综合执法、海事、民族宗教等部门按照法定职责，负责七星岩景区的有关监督管理工作。
-/

/- 七星岩景区监督管理的市级主管部门。以市林业主管部门和其他部门两个类别，识别本市风景名胜区主管部门。 -/
def isDesignatedScenicAreaLead (department : Option Unit) : Bool :=
  department.isSome
theorem otherDepartmentIsNotDesignatedLead : isDesignatedScenicAreaLead none = false := by
  rfl
example : isDesignatedScenicAreaLead (some ()) = true := by decide
example : isDesignatedScenicAreaLead none = false := by decide

/- 原文
第八条　鼓励支持单位和个人依法通过捐赠、资助、志愿服务等方式参与七星岩景区的保护和管理，开展公益宣传教育活动。
单位和个人有保护七星岩景区的义务，有权依法举报破坏、影响风景名胜资源、生态环境、公共设施和游览秩序的行为。
市人民政府设立的投诉举报平台，受理对破坏、影响景区风景名胜资源、生态环境等方面的投诉举报，及时转交相关行政管理部门处理、依法反馈结果，并为投诉人、举报人保密。
-/

/- 投诉举报平台的结果反馈和保密。平台应依法反馈处理结果，并为投诉人、举报人保密。 -/
def meetsFeedbackAndConfidentialityDuties (lawfullyProvidesFeedback protectsComplainantAndReporterConfidentiality : Bool) : Bool :=
  lawfullyProvidesFeedback && protectsComplainantAndReporterConfidentiality
theorem complaintHandlingRequiresConfidentiality (lawfullyProvidesFeedback protectsComplainantAndReporterConfidentiality : Bool) (h : meetsFeedbackAndConfidentialityDuties lawfullyProvidesFeedback protectsComplainantAndReporterConfidentiality = true) : protectsComplainantAndReporterConfidentiality = true := by
  cases lawfullyProvidesFeedback <;> cases protectsComplainantAndReporterConfidentiality <;> simp_all [meetsFeedbackAndConfidentialityDuties]
example : meetsFeedbackAndConfidentialityDuties true true = true := by decide
example : meetsFeedbackAndConfidentialityDuties true false = false := by decide

/- 原文
第十四条　在景区施工，应当在施工工地边界按照规范要求设置硬质、连续的封闭围挡和安全警戒线、标识，尽量选用低噪声低排放的施工机械，合理安排作业时间，采取有效措施保护动植物、水体和游览安全，并在工程结束后及时清理场地，恢复植被。
-/

/- 景区施工工程结束后的场地清理和植被恢复。工程结束后，施工方应及时清理场地并恢复植被。 -/
def meetsSiteCloseoutDuties (promptlyClearsSite restoresVegetation : Bool) : Bool :=
  promptlyClearsSite && restoresVegetation
theorem scenicWorkCloseoutRequiresRestoration (promptlyClearsSite restoresVegetation : Bool) (h : meetsSiteCloseoutDuties promptlyClearsSite restoresVegetation = true) : restoresVegetation = true := by
  cases promptlyClearsSite <;> cases restoresVegetation <;> simp_all [meetsSiteCloseoutDuties]
example : meetsSiteCloseoutDuties true true = true := by decide
example : meetsSiteCloseoutDuties true false = false := by decide

/- 原文
第二十九条　七星岩景区范围内，禁止进行下列活动：
（一）开山、开荒、取土、挖砂、采石、开矿、围垦、填塘和修坟立碑等破坏景观、植被和地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）随意放生野生动物，造成他人人身、财产损害或者危害生态系统的；
（四）不当投喂景区内依法受保护的珍稀野生鸟类，猎捕、伤害依法受保护的野生动物；
（五）砍伐古树名木；攀折树、竹、花、果；随意踩踏草地；
（六）在景物和公共设施上涂污、刻划；乱扔垃圾，倾倒废弃物；
（七）损坏游览、服务等公共设施和破坏界碑、标牌、涵洞、闸口和其他设施；
（八）在禁火区吸烟、生火；燃放孔明灯；
（九）违反规定使用无人机、施放气球，在禁止区域内使用遥控飞机、电子遥控船和升放风筝等；
（十）游泳；在水体及其沿岸清洗衣物或者其他物品；
（十一）擅自捕捞水生动物；
（十二）在景区绿道上通行与绿道工程建设和管理无关的机动车；
（十三）在景区内组织娱乐、集会等活动时，产生超过标准的音量，影响他人游览；
（十四）其他破坏或者影响风景名胜资源、生态环境和游览秩序的活动。
-/

/- 景区内组织活动的噪声禁止情形。以在景区内组织娱乐、集会等活动为前提，产生超标音量并影响他人游览的情形属于禁止对象。 -/
def fallsUnderEventNoiseProhibition (exceedsVolumeStandard affectsOtherVisitors : Bool) : Bool :=
  exceedsVolumeStandard && affectsOtherVisitors
theorem eventNoiseBranchRequiresVisitorImpact (exceedsVolumeStandard affectsOtherVisitors : Bool) (h : fallsUnderEventNoiseProhibition exceedsVolumeStandard affectsOtherVisitors = true) : affectsOtherVisitors = true := by
  cases exceedsVolumeStandard <;> cases affectsOtherVisitors <;> simp_all [fallsUnderEventNoiseProhibition]
example : fallsUnderEventNoiseProhibition true true = true := by decide
example : fallsUnderEventNoiseProhibition true false = false := by decide

end LocalLaw.«广东省».«肇庆市».«肇庆市星湖风景名胜区七星岩景区保护管理条例»
