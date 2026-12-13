import Std

/- 《包头市湿地保护条例》
包头市人民代表大会常务委员会 · 索引公布日 2014-08-18，施行日 2014-08-18
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市湿地保护条例»

/- 原文
第二十条　除抢险、救灾和居民生活用水外，在湿地取水或者拦截水源，不得影响湿地合理水位或者截断湿地水系与外围水系的联系。
-/

/- 湿地取水和拦截水源。除抢险、救灾和居民生活用水外，在湿地取水或拦截水源时不得影响合理水位或截断与外围水系的联系。 -/
def wetlandWaterViolation (takingOrIntercepting exemptPurpose affectsLevel seversConnection : Bool) :
    Bool :=
  takingOrIntercepting && !exemptPurpose && (affectsLevel || seversConnection)

theorem severingConnectionViolates (affectsLevel : Bool) :
    wetlandWaterViolation true false affectsLevel true = true := by
  cases affectsLevel <;> decide

example : wetlandWaterViolation true false true false = true := by decide
example : wetlandWaterViolation true false false false = false := by decide
example : wetlandWaterViolation true true true true = false := by decide

/- 原文
第二十二条　禁止在湿地保护范围内从事下列行为：
（一） 违反环境保护法律、法规规定，向湿地排放污废水、倾倒固体废弃物或者其他有毒有害污染物的；
（二） 开垦、采石、采砂、取土的；
（三） 捡拾鸟卵以及其他破坏鸟类繁殖的；
（四） 其他破坏湿地的行为。
前款第（二）项规定，因防洪、防汛、抢险采石、采砂、取土的除外。
-/

/- 第一款第（二）项及其例外。湿地保护范围内禁止开垦、采石、采砂、取土。因防洪、防汛、抢险采石、采砂、取土属于例外。 -/
inductive WetlandLandAction where
  | reclaim | quarry | extractSand | takeSoil
  deriving DecidableEq

def landActionProhibited (inProtectedArea emergencyPurpose : Bool)
    (action : WetlandLandAction) : Bool :=
  inProtectedArea && (decide (action = .reclaim) || !emergencyPurpose)

theorem exceptionDistinguishesActions :
    landActionProhibited true true .reclaim = true ∧
      landActionProhibited true true .extractSand = false := by decide

example : landActionProhibited true false .takeSoil = true := by decide
example : landActionProhibited false false .quarry = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市湿地保护条例»
