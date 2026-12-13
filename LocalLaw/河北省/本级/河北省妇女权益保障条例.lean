import Std

/- 《河北省妇女权益保障条例》
河北省人民代表大会常务委员会 · 索引公布日 2017-07-28，施行日 2017-09-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
-/

namespace LocalLaw.«河北省».«本级».«河北省妇女权益保障条例»

/- 原文
第十一条　地方各级人民代表大会在换届选举时，妇女代表候选人的比例一般不低于候选人总数的百分之二十五，并采取措施逐步提高妇女代表的比例。
地方各级人民代表大会常务委员会组成人员中应当有适当数量的女性成员。
村民委员会、居民委员会成员中应当有适当数量的女性成员。
村民代表会议、居民代表会议中妇女代表应当占会议组成人员的三分之一以上。
-/

/- 村民代表会议、居民代表会议的妇女代表比例。以妇女代表数的三倍与会议组成人员总数比较，等于三分之一即达标 -/
def meetingRepresentationMet (women members : Nat) : Prop := members ≤ 3 * women

theorem meetingRepresentationAtThird {women members : Nat}
    (h : members = 3 * women) : meetingRepresentationMet women members := by
  unfold meetingRepresentationMet
  omega

example : meetingRepresentationMet 4 12 := by unfold meetingRepresentationMet; decide
example : ¬ meetingRepresentationMet 4 13 := by unfold meetingRepresentationMet; decide

/- 原文
第二十条　用人单位应当根据女职工生理特点和所从事职业的特点,建立健全女职工劳动保护和安全生产制度,改善劳动条件,防止职业危害,为女职工提供符合安全和职业卫生要求的工作场所和条件。
女职工在孕期、产期、哺乳期内，劳动(聘用)合同期满或者约定的终止条件出现时，用人单位应当将劳动(聘用)合同延续至孕期、产期、哺乳期期满为止。女职工要求终止的除外。
对于在经期、孕期、产期、哺乳期的女职工，不得安排不适合其从事的工作和劳动。
-/

/- 孕期、产期、哺乳期劳动或聘用合同延续。保护期内发生合同期满或约定终止条件时，除女职工要求终止外，用人单位应延续至保护期满 -/
def contractExtensionRequired
    (inProtectedPeriod termExpired agreedCondition employeeRequestsTermination : Bool) : Bool :=
  inProtectedPeriod && (termExpired || agreedCondition) && !employeeRequestsTermination

theorem employeeRequestExceptsExtension (inProtectedPeriod termExpired agreedCondition : Bool) :
    contractExtensionRequired inProtectedPeriod termExpired agreedCondition true = false := by
  simp [contractExtensionRequired]

example : contractExtensionRequired true false true false = true := by decide
example : contractExtensionRequired true true false true = false := by decide
example : contractExtensionRequired false true false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省妇女权益保障条例»
