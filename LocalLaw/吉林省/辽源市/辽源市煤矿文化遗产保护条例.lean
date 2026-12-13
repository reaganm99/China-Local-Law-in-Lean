import Std

/- 《辽源市煤矿文化遗产保护条例》
辽源市人民代表大会常务委员会 · 索引公布日 2018-04-08，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市煤矿文化遗产保护条例»

/- 原文
第二十五条　未经市人民政府文化主管部门批准，煤矿文化遗产的保护责任人，不得拆除、改建、添建煤矿文化遗产建筑物、构筑物的内外结构或者改变其色彩色调。
-/

/- 保护责任人未经批准改变建筑物或构筑物。保护责任人进行指定结构变动或改变色彩色调时，适用未经市人民政府文化主管部门批准的禁止规则。 -/
def heritageAlterationProhibited (responsible structuralChange colorChange approved : Prop) : Prop :=
  responsible ∧ (structuralChange ∨ colorChange) ∧ ¬ approved

theorem unapprovedColorChangeProhibited {responsible structuralChange colorChange approved : Prop}
    (isResponsible : responsible) (changesColor : colorChange) (noApproval : ¬ approved) :
    heritageAlterationProhibited responsible structuralChange colorChange approved :=
  ⟨isResponsible, Or.inr changesColor, noApproval⟩

example : heritageAlterationProhibited True False True False := by
  unfold heritageAlterationProhibited
  decide

example : ¬ heritageAlterationProhibited True True False True := by
  unfold heritageAlterationProhibited
  decide

/- 原文
第二十九条　保护责任人拒不履行修缮义务的，市人民政府可以对煤矿文化遗产实施抢救修缮，所需费用由保护责任人负担。
-/

/- 拒不履行修缮义务后的费用承担。发生拒不履行修缮义务且市人民政府实施抢救修缮时，保护责任人承担该次所需费用。 -/
def rescueRepairCostTrigger (refusesDuty cityPerformsRescueRepair : Prop) : Prop :=
  refusesDuty ∧ cityPerformsRescueRepair

theorem rescueRepairCostApplies {refusesDuty cityPerformsRescueRepair : Prop}
    (refusal : refusesDuty) (repair : cityPerformsRescueRepair) :
    rescueRepairCostTrigger refusesDuty cityPerformsRescueRepair :=
  ⟨refusal, repair⟩

example : rescueRepairCostTrigger True True := by
  unfold rescueRepairCostTrigger
  decide

example : ¬ rescueRepairCostTrigger True False := by
  unfold rescueRepairCostTrigger
  decide

end LocalLaw.«吉林省».«辽源市».«辽源市煤矿文化遗产保护条例»
