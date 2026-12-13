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

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第四十二条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb4b1286092b_42 := reached 20210101
theorem rule_eb4b1286092b_42 (d : Nat) (h : check_eb4b1286092b_42 d) (later : Nat) (le : d ≤ later) :
    check_eb4b1286092b_42 later := reached_later h le
example : ¬ check_eb4b1286092b_42 20201231 ∧ check_eb4b1286092b_42 20210101 := by
  unfold check_eb4b1286092b_42 reached
  decide

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第四十七条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9205a9b4e796_47 := reached 20190101
theorem rule_9205a9b4e796_47 (d : Nat) (h : check_9205a9b4e796_47 d) (later : Nat) (le : d ≤ later) :
    check_9205a9b4e796_47 later := reached_later h le
example : ¬ check_9205a9b4e796_47 20181231 ∧ check_9205a9b4e796_47 20190101 := by
  unfold check_9205a9b4e796_47 reached
  decide

end LocalLaw.Supplement
