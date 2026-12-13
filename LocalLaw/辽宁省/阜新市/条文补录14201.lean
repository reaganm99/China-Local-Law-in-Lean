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

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第七十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7aad9c26b2b_77 (published day : Nat) := reached published day
theorem rule_d7aad9c26b2b_77 (published d later : Nat) (h : check_d7aad9c26b2b_77 published d) (le : d ≤ later) :
    check_d7aad9c26b2b_77 published later := reached_later h le
example : ¬ check_d7aad9c26b2b_77 20240229 20240228 := by
  unfold check_d7aad9c26b2b_77 reached
  decide
example : check_d7aad9c26b2b_77 20240229 20240229 ∧ check_d7aad9c26b2b_77 20240229 20240301 := by
  unfold check_d7aad9c26b2b_77 reached
  decide

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第三十条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be9b4bb2d1ff_30 := reached 20240101
theorem rule_be9b4bb2d1ff_30 (d : Nat) (h : check_be9b4bb2d1ff_30 d) (later : Nat) (le : d ≤ later) :
    check_be9b4bb2d1ff_30 later := reached_later h le
example : ¬ check_be9b4bb2d1ff_30 20231231 ∧ check_be9b4bb2d1ff_30 20240101 := by
  unfold check_be9b4bb2d1ff_30 reached
  decide

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第三十一条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d37c537ce573_31 := reached 20220101
theorem rule_d37c537ce573_31 (d : Nat) (h : check_d37c537ce573_31 d) (later : Nat) (le : d ≤ later) :
    check_d37c537ce573_31 later := reached_later h le
example : ¬ check_d37c537ce573_31 20211231 ∧ check_d37c537ce573_31 20220101 := by
  unfold check_d37c537ce573_31 reached
  decide

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文节选
第二十五条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e4537d1923e_25 := reached 20260101
theorem rule_7e4537d1923e_25 (d : Nat) (h : check_7e4537d1923e_25 d) (later : Nat) (le : d ≤ later) :
    check_7e4537d1923e_25 later := reached_later h le
example : ¬ check_7e4537d1923e_25 20251231 ∧ check_7e4537d1923e_25 20260101 := by
  unfold check_7e4537d1923e_25 reached
  decide

/- 《阜新市清洁取暖促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497
原文节选
第十七条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_272fcc10bcc2_17 := reached 20240101
theorem rule_272fcc10bcc2_17 (d : Nat) (h : check_272fcc10bcc2_17 d) (later : Nat) (le : d ≤ later) :
    check_272fcc10bcc2_17 later := reached_later h le
example : ¬ check_272fcc10bcc2_17 20231231 ∧ check_272fcc10bcc2_17 20240101 := by
  unfold check_272fcc10bcc2_17 reached
  decide

end LocalLaw.Supplement
