import Std

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-03-28
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国消防法》办法»

/- 原文
第五条　县级以上人民政府应当履行《消防法》规定的职责，将公共消防设施建设和消防业务经费纳入本级财政预算，建立消防工作联席会议制度，做好重大火灾事故的应急救援和善后处理工作。
乡（镇）人民政府和街道办事处，应当督促本行政区域内的单位和个人做好消防工作，指导、支持和帮助村（居）民委员会制定防火安全公约，进行防火安全检查，协助做好火灾事故善后处理工作。
-/

/- 限第一款县级以上人民政府本级财政预算。。应同时将公共消防设施建设经费和消防业务经费纳入本级财政预算。 -/
def localBudgetSatisfies (facilityConstruction operatingCosts : Bool) : Bool :=
  facilityConstruction && operatingCosts

theorem budgetAlsoIncludesOperatingCosts (operatingCosts : Bool) :
    localBudgetSatisfies true operatingCosts = operatingCosts := by
  cases operatingCosts <;> rfl

example : localBudgetSatisfies true true = true := rfl
example : localBudgetSatisfies true false = false := rfl

/- 原文
第十二条　县级以上人民政府应当保障国家综合性消防救援队（站）和消防装备等公共消防设施建设所需经费。
-/

/- 限建设所需经费的保障责任。。县级以上人民政府应保障公共消防设施建设所需经费，列举队站和装备两类。 -/
def listedFundingDuty (countyOrAbove station equipment : Bool) : Bool :=
  countyOrAbove && (station || equipment)

theorem listedProjectsAtCountyLevelRequireFunding (countyOrAbove equipment : Bool) :
    listedFundingDuty countyOrAbove true equipment = countyOrAbove := by
  cases countyOrAbove <;> rfl

example : listedFundingDuty true false true = true := rfl
example : listedFundingDuty false true true = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国消防法》办法»
