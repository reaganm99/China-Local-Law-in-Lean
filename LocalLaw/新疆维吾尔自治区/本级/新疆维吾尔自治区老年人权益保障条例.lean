import Std

/- 《新疆维吾尔自治区老年人权益保障条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-08-12，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区老年人权益保障条例»

/- 原文
第十四条　家庭成员应当关心老年人的精神需求，关注老年人的心理健康。
对委托他人照料或者入住养老机构的老年人，赡养人应当定期看望。赡养人连续三个月未看望的，受委托的照料人或者养老机构可以向赡养人所在单位、居住地的村民委员会、居民委员会提出建议，收到建议的单位、村民委员会、居民委员会应当在五个工作日内督促赡养人前往看望。
-/

/- 受托照料或者入住养老机构的老年人的探望督促。连续三个月未看望时，受托照料人或养老机构可提出建议。收到建议的相应单位或村居委员会须在五个工作日内督促。 -/
def maySuggestVisit (entrustedCare residentialCare : Bool) (monthsWithoutVisit : Nat) : Prop :=
  (entrustedCare = true ∨ residentialCare = true) ∧ 3 ≤ monthsWithoutVisit

def visitUrgingTimely (receivedSuggestion : Bool) (workingDays : Nat) : Prop :=
  receivedSuggestion = true → workingDays ≤ 5

theorem visitUrgingWithinFiveWorkingDays (days : Nat)
    (timely : visitUrgingTimely true days) : days ≤ 5 :=
  timely rfl

example : maySuggestVisit false true 3 := by unfold maySuggestVisit; decide
example : ¬ maySuggestVisit true false 2 := by unfold maySuggestVisit; decide
example : visitUrgingTimely true 5 := by unfold visitUrgingTimely; decide
example : ¬ visitUrgingTimely true 6 := by unfold visitUrgingTimely; decide

/- 原文
第二十四条　具有自治区户籍，年满八十周岁的老年人可享受高龄津贴。
自治区根据全区经济发展状况，适时调整高龄津贴发放标准。州、市（地）人民政府（行政公署）根据本行政区域经济社会发展水平，在不低于自治区高龄津贴发放标准的前提下，可以适当提高本行政区域高龄津贴发放标准。
-/

/- 高龄津贴资格和地方提高标准。自治区户籍的老年人年满八十周岁可享受高龄津贴。地方提高本行政区域标准时不得低于自治区标准。 -/
def qualifiesForAllowance (hasRegionalHouseholdRegistration : Bool) (age : Nat) : Prop :=
  hasRegionalHouseholdRegistration = true ∧ 80 ≤ age

def meetsRegionalAllowanceFloor (regionalStandard localStandard : Nat) : Prop :=
  regionalStandard ≤ localStandard

theorem allowanceRequiresAgeEighty (registered : Bool) (age : Nat)
    (eligible : qualifiesForAllowance registered age) : 80 ≤ age :=
  eligible.2

example : qualifiesForAllowance true 80 := by unfold qualifiesForAllowance; decide
example : ¬ qualifiesForAllowance false 81 := by unfold qualifiesForAllowance; decide
example : meetsRegionalAllowanceFloor 100 100 := by unfold meetsRegionalAllowanceFloor; decide
example : ¬ meetsRegionalAllowanceFloor 100 99 := by unfold meetsRegionalAllowanceFloor; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区老年人权益保障条例»
