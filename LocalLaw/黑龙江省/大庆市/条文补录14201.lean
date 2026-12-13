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

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第一百零一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11d725c005da_101 (published day : Nat) := reached published day
theorem rule_11d725c005da_101 (published d later : Nat) (h : check_11d725c005da_101 published d) (le : d ≤ later) :
    check_11d725c005da_101 published later := reached_later h le
example : ¬ check_11d725c005da_101 20240229 20240228 := by
  unfold check_11d725c005da_101 reached
  decide
example : check_11d725c005da_101 20240229 20240229 ∧ check_11d725c005da_101 20240229 20240301 := by
  unfold check_11d725c005da_101 reached
  decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第七十七条（节选）　本条例自2025年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cbae8a51b995_77 := reached 20251101
theorem rule_cbae8a51b995_77 (d : Nat) (h : check_cbae8a51b995_77 d) (later : Nat) (le : d ≤ later) :
    check_cbae8a51b995_77 later := reached_later h le
example : ¬ check_cbae8a51b995_77 20251031 ∧ check_cbae8a51b995_77 20251101 := by
  unfold check_cbae8a51b995_77 reached
  decide

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文节选
第二十一条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c74c73cc40bd_21 := reached 20190601
theorem rule_c74c73cc40bd_21 (d : Nat) (h : check_c74c73cc40bd_21 d) (later : Nat) (le : d ≤ later) :
    check_c74c73cc40bd_21 later := reached_later h le
example : ¬ check_c74c73cc40bd_21 20190531 ∧ check_c74c73cc40bd_21 20190601 := by
  unfold check_c74c73cc40bd_21 reached
  decide

end LocalLaw.Supplement
