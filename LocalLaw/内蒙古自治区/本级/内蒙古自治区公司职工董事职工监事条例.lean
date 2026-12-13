import Std

/- 《内蒙古自治区公司职工董事职工监事条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区公司职工董事职工监事条例»

/- 原文
第六条　有限责任公司和股份有限公司董事会成员为三人以上，其成员中可以有职工董事。职工人数三百人以上的有限责任公司和股份有限公司，除依法设监事会并有职工代表的外，其董事会成员中应当有职工董事。国有独资公司董事会成员中应当有职工董事。
职工董事可以进入董事会的审计委员会。国有独资公司进入审计委员会的职工董事，应当熟悉财务会计、审计、风险管控等业务。
设立监事会的有限责任公司和股份有限公司，应当有适当比例的职工监事，监事会成员中职工监事的比例不得低于三分之一，具体比例由公司章程规定。
-/

/- 第一款关于董事会必须有职工董事的情形。有限责任公司和股份有限公司职工达到三百人时，依法设有含职工代表的监事会构成例外，国有独资公司的独立要求仍适用 -/
def employeeDirectorRequired (employees : Nat)
    (legallyEstablishedSupervisoryBoardWithEmployeeRepresentative whollyStateOwned : Bool) : Bool :=
  whollyStateOwned ||
    (decide (300 ≤ employees) && !legallyEstablishedSupervisoryBoardWithEmployeeRepresentative)

theorem whollyStateOwnedCompanyRequiresEmployeeDirector (employees : Nat) :
    employeeDirectorRequired employees true true = true := by
  simp [employeeDirectorRequired]

example : employeeDirectorRequired 300 false false = true := by decide
example : employeeDirectorRequired 299 false false = false := by decide
example : employeeDirectorRequired 300 true false = false := by decide

/- 原文
第十三条　职工董事、职工监事因患病、岗位变动、解除劳动合同等原因不能履行职责，或者主动请辞的，由职工代表大会或者职工大会审议，终止其任职资格。
职工董事、职工监事劳动合同依法终止，或者被依法留置、追究刑事责任的，其任职资格自动终止。
-/

/- 任职资格的审议终止与自动终止事由。不能履职或者主动请辞属于职工代表大会或职工大会审议终止的事由，劳动合同依法终止、依法留置、依法追究刑事责任分别触发自动终止 -/
structure QualificationEvents where
  unableToPerform : Bool
  voluntarilyResigned : Bool
  employmentContractLegallyEnded : Bool
  lawfullyPlacedInLiuzhi : Bool
  heldCriminallyResponsible : Bool

def qualificationTerminationRequiresAssemblyReview (e : QualificationEvents) : Bool :=
  e.unableToPerform || e.voluntarilyResigned

def qualificationTerminatesAutomatically (e : QualificationEvents) : Bool :=
  e.employmentContractLegallyEnded || e.lawfullyPlacedInLiuzhi || e.heldCriminallyResponsible

theorem resignationAloneCallsForDeliberation (unableToPerform : Bool) :
    qualificationTerminationRequiresAssemblyReview ⟨unableToPerform, true, false, false, false⟩ = true ∧
    qualificationTerminatesAutomatically ⟨unableToPerform, true, false, false, false⟩ = false := by
  simp [qualificationTerminationRequiresAssemblyReview, qualificationTerminatesAutomatically]

example : qualificationTerminatesAutomatically ⟨false, false, true, false, false⟩ = true := by decide
example : qualificationTerminatesAutomatically ⟨true, true, false, false, false⟩ = false := by decide
example : qualificationTerminationRequiresAssemblyReview ⟨false, false, true, false, false⟩ = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区公司职工董事职工监事条例»
