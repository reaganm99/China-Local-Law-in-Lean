import Std

/- 《抚顺市促进旅游产业发展条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2020-08-05，施行日 2020-08-05
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市促进旅游产业发展条例»

/- 原文
第二十条　任何单位和个人都有义务保护旅游资源，不得在旅游景区（点）或者已经规划但尚未开发利用的旅游资源地域内建设对环境有害的项目，不得建设损害景观的设施；建设与旅游有关的其他设施或者项目，其污染物排放不得超过国家或者地方规定的排放标准。
禁止在旅游景区（点）或者已经评估认定但尚未开发利用的旅游资源地域内擅自进行采石、开矿、挖沙、埋坟、砍伐林木等破坏环境、文物或者自然资源的行为。
-/

/- 第一款关于有害项目和损害景观设施的建设限制。旅游景区（点）以及已规划尚未开发利用的旅游资源地域是该项建设限制适用的两类地域 -/
def HarmfulTourismConstructionForbidden (inScenicArea plannedUndeveloped
    harmfulProject landscapeDamage : Bool) : Prop :=
  (inScenicArea = true ∨ plannedUndeveloped = true) ∧
    (harmfulProject = true ∨ landscapeDamage = true)

theorem planned_undeveloped_area_protects_landscape (inScenicArea harmfulProject : Bool) :
    HarmfulTourismConstructionForbidden inScenicArea true harmfulProject true := by
  simp [HarmfulTourismConstructionForbidden]

example : HarmfulTourismConstructionForbidden true false true false := by
  simp [HarmfulTourismConstructionForbidden]

example : ¬ HarmfulTourismConstructionForbidden true true false false := by
  simp [HarmfulTourismConstructionForbidden]

/- 原文
第二十四条　旅游购物场所应当向旅游者提供有关商品或者服务的真实信息，明码标价，公平交易，不得做引人误解的虚假宣传，不得欺骗、诱导旅游者消费，不得强制旅游者进行交易。
-/

/- 旅游购物场所的告知及交易义务。应提供真实信息、明码标价、公平交易，并排除条文明列的宣传和交易行为 -/
def TourismShopConditions (truthfulInfo postedPrices fairDealing misleadingAds
    deceptiveOrInducedConsumption forcedTransaction : Bool) : Prop :=
  truthfulInfo = true ∧ postedPrices = true ∧ fairDealing = true ∧ misleadingAds = false ∧
    deceptiveOrInducedConsumption = false ∧ forcedTransaction = false

theorem forced_sales_fail_tourist_shop_requirements
    (information price fairness advertising consumption : Bool) :
    ¬ TourismShopConditions information price fairness advertising consumption true := by
  simp [TourismShopConditions]

example : TourismShopConditions true true true false false false := by
  simp [TourismShopConditions]

example : ¬ TourismShopConditions true true true true false false := by
  simp [TourismShopConditions]

end LocalLaw.«辽宁省».«抚顺市».«抚顺市促进旅游产业发展条例»
