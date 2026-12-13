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

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第五十六条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d541eeecafa_56 := reached 20250501
theorem rule_1d541eeecafa_56 (d : Nat) (h : check_1d541eeecafa_56 d) (later : Nat) (le : d ≤ later) :
    check_1d541eeecafa_56 later := reached_later h le
example : ¬ check_1d541eeecafa_56 20250430 ∧ check_1d541eeecafa_56 20250501 := by
  unfold check_1d541eeecafa_56 reached
  decide

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第五十条（节选）　本规则自2026年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f49b044c4245_50 := reached 20260701
theorem rule_f49b044c4245_50 (d : Nat) (h : check_f49b044c4245_50 d) (later : Nat) (le : d ≤ later) :
    check_f49b044c4245_50 later := reached_later h le
example : ¬ check_f49b044c4245_50 20260630 ∧ check_f49b044c4245_50 20260701 := by
  unfold check_f49b044c4245_50 reached
  decide

/- 《博尔塔拉蒙古自治州冷水鱼产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156
原文节选
第十八条（节选）　本条例自2023年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_474fde3fc94e_18 := reached 20230801
theorem rule_474fde3fc94e_18 (d : Nat) (h : check_474fde3fc94e_18 d) (later : Nat) (le : d ≤ later) :
    check_474fde3fc94e_18 later := reached_later h le
example : ¬ check_474fde3fc94e_18 20230731 ∧ check_474fde3fc94e_18 20230801 := by
  unfold check_474fde3fc94e_18 reached
  decide

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第四十一条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb6ce32262eb_41 := reached 20210301
theorem rule_eb6ce32262eb_41 (d : Nat) (h : check_eb6ce32262eb_41 d) (later : Nat) (le : d ≤ later) :
    check_eb6ce32262eb_41 later := reached_later h le
example : ¬ check_eb6ce32262eb_41 20210228 ∧ check_eb6ce32262eb_41 20210301 := by
  unfold check_eb6ce32262eb_41 reached
  decide

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第二十八条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_326fc78b2464_28 := reached 20250101
theorem rule_326fc78b2464_28 (d : Nat) (h : check_326fc78b2464_28 d) (later : Nat) (le : d ≤ later) :
    check_326fc78b2464_28 later := reached_later h le
example : ¬ check_326fc78b2464_28 20241231 ∧ check_326fc78b2464_28 20250101 := by
  unfold check_326fc78b2464_28 reached
  decide

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第四十六条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9c3cbbd5bd4_46 := reached 20230101
theorem rule_f9c3cbbd5bd4_46 (d : Nat) (h : check_f9c3cbbd5bd4_46 d) (later : Nat) (le : d ≤ later) :
    check_f9c3cbbd5bd4_46 later := reached_later h le
example : ¬ check_f9c3cbbd5bd4_46 20221231 ∧ check_f9c3cbbd5bd4_46 20230101 := by
  unfold check_f9c3cbbd5bd4_46 reached
  decide

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第四十一条（节选）　本条例自2019年11月30日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3f5eb158991d_41 := reached 20191130
theorem rule_3f5eb158991d_41 (d : Nat) (h : check_3f5eb158991d_41 d) (later : Nat) (le : d ≤ later) :
    check_3f5eb158991d_41 later := reached_later h le
example : ¬ check_3f5eb158991d_41 20191129 ∧ check_3f5eb158991d_41 20191130 := by
  unfold check_3f5eb158991d_41 reached
  decide

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第三十条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f42c88df1007_30 := reached 20260101
theorem rule_f42c88df1007_30 (d : Nat) (h : check_f42c88df1007_30 d) (later : Nat) (le : d ≤ later) :
    check_f42c88df1007_30 later := reached_later h le
example : ¬ check_f42c88df1007_30 20251231 ∧ check_f42c88df1007_30 20260101 := by
  unfold check_f42c88df1007_30 reached
  decide

end LocalLaw.Supplement
