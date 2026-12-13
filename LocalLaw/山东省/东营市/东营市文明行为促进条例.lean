import Std

/- 《东营市文明行为促进条例》
东营市人民代表大会常务委员会 · 索引公布日 2024-01-23，施行日 2024-01-23
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
-/

namespace LocalLaw.«山东省».«东营市».«东营市文明行为促进条例»

/- 原文
第三十四条　市场监督管理、物价、商务、旅游等主管部门应当各负其责，加强工作协调配合，加强合法、诚信经营宣传，依法高效处理纠纷，制止不文明经营行为，依法查处欺诈消费者等违法经营行为。
-/

/- 违法经营行为查处。相关主管部门依其职责依法查处欺诈消费者等违法经营行为 -/
def unlawfulBusinessEnforcementRequired (withinDepartmentRemit consumerFraud
    otherUnlawfulBusinessConduct : Bool) : Prop :=
  withinDepartmentRemit = true ∧
    (consumerFraud = true ∨ otherUnlawfulBusinessConduct = true)

theorem consumerFraudWithinRemitRequiresEnforcement (withinDepartmentRemit
    otherUnlawfulBusinessConduct : Bool) (hRemit : withinDepartmentRemit = true) :
    unlawfulBusinessEnforcementRequired withinDepartmentRemit true
      otherUnlawfulBusinessConduct :=
  ⟨hRemit, Or.inl rfl⟩

example : unlawfulBusinessEnforcementRequired true true false :=
  consumerFraudWithinRemitRequiresEnforcement true false rfl

example : ¬ unlawfulBusinessEnforcementRequired false true false := by
  unfold unlawfulBusinessEnforcementRequired
  decide

/- 原文
第三十七条　公共场所排队区域根据需要合理设置“一米线”等文明引导标识。
机场、火车站、汽车站、客运码头、医疗机构、大型商场等公共场所和女职工人数较多的用人单位，应当按照规定配置母婴室。
-/

/- 公共场所排队引导及母婴室配置。公共场所排队区域按需要设置文明引导标识，条文涵盖的公共场所及女职工人数较多的用人单位按规定配置母婴室 -/
def queueGuidanceRequired (publicQueueArea guidanceNeeded : Bool) : Prop :=
  publicQueueArea = true ∧ guidanceNeeded = true

def nursingRoomRequired (coveredPublicVenue employerWithManyWomenEmployees : Bool) : Prop :=
  coveredPublicVenue = true ∨ employerWithManyWomenEmployees = true

theorem coveredVenueWithQueueGuidanceNeedHasBothDuties
    (publicQueueArea guidanceNeeded employerWithManyWomenEmployees : Bool)
    (hQueue : publicQueueArea = true) (hNeed : guidanceNeeded = true) :
    queueGuidanceRequired publicQueueArea guidanceNeeded ∧
      nursingRoomRequired true employerWithManyWomenEmployees :=
  ⟨⟨hQueue, hNeed⟩, Or.inl rfl⟩

example : queueGuidanceRequired true true ∧ nursingRoomRequired true false :=
  coveredVenueWithQueueGuidanceNeedHasBothDuties true true false rfl rfl

example : ¬ queueGuidanceRequired true false := by
  unfold queueGuidanceRequired
  decide

example : nursingRoomRequired false true := by
  unfold nursingRoomRequired
  decide

end LocalLaw.«山东省».«东营市».«东营市文明行为促进条例»


/- 《东营市文明行为促进条例》
东营市人民代表大会常务委员会 · 索引公布日 2024-01-23，施行日 2024-01-23
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
-/

namespace LocalLaw.«山东省».«东营市».«东营市文明行为促进条例».Extra30

/- 原文
第三十条　公安机关应当依法制止和查处违反社会治安管理、网络安全、扰乱公共秩序的不文明行为和违法行为。
-/

/- 全文。公安机关依法制止和查处涉及治安、网络安全或公共秩序的列举行为。 -/
def policeCivicEnforcement30 (police lawfulAuthority publicSecurityViolation networkSecurityViolation disruptsPublicOrder : Bool) : Bool := police && lawfulAuthority && (publicSecurityViolation || networkSecurityViolation || disruptsPublicOrder)
theorem policeCivicEnforcement30Positive : policeCivicEnforcement30 true true false false true = true := rfl
example : policeCivicEnforcement30 true true false false true = true := rfl
example : policeCivicEnforcement30 false true true false true = false := rfl

end LocalLaw.«山东省».«东营市».«东营市文明行为促进条例».Extra30
