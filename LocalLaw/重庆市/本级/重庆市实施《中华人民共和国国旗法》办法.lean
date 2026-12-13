import Std

/- 《重庆市实施《中华人民共和国国旗法》办法》
重庆市人民代表大会常务委员会 · 索引公布日 2020-12-03，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
-/

namespace LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国国旗法》办法»

/- 原文
第二十四条　在公共场合故意以焚烧、毁损、涂划、玷污、践踏等方式侮辱国旗的，根据情节轻重，依法追究行政责任或者刑事责任。
-/

/- 侮辱国旗责任触发。公共场合故意以法定方式侮辱国旗触发责任，行政或刑事后果依法按情节确定。 -/
def flagDesecrationLiability (publicPlace deliberate coveredInsult : Bool) : Bool :=
  publicPlace && deliberate && coveredInsult
theorem flagDesecrationLiabilityIff (publicPlace deliberate coveredInsult : Bool) :
    flagDesecrationLiability publicPlace deliberate coveredInsult = true ↔
    publicPlace = true ∧ deliberate = true ∧ coveredInsult = true := by
  simp [flagDesecrationLiability, Bool.and_eq_true, and_assoc]
example : flagDesecrationLiability true true true = true := by decide
example : flagDesecrationLiability false true true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国国旗法》办法»
