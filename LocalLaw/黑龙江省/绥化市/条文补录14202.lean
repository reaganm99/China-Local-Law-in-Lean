import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第九十三条（节选）　本条例自2017年4月7日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6afa2c987780_93 := reached 20170407
theorem rule_6afa2c987780_93 (d : Nat) (h : check_6afa2c987780_93 d) (later : Nat) (le : d ≤ later) :
    check_6afa2c987780_93 later := reached_later h le
example : ¬ check_6afa2c987780_93 20170406 ∧ check_6afa2c987780_93 20170407 := by
  unfold check_6afa2c987780_93 reached
  decide

end LocalLaw.Supplement
