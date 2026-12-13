import Std

/- 《咸阳市优化营商环境条例》
咸阳市人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
-/

namespace LocalLaw.«陕西省».«咸阳市».«咸阳市优化营商环境条例»

/- 原文
第三条　坚持市场化、法治化、国际化原则，充分发挥市场在资源配置中的决定性作用，降低制度性交易成本，为各类市场主体营造公平竞争的市场环境、高效便利的政务环境、公正透明的法治环境，激发市场活力和社会创造力，增强发展动力。
-/

/- 营商环境原则。市场化、法治化和国际化共同构成条文明列的原则。 -/
def states_all_principles (marketOriented lawBased international : Bool) : Bool :=
  marketOriented && lawBased && international

theorem states_all_principles_requires_international (marketOriented lawBased : Bool) :
    states_all_principles marketOriented lawBased false = false := by
  simp [states_all_principles]

example : states_all_principles true true true = true := by decide
example : states_all_principles true true false = false := by decide

/- 原文
第十五条　加强园区营商环境建设，推行服务管家机制，围绕园区企业开办、融资信贷、贸易投资、纠纷解决、企业退出等方面建立全生命周期服务模式。对企业注册登记、证照办理、政策落实、劳务信息、科技创新、专利申请等事项开展个性化、差异化帮办代办等服务。
-/

/- 园区服务管家。以园区企业开办、融资信贷、贸易投资、纠纷解决和退出识别所列企业全生命周期事项。 -/
def is_park_service_stage (startup financing tradeInvestment disputeResolution exit : Bool) : Bool :=
  startup || financing || tradeInvestment || disputeResolution || exit

theorem is_park_service_stage_accepts_exit (startup financing tradeInvestment disputeResolution : Bool) :
    is_park_service_stage startup financing tradeInvestment disputeResolution true = true := by
  simp [is_park_service_stage, Bool.or_assoc]

example : is_park_service_stage false false false false true = true := by decide
example : is_park_service_stage false false false false false = false := by decide

/- 原文
第十八条　强化公平竞争审查，建立举报处理和回应机制，定期公布审查结果。加强反垄断和反不正当竞争执法，清理取消企业在资质资格获取、招标投标、政府采购、权益保护等方面存在的差别化待遇，防止通过划分企业等级、增设证明事项、设立项目库、注册、认证、认定等滥用行政权力的行为排除和限制竞争。
-/

/- 公平竞争审查。将审查结果定期公布与举报处理回应机制结合，用以判定两项程序安排是否齐备。 -/
def has_review_accountability (reportHandlingAndResponse regularPublication : Bool) : Bool :=
  reportHandlingAndResponse && regularPublication

theorem has_review_accountability_requires_regularPublication (reportHandlingAndResponse : Bool) :
    has_review_accountability reportHandlingAndResponse false = false := by
  simp [has_review_accountability]

example : has_review_accountability true true = true := by decide
example : has_review_accountability true false = false := by decide

/- 原文
第十九条　推进政府采购电子化交易，简化政府采购工作流程，加大信息公开力度，依法保障各类市场主体平等参与政府采购活动的权利，降低政府采购成本。落实采购人主体责任，优化监管模式，推进政府采购智慧监管，压缩采购合同签订、履约验收和采购资金支付周期。
-/

/- 政府采购履约过程。合同签订、履约验收和资金支付都在压缩周期的要求内。 -/
def is_procurement_cycle_stage (contractSigning performanceAcceptance payment : Bool) : Bool :=
  contractSigning || performanceAcceptance || payment

theorem is_procurement_cycle_stage_accepts_payment (contractSigning performanceAcceptance : Bool) :
    is_procurement_cycle_stage contractSigning performanceAcceptance true = true := by
  simp [is_procurement_cycle_stage]

example : is_procurement_cycle_stage false false true = true := by decide
example : is_procurement_cycle_stage false false false = false := by decide

/- 原文
第二十条　完善人力资源管理服务机制，优化人力资源配置，保障市场主体用工稳定。
降低人力资源服务机构市场准入门槛，建立劳动力市场信用体系并实现跨地区、跨业务共享。构建和谐劳动关系，引导大中型企业配备劳动关系协调员，为新注册企业提供用工指导，提高用工管理水平，畅通劳动者维权渠道。
-/

