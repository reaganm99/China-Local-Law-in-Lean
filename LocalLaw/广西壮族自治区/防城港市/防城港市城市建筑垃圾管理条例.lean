import Std

/- 《防城港市城市建筑垃圾管理条例》
防城港市人民代表大会常务委员会 · 索引公布日 2021-04-18，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
-/

namespace LocalLaw.«广西壮族自治区».«防城港市».«防城港市城市建筑垃圾管理条例»

/- 原文
第三条　本条例所称建筑垃圾，是指新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及土石方作业、装饰装修房屋过程中产生的弃土、弃料和其他固体废物。
前款规定的建筑垃圾中属于危险废物的，依照相关法律、法规的规定处理。
-/

/- 建筑垃圾定义和危险废物处理分流。规定活动产生的弃土弃料或其他固体废物属于建筑垃圾，其中危险废物另依相关法律法规处理 -/
def isConstructionWaste (listedActivity discardedSoil discardedMaterials otherSolidWaste : Bool) : Bool :=
  listedActivity && (discardedSoil || discardedMaterials || otherSolidWaste)

def needsHazardousWasteRules (constructionWaste hazardous : Bool) : Bool :=
  constructionWaste && hazardous

theorem hazardousConstructionWasteRemainsClassified (soil materials otherSolid : Bool)
    (classified : isConstructionWaste true soil materials otherSolid = true) :
    needsHazardousWasteRules (isConstructionWaste true soil materials otherSolid) true = true := by
  simp [needsHazardousWasteRules, classified]

example : needsHazardousWasteRules (isConstructionWaste true false true false) true = true := by decide
example : isConstructionWaste false true true true = false := by decide

/- 原文
第二十条　禁止将建筑垃圾交由未取得建筑垃圾运输许可的企业或者个人运输。
-/

/- 建筑垃圾委托运输。不得将建筑垃圾交给缺少建筑垃圾运输许可的企业或个人运输 -/
def forbiddenWasteEntrustment (entrustedForTransport constructionWaste holdsPermit : Bool) : Bool :=
  entrustedForTransport && constructionWaste && !holdsPermit

theorem unlicensedConstructionWasteEntrustmentForbidden
    (entrusted constructionWaste : Bool) :
    forbiddenWasteEntrustment entrusted constructionWaste false = (entrusted && constructionWaste) := by
  simp [forbiddenWasteEntrustment]

example : forbiddenWasteEntrustment true true false = true := by decide
example : forbiddenWasteEntrustment true true true = false := by decide

/- 原文
第二十三条　禁止在下列区域设置建筑垃圾消纳场：
（一）饮用水水源保护区、重要水源涵养地；
（二）永久基本农田和生态公益林地；
（三）河流、湖泊、水库、渠道、海岸带等保护范围；
（四）自然保护区、风景名胜区、湿地公园、森林公园；
（五）溶洞区、活动断层等地质灾害危险区；
（六）泄洪道及其周边区域；
（七）公路、铁路沿线保护范围；
（八）法律、法规规定的其他区域。
-/

/- 建筑垃圾消纳场选址禁区。选址落入任何列举保护范围、危险区或其他法定禁设区即触发禁止 -/
def disposalSiteForbidden (waterSupply farmlandOrForest protectedWaters
    protectedPark geologicalHazard floodway roadRailProtection otherStatutory : Bool) : Bool :=
  waterSupply || farmlandOrForest || protectedWaters || protectedPark ||
    geologicalHazard || floodway || roadRailProtection || otherStatutory

theorem floodwayAloneBarsDisposalSite (roadRail other : Bool) :
    disposalSiteForbidden false false false false false true roadRail other = true := by
  simp [disposalSiteForbidden]

example : disposalSiteForbidden false false false false false false false true = true := by decide
example : disposalSiteForbidden false false false false false false false false = false := by decide

end LocalLaw.«广西壮族自治区».«防城港市».«防城港市城市建筑垃圾管理条例»
