import Std

/- 《内蒙古自治区地方金融监督管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2020-09-23，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区地方金融监督管理条例»

/- 原文
第三十一条　地方金融组织风险隐患或者重大金融风险已经消除并具备正常经营能力、可以继续从事地方金融活动的，应当经自治区人民政府地方金融监督管理部门同意，自治区人民政府地方金融监督管理部门或者地方金融工作机构采取的相关处置措施应当及时解除。
地方金融组织风险隐患或者重大金融风险无法消除或者不具备正常经营能力的，应当依法终止，有关监督管理部门应当及时予以注销，并进行公示。
-/

/- 风险处置后的继续经营与依法终止。风险已消除、具备正常经营能力且可以继续从事地方金融活动时，继续经营须经自治区地方金融监督管理部门同意。风险无法消除或者不具备正常经营能力时应依法终止 -/
def article31MayContinue
    (riskEliminated normalCapacity canContinue regulatorAgrees : Bool) : Bool :=
  riskEliminated && normalCapacity && canContinue && regulatorAgrees

def article31MustTerminate (riskCannotBeEliminated normalCapacity : Bool) : Bool :=
  riskCannotBeEliminated || !normalCapacity

theorem article31_incapacity_requires_termination
    (riskEliminated canContinue regulatorAgrees riskCannotBeEliminated : Bool) :
    article31MayContinue riskEliminated false canContinue regulatorAgrees = false ∧
    article31MustTerminate riskCannotBeEliminated false = true := by
  simp [article31MayContinue, article31MustTerminate]

example : article31MayContinue true true true true = true := by decide
example : article31MayContinue true true true false = false := by decide
example : article31MustTerminate true true = true := by decide
example : article31MustTerminate false true = false := by decide

/- 原文
第五十条　依照本条例规定对地方金融组织处以罚款的，根据具体情形，可以同时对负有直接责任的董事、监事、高级管理人员处地方金融组织罚款数额百分之五以上百分之十以下罚款。
-/

/- 直接责任人员并处罚款的金额范围。按条例对地方金融组织处以罚款时，视具体情形可对负有直接责任的董事、监事、高级管理人员并处组织罚款额百分之五至百分之十的罚款，两端均包含 -/
def article50WithinPersonalFineRange
    (organizationFined directlyResponsibleOfficer : Bool) (organizationFine personalFine : Nat) : Prop :=
  organizationFined = true ∧ directlyResponsibleOfficer = true ∧
    5 * organizationFine ≤ 100 * personalFine ∧ 100 * personalFine ≤ 10 * organizationFine

theorem article50_personal_fine_bounds (organizationFine personalFine : Nat)
    (within : article50WithinPersonalFineRange true true organizationFine personalFine) :
    5 * organizationFine ≤ 100 * personalFine ∧
      100 * personalFine ≤ 10 * organizationFine :=
  within.2.2

example : article50WithinPersonalFineRange true true 10000 500 := by
  unfold article50WithinPersonalFineRange
  decide
example : article50WithinPersonalFineRange true true 10000 1000 := by
  unfold article50WithinPersonalFineRange
  decide
example : ¬ article50WithinPersonalFineRange true true 10000 1001 := by
  unfold article50WithinPersonalFineRange
  decide
example : ¬ article50WithinPersonalFineRange true false 10000 500 := by
  unfold article50WithinPersonalFineRange
  decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区地方金融监督管理条例»
