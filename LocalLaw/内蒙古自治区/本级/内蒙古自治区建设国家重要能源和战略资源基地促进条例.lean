import Std

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区建设国家重要能源和战略资源基地促进条例»

/- 原文
第四十五条　在开采战略资源的同时，对具有工业价值的共生和伴生矿产应当统一规划，综合开采，综合利用，防止浪费；对暂时不能综合开采或者必须同时采出而暂时还不能综合利用的矿产以及含有有用组分的尾矿，应当采取有效的保护措施，防止损失破坏。
-/

/- 战略资源开采中的矿产及尾矿。对暂不能综合开采的矿产、必须同时采出但暂不能综合利用的矿产、有用组分尾矿采取保护措施。 -/
def mineralProtectionRequired (temporarilyCannotMine mustExtractTogether
    temporarilyCannotUse tailingsWithUsefulComponents : Bool) : Bool :=
  temporarilyCannotMine || (mustExtractTogether && temporarilyCannotUse) ||
    tailingsWithUsefulComponents

theorem needsProtectionOfMinerals (mustExtractTogether temporarilyCannotUse : Bool) :
    mineralProtectionRequired false mustExtractTogether temporarilyCannotUse false =
      (mustExtractTogether && temporarilyCannotUse) := by
  simp [mineralProtectionRequired]

example : mineralProtectionRequired false true true false = true := by decide
example : mineralProtectionRequired false false true false = false := by decide
example : mineralProtectionRequired false false false true = true := by decide

/- 原文
第五十七条　自治区加强新能源电源规划和电网统筹协调，风电光伏发电等新能源电源项目与配套送出工程应当同步规划、同步实施。
-/

/- 新能源电源项目及配套送出工程。项目与配套送出工程须同时满足同步规划与同步实施。 -/
def coordinationSatisfied (planningSynchronized implementationSynchronized : Bool) : Bool :=
  planningSynchronized && implementationSynchronized

theorem synchronizationAlsoRequiresImplementation (implementationSynchronized : Bool) :
    coordinationSatisfied true implementationSynchronized =
      implementationSynchronized := rfl

example : coordinationSatisfied true true = true := by decide
example : coordinationSatisfied true false = false := by decide
example : coordinationSatisfied false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区建设国家重要能源和战略资源基地促进条例»
