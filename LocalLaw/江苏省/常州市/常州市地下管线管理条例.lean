import Std

/- 《常州市地下管线管理条例》
常州市人民代表大会常务委员会 · 索引公布日 2025-02-05，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
-/

namespace LocalLaw.«江苏省».«常州市».«常州市地下管线管理条例»

/- 原文
第三十八条　已建有综合管廊的区域，规划入廊的各类管线应当按照相关技术标准全部入廊，不得另行建设已规划入廊的管线。
-/

/- 已建综合管廊地区的规划入廊管线。已建有综合管廊且管线规划入廊时，应按相关技术标准入廊并禁止另建 -/
def corridorPlacementCompliant
    (corridorExists plannedForCorridor placedToStandard builtSeparately : Bool) : Bool :=
  !(corridorExists && plannedForCorridor) || (placedToStandard && !builtSeparately)

theorem planned_line_cannot_be_built_separately (placedToStandard : Bool) :
    corridorPlacementCompliant true true placedToStandard true = false := by
  simp [corridorPlacementCompliant]

example : corridorPlacementCompliant true true true false = true := by decide
example : corridorPlacementCompliant true true false false = false := by decide

/- 原文
第四十条　综合管廊的运营管理和维护由综合管廊运营管理单位负责，入廊管线的日常管理和维护由管线权属单位、运营维护单位负责；另有约定的除外。
综合管廊运营管理单位应当统筹安排入廊管线权属单位、运营维护单位的日常管理和维护工作，配合、协助入廊管线权属单位、运营维护单位开展巡查、检测、维修、养护等。
-/

/- 综合管廊和入廊管线的默认管理维护分工。无另行约定时按维护对象确定责任主体，综合管廊由运营管理单位负责，入廊管线由管线权属单位、运营维护单位负责 -/
inductive CorridorMaintenanceTarget where
  | corridor
  | installedPipeline

inductive CorridorMaintenanceParties where
  | corridorOperator
  | pipelineOwnersAndOperators
  deriving DecidableEq

def corridorDefaultMaintenance (target : CorridorMaintenanceTarget)
    (separateAgreement : Bool) : Option CorridorMaintenanceParties :=
  if separateAgreement then none
  else some (match target with
    | .corridor => .corridorOperator
    | .installedPipeline => .pipelineOwnersAndOperators)

theorem agreement_displaces_default_responsibilities (target : CorridorMaintenanceTarget) :
    corridorDefaultMaintenance target true = none := rfl

example : corridorDefaultMaintenance .installedPipeline false =
    some .pipelineOwnersAndOperators := by decide
example : corridorDefaultMaintenance .installedPipeline true ≠
    some .pipelineOwnersAndOperators := by decide

end LocalLaw.«江苏省».«常州市».«常州市地下管线管理条例»
