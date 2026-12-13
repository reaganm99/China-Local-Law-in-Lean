import Std

/- 《黄石市既有住宅加装电梯条例》
黄石市人民代表大会常务委员会 · 索引公布日 2023-12-29，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
-/

namespace LocalLaw.«湖北省».«黄石市».«黄石市既有住宅加装电梯条例»

/- 原文
第七条　既有住宅加装电梯以住宅单元为单位，一户申请即可启动所在住宅单元加装电梯意愿征询工作。
-/

/- 住宅单元意愿征询启动。以各住宅单元为单位，至少一户申请即可启动该单元征询。 -/
def canStartConsultation (applicationsFromUnit : Nat) : Bool :=
  1 ≤ applicationsFromUnit

theorem one_household_starts_consultation : canStartConsultation 1 = true := rfl

example : canStartConsultation 2 = true := rfl
example : canStartConsultation 0 = false := rfl

/- 原文
第二十二条　既有住宅加装电梯后，电梯产权由加装人共有。加装人作为建筑物区分所有权人对电梯享有共有和共同管理的权利，依法承担相应义务。
-/

/- 加装人对电梯的产权及共同管理。以既有住宅已完成加装为前提，模型列出加装人的共有、共同管理及依法承担相应义务三项效果。 -/
inductive ElevatorRelation where
  | coOwnership | jointManagement | correspondingDuties
  deriving DecidableEq

def installerRelations (completed : Bool) : List ElevatorRelation :=
  if completed then [.coOwnership, .jointManagement, .correspondingDuties] else []

theorem installer_has_joint_management :
    ElevatorRelation.jointManagement ∈ installerRelations true := by decide

example : ElevatorRelation.coOwnership ∈ installerRelations true := by decide
example : ElevatorRelation.coOwnership ∉ installerRelations false := by decide

/- 原文
第三十二条　阻挠、破坏既有住宅加装电梯施工等违反《中华人民共和国治安管理处罚法》的行为，由公安机关依法处理。
-/

/- 违法阻挠或破坏施工的处理机关。模型对施工相关行为已符合条文列明的治安违法前提时，确定由公安机关依法处理。 -/
inductive HandlingAuthority where
  | police
  deriving DecidableEq

def handlingUnderArticle (relatedToElevatorWork violatesPublicOrderLaw : Bool) :
    Option HandlingAuthority :=
  if relatedToElevatorWork && violatesPublicOrderLaw then some .police else none

theorem qualifying_violation_goes_to_police :
    handlingUnderArticle true true = some .police := rfl

example : handlingUnderArticle true true ≠ none := by decide
example : handlingUnderArticle true false = none := rfl

end LocalLaw.«湖北省».«黄石市».«黄石市既有住宅加装电梯条例»
