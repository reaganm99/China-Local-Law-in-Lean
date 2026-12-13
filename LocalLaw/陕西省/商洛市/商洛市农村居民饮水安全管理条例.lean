import Std

/- 《商洛市农村居民饮水安全管理条例》
商洛市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
-/

namespace LocalLaw.«陕西省».«商洛市».«商洛市农村居民饮水安全管理条例»

/- 原文
第十一条　市、县（区）、镇人民政府、街道办事处应当在饮水水源保护区的边界设立符合国家标准的地理界标和明显的警示标志，设置符合保护区建设要求的隔离防护设施。
-/

/- 边界标示。饮水水源保护区边界应设符合国家标准的地理界标和明显警示标志 -/
def boundaryMarkingCompliant (nationalStandardMarkers conspicuousWarningSigns : Bool) : Bool := nationalStandardMarkers && conspicuousWarningSigns
theorem boundaryMarkingCompliantCase (nationalStandardMarkers : Bool) : boundaryMarkingCompliant nationalStandardMarkers false = false := by simp [boundaryMarkingCompliant]
example : boundaryMarkingCompliant true true = true := by decide
example : boundaryMarkingCompliant true false = false := by decide

/- 原文
第十二条　在农村居民饮水水源准保护区内，禁止下列行为：
（一）新建扩建制药、化工、造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼油、电镀、农药等对水体污染严重的建设项目；
（二）改建建设项目，增加排污量；
（三）破坏水源涵养林、护岸林以及与水源保护相关的植被；
（四）向水域倾倒工业废渣、垃圾、粪便及其他废弃物；
（五）设置易溶性、有毒有害废弃物暂存和转运站；
（六）使用剧毒、高残留农药；
（七）使用炸药、毒药捕杀鱼类和其他生物；
（八）使用不符合国家规定防污条件的运载工具，运载油类、粪便及其他有毒有害物品通过水源保护区。
禁止运输危险化学品的车辆通过饮水地表水水源保护区；确需通过的，依照国家和省有关规定执行。
-/

/- 第二项。农村居民饮水水源准保护区内禁止增加排污量的建设项目改建 -/
def pollutionIncreasingRebuildProhibited (inQuasiProtectionZone rebuild higherPollutantDischarge : Bool) : Bool := inQuasiProtectionZone && rebuild && higherPollutantDischarge
theorem pollutionIncreasingRebuildProhibitedCase (inQuasiProtectionZone rebuild : Bool) : pollutionIncreasingRebuildProhibited inQuasiProtectionZone rebuild false = false := by simp [pollutionIncreasingRebuildProhibited]
example : pollutionIncreasingRebuildProhibited true true true = true := by decide
example : pollutionIncreasingRebuildProhibited true true false = false := by decide

/- 原文
第十八条　有符合水质、水量要求的水源，应规划建造集中供水工程；有条件的，应优先选择联片集中供水或管网延伸供水方式。其中水源和供水范围，可跨行政区域进行规划。
受水源、地形、居住、电力、经济等条件限制，不适宜建造集中供水工程时，可根据当地实际情况规划建造分散供水工程。
-/

/- 集中供水规划条件。水源同时符合水质和水量要求的，应规划建造集中供水工程 -/
def centralSupplyPlanningRequired (qualityQualified quantityQualified : Bool) : Bool := qualityQualified && quantityQualified
theorem centralSupplyPlanningRequiredCase (qualityQualified : Bool) : centralSupplyPlanningRequired qualityQualified false = false := by simp [centralSupplyPlanningRequired]
example : centralSupplyPlanningRequired true true = true := by decide
example : centralSupplyPlanningRequired true false = false := by decide

/- 原文
第二十三条　在农村居民饮水安全工程公共供水管道及其附属设施的安全保护范围内，任何单位和个人不得从事下列活动：
（一）修建建筑物、构筑物；
（二）挖沟、挖坑、采砂、取土；
（三）爆破、打桩、顶进；
（四）修建畜禽饲养场、厕所、渗水坑、污水沟道，堆放垃圾、粪便等污染物；
（五）排放有毒有害物质；
（六）其他危害农村居民饮水安全工程设施和水质的活动。
公共供水管道及其附属设施安全保护范围由市、县（区）供水主管部门划定。
-/

/- 安全保护范围划定。公共供水管道及其附属设施的安全保护范围，由市或县（区）供水主管部门划定 -/
def waterScopeDesignationAuthority (isWaterSupplyAuthority cityLevel countyOrDistrictLevel : Bool) : Bool := isWaterSupplyAuthority && (cityLevel || countyOrDistrictLevel)
theorem waterScopeDesignationAuthorityCase (cityLevel : Bool) : waterScopeDesignationAuthority true cityLevel true = true := by simp [waterScopeDesignationAuthority]
example : waterScopeDesignationAuthority true true false = true := by decide
example : waterScopeDesignationAuthority false true false = false := by decide

/- 原文
第三十五条　当检验结果超出水质指标限值时，应立即重复测定，并增加检测频率。水质检测结果连续超标时，卫生健康、生态环境和水行政主管部门应共同会商，查明原因，并按各自职责分工采取有效措施，确保水质达标。
-/

/- 首次检验超标的程序。检验结果超标时须立即重复测定并增加检测频率 -/
def exceedanceResponseCompliant (limitExceeded repeatedImmediately frequencyIncreased : Bool) : Bool := !limitExceeded || (repeatedImmediately && frequencyIncreased)
theorem exceedanceResponseCompliantCase (repeatedImmediately : Bool) : exceedanceResponseCompliant true repeatedImmediately false = false := by simp [exceedanceResponseCompliant]
example : exceedanceResponseCompliant true true true = true := by decide
example : exceedanceResponseCompliant true true false = false := by decide

end LocalLaw.«陕西省».«商洛市».«商洛市农村居民饮水安全管理条例»
