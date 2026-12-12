import Std

/- 《山西省规章设定罚款限额规定》
山西省人民代表大会常务委员会 · 索引公布日 2021-07-29，施行日 2021-07-29
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfe9e4b97431f
-/

namespace LocalLaw.«山西省».«本级».«山西省规章设定罚款限额规定»

/- 原文
第二条　对违反行政管理秩序的行为，尚未制定法律、行政法规和地方性法规,山西省人民政府、设区的市人民政府制定规章需要设定罚款的，适用本规定。
对违反行政管理秩序的行为，法律、行政法规和地方性法规已经作出罚款规定，规章需要作具体规定的，应当在法律、行政法规和地方性法规规定的罚款幅度范围内作出规定。
-/

/- 上位规范已规定罚款时地方政府规章细化罚款。地方政府规章作具体规定时，罚款幅度须处于上位规范规定的范围内。 -/
def fineRangeWithin (higherLow higherHigh ruleLow ruleHigh : Nat) : Prop :=
  higherLow ≤ ruleLow ∧ ruleLow ≤ ruleHigh ∧ ruleHigh ≤ higherHigh

theorem specificRangeWithinHigherRange {higherLow higherHigh ruleLow ruleHigh : Nat}
    (h : fineRangeWithin higherLow higherHigh ruleLow ruleHigh) :
    higherLow ≤ ruleHigh ∧ ruleLow ≤ higherHigh :=
  ⟨Nat.le_trans h.1 h.2.1, Nat.le_trans h.2.1 h.2.2⟩

example : fineRangeWithin 500 5000 1000 4000 := by unfold fineRangeWithin; decide
example : ¬ fineRangeWithin 500 5000 1000 5001 := by unfold fineRangeWithin; decide

/- 原文
第三条　规章对公民、法人和其他组织非经营活动中违反行政管理秩序的行为设定罚款，对公民不得超过二千元，对法人和其他组织不得超过一万元。
规章对公民、法人和其他组织经营活动中违反行政管理秩序的行为设定罚款，不得超过五万元，但是对涉及矿山企业安全生产、公共安全、生态环境保护、有限自然资源开发利用以及直接关系公民人身健康、生命财产安全方面违反行政管理秩序的行为，可以设定不得超过二十万元的罚款。
-/

/- 地方政府规章对经营和非经营活动设定罚款的限额。非经营活动按主体区分二千元和一万元，经营活动通常五万元，对条文列举领域可至二十万元。 -/
def fineCap (business citizen listedField : Bool) : Nat :=
  if business then
    if listedField then 200000 else 50000
  else
    if citizen then 2000 else 10000

theorem listedFieldRaisesBusinessCap (citizen : Bool) :
    fineCap true citizen false < fineCap true citizen true := by cases citizen <;> decide

example : 200000 ≤ fineCap true false true := by decide
example : ¬ 2001 ≤ fineCap false true true := by decide
example : fineCap false false false = 10000 := by decide

/- 原文
第四条　对违反行政管理秩序的同一行为，设区的市人民政府制定的规章设定的罚款数额，不得超过省人民政府制定的规章设定的罚款数额。
-/

/- 省政府与设区的市政府规章均就同一行为设定罚款。设区的市政府规章所定数额不得超过省政府规章所定数额。 -/
def cityFineWithinProvince (provinceFine cityFine : Nat) : Prop :=
  cityFine ≤ provinceFine

theorem cityMaySetEqualAmount (provinceFine : Nat) :
    cityFineWithinProvince provinceFine provinceFine := Nat.le_refl _

example : cityFineWithinProvince 5000 5000 := by unfold cityFineWithinProvince; decide
example : ¬ cityFineWithinProvince 5000 5001 := by unfold cityFineWithinProvince; decide

end LocalLaw.«山西省».«本级».«山西省规章设定罚款限额规定»
