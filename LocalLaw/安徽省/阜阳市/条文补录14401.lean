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

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第四十六条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9747cfaed074_46 := reached 20200101
theorem rule_9747cfaed074_46 (d : Nat) (h : check_9747cfaed074_46 d) (later : Nat) (le : d ≤ later) :
    check_9747cfaed074_46 later := reached_later h le
example : ¬ check_9747cfaed074_46 20191231 ∧ check_9747cfaed074_46 20200101 := by
  unfold check_9747cfaed074_46 reached
  decide

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第三十九条（节选）　本条例自2021年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52420e97313a_39 := reached 20210801
theorem rule_52420e97313a_39 (d : Nat) (h : check_52420e97313a_39 d) (later : Nat) (le : d ≤ later) :
    check_52420e97313a_39 later := reached_later h le
example : ¬ check_52420e97313a_39 20210731 ∧ check_52420e97313a_39 20210801 := by
  unfold check_52420e97313a_39 reached
  decide

end LocalLaw.Supplement
