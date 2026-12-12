import Std

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
博尔塔拉蒙古自治州人民代表大会常务委员会 · 索引公布日 2025-11-07，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
-/

namespace LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州阿拉山口综合保税区管理条例»

/- 原文
第八条　综保区内土地开发利用应当符合国土空间规划，并优先用于高附加值、高技术含量的产业项目；鼓励多层厂房、立体仓储等节约集约用地模式，未经批准不得擅自改变土地用途。
-/

/- 综保区土地开发利用的规划及用途条件。区内土地开发利用须符合国土空间规划，用途变更须经批准。 -/
def bondedZoneLandUse (fitsPlan useChanges approval : Prop) : Prop :=
  fitsPlan ∧ (useChanges → approval)

theorem approvedChangeStillRequiresPlanningCompliance {fitsPlan : Prop}
    (h : bondedZoneLandUse fitsPlan True True) : fitsPlan :=
  h.1

example : bondedZoneLandUse True True True := by
  simp [bondedZoneLandUse]

example : ¬ bondedZoneLandUse True True False := by
  simp [bondedZoneLandUse]

/- 原文
第二十二条　管委会对重点产业、对外贸易、外事翻译等急需的高层次人才、高技能领军人才、特殊人才，可以实行一事一议、一人一策。
-/

/- 急需人才的个案政策。管委会可对重点产业、对外贸易、外事翻译等急需的高层次人才、高技能领军人才和特殊人才实行一事一议、一人一策。 -/
def individualTalentPolicy
    (urgentlyNeeded highLevel skilledLeader specialTalent : Prop) : Prop :=
  urgentlyNeeded ∧ (highLevel ∨ skilledLeader ∨ specialTalent)

theorem urgentSkillLeaderQualifiesForIndividualPolicy {urgent highLevel leader special : Prop}
    (hUrgent : urgent) (hLeader : leader) :
    individualTalentPolicy urgent highLevel leader special :=
  ⟨hUrgent, Or.inr (Or.inl hLeader)⟩

example : individualTalentPolicy True False False True := by
  simp [individualTalentPolicy]

example : ¬ individualTalentPolicy False True True True := by
  simp [individualTalentPolicy]

end LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州阿拉山口综合保税区管理条例»
