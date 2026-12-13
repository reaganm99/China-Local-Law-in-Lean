import Std

/- 《驻马店市大气污染防治条例》
驻马店市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
-/

namespace LocalLaw.«河南省».«驻马店市».«驻马店市大气污染防治条例»

/- 原文
第二十一条　易产生扬尘的煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等物料堆放场所应当采取密闭措施，不能进行密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
-/

/- 易产生扬尘物料堆放场所。应采取密闭措施，不能密闭时要求围挡不低于堆放物并有效覆盖。 -/
def dustStorageComplies (canEnclose enclosed tightBarrier effectiveCover : Bool)
    (pileHeight barrierHeight : Nat) : Bool :=
  if canEnclose then enclosed
  else tightBarrier && decide (pileHeight ≤ barrierHeight) && effectiveCover

theorem low_barrier_fails (pileHeight barrierHeight : Nat) (h : barrierHeight < pileHeight) :
    dustStorageComplies false false true true pileHeight barrierHeight = false := by
  simp [dustStorageComplies, Nat.not_le_of_gt h]

example : dustStorageComplies false false true true 3 3 = true := by decide
example : dustStorageComplies false false true false 3 4 = false := by decide

/- 原文
第四十二条　市人民政府设立的各类开发区管理机构根据市人民政府的授权，依照本条例做好辖区内的大气污染防治工作。
-/

/- 市政府设立的开发区管理机构承担大气污染防治工作。以市政府授权和本辖区为条件，依条例开展工作。 -/
def delegatedDistrictDuty (establishedByCity authorized byTerritory : Bool) : Bool :=
  establishedByCity && authorized && byTerritory

theorem no_district_duty_without_authorization (establishedByCity byTerritory : Bool) :
    delegatedDistrictDuty establishedByCity false byTerritory = false := by
  cases establishedByCity <;> cases byTerritory <;> decide

example : delegatedDistrictDuty true true true = true := by decide
example : delegatedDistrictDuty true true false = false := by decide

end LocalLaw.«河南省».«驻马店市».«驻马店市大气污染防治条例»
