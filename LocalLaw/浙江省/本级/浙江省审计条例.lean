import Std

/- 《浙江省审计条例》
浙江省人民代表大会常务委员会 · 索引公布日 2023-07-28，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
-/

namespace LocalLaw.«浙江省».«本级».«浙江省审计条例»

/- 原文
第十七条　审计机关根据工作需要，按照国家和省有关规定，可以聘请具有与审计事项相关专业知识的人员参加审计工作，并对利用受聘人员的工作成果所出具的审计报告负责。
前款规定的受聘人员应当接受审计机关的指导和监督，执行法律、法规和国家审计准则，遵守审计工作纪律，并按照规定与审计机关签订保密协议。
-/

/- 审计机关聘请专业人员参加审计。工作需要、符合国家和省有关规定且人员具有相关专业知识时，可以聘请；利用受聘人员成果出具报告的，由审计机关负责。 -/
def mayHireAuditSpecialist (needed followsRules relevantExpertise : Bool) : Bool :=
  needed && followsRules && relevantExpertise

def agencyResponsibleForReport (issuedReport usedHiredWork : Bool) : Bool :=
  issuedReport && usedHiredWork

theorem auditHireRequiresExpertise (needed rules : Bool) :
    mayHireAuditSpecialist needed rules false = false := by
  cases needed <;> cases rules <;> rfl

example : mayHireAuditSpecialist true true true = true := rfl
example : mayHireAuditSpecialist true false true = false := rfl
example : agencyResponsibleForReport true true = true := rfl
example : agencyResponsibleForReport true false = false := rfl

/- 原文
第二十六条　审计机关按照国家和省有关规定，可以对内部审计机构出具的相关审计报告或者社会审计机构出具的依法属于被审计单位的相关审计报告进行核查，并利用经核查的审计结果。
-/

/- 审计机关核查内部或社会审计报告。符合国家和省有关规定的，可核查相关内部审计报告，或核查相关且依法属于被审计单位的社会审计报告；可以利用经核查的结果。 -/
inductive ReportOrigin where
  | internal
  | social

def mayReviewAuditReport
    (origin : ReportOrigin) (followsRules relevant lawfullyBelongsToAuditedUnit : Bool) : Bool :=
  followsRules && relevant &&
    (match origin with
     | .internal => true
     | .social => lawfullyBelongsToAuditedUnit)

theorem externalAuditReviewRequiresOwnership (rules relevant : Bool) :
    mayReviewAuditReport .social rules relevant false = false := by
  cases rules <;> cases relevant <;> rfl

example : mayReviewAuditReport .internal true true false = true := rfl
example : mayReviewAuditReport .social true true true = true := rfl
example : mayReviewAuditReport .social true true false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省审计条例»
