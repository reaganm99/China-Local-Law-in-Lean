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

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第三十五条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81004d15fdac_35 := reached 20240501
theorem rule_81004d15fdac_35 (d : Nat) (h : check_81004d15fdac_35 d) (later : Nat) (le : d ≤ later) :
    check_81004d15fdac_35 later := reached_later h le
example : ¬ check_81004d15fdac_35 20240430 ∧ check_81004d15fdac_35 20240501 := by
  unfold check_81004d15fdac_35 reached
  decide

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第四十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ff74e0b5e16_49 (published day : Nat) := reached published day
theorem rule_3ff74e0b5e16_49 (published d later : Nat) (h : check_3ff74e0b5e16_49 published d) (le : d ≤ later) :
    check_3ff74e0b5e16_49 published later := reached_later h le
example : ¬ check_3ff74e0b5e16_49 20240229 20240228 := by
  unfold check_3ff74e0b5e16_49 reached
  decide
example : check_3ff74e0b5e16_49 20240229 20240229 ∧ check_3ff74e0b5e16_49 20240229 20240301 := by
  unfold check_3ff74e0b5e16_49 reached
  decide

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第四十条（节选）　本条例自2021年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4951651c347_40 := reached 20210801
theorem rule_c4951651c347_40 (d : Nat) (h : check_c4951651c347_40 d) (later : Nat) (le : d ≤ later) :
    check_c4951651c347_40 later := reached_later h le
example : ¬ check_c4951651c347_40 20210731 ∧ check_c4951651c347_40 20210801 := by
  unfold check_c4951651c347_40 reached
  decide

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第四十一条（节选）　本条例自2024年8月6日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2801b7164ddf_41 := reached 20240806
theorem rule_2801b7164ddf_41 (d : Nat) (h : check_2801b7164ddf_41 d) (later : Nat) (le : d ≤ later) :
    check_2801b7164ddf_41 later := reached_later h le
example : ¬ check_2801b7164ddf_41 20240805 ∧ check_2801b7164ddf_41 20240806 := by
  unfold check_2801b7164ddf_41 reached
  decide

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第四十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_33bf3bc0a0e0_49 (published day : Nat) := reached published day
theorem rule_33bf3bc0a0e0_49 (published d later : Nat) (h : check_33bf3bc0a0e0_49 published d) (le : d ≤ later) :
    check_33bf3bc0a0e0_49 published later := reached_later h le
example : ¬ check_33bf3bc0a0e0_49 20240229 20240228 := by
  unfold check_33bf3bc0a0e0_49 reached
  decide
example : check_33bf3bc0a0e0_49 20240229 20240229 ∧ check_33bf3bc0a0e0_49 20240229 20240301 := by
  unfold check_33bf3bc0a0e0_49 reached
  decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第五十八条（节选）　本条例自2023年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_964f80f2700f_58 := reached 20230801
theorem rule_964f80f2700f_58 (d : Nat) (h : check_964f80f2700f_58 d) (later : Nat) (le : d ≤ later) :
    check_964f80f2700f_58 later := reached_later h le
example : ¬ check_964f80f2700f_58 20230731 ∧ check_964f80f2700f_58 20230801 := by
  unfold check_964f80f2700f_58 reached
  decide

end LocalLaw.Supplement
