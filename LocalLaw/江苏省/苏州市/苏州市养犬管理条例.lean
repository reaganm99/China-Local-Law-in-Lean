import Std

/- 《苏州市养犬管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2022-08-08，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市养犬管理条例»

/- 原文
第三十九条　违反本条例规定，养犬人受到三次以上行政处罚或者具有违法饲养大型犬只、烈性犬只并伤害他人情形的，公安机关对养犬人终生不予办理养犬登记。相关处罚信息纳入公共信用信息系统；违法行为人为流动人口的，相关处罚信息一并纳入流动人口积分管理。
-/

/- 终生不予办理养犬登记。养犬人因违反本条例受到三次以上行政处罚，或者违法饲养大型犬只、烈性犬只并伤害他人的，公安机关终生不予办理养犬登记。 -/
def lifetimeDogRegistrationBar (ordinancePenalties : Nat)
    (illegallyKeptLargeDog illegallyKeptFierceDog injuredAnother : Bool) : Bool :=
  decide (3 ≤ ordinancePenalties) ||
    ((illegallyKeptLargeDog || illegallyKeptFierceDog) && injuredAnother)

theorem dogRegistrationBarForInjury (n : Nat) (large fierce : Bool) :
    lifetimeDogRegistrationBar n large fierce true =
      (decide (3 ≤ n) || large || fierce) := by
  cases large <;> cases fierce <;> simp [lifetimeDogRegistrationBar]

example : lifetimeDogRegistrationBar 3 false false false = true := by decide
example : lifetimeDogRegistrationBar 2 false true true = true := by decide
example : lifetimeDogRegistrationBar 2 true true false = false := by decide

/- 原文
第四十一条　本条例规定由公安机关作出行政处罚决定的，其中警告、五百元以下罚款的行政处罚可以由公安派出所决定。
-/

/- 公安派出所行政处罚决定权限。本条例规定由公安机关决定的行政处罚中，公安派出所可以决定警告或者五百元以下罚款。 -/
inductive DogPenaltyKind where
  | warning
  | fine (yuan : Nat)
  | other

def policeStationCanDecide (assignedToPublicSecurity : Bool)
    (penalty : DogPenaltyKind) : Bool :=
  assignedToPublicSecurity && (match penalty with
    | .warning => true
    | .fine yuan => decide (yuan ≤ 500)
    | .other => false)

theorem policeStationFineAuthorityIff (yuan : Nat) :
    policeStationCanDecide true (.fine yuan) = true ↔ yuan ≤ 500 := by
  simp [policeStationCanDecide]

example : policeStationCanDecide true (.fine 500) = true := by decide
example : policeStationCanDecide true (.fine 501) = false := by decide
example : policeStationCanDecide false .warning = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市养犬管理条例»
