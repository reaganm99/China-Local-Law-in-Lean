import Std

/- 《浙江省农作物病虫害防治条例》
浙江省人民代表大会常务委员会 · 索引公布日 2024-07-26，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5
-/

namespace LocalLaw.«浙江省».«本级».«浙江省农作物病虫害防治条例»

/- 原文
第八条　县级以上人民政府农业农村主管部门及其植保工作机构，应当加强农作物病虫害防治知识的宣传和普及，定期对植保专业技术人员、专业化病虫害防治服务组织技术人员、农业生产经营者以及农药经营者等开展农作物病虫害防治理论和技能培训，培训不得收取费用。
-/

/- 法定培训收费。县级以上人民政府农业农村主管部门及其植保机构依本条开展的培训不得收费，以是否收费判定这一要求。 -/
def violatesTrainingFeeRule (coveredProvider statutoryTraining chargesFee : Bool) : Bool :=
  coveredProvider && statutoryTraining && chargesFee

theorem coveredPaidTrainingViolatesFeeRule :
    violatesTrainingFeeRule true true true = true := by decide

example : violatesTrainingFeeRule true true false = false := by decide
example : violatesTrainingFeeRule true false true = false := by decide

/- 原文
第十六条　县级以上人民政府可以通过政府购买服务、服务奖励、作业补贴等方式扶持专业化病虫害防治服务组织发展。鼓励专业化病虫害防治服务组织使用绿色防控技术。
县级以上人民政府农业农村主管部门应当制定农作物病虫害统防统治工作实施计划，落实农业机械设备购置补贴政策，推动专业化病虫害防治服务组织开展统防统治作业。
专业化病虫害防治服务组织应当及时将服务信息录入植保数字化管理系统。
-/

/- 政府扶持的列举方式。对专业化服务组织的发展扶持，县级以上人民政府可采用条文列举的政府购买服务、服务奖励或作业补贴。 -/
inductive ListedSupportMethod where
  | purchaseServices
  | serviceAward
  | operationSubsidy

def mayUseListedSupport (countyOrHigher supportsProfessionalOrganization : Bool)
    (_method : ListedSupportMethod) : Bool :=
  countyOrHigher && supportsProfessionalOrganization

theorem operationSubsidyIsListedForQualifiedSupport :
    mayUseListedSupport true true .operationSubsidy = true := by decide

example : mayUseListedSupport true true .serviceAward = true := by decide
example : mayUseListedSupport false true .purchaseServices = false := by decide
example : mayUseListedSupport true false .operationSubsidy = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省农作物病虫害防治条例»
