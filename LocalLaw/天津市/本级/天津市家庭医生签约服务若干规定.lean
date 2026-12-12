import Std

/- 《天津市家庭医生签约服务若干规定》
天津市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
-/

namespace LocalLaw.«天津市».«天津市家庭医生签约服务若干规定»

/- 原文
第七条　家庭医生团队应当由家庭医生、护理人员和公共卫生人员组成，并可以根据居民健康需求和签约服务内容，选配具备相应资质的其他人员作为成员。
家庭医生团队原则上由家庭医生担任团队负责人。
-/

/- 第一款家庭医生团队的人员组成。团队应当配备家庭医生、护理人员和公共卫生人员。选配的其他人员须具有相应资质。 -/
def teamCompositionSatisfied (hasDoctor hasNurse hasPublicHealth selectedExtras extrasQualified : Prop) : Prop :=
  hasDoctor ∧ hasNurse ∧ hasPublicHealth ∧ (selectedExtras → extrasQualified)

theorem optionalStaffCannotReplacePublicHealthStaff
    {hasDoctor hasNurse hasPublicHealth selectedExtras extrasQualified : Prop}
    (noPublicHealth : ¬ hasPublicHealth) :
    ¬ teamCompositionSatisfied hasDoctor hasNurse hasPublicHealth selectedExtras extrasQualified := by
  intro satisfied
  exact noPublicHealth satisfied.2.2.1

example : teamCompositionSatisfied True True True False False :=
  ⟨trivial, trivial, trivial, False.elim⟩

example : ¬ teamCompositionSatisfied True True True True False := by
  intro satisfied
  exact satisfied.2.2.2 trivial

end LocalLaw.«天津市».«天津市家庭医生签约服务若干规定»
