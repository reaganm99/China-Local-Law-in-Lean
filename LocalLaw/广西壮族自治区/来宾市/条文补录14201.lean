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

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第四十八条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_657404751534_48 := reached 20190101
theorem rule_657404751534_48 (d : Nat) (h : check_657404751534_48 d) (later : Nat) (le : d ≤ later) :
    check_657404751534_48 later := reached_later h le
example : ¬ check_657404751534_48 20181231 ∧ check_657404751534_48 20190101 := by
  unfold check_657404751534_48 reached
  decide

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第三十五条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc5b01ca839c_35 := reached 20211101
theorem rule_cc5b01ca839c_35 (d : Nat) (h : check_cc5b01ca839c_35 d) (later : Nat) (le : d ≤ later) :
    check_cc5b01ca839c_35 later := reached_later h le
example : ¬ check_cc5b01ca839c_35 20211031 ∧ check_cc5b01ca839c_35 20211101 := by
  unfold check_cc5b01ca839c_35 reached
  decide

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第七十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e25c278474b_77 (published day : Nat) := reached published day
theorem rule_7e25c278474b_77 (published d later : Nat) (h : check_7e25c278474b_77 published d) (le : d ≤ later) :
    check_7e25c278474b_77 published later := reached_later h le
example : ¬ check_7e25c278474b_77 20240229 20240228 := by
  unfold check_7e25c278474b_77 reached
  decide
example : check_7e25c278474b_77 20240229 20240229 ∧ check_7e25c278474b_77 20240229 20240301 := by
  unfold check_7e25c278474b_77 reached
  decide

end LocalLaw.Supplement
