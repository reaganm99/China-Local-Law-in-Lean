import Std

/- 《山西省科学技术协会条例》
山西省人民代表大会常务委员会 · 索引公布日 1998-01-05，施行日 1998-01-05
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
-/

namespace LocalLaw.«山西省».«本级».«山西省科学技术协会条例»

/- 原文
第七条　省、市（地）、县（市、区）应建立科协。省科协由省级学会和市（地）科协组成;市（地）科协由市（地）级学会和县（市、区）科协组成;县（市、区）科协由县（市、区）级学会和基层科协组成。
县级以上科协机关工作人员参照《国家公务员暂行条例》进行管理。
-/

/- 地方科协层级与组成。省、市（地）、县（市、区）各自建立科协，同级学会与下一级科协构成该级科协。 -/
inductive AssociationLevel where
  | province | prefecture | county | grassroots
  deriving DecidableEq

def establishmentRequired : AssociationLevel → Bool
  | .province | .prefecture | .county => true
  | .grassroots => false

def composition : AssociationLevel → Option (AssociationLevel × AssociationLevel)
  | .province => some (.province, .prefecture)
  | .prefecture => some (.prefecture, .county)
  | .county => some (.county, .grassroots)
  | .grassroots => none

theorem county_association_composition :
    composition .county = some (.county, .grassroots) := rfl

example : establishmentRequired .prefecture = true := by decide
example : composition .province ≠ some (.province, .county) := by decide

/- 原文
第二十三条　县级以上人民政府应根据当地经济、科学技术和社会发展的需要，保障科学技术馆、青少年科学技术活动中心等科学技术普及设施的建设，充分发挥其示范作用。
-/

/- 地方科普设施建设保障。按当地经济、科技和社会发展的需要，由县级以上政府保障科学技术馆、青少年科学技术活动中心等科普设施建设。 -/
inductive FacilityKind where
  | scienceMuseum | youthScienceCenter | otherScienceEducation | unrelated

structure DevelopmentNeeds where
  economic : Bool
  scientific : Bool
  social : Bool

def constructionSafeguardRequired (countyOrAbove : Bool) (facility : FacilityKind)
    (needs : DevelopmentNeeds) : Bool :=
  let scienceEducation := match facility with
    | .unrelated => false
    | _ => true
  countyOrAbove && scienceEducation && (needs.economic || needs.scientific || needs.social)

theorem county_government_safeguards_needed_science_museum (needs : DevelopmentNeeds)
    (h : (needs.economic || needs.scientific || needs.social) = true) :
    constructionSafeguardRequired true .scienceMuseum needs = true := by
  simpa [constructionSafeguardRequired] using h

example : constructionSafeguardRequired true .youthScienceCenter ⟨false, true, false⟩ = true := by decide
example : constructionSafeguardRequired false .scienceMuseum ⟨true, true, true⟩ = false := by decide
example : constructionSafeguardRequired true .unrelated ⟨true, true, true⟩ = false := by decide

end LocalLaw.«山西省».«本级».«山西省科学技术协会条例»
