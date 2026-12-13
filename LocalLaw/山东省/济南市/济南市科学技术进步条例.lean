import Std

/- 《济南市科学技术进步条例》
济南市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285827b9177b
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
-/

namespace LocalLaw.«山东省».«济南市».«济南市科学技术进步条例»

/- 原文
第二十五条　各专业银行按照国家产业、产品政策扩大科技贷款规模，以高于本市信贷规模的年增长幅度逐年增加。
-/

/- 增长率比较。专业银行依产业产品政策扩大科技贷款，年增长幅度须超过本市信贷年增速。 -/
def techGrowthComplies25 (specializedBank policyCompliant : Bool) (tech city : Int) : Bool :=
  specializedBank && policyCompliant && decide (city < tech)
theorem technologyLoanGrowth25 : techGrowthComplies25 true true 8 7 = true := by decide
example : techGrowthComplies25 true true 9 7 = true := by decide
example : techGrowthComplies25 true true 7 7 = false := by decide

end LocalLaw.«山东省».«济南市».«济南市科学技术进步条例»
