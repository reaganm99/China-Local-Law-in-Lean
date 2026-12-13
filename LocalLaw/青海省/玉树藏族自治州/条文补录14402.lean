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

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第四十九条（节选）　本条例自2024年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ac4fad5f85f_49 := reached 20240901
theorem rule_1ac4fad5f85f_49 (d : Nat) (h : check_1ac4fad5f85f_49 d) (later : Nat) (le : d ≤ later) :
    check_1ac4fad5f85f_49 later := reached_later h le
example : ¬ check_1ac4fad5f85f_49 20240831 ∧ check_1ac4fad5f85f_49 20240901 := by
  unfold check_1ac4fad5f85f_49 reached
  decide

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第二十四条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c31caf11170d_24 := reached 20250101
theorem rule_c31caf11170d_24 (d : Nat) (h : check_c31caf11170d_24 d) (later : Nat) (le : d ≤ later) :
    check_c31caf11170d_24 later := reached_later h le
example : ¬ check_c31caf11170d_24 20241231 ∧ check_c31caf11170d_24 20250101 := by
  unfold check_c31caf11170d_24 reached
  decide

end LocalLaw.Supplement
