import Std

/- 《内蒙古自治区各级人民代表大会选举实施细则》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区各级人民代表大会选举实施细则»

/- 原文
第三十二条　自治区各级人民代表大会代表实行差额选举，代表候选人的人数应多于应选代表的名额。
由选民直接选举人民代表大会代表的，代表候选人的人数应多于应选代表名额三分之一至一倍；由旗县级以上的地方各级人民代表大会选举上一级人民代表大会代表的，代表候选人的人数应多于应选代表名额五分之一至二分之一。
-/

/- 各级人大代表差额选举。以超额候选人数乘以分母检查比例。直接选举的超额范围为应选名额的三分之一至一倍，间接选举为五分之一至二分之一。 -/
def candidateCountValid (direct : Bool) (seats candidates : Nat) : Bool :=
  let excess := candidates - seats
  decide (seats < candidates) &&
    if direct then decide (seats ≤ 3 * excess ∧ excess ≤ seats)
    else decide (seats ≤ 5 * excess ∧ 2 * excess ≤ seats)

theorem equalCountsFail (direct : Bool) (seats : Nat) :
    candidateCountValid direct seats seats = false := by
  simp [candidateCountValid]

example : candidateCountValid true 12 16 = true := by decide
example : candidateCountValid true 12 15 = false := by decide
example : candidateCountValid false 10 12 = true := by decide
example : candidateCountValid false 10 16 = false := by decide

/- 原文
第三十九条　流动票箱应当由两名以上监票人负责。流动票箱的选票应当与投票站或者选举大会的选票同时开箱。
-/

/- 流动票箱监票及开箱。至少两名监票人负责流动票箱，并与投票站或选举大会的选票同时开箱。 -/
def mobileBoxCompliant (observers : Nat) (openedTogether : Bool) : Bool :=
  decide (2 ≤ observers) && openedTogether

theorem oneObserverInsufficient (openedTogether : Bool) :
    mobileBoxCompliant 1 openedTogether = false := by
  simp [mobileBoxCompliant]

example : mobileBoxCompliant 2 true = true := by decide
example : mobileBoxCompliant 3 false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区各级人民代表大会选举实施细则»
