import Std

/- 《新疆维吾尔自治区边境管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2022-12-08
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区边境管理条例»

/- 原文
第五条　自治区人民政府、兵团以及边境所在的县级以上人民政府、师（市）、团（场）应当完善人防、物防、技防相结合的边境立体化、信息化、智能化防控体系建设，保障运行和维护经费，加大对边境地区交通、通信、电力、文化教育、医疗卫生等基础设施建设的投入。
-/

/- 民生基础设施投入，限交通、通信、电力与文化教育四项。以条载主管主体为前提，核对四项民生基础设施投入是否均有增加。 -/
def civilInfrastructureInvestment (responsible road communications power education : Bool) : Bool :=
  responsible && road && communications && power && education

theorem civilInfrastructureAllIncreased :
    civilInfrastructureInvestment true true true true true = true := rfl

example : civilInfrastructureInvestment true true true true true = true := by decide
example : civilInfrastructureInvestment true true true false true = false := by decide

/- 原文
第十条　自治区人民政府、兵团以及边境所在的县级以上人民政府、师（市）、团（场）应当扶持边境地区产业发展，支持开展边境贸易，对边境地区与邻国依法开展的经济文化交流等活动提供通关便利。
-/

/- 依法开展的对邻国经济文化交流等活动。对来自条例所指边境地区、与邻国开展且依法进行的交流活动，相关主管主体提供通关便利。 -/
def exchangeFacilitationApplies
    (fromRelevantRegion withNeighbor economicOrCultural lawful : Bool) : Bool :=
  fromRelevantRegion && withNeighbor && economicOrCultural && lawful

theorem unlawfulExchangeOutsideScope (region neighbor category : Bool) :
    exchangeFacilitationApplies region neighbor category false = false := by
  simp [exchangeFacilitationApplies]

example : exchangeFacilitationApplies true true true true = true := by decide
example : exchangeFacilitationApplies true false true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区边境管理条例»
