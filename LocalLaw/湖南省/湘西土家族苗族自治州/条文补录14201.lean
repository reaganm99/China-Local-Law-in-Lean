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

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第二十条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da424802ed23_20 := reached 20260101
theorem rule_da424802ed23_20 (d : Nat) (h : check_da424802ed23_20 d) (later : Nat) (le : d ≤ later) :
    check_da424802ed23_20 later := reached_later h le
example : ¬ check_da424802ed23_20 20251231 ∧ check_da424802ed23_20 20260101 := by
  unfold check_da424802ed23_20 reached
  decide

/- 《湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456230c9d7df8
原文节选
第七条（节选）　本规定自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_146111f2e3c5_7 := reached 20221001
theorem rule_146111f2e3c5_7 (d : Nat) (h : check_146111f2e3c5_7 d) (later : Nat) (le : d ≤ later) :
    check_146111f2e3c5_7 later := reached_later h le
example : ¬ check_146111f2e3c5_7 20220930 ∧ check_146111f2e3c5_7 20221001 := by
  unfold check_146111f2e3c5_7 reached
  decide

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
原文节选
第十七条（节选）　本规定自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_26d9d4c6c0ea_17 := reached 20201201
theorem rule_26d9d4c6c0ea_17 (d : Nat) (h : check_26d9d4c6c0ea_17 d) (later : Nat) (le : d ≤ later) :
    check_26d9d4c6c0ea_17 later := reached_later h le
example : ¬ check_26d9d4c6c0ea_17 20201130 ∧ check_26d9d4c6c0ea_17 20201201 := by
  unfold check_26d9d4c6c0ea_17 reached
  decide

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第三十九条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41ac4967feaa_39 := reached 20230101
theorem rule_41ac4967feaa_39 (d : Nat) (h : check_41ac4967feaa_39 d) (later : Nat) (le : d ≤ later) :
    check_41ac4967feaa_39 later := reached_later h le
example : ¬ check_41ac4967feaa_39 20221231 ∧ check_41ac4967feaa_39 20230101 := by
  unfold check_41ac4967feaa_39 reached
  decide

/- 《湘西土家族苗族自治州爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71eebed2812
原文节选
第十三条（节选）　本规定自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c8554389a40b_13 := reached 20241101
theorem rule_c8554389a40b_13 (d : Nat) (h : check_c8554389a40b_13 d) (later : Nat) (le : d ≤ later) :
    check_c8554389a40b_13 later := reached_later h le
example : ¬ check_c8554389a40b_13 20241031 ∧ check_c8554389a40b_13 20241101 := by
  unfold check_c8554389a40b_13 reached
  decide

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
原文节选
第十七条（节选）　本条例自2025年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b671976286e9_17 := reached 20251101
theorem rule_b671976286e9_17 (d : Nat) (h : check_b671976286e9_17 d) (later : Nat) (le : d ≤ later) :
    check_b671976286e9_17 later := reached_later h le
example : ¬ check_b671976286e9_17 20251031 ∧ check_b671976286e9_17 20251101 := by
  unfold check_b671976286e9_17 reached
  decide

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第三十一条（节选）　本条例自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_175780ba3bc3_31 := reached 20181101
theorem rule_175780ba3bc3_31 (d : Nat) (h : check_175780ba3bc3_31 d) (later : Nat) (le : d ≤ later) :
    check_175780ba3bc3_31 later := reached_later h le
example : ¬ check_175780ba3bc3_31 20181031 ∧ check_175780ba3bc3_31 20181101 := by
  unfold check_175780ba3bc3_31 reached
  decide

end LocalLaw.Supplement
