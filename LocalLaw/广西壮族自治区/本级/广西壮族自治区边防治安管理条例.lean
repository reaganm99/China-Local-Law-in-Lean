import Std

/- 《广西壮族自治区边防治安管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2023-11-24，施行日 2023-11-24
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区边防治安管理条例»

/- 原文
第四条　自治区人民政府和边境地区、沿海地区设区的市、县级人民政府，应当将推动边境地区、沿海地区加快发展的目标、任务以及保障措施等内容纳入国民经济和社会发展规划，并组织实施。
自治区人民政府和边境地区、沿海地区设区的市、县级人民政府，应当制定扶持边境地区、沿海地区产业发展和有利于开展边境贸易的优惠政策，加大对边境地区、沿海地区财政支持的力度和交通、通信、电力等基础设施建设的投入。
-/

/- 自治区人民政府及边境或沿海地区设区的市、县级人民政府的区域发展规划和实施职责。应将加快发展的目标、任务及保障措施纳入国民经济和社会发展规划并组织实施。 -/
def developmentPlanningSatisfied (covered goals tasks measures implementation : Bool) : Bool :=
  !covered || (goals && tasks && measures && implementation)

theorem regionalDevelopmentPlanningDuty (goals tasks measures implementation : Bool) :
    developmentPlanningSatisfied true goals tasks measures implementation = true ↔
    goals = true ∧ tasks = true ∧ measures = true ∧ implementation = true := by
  cases goals <;> cases tasks <;> cases measures <;> cases implementation <;>
    decide

example : developmentPlanningSatisfied true true true true true = true := by decide
example : developmentPlanningSatisfied true true true false true = false := by decide

/- 原文
第五条　自治区应当采取有效措施改善边境地区、沿海地区生产生活条件，加大对边境地区、沿海地区村屯、居民的扶持，支持边境地区、沿海地区居民发展生产，促进边防稳固。
-/

/- 自治区改善边境和沿海地区生产生活条件的职责。应采取有效措施改善生产生活条件，加大对村屯和居民的扶持，并支持居民发展生产。 -/
def localDevelopmentSupport (conditions villageSupport residentSupport productionSupport : Bool) : Bool :=
  conditions && villageSupport && residentSupport && productionSupport

theorem residentSupportRequired (conditions villageSupport productionSupport : Bool) :
    localDevelopmentSupport conditions villageSupport false productionSupport = false := by
  simp [localDevelopmentSupport]

example : localDevelopmentSupport true true true true = true := by decide
example : localDevelopmentSupport true true false true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区边防治安管理条例»
