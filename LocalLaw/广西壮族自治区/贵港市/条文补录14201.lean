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

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第三十二条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1956de628438_32 := reached 20230501
theorem rule_1956de628438_32 (d : Nat) (h : check_1956de628438_32 d) (later : Nat) (le : d ≤ later) :
    check_1956de628438_32 later := reached_later h le
example : ¬ check_1956de628438_32 20230430 ∧ check_1956de628438_32 20230501 := by
  unfold check_1956de628438_32 reached
  decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第三十九条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25818a237a10_39 := reached 20220501
theorem rule_25818a237a10_39 (d : Nat) (h : check_25818a237a10_39 d) (later : Nat) (le : d ≤ later) :
    check_25818a237a10_39 later := reached_later h le
example : ¬ check_25818a237a10_39 20220430 ∧ check_25818a237a10_39 20220501 := by
  unfold check_25818a237a10_39 reached
  decide

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第八十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_220289818c48_81 (published day : Nat) := reached published day
theorem rule_220289818c48_81 (published d later : Nat) (h : check_220289818c48_81 published d) (le : d ≤ later) :
    check_220289818c48_81 published later := reached_later h le
example : ¬ check_220289818c48_81 20240229 20240228 := by
  unfold check_220289818c48_81 reached
  decide
example : check_220289818c48_81 20240229 20240229 ∧ check_220289818c48_81 20240229 20240301 := by
  unfold check_220289818c48_81 reached
  decide

end LocalLaw.Supplement
