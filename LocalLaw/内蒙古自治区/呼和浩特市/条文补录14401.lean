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

/- 《呼和浩特市促进中医药发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
原文节选
第二十一条（节选）　本办法自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_12f800b63261_21 := reached 20191201
theorem rule_12f800b63261_21 (d : Nat) (h : check_12f800b63261_21 d) (later : Nat) (le : d ≤ later) :
    check_12f800b63261_21 later := reached_later h le
example : ¬ check_12f800b63261_21 20191130 ∧ check_12f800b63261_21 20191201 := by
  unfold check_12f800b63261_21 reached
  decide

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第三十一条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd4f3347fa18_31 := reached 20230101
theorem rule_fd4f3347fa18_31 (d : Nat) (h : check_fd4f3347fa18_31 d) (later : Nat) (le : d ≤ later) :
    check_fd4f3347fa18_31 later := reached_later h le
example : ¬ check_fd4f3347fa18_31 20221231 ∧ check_fd4f3347fa18_31 20230101 := by
  unfold check_fd4f3347fa18_31 reached
  decide

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6763d18b9d4d_34 (published day : Nat) := reached published day
theorem rule_6763d18b9d4d_34 (published d later : Nat) (h : check_6763d18b9d4d_34 published d) (le : d ≤ later) :
    check_6763d18b9d4d_34 published later := reached_later h le
example : ¬ check_6763d18b9d4d_34 20240229 20240228 := by
  unfold check_6763d18b9d4d_34 reached
  decide
example : check_6763d18b9d4d_34 20240229 20240229 ∧ check_6763d18b9d4d_34 20240229 20240301 := by
  unfold check_6763d18b9d4d_34 reached
  decide

end LocalLaw.Supplement
