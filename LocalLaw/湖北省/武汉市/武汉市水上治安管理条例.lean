import Std

/- 《武汉市水上治安管理条例》
武汉市人民代表大会常务委员会 · 索引公布日 2022-06-23，施行日 2022-06-23
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市水上治安管理条例»

/- 原文
第五条　水上的居民委员会、渔业村、水上作业单位和有关船民组织，应当建立健全治安保卫组织，落实治安防范措施。
-/

/- 本条明列的组织与单位范围。记录水上居民委员会、渔业村、水上作业单位和有关船民组织这四类主体。 -/
inductive WaterOrganization where
  | residentsCommittee | fishingVillage | waterWorkUnit | boatResidentsOrganization | other
def isListedWaterOrganization : WaterOrganization → Bool
  | .residentsCommittee | .fishingVillage | .waterWorkUnit | .boatResidentsOrganization => true
  | .other => false
theorem water_work_unit_is_listed :
    isListedWaterOrganization .waterWorkUnit = true := rfl
example : isListedWaterOrganization .fishingVillage = true := rfl
example : isListedWaterOrganization .other = false := rfl

/- 原文
第十一条　本市水上的公共场所、经营场所，按照有关规定实施治安管理。
-/

/- 本条的地域与场所范围。场所须在本市水上，且属于公共场所或经营场所。 -/
def isArticleElevenVenue (onMunicipalWaters publicVenue businessVenue : Bool) : Bool :=
  onMunicipalWaters && (publicVenue || businessVenue)
theorem local_water_business_venue_is_in_scope :
    isArticleElevenVenue true false true = true := rfl
example : isArticleElevenVenue true true false = true := rfl
example : isArticleElevenVenue false true true = false := rfl
example : isArticleElevenVenue true false false = false := rfl

end LocalLaw.«湖北省».«武汉市».«武汉市水上治安管理条例»


/- 《武汉市水上治安管理条例》
武汉市人民代表大会常务委员会 · 索引公布日 2022-06-23，施行日 2022-06-23
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市水上治安管理条例».Extra19

/- 原文
第十九条　公安机关依法对船舶实施治安检查，在船人员应当予以配合。
-/

/- 在船人员协助义务。公安机关依法检查船舶时，在船者须配合。 -/
def waterborneSecurityInspectionCooperation (lawfulPoliceInspection personIsAboard cooperatesWithInspection : Bool) : Bool :=
  !(lawfulPoliceInspection && personIsAboard) || (cooperatesWithInspection)
theorem waterborneSecurityInspectionCooperationRequired (cooperatesWithInspection : Bool) :
    waterborneSecurityInspectionCooperation true true cooperatesWithInspection = true ↔ cooperatesWithInspection = true := by
  simp [waterborneSecurityInspectionCooperation]
example : waterborneSecurityInspectionCooperation true true true = true := by decide
example : waterborneSecurityInspectionCooperation true true false = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市水上治安管理条例».Extra19
