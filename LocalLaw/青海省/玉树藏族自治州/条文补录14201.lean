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

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第六十二条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_210033aa5c82_62 := reached 20240701
theorem rule_210033aa5c82_62 (d : Nat) (h : check_210033aa5c82_62 d) (later : Nat) (le : d ≤ later) :
    check_210033aa5c82_62 later := reached_later h le
example : ¬ check_210033aa5c82_62 20240630 ∧ check_210033aa5c82_62 20240701 := by
  unfold check_210033aa5c82_62 reached
  decide

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第四十九条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2523b0ec3d4b_49 := reached 20231101
theorem rule_2523b0ec3d4b_49 (d : Nat) (h : check_2523b0ec3d4b_49 d) (later : Nat) (le : d ≤ later) :
    check_2523b0ec3d4b_49 later := reached_later h le
example : ¬ check_2523b0ec3d4b_49 20231031 ∧ check_2523b0ec3d4b_49 20231101 := by
  unfold check_2523b0ec3d4b_49 reached
  decide

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第四十九条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_767f05af29a5_49 := reached 20230101
theorem rule_767f05af29a5_49 (d : Nat) (h : check_767f05af29a5_49 d) (later : Nat) (le : d ≤ later) :
    check_767f05af29a5_49 later := reached_later h le
example : ¬ check_767f05af29a5_49 20221231 ∧ check_767f05af29a5_49 20230101 := by
  unfold check_767f05af29a5_49 reached
  decide

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第七十九条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_925c3ed63582_79 := reached 20200901
theorem rule_925c3ed63582_79 (d : Nat) (h : check_925c3ed63582_79 d) (later : Nat) (le : d ≤ later) :
    check_925c3ed63582_79 later := reached_later h le
example : ¬ check_925c3ed63582_79 20200831 ∧ check_925c3ed63582_79 20200901 := by
  unfold check_925c3ed63582_79 reached
  decide

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第四十三条（节选）　本条例自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5548bee23828_43 := reached 20241101
theorem rule_5548bee23828_43 (d : Nat) (h : check_5548bee23828_43 d) (later : Nat) (le : d ≤ later) :
    check_5548bee23828_43 later := reached_later h le
example : ¬ check_5548bee23828_43 20241031 ∧ check_5548bee23828_43 20241101 := by
  unfold check_5548bee23828_43 reached
  decide

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第二十六条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d3a9db63382_26 := reached 20191101
theorem rule_1d3a9db63382_26 (d : Nat) (h : check_1d3a9db63382_26 d) (later : Nat) (le : d ≤ later) :
    check_1d3a9db63382_26 later := reached_later h le
example : ¬ check_1d3a9db63382_26 20191031 ∧ check_1d3a9db63382_26 20191101 := by
  unfold check_1d3a9db63382_26 reached
  decide

end LocalLaw.Supplement
