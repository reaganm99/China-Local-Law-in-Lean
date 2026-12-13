import Std

/- 《内蒙古自治区元上都遗址保护条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2016-05-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区元上都遗址保护条例»

/- 原文
第十七条　元上都遗址的文物保护工程应当遵循不改变文物原状的原则。
元上都遗址的抢险加固工程、修缮工程、保护性设施工程、安全技术防范工程和监测工程等重大保护工程，应当编制专项技术方案并经过专家论证后，由元上都文化遗产管理机构向上级文物行政部门申请，依照国家有关规定审核批准。
-/

/- 重大修缮工程的申请与批准。重大修缮工程遵循不改变文物原状原则，专项方案和专家论证须在管理机构向上级文物行政部门申请之前完成，随后依规定审核批准 -/
def majorRepairRequirements (preservesOriginal designatedApplicant approved : Bool)
    (planTime reviewTime applicationTime approvalTime : Nat) : Prop :=
  preservesOriginal = true ∧ designatedApplicant = true ∧ approved = true ∧
    planTime < applicationTime ∧ reviewTime < applicationTime ∧ applicationTime < approvalTime

theorem review_must_precede_application
    (planTime reviewTime applicationTime approvalTime : Nat)
    (late : applicationTime ≤ reviewTime) :
    ¬ majorRepairRequirements true true true planTime reviewTime applicationTime approvalTime := by
  intro h
  exact (Nat.not_lt_of_ge late) h.2.2.2.2.1

example : majorRepairRequirements true true true 0 1 2 3 := by
  unfold majorRepairRequirements
  decide
example : ¬ majorRepairRequirements true true true 0 2 2 3 := by
  unfold majorRepairRequirements
  decide

/- 原文
第二十九条　元上都遗址出土的文物，应当登记造册，妥善保管，经文物行政部门批准后，由元上都遗址博物馆收藏，除需要特殊保护的文物外，应当免费向公众展示。
-/

/- 出土文物的收藏和免费展示。出土文物须登记造册、妥善保管，经文物行政部门批准后由遗址博物馆收藏；需要特殊保护的文物例外仅适用于免费展示要求 -/
def artifactRequirements (registered properlyKept priorApproval museumCollects
    needsSpecialProtection freePublicDisplay : Bool) : Bool :=
  registered && properlyKept && priorApproval && museumCollects &&
    (needsSpecialProtection || freePublicDisplay)

theorem special_protection_keeps_approval_requirement (freePublicDisplay : Bool) :
    artifactRequirements true true false true true freePublicDisplay = false := by
  cases freePublicDisplay <;> decide

example : artifactRequirements true true true true true false = true := by decide
example : artifactRequirements true true true true false false = false := by decide
example : artifactRequirements true true true true false true = true := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区元上都遗址保护条例»
