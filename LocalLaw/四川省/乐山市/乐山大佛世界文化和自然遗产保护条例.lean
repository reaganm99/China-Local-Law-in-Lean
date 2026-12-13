import Std

/- 《乐山大佛世界文化和自然遗产保护条例》
乐山市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
-/

namespace LocalLaw.«四川省».«乐山市».«乐山大佛世界文化和自然遗产保护条例»

/- 原文
第十二条　巨型睡佛是由乌尤、凌云、龟城三山轮廓形成的自然景观。对构成巨型睡佛景观要素的山体、植被等进行整体保护、系统修复、综合治理，保持山体及其轮廓的自然形态。
加强地质灾害隐患排查，实时监测、联网监控存在地质灾害隐患的山体，对已破损或者存在安全隐患的山体，按照谁管理谁负责、谁破坏谁修复的原则及时修复治理。
-/

/- 第二款山体修复触发条件。对已破损或者存在安全隐患的山体，应及时修复治理。 -/
def landformRepairRequiredRule (alreadyDamaged : Bool) (hasSafetyHazard : Bool) : Bool :=
  alreadyDamaged || hasSafetyHazard

theorem landformRepairRequired (alreadyDamaged : Bool) (hasSafetyHazard : Bool) :
    landformRepairRequiredRule alreadyDamaged hasSafetyHazard = true ↔ alreadyDamaged = true ∨ hasSafetyHazard = true := by
  cases alreadyDamaged <;> cases hasSafetyHazard <;> decide

example : landformRepairRequiredRule false true = true := by decide
example : landformRepairRequiredRule false false = false := by decide

/- 原文
第十五条　保护岷江、大渡河、青衣江三江汇流自然景观的完整性，建立健全水体、岸线、水上活动的保护管理制度。
在乐山大佛保护范围内水域干流和支流沿岸划定生态缓冲带，禁止侵占水域岸线、填河造地等行为，严格控制与生态保护无关的开发活动；在不影响行洪和防洪工程设施安全的前提下，因地制宜建设人工湿地、水源涵养林、河岸生态公益林等生态环境治理与保护工程，大力修复沿江沿河生态系统，提高水环境承载能力。
船舶应当按照国家相关规定和标准配备相应的防污设备和器材，船舶产生的垃圾、污水等废弃物、污染物应当收集回收上岸处理，禁止直接向水体排放或者倾倒；严格执行船舶水污染物排放控制标准，淘汰不符合标准要求的高污染、高能耗、老旧落后船舶。
乐山大佛保护管理机构应当会同有关部门在征求社会公众意见后，划定禁止游泳、垂钓、捕鱼等污染损害水环境行为的水域和时段，并向社会公布。
-/

/- 第四款划定水域和时段的程序。乐山大佛保护管理机构应会同有关部门在征求公众意见后划定相关水域和时段，并向社会公布。 -/
def waterAreaDesignationProcedureRule (coordinatesWithDepartments : Bool) (consultsBeforeDesignation : Bool) (publishesDesignation : Bool) : Bool :=
  coordinatesWithDepartments && consultsBeforeDesignation && publishesDesignation

theorem waterAreaDesignationProcedure (coordinatesWithDepartments : Bool) (consultsBeforeDesignation : Bool) (publishesDesignation : Bool) :
    waterAreaDesignationProcedureRule coordinatesWithDepartments consultsBeforeDesignation publishesDesignation = true ↔ coordinatesWithDepartments = true ∧ consultsBeforeDesignation = true ∧ publishesDesignation = true := by
  cases coordinatesWithDepartments <;> cases consultsBeforeDesignation <;> cases publishesDesignation <;> decide

example : waterAreaDesignationProcedureRule true true true = true := by decide
example : waterAreaDesignationProcedureRule true false true = false := by decide

/- 原文
第十六条　践行绿水青山就是金山银山理念，建立森林资源保护和培育、森林防火、森林病虫害防治等制度，保障森林生态安全。
对古树名木进行调查、鉴定、登记造册，建立档案，设立保护标志，落实保护措施。
-/

/- 第二款古树名木保护。对古树名木进行调查、鉴定、登记造册，建立档案，设立保护标志，落实保护措施。 -/
def heritageTreeProtectionRule (surveyIdentifyRegisterAndArchive : Bool) (markedAndProtected : Bool) : Bool :=
  surveyIdentifyRegisterAndArchive && markedAndProtected

theorem heritageTreeProtection (surveyIdentifyRegisterAndArchive : Bool) (markedAndProtected : Bool) :
    heritageTreeProtectionRule surveyIdentifyRegisterAndArchive markedAndProtected = true ↔ surveyIdentifyRegisterAndArchive = true ∧ markedAndProtected = true := by
  cases surveyIdentifyRegisterAndArchive <;> cases markedAndProtected <;> decide

example : heritageTreeProtectionRule true true = true := by decide
example : heritageTreeProtectionRule true false = false := by decide

/- 原文
第十七条　乐山大佛保护范围内禁止下列活动：
（一）擅自出让或者变相出让世界遗产资源；
（二）建设污染环境、破坏生态和造成水土流失的设施；
（三）非法砍伐林木、采挖野生植物、损害古树名木，毁林开垦、毁林采种、砍柴以及违反操作技术规程采脂、挖笋、掘根、剥树皮、过度修枝等毁林行为；
（四）非法猎捕野生动物；
（五）在文物古迹、人文景物或者设施上刻划、涂污；
（六）非法从事开山、采石、垦荒、开矿、取土等破坏地表、地貌的活动；
（七）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性等物品设施；
（八）设立各类开发区、度假区，从事别墅建设和房地产开发经营；
（九）违法建设宾馆、招待所、疗养院及各类培训中心等建筑物、构筑物和其他设施；
（十）擅自引进外来植物和动物物种；
（十一）擅自改变水系自然环境现状；
（十二）在禁止水域、禁止时段游泳、垂钓、捕鱼或者其他污染损害水环境的行为；
（十三）在禁火区域内吸烟、生火；
（十四）向水域或者陆地乱扔废弃物；
（十五）敞放牲畜、违法放牧，建设畜禽养殖场、养殖小区；
（十六）擅自设置、张贴商业广告；
（十七）擅自移动或者破坏界碑标识；
（十八）其他损害世界遗产原真性和完整性、破坏生态环境的行为。
-/

/- 第五项刻划涂污。乐山大佛保护范围内禁止在文物古迹、人文景物或者设施上刻划、涂污。 -/
def heritageDefacementProhibitionRule (insideProtectionScope : Bool) (marksListedSiteOrFacility : Bool) : Bool :=
  insideProtectionScope && marksListedSiteOrFacility

theorem heritageDefacementProhibition (insideProtectionScope : Bool) (marksListedSiteOrFacility : Bool) :
    heritageDefacementProhibitionRule insideProtectionScope marksListedSiteOrFacility = true ↔ insideProtectionScope = true ∧ marksListedSiteOrFacility = true := by
  cases insideProtectionScope <;> cases marksListedSiteOrFacility <;> decide

example : heritageDefacementProhibitionRule true true = true := by decide
example : heritageDefacementProhibitionRule false true = false := by decide

end LocalLaw.«四川省».«乐山市».«乐山大佛世界文化和自然遗产保护条例»
