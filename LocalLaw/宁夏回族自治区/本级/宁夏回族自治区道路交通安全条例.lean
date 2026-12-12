import Std

/- 《宁夏回族自治区道路交通安全条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2022-11-04，施行日 2022-11-04
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区道路交通安全条例»

/- 原文
第十八条　申请非机动车登记，应当提交车辆所有人身份证明和车辆来历证明。申请残疾人机动轮椅车登记的，还应当提交县级以上医院或者残疾人联合会出具的下肢残疾证明。
残疾人机动轮椅车只可过户给符合规定条件的残疾人。
-/

/- 非机动车登记申请材料。非机动车登记需提供车辆所有人身份证明和车辆来历证明。残疾人机动轮椅车还需县级以上医院或者残疾人联合会出具的下肢残疾证明。 -/
def nonMotorRegistrationPapers
    (ownerId vehicleOrigin poweredWheelchair hospitalProof federationProof : Bool) : Bool :=
  ownerId && vehicleOrigin && (!poweredWheelchair || hospitalProof || federationProof)

theorem wheelchairRequiresDisabilityProof (ownerId vehicleOrigin : Bool) :
    nonMotorRegistrationPapers ownerId vehicleOrigin true false false = false := by
  cases ownerId <;> cases vehicleOrigin <;> rfl

example : nonMotorRegistrationPapers true true true false true = true := rfl
example : nonMotorRegistrationPapers true true true false false = false := rfl
example : nonMotorRegistrationPapers true true false false false = true := rfl

/- 原文
第二十条　申领机动车驾驶证的，申请人应当提供真实、合法、有效的证明、凭证。机动车驾驶证记载的机动车驾驶人信息发生变化、机动车驾驶证损毁无法辨认的，应当在三十日内到机动车驾驶证核发地公安机关交通管理部门办理换证手续；驾驶人联系方式发生变化的，应当及时告知驾驶证核发地的公安机关交通管理部门或者农业农村主管部门。
-/

/- 机动车驾驶证换证手续。驾驶证记载的驾驶人信息发生变化或者证件损毁无法辨认时，应在三十日内到核发地公安机关交通管理部门办理换证。 -/
def replacementProcedureSatisfied
    (recordChanged unreadableDamage atIssuingAuthority : Bool) (elapsedDays : Nat) : Bool :=
  !(recordChanged || unreadableDamage) ||
    (atIssuingAuthority && decide (elapsedDays ≤ 30))

theorem replacementAfterDeadlineFails
    (recordChanged unreadableDamage atIssuingAuthority : Bool) (elapsedDays : Nat)
    (trigger : (recordChanged || unreadableDamage) = true) (late : 30 < elapsedDays) :
    replacementProcedureSatisfied recordChanged unreadableDamage atIssuingAuthority
      elapsedDays = false := by
  simp [replacementProcedureSatisfied, trigger, Nat.not_le_of_lt late]

example : replacementProcedureSatisfied true false true 30 = true := rfl
example : replacementProcedureSatisfied false true true 31 = false := rfl
example : replacementProcedureSatisfied true false false 1 = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区道路交通安全条例»
