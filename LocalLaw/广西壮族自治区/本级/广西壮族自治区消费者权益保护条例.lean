import Std

/- 《广西壮族自治区消费者权益保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-07-25
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区消费者权益保护条例»

/- 原文
第四十七条　本自治区制定有关消费者权益的地方性法规、政府规章和地方标准，应当听取消费者和消费者权益保护委员会等组织的意见。
各级人民政府及有关行政部门制定供水、供电、供气、电信、电视、交通、医疗、教育、物业管理等涉及消费者权益的重大政策时，应当通过召开座谈会、听证会等形式听取消费者权益保护委员会、其他消费者组织和消费者代表的意见。出席座谈会、听证会的消费者代表人数不得少于参加会议总人数的二分之一。
-/

/- 第二款消费者代表人数。制定涉及消费者权益的重大政策时，座谈会、听证会的消费者代表人数不得少于总人数的一半。 -/
def consumerRepresentationMinimum (representatives attendees : Nat) : Prop :=
  attendees ≤ 2 * representatives

theorem consumerRepresentationAtExactHalf (representatives : Nat) :
    consumerRepresentationMinimum representatives (2 * representatives) := by
  exact Nat.le_refl _

example : consumerRepresentationMinimum 5 9 := by
  unfold consumerRepresentationMinimum
  decide
example : ¬ consumerRepresentationMinimum 4 9 := by
  unfold consumerRepresentationMinimum
  decide

/- 原文
第五十六条　各级人民法院、行政部门、消费者权益保护委员会应当建立消费者权益纠纷联合调解机制。
行政部门、消费者权益保护委员会主持达成的调解协议，双方当事人认为有必要的，可以自调解协议生效之日起三十日内共同向人民法院申请司法确认。
经人民法院确认调解协议有效的，一方当事人不履行或者不适当履行的，另一方当事人可以向人民法院申请执行。
-/

/- 第二款司法确认申请。由行政部门或消费者权益保护委员会主持达成的调解协议，双方认为必要时可在协议生效后三十日内共同申请司法确认。 -/
inductive MediationHost where
  | administrativeDepartment
  | consumerProtectionCommittee
  | other

def coveredMediationHost : MediationHost → Bool
  | .administrativeDepartment | .consumerProtectionCommittee => true
  | .other => false

def jointConfirmationAvailable (host : MediationHost)
    (bothConsiderNecessary jointApplication : Bool) (daysSinceEffective : Nat) : Bool :=
  coveredMediationHost host && bothConsiderNecessary && jointApplication &&
    decide (daysSinceEffective ≤ 30)

theorem jointConfirmationOnDayThirty (host : MediationHost)
    (covered : coveredMediationHost host = true) :
    jointConfirmationAvailable host true true 30 = true := by
  simp [jointConfirmationAvailable, covered]

example : jointConfirmationAvailable .consumerProtectionCommittee true true 30 = true := by decide
example : jointConfirmationAvailable .administrativeDepartment true true 31 = false := by decide
example : jointConfirmationAvailable .administrativeDepartment true false 20 = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区消费者权益保护条例»
