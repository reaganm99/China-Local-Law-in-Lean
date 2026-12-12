import Std

/- 《黄南藏族自治州传统村落保护条例》
黄南藏族自治州人民代表大会常务委员会 · 索引公布日 2024-07-25，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
-/

namespace LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州传统村落保护条例»

/- 原文
第十四条　传统村落保护发展规划报送审批前，应当广泛征求公众意见，组织相关部门和专家论证，并经村民会议或者村民代表会议讨论同意。
州、县（市）人民政府应当自传统村落保护发展规划批准之日起三十日内，向社会公布。
-/

/- 规划报送审批前。须广泛征求公众意见，组织相关部门和专家论证，并经村民会议或村民代表会议讨论同意。 -/
def planReadyForSubmission (publicConsultation departmentReview expertReview
    villageMeetingConsent representativeMeetingConsent : Prop) : Prop :=
  publicConsultation ∧ departmentReview ∧ expertReview ∧
    (villageMeetingConsent ∨ representativeMeetingConsent)

theorem submissionRequiresVillageConsent
    {publicConsultation departmentReview expertReview villageMeetingConsent
      representativeMeetingConsent : Prop}
    (ready : planReadyForSubmission publicConsultation departmentReview expertReview
      villageMeetingConsent representativeMeetingConsent) :
    villageMeetingConsent ∨ representativeMeetingConsent :=
  ready.2.2.2

example : planReadyForSubmission True True True False True := by
  unfold planReadyForSubmission
  decide
example : ¬ planReadyForSubmission True True True False False := by
  unfold planReadyForSubmission
  decide

/- 原文
第二十五条　传统建筑的维护或者修缮应当采用传统建造技术和传统建筑材料，维持、延续传统空间格局和风貌特征，与村庄整体风貌和周边自然环境相协调。
在保证结构安全和保持传统建筑风貌的前提下，为改善村民居住和使用条件，允许对传统建筑内部进行适当改造。
-/

/- 传统建筑内部适当改造。为改善村民居住和使用条件进行内部适当改造，须保证结构安全并保持传统建筑风貌。 -/
def interiorAlterationAllowed (improvesLivingAndUse isAppropriateInteriorWork
    preservesStructuralSafety preservesTraditionalAppearance : Prop) : Prop :=
  improvesLivingAndUse ∧ isAppropriateInteriorWork ∧
    preservesStructuralSafety ∧ preservesTraditionalAppearance

theorem interiorAlterationRequiresBothSafeguards
    {improvesLivingAndUse isAppropriateInteriorWork preservesStructuralSafety
      preservesTraditionalAppearance : Prop}
    (allowed : interiorAlterationAllowed improvesLivingAndUse isAppropriateInteriorWork
      preservesStructuralSafety preservesTraditionalAppearance) :
    preservesStructuralSafety ∧ preservesTraditionalAppearance :=
  allowed.2.2

example : interiorAlterationAllowed True True True True := by
  unfold interiorAlterationAllowed
  decide
example : ¬ interiorAlterationAllowed True True True False := by
  unfold interiorAlterationAllowed
  decide

end LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州传统村落保护条例»