/- 信用体系的信息共享。劳动力市场信用体系的信息共享涉及跨地区、跨业务两个维度。 -/
def has_credit_sharing_dimensions (acrossRegions acrossBusinessLines : Bool) : Bool :=
  acrossRegions && acrossBusinessLines

theorem has_credit_sharing_dimensions_requires_acrossBusinessLines (acrossRegions : Bool) :
    has_credit_sharing_dimensions acrossRegions false = false := by
  simp [has_credit_sharing_dimensions]

example : has_credit_sharing_dimensions true true = true := by decide
example : has_credit_sharing_dimensions true false = false := by decide

/- 原文
第二十三条　优化市场主体注销办理流程，精简申请材料、压缩办理时间、降低注销成本，依托国家企业信用信息公示系统，推广实施经营主体注销电子化登记。
-/

/- 注销电子化登记。条文以国家企业信用信息公示系统为载体推广经营主体注销电子化登记。 -/
def is_electronic_cancellation_measure (electronicCancellation usesNationalDisclosureSystem : Bool) : Bool :=
  electronicCancellation && usesNationalDisclosureSystem

theorem is_electronic_cancellation_measure_requires_usesNationalDisclosureSystem (electronicCancellation : Bool) :
    is_electronic_cancellation_measure electronicCancellation false = false := by
  simp [is_electronic_cancellation_measure]

example : is_electronic_cancellation_measure true true = true := by decide
example : is_electronic_cancellation_measure true false = false := by decide

/- 原文
第三十二条　建立和完善政务服务事项容缺受理制度，对风险可控、纠错成本低且能够通过事中、事后监管有效防范风险的政务服务事项，实行容缺受理机制。
-/

/- 容缺受理条件。容缺受理针对风险可控、纠错成本低且能够通过事中事后监管防范风险的政务服务事项。 -/
def allows_acceptance_with_missing_materials (riskControllable correctionLowCost effectiveSupervision : Bool) : Bool :=
  riskControllable && correctionLowCost && effectiveSupervision

theorem allows_acceptance_with_missing_materials_requires_effectiveSupervision (riskControllable correctionLowCost : Bool) :
    allows_acceptance_with_missing_materials riskControllable correctionLowCost false = false := by
  simp [allows_acceptance_with_missing_materials]

example : allows_acceptance_with_missing_materials true true true = true := by decide
example : allows_acceptance_with_missing_materials true true false = false := by decide

/- 原文
第三十四条　本市全面推行证明事项和涉企经营许可事项告知承诺制，但直接涉及国家安全、国家秘密、公共安全、金融业审慎监管、生态环境保护和直接关系人身健康、生命财产安全等行业、领域除外。
申请人的承诺和履约信息共享至本省信用信息平台，作为差异化分类监管的重要依据。
-/

/- 证明事项与涉企经营许可的告知承诺。事项属于证明或涉企经营许可且未落入法定除外范围时，纳入本市推行范围。是否除外由输入标明。 -/
def is_commitment_eligible (coveredMatter outsideExceptions : Bool) : Bool :=
  coveredMatter && outsideExceptions

theorem is_commitment_eligible_requires_outsideExceptions (coveredMatter : Bool) :
    is_commitment_eligible coveredMatter false = false := by
  simp [is_commitment_eligible]

example : is_commitment_eligible true true = true := by decide
example : is_commitment_eligible true false = false := by decide

/- 原文
第四十九条　完善调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制，发挥各级非诉讼争议解决中心功能，支持在金融、建设工程、知识产权等专业领域建立纠纷解决机构，为当事人提供高效、便捷的纠纷解决途径。
-/

/- 多元化纠纷解决。识别条文列举的五类相互衔接的纠纷解决途径。 -/
def is_listed_dispute_route (mediation arbitration administrativeAdjudication administrativeReconsideration litigation : Bool) : Bool :=
  mediation || arbitration || administrativeAdjudication || administrativeReconsideration || litigation

