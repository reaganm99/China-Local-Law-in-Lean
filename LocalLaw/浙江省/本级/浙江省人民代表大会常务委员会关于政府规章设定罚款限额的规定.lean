import Std

/- 《浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定》
浙江省人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2021-09-30
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c03f327b2a
-/

namespace LocalLaw.«浙江省».«本级».«浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定»

/- 原文
第三条　对违反行政管理秩序的行为可以设定处以三万元以下的罚款。但对直接关系人身健康、生命财产安全以及直接涉及公共安全、生态环境保护、有限自然资源开发利用方面的违反行政管理秩序的行为，可以设定处以十万元以下的罚款。
-/

/- 政府规章设定罚款的金额上限。违反行政管理秩序行为的一般上限为三万元，直接关系或涉及条列事项的上限为十万元 -/
def specifiedFineInterest
    (personalHealth lifeOrProperty publicSafety environment limitedResources : Bool) : Bool :=
  personalHealth || lifeOrProperty || publicSafety || environment || limitedResources

def fineWithinCap (orderViolation specifiedInterest : Bool) (amount : Nat) : Prop :=
  orderViolation = true ∧ amount ≤ (if specifiedInterest then 100000 else 30000)

theorem fineCapByCategory (amount : Nat) :
    (fineWithinCap true true amount ↔ amount ≤ 100000) ∧
    (fineWithinCap true false amount ↔ amount ≤ 30000) := by
  simp [fineWithinCap]

example : fineWithinCap true (specifiedFineInterest false false false true false) 100000 := by
  unfold fineWithinCap
  decide
example : ¬ fineWithinCap true (specifiedFineInterest false false false false false) 30001 := by
  unfold fineWithinCap
  decide
example : ¬ fineWithinCap false true 1 := by
  unfold fineWithinCap
  decide

/- 原文
第四条　省人民政府、设区的市人民政府制定规章时，应当在规定的罚款限额内，遵循过罚相当原则，根据违法行为性质和社会危害程度等因素，设定合理的罚款幅度。
-/

/- 政府制定规章时设定罚款幅度。以罚款幅度的上端核查限额，并将过罚相当、违法行为性质、社会危害程度和幅度合理性作为独立判断输入 -/
def acceptableFineRange (upper cap : Nat)
    (proportionate natureConsidered harmConsidered reasonable : Bool) : Prop :=
  upper ≤ cap ∧ proportionate = true ∧ natureConsidered = true ∧
    harmConsidered = true ∧ reasonable = true

theorem excessiveFineRangeFails (upper cap : Nat)
    (proportionate natureConsidered harmConsidered reasonable : Bool)
    (excess : cap < upper) :
    ¬ acceptableFineRange upper cap proportionate natureConsidered harmConsidered reasonable :=
  fun compliance => (Nat.not_le_of_lt excess) compliance.1

example : acceptableFineRange 30000 30000 true true true true := by
  unfold acceptableFineRange
  decide
example : ¬ acceptableFineRange 30001 30000 true true true true := by
  unfold acceptableFineRange
  decide
example : ¬ acceptableFineRange 10000 30000 true true false true := by
  unfold acceptableFineRange
  decide

end LocalLaw.«浙江省».«本级».«浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定»
