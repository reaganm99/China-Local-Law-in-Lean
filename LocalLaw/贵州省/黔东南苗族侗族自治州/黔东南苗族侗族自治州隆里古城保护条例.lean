import Std

/- 《黔东南苗族侗族自治州隆里古城保护条例》
黔东南苗族侗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
-/

namespace LocalLaw.«贵州省».«黔东南苗族侗族自治州».«黔东南苗族侗族自治州隆里古城保护条例»

/- 原文
第十二条　建设控制地带内进行新建、改建、扩建活动，以及对建（构）筑物进行修缮和外部装饰装修的，应当符合保护规划，其色调、高度、体量和建筑风格应当与核心保护区风貌相协调。
-/

/- 隆里古城建设控制地带内的建设及修缮装修。符合保护规划，并在色调、高度、体量、建筑风格方面与核心保护区协调。 -/
def meetsConstructionRequirements (plan color height volume style : Bool) : Bool :=
  plan && color && height && volume && style

theorem incompatibleHeightFails (plan color volume style : Bool) :
    meetsConstructionRequirements plan color false volume style = false := by
  simp [meetsConstructionRequirements]

example : meetsConstructionRequirements true true true true true = true := by decide
example : meetsConstructionRequirements true true true false true = false := by decide

/- 原文
第二十五条　隆里古城内的历史建筑，在不改变主体结构和外观风貌、不危害建筑及其附属设施安全的前提下，可以进行活化利用。
鼓励利用历史建筑展示非物质文化遗产、开展民俗民间文艺表演等，传承民族民间文化。
-/

/- 隆里古城内历史建筑的活化利用。活化利用不得改变主体结构或者外观风貌，也不得危害建筑及其附属设施安全。 -/
def meetsAdaptiveReuseConditions
    (structureUnchanged appearanceUnchanged buildingSafe facilitiesSafe : Bool) : Bool :=
  structureUnchanged && appearanceUnchanged && buildingSafe && facilitiesSafe

theorem ancillarySafetyRequired (structureUnchanged appearanceUnchanged buildingSafe : Bool) :
    meetsAdaptiveReuseConditions structureUnchanged appearanceUnchanged buildingSafe false =
      false := by
  simp [meetsAdaptiveReuseConditions]

example : meetsAdaptiveReuseConditions true true true true = true := by decide
example : meetsAdaptiveReuseConditions true false true true = false := by decide

end LocalLaw.«贵州省».«黔东南苗族侗族自治州».«黔东南苗族侗族自治州隆里古城保护条例»


/- 《黔东南苗族侗族自治州隆里古城保护条例》
黔东南苗族侗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
-/

namespace LocalLaw.«贵州省».«黔东南苗族侗族自治州».«黔东南苗族侗族自治州隆里古城保护条例».Extra28

/- 原文
第二十八条　每年正月元宵节所在周为隆里古城保护活动周。
-/

/- 保护活动周的农历锚点。每年正月元宵节所在的周为隆里古城保护活动周 -/
def longliProtectionWeek (year week lanternFestivalYear lanternFestivalWeek : Nat) : Bool :=
  decide (year = lanternFestivalYear ∧ week = lanternFestivalWeek)

theorem longliLanternFestivalWeek (year week : Nat) :
    longliProtectionWeek year week year week = true := by simp [longliProtectionWeek]

example : longliProtectionWeek 2027 8 2027 8 = true := by decide
example : longliProtectionWeek 2027 7 2027 8 = false := by decide

end LocalLaw.«贵州省».«黔东南苗族侗族自治州».«黔东南苗族侗族自治州隆里古城保护条例».Extra28