theorem is_listed_dispute_route_accepts_litigation (mediation arbitration administrativeAdjudication administrativeReconsideration : Bool) :
    is_listed_dispute_route mediation arbitration administrativeAdjudication administrativeReconsideration true = true := by
  simp [is_listed_dispute_route, Bool.or_assoc]

example : is_listed_dispute_route false false false false true = true := by decide
example : is_listed_dispute_route false false false false false = false := by decide

/- 原文
第五十五条　推进本市与西安市在下列事项中协同开展高效便捷的跨区域政务环境建设：
（一）政务服务标准化的建设、政务服务无差别的受理、同标准的办理；
（二）跨区域通办政务服务事项范围的完善，联网通办的推行；
（三）数据资源共享平台的建设、政务服务信息系统整合的对接和政务服务结果的联网互认；
（四）政务服务热线的联动，全天候受理和快速处理反馈市场主体诉求。
-/

/- 跨区域服务同标准。第一项同时列明服务标准化、无差别受理、同标准办理。 -/
def has_cross_region_service_standards (standardizedService equalAcceptance sameProcessingStandards : Bool) : Bool :=
  standardizedService && equalAcceptance && sameProcessingStandards

theorem has_cross_region_service_standards_requires_sameProcessingStandards (standardizedService equalAcceptance : Bool) :
    has_cross_region_service_standards standardizedService equalAcceptance false = false := by
  simp [has_cross_region_service_standards]

example : has_cross_region_service_standards true true true = true := by decide
example : has_cross_region_service_standards true true false = false := by decide

/- 原文
第五十六条　推进本市与西安市在下列事项中协同开展统一开放的跨区域市场环境建设：
（一）市场准入和商事登记制度的完善，构建一体化服务体系；
（二）产业集聚扶持共享政策的制定，建设西安—咸阳一体化产业公共服务平台；
（三）信用体系的建设，构建公共信用制度；
（四）科技创新投融资体系的建设，促进区域内市场主体融资便利化，鼓励支持金融机构加强跨区域合作；
（五）加强科技创新的合作，依托秦创原创新驱动平台，促进创新政策的协同、创新资源的共享、创新成果的转化。
-/

/- 跨区域科技创新合作。第五项在秦创原平台上推进创新政策协同、资源共享和成果转化。 -/
def has_innovation_cooperation_elements (policyCoordination resourceSharing resultsTransfer : Bool) : Bool :=
  policyCoordination && resourceSharing && resultsTransfer

theorem has_innovation_cooperation_elements_requires_resultsTransfer (policyCoordination resourceSharing : Bool) :
    has_innovation_cooperation_elements policyCoordination resourceSharing false = false := by
  simp [has_innovation_cooperation_elements]

example : has_innovation_cooperation_elements true true true = true := by decide
example : has_innovation_cooperation_elements true true false = false := by decide

/- 原文
第五十七条　推进本市与西安市在下列事项中协同开展公平公正的跨区域法治环境建设：
（一）制定与市场主体生产经营活动密切相关的地方性法规、规章、规范性文件；
（二）监管执法的协同，监管规则标准的统一，联动执法的配合，监管执法信息的公开共享；
（三）破产案件的协作和信息共享；
（四）跨区域知识产权保护平台建设。
-/

/- 跨区域法治协同。协调范围包括与市场主体经营密切相关的制度制定、监管执法、破产协作和知识产权保护平台。 -/
def is_cross_region_legal_item (businessRelatedRulemaking enforcementCoordination bankruptcyCooperation ipProtectionPlatform : Bool) : Bool :=
  businessRelatedRulemaking || enforcementCoordination || bankruptcyCooperation || ipProtectionPlatform

theorem is_cross_region_legal_item_accepts_ipProtectionPlatform (businessRelatedRulemaking enforcementCoordination bankruptcyCooperation : Bool) :
    is_cross_region_legal_item businessRelatedRulemaking enforcementCoordination bankruptcyCooperation true = true := by
  simp [is_cross_region_legal_item, Bool.or_assoc]

example : is_cross_region_legal_item false false false true = true := by decide
example : is_cross_region_legal_item false false false false = false := by decide

end LocalLaw.«陕西省».«咸阳市».«咸阳市优化营商环境条例»
