import Std

/- 《辽宁省古生物化石保护条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2018-03-27，施行日 2018-03-27
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省古生物化石保护条例»

/- 原文
第八条　具有重要科学研究价值或者数量稀少的下列化石，应当列为重点保护化石：
（一）已经命名的化石种属的模式标本；
（二）保存完整或者较完整的古脊椎动物实体化石；
（三）大型的或者集中分布的高等植物化石、无脊椎动物化石和古脊椎动物的足迹等遗迹化石；
（四）国务院国土资源主管部门确定的其他需要重点保护的化石。
-/

/- 重点保护化石认定。具有重要科学研究价值或数量稀少，且属于列举类别的化石，应当列为重点保护化石。 -/
def keyProtectionRequired (importantResearchValue scarce listedCategory : Bool) : Bool :=
  (importantResearchValue || scarce) && listedCategory

theorem scarceListedFossilQualifies (importantResearchValue : Bool) :
    keyProtectionRequired importantResearchValue true true = true := by
  simp [keyProtectionRequired]

example : keyProtectionRequired true false true = true := rfl
example : keyProtectionRequired true true false = false := rfl

/- 原文
第二十四条　公安、工商、海关等部门依法没收的化石，应当登记造册，妥善保管，结案后应当无偿移交国土资源行政管理部门，由国土资源行政管理部门指定的国有化石收藏单位收藏。
-/

/- 没收化石的登记保管与移交。依法没收的化石须登记造册、妥善保管，结案后无偿移交国土资源行政管理部门，由该部门指定国有化石收藏单位收藏。 -/
def custodyComplete (registered properlyStored : Bool) : Bool :=
  registered && properlyStored

def gratuitousFossilTransferRequired (lawfullyConfiscated caseClosed : Bool) : Bool :=
  lawfullyConfiscated && caseClosed

def handlingComplete (caseClosed registered stored gratis toLandOffice designatedStateCollection : Bool) : Bool :=
  custodyComplete registered stored &&
    (!caseClosed || (gratis && toLandOffice && designatedStateCollection))

theorem caseClosureControlsTransfer (registered stored : Bool) :
    handlingComplete false registered stored false false false = custodyComplete registered stored ∧
    handlingComplete true registered stored false true true = false ∧
    gratuitousFossilTransferRequired true true = true := by
  simp [handlingComplete, gratuitousFossilTransferRequired]

example : handlingComplete true true true true true true = true := rfl
example : handlingComplete true true true true true false = false := rfl
example : handlingComplete false true false false false false = false := rfl
example : gratuitousFossilTransferRequired true false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省古生物化石保护条例»
