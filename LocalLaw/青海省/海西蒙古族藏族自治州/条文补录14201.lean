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

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第五十八条（节选）　本条例自2024年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d757626c2e2_58 := reached 20240801
theorem rule_8d757626c2e2_58 (d : Nat) (h : check_8d757626c2e2_58 d) (later : Nat) (le : d ≤ later) :
    check_8d757626c2e2_58 later := reached_later h le
example : ¬ check_8d757626c2e2_58 20240731 ∧ check_8d757626c2e2_58 20240801 := by
  unfold check_8d757626c2e2_58 reached
  decide

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第四十三条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03f029b654ac_43 := reached 20241001
theorem rule_03f029b654ac_43 (d : Nat) (h : check_03f029b654ac_43 d) (later : Nat) (le : d ≤ later) :
    check_03f029b654ac_43 later := reached_later h le
example : ¬ check_03f029b654ac_43 20240930 ∧ check_03f029b654ac_43 20241001 := by
  unfold check_03f029b654ac_43 reached
  decide

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第二十二条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96408371ba92_22 := reached 20230101
theorem rule_96408371ba92_22 (d : Nat) (h : check_96408371ba92_22 d) (later : Nat) (le : d ≤ later) :
    check_96408371ba92_22 later := reached_later h le
example : ¬ check_96408371ba92_22 20221231 ∧ check_96408371ba92_22 20230101 := by
  unfold check_96408371ba92_22 reached
  decide

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第六十九条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a398d4df8c8_69 := reached 20171201
theorem rule_0a398d4df8c8_69 (d : Nat) (h : check_0a398d4df8c8_69 d) (later : Nat) (le : d ≤ later) :
    check_0a398d4df8c8_69 later := reached_later h le
example : ¬ check_0a398d4df8c8_69 20171130 ∧ check_0a398d4df8c8_69 20171201 := by
  unfold check_0a398d4df8c8_69 reached
  decide

/- 《海西蒙古族藏族自治州木里矿区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde
原文节选
第十七条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7316a843c8e0_17 := reached 20231001
theorem rule_7316a843c8e0_17 (d : Nat) (h : check_7316a843c8e0_17 d) (later : Nat) (le : d ≤ later) :
    check_7316a843c8e0_17 later := reached_later h le
example : ¬ check_7316a843c8e0_17 20230930 ∧ check_7316a843c8e0_17 20231001 := by
  unfold check_7316a843c8e0_17 reached
  decide

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第二十九条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bbb4d94bbf9f_29 := reached 20260101
theorem rule_bbb4d94bbf9f_29 (d : Nat) (h : check_bbb4d94bbf9f_29 d) (later : Nat) (le : d ≤ later) :
    check_bbb4d94bbf9f_29 later := reached_later h le
example : ¬ check_bbb4d94bbf9f_29 20251231 ∧ check_bbb4d94bbf9f_29 20260101 := by
  unfold check_bbb4d94bbf9f_29 reached
  decide

end LocalLaw.Supplement
