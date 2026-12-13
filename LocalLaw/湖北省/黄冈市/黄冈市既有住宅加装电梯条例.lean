import Std

/- 《黄冈市既有住宅加装电梯条例》
黄冈市人民代表大会常务委员会 · 索引公布日 2025-04-07，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
-/

namespace LocalLaw.«湖北省».«黄冈市».«黄冈市既有住宅加装电梯条例»

/- 原文
第七条　既有住宅加装电梯以住宅单元为单位，一户申请即可启动所在住宅单元加装电梯的意愿征询工作。
-/

/- 一户申请启动本单元意愿征询。同一住宅单元中有一户提出申请，即可启动该单元的意愿征询。 -/
def consultationAuthorized (applicantUnit targetUnit applications : Nat) : Bool :=
  (applicantUnit == targetUnit) && decide (1 ≤ applications)

theorem oneApplicationSuffices (unit : Nat) : consultationAuthorized unit unit 1 = true := by
  simp [consultationAuthorized]

example : consultationAuthorized 2 2 1 = true := by decide
example : consultationAuthorized 2 3 1 = false := by decide
example : consultationAuthorized 2 2 0 = false := by decide

/- 原文
第二十二条　既有住宅加装电梯后，电梯由加装人共有，加装人对电梯享有共同管理的权利，依法共同承担相应义务。
-/

/- 加装人的电梯共有、共同管理和相应义务。加装完成后，由加装人共有电梯并行使共同管理权，依法承担相应义务。 -/
inductive ElevatorEffect where
  | sharedOwnership | jointManagement | jointDuties

def elevatorEffectApplies (installationComplete isInstaller : Bool) (_effect : ElevatorEffect) : Bool :=
  installationComplete && isInstaller

theorem installersShareRightsAndDuties (effect : ElevatorEffect) :
    elevatorEffectApplies true true effect = true := rfl

example : elevatorEffectApplies true true .jointManagement = true := by decide
example : elevatorEffectApplies true false .jointDuties = false := by decide

end LocalLaw.«湖北省».«黄冈市».«黄冈市既有住宅加装电梯条例»
