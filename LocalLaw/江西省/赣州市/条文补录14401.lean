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

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第八十一条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cbe634df6daf_81 := reached 20180301
theorem rule_cbe634df6daf_81 (d : Nat) (h : check_cbe634df6daf_81 d) (later : Nat) (le : d ≤ later) :
    check_cbe634df6daf_81 later := reached_later h le
example : ¬ check_cbe634df6daf_81 20180228 ∧ check_cbe634df6daf_81 20180301 := by
  unfold check_cbe634df6daf_81 reached
  decide

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第四十二条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c48223a669e_42 := reached 20230501
theorem rule_7c48223a669e_42 (d : Nat) (h : check_7c48223a669e_42 d) (later : Nat) (le : d ≤ later) :
    check_7c48223a669e_42 later := reached_later h le
example : ¬ check_7c48223a669e_42 20230430 ∧ check_7c48223a669e_42 20230501 := by
  unfold check_7c48223a669e_42 reached
  decide

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第四十五条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0eecf66679a_45 := reached 20201201
theorem rule_f0eecf66679a_45 (d : Nat) (h : check_f0eecf66679a_45 d) (later : Nat) (le : d ≤ later) :
    check_f0eecf66679a_45 later := reached_later h le
example : ¬ check_f0eecf66679a_45 20201130 ∧ check_f0eecf66679a_45 20201201 := by
  unfold check_f0eecf66679a_45 reached
  decide

end LocalLaw.Supplement
