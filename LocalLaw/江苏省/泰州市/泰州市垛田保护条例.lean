import Std

/- 《泰州市垛田保护条例》
泰州市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市垛田保护条例»

/- 原文
第九条　下列镇（街道）和村的垛田区域划为垛田保护区：
（一）兴化市千垛镇、沙沟镇、中堡镇、垛田街道；
（二）海陵区华港镇港口村、溪西村、溪东村；
（三）姜堰区淤溪镇周庄村、杨庄村。
垛田保护区实行分级保护，分为一般保护区和重点保护区。
-/

/- 保护区地域范围。核对列明的镇、街道或村及地块是否为垛田 -/
def listedDuotianLocation (district locality village : String) : Bool :=
  (district == "兴化市" && (["千垛镇", "沙沟镇", "中堡镇", "垛田街道"].contains locality)) ||
  (district == "海陵区" && locality == "华港镇" && (["港口村", "溪西村", "溪东村"].contains village)) ||
  (district == "姜堰区" && locality == "淤溪镇" && (["周庄村", "杨庄村"].contains village))

def coveredDuotianParcel (district locality village : String) (isDuotian : Bool) : Bool :=
  listedDuotianLocation district locality village && isDuotian

theorem listedTownStillRequiresDuotian (village : String) :
    coveredDuotianParcel "兴化市" "千垛镇" village false = false := by
  simp [coveredDuotianParcel]

example : coveredDuotianParcel "海陵区" "华港镇" "溪西村" true = true := by decide
example : coveredDuotianParcel "姜堰区" "华港镇" "溪西村" true = false := by decide

/- 原文
第十九条　垛田一般保护区内禁止下列行为：
（一）擅自取土、挖塘损毁垛田；
（二）擅自平垛、填堵、围圈垛田水域，破坏垛田水系；
（三）倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物，排放未经处理达标的污水以及其他有毒有害物质；
（四）法律、法规规定的其他禁止行为。
垛田重点保护区内，除禁止前款所列行为外，还禁止下列行为：
（一）建设畜禽养殖场；
（二）投饵式水产养殖；
（三）擅自架设杆线等设施，破坏垛田风貌。
-/

/- 分级保护的禁止行为。模型以行为已符合相应条文事实要件为输入，重点保护区沿用一般保护区所列禁止行为，并增加重点保护区三项禁止行为 -/
structure DuotianActivities where
  unauthorizedDamageToFields : Bool
  unauthorizedDamageToWaterSystem : Bool
  prohibitedWasteOrDischarge : Bool
  otherwiseProhibitedByLaw : Bool
  livestockOrPoultryFarmConstruction : Bool
  feedBasedAquaculture : Bool
  unauthorizedSceneryDamagingInstallations : Bool

def duotianActivityProhibited (keyZone : Bool) (activity : DuotianActivities) : Bool :=
  (activity.unauthorizedDamageToFields || activity.unauthorizedDamageToWaterSystem ||
    activity.prohibitedWasteOrDischarge || activity.otherwiseProhibitedByLaw) ||
  (keyZone && (activity.livestockOrPoultryFarmConstruction || activity.feedBasedAquaculture ||
    activity.unauthorizedSceneryDamagingInstallations))

theorem generalProhibitionAppliesInKeyZone (activity : DuotianActivities)
    (prohibited : duotianActivityProhibited false activity = true) :
    duotianActivityProhibited true activity = true := by
  simp [duotianActivityProhibited] at prohibited ⊢
  simp [prohibited]

example : duotianActivityProhibited true ⟨false, false, false, false, false, true, false⟩ = true := by decide
example : duotianActivityProhibited false ⟨false, false, false, false, false, true, false⟩ = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市垛田保护条例»


/- 《泰州市垛田保护条例》
泰州市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市垛田保护条例».Extra3

/- 原文
第三条　本条例所称垛田，又称垎田、垎岸等，是指在本市里下河地区人工开挖网状深沟，扒取湖荡、沼泽泥土堆垒形成，多面环水、水田交错、形态各异的垛状农田，以及与之相关的传统农业系统、生态系统和文化自然景观。
-/

/- 垛田定义。垛状农田以里下河地域、形成方式和形态为要素，相关传统农业系统、生态系统及文化自然景观也在定义内 -/
def qualifiesAsDuoField (inLixiahe artificialNetworkDitches piledLakeOrMarshSoil
    waterOnSeveralSides interspersedPaddies moundFarmland : Bool) : Bool :=
  inLixiahe && artificialNetworkDitches && piledLakeOrMarshSoil &&
    waterOnSeveralSides && interspersedPaddies && moundFarmland

def fallsWithinDuoFieldDefinition (qualifyingFarmland associatedAgriculture
    associatedEcology associatedLandscape : Bool) : Bool :=
  qualifyingFarmland || associatedAgriculture || associatedEcology || associatedLandscape

theorem associatedEcosystemIncluded (farmland agriculture landscape : Bool) :
    fallsWithinDuoFieldDefinition farmland agriculture true landscape = true := by
  simp [fallsWithinDuoFieldDefinition]

example : qualifiesAsDuoField true true true true true true = true := by decide
example : qualifiesAsDuoField false true true true true true = false := by decide
example : fallsWithinDuoFieldDefinition false false false false = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市垛田保护条例».Extra3
