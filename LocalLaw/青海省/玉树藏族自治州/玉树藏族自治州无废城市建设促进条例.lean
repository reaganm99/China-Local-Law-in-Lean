import Std

/- 《玉树藏族自治州无废城市建设促进条例》
玉树藏族自治州人民代表大会常务委员会 · 索引公布日 2026-10-10，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
-/

namespace LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州无废城市建设促进条例»

/- 原文
第二十二条　旅游景区、户外营地、自驾线路以及公共活动举办场所的经营管理者，应当按规定配置垃圾分类投放、收集和转运设施，并开展垃圾减量与分类宣传告知工作。
-/

/- 经营管理者的设施和告知义务。旅游景区、户外营地、自驾线路及公共活动场所应依规配置三类设施，并开展减量与分类宣传告知 -/
def wasteFacilityCompliance (placement collection transfer notice : Prop) : Prop :=
  placement ∧ collection ∧ transfer ∧ notice

theorem missingTransferPrecludesCompliance
    (placement collection transfer notice : Prop) (missing : ¬ transfer) :
    ¬ wasteFacilityCompliance placement collection transfer notice := by
  intro compliance
  exact missing compliance.2.2.1

example : wasteFacilityCompliance True True True True := by
  unfold wasteFacilityCompliance
  decide

example : ¬ wasteFacilityCompliance True True False True := by
  unfold wasteFacilityCompliance
  decide

/- 原文
第四十五条　任何单位和个人都有权对违反固体废物污染防治规定的行为进行投诉、举报。有关部门应当公布投诉举报渠道，依法及时处理并反馈结果。对查证属实、符合奖励条件的举报，应当按照有关规定给予奖励。有关部门应当依法保护举报人的个人信息与合法权益。
-/

/- 举报奖励条件。查证属实且符合规定奖励条件的举报，应按规定给予奖励 -/
def reportRewardDue (verified meetsRewardCriteria : Prop) : Prop :=
  verified ∧ meetsRewardCriteria

theorem rewardRequiresVerification (verified meetsRewardCriteria : Prop)
    (eligible : reportRewardDue verified meetsRewardCriteria) :
    verified := eligible.1

example : reportRewardDue True True := by
  unfold reportRewardDue
  decide

example : ¬ reportRewardDue False True := by
  unfold reportRewardDue
  decide

example : ¬ reportRewardDue True False := by
  unfold reportRewardDue
  decide

end LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州无废城市建设促进条例»
