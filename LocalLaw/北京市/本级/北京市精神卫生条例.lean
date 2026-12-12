import Std

/-
《北京市精神卫生条例》 · 2006年12月8日通过，2007年3月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
-/

namespace LocalLaw.«北京市».«精神卫生»

/- 原文
第四十五条 精神疾病患者康复后，依法享有受教育、就业等方面的权利。

精神疾病患者康复后，有权参加职业技能培训，提高就业能力，劳动和社会保障部门、残联应当推动其就业培训、安置等工作。

在劳动关系存续期间或者聘用合同期内，用人单位不得在规定的医疗期内以罹患精神疾病为由解除与精神疾病患者的劳动关系或者聘用关系；精神疾病患者康复后，在劳动关系存续期间或者聘用合同期内，其所在单位应当为其安排适当的工作，在待遇和福利等方面不得歧视。
-/

-- 仅建模第三款关于解除关系的禁止，不涉及康复后的工作安排和待遇。
@[reducible]
def dismissalProhibited (activeRelation medicalPeriod illnessGround : Bool) : Prop :=
  activeRelation = true ∧ medicalPeriod = true ∧ illnessGround = true

theorem protectionAppliesDuringMedicalPeriod (medicalPeriod : Bool) :
    dismissalProhibited true medicalPeriod true ↔ medicalPeriod = true := by
  simp [dismissalProhibited]

example : dismissalProhibited true true true := by decide
example : ¬ dismissalProhibited true false true := by decide
example : ¬ dismissalProhibited true true false := by decide
example : ¬ dismissalProhibited false true true := by decide

end LocalLaw.«北京市».«精神卫生»
