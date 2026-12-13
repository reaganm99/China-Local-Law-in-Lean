import Std

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-07-24，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区引绰济辽工程管理和保护条例»

/- 原文
第十二条　引绰济辽工程管理单位应当在引绰济辽工程管理范围和保护范围设立界桩、界碑等保护标志或者公告牌、警示标志等标识标牌，任何单位和个人不得擅自移动、涂改、损毁。
-/

/- 工程管理单位设立标志的范围。工程管理单位应在工程管理范围和保护范围设立保护标志或者标识标牌。 -/
inductive ProjectArea where
  | management | protection | outside

def signPlacementRequirementMet (area : ProjectArea)
    (protectiveMarker identificationSign : Bool) : Bool :=
  match area with
  | .management | .protection => protectiveMarker || identificationSign
  | .outside => true

theorem signsWhenNoProtectiveMarker (sign : Bool) :
    (signPlacementRequirementMet .management false sign = true ∧
      signPlacementRequirementMet .protection false sign = true) ↔ sign = true := by
  simp [signPlacementRequirementMet]

example : signPlacementRequirementMet .management true false = true := rfl
example : signPlacementRequirementMet .protection false false = false := rfl

/- 原文
第十四条　在引绰济辽工程保护范围内，不得从事影响引绰济辽工程运行和危害引绰济辽工程安全的爆破、打井、采石、取土等活动，不得在地下输水管道上方种植根系可能深达管涵埋设部位的乔木、大型灌木等植物。
-/

/- 工程保护范围内地下输水管道上方的植物种植。检验种植地点位于工程保护范围且在地下输水管道上方，以及植物根系可能深达管涵埋设部位的条件。 -/
def plantingProhibited (inProtectionArea abovePipe rootsMayReachBurial : Bool) : Bool :=
  inProtectionArea && abovePipe && rootsMayReachBurial

theorem plantingRestrictionInProtectionArea (abovePipe rootsMayReachBurial : Bool) :
    plantingProhibited true abovePipe rootsMayReachBurial = true ↔
      abovePipe = true ∧ rootsMayReachBurial = true := by
  simp [plantingProhibited]

example : plantingProhibited true true true = true := rfl
example : plantingProhibited true true false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区引绰济辽工程管理和保护条例»
