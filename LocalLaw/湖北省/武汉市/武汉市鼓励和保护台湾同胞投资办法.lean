import Std

/- 《武汉市鼓励和保护台湾同胞投资办法》
武汉市人民代表大会常务委员会 · 索引公布日 2011-06-30
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市鼓励和保护台湾同胞投资办法»

/- 原文
第二十八条　为台湾同胞投资者和台湾同胞投资企业的台湾籍员工及其随行眷属提供商品和各项服务，与本市居民同等对待。
-/

/- 投资人员及随行眷属商品服务平等待遇。台湾投资者、投资企业台湾籍员工及随行眷属获得与本市居民同等商品和服务待遇 -/
def equalServiceForTaiwanInvestmentParties (taiwanInvestor taiwanEmployeeOfInvestedCompany accompanyingDependent goods services sameTreatmentAsLocalResident : Bool) : Bool :=
  (taiwanInvestor || taiwanEmployeeOfInvestedCompany || accompanyingDependent) && (goods || services) && sameTreatmentAsLocalResident

theorem equalServiceForTaiwanInvestmentPartiesBoundary :
    equalServiceForTaiwanInvestmentParties true true true true true true = true ∧ equalServiceForTaiwanInvestmentParties true true true true true false = false := by decide

example : equalServiceForTaiwanInvestmentParties true true true true true true = true := by decide
example : equalServiceForTaiwanInvestmentParties true true true true true false = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市鼓励和保护台湾同胞投资办法»
