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

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第六十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f014f29b09b3_67 (published day : Nat) := reached published day
theorem rule_f014f29b09b3_67 (published d later : Nat) (h : check_f014f29b09b3_67 published d) (le : d ≤ later) :
    check_f014f29b09b3_67 published later := reached_later h le
example : ¬ check_f014f29b09b3_67 20240229 20240228 := by
  unfold check_f014f29b09b3_67 reached
  decide
example : check_f014f29b09b3_67 20240229 20240229 ∧ check_f014f29b09b3_67 20240229 20240301 := by
  unfold check_f014f29b09b3_67 reached
  decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第五十条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5f96acfdd47_50 := reached 20200101
theorem rule_f5f96acfdd47_50 (d : Nat) (h : check_f5f96acfdd47_50 d) (later : Nat) (le : d ≤ later) :
    check_f5f96acfdd47_50 later := reached_later h le
example : ¬ check_f5f96acfdd47_50 20191231 ∧ check_f5f96acfdd47_50 20200101 := by
  unfold check_f5f96acfdd47_50 reached
  decide

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第三十一条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5948e66cd92b_31 := reached 20171001
theorem rule_5948e66cd92b_31 (d : Nat) (h : check_5948e66cd92b_31 d) (later : Nat) (le : d ≤ later) :
    check_5948e66cd92b_31 later := reached_later h le
example : ¬ check_5948e66cd92b_31 20170930 ∧ check_5948e66cd92b_31 20171001 := by
  unfold check_5948e66cd92b_31 reached
  decide

end LocalLaw.Supplement
