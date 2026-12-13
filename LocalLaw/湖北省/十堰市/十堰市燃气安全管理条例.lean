import Std

/- 《十堰市燃气安全管理条例》
十堰市人民代表大会常务委员会 · 索引公布日 2024-12-17，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
-/

namespace LocalLaw.«湖北省».«十堰市».«十堰市燃气安全管理条例»

/- 原文
第二条　本条例适用于本市行政区域内燃气的规划、建设、经营、使用、设施保护、事故预防与处置等方面的安全管理活动。
天然气、液化石油气的生产和进口，城市门站以前的长距离天然气管道输送，燃气作为工业生产原料的使用，沼气、秸秆气的生产和使用，不适用本条例。
本条例所称燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气和液化石油气等。
-/

/- 地域与工业原料例外。市域内燃气管理原则上适用；工业生产原料使用排除。 -/
def scopeForActivity (inCity coveredActivity industrialFeedstock : Bool) : Bool :=
  inCity && coveredActivity && !industrialFeedstock

theorem industrialFeedstockExcluded (coveredActivity : Bool) :
    scopeForActivity true coveredActivity true = false := by
  cases coveredActivity <;> decide

example : scopeForActivity true true false = true := by decide
example : scopeForActivity true true true = false := by decide

/- 原文
第五条　市城市管理执法主管部门是本市的燃气主管部门，负责全市燃气安全管理工作。县（市、区）人民政府确定的燃气主管部门负责本行政区域内的燃气安全管理工作。
发展和改革、教育、公安、民政、自然资源和城乡建设、住房和城市更新、交通运输、商务、文化和旅游、应急管理、市场监督管理、消防救援等相关部门，按照有关法律、法规规定以及各级安全生产委员会依照法定程序确定的职责做好燃气安全管理相关工作。
-/

/- 市级主管机关。市城市管理执法主管部门为市燃气主管部门。 -/
def municipalAssignment (municipalMatter assignedToUrbanManagement : Bool) : Bool :=
  !municipalMatter || assignedToUrbanManagement

theorem municipalAssignmentRequiresAssignedtourbanmanagement (assignedToUrbanManagement : Bool) :
    municipalAssignment true assignedToUrbanManagement = true ↔ assignedToUrbanManagement = true := by
  cases assignedToUrbanManagement <;> decide

example : municipalAssignment true true = true := by decide
example : municipalAssignment true false = false := by decide

/- 原文
第十五条　在燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动：
（一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
（二）进行爆破、取土等作业或者动用明火；
（三）倾倒、排放腐蚀性物质；
（四）放置易燃易爆危险物品或者种植深根植物；
（五）其他危及燃气设施安全的活动。
-/

/- 保护范围内的建设用地约束。燃气设施保护范围内禁止建设占压地下燃气管线的建筑物、构筑物或其他设施。 -/
def constructionProhibited (withinProtectedArea constructionEncroaches : Bool) : Bool :=
  withinProtectedArea && constructionEncroaches

theorem encroachmentInProtectedAreaIsProhibited (withinProtectedArea : Bool) :
    constructionProhibited withinProtectedArea true = true ↔ withinProtectedArea = true := by
  cases withinProtectedArea <;> decide

example : constructionProhibited true true = true := by decide
example : constructionProhibited true false = false := by decide

/- 原文
第二十二条　管道燃气经营者对其供气范围内的市政燃气设施、建筑区划内业主专有部分以外的燃气设施，承担运行、维护和更新改造的责任。
非居民用户的燃气设施，由管道燃气经营者按照供用气合同的约定承担相应的管理责任；居民用户的户内燃气设施，由管道燃气经营者和用户按照湖北省和市人民政府燃气主管部门的规定承担运行、维护和更新改造等责任。
-/

/- 非居民用户燃气设施的合同责任。经营者按供用气合同约定承担非居民用户设施管理责任。 -/
def nonresidentialDutyCompliance (nonresidentialFacility operatorFulfillsContractDuty : Bool) : Bool :=
  !nonresidentialFacility || operatorFulfillsContractDuty

