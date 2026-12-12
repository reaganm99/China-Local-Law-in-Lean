import Std

/- 《新疆维吾尔自治区湿地保护条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2026-03-25，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区湿地保护条例»

/- 原文
第二十九条　因违法占用、开采、开垦、填埋、排污等活动，导致湿地破坏的，违法行为人应当负责修复。违法行为人变更的，由承继其债权、债务的主体负责修复。
因重大自然灾害造成湿地破坏，以及湿地修复责任主体灭失或者无法确定的，由县级以上人民政府组织实施修复。
-/

/- 湿地修复责任。违法造成破坏时，由违法行为人或承继主体负责；重大自然灾害或责任主体灭失、无法确定时，由县级以上人民政府组织实施修复。 -/
inductive WetlandRepairParty where
  | offender
  | successor
  | countyOrHigherGovernment
  | undetermined
  deriving DecidableEq

def wetlandRepairParty (unlawfulDamage actorChanged majorDisaster
    partyExtinct partyUnidentifiable : Bool) : WetlandRepairParty :=
  if majorDisaster || partyExtinct || partyUnidentifiable then .countyOrHigherGovernment
  else if unlawfulDamage then
    if actorChanged then .successor else .offender
  else .undetermined

theorem successor_repairs_unlawful_damage :
    wetlandRepairParty true true false false false = .successor := rfl

example : wetlandRepairParty true false false false false = .offender := rfl
example : wetlandRepairParty true true false false true ≠ .successor := by decide

/- 原文
第三十一条　违反本条例规定，擅自移动或者破坏重要湿地保护标志的，由县级以上人民政府林业草原等有关主管部门责令限期改正，逾期未改的，处五百元以上五千元以下罚款。
-/

/- 重要湿地保护标志行政罚款。擅自移动或破坏保护标志且责令限期改正后逾期未改的，罚款金额为五百元至五千元。 -/
def wetlandMarkerFine (unauthorizedMove unauthorizedDamage orderedToCorrect
    overdueUncorrected : Bool) (yuan : Nat) : Bool :=
  (unauthorizedMove || unauthorizedDamage) && orderedToCorrect &&
    overdueUncorrected && decide (500 ≤ yuan) && decide (yuan ≤ 5000)

theorem wetland_marker_fine_includes_bounds :
    wetlandMarkerFine true false true true 500 = true ∧
    wetlandMarkerFine false true true true 5000 = true := by decide

example : wetlandMarkerFine false true true true 3200 = true := by decide
example : wetlandMarkerFine true false true false 500 = false := by decide
example : wetlandMarkerFine true false true true 5001 = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区湿地保护条例»
