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

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第三十条（节选）　本条例于1994年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa7ebbb6ff91_30 := reached 19940101
theorem rule_aa7ebbb6ff91_30 (d : Nat) (h : check_aa7ebbb6ff91_30 d) (later : Nat) (le : d ≤ later) :
    check_aa7ebbb6ff91_30 later := reached_later h le
example : ¬ check_aa7ebbb6ff91_30 19931231 ∧ check_aa7ebbb6ff91_30 19940101 := by
  unfold check_aa7ebbb6ff91_30 reached
  decide

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第三十三条（节选）　本条例自2017年8月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed8ac5f24ffd_33 := reached 20170801
theorem rule_ed8ac5f24ffd_33 (d : Nat) (h : check_ed8ac5f24ffd_33 d) (later : Nat) (le : d ≤ later) :
    check_ed8ac5f24ffd_33 later := reached_later h le
example : ¬ check_ed8ac5f24ffd_33 20170731 ∧ check_ed8ac5f24ffd_33 20170801 := by
  unfold check_ed8ac5f24ffd_33 reached
  decide

end LocalLaw.Supplement
