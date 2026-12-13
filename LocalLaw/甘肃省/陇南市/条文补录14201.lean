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

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第七十条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_344d81a25f43_70 (published day : Nat) := reached published day
theorem rule_344d81a25f43_70 (published d later : Nat) (h : check_344d81a25f43_70 published d) (le : d ≤ later) :
    check_344d81a25f43_70 published later := reached_later h le
example : ¬ check_344d81a25f43_70 20240229 20240228 := by
  unfold check_344d81a25f43_70 reached
  decide
example : check_344d81a25f43_70 20240229 20240229 ∧ check_344d81a25f43_70 20240229 20240301 := by
  unfold check_344d81a25f43_70 reached
  decide

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第三十九条（节选）　本条例自2021年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6181c52bb955_39 := reached 20210601
theorem rule_6181c52bb955_39 (d : Nat) (h : check_6181c52bb955_39 d) (later : Nat) (le : d ≤ later) :
    check_6181c52bb955_39 later := reached_later h le
example : ¬ check_6181c52bb955_39 20210531 ∧ check_6181c52bb955_39 20210601 := by
  unfold check_6181c52bb955_39 reached
  decide

end LocalLaw.Supplement
