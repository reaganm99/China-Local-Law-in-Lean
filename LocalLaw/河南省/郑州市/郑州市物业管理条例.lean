import Std

/- 《郑州市物业管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2021-09-02，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市物业管理条例»

/- 原文
第四条　发挥党组织的战斗堡垒作用，构建基层党建引领社区治理下的物业管理体系，建立居（村）民委员会、业主委员会、物业服务人协调运行机制，充分调动居民参与积极性，形成社区治理合力。
-/

/- 基层党建引领的物业管理。建立居（村）民委员会、业主委员会和物业服务人协调运行机制，并促进居民参与。 -/
def communityPropertyGovernance
    (partyLeadership residentsCommittee ownersCommittee serviceProvider encouragesParticipation : Bool) :
    Bool :=
  partyLeadership && residentsCommittee && ownersCommittee &&
    serviceProvider && encouragesParticipation

theorem coordinationRequiresPropertyServiceProvider
    (partyLeadership residentsCommittee ownersCommittee encouragesParticipation : Bool) :
    communityPropertyGovernance partyLeadership residentsCommittee ownersCommittee
      false encouragesParticipation = false := by
  simp [communityPropertyGovernance]

example : communityPropertyGovernance true true true true true = true := by decide
example : communityPropertyGovernance true true true true false = false := by decide

/- 原文
第十一条　业主依照法律、法规规定以及管理规约、物业服务合同约定行使权利，承担义务，不得以放弃权利为由不履行义务。
业主转让建筑物内住宅、经营性用房，其对共有部分享有的共有和共同管理的权利一并转让。
-/

/- 业主义务及转让住宅或经营性用房。放弃权利不能免除应履行的义务；转让建筑物内住宅或经营性用房时，共有与共同管理权一并转让。 -/
def ownerMustPerform (dutyApplies : Bool) (_rightsWaived : Bool) : Prop :=
  dutyApplies = true

inductive PremisesTransfer where
  | dwelling
  | businessSpace
  | other

def jointRightsTransferRequired : PremisesTransfer → Bool
  | .dwelling | .businessSpace => true
  | .other => false

theorem waiverDoesNotDischargeDuty (dutyApplies : Bool) :
    ownerMustPerform dutyApplies true ↔ ownerMustPerform dutyApplies false := by
  rfl

example : ownerMustPerform true true := by
  unfold ownerMustPerform
  decide
example : ¬ ownerMustPerform false true := by
  unfold ownerMustPerform
  decide
example : jointRightsTransferRequired .businessSpace = true := by decide
example : jointRightsTransferRequired .other = false := by decide

/- 原文
第六十三条　物业服务人应当配备必要的防汛、防火、防疫等应急救援物资和设施设备，在抢险救灾、疫情防控等公共突发事件应对期间，及时采取措施，会同业主委员会积极组织开展自救和互助，维护生产生活秩序。
-/

/- 公共突发事件应对期间的物业组织职责。物业服务人及时采取措施，会同业主委员会组织自救互助并维护生产生活秩序。 -/
def propertyEmergencyOrganizationComplies
    (responseUnderway timelyAction jointAction organizedSelfHelp organizedMutualAid
      maintainedOrder : Bool) : Bool :=
  !responseUnderway ||
    (timelyAction && jointAction && organizedSelfHelp && organizedMutualAid && maintainedOrder)

theorem responseRequiresOwnersCommitteeCooperation
    (timelyAction organizedSelfHelp organizedMutualAid maintainedOrder : Bool) :
    propertyEmergencyOrganizationComplies true timelyAction false organizedSelfHelp
      organizedMutualAid maintainedOrder = false := by
  simp [propertyEmergencyOrganizationComplies]

example : propertyEmergencyOrganizationComplies true true true true true true = true := by decide
example : propertyEmergencyOrganizationComplies true false true true true true = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市物业管理条例»
