import Std

/- 《海南藏族自治州不可降解塑料制品管理条例》
海南藏族自治州人民代表大会常务委员会 · 索引公布日 2023-10-13，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
-/

namespace LocalLaw.«青海省».«海南藏族自治州».«海南藏族自治州不可降解塑料制品管理条例»

/- 原文
第九条　商场、超市、药店、书店、集贸市场等经营场所和旅游、住宿、餐饮、快递等行业的经营单位，应当使用可降解塑料袋、纸袋、布袋和符合食品安全要求的可降解塑料餐具等替代品，鼓励消费者自带环保购物袋。
前款规定的经营场所、经营单位，应当在醒目位置设置不予提供禁止、限制目录内不可降解塑料制品的提示标识，不得违反禁止、限制目录的规定销售、使用或者提供使用不可降解塑料袋、塑料餐具等一次性塑料制品。
零售摊贩不得违反禁止、限制目录的规定销售、使用或者提供使用不可降解塑料袋、塑料餐具等一次性塑料制品。
-/

/- 提示标识义务。第一款所列经营场所和经营单位应在醒目位置设置不予提供目录内制品的提示标识。 -/
def plasticNoticeSatisfied (covered displayed conspicuous : Bool) : Bool :=
  !covered || (displayed && conspicuous)

theorem coveredOperatorNeedsConspicuousNotice (displayed : Bool) :
    plasticNoticeSatisfied true displayed false = false := by
  cases displayed <;> rfl

example : plasticNoticeSatisfied true true true = true := rfl
example : plasticNoticeSatisfied true false true = false := rfl

/- 原文
第十条　医院、卫生院（室）、诊所等医疗单位应当做好医用塑料废弃物回收和处置，防止医疗塑料废弃物污染环境。
-/

/- 医用塑料废弃物管理职责。医疗单位承担医用塑料废弃物的回收与处置职责。 -/
def medicalPlasticManagementSatisfied (medicalUnit recovered disposed : Bool) : Bool :=
  !medicalUnit || (recovered && disposed)

theorem medicalWasteManagementNeedsDisposal (recovered : Bool) :
    medicalPlasticManagementSatisfied true recovered false = false := by
  cases recovered <;> rfl

example : medicalPlasticManagementSatisfied true true true = true := rfl
example : medicalPlasticManagementSatisfied true true false = false := rfl

/- 原文
第十四条　自治州内举办各类公共活动或者大型民间活动，应当停止使用禁止、限制目录内的塑料袋、塑料餐具等不可降解一次性塑料制品，并做好塑料制品废弃物的清理回收工作。
-/

/- 活动塑料废弃物清理回收职责。自治州内举办公共活动或大型民间活动时应清理回收塑料制品废弃物。 -/
def eventPlasticCleanupRequired (withinPrefecture publicEvent largePrivateEvent : Bool) : Bool :=
  withinPrefecture && (publicEvent || largePrivateEvent)

theorem largePrivateEventRequiresPlasticCleanup (publicEvent : Bool) :
    eventPlasticCleanupRequired true publicEvent true = true := by
  cases publicEvent <;> rfl

example : eventPlasticCleanupRequired true true false = true := rfl
example : eventPlasticCleanupRequired false true true = false := rfl

/- 原文
第二十四条　自治州、县人民政府生态环境、工业商务和信息化、农牧、市场监督管理和邮政管理等部门应当将生产、销售、使用禁止、限制目录内的不可降解塑料制品的行政处罚信息在国家企业信用信息公示系统予以公示，并纳入省信用信息共享平台，依法实施联合惩戒。
-/

/- 处罚信息公示与共享。相关部门应在国家企业信用信息公示系统公示适用的处罚信息，并纳入省信用信息共享平台。 -/
def plasticPenaltyDisclosureSatisfied (covered published shared : Bool) : Bool :=
  !covered || (published && shared)

theorem publicationAloneLeavesCreditSharingIncomplete :
    plasticPenaltyDisclosureSatisfied true true false = false := rfl

example : plasticPenaltyDisclosureSatisfied true true true = true := rfl
example : plasticPenaltyDisclosureSatisfied true false true = false := rfl

end LocalLaw.«青海省».«海南藏族自治州».«海南藏族自治州不可降解塑料制品管理条例»
