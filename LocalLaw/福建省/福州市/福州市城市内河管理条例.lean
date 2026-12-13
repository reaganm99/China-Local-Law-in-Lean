import Std

/- 《福州市城市内河管理条例》
福州市人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
-/

namespace LocalLaw.«福建省».«福州市».«福州市城市内河管理条例»

/- 原文
第一条　为了加强本市城市内河管理，发挥城市内河防洪排涝、生态环境、旅游休闲等综合功能，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》、《福建省河道保护管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。0、1、2分别表示防洪排涝、生态环境和旅游休闲功能。 -/
def rule1 (functionCode : Nat) : Bool := functionCode ≤ 2

theorem recreationAmongRiverFunctions : rule1 2 = true := by decide

example : rule1 2 = true := by decide
example : rule1 3 = false := by decide

/- 原文
第五条　城市内河管理实行河长制。本市各级河长负责组织领导相应河段的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作，指导协调和统筹解决相应河段出现的重点难点问题。
-/

/- 河长组织领导责任。相应河段内河长组织领导保护治理事项。 -/
def rule5 (assignedReach protectedMatter : Bool) : Bool := assignedReach && protectedMatter

theorem riverChiefForAssignedReach : rule5 true true = true := by decide

example : rule5 true true = true := by decide
example : rule5 false true = false := by decide

/- 原文
第十六条　城市内河水系实行联排联调，联合调度库湖闸站、联动排水引水，实施排水防涝、生态补水，保证河道畅通、水体质量和合理生态流量，保护城市内河生态环境。
-/

/- 联排联调措施。联排联调包含库湖闸站联合调度与排水引水联动。 -/
def rule16 (coordinatedDispatch linkedDrainageDiversion : Bool) : Bool := coordinatedDispatch && linkedDrainageDiversion

theorem jointDispatchAndDrainageDiversion : rule16 true true = true := by decide

example : rule16 true true = true := by decide
example : rule16 false true = false := by decide

/- 原文
第十七条　城市内河清淤采取常态化清淤和应急清淤相结合的模式，及时控制和消除内源污染，提升城市内河水体质量，保障河道行洪需求。
-/

/- 清淤模式。城市内河采用常态化与应急清淤相结合的模式。 -/
def rule17 (routine emergency : Bool) : Bool := routine && emergency

theorem routineAndEmergencyDredging : rule17 true true = true := by decide

example : rule17 true true = true := by decide
example : rule17 true false = false := by decide

/- 原文
第二十二条　在城市内河管理范围内，禁止下列行为：
（一）擅自放养动物、捞取鱼虫、张网捕鱼；
（二）抛弃、掩埋动物尸体；
（三）倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾、建筑垃圾等固体废物；
（四）炸鱼、毒鱼、电鱼；
（五）未经城镇污水集中处理设施处理直接排放污水；
（六）擅自建设与防洪、水文、交通、园林景观、取水、排水、排污管网无关的设施；
（七）损毁坝闸、护坡、码头、驳岸、护栏等城市内河设施；
（八）弃置、堆放、流放影响行洪、航运和水工程安全的物体；
（九）从事打井、钻探、爆破、挖筑池塘、采石、取土等危害堤防安全的活动；
（十）擅自占用城市内河水域从事餐饮、娱乐等经营活动；
（十一）侵占城市内河规划岸线；
（十二）擅自截弯取直，擅自填堵、缩窄、硬化城市内河；
（十三）擅自铺设缆线、管道；
（十四）法律、法规规定的其他损坏城市内河设施，破坏城市内河生态环境的行为。
-/

/- 第五项排污禁止。管理范围内禁止未经城镇集中处理直接排放污水。 -/
def rule22 (withinArea directlyDischarged treatedCentrally : Bool) : Bool := withinArea && directlyDischarged && !treatedCentrally

theorem untreatedDirectDischargeProhibited : rule22 true true false = true := by decide

example : rule22 true true false = true := by decide
example : rule22 true true true = false := by decide

/- 原文
第三十一条　本条例所称中心城区包括福州市辖区（不含晋安区宦溪镇、寿山乡和日溪乡）和闽侯县荆溪镇、上街镇、南屿镇、南通镇、尚干镇、祥谦镇、青口镇以及连江县琯头镇。
-/

/- 中心城区范围。辖区排除列名三个乡镇，另纳入原文列名的闽侯县乡镇及连江县琯头镇。 -/
def rule31 (withinCityDistrict excludedTown listedMinhouTown guantou : Bool) : Bool := (withinCityDistrict && !excludedTown) || listedMinhouTown || guantou

theorem listedTownsInCenter : rule31 false false false true = true := by decide

example : rule31 false false false true = true := by decide
example : rule31 true true false false = false := by decide

end LocalLaw.«福建省».«福州市».«福州市城市内河管理条例»
