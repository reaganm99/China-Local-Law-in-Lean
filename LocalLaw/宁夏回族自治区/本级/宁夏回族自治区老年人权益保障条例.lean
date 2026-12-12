import Std

/- 《宁夏回族自治区老年人权益保障条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2018-11-29，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区老年人权益保障条例»

/- 原文
第十二条　赡养人应当履行经济上供养老年人的义务,确保老年人享受不低于家庭平均生活水平；对低收入单独居住的老年人，赡养人应当按月或者按照约定时间给付赡养费，提供生活必需品。
-/

/- 低收入单独居住老年人的赡养费与生活必需品。对低收入且单独居住的老年人，给付赡养费可按月或按约定时间，同时应提供生活必需品。 -/
def specificSupportSatisfied
    (lowIncome livesAlone paidMonthly paidAsAgreed necessitiesProvided : Bool) : Bool :=
  !(lowIncome && livesAlone) || ((paidMonthly || paidAsAgreed) && necessitiesProvided)

theorem necessitiesRequiredAlongsideSupport (paidMonthly paidAsAgreed : Bool) :
    specificSupportSatisfied true true paidMonthly paidAsAgreed false = false := by
  cases paidMonthly <;> cases paidAsAgreed <;> decide

example : specificSupportSatisfied true true false true true = true := by decide
example : specificSupportSatisfied true true false false true = false := by decide

/- 原文
第十七条　老年人与子女或者其他亲属共同出资购买、建造的房屋，老年人依法享有相应的房屋所有权和居住权。老年人将其名下唯一住房转让给子女或者其他赡养人的，子女或者其他赡养人应当保证老年人继续居住的权利。
-/

/- 转让名下唯一住房后的继续居住保障。老年人将名下唯一住房转让给子女或其他赡养人时，受让人应保证其继续居住。 -/
def mustPreserveResidence
    (soleDwelling transferred transfereeChild transfereeOtherSupporter : Bool) : Bool :=
  soleDwelling && transferred && (transfereeChild || transfereeOtherSupporter)

theorem childTransfereeMustPreserveResidence (otherSupporter : Bool) :
    mustPreserveResidence true true true otherSupporter = true := by
  cases otherSupporter <;> decide

example : mustPreserveResidence true true false true = true := by decide
example : mustPreserveResidence false true true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区老年人权益保障条例»
