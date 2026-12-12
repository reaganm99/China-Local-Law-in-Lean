import Std

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民代表大会代表议案处理办法»

/- 原文
第五条　代表议案应当符合下列条件：
（一）由十名以上代表联名向自治区人民代表大会提出；
（二）内容属于自治区人民代表大会及其常务委员会职权范围内的事项；
（三）要求列入自治区人民代表大会及其常务委员会会议议程进行审议的事项。
-/

/- 自治区人大代表议案的提出条件。由十名以上代表联名向自治区人民代表大会提出，内容在职权范围内，且要求列入会议议程审议。 -/
def motionRequirements
    (signers : Nat) (submittedToCongress withinPowers requestsAgenda : Bool) : Prop :=
  10 ≤ signers ∧ submittedToCongress = true ∧ withinPowers = true ∧ requestsAgenda = true

theorem fewerThanTenFailsArticle5 (signers : Nat) (h : signers < 10)
    (submittedToCongress withinPowers requestsAgenda : Bool) :
    ¬ motionRequirements signers submittedToCongress withinPowers requestsAgenda := by
  intro requirements
  exact (Nat.not_le_of_lt h) requirements.1

example : motionRequirements 10 true true true := by
  unfold motionRequirements
  decide
example : ¬ motionRequirements 9 true true true := by
  unfold motionRequirements
  decide

/- 原文
第十一条　代表议案一般在大会会议期间提出。符合议案基本条件，准备成熟的，也可以在大会闭会期间提出。
-/

/- 代表议案的提出时段。一般在会议期间提出。闭会期间也可提出同时符合基本条件且准备成熟的议案。 -/
def motionTiming (inSession meetsBasicRequirements ready : Bool) : Bool :=
  inSession || (meetsBasicRequirements && ready)

theorem recessRequiresReadinessArticle11 (meetsBasicRequirements ready : Bool) :
    motionTiming false meetsBasicRequirements ready = true ↔
      meetsBasicRequirements = true ∧ ready = true := by
  cases meetsBasicRequirements <;> cases ready <;> decide

example : motionTiming false true true = true := by decide
example : motionTiming false true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民代表大会代表议案处理办法»
