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

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第二十九条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a770aac2e55d_29 := reached 20211001
theorem rule_a770aac2e55d_29 (d : Nat) (h : check_a770aac2e55d_29 d) (later : Nat) (le : d ≤ later) :
    check_a770aac2e55d_29 later := reached_later h le
example : ¬ check_a770aac2e55d_29 20210930 ∧ check_a770aac2e55d_29 20211001 := by
  unfold check_a770aac2e55d_29 reached
  decide

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第八十一条（节选）　本条例自公布之日起实施。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_463c8cd5aa99_81 (published day : Nat) := reached published day
theorem rule_463c8cd5aa99_81 (published d later : Nat) (h : check_463c8cd5aa99_81 published d) (le : d ≤ later) :
    check_463c8cd5aa99_81 published later := reached_later h le
example : ¬ check_463c8cd5aa99_81 20240229 20240228 := by
  unfold check_463c8cd5aa99_81 reached
  decide
example : check_463c8cd5aa99_81 20240229 20240229 ∧ check_463c8cd5aa99_81 20240229 20240301 := by
  unfold check_463c8cd5aa99_81 reached
  decide

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第三十六条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5652cb56fbaf_36 := reached 20240501
theorem rule_5652cb56fbaf_36 (d : Nat) (h : check_5652cb56fbaf_36 d) (later : Nat) (le : d ≤ later) :
    check_5652cb56fbaf_36 later := reached_later h le
example : ¬ check_5652cb56fbaf_36 20240430 ∧ check_5652cb56fbaf_36 20240501 := by
  unfold check_5652cb56fbaf_36 reached
  decide

end LocalLaw.Supplement
