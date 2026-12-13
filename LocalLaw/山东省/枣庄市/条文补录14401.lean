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

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第四十四条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47f0f1481999_44 := reached 20191001
theorem rule_47f0f1481999_44 (d : Nat) (h : check_47f0f1481999_44 d) (later : Nat) (le : d ≤ later) :
    check_47f0f1481999_44 later := reached_later h le
example : ¬ check_47f0f1481999_44 20190930 ∧ check_47f0f1481999_44 20191001 := by
  unfold check_47f0f1481999_44 reached
  decide

end LocalLaw.Supplement
