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

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第八十一条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b49fe23c210b_81 := reached 20180701
theorem rule_b49fe23c210b_81 (d : Nat) (h : check_b49fe23c210b_81 d) (later : Nat) (le : d ≤ later) :
    check_b49fe23c210b_81 later := reached_later h le
example : ¬ check_b49fe23c210b_81 20180630 ∧ check_b49fe23c210b_81 20180701 := by
  unfold check_b49fe23c210b_81 reached
  decide

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第六十一条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e661935c6fa3_61 := reached 20200101
theorem rule_e661935c6fa3_61 (d : Nat) (h : check_e661935c6fa3_61 d) (later : Nat) (le : d ≤ later) :
    check_e661935c6fa3_61 later := reached_later h le
example : ¬ check_e661935c6fa3_61 20191231 ∧ check_e661935c6fa3_61 20200101 := by
  unfold check_e661935c6fa3_61 reached
  decide

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第四十二条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e84057daca7b_42 := reached 20210101
theorem rule_e84057daca7b_42 (d : Nat) (h : check_e84057daca7b_42 d) (later : Nat) (le : d ≤ later) :
    check_e84057daca7b_42 later := reached_later h le
example : ¬ check_e84057daca7b_42 20201231 ∧ check_e84057daca7b_42 20210101 := by
  unfold check_e84057daca7b_42 reached
  decide

end LocalLaw.Supplement
