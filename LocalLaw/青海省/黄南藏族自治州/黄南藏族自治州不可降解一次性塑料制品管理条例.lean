import Std

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
黄南藏族自治州人民代表大会 · 索引公布日 2023-06-29，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
-/

namespace LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州不可降解一次性塑料制品管理条例»

/- 原文
第三条　本州行政区域内依法禁止、限制生产、销售、使用不可降解一次性塑料制品。
禁止、限制不可降解一次性塑料制品实行目录管理制度。禁止、限制目录由州人民政府发展和改革部门会同有关部门拟定，报州人民政府批准，并向社会公布。禁止、限制目录应当包含具体种类、实施时间和适用区域等内容，并实施动态调整。
-/

/- 禁止限制目录的制定程序。发展改革部门会同有关部门拟定目录，报州政府批准并向社会公布。 -/
def catalogProcedure (jointDraft approved published : Bool) : Bool :=
  jointDraft && approved && published

theorem catalogProcedureApplies (jointDraft approved published : Bool) :
    catalogProcedure jointDraft approved published = (jointDraft && approved && published) := by
  rfl

example : catalogProcedure true true true = true := by decide
example : catalogProcedure true true false = false := by decide

/- 原文
第四条　本州行政区域内在应对自然灾害、事故灾害、公共卫生事件和社会安全事件等重大突发公共事件期间，用于特定区域应急保障、物资配送、餐饮服务等的不可降解一次性塑料制品，免于禁止、限制使用，并按照谁使用、谁清理的原则，予以回收处理。
-/

/- 重大突发公共事件期间的回收处理。在特定区域应急用途下享有使用豁免的主体，仍对其使用的制品承担回收处理责任。 -/
def emergencyRecoveryDuty (exemptUse isUser : Bool) : Bool :=
  exemptUse && isUser

theorem emergencyRecoveryDutyApplies (exemptUse isUser : Bool) :
    emergencyRecoveryDuty exemptUse isUser = (exemptUse && isUser) := by
  rfl

example : emergencyRecoveryDuty true true = true := by decide
example : emergencyRecoveryDuty true false = false := by decide

/- 原文
第六条　州、县（市）人民政府应当加强对禁止、限制不可降解一次性塑料制品工作的领导，建立综合协调、联合执法、考核评价机制，协调解决工作中的重大问题，督促有关部门依法履行监督管理职责，并将所需经费纳入本级财政预算。
乡（镇）人民政府、街道办事处应当协助市场监督管理、生态环境等有关部门开展禁止、限制生产、销售、使用及回收不可降解一次性塑料制品工作。
-/

/- 州及县市政府的财政预算职责。州、县（市）政府应将塑料制品禁止、限制管理工作所需经费纳入本级预算。 -/
def budgetInclusionDuty (coveredGovernment requiredFunding : Bool) : Bool :=
  coveredGovernment && requiredFunding

theorem budgetInclusionDutyApplies (coveredGovernment requiredFunding : Bool) :
    budgetInclusionDuty coveredGovernment requiredFunding = (coveredGovernment && requiredFunding) := by
  rfl

example : budgetInclusionDuty true true = true := by decide
example : budgetInclusionDuty true false = false := by decide

/- 原文
第十条　国家机关、事业单位、国有企业等主办的大型会议、会展、商品交易、文娱体育以及其他群众活动，应当停止使用禁止、限制目录内的塑料袋、塑料餐具等不可降解一次性塑料制品，做好塑料制品废弃物的清理回收，防止乱扔乱堆乱放、污染环境。
-/

/- 规定主体主办的大型活动。国家机关、事业单位、国有企业等主办的大型活动应停止使用禁止、限制目录内的不可降解一次性塑料制品。 -/
def eventDiscontinuationDuty (coveredOrganizer coveredEvent listedProduct : Bool) : Bool :=
  coveredOrganizer && coveredEvent && listedProduct

theorem eventDiscontinuationDutyApplies (coveredOrganizer coveredEvent listedProduct : Bool) :
    eventDiscontinuationDuty coveredOrganizer coveredEvent listedProduct = (coveredOrganizer && coveredEvent && listedProduct) := by
  rfl

example : eventDiscontinuationDuty true true true = true := by decide
example : eventDiscontinuationDuty true true false = false := by decide

/- 原文
第十一条　商场、药店、书店、集贸市场等经营场所以及旅游、住宿、邮政、快递等行业，应当使用可降解塑料袋、纸袋、布袋等包装袋；餐饮外卖企业应当使用符合性能和食品安全要求的可降解塑料餐具等替代品。
前款规定的场所、经营者和餐饮外卖行业，不得违反禁止、限制目录的规定销售、使用或者提供使用不可降解一次性塑料袋、塑料餐具等塑料制品。
-/

/- 经营场所和行业的目录限制。规定的经营场所和行业不得违反目录销售、使用或提供使用相关不可降解一次性塑料制品。 -/
def businessCatalogBreach (coveredOperator coveredConduct violatesCatalog : Bool) : Bool :=
  coveredOperator && coveredConduct && violatesCatalog

theorem businessCatalogBreachApplies (coveredOperator coveredConduct violatesCatalog : Bool) :
    businessCatalogBreach coveredOperator coveredConduct violatesCatalog = (coveredOperator && coveredConduct && violatesCatalog) := by
  rfl

example : businessCatalogBreach true true true = true := by decide
example : businessCatalogBreach true true false = false := by decide

/- 原文
第十九条　州、县（市）人民政府市场监督管理等部门应当将生产、销售、使用禁止、限制目录内的不可降解一次性塑料制品的行政处罚信息，在国家企业信用信息系统和州信用信息共享平台进行公示，依法实施联合惩戒。
-/

/- 行政处罚信息公示。规定的处罚信息应在国家企业信用信息系统及州信用信息共享平台公示。 -/
def penaltyDisclosureComplete (nationalSystem prefecturePlatform : Bool) : Bool :=
  nationalSystem && prefecturePlatform

theorem penaltyDisclosureCompleteApplies (nationalSystem prefecturePlatform : Bool) :
    penaltyDisclosureComplete nationalSystem prefecturePlatform = (nationalSystem && prefecturePlatform) := by
  rfl

example : penaltyDisclosureComplete true true = true := by decide
example : penaltyDisclosureComplete true false = false := by decide

end LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州不可降解一次性塑料制品管理条例»
