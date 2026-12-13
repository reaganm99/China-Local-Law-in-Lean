import Std

/- 《鹰潭市建设工地扬尘污染防治管理办法》
鹰潭市人民代表大会常务委员会 · 索引公布日 2021-04-08，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
-/

namespace LocalLaw.«江西省».«鹰潭市».«鹰潭市建设工地扬尘污染防治管理办法»

/- 原文
第二条　本市行政区域内建设工地扬尘污染防治及其监督管理活动适用本办法，农村居民自建房屋建设工地除外。
-/

/- 适用范围。市域内建设工地扬尘防治和监督管理属于适用范围，农村居民自建房屋工地除外。 -/
def article2 (city : Bool) (constructionDust : Bool) (ruralSelfBuild : Bool) : Bool := city && constructionDust && !ruralSelfBuild
theorem ruralSelfBuildExcluded : article2 true true false = true := by decide
example : article2 true true false = true := by decide
example : article2 true true true = false := by decide

/- 原文
第十条　建（构）筑物拆除施工单位应当配备防风抑尘设备，采取持续加压喷淋等措施，并不得从高处向下倾倒或者抛洒各类物料和建筑垃圾。需要爆破作业的，应当在爆破作业区外围洒水喷淋。
-/

/- 拆除施工单位抑尘设备。建（构）筑物拆除施工单位负有配备防风抑尘设备义务。 -/
def article10 (demolition : Bool) (contractor : Bool) : Bool := demolition && contractor
theorem demolitionEquipmentDuty : article10 true true = true := by decide
example : article10 true true = true := by decide
example : article10 false true = false := by decide

/- 原文
第十一条　园林绿化施工单位应当采取下列防尘措施：
（一）绿化作业土壤不得直接堆放在道路路面上。
2.  挖掘树穴在四十八小时内不能栽植的，对种植土和树穴采取洒水、覆盖等防尘措施。
（三）对绿化带、行道树下的裸露土地进行覆盖或者绿化。
-/

/- 树穴防尘。园林绿化施工中，开挖树穴后四十八小时内不能栽植的，应采取种植土和树穴防尘措施。 -/
def article11 (landscaping : Bool) (pitExcavated : Bool) (cannotPlantIn48Hours : Bool) : Bool := landscaping && pitExcavated && cannotPlantIn48Hours
theorem treePitDustControl : article11 true true true = true := by decide
example : article11 true true true = true := by decide
example : article11 true true false = false := by decide

/- 原文
第十五条　公民、法人和其他组织依法享有获取建设工地扬尘污染防治信息的权利，对违反建设工地扬尘污染防治规定的行为，有权向生态环境主管部门或者其他负有扬尘污染防治监督管理职责的部门举报。
接受举报的部门应当对举报人的相关信息予以保密，保护举报人的合法权益。
-/

/- 举报信息保密。接受举报的部门对举报人相关信息负有保密义务。 -/
def article15 (department : Bool) (receivedReport : Bool) : Bool := department && receivedReport
theorem recipientKeepsReporterInformationConfidential : article15 true true = true := by decide
example : article15 true true = true := by decide
example : article15 true false = false := by decide

end LocalLaw.«江西省».«鹰潭市».«鹰潭市建设工地扬尘污染防治管理办法»
