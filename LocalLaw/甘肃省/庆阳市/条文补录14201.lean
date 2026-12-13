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

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第六十七条（节选）　本规则自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ccda66aa0b63_67 := reached 20160501
theorem rule_ccda66aa0b63_67 (d : Nat) (h : check_ccda66aa0b63_67 d) (later : Nat) (le : d ≤ later) :
    check_ccda66aa0b63_67 later := reached_later h le
example : ¬ check_ccda66aa0b63_67 20160430 ∧ check_ccda66aa0b63_67 20160501 := by
  unfold check_ccda66aa0b63_67 reached
  decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第四十九条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75c11ec3df8f_49 := reached 20210701
theorem rule_75c11ec3df8f_49 (d : Nat) (h : check_75c11ec3df8f_49 d) (later : Nat) (le : d ≤ later) :
    check_75c11ec3df8f_49 later := reached_later h le
example : ¬ check_75c11ec3df8f_49 20210630 ∧ check_75c11ec3df8f_49 20210701 := by
  unfold check_75c11ec3df8f_49 reached
  decide

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第五十六条（节选）　本条例自2022年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a9765f70e928_56 := reached 20220801
theorem rule_a9765f70e928_56 (d : Nat) (h : check_a9765f70e928_56 d) (later : Nat) (le : d ≤ later) :
    check_a9765f70e928_56 later := reached_later h le
example : ¬ check_a9765f70e928_56 20220731 ∧ check_a9765f70e928_56 20220801 := by
  unfold check_a9765f70e928_56 reached
  decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第八十二条（节选）　本条例自2019年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e39cb1f0f207_82 := reached 20190801
theorem rule_e39cb1f0f207_82 (d : Nat) (h : check_e39cb1f0f207_82 d) (later : Nat) (le : d ≤ later) :
    check_e39cb1f0f207_82 later := reached_later h le
example : ¬ check_e39cb1f0f207_82 20190731 ∧ check_e39cb1f0f207_82 20190801 := by
  unfold check_e39cb1f0f207_82 reached
  decide

end LocalLaw.Supplement
