import Std

/- 《长沙市养犬管理条例》
长沙市人民代表大会常务委员会 · 索引公布日 2021-10-20，施行日 2021-10-20
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市养犬管理条例»

/- 原文
第三十九条　违反本条例第十四条规定，在严格管理区内饲养犬只超过限养数量的，由公安机关责令限期改正；逾期不改正的，没收超养犬只，每超养一只并处一千元罚款。
-/

/- 逾期未改正的并处罚款。严格管理区内超养且逾期未改正的，每超养一只罚一千元 -/
def excessDogFine (strictArea overdue : Bool) (dogs limit : Nat) : Nat :=
  if strictArea && overdue then (dogs - limit) * 1000 else 0

theorem twoExcessDogsFine (limit : Nat) :
    excessDogFine true true (limit + 2) limit = 2000 := by
  have h : limit + 2 - limit = 2 := by omega
  simp [excessDogFine, h]

example : excessDogFine true true 4 1 = 3000 := by decide
example : excessDogFine true false 4 1 = 0 := by decide

/- 原文
第四十三条　违反本条例第二十条规定，携带未在本市取得许可的普通犬只进入本市严格管理区且超过三个月的，由公安机关责令限期改正；逾期不改正的，扣押犬只，处一千元罚款。
-/

/- 逾期未改正的罚款。未在本市许可的普通犬进入本市严格管理区超过三个月，逾期不改正的罚一千元 -/
def visitingDogFine (ordinary localPermit strictArea overdue : Bool)
    (overThreeMonths : Bool) : Nat :=
  if ordinary && !localPermit && strictArea && overdue && overThreeMonths then 1000 else 0

theorem threeMonthsNoFine :
    visitingDogFine true false true true false = 0 := by decide

example : visitingDogFine true false true true true = 1000 := by decide
example : visitingDogFine true true true true true = 0 := by decide

/- 原文
第四十八条　养犬人因违法养犬行为在两年内累计受到行政处罚三次以上的，由公安机关没收犬只，吊销养犬许可，五年内不予许可养犬。
-/

/- 五年内不予许可。违法养犬两年内累计受行政处罚三次以上的，五年内不予许可养犬 -/
def permitDenialYears (penaltiesInTwoYears : Nat) : Nat :=
  if 3 ≤ penaltiesInTwoYears then 5 else 0

theorem thirdPenaltyTriggersDenial : permitDenialYears 3 = 5 := by decide

example : permitDenialYears 4 = 5 := by decide
example : permitDenialYears 2 = 0 := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市养犬管理条例»
