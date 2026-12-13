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

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第六十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2c60e2ae236_69 (published day : Nat) := reached published day
theorem rule_e2c60e2ae236_69 (published d later : Nat) (h : check_e2c60e2ae236_69 published d) (le : d ≤ later) :
    check_e2c60e2ae236_69 published later := reached_later h le
example : ¬ check_e2c60e2ae236_69 20240229 20240228 := by
  unfold check_e2c60e2ae236_69 reached
  decide
example : check_e2c60e2ae236_69 20240229 20240229 ∧ check_e2c60e2ae236_69 20240229 20240301 := by
  unfold check_e2c60e2ae236_69 reached
  decide

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第四十五条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e8ce9ade0f5_45 := reached 20200101
theorem rule_1e8ce9ade0f5_45 (d : Nat) (h : check_1e8ce9ade0f5_45 d) (later : Nat) (le : d ≤ later) :
    check_1e8ce9ade0f5_45 later := reached_later h le
example : ¬ check_1e8ce9ade0f5_45 20191231 ∧ check_1e8ce9ade0f5_45 20200101 := by
  unfold check_1e8ce9ade0f5_45 reached
  decide

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第三十七条（节选）　本条例自2017年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_78057e6cea68_37 := reached 20170401
theorem rule_78057e6cea68_37 (d : Nat) (h : check_78057e6cea68_37 d) (later : Nat) (le : d ≤ later) :
    check_78057e6cea68_37 later := reached_later h le
example : ¬ check_78057e6cea68_37 20170331 ∧ check_78057e6cea68_37 20170401 := by
  unfold check_78057e6cea68_37 reached
  decide

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第三十五条（节选）　本条例自2025年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a89886fb643f_35 := reached 20250401
theorem rule_a89886fb643f_35 (d : Nat) (h : check_a89886fb643f_35 d) (later : Nat) (le : d ≤ later) :
    check_a89886fb643f_35 later := reached_later h le
example : ¬ check_a89886fb643f_35 20250331 ∧ check_a89886fb643f_35 20250401 := by
  unfold check_a89886fb643f_35 reached
  decide

end LocalLaw.Supplement
