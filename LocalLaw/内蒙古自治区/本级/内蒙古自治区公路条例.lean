import Std

/- 《内蒙古自治区公路条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-09-19，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区公路条例»

/- 原文
第二十四条　公路用地范围按照以下标准确定：
（一）公路路堤两侧排水沟外边缘（无排水沟时为路堤或护坡道坡脚）以外，或路堑坡顶截水沟外边缘（无截水沟为坡顶）以外不少于1米范围内的土地；
（二）实际征收土地超过上述规定的，其用地范围以实际征收土地范围为准。
本条例实施前公路的用地范围与上述规定不一致的，按照现状范围确定。
-/

/- 公路用地范围的确定顺序。通常从条文所列适用边缘向外划定不少于一米。实际征地范围超过通常范围时采用实际征地范围。条例实施前公路的用地范围与前述规定不一致时采用现状范围。 -/
inductive RoadLandExtent where
  | current
  | actualExpropriation
  | standard (minimumOutwardCm : Nat)
  deriving DecidableEq

def roadLandExtent (priorRoad inconsistent exceedsStandard : Bool) : RoadLandExtent :=
  if priorRoad && inconsistent then .current
  else if exceedsStandard then .actualExpropriation
  else .standard 100

theorem priorInconsistentRoadUsesCurrentExtent (exceedsStandard : Bool) :
    roadLandExtent true true exceedsStandard = .current := by
  rfl

example : roadLandExtent true true true = .current := by decide
example : roadLandExtent true false true = .actualExpropriation := by decide
example : roadLandExtent false false false = .standard 100 := by decide

/- 原文
第四十一条　自治区人民政府交通运输主管部门应当在收费公路终止收费前6个月，对公路组织鉴定和验收，达不到良好技术状态要求的，公路经营管理者应当采取养护措施，使其达到规定要求，养护费用由公路经营管理者承担。
-/

/- 收费公路终止收费前验收和不达标养护。交通运输主管部门应在收费公路终止收费前六个月组织鉴定和验收。技术状态不达良好要求时，公路经营管理者应采取养护措施使其达标并承担养护费用。 -/
def tollRoadAssessmentDue (tollRoadEnding : Bool) (monthsBeforeEnd : Nat) : Bool :=
  tollRoadEnding && (monthsBeforeEnd == 6)

def tollRoadOperatorMustMaintainAndPay (tollRoadEnding goodTechnicalState : Bool) : Bool :=
  tollRoadEnding && !goodTechnicalState

theorem sixMonthAssessmentAndFailedStateDuties :
    tollRoadAssessmentDue true 6 = true ∧ tollRoadOperatorMustMaintainAndPay true false = true := by
  decide

example : tollRoadAssessmentDue true 6 = true := by decide
example : tollRoadAssessmentDue true 5 = false := by decide
example : tollRoadOperatorMustMaintainAndPay true false = true := by decide
example : tollRoadOperatorMustMaintainAndPay true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区公路条例»
