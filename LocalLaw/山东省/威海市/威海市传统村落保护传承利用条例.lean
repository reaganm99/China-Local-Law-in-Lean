import Std

/- 《威海市传统村落保护传承利用条例》
威海市人民代表大会常务委员会 · 索引公布日 2026-09-24，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
-/

namespace LocalLaw.«山东省».«威海市».«威海市传统村落保护传承利用条例»

/- 原文
第十一条　因自然灾害等不可抗力原因造成威海市传统村落历史文化资源严重破坏并且失去保护价值，或者因市级以上重点项目需要征收、搬迁的，区（县级市）人民政府向市人民政府提出退出申请，市人民政府审核同意后，移出威海市传统村落名录。
-/

/- 传统村落名录退出程序。不可抗力严重破坏且失去保护价值，或者市级以上重点项目需要征收或搬迁的，由区（县级市）政府申请，经市政府审核同意后移出。 -/
def villageRemoval (forceMajeureSevereDamage lossOfProtectionValue
    qualifyingProjectRequiresAcquisition qualifyingProjectRequiresRelocation
    districtGovernmentApplied municipalGovernmentApproved : Bool) : Bool :=
  municipalGovernmentApproved && districtGovernmentApplied &&
    ((forceMajeureSevereDamage && lossOfProtectionValue) ||
      qualifyingProjectRequiresAcquisition || qualifyingProjectRequiresRelocation)

theorem municipalApprovalRequired (damage value acquisition relocation applied : Bool) :
    villageRemoval damage value acquisition relocation applied false = false := rfl

example : villageRemoval true true false false true true = true := rfl
example : villageRemoval false false false true true true = true := rfl
example : villageRemoval true false false false true true = false := rfl
example : villageRemoval false false true false false true = false := rfl

end LocalLaw.«山东省».«威海市».«威海市传统村落保护传承利用条例»
