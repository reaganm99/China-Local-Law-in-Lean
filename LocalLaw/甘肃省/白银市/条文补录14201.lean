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

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第六十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4ca6d605263_60 (published day : Nat) := reached published day
theorem rule_e4ca6d605263_60 (published d later : Nat) (h : check_e4ca6d605263_60 published d) (le : d ≤ later) :
    check_e4ca6d605263_60 published later := reached_later h le
example : ¬ check_e4ca6d605263_60 20240229 20240228 := by
  unfold check_e4ca6d605263_60 reached
  decide
example : check_e4ca6d605263_60 20240229 20240229 ∧ check_e4ca6d605263_60 20240229 20240301 := by
  unfold check_e4ca6d605263_60 reached
  decide

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第四十七条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6cc90aee13c_47 := reached 20210501
theorem rule_c6cc90aee13c_47 (d : Nat) (h : check_c6cc90aee13c_47 d) (later : Nat) (le : d ≤ later) :
    check_c6cc90aee13c_47 later := reached_later h le
example : ¬ check_c6cc90aee13c_47 20210430 ∧ check_c6cc90aee13c_47 20210501 := by
  unfold check_c6cc90aee13c_47 reached
  decide

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第二十四条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16ae6e7e3757_24 := reached 20220901
theorem rule_16ae6e7e3757_24 (d : Nat) (h : check_16ae6e7e3757_24 d) (later : Nat) (le : d ≤ later) :
    check_16ae6e7e3757_24 later := reached_later h le
example : ¬ check_16ae6e7e3757_24 20220831 ∧ check_16ae6e7e3757_24 20220901 := by
  unfold check_16ae6e7e3757_24 reached
  decide

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第三十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f63c41f8068a_39 (published day : Nat) := reached published day
theorem rule_f63c41f8068a_39 (published d later : Nat) (h : check_f63c41f8068a_39 published d) (le : d ≤ later) :
    check_f63c41f8068a_39 published later := reached_later h le
example : ¬ check_f63c41f8068a_39 20240229 20240228 := by
  unfold check_f63c41f8068a_39 reached
  decide
example : check_f63c41f8068a_39 20240229 20240229 ∧ check_f63c41f8068a_39 20240229 20240301 := by
  unfold check_f63c41f8068a_39 reached
  decide

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第三十五条（节选）　本条例自2021年8月10日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_375f46d7720c_35 := reached 20210810
theorem rule_375f46d7720c_35 (d : Nat) (h : check_375f46d7720c_35 d) (later : Nat) (le : d ≤ later) :
    check_375f46d7720c_35 later := reached_later h le
example : ¬ check_375f46d7720c_35 20210809 ∧ check_375f46d7720c_35 20210810 := by
  unfold check_375f46d7720c_35 reached
  decide

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第三十二条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e01d2490cd33_32 := reached 20220901
theorem rule_e01d2490cd33_32 (d : Nat) (h : check_e01d2490cd33_32 d) (later : Nat) (le : d ≤ later) :
    check_e01d2490cd33_32 later := reached_later h le
example : ¬ check_e01d2490cd33_32 20220831 ∧ check_e01d2490cd33_32 20220901 := by
  unfold check_e01d2490cd33_32 reached
  decide

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第四十二条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0dfddc58cb18_42 := reached 20231001
theorem rule_0dfddc58cb18_42 (d : Nat) (h : check_0dfddc58cb18_42 d) (later : Nat) (le : d ≤ later) :
    check_0dfddc58cb18_42 later := reached_later h le
example : ¬ check_0dfddc58cb18_42 20230930 ∧ check_0dfddc58cb18_42 20231001 := by
  unfold check_0dfddc58cb18_42 reached
  decide

end LocalLaw.Supplement
