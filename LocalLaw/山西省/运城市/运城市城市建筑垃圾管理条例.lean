import Std

/- 《运城市城市建筑垃圾管理条例》
运城市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
-/

namespace LocalLaw.«山西省».«运城市».«运城市城市建筑垃圾管理条例»

/- 原文
第三条　本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中产生的弃土、弃料和其他固体废物。
-/

/- 建筑垃圾的定义。区分建设或施工单位的建设拆除活动与居民房屋装修活动，并要求产生物属于弃土、弃料或其他固体废物 -/
inductive WasteOrigin where
  | constructionOrDemolitionByConstructionEntity
  | residentialHouseDecoration
  | other

inductive WasteMaterial where
  | discardedSoil
  | discardedMaterials
  | otherSolidWaste
  | other

def isConstructionWaste (origin : WasteOrigin) (material : WasteMaterial) : Bool :=
  match origin, material with
  | .other, _ | _, .other => false
  | _, _ => true

theorem residentialDecorationSolidWasteQualifies :
    isConstructionWaste .residentialHouseDecoration .otherSolidWaste = true := by decide

example : isConstructionWaste .constructionOrDemolitionByConstructionEntity .discardedSoil = true := by
  decide
example : isConstructionWaste .other .discardedSoil = false := by decide
example : isConstructionWaste .residentialHouseDecoration .other = false := by decide

/- 原文
第十二条　任何单位和个人不得将建筑垃圾混入生活垃圾，不得将危险废物混入建筑垃圾，不得擅自设立弃置场受纳建筑垃圾。
-/

/- 混入垃圾与擅设弃置场的禁止。禁止将建筑垃圾混入生活垃圾、将危险废物混入建筑垃圾和擅设弃置场受纳建筑垃圾 -/
def violatesWasteDisposalProhibition
    (constructionIntoHousehold hazardousIntoConstruction establishesReceivingSite siteAuthorized :
      Bool) : Bool :=
  constructionIntoHousehold || hazardousIntoConstruction ||
    (establishesReceivingSite && !siteAuthorized)

theorem unauthorizedDisposalSiteSuffices (constructionMixed hazardousMixed : Bool) :
    violatesWasteDisposalProhibition constructionMixed hazardousMixed true false = true := by
  cases constructionMixed <;> cases hazardousMixed <;> decide

example : violatesWasteDisposalProhibition false true false false = true := by decide
example : violatesWasteDisposalProhibition false false true true = false := by decide

end LocalLaw.«山西省».«运城市».«运城市城市建筑垃圾管理条例»
