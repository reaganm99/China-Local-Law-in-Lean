import Std

/- 《新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 2c90e5ba6a291d8f016d71d00c1f6265
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71d00c1f6265
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例»

/- 原文
第三条　地区人大工作委员会由主任一人，副主任若干人，秘书长一人，委员11至15人组成。主任、副主任、秘书长和委员由派出机关任免。主任、副主任、秘书长和委员不得担任地方国家行政机关、审判机关、检察机关的职务。
-/

/- 地区人大工作委员会组成人数。主任和秘书长各一人，委员为十一至十五人。副主任人数及任免、兼任规定不纳入此模型。 -/
def compositionCounts (directors secretaries members : Nat) : Prop :=
  directors = 1 ∧ secretaries = 1 ∧ 11 ≤ members ∧ members ≤ 15

theorem memberCountWithinBounds {directors secretaries members : Nat}
    (h : compositionCounts directors secretaries members) : 11 ≤ members ∧ members ≤ 15 :=
  h.2.2

example : compositionCounts 1 1 11 := by unfold compositionCounts; decide
example : compositionCounts 1 1 15 := by unfold compositionCounts; decide
example : ¬ compositionCounts 1 1 16 := by unfold compositionCounts; decide
example : ¬ compositionCounts 2 1 12 := by unfold compositionCounts; decide

/- 原文
第四条　地区人大工作委员会按照民主集中制的原则实行集体领导。地区人大工作委员会会议每季度至少举行一次，由主任召集，主任也可以委托副主任召集。地区人大工作委员会主任、副主任和秘书长组成主任会议，处理委员会的日常工作。重要问题由工作委员会会议讨论决定。
-/

/- 工作委员会季度会议与召集。每季度至少举行一次工作委员会会议，由主任或受主任委托的副主任召集。 -/
inductive Convener where
  | chair
  | deputy (delegated : Bool)
  | other

def authorizedConvener : Convener → Bool
  | .chair => true
  | .deputy delegated => delegated
  | .other => false

def quarterMeetingSatisfied (conveners : List Convener) : Bool :=
  !conveners.isEmpty && conveners.all authorizedConvener

theorem chairAndDelegateShareFrequencyRule (conveners : List Convener) :
    quarterMeetingSatisfied (.chair :: conveners) =
      quarterMeetingSatisfied (.deputy true :: conveners) := by
  rfl

example : quarterMeetingSatisfied [.chair, .deputy true] = true := by decide
example : quarterMeetingSatisfied [.deputy false] = false := by decide
example : quarterMeetingSatisfied [] = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例»
