import Std

/- 《河北省乡村振兴促进条例》
河北省人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
-/

namespace LocalLaw.«河北省».«本级».«河北省乡村振兴促进条例»

/- 原文
第二十四条　各级人民政府应当落实最严格的耕地保护制度，加强土地用途管制，遏制耕地非农化、基本农田非粮化，严格控制农用地转为建设用地，严格控制耕地转为林地、草地、园地等其他类型农用地，严格落实耕地利用优先序，规范耕地占补平衡，建立健全补充耕地全程监管机制，严禁只占不补、先占后补、占优补劣、占多补少，确保耕地总量不减少、质量有提高。
严格落实永久基本农田特殊保护制度，建设粮食生产功能区、重要农产品生产保护区。
-/

/- 耕地占补平衡。将只占不补、先占后补、占优补劣和占多补少作为禁止情形 -/
structure FarmlandOccupation where
  occupiedArea : Nat
  replacementArea : Nat
  replacedAfterOccupation : Bool
  inferiorReplacement : Bool

def prohibitedOccupation (x : FarmlandOccupation) : Prop :=
  0 < x.occupiedArea ∧
    (x.replacementArea = 0 ∨ x.replacedAfterOccupation = true ∨
      x.inferiorReplacement = true ∨ x.replacementArea < x.occupiedArea)

theorem insufficientReplacementProhibited (x : FarmlandOccupation)
    (h : x.replacementArea < x.occupiedArea) : prohibitedOccupation x :=
  ⟨Nat.zero_lt_of_lt h, Or.inr (Or.inr (Or.inr h))⟩

example : prohibitedOccupation ⟨5, 5, true, false⟩ := by
  unfold prohibitedOccupation
  decide

example : ¬ prohibitedOccupation ⟨5, 5, false, false⟩ := by
  unfold prohibitedOccupation
  decide

/- 原文
第二十五条　县级以上人民政府及其农业农村部门应当加强撂荒耕地治理，土地经营权人撂荒耕地连续两年以上的，农村集体经济组织、村民委员会或者村民小组有权要求其在一定期限内复耕，无正当理由逾期不复耕的，在不改变原土地承包关系的情况下，可以协调他人耕种或者集体代管。县级以上人民政府有关部门和乡镇人民政府停止向撂荒耕地承包经营权人发放相关农业补贴。
-/

/- 撂荒耕地复耕。有权组织可就连续撂荒两年以上的耕地要求限期复耕；无正当理由逾期不复耕时，可在保留原承包关系的条件下协调他人耕种或集体代管 -/
inductive RestorationRequester where
  | ruralCollective | villageCommittee | villageGroup | other
  deriving DecidableEq

def mayDemandRestoration (requester : RestorationRequester) (years : Nat) : Prop :=
  requester ≠ .other ∧ 2 ≤ years

def mayArrangeCultivation (requester : RestorationRequester) (years : Nat)
    (missedDeadline justified preservesContract : Bool) : Prop :=
  mayDemandRestoration requester years ∧ missedDeadline = true ∧
    justified = false ∧ preservesContract = true

theorem justificationBarsCoordination (requester : RestorationRequester) (years : Nat)
    (missedDeadline preservesContract : Bool) :
    ¬ mayArrangeCultivation requester years missedDeadline true preservesContract :=
  fun h => Bool.noConfusion h.2.2.1

example : mayArrangeCultivation .villageCommittee 2 true false true := by
  unfold mayArrangeCultivation mayDemandRestoration
  decide

example : ¬ mayArrangeCultivation .villageCommittee 1 true false true := by
  unfold mayArrangeCultivation mayDemandRestoration
  decide

end LocalLaw.«河北省».«本级».«河北省乡村振兴促进条例»
