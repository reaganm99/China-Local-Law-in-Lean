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

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第五十条（节选）　本条例自2020年10月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ba7285563b9_50 := reached 20201001
theorem rule_9ba7285563b9_50 (d : Nat) (h : check_9ba7285563b9_50 d) (later : Nat) (le : d ≤ later) :
    check_9ba7285563b9_50 later := reached_later h le
example : ¬ check_9ba7285563b9_50 20200930 ∧ check_9ba7285563b9_50 20201001 := by
  unfold check_9ba7285563b9_50 reached
  decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第五十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_940757cafb8c_56 (published day : Nat) := reached published day
theorem rule_940757cafb8c_56 (published d later : Nat) (h : check_940757cafb8c_56 published d) (le : d ≤ later) :
    check_940757cafb8c_56 published later := reached_later h le
example : ¬ check_940757cafb8c_56 20240229 20240228 := by
  unfold check_940757cafb8c_56 reached
  decide
example : check_940757cafb8c_56 20240229 20240229 ∧ check_940757cafb8c_56 20240229 20240301 := by
  unfold check_940757cafb8c_56 reached
  decide

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eabaa9c45c24_34 (published day : Nat) := reached published day
theorem rule_eabaa9c45c24_34 (published d later : Nat) (h : check_eabaa9c45c24_34 published d) (le : d ≤ later) :
    check_eabaa9c45c24_34 published later := reached_later h le
example : ¬ check_eabaa9c45c24_34 20240229 20240228 := by
  unfold check_eabaa9c45c24_34 reached
  decide
example : check_eabaa9c45c24_34 20240229 20240229 ∧ check_eabaa9c45c24_34 20240229 20240301 := by
  unfold check_eabaa9c45c24_34 reached
  decide

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第三十二条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ccb20c851112_32 := reached 20210101
theorem rule_ccb20c851112_32 (d : Nat) (h : check_ccb20c851112_32 d) (later : Nat) (le : d ≤ later) :
    check_ccb20c851112_32 later := reached_later h le
example : ¬ check_ccb20c851112_32 20201231 ∧ check_ccb20c851112_32 20210101 := by
  unfold check_ccb20c851112_32 reached
  decide

end LocalLaw.Supplement
