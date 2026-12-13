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

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第四十二条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97f6520b1cbd_42 := reached 20200101
theorem rule_97f6520b1cbd_42 (d : Nat) (h : check_97f6520b1cbd_42 d) (later : Nat) (le : d ≤ later) :
    check_97f6520b1cbd_42 later := reached_later h le
example : ¬ check_97f6520b1cbd_42 20191231 ∧ check_97f6520b1cbd_42 20200101 := by
  unfold check_97f6520b1cbd_42 reached
  decide

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第三十七条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7e8ba34d264_37 := reached 20230901
theorem rule_c7e8ba34d264_37 (d : Nat) (h : check_c7e8ba34d264_37 d) (later : Nat) (le : d ≤ later) :
    check_c7e8ba34d264_37 later := reached_later h le
example : ¬ check_c7e8ba34d264_37 20230831 ∧ check_c7e8ba34d264_37 20230901 := by
  unfold check_c7e8ba34d264_37 reached
  decide

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第四十九条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ddf28d3f5e0_49 := reached 20200101
theorem rule_6ddf28d3f5e0_49 (d : Nat) (h : check_6ddf28d3f5e0_49 d) (later : Nat) (le : d ≤ later) :
    check_6ddf28d3f5e0_49 later := reached_later h le
example : ¬ check_6ddf28d3f5e0_49 20191231 ∧ check_6ddf28d3f5e0_49 20200101 := by
  unfold check_6ddf28d3f5e0_49 reached
  decide

end LocalLaw.Supplement
