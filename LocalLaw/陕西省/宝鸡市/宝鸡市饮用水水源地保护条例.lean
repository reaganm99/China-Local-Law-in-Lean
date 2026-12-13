import Std

/- 《宝鸡市饮用水水源地保护条例》
宝鸡市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
-/

namespace LocalLaw.«陕西省».«宝鸡市».«宝鸡市饮用水水源地保护条例»

/- 原文
第十八条　在饮用水水源保护区和准保护区内，禁止以下行为：
（一）向水体排放油类、酸液、碱液、剧毒废液；
（二）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
（三）在水体清洗装贮过油类或者有毒有害污染物的车辆和容器；
（四）违反国家有关规定或者标准，向水体排放热废水或者含病原体的污水；
（五）向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物或者向江河湖泊、渠道、水库及其最高水位线以下的滩地、岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物或者其他污染物；
（六）向水体排放、倾倒放射性固体废物或者含有高放射性和中放射性物质的废水；
（七）法律法规规定的其他可能污染饮用水水体的行为。
禁止运输危险化学品的车辆通过饮用水地表水水源保护区，确需通过的，应当依照国务院《危险化学品安全管理条例》的有关规定执行。
-/

/- 保护区和准保护区的城镇垃圾排放、倾倒。饮用水水源保护区和准保护区均禁止向水体排放或倾倒城镇垃圾。 -/
def urbanWasteDischargeProhibited (protectedZone quasiProtected intoWater : Bool) : Bool :=
  (protectedZone || quasiProtected) && intoWater

theorem quasi_zone_waste_discharge_prohibited :
    urbanWasteDischargeProhibited false true true = true := by decide

example : urbanWasteDischargeProhibited true false true = true := by decide
example : urbanWasteDischargeProhibited true true false = false := by decide

/- 原文
第二十四条　在分散式饮用水水源地保护范围内禁止以下行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设置畜禽养殖场、养殖小区；
（三）使用剧毒、高毒农药；
（四）修建渗水的厕所、化粪池和渗水坑；
（五）设立粪便、生活垃圾的收集、转运站，堆放医疗垃圾；
（六）设立有毒、有害化学物品仓库、堆栈；
（七）向水体倾倒排放生活垃圾、污水以及其他可能污染水体的物质；
（八）法律法规规定的其他可能污染饮用水水体的行为。
在分散式饮用水水源地保护范围内已建成排放污染物的建设项目，应依法予以拆除或关闭。
在分散式饮用水水源地保护范围内禁止擅自改变、破坏地理界标和警示标志。
-/

/- 已建成的排污建设项目。分散式水源地保护范围内已建成且排放污染物的建设项目，应依法拆除或关闭。 -/
def removalOrClosureRequired (withinDispersedSource built discharges : Bool) : Bool :=
  withinDispersedSource && built && discharges

theorem completed_polluting_project_triggers_removal_or_closure :
    removalOrClosureRequired true true true = true := by decide

example : removalOrClosureRequired true true true = true := by decide
example : removalOrClosureRequired true false true = false := by decide

/- 原文
第二十六条　市、县（区）相关部门，应依照各自职责对饮用水水源地保护实施监督管理：
（一）水行政主管部门对饮用水水资源实施统一监督管理。负责饮用水水源地水资源保护工作；合理配置水资源，优先保障饮用水取水；做好饮用水水源地水土保持工作；负责农村安全饮水工作；建设农村饮用水备用水源地；
（二）自然资源和规划主管部门负责涉及饮用水水源地矿山地质环境恢复治理工作；配合相关部门做好地下水污染防治、监测工作；编制国土空间规划时，应当充分考虑饮用水水源保护需要，严格控制饮用水水源保护区内的规划用地和项目建设；
（三）生态环境、农业农村（畜牧）主管部门会同有关部门划定畜牧业禁养区或者限养区并组织实施；农业农村主管部门监督管理饮用水水源地内种植业和畜禽养殖业的生产经营，禁止在饮用水源保护区内滥用化肥；
（四）林业主管部门负责饮用水水源地森林、林地、自然植被和湿地的保护管理；
（五）文化和旅游主管部门负责饮用水水源地旅游活动的环境保护工作；
（六）公安机关负责对通过饮用水水源保护区的危化品运输车辆进行监督管理；依法打击涉及饮用水水源地保护的违法犯罪行为；
（七）卫生健康主管部门负责饮用水水源地卫生防疫等工作。
市区和县城饮用水供水专项规划编制、饮水安全工作、备用水源建设由供水主管部门负责。
-/

/- 饮用水供水及旅游环境保护的职责。市区和县城的供水专项规划、饮水安全与备用水源建设由供水主管部门负责。水源地旅游活动环境保护由文化和旅游主管部门负责。 -/
inductive WaterFunction where
  | supplyPlan | drinkingWaterSafety | backupSource | tourismProtection

inductive WaterAuthority where
  | supply | cultureAndTourism
  deriving DecidableEq

def waterAuthority : WaterFunction → WaterAuthority
  | .supplyPlan | .drinkingWaterSafety | .backupSource => .supply
  | .tourismProtection => .cultureAndTourism

theorem urban_supply_functions_assigned_to_supply :
    waterAuthority .supplyPlan = .supply ∧
    waterAuthority .drinkingWaterSafety = .supply ∧
    waterAuthority .backupSource = .supply := by decide

example : waterAuthority .tourismProtection = .cultureAndTourism := by decide
example : waterAuthority .supplyPlan ≠ .cultureAndTourism := by decide

end LocalLaw.«陕西省».«宝鸡市».«宝鸡市饮用水水源地保护条例»
