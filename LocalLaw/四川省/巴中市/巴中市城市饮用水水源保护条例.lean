import Std

/- 《巴中市城市饮用水水源保护条例》
巴中市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
-/

namespace LocalLaw.«四川省».«巴中市».«巴中市城市饮用水水源保护条例»

/- 原文
第十四条　发生严重干旱、重大水污染事故、饮用水安全受到威胁、生态应急调水等特殊情况时，市、县级人民政府防汛抗旱指挥机构或者水利主管部门应当按照经批准的应急调度预案，实行应急调度，优先保障居民生活用水，合理安排生产和生态用水，相关流域的人民政府和有关部门及灌溉、供水、水电等各类水工程的使用者、所有者必须执行。
-/

/- 应急调度的用水优先顺序。特殊情形下按经批准的预案实施应急调度时，居民生活用水优先。 -/
def residentialWaterTakesPriorityRule (specialSituation approvedPlan : Bool) : Bool :=
  specialSituation && approvedPlan

theorem residentialWaterTakesPriority (approvedPlan : Bool) (h : approvedPlan = true) : residentialWaterTakesPriorityRule true approvedPlan = true := by
  simp [residentialWaterTakesPriorityRule, *]

example : residentialWaterTakesPriorityRule true true = true := by decide
example : residentialWaterTakesPriorityRule true false = false := by decide

/- 原文
第十七条　在城市饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目；改建建设项目，增加排污量；
（二）新建、改建、扩建产生含汞、镉、铬、砷、铅、镍、氰化物、放射性等有毒有害物质的项目和设施；
（三）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
（四）设置易溶性、有毒有害废弃物和危险废物的暂存和转运场所，设置生活垃圾和工业固体废物的处置场所；
（五）在水域内清洗装贮过油类或者有毒有害物品的车辆、船舶、机械和容器；
（六）向水体排放、倾倒油类、酸液、碱液、有毒废液废水、含病原体的污水、放射性固体废物、工业废渣、城镇垃圾和医疗垃圾；
（七）禁止船舶向水体倾倒垃圾或者排放含油污水、生活污水；
（八）可能严重影响城市饮用水水源水质的矿产勘查、开采；
（九）通行装载剧毒化学品或者危险废物的船舶、车辆。装载其他危险品的船舶、车辆确需驶入饮用水水源保护区内的，应当在驶入该区域的二十四小时前向当地海事管理机构或者公安机关交通管理部门报告，配备防止污染物散落、溢流、渗漏的设施设备，指定专人保障危险品运输安全；
（十）非更新性、非抚育性采伐以及破坏饮用水水源涵养林、护岸林和其他植被；
（十一）使用炸药、毒药、电具等捕杀各种水生动物；
（十二）法律、法规规定的其他可能污染饮用水水源的行为。
-/

/- 准保护区内改建项目的排污量。准保护区内改建建设项目增加排污量的，触发该项禁止。 -/
def reconstructionDischargeIncreaseProhibitedRule (inQuasiProtectionZone reconstruction : Bool) (before after : Nat) : Bool :=
  inQuasiProtectionZone && reconstruction && decide (before < after)

theorem reconstructionDischargeIncreaseProhibited (before after : Nat) (h : before < after) : reconstructionDischargeIncreaseProhibitedRule true true before after = true := by
  simp [reconstructionDischargeIncreaseProhibitedRule, *]

example : reconstructionDischargeIncreaseProhibitedRule true true 10 11 = true := by decide
example : reconstructionDischargeIncreaseProhibitedRule true true 10 10 = false := by decide

/- 原文
第十九条　在城市饮用水水源一级保护区内，除本条例第十八条、第十九条禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）与保护水源无关的船舶停靠、装卸；
（三）使用化肥；
（四）清洗车辆、机械；
（五）爆破、焚烧垃圾、洗涤、放养禽畜；
（六）旅游、游泳、垂钓；
（七）法律、法规规定的其他可能污染饮用水水源的行为。
已建成的与供水设施和保护水源无关的建设项目，由市或县级人民政府依法责令拆除或者关闭。
-/

/- 一级保护区已建项目的处置。一级保护区内已建成项目同时与供水设施和保护水源无关的，触发市或县级政府依法责令拆除或者关闭的规定。 -/
def completedUnrelatedProjectTriggersOrderRule (inPrimaryZone completed relatesToSupply relatesToProtection : Bool) : Bool :=
  inPrimaryZone && completed && !relatesToSupply && !relatesToProtection

theorem completedUnrelatedProjectTriggersOrder (completed : Bool) (h : completed = true) : completedUnrelatedProjectTriggersOrderRule true completed false false = true := by
  simp [completedUnrelatedProjectTriggersOrderRule, *]

example : completedUnrelatedProjectTriggersOrderRule true true false false = true := by decide
example : completedUnrelatedProjectTriggersOrderRule true true false true = false := by decide

/- 原文
第二十九条　市、县级人民政府卫生健康主管部门应当履行下列主要职责：
（一）负责城市饮用水水源保护区及其上游区域影响饮用水水质的卫生防疫工作；
（二）负责饮用水安全卫生的监督管理；
（三）会同生态环境主管部门监督医疗废水及其产生污泥的无害化处理；
（四）法律、法规规定的其他监督管理职责。
-/

/- 饮用水安全卫生的监督管理机关。市和县级人民政府的卫生健康主管部门负责饮用水安全卫生监督管理。 -/
def healthDepartmentSupervisesDrinkingWaterRule (municipal county healthDepartment : Bool) : Bool :=
  (municipal || county) && healthDepartment

theorem healthDepartmentSupervisesDrinkingWater (municipal : Bool) : healthDepartmentSupervisesDrinkingWaterRule municipal true true = true := by
  simp [healthDepartmentSupervisesDrinkingWaterRule, *]

example : healthDepartmentSupervisesDrinkingWaterRule false true true = true := by decide
example : healthDepartmentSupervisesDrinkingWaterRule true false false = false := by decide

end LocalLaw.«四川省».«巴中市».«巴中市城市饮用水水源保护条例»
