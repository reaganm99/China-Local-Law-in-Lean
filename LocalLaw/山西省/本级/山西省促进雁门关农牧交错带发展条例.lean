import Std

/- 《山西省促进雁门关农牧交错带发展条例》
山西省人民代表大会常务委员会 · 索引公布日 2019-11-29，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
-/

namespace LocalLaw.«山西省».«本级».«山西省促进雁门关农牧交错带发展条例»

/- 原文
第十五条　雁门关农牧交错带内设区的市、县（市、区）人民政府应当对适宜耕种的农田坡度以下的缓坡耕地、破碎耕地进行连片整治，达到机械耕作和规模经营条件，发展有机旱作农业，推广抗旱节水优良有机杂粮品种，建设集雨补灌、节水灌溉等设施，推广艺机一体化耕作技术，培育有机旱作农业品牌。
-/

/- 带内地方政府的耕地连片整治。带内设区的市或县级政府对条文所列适宜耕地进行连片整治，达到机械耕作和规模经营条件。 -/
def landConsolidationOutcome (mechanizedCultivation largeScaleOperation : Bool) : Bool :=
  mechanizedCultivation && largeScaleOperation

theorem consolidatedLandSupportsBothUses (mechanizedCultivation largeScaleOperation : Bool)
    (h : landConsolidationOutcome mechanizedCultivation largeScaleOperation = true) :
    mechanizedCultivation = true ∧ largeScaleOperation = true := by
  simpa [landConsolidationOutcome] using h

example : landConsolidationOutcome true true = true := by decide
example : landConsolidationOutcome true false = false := by decide

/- 原文
第三十一条　省人民政府和雁门关农牧交错带内设区的市、县（市、区）人民政府应当制定并实施农业支持保护、饲草种植、草食畜养殖、畜禽良种推广、畜禽粪污资源化利用、农机购置、生态保护补贴等扶持政策。
-/

/- 扶持政策义务的政府范围。省人民政府以及交错带内设区的市、县（市、区）人民政府承担扶持政策制定和实施义务。 -/
inductive SupportGovernment where
  | provincial
  | prefectureLevelCity
  | countyLevel
  | other

def owesSupportPolicy : SupportGovernment → Bool → Bool
  | .provincial, _ => true
  | .prefectureLevelCity, inZone => inZone
  | .countyLevel, inZone => inZone
  | .other, _ => false

theorem localSupportRequiresLocationInZone (inZone : Bool)
    (h : owesSupportPolicy .prefectureLevelCity inZone = true ∨
      owesSupportPolicy .countyLevel inZone = true) : inZone = true := by
  simpa [owesSupportPolicy] using h

example : owesSupportPolicy .countyLevel true = true := by decide
example : owesSupportPolicy .prefectureLevelCity false = false := by decide

end LocalLaw.«山西省».«本级».«山西省促进雁门关农牧交错带发展条例»
