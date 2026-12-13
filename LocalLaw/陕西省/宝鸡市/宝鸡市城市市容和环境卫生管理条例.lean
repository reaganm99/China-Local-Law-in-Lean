import Std

/- 《宝鸡市城市市容和环境卫生管理条例》
宝鸡市人民代表大会常务委员会 · 索引公布日 2024-01-02，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
-/

namespace LocalLaw.«陕西省».«宝鸡市».«宝鸡市城市市容和环境卫生管理条例»

/- 原文
第十一条　市容环卫责任人由市容环卫行政主管部门按照以下规定确定：
（一）市政设施、公用设施、环卫设施、人防设施以及其他城市公共基础设施等，由维修养护单位和清洁作业单位根据职责分工负责；
（二）穿越城市的铁路、隧道、公路及其两侧界定的管理范围和河道、水库等水域及其界定的周边范围，由经营管理单位负责；
（三）车站、公交站点、停车场、公园、商场（店）、宾馆、饭店、集贸市场、旅游景区和文化、宗教、体育、娱乐等公共场所，由经营管理单位负责；无经营管理单位的，由所有权人负责；
（四）实行物业管理的居住区，由物业服务人负责；未实行物业管理的居住区，由所有权人或者使用权人负责；所有权人或者使用权人不明的，由居（村）民委员会负责；
（五）建设工地由施工单位和建设单位负责，待建地块由土地使用权人负责，政府储备用地由土地储备机构负责；
（六）废弃的厂房、建（构）筑物由所有权人负责，所有权人无法确定或者联系的，由所在地镇人民政府或街道办事处负责；
（七）机关、团体、部队、企事业等单位的管理区域，由本单位负责；
（八）沿街店铺门前划定的区域，由经营管理单位负责。
按照前款规定责任人仍不明确或者存在争议的，由市容环卫行政主管部门会同街道办事处或镇人民政府确定。
-/

/- 公共场所责任人及争议处理。列举公共场所由经营管理单位负责，无此类单位则由所有权人负责，责任不明确或有争议时由主管部门会同属地机关确定。 -/
inductive VenueAssignment where
  | operator | owner | jointDetermination
  deriving DecidableEq
def venueAssignment (operator unresolvedOrDisputed : Bool) : VenueAssignment :=
  if unresolvedOrDisputed then .jointDetermination
  else if operator then .operator else .owner
theorem publicVenueOwnerFallback : venueAssignment false false = .owner := by decide
example : venueAssignment true false = .operator := by decide
example : venueAssignment true true = .jointDetermination := by decide

/- 原文
第二十三条　道路、广场上设置的窨井、井盖、雨箅等应当保持完好，出现损坏、丢失、移位的，维护管理单位应当立即设置警示标志，采取安全防护措施，并及时维修、更换、正位。
-/

/- 道路广场设施异常维护。设施异常时立即设置警示标志、采取防护措施并及时修复。 -/
def facilityResponse (defect warned safeguarded repaired : Bool) : Bool :=
  !defect || (warned && safeguarded && repaired)
theorem defectRequiresProtection : facilityResponse true true false true = false := by decide
example : facilityResponse true true true true = true := by decide
example : facilityResponse false false false false = true := by decide

/- 原文
第二十四条　户外广告设置应当由自然资源和规划行政主管部门统一规划，明确规定允许或者禁止设置户外广告的区域、街道和建筑物，以及广告设施设置的条件、地点、种类、规模、规格和有效期限等。
-/

/- 户外广告设置规划内容。规划须明确允许或者禁止设置的空间范围及设施设置要求。 -/
def outdoorAdPlan (planningAuthority areaRules facilityRules : Bool) : Bool :=
  planningAuthority && areaRules && facilityRules
theorem planningNeedsFacilityRequirements : outdoorAdPlan true true false = false := by decide
example : outdoorAdPlan true true true = true := by decide
example : outdoorAdPlan false true true = false := by decide

end LocalLaw.«陕西省».«宝鸡市».«宝鸡市城市市容和环境卫生管理条例»
