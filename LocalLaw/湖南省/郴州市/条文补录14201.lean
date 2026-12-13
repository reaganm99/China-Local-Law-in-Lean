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

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第三十五条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b8f22303edb_35 := reached 20210101
theorem rule_0b8f22303edb_35 (d : Nat) (h : check_0b8f22303edb_35 d) (later : Nat) (le : d ≤ later) :
    check_0b8f22303edb_35 later := reached_later h le
example : ¬ check_0b8f22303edb_35 20201231 ∧ check_0b8f22303edb_35 20210101 := by
  unfold check_0b8f22303edb_35 reached
  decide

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第四十一条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e11101802d3_41 := reached 20170101
theorem rule_2e11101802d3_41 (d : Nat) (h : check_2e11101802d3_41 d) (later : Nat) (le : d ≤ later) :
    check_2e11101802d3_41 later := reached_later h le
example : ¬ check_2e11101802d3_41 20161231 ∧ check_2e11101802d3_41 20170101 := by
  unfold check_2e11101802d3_41 reached
  decide

end LocalLaw.Supplement
