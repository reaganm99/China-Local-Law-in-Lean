import Std

/- 《大连市旅游条例》
大连市人民代表大会常务委员会 · 索引公布日 2022-06-09，施行日 2022-06-09
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市旅游条例»

/- 原文
第三十条　除依法设立的旅行社外，任何单位和个人不得从事"一日游"经营活动。
旅行社从事"一日游"经营活动应当与旅游者签订合同，并提供导游服务。
旅行社应当在"一日游"车辆的醒目位置公示旅行社名称、"一日游"线路、价格和旅游投诉电话。
-/

/- 一日游经营主体、合同及导游。依法设立的旅行社经营一日游仍须与旅游者签订合同并提供导游服务。 -/
def meetsOperatorContractGuideConditions (lawfullyEstablished signedContract guideService : Bool) : Bool :=
  lawfullyEstablished && signedContract && guideService

theorem guideRequiredWithContract (lawfullyEstablished : Bool) :
    meetsOperatorContractGuideConditions lawfullyEstablished true false = false := by
  cases lawfullyEstablished <;> decide

example : meetsOperatorContractGuideConditions true true true = true := by decide
example : meetsOperatorContractGuideConditions false true true = false := by decide

/- 原文
第三十七条　景区经营者销售门票，应当遵守下列规定：
（一）在显著位置标明门票价格等信息，团队票价优惠幅度不得高于限定标准；
（二）不得强行向旅游者销售联票、套票；
（三）不得将门票与索道、观光车、游船等配套服务捆绑销售。 
-/

/- 景区门票销售的四项约束。票价等信息须显著标明，团队优惠不超过适用上限，不得强售联票套票或捆绑配套服务。 -/
def meetsTicketSaleConditions (prominent forcedPackage bundledService : Bool)
    (discount cap : Nat) : Bool :=
  prominent && decide (discount ≤ cap) && !forcedPackage && !bundledService

theorem discountAtCapMeetsConditions (cap : Nat) :
    meetsTicketSaleConditions true false false cap cap = true := by
  simp [meetsTicketSaleConditions]

example : meetsTicketSaleConditions true false false 10 20 = true := by decide
example : meetsTicketSaleConditions true false false 21 20 = false := by decide
example : meetsTicketSaleConditions true false true 10 20 = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市旅游条例»
