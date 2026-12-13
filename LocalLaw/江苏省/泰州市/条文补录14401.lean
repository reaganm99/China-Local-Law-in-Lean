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

/- 《泰州市市区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a
原文节选
第二十二条（节选）　本条例自2018年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2141999e58a5_22 := reached 20180801
theorem rule_2141999e58a5_22 (d : Nat) (h : check_2141999e58a5_22 d) (later : Nat) (le : d ≤ later) :
    check_2141999e58a5_22 later := reached_later h le
example : ¬ check_2141999e58a5_22 20180731 ∧ check_2141999e58a5_22 20180801 := by
  unfold check_2141999e58a5_22 reached
  decide

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第四十条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4aaa91f4290a_40 := reached 20230501
theorem rule_4aaa91f4290a_40 (d : Nat) (h : check_4aaa91f4290a_40 d) (later : Nat) (le : d ≤ later) :
    check_4aaa91f4290a_40 later := reached_later h le
example : ¬ check_4aaa91f4290a_40 20230430 ∧ check_4aaa91f4290a_40 20230501 := by
  unfold check_4aaa91f4290a_40 reached
  decide

end LocalLaw.Supplement
