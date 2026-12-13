import Std

/- 《郑州市城市公有房屋管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2025-11-04，施行日 2025-11-04
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市城市公有房屋管理条例»

/- 原文
第三条　公有房屋所有权和使用权受国家法律保护，任何单位和个人不得侵犯。
-/

/- 公有房屋所有权和使用权的保护。任何单位和个人均不得侵犯公有房屋所有权和使用权。 -/
def publicHousingRightsRespected (ownershipInfringed useInfringed : Bool) : Bool :=
  !(ownershipInfringed || useInfringed)

theorem publicHousingRightsRespected_rule : publicHousingRightsRespected false true = false := by
  decide

example : publicHousingRightsRespected false false = true := by decide
example : publicHousingRightsRespected true false = false := by decide

/- 原文
第三十条　出售已出租的公有房屋，在同等条件下，承租人有优先购买权。
公有房屋以出售等方式转让给承租人以外的其他人时，原产权人出租房屋的权利和义务应随之转移给新产权人。
-/

/- 出租公有房屋的出售和向承租人以外主体的转让。出售已出租房屋且条件相同时，承租人优先购买。通过出售等方式向承租人以外的人转让时，出租权利义务随之转移。 -/
def tenantPurchasePriority (leased sold equalTerms : Bool) : Bool :=
  leased && sold && equalTerms

def leaseRightsAndDutiesTransfer (leased transferred recipientIsTenant : Bool) : Bool :=
  leased && transferred && !recipientIsTenant

theorem nonSaleTransferCarriesLease :
    tenantPurchasePriority true false true = false ∧ leaseRightsAndDutiesTransfer true true false = true := by
  decide

example : tenantPurchasePriority true true true = true := by decide
example : tenantPurchasePriority true true false = false := by decide
example : leaseRightsAndDutiesTransfer true true true = false := by decide

/- 原文
第三十九条　公有房屋所有权人应对公有房屋定期进行检查，做好修缮和养护工作，确保公有房屋安全和正常使用。
-/

/- 公有房屋所有权人的检查、修缮及养护职责。所有权人应定期检查，做好修缮和养护，确保安全与正常使用。 -/
def publicHousingOwnerDuties (regularInspection repair upkeep safe normalUse : Bool) : Bool :=
  regularInspection && repair && upkeep && safe && normalUse

theorem publicHousingOwnerDuties_rule : publicHousingOwnerDuties false true true true true = false := by
  decide

example : publicHousingOwnerDuties true true true true true = true := by decide
example : publicHousingOwnerDuties true true true false true = false := by decide

/- 原文
第四十一条　共有公有房屋和异产毗连公有房屋的修缮，由共有人或公有异产毗连房屋相关所有权人共同负责，按有关规定承担修缮费用。
-/

/- 共有及异产毗连公有房屋的修缮。两类房屋均由相关权利人共同负责，并按有关规定承担费用。 -/
def jointPublicHousingRepair (coOwned adjacentDifferentOwners jointResponsibility expensesPerRules : Bool) : Bool :=
  !(coOwned || adjacentDifferentOwners) || (jointResponsibility && expensesPerRules)

theorem jointPublicHousingRepair_rule : jointPublicHousingRepair false true true false = false := by
  decide

example : jointPublicHousingRepair true false true true = true := by decide
example : jointPublicHousingRepair true false false true = false := by decide

/- 原文
第四十四条　出租人需修缮已出租的公有房屋，应提前告知承租人，双方应就修缮期间的有关问题签订书面协议。
-/

/- 出租人需要修缮已出租的公有房屋。出租人应提前告知，双方应就修缮期间有关问题签订书面协议。 -/
def leasedHousingRepairProcedure (leased repairNeeded notifiedInAdvance signedWrittenAgreement : Bool) : Bool :=
  !(leased && repairNeeded) || (notifiedInAdvance && signedWrittenAgreement)

theorem leasedHousingRepairProcedure_rule : leasedHousingRepairProcedure true true true false = false := by
  decide

example : leasedHousingRepairProcedure true true true true = true := by decide
example : leasedHousingRepairProcedure true true false true = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市城市公有房屋管理条例»
