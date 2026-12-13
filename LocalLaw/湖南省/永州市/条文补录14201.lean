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

/- 《永州市森林火源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcf6f5a0572a
原文节选
第十一条（节选）　本规定自2024年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0fd0789217bb_11 := reached 20240101
theorem rule_0fd0789217bb_11 (d : Nat) (h : check_0fd0789217bb_11 d) (later : Nat) (le : d ≤ later) :
    check_0fd0789217bb_11 later := reached_later h le
example : ¬ check_0fd0789217bb_11 20231231 ∧ check_0fd0789217bb_11 20240101 := by
  unfold check_0fd0789217bb_11 reached
  decide

/- 《永州市饮用水水源地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530
原文节选
第十五条（节选）　本规定自2021年3月22日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c2142efe1a9_15 := reached 20210322
theorem rule_0c2142efe1a9_15 (d : Nat) (h : check_0c2142efe1a9_15 d) (later : Nat) (le : d ≤ later) :
    check_0c2142efe1a9_15 later := reached_later h le
example : ¬ check_0c2142efe1a9_15 20210321 ∧ check_0c2142efe1a9_15 20210322 := by
  unfold check_0c2142efe1a9_15 reached
  decide

end LocalLaw.Supplement
