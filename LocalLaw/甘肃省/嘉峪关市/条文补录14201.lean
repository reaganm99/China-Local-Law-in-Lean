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

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第四十六条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16ad97ea7912_46 := reached 20210701
theorem rule_16ad97ea7912_46 (d : Nat) (h : check_16ad97ea7912_46 d) (later : Nat) (le : d ≤ later) :
    check_16ad97ea7912_46 later := reached_later h le
example : ¬ check_16ad97ea7912_46 20210630 ∧ check_16ad97ea7912_46 20210701 := by
  unfold check_16ad97ea7912_46 reached
  decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第四十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67478a49b90c_48 (published day : Nat) := reached published day
theorem rule_67478a49b90c_48 (published d later : Nat) (h : check_67478a49b90c_48 published d) (le : d ≤ later) :
    check_67478a49b90c_48 published later := reached_later h le
example : ¬ check_67478a49b90c_48 20240229 20240228 := by
  unfold check_67478a49b90c_48 reached
  decide
example : check_67478a49b90c_48 20240229 20240229 ∧ check_67478a49b90c_48 20240229 20240301 := by
  unfold check_67478a49b90c_48 reached
  decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第七十五条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7aabbf2f887c_75 := reached 20230501
theorem rule_7aabbf2f887c_75 (d : Nat) (h : check_7aabbf2f887c_75 d) (later : Nat) (le : d ≤ later) :
    check_7aabbf2f887c_75 later := reached_later h le
example : ¬ check_7aabbf2f887c_75 20230430 ∧ check_7aabbf2f887c_75 20230501 := by
  unfold check_7aabbf2f887c_75 reached
  decide

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第五十八条（节选）　本条例自2017年4月17日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_212ad163d4c3_58 := reached 20170417
theorem rule_212ad163d4c3_58 (d : Nat) (h : check_212ad163d4c3_58 d) (later : Nat) (le : d ≤ later) :
    check_212ad163d4c3_58 later := reached_later h le
example : ¬ check_212ad163d4c3_58 20170416 ∧ check_212ad163d4c3_58 20170417 := by
  unfold check_212ad163d4c3_58 reached
  decide

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第四十六条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8abb29f24d27_46 := reached 20240501
theorem rule_8abb29f24d27_46 (d : Nat) (h : check_8abb29f24d27_46 d) (later : Nat) (le : d ≤ later) :
    check_8abb29f24d27_46 later := reached_later h le
example : ¬ check_8abb29f24d27_46 20240430 ∧ check_8abb29f24d27_46 20240501 := by
  unfold check_8abb29f24d27_46 reached
  decide

end LocalLaw.Supplement
