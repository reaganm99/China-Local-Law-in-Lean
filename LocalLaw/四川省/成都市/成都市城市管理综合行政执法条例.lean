import Std

/- 《成都市城市管理综合行政执法条例》
成都市人民代表大会常务委员会 · 索引公布日 2017-10-25，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
-/

namespace LocalLaw.«四川省».«成都市».«成都市城市管理综合行政执法条例»

/- 原文
第四十七条　本条例中五日以内期限的规定是指工作日，不含法定节假日。
-/

/- 短期法定期限的工作日规则。本条例规定的5日以内期限为工作日，法定节假日不计入 -/
def urbanEnforcementDeadlineUsesWorkingDays (prescribedDays : Nat) : Bool :=
  decide (prescribedDays ≤ 5)

theorem urbanEnforcementDeadlineWorkingDayBoundary :
    urbanEnforcementDeadlineUsesWorkingDays 5 = true ∧ urbanEnforcementDeadlineUsesWorkingDays 6 = false := by decide

example : urbanEnforcementDeadlineUsesWorkingDays 1 = true := by decide
example : urbanEnforcementDeadlineUsesWorkingDays 7 = false := by decide

end LocalLaw.«四川省».«成都市».«成都市城市管理综合行政执法条例»
