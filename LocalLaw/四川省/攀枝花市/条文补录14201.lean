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

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第二十八条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c131f019448e_28 := reached 20251001
theorem rule_c131f019448e_28 (d : Nat) (h : check_c131f019448e_28 d) (later : Nat) (le : d ≤ later) :
    check_c131f019448e_28 later := reached_later h le
example : ¬ check_c131f019448e_28 20250930 ∧ check_c131f019448e_28 20251001 := by
  unfold check_c131f019448e_28 reached
  decide

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第六十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f0735402250_61 (published day : Nat) := reached published day
theorem rule_9f0735402250_61 (published d later : Nat) (h : check_9f0735402250_61 published d) (le : d ≤ later) :
    check_9f0735402250_61 published later := reached_later h le
example : ¬ check_9f0735402250_61 20240229 20240228 := by
  unfold check_9f0735402250_61 reached
  decide
example : check_9f0735402250_61 20240229 20240229 ∧ check_9f0735402250_61 20240229 20240301 := by
  unfold check_9f0735402250_61 reached
  decide

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第四十七条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f6dbdcda5567_47 := reached 20220901
theorem rule_f6dbdcda5567_47 (d : Nat) (h : check_f6dbdcda5567_47 d) (later : Nat) (le : d ≤ later) :
    check_f6dbdcda5567_47 later := reached_later h le
example : ¬ check_f6dbdcda5567_47 20220831 ∧ check_f6dbdcda5567_47 20220901 := by
  unfold check_f6dbdcda5567_47 reached
  decide

end LocalLaw.Supplement
