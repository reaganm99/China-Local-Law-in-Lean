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

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第六十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f063caa8ad81_65 (published day : Nat) := reached published day
theorem rule_f063caa8ad81_65 (published d later : Nat) (h : check_f063caa8ad81_65 published d) (le : d ≤ later) :
    check_f063caa8ad81_65 published later := reached_later h le
example : ¬ check_f063caa8ad81_65 20240229 20240228 := by
  unfold check_f063caa8ad81_65 reached
  decide
example : check_f063caa8ad81_65 20240229 20240229 ∧ check_f063caa8ad81_65 20240229 20240301 := by
  unfold check_f063caa8ad81_65 reached
  decide

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第四十七条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81ad4ce469b3_47 := reached 20250301
theorem rule_81ad4ce469b3_47 (d : Nat) (h : check_81ad4ce469b3_47 d) (later : Nat) (le : d ≤ later) :
    check_81ad4ce469b3_47 later := reached_later h le
example : ¬ check_81ad4ce469b3_47 20250228 ∧ check_81ad4ce469b3_47 20250301 := by
  unfold check_81ad4ce469b3_47 reached
  decide

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第三十九条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50efdab57984_39 := reached 20170101
theorem rule_50efdab57984_39 (d : Nat) (h : check_50efdab57984_39 d) (later : Nat) (le : d ≤ later) :
    check_50efdab57984_39 later := reached_later h le
example : ¬ check_50efdab57984_39 20161231 ∧ check_50efdab57984_39 20170101 := by
  unfold check_50efdab57984_39 reached
  decide

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第四十七条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87aa5a181f3a_47 := reached 20200301
theorem rule_87aa5a181f3a_47 (d : Nat) (h : check_87aa5a181f3a_47 d) (later : Nat) (le : d ≤ later) :
    check_87aa5a181f3a_47 later := reached_later h le
example : ¬ check_87aa5a181f3a_47 20200229 ∧ check_87aa5a181f3a_47 20200301 := by
  unfold check_87aa5a181f3a_47 reached
  decide

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第三十二条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b5312fe23c7_32 := reached 20210701
theorem rule_8b5312fe23c7_32 (d : Nat) (h : check_8b5312fe23c7_32 d) (later : Nat) (le : d ≤ later) :
    check_8b5312fe23c7_32 later := reached_later h le
example : ¬ check_8b5312fe23c7_32 20210630 ∧ check_8b5312fe23c7_32 20210701 := by
  unfold check_8b5312fe23c7_32 reached
  decide

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第三十七条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_915e26d67ffc_37 := reached 20190501
theorem rule_915e26d67ffc_37 (d : Nat) (h : check_915e26d67ffc_37 d) (later : Nat) (le : d ≤ later) :
    check_915e26d67ffc_37 later := reached_later h le
example : ¬ check_915e26d67ffc_37 20190430 ∧ check_915e26d67ffc_37 20190501 := by
  unfold check_915e26d67ffc_37 reached
  decide

end LocalLaw.Supplement
