import Std

/- 《内蒙古自治区工会劳动法律监督条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区工会劳动法律监督条例»

/- 原文
第四条　旗县级以上地方工会负责组织、指导、协调和实施本行政区域的工会劳动法律监督。
产业工会负责组织、指导、协调和实施本产业的工会劳动法律监督。
基层工会负责组织、指导、协调和实施本单位、本区域内的工会劳动法律监督。
-/

/- 三级工会的劳动法律监督范围。按工会类型对应其法定监督范围，基层工会涵盖本单位和本区域。 -/
inductive UnionTier where
  | localCountyOrAbove | industry | grassroots

inductive OversightScope where
  | administrativeRegion | industry | workUnit | localArea

def assignedScope : UnionTier → OversightScope → Bool
  | .localCountyOrAbove, .administrativeRegion => true
  | .industry, .industry => true
  | .grassroots, .workUnit | .grassroots, .localArea => true
  | _, _ => false

theorem grassrootsScopes (scope : OversightScope) :
    assignedScope .grassroots scope = true ↔ scope = .workUnit ∨ scope = .localArea := by
  cases scope <;> simp [assignedScope]

example : assignedScope .industry .industry = true := rfl
example : assignedScope .localCountyOrAbove .workUnit = false := rfl

/- 原文
第二十五条　上级工会劳动法律监督委员会发现用人单位违反劳动法律法规，情节严重的，经所在工会同意，可以直接进行监督，并按照本条例规定，由所在工会发出劳动法律监督意见书、建议书。
-/

/- 上级工会劳动法律监督委员会直接监督。检验发现用人单位违反劳动法律法规、情节严重并取得所在工会同意的条件。 -/
def directOversightPermitted (violationFound serious unionConsents : Bool) : Bool :=
  violationFound && serious && unionConsents

theorem directOversightConditions (violationFound serious unionConsents : Bool) :
    directOversightPermitted violationFound serious unionConsents = true ↔
      violationFound = true ∧ serious = true ∧ unionConsents = true := by
  simp [directOversightPermitted, and_assoc]

example : directOversightPermitted true true true = true := rfl
example : directOversightPermitted true true false = false := rfl

/- 原文
第三十一条　用人单位应当保障工会劳动法律监督员履行职责所需要的条件和时间。
用人单位不得以调整工作岗位、降低职级、免除职务、扣减工资福利、解除劳动关系等方式，对依法履行职责的工会劳动法律监督员进行打击报复。工会劳动法律监督员劳动合同期限短于任期的，劳动合同期限自动延长至任期期满，但是个人有严重违反劳动纪律或者规章制度等行为、退休或者本人不愿延长的除外。
-/

/- 第二款末句劳动合同期限自动延长。当合同期限短于任期时，检验严重违反劳动纪律或规章制度等行为、退休及本人不愿延长的例外。 -/
def extendedContractEnd (contractEnd termEnd : Nat)
    (seriousMisconduct retired declinesExtension : Bool) : Nat :=
  if contractEnd < termEnd && !seriousMisconduct && !retired && !declinesExtension
  then termEnd
  else contractEnd

theorem contractExtendedToTermEnd (contractEnd termEnd : Nat) (short : contractEnd < termEnd) :
    extendedContractEnd contractEnd termEnd false false false = termEnd := by
  simp [extendedContractEnd, short]

example : extendedContractEnd 3 5 false false false = 5 := by decide
example : extendedContractEnd 3 5 false false true = 3 := by decide
example : extendedContractEnd 5 3 false false false = 5 := by decide

/- 原文
第三十三条　违反本条例规定的行为，《中华人民共和国工会法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 国家有关法律法规中的具体处罚规定。检验违反本条例的行为已有国家法律法规具体处罚规定时的指引。 -/
def refersToNationalPenalty (localViolation nationalSpecificPenalty : Bool) : Bool :=
  localViolation && nationalSpecificPenalty

theorem nationalPenaltyReferenceConditions (localViolation nationalSpecificPenalty : Bool) :
    refersToNationalPenalty localViolation nationalSpecificPenalty = true ↔
      localViolation = true ∧ nationalSpecificPenalty = true := by
  simp [refersToNationalPenalty]

example : refersToNationalPenalty true true = true := rfl
example : refersToNationalPenalty true false = false := rfl

/- 原文
第三十六条　投诉举报人故意歪曲事实，提供虚假信息，恶意举报，给用人单位造成损失的，依法承担民事责任。
-/

/- 恶意举报造成用人单位损失的民事责任条款。检验投诉举报人故意歪曲事实、提供虚假信息、恶意举报并给用人单位造成损失的情形。 -/
def maliciousReportClause (deliberateDistortion falseInformation maliciousReport employerLoss : Bool) :
    Bool :=
  deliberateDistortion && falseInformation && maliciousReport && employerLoss

theorem maliciousReportConditions
    (deliberateDistortion falseInformation maliciousReport employerLoss : Bool) :
    maliciousReportClause deliberateDistortion falseInformation maliciousReport employerLoss = true ↔
      deliberateDistortion = true ∧ falseInformation = true ∧ maliciousReport = true ∧
      employerLoss = true := by
  simp [maliciousReportClause, and_assoc]

example : maliciousReportClause true true true true = true := rfl
example : maliciousReportClause true true true false = false := rfl

/- 原文
第三十七条　违反本条例规定，工会劳动法律监督员损害职工或者用人单位合法权益的，由所在工会责令改正；情节严重的，取消其工会劳动法律监督员资格，收回《工会劳动法律监督员证》；造成损失的，依法承担民事责任。
-/

/- 监督员损害合法权益且情节严重时的资格和证件处理。以工会劳动法律监督员违反本条例并损害职工或用人单位合法权益为基础，严重情节触发取消资格及收回证件。 -/
inductive SeriousCaseAction where
  | revokeQualification | recoverCertificate

def seriousCaseRequires (violation rightsHarm serious : Bool) : SeriousCaseAction → Bool
  | .revokeQualification | .recoverCertificate => violation && rightsHarm && serious

theorem seriousCaseActions (violation rightsHarm serious : Bool) :
    (seriousCaseRequires violation rightsHarm serious .revokeQualification = true ∧
      seriousCaseRequires violation rightsHarm serious .recoverCertificate = true) ↔
      violation = true ∧ rightsHarm = true ∧ serious = true := by
  simp [seriousCaseRequires, and_assoc]

example : seriousCaseRequires true true true .revokeQualification = true := rfl
example : seriousCaseRequires true true false .recoverCertificate = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区工会劳动法律监督条例»
