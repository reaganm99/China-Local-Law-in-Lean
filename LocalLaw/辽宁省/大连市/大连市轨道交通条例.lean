import Std

/- 《大连市轨道交通条例》
大连市人民代表大会常务委员会 · 索引公布日 2015-05-29，施行日 2015-08-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市轨道交通条例»

/- 原文
第三十一条　轨道交通不能正常运行的，乘客有权持有效车票要求轨道交通运营单位退还票款，轨道交通运营单位应当按照原票价予以退款。
-/

/- 不能正常运行时乘客凭票请求退款。须轨道交通不能正常运行且持有效车票，按原票价退款 -/
def refundAmount (cannotOperate validTicket : Bool) (fare : Nat) : Option Nat :=
  if cannotOperate && validTicket then some fare else none

theorem refundAtOriginalFare (fare : Nat) :
    refundAmount true true fare = some fare := rfl

example : refundAmount true true 500 = some 500 := by decide
example : refundAmount true false 500 = none := by decide

/- 原文
第三十二条　成年人可以免费携带身高不超过一点三米的儿童乘车。
-/

/- 成年人携带儿童免费乘车。儿童身高以厘米计，130 厘米含边界 -/
def freeChildRide (adultAccompanies : Bool) (heightCm : Nat) : Bool :=
  adultAccompanies && decide (heightCm ≤ 130)

theorem freeChildRideAtLimit : freeChildRide true 130 = true := by decide

example : freeChildRide true 129 = true := by decide
example : freeChildRide true 131 = false := by decide
example : freeChildRide false 130 = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市轨道交通条例»
