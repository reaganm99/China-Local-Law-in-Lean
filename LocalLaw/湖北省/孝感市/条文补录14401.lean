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

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第三十八条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eda5b6702c72_38 := reached 20230301
theorem rule_eda5b6702c72_38 (d : Nat) (h : check_eda5b6702c72_38 d) (later : Nat) (le : d ≤ later) :
    check_eda5b6702c72_38 later := reached_later h le
example : ¬ check_eda5b6702c72_38 20230228 ∧ check_eda5b6702c72_38 20230301 := by
  unfold check_eda5b6702c72_38 reached
  decide

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第六十条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43dd72750018_60 := reached 20171101
theorem rule_43dd72750018_60 (d : Nat) (h : check_43dd72750018_60 d) (later : Nat) (le : d ≤ later) :
    check_43dd72750018_60 later := reached_later h le
example : ¬ check_43dd72750018_60 20171031 ∧ check_43dd72750018_60 20171101 := by
  unfold check_43dd72750018_60 reached
  decide

end LocalLaw.Supplement