theorem nonresidentialDutyComplianceRequiresOperatorfulfillscontractduty (operatorFulfillsContractDuty : Bool) :
    nonresidentialDutyCompliance true operatorFulfillsContractDuty = true ↔ operatorFulfillsContractDuty = true := by
  cases operatorFulfillsContractDuty <;> decide

example : nonresidentialDutyCompliance true true = true := by decide
example : nonresidentialDutyCompliance true false = false := by decide

/- 原文
第二十六条　瓶装燃气实行统一配送。用户向瓶装燃气经营者预约订气，瓶装燃气经营者指派送气服务人员在约定时限内直接配送入户，用户不得自提气瓶。送气服务人员每次配送气瓶，应当对瓶体、阀门、软管等开展安全检查，并当场检验燃气系统连接的气密性，将配送、安检的相关情况上传信息化管理系统。
配送燃气气瓶的车辆应当符合危险货物安全运输要求、设置统一的燃气经营者标识、配备充足的安全设施，装载气瓶的数量不得超过安全要求。配送的车辆标准、配送范围、经营方式等按照国家法律、法规以及本市相关规定执行。
瓶装燃气经营者应当加强对气瓶配送车辆的安全管理和送气服务人员的培训，承担相应的安全责任。
-/

/- 预约配送及交付方式。经营者在约定时限内直接配送入户，用户不得自提。 -/
def deliveryCompliant (onTime homeDelivery selfPickup : Bool) : Bool :=
  onTime && homeDelivery && !selfPickup

theorem onTimeDeliveryRequiresHomeService (homeDelivery selfPickup : Bool) :
    deliveryCompliant true homeDelivery selfPickup = true ↔
      homeDelivery = true ∧ selfPickup = false := by
  cases homeDelivery <;> cases selfPickup <;> decide

example : deliveryCompliant true true false = true := by decide
example : deliveryCompliant true false true = false := by decide

/- 原文
第三十三条　使用燃气的企业、单位应当将燃气安全纳入本企业、单位的安全生产管理工作目标，制定安全用气操作规程，加强对操作维护人员燃气安全知识和操作技能的培训。
-/

/- 安全生产管理目标。使用燃气的企业、单位须将燃气安全纳入安全生产管理工作目标。 -/
def managementGoalCompliance (enterpriseUsesGas gasIncludedInGoals : Bool) : Bool :=
  !enterpriseUsesGas || gasIncludedInGoals

theorem managementGoalComplianceRequiresGasincludedingoals (gasIncludedInGoals : Bool) :
    managementGoalCompliance true gasIncludedInGoals = true ↔ gasIncludedInGoals = true := by
  cases gasIncludedInGoals <;> decide

example : managementGoalCompliance true true = true := by decide
example : managementGoalCompliance true false = false := by decide

/- 原文
第四十条　市、县（市、区）人民政府应当组织燃气主管部门以及其他有关部门，每年至少进行一次燃气安全专项检查。
市、县（市、区）燃气主管部门和相关部门应当建立燃气安全隐患排查制度，加强对燃气安全工作的监督检查，发现问题及时督促整改。对公众聚集场所使用燃气的应当实施重点安全检查，建立定期检查和日常检查制度，及时查处未按要求开展随瓶安检、违规充装、未依法开展气瓶检测等违法违规行为。
燃气经营者应当定期对供气范围内的燃气设施进行安全评估。
-/

/- 政府年度专项检查。市、县级政府每年至少组织一次燃气安全专项检查。 -/
def annualInspectionMet (count : Nat) : Bool :=
  decide (1 ≤ count)

theorem noChecksFailsAnnualMinimum : annualInspectionMet 0 = false := by decide

example : annualInspectionMet 1 = true := by decide
example : annualInspectionMet 0 = false := by decide

end LocalLaw.«湖北省».«十堰市».«十堰市燃气安全管理条例»
