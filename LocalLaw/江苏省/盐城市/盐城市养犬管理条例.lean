import Std

/- 《盐城市养犬管理条例》
盐城市人民代表大会常务委员会 · 索引公布日 2022-10-10，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市养犬管理条例»

/- 原文
第四条　市、县（市、区）人民政府应当加强对养犬管理工作的领导，将其纳入社会治理工作体系，建立养犬管理联席会议制度，协调解决养犬管理工作中的问题，并将所需经费列入本级财政预算。
镇人民政府、街道办事处应当将养犬管理工作纳入城乡网格化管理，组织协调村民委员会、居民委员会做好本辖区内流浪犬只的控制和处置工作，组织养犬人做好犬只防疫工作，协助有关部门做好犬只登记管理等工作。
-/

/- 市、县（市、区）人民政府的统筹职责。市、县（市、区）人民政府均须将养犬管理纳入社会治理工作体系、建立联席会议制度，并将所需经费列入本级财政预算。本模型取这三项要求。 -/
def dogGovernanceArrangementsMet (includedInGovernance jointConference budgeted : Bool) : Bool :=
  includedInGovernance && jointConference && budgeted

theorem dogGovernanceNeedsAllThreeArrangements (included conference budget : Bool) :
    dogGovernanceArrangementsMet included conference budget = true ↔
      included = true ∧ conference = true ∧ budget = true := by
  cases included <;> cases conference <;> cases budget <;> decide

example : dogGovernanceArrangementsMet true true true = true := by decide
example : dogGovernanceArrangementsMet true true false = false := by decide

/- 原文
第四十五条　本条例规定的行政处罚，按照相对集中行政处罚权的规定由其他执法主体实施的，依照其规定执行。
本条例规定由公安机关实施的行政处罚中，警告、五百元以下罚款的行政处罚可以由公安派出所决定。
-/

/- 公安派出所决定警告或小额罚款的权限。本条例由公安机关实施的处罚中，警告及五百元以下罚款可以由公安派出所决定。依相对集中行政处罚权规定由其他执法主体实施的，依该规定办理。 -/
inductive DogManagementPenalty where
  | warning
  | fine (yuan : Nat)
  | other

def policeStationMayDecideDogPenalty (implementedByPublicSecurity : Bool)
    (penalty : DogManagementPenalty) : Bool :=
  implementedByPublicSecurity && (match penalty with
    | .warning => true
    | .fine yuan => decide (yuan ≤ 500)
    | .other => false)

theorem dogPenaltyFineIncludesFiveHundred :
    policeStationMayDecideDogPenalty true (.fine 500) = true := by decide

example : policeStationMayDecideDogPenalty true (.fine 501) = false := by decide
example : policeStationMayDecideDogPenalty true .warning = true := by decide
example : policeStationMayDecideDogPenalty false .warning = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市养犬管理条例»
