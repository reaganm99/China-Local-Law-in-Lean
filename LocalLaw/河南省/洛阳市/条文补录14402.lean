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

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第五十七条（节选）　本细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_12c9344db151_57 (published day : Nat) := reached published day
theorem rule_12c9344db151_57 (published d later : Nat) (h : check_12c9344db151_57 published d) (le : d ≤ later) :
    check_12c9344db151_57 published later := reached_later h le
example : ¬ check_12c9344db151_57 20240229 20240228 := by
  unfold check_12c9344db151_57 reached
  decide
example : check_12c9344db151_57 20240229 20240229 ∧ check_12c9344db151_57 20240229 20240301 := by
  unfold check_12c9344db151_57 reached
  decide

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第十九条（节选）　本条例自2003年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2cb6c1df2582_19 := reached 20030201
theorem rule_2cb6c1df2582_19 (d : Nat) (h : check_2cb6c1df2582_19 d) (later : Nat) (le : d ≤ later) :
    check_2cb6c1df2582_19 later := reached_later h le
example : ¬ check_2cb6c1df2582_19 20030131 ∧ check_2cb6c1df2582_19 20030201 := by
  unfold check_2cb6c1df2582_19 reached
  decide

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第二十五条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ad8c88dbd6b_25 := reached 20080101
theorem rule_9ad8c88dbd6b_25 (d : Nat) (h : check_9ad8c88dbd6b_25 d) (later : Nat) (le : d ≤ later) :
    check_9ad8c88dbd6b_25 later := reached_later h le
example : ¬ check_9ad8c88dbd6b_25 20071231 ∧ check_9ad8c88dbd6b_25 20080101 := by
  unfold check_9ad8c88dbd6b_25 reached
  decide

end LocalLaw.Supplement
