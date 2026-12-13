import Std

/- 《普洱市景迈山古茶林文化景观保护条例》
普洱市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
-/

namespace LocalLaw.«云南省».«普洱市».«普洱市景迈山古茶林文化景观保护条例»

/- 原文
第二条　普洱市景迈山古茶林文化景观（以下简称文化景观）保护区内自然人、法人和非法人组织的有关行为，应当遵守本条例。
-/

/- 行为适用范围。保护区内自然人、法人、非法人组织的有关行为须遵守条例。 -/
def mustObserveLandscapeOrdinance (insideZone relevantConduct naturalPerson legalPerson unincorporated : Bool) : Bool :=
  insideZone && relevantConduct && (naturalPerson || legalPerson || unincorporated)

theorem mustObserveLandscapeOrdinanceBoundary : mustObserveLandscapeOrdinance true true false false true = true := by decide

example : mustObserveLandscapeOrdinance true true false false true = true := by decide
example : mustObserveLandscapeOrdinance false true false false true = false := by decide

/- 原文
第三条　本条例所称文化景观，是指澜沧拉祜族自治县（以下简称澜沧县）惠民镇景迈村、芒景村、芒云村芒云老寨和糯福乡勐宋村等生态环境范围内的古茶树、古树名木、植被、水体、地貌等自然物质与传统民居建筑、历史文物建筑等人类文化长期融合共同形成的有机和谐的景观体。
-/

/- 文化景观定义。文化景观是所述地理生态范围内自然物质与人类文化长期融合共同形成的景观体。 -/
def meetsCulturalLandscapeDefinition (withinNamedSetting naturalElements culturalElements longIntegration : Bool) : Bool :=
  withinNamedSetting && naturalElements && culturalElements && longIntegration

theorem meetsCulturalLandscapeDefinitionBoundary : meetsCulturalLandscapeDefinition true true true true = true := by decide

example : meetsCulturalLandscapeDefinition true true true true = true := by decide
example : meetsCulturalLandscapeDefinition true true true false = false := by decide

end LocalLaw.«云南省».«普洱市».«普洱市景迈山古茶林文化景观保护条例»
