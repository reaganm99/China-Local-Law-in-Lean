import Std

/- 《保定市清西陵保护条例》
保定市人民代表大会常务委员会 · 索引公布日 2020-10-10，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
-/

namespace LocalLaw.«河北省».«保定市».«保定市清西陵保护条例»

/- 原文
第六条　清西陵文物保护规划应当纳入国民经济和社会发展规划以及国土空间总体规划、林地保护利用规划、旅游业发展规划，实行统一管理。
-/

/- 清西陵文物保护规划的纳入及管理要求。文物保护规划须纳入四类列明规划，并实行统一管理。 -/
def heritagePlanMeetsRequirements
    (inDevelopment inSpatial inForest inTourism unified : Bool) : Bool :=
  inDevelopment && inSpatial && inForest && inTourism && unified

theorem allPlansStillRequireUnifiedManagement :
    heritagePlanMeetsRequirements true true true true false = false := rfl

example : heritagePlanMeetsRequirements true true true true true = true := rfl
example : heritagePlanMeetsRequirements true true false true true = false := rfl

/- 原文
第十二条　清西陵陵区内下列文物以及与陵寝相关的环境要素，应当重点保护和管理：
（一）陵寝、墓葬、梁格庄行宫、永福寺、泰陵内务府衙署、火焰牌楼、赵公祠以及各陵所属的建筑物、构筑物；
（二）与陵寝相关的实物、文献资料；
（三）古树名木以及风景林木；
（四）陵寝所属的宝山、砂山、案山、朝山、靠山及其自然生态环境；
（五）其他与清西陵相关的地下文物、遗址、人文遗迹。
-/

/- 陵区内纳入重点保护和管理的对象。在陵区内，列明的建筑构筑物、相关实物文献、古树名木及风景林木、陵寝所属山体和自然生态环境、相关地下文物遗址及人文遗迹应重点保护和管理。 -/
inductive HeritageElement where
  | listedSiteOrStructure
  | objectOrDocument (tombRelated : Bool)
  | listedTreeOrScenicWoodland
  | hillOrEcology (belongsToTomb : Bool)
  | undergroundRelicSiteOrTrace (westernTombsRelated : Bool)
  | other

def requiresKeyProtection (inPrecinct : Bool) (element : HeritageElement) : Bool :=
  inPrecinct &&
    match element with
    | .listedSiteOrStructure | .listedTreeOrScenicWoodland => true
    | .objectOrDocument related | .hillOrEcology related
    | .undergroundRelicSiteOrTrace related => related
    | .other => false

theorem relatedDocumentsInPrecinctAreProtected :
    requiresKeyProtection true (.objectOrDocument true) = true := rfl

example : requiresKeyProtection true .listedTreeOrScenicWoodland = true := rfl
example : requiresKeyProtection true (.objectOrDocument false) = false := rfl
example : requiresKeyProtection false .listedSiteOrStructure = false := rfl

end LocalLaw.«河北省».«保定市».«保定市清西陵保护条例»
