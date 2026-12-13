import Std

/- 《上饶市城市管理条例》
上饶市人民代表大会常务委员会 · 索引公布日 2017-12-15，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
-/

namespace LocalLaw.«江西省».«上饶市».«上饶市城市管理条例»

/- 原文
第二十一条　任何单位和个人未经批准，不得实施下列行为：
1.  改变建筑物使用性质、主体结构、层数和面积；
（二）改变建筑物外观、原有门窗位置大小或者在外墙面开门、开窗；
（三）下挖建筑物内底层地面、封堵建筑物公共区域。
-/

/- 建筑变更审批。列举行为在未经批准时受本条禁止 -/
def prohibitedBuildingChange (changesUseOrStructure changesExterior excavatesOrBlocks approved : Bool) : Bool :=
  (changesUseOrStructure || changesExterior || excavatesOrBlocks) && !approved

theorem approvedChangeNotProhibitedByArticle21 (interior exterior ground : Bool) :
    prohibitedBuildingChange interior exterior ground true = false := by
  simp [prohibitedBuildingChange]

example : prohibitedBuildingChange false true false false = true := by decide
example : prohibitedBuildingChange false true false true = false := by decide

/- 原文
第五十九条　县级以上人民政府城市管理主管部门在执法过程中发现违法行为无权处理的，应当在五个工作日内移送有权处理的部门。县级以上人民政府有关部门在执法过程中发现应当由城市管理主管部门处理的违法行为，应当在五个工作日内移送。涉及违法行为的材料和查封、扣押的财物等应当一并移送。
-/

/- 执法移送。城管发现无权处理的违法行为，或有关部门发现应由城管处理的违法行为时，五个工作日内移送，并一并移送相关材料和已采取措施涉及的财物等 -/
def transferComplies
    (cityAgencyLacksAuthority otherAgencyFindsCityCase attachmentsComplete : Bool)
    (workdays : Nat) : Prop :=
  (cityAgencyLacksAuthority = true ∨ otherAgencyFindsCityCase = true) →
    workdays ≤ 5 ∧ attachmentsComplete = true

theorem lateRequiredTransferFails (cityCase otherCase attachments : Bool) (workdays : Nat)
    (required : cityCase = true ∨ otherCase = true) (late : 5 < workdays) :
    ¬ transferComplies cityCase otherCase attachments workdays :=
  fun compliant => Nat.not_le_of_gt late (compliant required).1

example : transferComplies false true true 5 := fun _ => ⟨by decide, rfl⟩
example : ¬ transferComplies true false true 6 :=
  lateRequiredTransferFails true false true 6 (Or.inl rfl) (by decide)

end LocalLaw.«江西省».«上饶市».«上饶市城市管理条例»
