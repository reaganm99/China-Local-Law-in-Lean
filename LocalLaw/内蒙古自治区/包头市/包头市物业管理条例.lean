import Std

/- 《包头市物业管理条例》
包头市人民代表大会常务委员会 · 索引公布日 2022-12-12，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市物业管理条例»

/- 原文
第十五条　一个物业管理区域成立一个业主大会。
在一个物业管理区域内，已交付使用的物业建筑面积达到百分之五十以上的，或者已交付使用的物业建筑面积达到百分之三十不足百分之五十，但是使用已超过二年的，应当筹备成立业主大会。
-/

/- 筹备成立业主大会的交付比例与使用期限。交付比例以已交付使用面积和总建筑面积的整数比计算，期限布尔值表示已超过二年。 -/
def shouldPrepareAssembly (delivered total : Nat) (overTwoYears : Bool) : Prop :=
  0 < total ∧
    (50 * total ≤ 100 * delivered ∨ (30 * total ≤ 100 * delivered ∧ overTwoYears = true))

theorem intermediateShareTriggersAfterTwoYears (delivered total : Nat)
    (positive : 0 < total) (lower : 30 * total ≤ 100 * delivered) :
    shouldPrepareAssembly delivered total true :=
  ⟨positive, Or.inr ⟨lower, rfl⟩⟩

example : shouldPrepareAssembly 50 100 false := by unfold shouldPrepareAssembly; decide
example : ¬ shouldPrepareAssembly 49 100 false := by unfold shouldPrepareAssembly; decide

/- 原文
第二十三条　物业服务人承接分期开发建设的前期物业服务项目，可以根据开发建设的进度对符合交付条件的物业分期查验承接。建设单位与物业服务人应当在承接最后一期物业时，办理物业整体交接手续。
-/

/- 分期承接物业的整体交接。对分期开发建设的前期物业服务项目，以承接最后一期为整体交接的触发条件。 -/
def requiresOverallHandover (phasedPreliminaryProject acceptingLastPhase : Bool) : Bool :=
  phasedPreliminaryProject && acceptingLastPhase

theorem lastPhaseRequiresHandover :
    requiresOverallHandover true true = true := rfl

example : requiresOverallHandover true (3 == (3 : Nat)) = true := rfl
example : requiresOverallHandover true (2 == (3 : Nat)) = false := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市物业管理条例»
