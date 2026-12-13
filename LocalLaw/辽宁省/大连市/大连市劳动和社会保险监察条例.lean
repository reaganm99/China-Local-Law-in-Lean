import Std

/- 《大连市劳动和社会保险监察条例》
大连市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fa0f8b3ad0
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市劳动和社会保险监察条例»

/- 原文
第十一条　劳动保障监察机构实施检查，应有两名以上监察人员共同进行。检查时应出示执法证件，告知检查的内容、要求和方法并填写检查登记表。涉及被检查单位商业秘密以及举报人要求保密的内容，应当给予保密。
-/

/- 第一、二句的检查程序。共同检查人数不得少于二人，并须出示证件、告知检查内容要求方法、填写检查登记表 -/
def InspectionStepsComplete (inspectors: Nat) (credentialsShown contentExplained
    requirementsExplained methodsExplained formCompleted : Bool) : Prop :=
  2 ≤ inspectors ∧ credentialsShown = true ∧ contentExplained = true ∧
    requirementsExplained = true ∧ methodsExplained = true ∧ formCompleted = true

theorem inspection_requires_credentials {inspectors : Nat} {content requirements methods form : Bool} :
    ¬ InspectionStepsComplete inspectors false content requirements methods form := by
  simp [InspectionStepsComplete]

example : InspectionStepsComplete 2 true true true true true := by
  simp [InspectionStepsComplete]

example : ¬ InspectionStepsComplete 1 true true true true true := by
  simp [InspectionStepsComplete]

/- 原文
第十四条　劳动保障监察机构在检查中或接到投诉、举报，发现用人单位存在违反劳动和社会保险法律、法规行为，需依法追究的，除劳动仲裁机构已受理的案件外，应登记立案。
-/

/- 劳动保障监察登记立案及仲裁例外。检查、投诉或举报发现依法需追究的用人单位违法行为时，排除劳动仲裁机构已经受理的案件 -/
def MustRegister (duringInspection complaintOrReport employerViolation
    requiresProceedings arbitrationAccepted : Bool) : Prop :=
  (duringInspection = true ∨ complaintOrReport = true) ∧ employerViolation = true ∧
    requiresProceedings = true ∧ arbitrationAccepted = false

theorem accepted_arbitration_excludes_registration
    (inspection complaint violation proceedings : Bool) :
    ¬ MustRegister inspection complaint violation proceedings true := by
  simp [MustRegister]

example : MustRegister false true true true false := by
  simp [MustRegister]

example : ¬ MustRegister true false true false false := by
  simp [MustRegister]

end LocalLaw.«辽宁省».«大连市».«大连市劳动和社会保险监察条例»
