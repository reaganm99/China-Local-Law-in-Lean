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

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第四十三条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b11a3c6d4e53_43 := reached 20201201
theorem rule_b11a3c6d4e53_43 (d : Nat) (h : check_b11a3c6d4e53_43 d) (later : Nat) (le : d ≤ later) :
    check_b11a3c6d4e53_43 later := reached_later h le
example : ¬ check_b11a3c6d4e53_43 20201130 ∧ check_b11a3c6d4e53_43 20201201 := by
  unfold check_b11a3c6d4e53_43 reached
  decide

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第四十一条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32942594e3c1_41 := reached 20190501
theorem rule_32942594e3c1_41 (d : Nat) (h : check_32942594e3c1_41 d) (later : Nat) (le : d ≤ later) :
    check_32942594e3c1_41 later := reached_later h le
example : ¬ check_32942594e3c1_41 20190430 ∧ check_32942594e3c1_41 20190501 := by
  unfold check_32942594e3c1_41 reached
  decide

end LocalLaw.Supplement
