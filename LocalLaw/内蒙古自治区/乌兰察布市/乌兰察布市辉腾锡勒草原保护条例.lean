import Std

/- 《乌兰察布市辉腾锡勒草原保护条例》
乌兰察布市人民代表大会常务委员会 · 索引公布日 2025-08-08，施行日 2025-08-08
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市辉腾锡勒草原保护条例»

/- 原文
第十三条　辉腾锡勒草原内景区，应当按照景区主管部门核定的最大承载量，制定和实施游客流量控制预案。根据流量控制预案，建立和完善适时监测、疏导分流、预警上报和特殊预案等游客流量控制系统。
-/

/- 游客流量控制预案及系统。预案以核定最大承载量制定并实施，系统具备四项列明功能 -/
def visitorControlRequirements (basedOnApprovedCapacity planMade planImplemented
    timelyMonitoring diversion warningReport specialPlan : Bool) : Bool :=
  basedOnApprovedCapacity && planMade && planImplemented &&
    timelyMonitoring && diversion && warningReport && specialPlan

theorem visitorControlRequiresWarning (b m i t d s : Bool) :
    visitorControlRequirements b m i t d false s = false := by
  simp [visitorControlRequirements]

example : visitorControlRequirements true true true true true true true = true := by decide
example : visitorControlRequirements true true false true true true true = false := by decide

/- 原文
第十七条　在辉腾锡勒草原禁止从事下列活动：
（一）自然保护区范围内进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动；
（二）铲草皮、挖草炭；
（三）建造坟墓；
（四）排放污水，倾倒、堆放固体废弃物；
（五）破坏草原保护和管理设施设备；
（六）使用破坏草原植被的娱乐设施设备；
（七）超出临时占用草原审批面积和期限开展草原旅游等活动；
（八）违反草原防火、生态环境保护等规定，在草原上搭建帐篷、停放机动车辆、野炊、明火取暖等野外活动；
（九）机动车辆擅自离开道路在草原上行驶（抢险救灾和农牧民搬迁的机动车辆除外）；
（十）其他破坏草原生态环境的活动。
-/

/- 第九项。擅自驶离道路在草原上行驶受禁止，抢险救灾和农牧民搬迁车辆除外 -/
def unauthorizedOffRoadProhibited (unauthorizedOffRoadOnGrassland rescue relocation : Bool) : Bool :=
  unauthorizedOffRoadOnGrassland && !rescue && !relocation

theorem offRoadExceptions (travel rescue relocation : Bool)
    (exception : rescue = true ∨ relocation = true) :
    unauthorizedOffRoadProhibited travel rescue relocation = false := by
  rcases exception with h | h <;> simp [unauthorizedOffRoadProhibited, h]

example : unauthorizedOffRoadProhibited true false false = true := by decide
example : unauthorizedOffRoadProhibited true true false = false := by decide
example : unauthorizedOffRoadProhibited true false true = false := by decide

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市辉腾锡勒草原保护条例»


/- 《乌兰察布市辉腾锡勒草原保护条例》
乌兰察布市人民代表大会常务委员会 · 索引公布日 2025-08-08，施行日 2025-08-08
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市辉腾锡勒草原保护条例».Extra2

/- 原文
第二条　本条例所指的辉腾锡勒草原，位于乌兰察布市察右中旗南部、察右后旗西南、卓资县北端，地理坐标东经112°26′29″至东经112°43′08″，北纬41°03′37″至北纬41°12′25″，面积235.01平方公里。
-/

/- 坐标范围与档案面积。以东经和北纬的秒数表达坐标区间，面积以百分之一平方公里计 -/
def prairieCoordinateWindow (east north : Nat) : Bool :=
  decide (404789 ≤ east ∧ east ≤ 405788 ∧ 147817 ≤ north ∧ north ≤ 148345)

def prairieAreaHundredthsSqKm : Nat := 23501

theorem prairieCoordinateCorners :
    prairieCoordinateWindow 404789 147817 = true ∧
    prairieCoordinateWindow 405788 148345 = true := by decide

example : prairieCoordinateWindow 405000 148000 = true := by decide
example : prairieCoordinateWindow 404788 148000 = false := by decide

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市辉腾锡勒草原保护条例».Extra2
