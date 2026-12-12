import Std

/- 《北京市规章设定罚款限额规定》 · 1996年9月3日通过，2007年3月30日修正
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c2db92a98
判断拟设定的罚款上限，不判断具体个案处罚。使用金额上限前须检查本规定的适用范围。
-/

namespace LocalLaw.«北京市».«规章罚款限额»

/- 原文 · 第二条
第二条
市人民政府制定的规章，对违反行政管理秩序的行为需要设定罚款的，设定罚款的限额为3万元。但对涉及公共安全、生态环境保护、有限自然资源开发利用以及关系人身健康、生命财产安全方面的违反行政管理秩序的行为，可以设定不超过10万元的罚款。
-/

/-- 是否属于本条列举的特殊事项由外部认定，拟设定的最高金额用元计。 -/
def withinCap (special : Bool) (yuan : Nat) : Prop :=
  yuan ≤ if special then 100000 else 30000

theorem specialOnly (yuan : Nat) :
    (withinCap true yuan ∧ ¬ withinCap false yuan) ↔ 30000 < yuan ∧ yuan ≤ 100000 := by
  simp [withinCap, and_comm]

example : withinCap false 30000 := by simp [withinCap]
example : ¬ withinCap false 30001 := by simp [withinCap]
example : withinCap true 100000 := by simp [withinCap]
example : ¬ withinCap true 100001 := by simp [withinCap]

/- 原文 · 第三条
第三条
市人民政府制定规章时，可以在前条规定的罚款限额内，根据过罚相当的原则，对公民、法人或者其他组织违反行政管理秩序的行为设定不同幅度的罚款。
-/

/-- 两个拟定幅度均合法有序。这里只核对过罚相当原则和第二条的金额上限。 -/
def proposedRanges (proportionate : Prop) (special : Bool) (a b : Nat) : Prop :=
  proportionate ∧ withinCap special a ∧ withinCap special b

theorem largerMaximum (special : Bool) (a b : Nat) :
    proposedRanges True special a b ↔ withinCap special (max a b) := by
  simp [proposedRanges, withinCap]
  omega

example : proposedRanges True false 12000 30000 := by simp [proposedRanges, withinCap]
example : ¬ proposedRanges False true 500 700 := by simp [proposedRanges]
example : ¬ proposedRanges True false 30001 20000 := by simp [proposedRanges, withinCap]

/- 原文 · 第四条
第四条
法律、法规已经设定了罚款，规章需要在其范围内作具体规定的，不适用本规定。
-/

/-- none 只表示第四条排除适用，不表示不受其他限制。 -/
def capCheck (alreadySet specifiesWithin special : Bool) (yuan : Nat) : Option Bool :=
  if alreadySet && specifiesWithin then none
  else some (decide (yuan ≤ if special then 100000 else 30000))

theorem noLocalCapIff (alreadySet specifiesWithin special : Bool) (yuan : Nat) :
    capCheck alreadySet specifiesWithin special yuan = none ↔
      alreadySet = true ∧ specifiesWithin = true := by
  cases alreadySet <;> cases specifiesWithin <;> simp [capCheck]

example : capCheck true true false 60000 = none := by decide
example : capCheck false false false 60000 = some false := by decide
example : capCheck false false true 60000 = some true := by decide

end LocalLaw.«北京市».«规章罚款限额»
