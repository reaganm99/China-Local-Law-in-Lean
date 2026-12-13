import Std

/- 《抚顺市河道管理条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285f9e931ecb
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市河道管理条例»

/- 原文
第七条　河道整治标准：浑河干流，大伙房水库下游至沈阳段为100年至300年一
遇洪水；大伙房水库以上浑河干流、永陵大桥以下苏子河干流为20年至50年一遇洪水；其他河流为5年至20年一遇洪水。
城市主要支流：章党河、东洲河、詹家河、抚西河、将军河、古城子河、拉古河、鲍家河、海新河、葛布东河、葛布西河城市段为100年一遇洪水；其他支流河为50年一遇洪水。
-/

/- 条例所列河道分类与整治防洪标准。以年一遇表示设计洪水重现期，区间含上下限，定值标准以相等表达。 -/
inductive RiverReach where
  | lowerHunToShenyang
  | upperHunOrLowerSuzi
  | otherRiver
  | listedUrbanTributary
  | otherTributary

def meetsFloodReturnPeriod : RiverReach → Nat → Prop
  | .lowerHunToShenyang, years => 100 ≤ years ∧ years ≤ 300
  | .upperHunOrLowerSuzi, years => 20 ≤ years ∧ years ≤ 50
  | .otherRiver, years => 5 ≤ years ∧ years ≤ 20
  | .listedUrbanTributary, years => years = 100
  | .otherTributary, years => years = 50

theorem lowerHunStandardExceedsUpperReachRange (years : Nat)
    (lowerReach : meetsFloodReturnPeriod .lowerHunToShenyang years) :
    ¬ meetsFloodReturnPeriod .upperHunOrLowerSuzi years := by
  intro upperReach
  have minimum : 100 ≤ years := lowerReach.1
  have maximum : years ≤ 50 := upperReach.2
  omega

example : meetsFloodReturnPeriod .lowerHunToShenyang 300 := by
  unfold meetsFloodReturnPeriod
  decide
example : ¬ meetsFloodReturnPeriod .upperHunOrLowerSuzi 51 := by
  unfold meetsFloodReturnPeriod
  decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市河道管理条例»
