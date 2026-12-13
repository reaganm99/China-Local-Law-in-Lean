import Std

/- 《石家庄市知识产权保护与促进条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2025-08-01，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市知识产权保护与促进条例»

/- 原文
第三十一条　市、县级人民政府及其有关部门应当引导企业、高等学校、科研机构等建立健全商业秘密保护制度，通过约定保密义务、签订竞业限制协议、加强秘密载体管控、使用商业秘密保护软件或者商业秘密存证等方式，保护商业秘密。
市场监督管理部门应当完善商业秘密保护执法规范，对侵犯商业秘密的行为依法进行查处；法律、行政法规规定由其他部门查处的，依照其规定。
-/

/- 第二款查处部门。侵犯商业秘密的行为默认由市场监督管理部门查处，法律或行政法规另有规定时从其规定 -/
inductive TradeSecretHandling where
  | outsideClause | marketSupervision | otherDepartment
  deriving DecidableEq

def tradeSecretHandling (infringement statutoryOtherDepartment : Bool) : TradeSecretHandling :=
  if !infringement then .outsideClause
  else if statutoryOtherDepartment then .otherDepartment
  else .marketSupervision

theorem tradeSecretExceptionApplies :
    tradeSecretHandling true true = .otherDepartment := rfl

example : tradeSecretHandling true false = .marketSupervision := rfl
example : tradeSecretHandling false true ≠ .otherDepartment := by decide

/- 原文
第三十四条　市、县级人民政府发展改革、工业和信息化、科技等部门应当会同市场监督管理部门，在重大产业规划、重大政府投资和重大科技项目立项前，对项目涉及的知识产权状况进行分析评估，防范知识产权风险。
-/

/- 知识产权评估时点。重大产业规划、重大政府投资及重大科技项目须在立项前会同市场监督管理部门分析评估项目涉及的知识产权状况 -/
def projectIpReviewMet
    (majorIndustryPlan majorPublicInvestment majorScienceProject
     reviewedBeforeApproval withMarketSupervision : Bool) : Bool :=
  !(majorIndustryPlan || majorPublicInvestment || majorScienceProject) ||
    (reviewedBeforeApproval && withMarketSupervision)

theorem coveredProjectNeedsJointPriorReview
    (industry investment science beforeApproval joint : Bool)
    (covered : (industry || investment || science) = true) :
    projectIpReviewMet industry investment science beforeApproval joint =
      (beforeApproval && joint) := by
  simp [projectIpReviewMet, covered]

example : projectIpReviewMet false true false true true = true := rfl
example : projectIpReviewMet false false true true false = false := rfl
example : projectIpReviewMet true false false false true = false := rfl

end LocalLaw.«河北省».«石家庄市».«石家庄市知识产权保护与促进条例»
