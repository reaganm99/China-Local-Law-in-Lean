import Std

/- 《泰州市电力保护条例》
泰州市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2025-10-10
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市电力保护条例»

/- 原文
第二十二条　对征收的房屋拆除前，房屋征收部门应当事先书面告知供电企业，由供电企业负责拆除用电计量装置等电力设施。
-/

/- 征收房屋拆除前的书面告知。在征收房屋拆除场景中，房屋征收部门须在拆除前以书面形式告知供电企业。 -/
def satisfiesPreDemolitionNotice
    (written deliveredToPowerSupplier deliveredBeforeDemolition : Bool) : Bool :=
  written && deliveredToPowerSupplier && deliveredBeforeDemolition

theorem oralNoticeBeforeDemolitionIsInsufficient :
    satisfiesPreDemolitionNotice false true true = false := rfl

example : satisfiesPreDemolitionNotice true true true = true := rfl
example : satisfiesPreDemolitionNotice true true false = false := rfl
example : satisfiesPreDemolitionNotice true false true = false := rfl

/- 原文
第三十九条　本条例规定由电力行政管理部门实施的行政处罚，电力行政管理部门可以依法书面委托符合法定条件的组织实施。
-/

/- 电力行政管理部门书面委托实施行政处罚。本条例规定由电力行政管理部门实施的处罚，该部门可依法书面委托符合法定条件的组织实施。 -/
def mayDelegatePowerAdministrativePenalty
    (assignedByOrdinance lawful written recipientEligible : Bool) : Bool :=
  assignedByOrdinance && lawful && written && recipientEligible

theorem eligibleOrganizationStillRequiresWrittenDelegation :
    mayDelegatePowerAdministrativePenalty true true false true = false := rfl

example : mayDelegatePowerAdministrativePenalty true true true true = true := rfl
example : mayDelegatePowerAdministrativePenalty true true true false = false := rfl
example : mayDelegatePowerAdministrativePenalty false true true true = false := rfl

end LocalLaw.«江苏省».«泰州市».«泰州市电力保护条例»
