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

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第四十三条（节选）　本条例自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d08131d3167d_43 := reached 20191201
theorem rule_d08131d3167d_43 (d : Nat) (h : check_d08131d3167d_43 d) (later : Nat) (le : d ≤ later) :
    check_d08131d3167d_43 later := reached_later h le
example : ¬ check_d08131d3167d_43 20191130 ∧ check_d08131d3167d_43 20191201 := by
  unfold check_d08131d3167d_43 reached
  decide

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文节选
第二十二条（节选）　本条例自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73100aae5da5_22 := reached 20220601
theorem rule_73100aae5da5_22 (d : Nat) (h : check_73100aae5da5_22 d) (later : Nat) (le : d ≤ later) :
    check_73100aae5da5_22 later := reached_later h le
example : ¬ check_73100aae5da5_22 20220531 ∧ check_73100aae5da5_22 20220601 := by
  unfold check_73100aae5da5_22 reached
  decide

end LocalLaw.Supplement
