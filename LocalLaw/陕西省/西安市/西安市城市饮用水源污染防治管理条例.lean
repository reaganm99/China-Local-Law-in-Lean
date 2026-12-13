import Std

/- 《西安市城市饮用水源污染防治管理条例》
西安市人民代表大会常务委员会 · 索引公布日 2024-07-05，施行日 2024-07-05
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
-/

namespace LocalLaw.«陕西省».«西安市».«西安市城市饮用水源污染防治管理条例»

/- 原文
第六条　城市饮用水地下水源保护区根据水源地所处的位置、水文、地质条件、水体特征、开采方式、污染源的分布和污染物运移特征等进行划定。
-/

/- 城市饮用水地下水源保护区的划定。划定时须考虑条文列举的各项条件，所列因素可以与其他相关因素一并考虑。 -/
def listedFactorsConsidered (location hydrology geology waterBody extraction sourceDistribution pollutantMovement : Bool) : Bool :=
  location && hydrology && geology && waterBody && extraction && sourceDistribution && pollutantMovement

theorem delineationNeedsPollutantMovement (location hydrology geology waterBody extraction sourceDistribution : Bool) :
    listedFactorsConsidered location hydrology geology waterBody extraction sourceDistribution false = false := by
  simp [listedFactorsConsidered]

example : listedFactorsConsidered true true true true true true true = true := by decide
example : listedFactorsConsidered true true false true true true true = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市城市饮用水源污染防治管理条例»
