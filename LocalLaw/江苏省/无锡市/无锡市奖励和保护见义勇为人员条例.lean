import Std

/- 《无锡市奖励和保护见义勇为人员条例》
无锡市人民代表大会常务委员会 · 索引公布日 2019-01-21，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市奖励和保护见义勇为人员条例»

/- 原文
第二十二条　市、县级市、区人民政府可以对见义勇为人员给予下列单项或者多项奖励：
（一）嘉奖；
（二）记功；
（三）授予见义勇为称号；
（四）颁发奖金；
（五）其他奖励。
对见义勇为人员奖励的具体标准，由市公安机关会同有关部门、市见义勇为基金会拟定，报市人民政府批准。
-/

/- 无锡市见义勇为人员奖励具体标准的拟定和报批。奖励具体标准由市公安机关会同有关部门和市见义勇为基金会拟定，并报市人民政府批准 -/
def rewardStandardsProcedure
    (settingStandards draftedByCityPolice relevantDepartmentsParticipated foundationParticipated
      submittedToCityGovernment : Prop) : Prop :=
  settingStandards →
    draftedByCityPolice ∧ relevantDepartmentsParticipated ∧ foundationParticipated ∧
      submittedToCityGovernment

theorem rewardStandards_require_joint_drafting_and_submission
    {settingStandards draftedByCityPolice relevantDepartmentsParticipated foundationParticipated
      submittedToCityGovernment : Prop}
    (h : rewardStandardsProcedure settingStandards draftedByCityPolice relevantDepartmentsParticipated
      foundationParticipated submittedToCityGovernment) (hSetting : settingStandards) :
    draftedByCityPolice ∧ relevantDepartmentsParticipated ∧ foundationParticipated ∧
      submittedToCityGovernment :=
  h hSetting

example : rewardStandardsProcedure True True True True True :=
  fun _ => ⟨trivial, trivial, trivial, trivial⟩

example : ¬ rewardStandardsProcedure True True True False True := by
  intro h
  exact (rewardStandards_require_joint_drafting_and_submission h trivial).2.2.1

/- 原文
第二十七条　奖励见义勇为人员应当公开进行，将见义勇为人员名单和事迹向社会公布，授予称号的应当按照规定向社会公示。涉及国家秘密、保护见义勇为人员及其家属人身安全等情况需要保密的除外。
-/

/- 无锡市见义勇为奖励公开、公布、公示义务及保密例外。无需保密时，奖励应公开进行，名单和事迹应向社会公布。授予称号的还须按规定公示 -/
def rewardDisclosureProcedure
    (rewarding awardsTitle confidentialityRequired publicProcess namesPublished deedsPublished
      titlePublicizedAsRequired : Prop) : Prop :=
  rewarding → ¬ confidentialityRequired →
    publicProcess ∧ namesPublished ∧ deedsPublished ∧ (awardsTitle → titlePublicizedAsRequired)

theorem publicTitleAward_requires_all_disclosures
    {rewarding awardsTitle confidentialityRequired publicProcess namesPublished deedsPublished
      titlePublicizedAsRequired : Prop}
    (h : rewardDisclosureProcedure rewarding awardsTitle confidentialityRequired publicProcess
      namesPublished deedsPublished titlePublicizedAsRequired)
    (hReward : rewarding) (hTitle : awardsTitle) (hPublic : ¬ confidentialityRequired) :
    publicProcess ∧ namesPublished ∧ deedsPublished ∧ titlePublicizedAsRequired :=
  let disclosure := h hReward hPublic
  ⟨disclosure.1, disclosure.2.1, disclosure.2.2.1, disclosure.2.2.2 hTitle⟩

example : rewardDisclosureProcedure True True True False False False False :=
  fun _ hPublic => False.elim (hPublic trivial)

example : ¬ rewardDisclosureProcedure True True False True True True False := by
  intro h
  exact (publicTitleAward_requires_all_disclosures h trivial trivial id).2.2.2

end LocalLaw.«江苏省».«无锡市».«无锡市奖励和保护见义勇为人员条例»
