import Std

/- 《山东省地方政府规章设定罚款限额规定》
山东省人民代表大会常务委员会 · 索引公布日 2017-07-28，施行日 2017-09-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128908b9d4728
-/

namespace LocalLaw.«山东省».«本级».«山东省地方政府规章设定罚款限额规定»

/- 原文
第三条　地方政府规章可以在法律、法规规定的给予罚款处罚的行为、幅度范围内作出具体规定；尚未制定法律、法规的，地方政府规章对违反行政管理秩序的行为设定罚款的限额为十万元。但是，对涉及公共安全、生态环境保护和自然资源开发利用、人身财产安全方面的违反行政管理秩序的行为，设定罚款的限额为二十万元。
-/

/- 地方政府规章所设罚款。已有法律法规时按规定的行为与幅度细化；尚无规定时，特定领域的行政管理秩序违法行为适用二十万元限额，其他同类违法行为适用十万元限额。 -/
def fineWithinArticle3 (governingRange : Option (Nat × Nat))
    (conductCovered violatesAdministrativeOrder inSpecialField : Bool) (yuan : Nat) : Bool :=
  match governingRange with
  | some (minimum, maximum) => conductCovered && decide (minimum ≤ yuan ∧ yuan ≤ maximum)
  | none => violatesAdministrativeOrder && decide (yuan ≤ if inSpecialField then 200000 else 100000)

theorem specialFineBoundary :
    fineWithinArticle3 none false true true 200000 = true ∧
    fineWithinArticle3 none false true true 200001 = false := by decide

example : fineWithinArticle3 none false true false 100000 = true := by decide
example : fineWithinArticle3 none false true false 100001 = false := by decide
example : fineWithinArticle3 (some (1000, 3000)) true true true 3000 = true := by decide
example : fineWithinArticle3 (some (1000, 3000)) false true true 3000 = false := by decide
example : fineWithinArticle3 (some (1000, 3000)) true true true 3001 = false := by decide

/- 原文
第四条　设定罚款应当依据过罚相当原则，在罚款限额内，根据违反行政管理秩序行为的事实、性质、情节以及社会危害程度，对公民、法人和其他组织违反行政管理秩序的行为设定不同幅度的罚款。
-/

/- 罚款幅度设定的审查条件。审查是否遵循过罚相当、是否在限额内、是否依事实、性质、情节和社会危害程度为相关主体设定不同罚款幅度。 -/
def fineRangeMeetsArticle4 (proportionate considersFacts considersNature considersCircumstances
    considersSocialHarm differentiated : Bool) (upper cap : Nat) : Bool :=
  proportionate && considersFacts && considersNature && considersCircumstances &&
    considersSocialHarm && differentiated && decide (upper ≤ cap)

theorem rangeRequiresApplicableCap (upper cap : Nat)
    (accepted : fineRangeMeetsArticle4 true true true true true true upper cap = true) :
    upper ≤ cap := by
  simpa [fineRangeMeetsArticle4] using accepted

example : fineRangeMeetsArticle4 true true true true true true 100000 100000 = true := by decide
example : fineRangeMeetsArticle4 true true true true true true 100001 100000 = false := by decide
example : fineRangeMeetsArticle4 true true true true false true 90000 100000 = false := by decide

end LocalLaw.«山东省».«本级».«山东省地方政府规章设定罚款限额规定»
