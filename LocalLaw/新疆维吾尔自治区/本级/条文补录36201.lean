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

/- 《新疆维吾尔自治区执行中华人民共和国婚姻法的补充规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6bb20f612c55
原文节选
第十一条（节选）　本规定自1981年１月１日起与中华人民共和国婚姻法同时施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_886bbaeca13d_11 := reached 19810101
theorem rule_886bbaeca13d_11 (d : Nat) (h : check_886bbaeca13d_11 d) (later : Nat) (le : d ≤ later) :
    check_886bbaeca13d_11 later := reached_later h le
example : ¬ check_886bbaeca13d_11 19801231 ∧ check_886bbaeca13d_11 19810101 := by
  unfold check_886bbaeca13d_11 reached
  decide

end LocalLaw.Supplement
