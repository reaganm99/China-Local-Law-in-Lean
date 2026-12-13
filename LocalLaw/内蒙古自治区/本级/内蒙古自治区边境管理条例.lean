import Std

/- 《内蒙古自治区边境管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区边境管理条例»

/- 原文
第二十七条　自治区人民政府、边境所在地设区的市人民政府和盟行政公署以及旗市区人民政府应当采取措施预防传染病、动植物疫情、外来物种入侵以及洪涝、火灾等从陆地国界传入或者在边境传播、蔓延。
-/

/- 洪涝和火灾预防的地方政府职责。抽取列明层级政府针对从陆地国界传入或者在边境传播、蔓延的洪涝和火灾的预防职责。 -/
def DisasterPreventionDuty (listedGovernment relevantDisaster entersAtBorder spreadsAtBorder : Bool) : Bool :=
  listedGovernment && relevantDisaster && (entersAtBorder || spreadsAtBorder)

theorem eitherBorderConditionTriggersDuty (entering spreading : Bool)
    (h : entering = true ∨ spreading = true) :
    DisasterPreventionDuty true true entering spreading = true := by
  rcases h with h | h <;> simp [DisasterPreventionDuty, h]

example : DisasterPreventionDuty true true false true = true := by decide
example : DisasterPreventionDuty false true true true = false := by decide

/- 原文
第三十七条　本条例规定由公安机关、边境管理部门实施的行政处罚，警告、500元以下的罚款可以由公安（边境）派出所决定，国家有关法律、法规另有规定的除外。
-/

/- 派出所决定行政处罚的权限。条例规定由公安机关或边境管理部门实施的行政处罚中，警告与五百元以下罚款可由派出所决定，国家有关法律、法规另有规定时除外。 -/
inductive AdministrativePenalty where
  | warning
  | fine (yuan : Nat)
  | other

def StationMayDecide (covered nationalException : Bool) (penalty : AdministrativePenalty) : Bool :=
  covered && !nationalException && (match penalty with
    | .warning => true
    | .fine yuan => decide (yuan ≤ 500)
    | .other => false)

theorem nationalExceptionBlocksDelegation (covered : Bool) (penalty : AdministrativePenalty) :
    StationMayDecide covered true penalty = false := by
  simp [StationMayDecide]

example : StationMayDecide true false (.fine 500) = true := by decide
example : StationMayDecide true false (.fine 501) = false := by decide
example : StationMayDecide true true .warning = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区边境管理条例»
