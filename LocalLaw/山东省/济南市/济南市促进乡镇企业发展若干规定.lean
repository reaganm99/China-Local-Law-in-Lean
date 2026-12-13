import Std

/- 《济南市促进乡镇企业发展若干规定》
济南市人民代表大会常务委员会 · 索引公布日 2001-08-18
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
-/

namespace LocalLaw.«山东省».«济南市».«济南市促进乡镇企业发展若干规定»

/- 原文
第七条　乡镇企业合法权益受法律保护。任何单位和个人不得有下列行为:
(一)违法干预乡镇企业的生产经营、撤换企业负责人;
(二)非法改变乡镇企业的产权关系;
(三)非法占用或者无偿使用乡镇企业的财产;
(四)非法向乡镇企业收费、罚款、集资、摊派;
(五)强迫乡镇企业参加各种学会、研究会等并提供活动经费;
(六)其它侵害乡镇企业合法权益的行为。
-/

/- 禁止侵害乡镇企业财产。任何单位和个人不得非法占用或无偿使用乡镇企业财产。 -/
def prohibitedPropertyTreatment (townshipEnterpriseProperty illegalOccupation unpaidUse : Bool) : Bool :=
  townshipEnterpriseProperty && (illegalOccupation || unpaidUse)

theorem unpaidUseOfEnterprisePropertyProhibited :
    prohibitedPropertyTreatment true false true = true := by
  decide

example : prohibitedPropertyTreatment true true false = true := by decide
example : prohibitedPropertyTreatment true false false = false := by decide

/- 原文
第十六条　符合下列情形之一的,可以申请使用乡镇企业科技开发资金:
(一)获市以上名牌产品的企业;
(二)市以上认定的企业技术开发中心;
(三)列入省以上技术创新计划、技术改造计划项目的企业;
(四)省认定的高新技术企业、高新技术生长点业;
(五)承担"星火计划"、"火炬计划"项目的企业;
(六)通过ISO9000质量体系认证的企业。
-/

/- 乡镇企业科技开发资金申请。规定六项申请资格，具备任一项即可申请使用乡镇企业科技开发资金。 -/
def mayApplyForDevelopmentFunds
    (recognizedBrand recognizedDevelopmentCenter plannedProject provincialRecognition qualifyingProgram iso9000Certification : Bool) :
    Bool :=
  recognizedBrand || recognizedDevelopmentCenter || plannedProject ||
    provincialRecognition || qualifyingProgram || iso9000Certification

theorem qualityCertificationSuffices :
    mayApplyForDevelopmentFunds false false false false false true = true := by
  decide

example : mayApplyForDevelopmentFunds false false true false false false = true := by decide
example : mayApplyForDevelopmentFunds false false false false false false = false := by decide

/- 原文
第十九条　对违反第七条规定的,乡镇企业有权拒绝,并可以向乡镇企业行政管理部门、监察、物价、财政、审计等部门举报。有关部门应当责令责任人限期改正,退还有关财物。给乡镇企业造成经济损失的,应当予以赔偿;构成犯罪的,依法追究刑事责任。
-/

/- 侵害后的赔偿与刑事责任。违反第七条并造成经济损失应赔偿，构成犯罪的依法追究刑事责任。 -/
def enterpriseCompensationRequired (articleSevenViolation economicLoss : Bool) : Bool :=
  articleSevenViolation && economicLoss

def enterpriseCriminalAccountability (articleSevenViolation constitutesCrime : Bool) : Bool :=
  articleSevenViolation && constitutesCrime

theorem economicLossTriggersCompensation :
    enterpriseCompensationRequired true true = true := by
  decide

example : enterpriseCompensationRequired true false = false := by decide
example : enterpriseCriminalAccountability true true = true := by decide
example : enterpriseCriminalAccountability true false = false := by decide

end LocalLaw.«山东省».«济南市».«济南市促进乡镇企业发展若干规定»


/- 《济南市促进乡镇企业发展若干规定》
济南市人民代表大会常务委员会 · 索引公布日 2001-08-18
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
-/

namespace LocalLaw.«山东省».«济南市».«济南市促进乡镇企业发展若干规定».Extra11

/- 原文
第十一条　以技术等生产要素投资、创办乡镇企业的,其作价金额可占企业注册资本的百分之三十五,另有约定的除外。
-/

/- 全文。以技术等要素创设企业的作价可占资本百分之三十五，另有约定的按约定。 -/
def contributionRateAllowed11 (agreedRate : Option Nat) (observedPercent : Nat) : Bool :=
  decide (observedPercent = agreedRate.getD 35)
theorem technologyContributionRate11 : contributionRateAllowed11 none 35 = true := by decide
example : contributionRateAllowed11 (some 40) 40 = true := by decide
example : contributionRateAllowed11 none 36 = false := by decide

/- 原文
第十二条　乡镇企业专业技术人员按照国家统一规定,通过考试或评审取得任职资格的,与国有单位的同类人员同等对待。
-/

/- 全文。乡镇企业专业人员按国家统一规定经考试或评审获资格，与国有同类人员同等待遇。 -/
def townshipTechnicalParity12 (townshipProfessional nationwideRequirements passedExam passedReview qualified : Bool) : Bool := townshipProfessional && nationwideRequirements && (passedExam || passedReview) && qualified
theorem townshipTechnicalParity12Positive : townshipTechnicalParity12 true true false true true = true := rfl
example : townshipTechnicalParity12 true true false true true = true := rfl
example : townshipTechnicalParity12 true true false true false = false := rfl

end LocalLaw.«山东省».«济南市».«济南市促进乡镇企业发展若干规定».Extra11
