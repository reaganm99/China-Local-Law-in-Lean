import Std

/- 《抚顺市物业管理条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市物业管理条例»

/- 原文
第十条　未成立业主大会的物业管理区域，且经街道办事处或者乡镇人民政府指导后仍不能成立的物业管理区域，可以由街道办事处或者乡镇人民政府指导物业管理区域所在的居（村）民委员会临时代行业主委员会职责。
-/

/- 居（村）民委员会临时代行。区分业主大会未成立、经街镇指导仍未成立以及街镇指导居（村）民委员会代行。 -/
def InterimCommitteeAllowed
    (assemblyExists establishmentGuidance stillUnable substitutionGuidance : Bool) : Bool :=
  !assemblyExists && establishmentGuidance && stillUnable && substitutionGuidance

theorem prior_guidance_required (existsAssembly unable replacement : Bool) :
    InterimCommitteeAllowed existsAssembly false unable replacement = false := by
  simp [InterimCommitteeAllowed]

example : InterimCommitteeAllowed false true true true = true := by decide
example : InterimCommitteeAllowed false false true true = false := by decide

/- 原文
第四十六条　业主大会决定自行管理或者选聘新物业服务人的，原物业服务人应当在物业服务合同解除或者终止20日前，向业主委员会或者在业主委员会的监督确认下向新选聘的物业服务人移交物业相关的资料和财物，办理完交接手续。
-/

/- 原物业服务人交接。业主大会决定自行管理或改聘时，核对交接完成、距合同解除或终止的天数以及接收主体。 -/
def PropertyHandoverCompliant
    (selfManagement newSelected completed toCommittee toNewProvider supervised : Bool)
    (daysBeforeEnd : Nat) : Bool :=
  !(selfManagement || newSelected) ||
    (completed && decide (20 ≤ daysBeforeEnd) &&
      (toCommittee || (newSelected && toNewProvider && supervised)))

theorem new_provider_requires_supervision_at_deadline (selfManagement supervised : Bool) :
    PropertyHandoverCompliant selfManagement true true false true supervised 20 = supervised := by
  cases selfManagement <;> cases supervised <;> decide

example : PropertyHandoverCompliant false true true false true true 20 = true := by decide
example : PropertyHandoverCompliant true false true true false false 19 = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市物业管理条例»
