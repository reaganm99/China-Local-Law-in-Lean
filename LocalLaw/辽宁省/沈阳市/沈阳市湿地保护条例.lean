import Std

/- 《沈阳市湿地保护条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市湿地保护条例»

/- 原文
第三条　本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。
本市行政区域内的湿地主要包括：卧龙湖、仙子湖、獾子洞、辽河、浑河、蒲河等。
-/

/- 湿地定义及本市主要湿地例示。具有显著生态功能的常年或季节性积水地带或水域属于定义范围，但水田及用于养殖的人工水域和滩涂除外 -/
def qualifiesAsWetland (significantFunction standingWaterOrWaterbody perennialOrSeasonal paddy artificialAquacultureWaterOrFlat : Bool) : Bool :=
  significantFunction && standingWaterOrWaterbody && perennialOrSeasonal &&
    !paddy && !artificialAquacultureWaterOrFlat

def namedWetland (name : String) : Bool :=
  ["卧龙湖", "仙子湖", "獾子洞", "辽河", "浑河", "蒲河"].contains name

theorem paddyExcluded : qualifiesAsWetland true true true true false = false := rfl
example : qualifiesAsWetland true true true false false = true := rfl
example : qualifiesAsWetland true true true false true = false := rfl
example : namedWetland "卧龙湖" = true := by decide

/- 原文
第二十三条　区、县（市）自然资源主管部门应当加强湿地有害生物和野生动物疫源疫病防治工作，建立有害生物和野生动物疫病监测、预测和预报体系，制定有害生物防治和生态灾难应急预案。
-/

/- 区县自然资源主管部门的体系及预案义务。专项工作应配套监测、预测、预报体系和有害生物防治及生态灾难应急预案 -/
def wetlandAdministrativePreparation
    (preventionWork monitored forecasted reported pestControlPlan ecologicalEmergencyPlan : Bool) : Bool :=
  preventionWork && monitored && forecasted && reported && pestControlPlan && ecologicalEmergencyPlan

theorem missingEcologicalEmergencyPlan :
    wetlandAdministrativePreparation true true true true true false = false := rfl
example : wetlandAdministrativePreparation true true true true true true = true := rfl
example : wetlandAdministrativePreparation true true true false true true = false := rfl

end LocalLaw.«辽宁省».«沈阳市».«沈阳市湿地保护条例»
