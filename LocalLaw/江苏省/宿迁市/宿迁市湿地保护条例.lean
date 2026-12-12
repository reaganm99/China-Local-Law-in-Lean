import Std

/- 《宿迁市湿地保护条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2026-06-03，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市湿地保护条例»

/- 原文
第二条　在本市行政区域内从事湿地保护、利用、修复及相关管理活动，适用本条例。
本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。
湖泊、河流、水库等的湿地保护、利用、修复及相关管理活动还应当适用水资源管理、河道管理、水库管理、湖泊保护、防洪、水污染防治、水路交通运输和渔业等有关法律、法规的规定。
-/

/- 湿地定义及水田、人工养殖水域和滩涂的排除。具有显著生态功能的自然或人工积水地带、水域在符合法定积水周期且不属排除情形时，纳入条例所称湿地 -/
def statutoryWetland
    (significantEcology waterloggedLandOrWater perennial seasonal
      paddy artificialAquacultureWatersOrShoal : Prop) : Prop :=
  significantEcology ∧ waterloggedLandOrWater ∧ (perennial ∨ seasonal) ∧
    ¬ paddy ∧ ¬ artificialAquacultureWatersOrShoal

theorem wetlandDefinition_excludes_specified_areas
    {significantEcology waterloggedLandOrWater perennial seasonal
      paddy artificialAquacultureWatersOrShoal : Prop}
    (excluded : paddy ∨ artificialAquacultureWatersOrShoal) :
    ¬ statutoryWetland significantEcology waterloggedLandOrWater perennial seasonal
      paddy artificialAquacultureWatersOrShoal := by
  intro wetland
  exact excluded.elim wetland.2.2.2.1 wetland.2.2.2.2

example : statutoryWetland True True False True False False :=
  ⟨trivial, trivial, Or.inr trivial, id, id⟩

example : ¬ statutoryWetland True True True False True False :=
  wetlandDefinition_excludes_specified_areas (Or.inl trivial)

example : ¬ statutoryWetland True True False True False True :=
  wetlandDefinition_excludes_specified_areas (Or.inr trivial)

/- 原文
第十三条　湿地依法实行分级管理和名录管理。
湿地分为重要湿地和一般湿地。重要湿地包括国家重要湿地和省级重要湿地，其认定和名录管理按照国家、省有关规定执行。重要湿地以外的湿地为一般湿地。
一般湿地根据生态区位、面积和生态功能的重要程度分为市级一般湿地、县级一般湿地和其他一般湿地。
一般湿地名录、范围及其调整，由市、县（区）人民政府或者其授权的部门发布，发布时应当明确湿地管护责任单位。
-/

/- 一般湿地名录、范围及其调整的发布机关和管护责任单位。发布主体须为市、县（区）人民政府或其授权部门；发布时还须明确湿地管护责任单位 -/
def generalWetlandPublicationComplies
    (cityOrCountyGovernment authorizedDepartment caretakerIdentified : Prop) : Prop :=
  (cityOrCountyGovernment ∨ authorizedDepartment) ∧ caretakerIdentified

theorem government_publication_requires_caretaker
    {cityOrCountyGovernment authorizedDepartment caretakerIdentified : Prop}
    (government : cityOrCountyGovernment) :
    generalWetlandPublicationComplies cityOrCountyGovernment authorizedDepartment
      caretakerIdentified ↔ caretakerIdentified :=
  ⟨And.right, fun caretaker => ⟨Or.inl government, caretaker⟩⟩

example : generalWetlandPublicationComplies False True True :=
  ⟨Or.inr trivial, trivial⟩

example : ¬ generalWetlandPublicationComplies True False False :=
  (government_publication_requires_caretaker trivial).mp

example : ¬ generalWetlandPublicationComplies False False True :=
  fun publication => publication.1.elim id id

end LocalLaw.«江苏省».«宿迁市».«宿迁市湿地保护条例»
