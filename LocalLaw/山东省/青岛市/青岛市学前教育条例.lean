import Std

/- 《青岛市学前教育条例》
青岛市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2018-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市学前教育条例»

/- 原文
第三十九条　幼儿园的举办实行政府主导、公办为主、民办补充的办学体制，由政府、社会举办者和家庭合理分担教育成本。
-/

/- 政府主导的举办及成本分担体制。举办实行政府主导、公办为主、民办补充，政府社会举办者和家庭合理分担成本 -/
def kindergartenGovernanceAndCostAllocation (governmentLeadership publicProvisionPrimary privateProvisionSupplementary sharedEducationCosts : Bool) : Bool :=
  governmentLeadership && publicProvisionPrimary && privateProvisionSupplementary && sharedEducationCosts

theorem kindergartenGovernanceAndCostAllocationBoundary :
    kindergartenGovernanceAndCostAllocation true true true true = true ∧ kindergartenGovernanceAndCostAllocation true true true false = false := by decide

example : kindergartenGovernanceAndCostAllocation true true true true = true := by decide
example : kindergartenGovernanceAndCostAllocation true true true false = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市学前教育条例»
