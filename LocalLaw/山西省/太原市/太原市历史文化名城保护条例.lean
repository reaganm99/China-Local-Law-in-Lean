import Std

/- 《太原市历史文化名城保护条例》
太原市人民代表大会常务委员会 · 索引公布日 2023-04-10，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
-/

namespace LocalLaw.«山西省».«太原市».«太原市历史文化名城保护条例»

/- 原文
第二十九条　历史城区保护更新要严格控制建设强度，确保公共利益优先，实施下列保护要求：
（一）优化历史城区用地功能；
（二）控制建筑密度、容量和高度，保护和改善历史城区居民居住环境；
（三）维持历史街巷空间尺度，不得因解决交通问题而拓宽历史街巷宽度；
（四）改善公共服务配套设施、市政基础设施和交通设施；
（五）优先发展公共交通，建立以公共交通为主的交通出行体系；
（六）符合保护规划规定的其他保护要求。
-/

/- 第（三）项。历史城区保护更新不得因解决交通问题而拓宽历史街巷 -/
def meetsStreetRule (widensHistoricLane addressesTraffic : Bool) : Bool :=
  !(widensHistoricLane && addressesTraffic)

theorem trafficWideningFails (widensHistoricLane : Bool) :
    meetsStreetRule widensHistoricLane true = !widensHistoricLane := by
  cases widensHistoricLane <;> rfl

example : meetsStreetRule true true = false := by decide
example : meetsStreetRule false true = true := by decide

/- 原文
第三十一条　在历史文化名镇、名村保护规划，传统村落保护发展规划和历史文化街区保护规划确定的核心保护范围内，拆除文物、历史建筑以外的建筑物、构筑物或者其他设施的，[应当经市人民政府确定的主管部门批准。]{.mark}
-/

/- 核心保护范围内的拆除。拆除其他建筑物、构筑物或者设施时，应当取得市人民政府确定的主管部门批准 -/
def meetsDemolitionApprovalRule
    (inCoreArea removesOtherStructure departmentApproved : Bool) : Bool :=
  !(inCoreArea && removesOtherStructure) || departmentApproved

theorem unapprovedDemolitionFails (departmentApproved : Bool) :
    meetsDemolitionApprovalRule true true departmentApproved = departmentApproved := by
  rfl

example : meetsDemolitionApprovalRule true true false = false := by decide
example : meetsDemolitionApprovalRule true true true = true := by decide
example : meetsDemolitionApprovalRule false true false = true := by decide

end LocalLaw.«山西省».«太原市».«太原市历史文化名城保护条例»
