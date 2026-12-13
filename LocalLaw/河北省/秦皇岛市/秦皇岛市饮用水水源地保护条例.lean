import Std

/- 《秦皇岛市饮用水水源地保护条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-12-02，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市饮用水水源地保护条例»

/- 原文
第二十四条　市、县级人民政府应当采取建设水源涵养林、水土保持林和人工湿地等生态保护措施，保护饮用水水源和水质。
饮用水水源保护区内的林地和林地上的森林，应当划定为公益林，除科研、防治病虫害、建设护林防火设施、营造生物防火隔离带、遭受自然灾害等法定原因外，只能进行抚育、更新和低质低效林改造性质的采伐。
河流、湖泊、水库饮用水水源所在地县级人民政府应当在饮用水水源地的河流、湖泊、水库岸线和河流、支流、沟渠入湖泊口、水库口等重要区域建设生态沟渠、地表径流集蓄池等生态治理工程，拦截初期雨水径流和陆域面源污染，净化河流、湖泊、水库入水水质。
-/

/- 第二十四条第三款。有河流、湖泊或者水库饮用水水源的所在地县级人民政府，对所列岸线、入水口等重要区域负有生态治理工程建设职责。 -/
inductive DrinkingWaterSource24 where
  | river | lake | reservoir | other

def ecologicalProjectRequired24 (source : DrinkingWaterSource24)
    (hostCountyGovernment importantArea : Bool) : Bool :=
  let listedSource := match source with
    | .river | .lake | .reservoir => true
    | .other => false
  listedSource && hostCountyGovernment && importantArea

theorem listedSurfaceSourceProjectRequired (source : DrinkingWaterSource24)
    (listed : source = .river ∨ source = .lake ∨ source = .reservoir) :
    ecologicalProjectRequired24 source true true = true := by
  rcases listed with h | h | h <;> subst source <;> rfl

example : ecologicalProjectRequired24 .river true true = true := rfl
example : ecologicalProjectRequired24 .reservoir false true = false := rfl
example : ecologicalProjectRequired24 .lake true false = false := rfl

/- 原文
第二十五条　市、县级人民政府应当加强饮用水水源地城乡环境综合整治，完善城乡生活污水、生活垃圾处理设施，防止生活污水、生活垃圾污染饮用水水源。饮用水水源保护区、准保护区内村庄的生活垃圾以及未进入公共管网的生活污水应当统一收集，并在保护区、准保护区外处置和达标排放。饮用水水源保护区、准保护区内的村民委员会负责村内生活垃圾、生活污水收集设施的日常管理。
农业农村主管部门负责指导饮用水水源保护区、准保护区内化肥、农膜及准保护区内农药等的使用，推广农作物病虫害绿色防控等先进农业生产技术，发展绿色农业，推广生态农业；鼓励和支持饮用水水源保护区、准保护区内易发生水土流失的区域发展有利于水土保持的农业经济。
林业主管部门应当加强对饮用水水源保护区内森林资源保护的监督管理和林业生产化肥使用情况的指导。
在饮用水水源保护区内不得使用农药，在准保护区内提倡使用低毒生物农药。
-/

/- 第二十五条第一款第二句。饮用水水源保护区、准保护区内村庄的生活垃圾及未进入公共管网的生活污水，应统一收集、在两类区外处置和达标排放。 -/
inductive VillageWaste25 where
  | householdGarbage | householdSewage (inPublicSewer : Bool)

def villageCollectionAndDisposalRequired25 (inVillage inProtectionZone inBufferZone : Bool)
    (waste : VillageWaste25) : Bool :=
  let coveredWaste := match waste with
    | .householdGarbage => true
    | .householdSewage inPublicSewer => !inPublicSewer
  inVillage && (inProtectionZone || inBufferZone) && coveredWaste

theorem publicSewerDoesNotExemptVillageWaste (inProtectionZone inBufferZone : Bool)
    (covered : (inProtectionZone || inBufferZone) = true) :
    villageCollectionAndDisposalRequired25 true inProtectionZone inBufferZone .householdGarbage = true := by
  simp [villageCollectionAndDisposalRequired25, covered]

example : villageCollectionAndDisposalRequired25 true false true (.householdSewage false) = true := rfl
example : villageCollectionAndDisposalRequired25 true false true (.householdSewage true) = false := rfl
example : villageCollectionAndDisposalRequired25 true false false .householdGarbage = false := rfl

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市饮用水水源地保护条例»
