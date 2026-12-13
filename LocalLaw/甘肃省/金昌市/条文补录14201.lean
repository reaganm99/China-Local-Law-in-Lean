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

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第三十一条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a0cacbf064b_31 := reached 20231101
theorem rule_5a0cacbf064b_31 (d : Nat) (h : check_5a0cacbf064b_31 d) (later : Nat) (le : d ≤ later) :
    check_5a0cacbf064b_31 later := reached_later h le
example : ¬ check_5a0cacbf064b_31 20231031 ∧ check_5a0cacbf064b_31 20231101 := by
  unfold check_5a0cacbf064b_31 reached
  decide

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第六十条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a7ab5fc4ae73_60 (published day : Nat) := reached published day
theorem rule_a7ab5fc4ae73_60 (published d later : Nat) (h : check_a7ab5fc4ae73_60 published d) (le : d ≤ later) :
    check_a7ab5fc4ae73_60 published later := reached_later h le
example : ¬ check_a7ab5fc4ae73_60 20240229 20240228 := by
  unfold check_a7ab5fc4ae73_60 reached
  decide
example : check_a7ab5fc4ae73_60 20240229 20240229 ∧ check_a7ab5fc4ae73_60 20240229 20240301 := by
  unfold check_a7ab5fc4ae73_60 reached
  decide

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第四十一条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2f4a81e183ee_41 := reached 20191101
theorem rule_2f4a81e183ee_41 (d : Nat) (h : check_2f4a81e183ee_41 d) (later : Nat) (le : d ≤ later) :
    check_2f4a81e183ee_41 later := reached_later h le
example : ¬ check_2f4a81e183ee_41 20191031 ∧ check_2f4a81e183ee_41 20191101 := by
  unfold check_2f4a81e183ee_41 reached
  decide

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第三十九条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_640436e9e365_39 := reached 20250101
theorem rule_640436e9e365_39 (d : Nat) (h : check_640436e9e365_39 d) (later : Nat) (le : d ≤ later) :
    check_640436e9e365_39 later := reached_later h le
example : ¬ check_640436e9e365_39 20241231 ∧ check_640436e9e365_39 20250101 := by
  unfold check_640436e9e365_39 reached
  decide

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第四十二条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50a9c0b106b1_42 := reached 20210301
theorem rule_50a9c0b106b1_42 (d : Nat) (h : check_50a9c0b106b1_42 d) (later : Nat) (le : d ≤ later) :
    check_50a9c0b106b1_42 later := reached_later h le
example : ¬ check_50a9c0b106b1_42 20210228 ∧ check_50a9c0b106b1_42 20210301 := by
  unfold check_50a9c0b106b1_42 reached
  decide

end LocalLaw.Supplement
