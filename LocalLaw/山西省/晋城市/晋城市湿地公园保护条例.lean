import Std

/- 《晋城市湿地公园保护条例》
晋城市人民代表大会常务委员会 · 索引公布日 2023-08-11，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市湿地公园保护条例»

/- 原文
第十条　在河道管理范围内规划建设湿地公园的，应当经过水行政主管部门同意，其工程设施应当符合防洪标准、岸线规划和其他技术要求，不得危害堤防安全、影响河势稳定、妨碍行洪畅通。
规划建设湿地公园应当统筹考虑河流上下游、左右岸，维护河流的系统性，维持湿地生物多样性以及湿地生态系统结构与功能的完整性。
-/

/- 河道管理范围内的水行政同意。在河道管理范围内须同时满足同意、工程标准与河道保护条件 -/
def riverScopeConditions (approval floodStandard shorelinePlan technicalRequirements
    leveeSafe riverStable floodPassageClear : Bool) : Bool :=
  approval && floodStandard && shorelinePlan && technicalRequirements &&
    leveeSafe && riverStable && floodPassageClear

theorem river_scope_requires_water_approval (approval : Bool) :
    riverScopeConditions approval true true true true true true = approval := by
  cases approval <;> rfl

example : riverScopeConditions true true true true true true true = true := rfl
example : riverScopeConditions true true true true true false true = false := rfl

/- 原文
第二十二条　除国家另有规定外，湿地公园内禁止下列行为：
（一）开（围）垦、填埋或者排干湿地；
（二）截断湿地水源；
（三）挖沙、采矿；
（四）倾倒有毒有害物质、废弃物、垃圾；
（五）从事房地产、度假村、高尔夫球场、风力发电、光伏发电等任何不符合主体功能定位的建设项目和开发活动；
（六）破坏野生动物栖息地和迁徙通道、鱼类洄游通道，滥采滥捕野生动植物；
（七）引入外来物种；
（八）擅自放牧、捕捞、取土、取水、排污、放生；
（九）其他破坏湿地及其生态功能的活动。
-/

/- 园内挖沙采矿及国家另有规定的例外。园内挖沙或采矿触发本条第三项禁令，受国家另有规定的例外约束 -/
def extractionBanned (inPark sandDigging mining nationalException : Bool) : Bool :=
  inPark && (sandDigging || mining) && !nationalException

theorem national_exception_prevents_extraction_ban (inPark sandDigging mining : Bool) :
    extractionBanned inPark sandDigging mining true = false := by
  simp [extractionBanned]

example : extractionBanned true false true false = true := rfl
example : extractionBanned true true false true = false := rfl

end LocalLaw.«山西省».«晋城市».«晋城市湿地公园保护条例»
