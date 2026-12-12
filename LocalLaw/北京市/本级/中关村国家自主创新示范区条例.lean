import Std

/-
《中关村国家自主创新示范区条例》 · 2010年12月23日通过
https://flk.npc.gov.cn/detail2.html?NDAyOGFiY2M2MTI3Nzc5MzAxNjEyODBjYTg3ODRkMjI%3D
-/

namespace LocalLaw.«北京市».«中关村国家自主创新示范区条例»

/- 原文 · 第二条
第二条 本条例适用于中关村国家自主创新示范区内的组织和个人。

中关村国家自主创新示范区外的组织和个人从事与中关村国家自主创新示范区建设相关的活动，也适用本条例。
-/

/-- 主体为组织或个人。区外主体是否从事与示范区建设相关的活动作为已认定事实输入。 -/
def regulationApplies (withinZone constructionActivity : Prop) : Prop :=
  withinZone ∨ (¬ withinZone ∧ constructionActivity)

theorem outsideZoneAppliesIffConstructionActivity
    (withinZone constructionActivity : Prop) (outsideZone : ¬ withinZone) :
    regulationApplies withinZone constructionActivity ↔ constructionActivity := by
  simp [regulationApplies, outsideZone]

example : regulationApplies True False := Or.inl trivial

example : regulationApplies False True := Or.inr ⟨id, trivial⟩

example : ¬ regulationApplies False False := by
  simp [regulationApplies]

/- 原文 · 第三条
第三条
中关村国家自主创新示范区（以下简称"示范区"）由海淀园、丰台园、昌平园、电子城、亦庄园、德胜园、石景山园、雍和园、通州园、大兴生物医药产业基地以及市人民政府根据国务院批准划定的其他区域等多园构成。
-/

inductive ListedPark where
  | haidian | fengtai | changping | electronicsCity | yizhuang
  | desheng | shijingshan | yonghe | tongzhou | daxingBiomedicine

inductive Region where
  | listed (park : ListedPark)
  | other

/-- 判断第三条明示的纳入依据。qualifiedDesignation 表示市人民政府根据国务院批准划定该区域。 -/
def includedByExpressGround (region : Region) (qualifiedDesignation : Prop) : Prop :=
  match region with
  | .listed _ => True
  | .other => qualifiedDesignation

theorem includedIffListedOrDesignated (region : Region) (qualifiedDesignation : Prop) :
    includedByExpressGround region qualifiedDesignation ↔
      (∃ park, region = .listed park) ∨ qualifiedDesignation := by
  cases region <;> simp [includedByExpressGround]

example : includedByExpressGround (.listed .haidian) False := trivial

example : includedByExpressGround .other True := trivial

example : ¬ includedByExpressGround .other False := by
  simp [includedByExpressGround]

end LocalLaw.«北京市».«中关村国家自主创新示范区条例»
