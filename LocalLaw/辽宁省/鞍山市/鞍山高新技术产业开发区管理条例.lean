import Std

/- 《鞍山高新技术产业开发区管理条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2002-11-29，施行日 2002-12-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山高新技术产业开发区管理条例»

/- 原文
第十三条　高新区管委会和市政府有关行政管理部门应当简化行政审批手续，有关行政审批条件、标准、时限和程序应当公开。
-/

/- 行政审批事项公开。管委会及市政府有关行政管理部门应当公开审批条件、标准、时限和程序。 -/
def approvalDisclosureComplete (conditions standards deadlines procedures : Bool) : Bool :=
  conditions && standards && deadlines && procedures

theorem missingProcedurePreventsFullDisclosure (conditions standards deadlines : Bool) :
    approvalDisclosureComplete conditions standards deadlines false = false := by
  simp [approvalDisclosureComplete]

example : approvalDisclosureComplete true true true true = true := by decide
example : approvalDisclosureComplete true true true false = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山高新技术产业开发区管理条例»


/- 《鞍山高新技术产业开发区管理条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2002-11-29，施行日 2002-12-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山高新技术产业开发区管理条例».Extra1

/- 原文
第一条　为加快高新技术产业开发区建设与发展，根据《中华人民共和国科学技术进步法》和国务院有关规定，结合我市实际制定本条例。
-/

/- 高新区建设与发展。制定目的为加快高新区建设与发展，依据科学技术进步法和国务院有关规定，并结合鞍山市实际。 -/
def draftingFramework (acceleratesConstructionAndDevelopment scienceLaw stateCouncilRules localContext : Bool) : Bool :=
  acceleratesConstructionAndDevelopment && scienceLaw && stateCouncilRules && localContext

theorem purposeNeedsLocalContext (purpose law rules : Bool) :
    draftingFramework purpose law rules false = false := by
  simp [draftingFramework]

example : draftingFramework true true true true = true := by decide
example : draftingFramework true true false true = false := by decide

/- 原文
第九条　银行、保险、证券、信托等金融机构经中国人民银行鞍山市分行批准，可在高新区设立分支机构，办理有关业务，为高新区企业提供金融服务。
-/

/- 在高新区设立金融分支机构。银行、保险、证券、信托及其他金融机构经中国人民银行鞍山市分行批准，可在高新区设立分支机构办理有关业务，为区内企业提供金融服务。 -/
inductive Applicant where
  | bank | insurer | securities | trust | otherFinancial | nonfinancial

def branchPermission (applicant : Applicant) (anshanPbcApproval inZone relatedBusiness zoneEnterpriseService : Bool) : Bool :=
  match applicant with
  | .nonfinancial => false
  | _ => anshanPbcApproval && inZone && relatedBusiness && zoneEnterpriseService

theorem branchRequiresAnshanApproval (applicant : Applicant) (inZone business service : Bool) :
    branchPermission applicant false inZone business service = false := by
  cases applicant <;> rfl

example : branchPermission .trust true true true true = true := by decide
example : branchPermission .bank false true true true = false := by decide
example : branchPermission .nonfinancial true true true true = false := by decide

/- 原文
第十二条　高新区可建立会计事务所、审计事务所、律师事务所和其他咨询、服务机构。
-/

/- 高新区可建立的机构。高新区可建立会计、审计、律师事务所及其他咨询、服务机构。 -/
inductive Office where
  | accounting | auditing | law | otherConsulting | otherService | unrelated

def mayEstablish (inZone : Bool) (office : Office) : Bool :=
  match office with
  | .unrelated => false
  | _ => inZone

theorem accountingOfficeInZone (inZone : Bool) :
    mayEstablish inZone .accounting = inZone := rfl

example : mayEstablish true .otherService = true := by decide
example : mayEstablish false .law = false := by decide
example : mayEstablish true .unrelated = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山高新技术产业开发区管理条例».Extra1
