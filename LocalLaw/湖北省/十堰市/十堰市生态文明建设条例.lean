import Std

/- 《十堰市生态文明建设条例》
十堰市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
-/

namespace LocalLaw.«湖北省».«十堰市».«十堰市生态文明建设条例»

/- 原文
第四十三条　建立生态环境损害责任终身追究制。对依法属于审计监督对象，负有自然资源资产管理和生态环境保护责任的主要负责人，应当进行自然资源资产离任审计。
-/

/- 自然资源资产离任审计。主要负责人同时属于法定审计监督对象且负有自然资源资产管理和生态环境保护责任时，应进行离任审计 -/
def departureAuditRequired
    (subjectToAudit principal assetResponsibility environmentalResponsibility : Bool) : Bool :=
  subjectToAudit && principal && assetResponsibility && environmentalResponsibility

theorem environmental_responsibility_required
    (subjectToAudit principal assetResponsibility : Bool) :
    departureAuditRequired subjectToAudit principal assetResponsibility false = false := by
  cases subjectToAudit <;> cases principal <;> cases assetResponsibility <;> rfl

example : departureAuditRequired true true true true = true := rfl
example : departureAuditRequired false true true true = false := rfl

/- 原文
第四十五条　本市行政区域内涉及生态环境保护领域的行政处罚以及与行政处罚相关的行政强制措施、监督检查等职权，可以根据省人民政府的决定，由市、县（市、区）人民政府综合行政执法部门行使。
-/

/- 生态环境保护综合行政执法。本市辖区生态环境保护领域的行政处罚及其相关措施和检查可依省政府决定交由市、县级综合行政执法部门行使 -/
def mayExerciseUnderArticle
    (withinCity environmentalMatter coveredPower eligibleDepartment provincialDecision : Bool) : Bool :=
  provincialDecision && withinCity && environmentalMatter && coveredPower && eligibleDepartment

theorem provincial_decision_required
    (withinCity environmentalMatter coveredPower eligibleDepartment : Bool) :
    mayExerciseUnderArticle withinCity environmentalMatter coveredPower eligibleDepartment false = false :=
  rfl

example : mayExerciseUnderArticle true true true true true = true := rfl
example : mayExerciseUnderArticle true true false true true = false := rfl

end LocalLaw.«湖北省».«十堰市».«十堰市生态文明建设条例»
