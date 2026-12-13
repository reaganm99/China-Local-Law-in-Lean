import Std

/- 《辽宁省计量监督条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-04-01，施行日 2020-04-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省计量监督条例»

/- 原文
第二十五条　现场计量交易的商品，应当明示计量操作过程和计量器具显示的示值，对方有异议的，应当重新操作并显示其示值。
-/

/- 现场计量交易的明示及异议处理。明示计量操作过程和器具示值。对方有异议时还须重新操作并显示示值。 -/
def onsiteDisclosure (processShown readingShown disputed repeated newReadingShown : Bool) : Bool :=
  processShown && readingShown && (!disputed || (repeated && newReadingShown))

theorem objectionRequiresRedisplay (processShown readingShown repeated : Bool) :
    onsiteDisclosure processShown readingShown true repeated false = false := by
  cases processShown <;> cases readingShown <;> cases repeated <;> decide

example : onsiteDisclosure true true false false false = true := rfl
example : onsiteDisclosure true true true true false = false := rfl

/- 原文
第三十一条　计量纠纷的调解或者仲裁，须从当事人知道或者应当知道其合法权益受损害之日起，在计量器具检定周期内提出。
-/

/- 计量纠纷申请的期间。从知道或者应当知道权益受损害时起，在器具检定周期内提出调解或仲裁。 -/
def applicationInPeriod (knowledgeElapsed verificationPeriod : Nat) : Prop :=
  knowledgeElapsed ≤ verificationPeriod

theorem applicationAtPeriodLimit (verificationPeriod : Nat) :
    applicationInPeriod verificationPeriod verificationPeriod := Nat.le_refl _

example : applicationInPeriod 5 30 := by unfold applicationInPeriod; decide
example : ¬ applicationInPeriod 31 30 := by unfold applicationInPeriod; decide

end LocalLaw.«辽宁省».«本级».«辽宁省计量监督条例»
