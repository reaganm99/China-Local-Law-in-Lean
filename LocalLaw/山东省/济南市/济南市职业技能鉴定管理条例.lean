import Std

/- 《济南市职业技能鉴定管理条例》
济南市人民代表大会常务委员会 · 索引公布日 2009-05-27
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
-/

namespace LocalLaw.«山东省».«济南市».«济南市职业技能鉴定管理条例»

/- 原文
第七条　职业技能鉴定机构（以下简称鉴定机构）是经劳动行政部门批准，具体承担对劳动者和符合就业条件的其他人员进行职业技能考核和技术职务考评的机构。
-/

/- 全条。鉴定机构须经劳动行政部门批准，承担面向劳动者及符合就业条件的其他人员的职业技能考核与技术职务考评。 -/
def isSkillAssessmentInstitution
    (approvedByLaborAuthority conductsSkillAssessment conductsTechnicalPositionEvaluation : Bool) :
    Bool :=
  approvedByLaborAuthority && conductsSkillAssessment && conductsTechnicalPositionEvaluation

def isAssessmentParticipant (worker otherwiseMeetsEmploymentConditions : Bool) : Bool :=
  worker || otherwiseMeetsEmploymentConditions

theorem laborAuthorityApprovalRequired (skillAssessment positionEvaluation : Bool) :
    isSkillAssessmentInstitution false skillAssessment positionEvaluation = false := rfl

example : isSkillAssessmentInstitution true true true = true := by decide
example : isSkillAssessmentInstitution true true false = false := by decide
example : isAssessmentParticipant false true = true := by decide
example : isAssessmentParticipant false false = false := by decide

end LocalLaw.«山东省».«济南市».«济南市职业技能鉴定管理条例»
