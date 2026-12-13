import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第十九条（节选）　黄河涵闸、虹吸、提灌站工程的管理范围：从工程上游防冲槽起至下游防冲槽以下一百米（包括渠堤外侧各二十五米）。
黄河工程渠堤外侧的管理范围
-/
-- 黄河工程渠堤外侧的管理范围。限涵闸、虹吸和提灌站，纵向在上游防冲槽至下游防冲槽以下一百米的范围内，只核对渠堤两侧分别向外二十五米的部分。
def yellowRiverCanal_c05832e41427_19 (listedProject longitudinallyInside : Bool) (externalDistanceM : Nat) : Bool :=
  listedProject && longitudinallyInside && decide (externalDistanceM ≤ 25)
theorem rule_c05832e41427_19 : yellowRiverCanal_c05832e41427_19 true true 25 = true ∧ yellowRiverCanal_c05832e41427_19 true true 26 = false := by decide
example : yellowRiverCanal_c05832e41427_19 true true 25 = true := by decide
example : yellowRiverCanal_c05832e41427_19 true true 0 = true := by decide
example : yellowRiverCanal_c05832e41427_19 true true 26 = false := by decide
example : yellowRiverCanal_c05832e41427_19 false true 1 = false := by decide
example : yellowRiverCanal_c05832e41427_19 true false 20 = false := by decide

end LocalLaw.Supplement
