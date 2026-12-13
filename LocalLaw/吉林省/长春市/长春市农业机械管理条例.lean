import Std

/- 《长春市农业机械管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2021-12-03，施行日 2021-12-03
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
-/

namespace LocalLaw.«吉林省».«长春市».«长春市农业机械管理条例»

/- 原文
第三十五条　实行牌证管理的农业机械应当按照农业机械管理部门的规定接受年度检验，未经年度检验或者年度检验不合格的，不得继续使用。
-/

/- 牌证管理农业机械继续使用。受牌证管理的农业机械未经年度检验或检验不合格时不得继续使用 -/
inductive AnnualInspection where
  | missing | failed | passed
  deriving DecidableEq

def continuedUseProhibited (subjectToLicensing : Bool) (inspection : AnnualInspection) :
    Prop :=
  subjectToLicensing = true ∧ (inspection = .missing ∨ inspection = .failed)

theorem failed_inspection_bars_continued_use (subjectToLicensing : Bool)
    (hLicensing : subjectToLicensing = true) :
    continuedUseProhibited subjectToLicensing .failed :=
  ⟨hLicensing, Or.inr rfl⟩

example : continuedUseProhibited true .missing := by
  unfold continuedUseProhibited
  decide

example : ¬ continuedUseProhibited true .passed := by
  unfold continuedUseProhibited
  decide

end LocalLaw.«吉林省».«长春市».«长春市农业机械管理条例»


/- 《长春市农业机械管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2021-12-03，施行日 2021-12-03
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
-/

namespace LocalLaw.«吉林省».«长春市».«长春市农业机械管理条例».Extra8

/- 原文
第八条　林园、畜牧业、水务、市场监督管理、财政、公安、发展改革、交通、国有资产、人社、生态环境等部门，按照各自的职责，做好农业机械管理工作。
-/

/- 农业机械分工。所列各部门依职权做好农业机械管理。 -/
def departmentAgriculturalMachineryCompliance (coveredGovernmentDepartment performsApplicableAgriculturalMachineryResponsibilities : Bool) : Bool :=
  !(coveredGovernmentDepartment) || (performsApplicableAgriculturalMachineryResponsibilities)
theorem departmentAgriculturalMachineryComplianceRequired (performsApplicableAgriculturalMachineryResponsibilities : Bool) :
    departmentAgriculturalMachineryCompliance true performsApplicableAgriculturalMachineryResponsibilities = true ↔ performsApplicableAgriculturalMachineryResponsibilities = true := by
  simp [departmentAgriculturalMachineryCompliance]
example : departmentAgriculturalMachineryCompliance true true = true := by decide
example : departmentAgriculturalMachineryCompliance true false = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市农业机械管理条例».Extra8
