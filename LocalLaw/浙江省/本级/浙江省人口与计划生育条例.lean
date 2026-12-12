import Std

/- 《浙江省人口与计划生育条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2021-11-25
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
-/

namespace LocalLaw.«浙江省».«本级».«浙江省人口与计划生育条例»

/- 原文
第二十七条　独生子女父母奖励费由夫妻双方所在单位各发百分之五十。夫妻一方是农村居民或者夫妻一方亡故的，独生子女父母奖励费由另一方所在单位全数发给。
-/

/- 独生子女父母奖励费发放份额。通常各单位发放一半，一方为农村居民或亡故时由另一方单位全额发放 -/
def otherEmployerShare (oneIsRural oneIsDeceased : Bool) : Nat :=
  if oneIsRural || oneIsDeceased then 100 else 50

theorem otherEmployerPaysFull (rural deceased : Bool)
    (exception : rural = true ∨ deceased = true) :
    otherEmployerShare rural deceased = 100 := by
  rcases exception with h | h
  · simp [otherEmployerShare, h]
  · simp [otherEmployerShare, h]

example : otherEmployerShare true false = 100 := by decide
example : otherEmployerShare false true = 100 := by decide
example : otherEmployerShare false false = 50 := by decide

/- 原文
第二十九条　农村居民持有《独生子女父母光荣证》的，在审批宅基地、村级集体经济收益分红等利益分配时，独生子女按照两人计算。农村承包土地和山林等，在同等条件下，优先照顾独生子女家庭。出台乡村振兴相关政策时应当将生活困难的独生子女户和女儿户作为重点对象。
-/

/- 宅基地等利益分配中的独生子女计数。在相关利益分配场景，持证农村居民的独生子女按两人计，模型给出本款双倍计数的适用条件 -/
def doubleCountOnlyChild (ruralResident holdsCertificate : Bool) : Bool :=
  ruralResident && holdsCertificate

theorem certificateAloneDoesNotDoubleCount (ruralResident : Bool)
    (notRural : ruralResident = false) :
    doubleCountOnlyChild ruralResident true = false := by
  simp [doubleCountOnlyChild, notRural]

example : doubleCountOnlyChild true true = true := by decide
example : doubleCountOnlyChild true false = false := by decide
example : doubleCountOnlyChild false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省人口与计划生育条例»
