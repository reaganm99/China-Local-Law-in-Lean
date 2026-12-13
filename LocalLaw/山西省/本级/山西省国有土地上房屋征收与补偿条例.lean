import Std

/- 《山西省国有土地上房屋征收与补偿条例》
山西省人民代表大会常务委员会 · 索引公布日 2015-09-24
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
-/

namespace LocalLaw.«山西省».«本级».«山西省国有土地上房屋征收与补偿条例»

/- 原文
第十七条　设区的市、县（市、区）人民政府在作出房屋征收决定后，应当对被征收人给予以下补偿：
（一）被征收房屋价值的补偿；
（二）因征收房屋造成搬迁的补偿；
（三）因征收房屋造成临时安置的补偿；
（四）因征收房屋造成的停产停业损失的补偿。
对被征收房屋价值的补偿，不得低于房屋征收决定公告之日与被征收房屋的区位、用途、权属性质、规模、建筑结构等类似房地产的市场价格。
-/

/- 被征收房屋价值补偿下限。征收决定作出后，房屋价值补偿不得低于公告当日类似房地产的市场价格。 -/
def valueCompensationFloor (decisionMade : Bool) (compensation comparableMarketPrice : Nat) : Prop :=
  decisionMade = true → comparableMarketPrice ≤ compensation

theorem belowMarketFailsAfterDecision {compensation market : Nat} (h : compensation < market) :
    ¬ valueCompensationFloor true compensation market :=
  fun compliant => Nat.not_le_of_lt h (compliant rfl)

example : valueCompensationFloor true 100 100 := by
  unfold valueCompensationFloor
  decide

example : ¬ valueCompensationFloor true 99 100 := by
  unfold valueCompensationFloor
  decide

/- 原文
第二十二条　被征收人在等待期房安置过渡期间，房屋征收部门应当支付其自搬迁之月起至用于产权调换房屋交付后六个月内的临时安置补助费。非因被征收人原因延长过渡期限的，还应当自逾期之月起按照设区的市、县（市、区）人民政府公布标准的二倍支付临时安置补助费，并逐年按照一定比例递增，但是因自然灾害等不可抗力因素延长过渡期限的除外。
-/

/- 期房安置逾期补助。从逾期之月起，非因被征收人原因且非不可抗力延长时，适用二倍起算标准，并逐年按一定比例递增。模型仅计算逾期起算月的档位。 -/
def overdueDoubleRate (overdue claimantCaused forceMajeure : Bool) : Bool :=
  overdue && !claimantCaused && !forceMajeure

def initialOverdueAllowance (standard : Nat) (overdue claimantCaused forceMajeure : Bool) : Nat :=
  if overdueDoubleRate overdue claimantCaused forceMajeure then 2 * standard else standard

theorem forceMajeureExcludesDoubleRate (standard : Nat) :
    initialOverdueAllowance standard true false true = standard := rfl

example : initialOverdueAllowance 100 true false false = 200 := rfl

example : initialOverdueAllowance 100 true true false = 100 := rfl

end LocalLaw.«山西省».«本级».«山西省国有土地上房屋征收与补偿条例»
