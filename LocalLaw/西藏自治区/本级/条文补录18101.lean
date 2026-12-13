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

/- 《西藏自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139d8e99e1fce
原文节选
第二十条（节选）　本守则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab20a864266f_20 (published day : Nat) := reached published day
theorem rule_ab20a864266f_20 (published d later : Nat) (h : check_ab20a864266f_20 published d) (le : d ≤ later) :
    check_ab20a864266f_20 published later := reached_later h le
example : ¬ check_ab20a864266f_20 20240229 20240228 := by
  unfold check_ab20a864266f_20 reached
  decide
example : check_ab20a864266f_20 20240229 20240229 ∧ check_ab20a864266f_20 20240229 20240301 := by
  unfold check_ab20a864266f_20 reached
  decide

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第三十七条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9996afb87eda_37 := reached 20230301
theorem rule_9996afb87eda_37 (d : Nat) (h : check_9996afb87eda_37 d) (later : Nat) (le : d ≤ later) :
    check_9996afb87eda_37 later := reached_later h le
example : ¬ check_9996afb87eda_37 20230228 ∧ check_9996afb87eda_37 20230301 := by
  unfold check_9996afb87eda_37 reached
  decide

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第二十八条（节选）　本办法自一九九八年四月一日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ebbc5830e5a_28 := reached 19980401
theorem rule_6ebbc5830e5a_28 (d : Nat) (h : check_6ebbc5830e5a_28 d) (later : Nat) (le : d ≤ later) :
    check_6ebbc5830e5a_28 later := reached_later h le
example : ¬ check_6ebbc5830e5a_28 19980331 ∧ check_6ebbc5830e5a_28 19980401 := by
  unfold check_6ebbc5830e5a_28 reached
  decide

end LocalLaw.Supplement
