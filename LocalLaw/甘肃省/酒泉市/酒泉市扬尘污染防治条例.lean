import Std

/- 《酒泉市扬尘污染防治条例》
酒泉市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
-/

namespace LocalLaw.«甘肃省».«酒泉市».«酒泉市扬尘污染防治条例»

/- 原文
第二条　本条例适用于本市行政区域内建设工程施工，装饰装修施工，绿化工程施工，道路清扫保洁，物料贮存、装卸与运输，矿产资源开发利用和生态环境恢复治理，草原、荒漠戈壁区建设等活动以及裸露土地（除耕地外）产生的环境空气颗粒物对大气造成的扬尘污染防治及其监督管理活动。
-/

/- 裸露土地扬尘。市域内裸露土地导致的扬尘纳入适用范围，耕地除外。 -/
def croplandExcludedRule (inCity bare cropland dust : Bool) : Bool :=
  inCity && bare && !cropland && dust

theorem croplandExcluded : croplandExcludedRule true true true true = false := by
  decide

example : croplandExcludedRule true true false true = true := by decide
example : croplandExcludedRule false true false true = false := by decide

/- 原文
第八条　市人民政府生态环境主管部门及其派出机构分别对市、县（市、区）扬尘污染防治实施统一监督管理；负责协调和督促有关主管部门履行行业监督管理职责。
市、县（市、区）人民政府其他有关主管部门在各自职责范围内，重点履行以下扬尘污染防治监督管理职责：
（一）住房和城乡建设主管部门负责房屋建筑及其附属设施建设工程施工，市政工程施工，建（构）筑物拆除工程施工，物料堆放，城市绿化工程施工，城市道路清扫保洁，以及生活垃圾、建筑垃圾排放、运输、消纳等扬尘污染防治的监督管理。
（二）城市管理和综合执法部门负责城市规划区内违法建（构）筑物拆除工程施工，装饰装修施工，以及煤炭、渣土、砂石、土方、灰浆等散装、流体物料运输过程中扬尘污染防治的监督管理。
（三）自然资源主管部门负责城市规划区内储备土地，未确定建设单位的建设用地等扬尘污染防治的监督管理。
（四）交通运输主管部门负责除市政工程以外的交通基础设施建设工程施工扬尘污染防治的监督管理。
（五）水务主管部门负责水利设施施工，河道管理范围内生产作业，以及水利工程建设用地等扬尘污染防治的监督管理。
（六）能源主管部门负责新能源建设项目施工扬尘污染防治的监督管理。
（七）商务主管部门负责再生资源回收经营场所扬尘污染防治的监督管理。
（八）公安机关交通管理部门负责设定煤炭、渣土、砂石、土方、灰浆等散装、流体物料运输车辆限制、禁止通行的区域、路段和时间。
其他负有扬尘污染防治监督管理职责的部门，在各自职责范围内负责扬尘污染防治的监督管理工作。
-/

/- 生态环境主管部门职责。市级由市生态环境主管部门统一监管，县级由其派出机构统一监管。 -/
def branchSupervisesCountyRule (county branch : Bool) : Bool :=
  county == branch

theorem branchSupervisesCounty : branchSupervisesCountyRule true true = true := by
  decide

example : branchSupervisesCountyRule false false = true := by decide
example : branchSupervisesCountyRule true false = false := by decide

/- 原文
第十三条　建设工程施工，应当采取下列扬尘污染防治措施：
（一）施工工地周围设置连续硬质密闭围挡。城区主要路段的工地围挡高度不低于2.5米，一般路段的工地围挡高度不低于1.8米；
（二）施工工地内裸露地面覆盖防尘布或者防尘网；
（三）施工工地车辆出入口内侧设置洗车设施和污水沉淀池，车辆冲洗干净后方可驶出工地；
（四）施工工地车行道路、材料加工区、生活区采用混凝土、沥青或者细石等材料实施硬化处理，并采取定时洒水、喷淋等防尘措施，其他非施工场地进行固化、覆盖或者临时绿化，不得有裸露地面；
（五）施工现场内建筑土方、工程渣土、建筑垃圾应及时清运，清运时应当采取完全密闭或者其他措施防止遗撒、泄漏、飞扬，在场内存放的，应采用防尘网或者防尘布遮盖；
（六）土石方作业、地下工程作业、爆破作业等易产生扬尘的施工作业，应当采取洒水抑尘等防尘措施；
（七）城区施工工地按照规定使用预拌混凝土、预拌砂浆；
（八）水泥、粉煤灰、灰土、砂石等易产生扬尘的细颗粒建筑材料密闭存放或者覆盖，使用过程中采取有效措施防止扬尘；
（九）在大风气象条件下不适宜室外作业时，应当停止土石方作业、拆除作业等易产生扬尘的施工作业，并采取洒水抑尘等防尘措施；
（十）法律、法规规定应当采取的其他扬尘污染防治措施。
-/

/- 城区围挡高度。城区主要路段围挡至少250厘米，一般路段至少180厘米。 -/
def mainRoadBelowMinimumRule (mainRoad : Bool) (heightCm : Nat) : Bool :=
  decide ((if mainRoad then 250 else 180) ≤ heightCm)

theorem mainRoadBelowMinimum : mainRoadBelowMinimumRule true 249 = false := by
  decide

example : mainRoadBelowMinimumRule true 250 = true := by decide
example : mainRoadBelowMinimumRule false 179 = false := by decide

/- 原文
第十六条　建（构）筑物拆除工程施工，除符合本条例第十三条规定外，还应当采取下列扬尘污染防治措施：
（一）人口密集区及临街区域拆除作业，设置防护排架，并外挂不低于2000目/100平方厘米的密目防尘网；
（二）全程实行持续洒水、喷淋方式进行湿法作业，但采取洒水、喷淋可能导致危及施工安全的除外；
（三）采取爆破方式进行拆除的，爆破前采取内外洒水、喷淋等方式淋湿建（构）筑物，爆破后立即采取相应防尘措施。
建（构）筑物拆除工程完成后，应当对裸露地面进行覆盖；裸露时间超过三个月的，应当采取绿化、铺装等防尘措施。需要停止拆除施工超过一个月的，应当采取适宜方式围挡建（构）筑物。
-/

/- 拆除完工后的裸露地面。完工后覆盖裸露地面。裸露时间超过三个月时，还须采取绿化、铺装等防尘措施。 -/
def threeMonthsNoExtraMeasureRule (months : Nat) (covered extraMeasure : Bool) : Bool :=
  covered && (decide (months ≤ 3) || extraMeasure)

theorem threeMonthsNoExtraMeasure : threeMonthsNoExtraMeasureRule 3 true false = true := by
  decide

example : threeMonthsNoExtraMeasureRule 4 true true = true := by decide
example : threeMonthsNoExtraMeasureRule 4 true false = false := by decide

end LocalLaw.«甘肃省».«酒泉市».«酒泉市扬尘污染防治条例»
