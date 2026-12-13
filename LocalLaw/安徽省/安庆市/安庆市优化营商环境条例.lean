import Std

/- 《安庆市优化营商环境条例》
安庆市人民代表大会常务委员会 · 索引公布日 2024-12-13，施行日 2024-12-13
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
-/

namespace LocalLaw.«安徽省».«安庆市».«安庆市优化营商环境条例»

/- 原文
第二十条　推行工程建设项目联合审批、多图一审、联合验收。完善工程建设项目审批管理系统，实现信息一次填报、材料一次上传、相关评审意见和审批结果即时推送。
在依法设立的开发区、新区和其他有条件的区域，按照国家和省有关规定推行区域评估，组织对一定区域内压覆重要矿产资源、地质灾害危险性评估、地震安全性评价等事项进行统一评估。已实行区域统一评估的，不再对区域内的市场主体单独提出评估要求，区域评估费用不得由市场主体承担。
-/

/- 第二款。已实行区域统一评估的事项，不得要求区域内市场主体单独评估，也不得令其承担区域评估费用。 -/
def regionalAssessmentViolation (uniformAssessment inRegionMarketActor individualAssessment chargesRegionalCost : Bool) : Bool :=
  uniformAssessment && inRegionMarketActor && (individualAssessment || chargesRegionalCost)

theorem uniformAssessmentRulesOutIndividualBurden (individualAssessment chargesRegionalCost : Bool)
    (compliant : regionalAssessmentViolation true true individualAssessment chargesRegionalCost = false) :
    individualAssessment = false ∧ chargesRegionalCost = false := by
  cases individualAssessment <;> cases chargesRegionalCost <;>
    simp_all [regionalAssessmentViolation]

example : regionalAssessmentViolation true true false true = true := by decide
example : regionalAssessmentViolation false true true false = false := by decide

/- 原文
第二十七条　全面推行证明事项和涉企经营许可事项告知承诺制度。未纳入证明事项清单以及已经录入政务共享信息系统的证明事项，不得要求市场主体提供。
建立政务服务事项容缺受理制度，制定实行容缺受理的事项清单，明确政务服务事项的主要申报材料和次要申报材料，并向社会公布。
-/

/- 第一款。未纳入证明事项清单或已录入政务共享信息系统的证明事项，不得要求市场主体提供。 -/
def proofRequestViolation (requested listed shared : Bool) : Bool :=
  requested && (!listed || shared)

theorem requestedProofMustBeListedAndUnshared (listed shared : Bool)
    (compliant : proofRequestViolation true listed shared = false) :
    listed = true ∧ shared = false := by
  cases listed <;> cases shared <;> simp_all [proofRequestViolation]

example : proofRequestViolation true true true = true := by decide
example : proofRequestViolation true true false = false := by decide

end LocalLaw.«安徽省».«安庆市».«安庆市优化营商环境条例»
