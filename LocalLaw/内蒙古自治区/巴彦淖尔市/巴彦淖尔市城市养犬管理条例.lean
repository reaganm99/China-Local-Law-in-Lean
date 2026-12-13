import Std

/- 《巴彦淖尔市城市养犬管理条例》
巴彦淖尔市人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市城市养犬管理条例»

/- 原文
第二十二条　违反本条例第十一条规定，饲养禁养犬的，由公安机关责令在十日内依法处置，逾期不处置的，没收其犬只，并对单位处以3000元罚款，对个人处以1000元罚款。
-/

/- 公安机关对违反第十一条饲养禁养犬的处置权限。饲养禁养犬时，公安机关责令在十日内依法处置。逾期未处置的，没收犬只并按单位或个人分别罚款三千元或一千元。 -/
def bannedDogDisposalDeadline (keptInViolation : Bool) : Option Nat :=
  if keptInViolation then some 10 else none

def bannedDogSanction (keptInViolation overdueAndUndisposed keeperIsUnit : Bool) :
    Option (Bool × Nat) :=
  if keptInViolation && overdueAndUndisposed then
    some (true, if keeperIsUnit then 3000 else 1000)
  else none

theorem overdueBannedDogPenalty (keeperIsUnit : Bool) :
    bannedDogDisposalDeadline true = some 10 ∧
    bannedDogSanction true true keeperIsUnit =
      some (true, if keeperIsUnit then 3000 else 1000) := by
  cases keeperIsUnit <;> decide

example : bannedDogSanction true true true = some (true, 3000) := by decide
example : bannedDogSanction true true false = some (true, 1000) := by decide
example : bannedDogSanction true false true = none := by decide

/- 原文
第二十三条　养犬人因违法养犬行为在两年内累计受到行政处罚三次以上的，由公安机关没收其犬只，五年内不予审核通过其登记申请。
-/

/- 公安机关对两年内多次因违法养犬受罚的养犬人的处理权限。两年内累计因违法养犬受到三次以上行政处罚的，由公安机关没收犬只，五年内不予审核通过其登记申请。 -/
def repeatedDogKeepingSanction (qualifyingPenaltiesInTwoYears : Nat) :
    Option (Bool × Nat) :=
  if 3 ≤ qualifyingPenaltiesInTwoYears then some (true, 5) else none

theorem repeatedDogKeepingSanctionAtThreshold (count : Nat) (threshold : 3 ≤ count) :
    repeatedDogKeepingSanction count = some (true, 5) := by
  simp [repeatedDogKeepingSanction, threshold]

example : repeatedDogKeepingSanction 3 = some (true, 5) := by decide
example : repeatedDogKeepingSanction 2 = none := by decide

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市城市养犬管理条例»
