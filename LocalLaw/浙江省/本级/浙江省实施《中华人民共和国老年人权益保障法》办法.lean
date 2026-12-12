import Std

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国老年人权益保障法》办法»

/- 原文
第二条　本办法所称老年人，是指具有本省户籍或者在本省行政区域内居住的六十周岁以上的公民。
-/

/- 老年人的定义。年满六十周岁的公民具有本省户籍或者在本省居住即符合定义。 -/
def qualifiesAsOlderPerson (age : Nat) (citizen localRegistration localResidence : Bool) : Bool :=
  decide (60 ≤ age) && citizen && (localRegistration || localResidence)

theorem residentAtSixty : qualifiesAsOlderPerson 60 true false true = true := by
  decide

example : qualifiesAsOlderPerson 75 true true false = true := by decide
example : qualifiesAsOlderPerson 59 true true true = false := by decide
example : qualifiesAsOlderPerson 70 false true true = false := by decide

/- 原文
第九条　赡养人应当在经济上供养老年人，保证老年人的基本生活需求，保证老年人的基本生活水平与赡养人家庭成员的平均基本生活水平相当。
对无经济收入或者收入低微、与赡养人分开居住的老年人，赡养人应当按期给付赡养费。
-/

/- 按期给付赡养费。老年人无经济收入或者收入低微且与赡养人分开居住时，赡养人应当按期给付。 -/
def periodicSupportDue (noIncome lowIncome livesApart : Bool) : Bool :=
  (noIncome || lowIncome) && livesApart

theorem lowIncomeApartRequiresPayment :
    periodicSupportDue false true true = true := by
  decide

example : periodicSupportDue true false true = true := by decide
example : periodicSupportDue true false false = false := by decide
example : periodicSupportDue false false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国老年人权益保障法》办法»
