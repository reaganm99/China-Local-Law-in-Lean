import Std

/- 《淮北市淮海战役红色资源保护条例》
淮北市人民代表大会常务委员会 · 索引公布日 2024-12-30，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
-/

namespace LocalLaw.«安徽省».«淮北市».«淮北市淮海战役红色资源保护条例»

/- 原文
第三条　本条例所称淮海战役红色资源，是指与淮海战役相关的具有历史价值、纪念意义、教育意义的下列红色资源：
（一）不可移动红色物质资源，包括重要旧址、遗址、代表性建筑、纪念设施或者场所，以及其他重要的不可移动红色物质资源；
（二）可移动红色物质资源，包括重要档案、文献、手稿、实物、书信、报刊、图书、声像资料，以及其他具有代表性的可移动红色物质资源；
（三）红色非物质资源，包括英雄模范人物、集体的形象、事迹，人民群众支前故事，以及具有重要影响的文艺作品、口述记忆、红色地名等；
（四）其他具有历史价值、纪念意义、教育意义的红色物质资源和非物质资源。
-/

/- 第三条。归类要求资源与淮海战役相关并具有历史价值、纪念意义、教育意义，资源类别包含第四项兜底类别 -/
inductive ResourceCategory where
  | immovableMaterial
  | movableMaterial
  | intangible
  | otherMaterialOrIntangible
  deriving DecidableEq

def CoveredResource (category : Option ResourceCategory)
    (campaignRelated historical commemorative educational : Prop) : Prop :=
  category.isSome = true ∧ campaignRelated ∧ historical ∧ commemorative ∧ educational

theorem recognized_in_any_listed_category (category : ResourceCategory)
    (related historical commemorative educational : Prop)
    (hRelated : related) (hHistorical : historical)
    (hCommemorative : commemorative) (hEducational : educational) :
    CoveredResource (some category) related historical commemorative educational :=
  ⟨rfl, hRelated, hHistorical, hCommemorative, hEducational⟩

example : CoveredResource (some .otherMaterialOrIntangible) True True True True := by
  unfold CoveredResource
  decide
example : ¬ CoveredResource (some .movableMaterial) False True True True := by
  unfold CoveredResource
  decide
example : ¬ CoveredResource none True True True True := by
  unfold CoveredResource
  decide

end LocalLaw.«安徽省».«淮北市».«淮北市淮海战役红色资源保护条例»
