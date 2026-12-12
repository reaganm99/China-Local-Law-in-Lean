import Std

/- 《江苏省风景名胜区管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
-/

namespace LocalLaw.«江苏省».«本级».«江苏省风景名胜区管理条例»

/- 原文
第十四条　在风景名胜区内从事法律、法规禁止范围以外的建设活动，应当经风景名胜区管理机构审核后，依照有关法律、法规的规定办理审批手续。
-/

/- 风景名胜区内法律、法规禁止范围以外的建设活动。先经风景名胜区管理机构审核，再依法办理审批手续。 -/
def constructionProcedureSatisfied (inArea outsideProhibitions
    managementReviewed lawfulApprovalAfterReview : Bool) : Bool :=
  !(inArea && outsideProhibitions) || (managementReviewed && lawfulApprovalAfterReview)

theorem reviewAloneDoesNotCompleteConstructionProcedure :
    constructionProcedureSatisfied true true true false = false := by
  decide

example : constructionProcedureSatisfied true true true true = true := by decide
example : constructionProcedureSatisfied true true false true = false := by decide

/- 原文
第二十七条　在风景名胜区内为游览活动服务的商业、饮食、交通运输等行业和个体摊贩应当经风景名胜区管理机构同意，在规定的地点和营业范围内经营。
-/

/- 风景名胜区内为游览活动服务的经营。须经管理机构同意，并在规定地点和营业范围内经营。 -/
def visitorBusinessRequirementsMet
    (managementConsent prescribedLocation prescribedBusinessScope : Bool) : Bool :=
  managementConsent && prescribedLocation && prescribedBusinessScope

theorem consentAndLocationDoNotExcuseExceedingBusinessScope :
    visitorBusinessRequirementsMet true true false = false := by
  decide

example : visitorBusinessRequirementsMet true true true = true := by decide
example : visitorBusinessRequirementsMet false true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省风景名胜区管理条例»
