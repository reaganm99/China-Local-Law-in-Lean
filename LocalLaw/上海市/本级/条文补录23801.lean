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

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第九十一条（节选）　本条例2021年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52431c4bad2c_91 := reached 20211201
theorem rule_52431c4bad2c_91 (d : Nat) (h : check_52431c4bad2c_91 d) (later : Nat) (le : d ≤ later) :
    check_52431c4bad2c_91 later := reached_later h le
example : ¬ check_52431c4bad2c_91 20211130 ∧ check_52431c4bad2c_91 20211201 := by
  unfold check_52431c4bad2c_91 reached
  decide

end LocalLaw.Supplement
