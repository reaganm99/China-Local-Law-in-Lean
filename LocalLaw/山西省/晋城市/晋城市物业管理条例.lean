import Std

/- 《晋城市物业管理条例》
晋城市人民代表大会常务委员会 · 索引公布日 2022-12-13，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市物业管理条例»

/- 原文
第十三条　业主委员会委员及候补委员的候选人通过下列方式产生：
（一）社区（村）党组织推荐；
（二）居（村）民委员会推荐；
（三）业主自荐或者联名推荐。
业主大会筹备组应当从前款规定方式推荐的人选中确定正式候选人名单，报街道办事处、乡（镇）人民政府审核。
鼓励和支持业主中的党员、人大代表、政协委员、公职人员、网格员、楼栋长积极参选业主委员会委员、候补委员。
-/

/- 正式候选人名单来源及审核。核对推荐方式及名单是否报审核。 -/
def candidateProcess (party community selfNomination joint submitted : Bool) : Bool :=
  (party || community || selfNomination || joint) && submitted

theorem selfNominationWithSubmission (party community joint : Bool) :
    candidateProcess party community true joint true = true := by
  simp [candidateProcess]

example : candidateProcess false false false true true = true := by decide
example : candidateProcess true false false false false = false := by decide

/- 原文
第十六条　业主委员会由业主大会选举产生，履行业主大会赋予的职责，执行业主大会决定的事项，接受业主的监督。
业主委员会委员人数为五至十五人的单数，任期为三至五年，具体由业主大会决定，任期届满自行终止，可以连选连任。
-/

/- 委员人数及任期。委员人数须为五至十五的单数，任期须为三至五年。 -/
def committeeLimits (members years : Nat) : Bool :=
  decide (5 ≤ members ∧ members ≤ 15 ∧ members % 2 = 1 ∧ 3 ≤ years ∧ years ≤ 5)

theorem evenMembershipFails (members years : Nat) (even : members % 2 = 0) :
    committeeLimits members years = false := by
  simp [committeeLimits, even]

example : committeeLimits 15 5 = true := by decide
example : committeeLimits 11 6 = false := by decide
example : committeeLimits 14 3 = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市物业管理条例»
