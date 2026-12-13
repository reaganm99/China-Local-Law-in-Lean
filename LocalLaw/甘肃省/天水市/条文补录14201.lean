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

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第六十六条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff11cf0aafc1_66 := reached 20170101
theorem rule_ff11cf0aafc1_66 (d : Nat) (h : check_ff11cf0aafc1_66 d) (later : Nat) (le : d ≤ later) :
    check_ff11cf0aafc1_66 later := reached_later h le
example : ¬ check_ff11cf0aafc1_66 20161231 ∧ check_ff11cf0aafc1_66 20170101 := by
  unfold check_ff11cf0aafc1_66 reached
  decide

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第四十七条（节选）　本条例自2021年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_00d8551127d1_47 := reached 20210801
theorem rule_00d8551127d1_47 (d : Nat) (h : check_00d8551127d1_47 d) (later : Nat) (le : d ≤ later) :
    check_00d8551127d1_47 later := reached_later h le
example : ¬ check_00d8551127d1_47 20210731 ∧ check_00d8551127d1_47 20210801 := by
  unfold check_00d8551127d1_47 reached
  decide

/- 《天水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893
原文节选
第十九条（节选）　本条例自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b7f46101442_19 := reached 20220601
theorem rule_0b7f46101442_19 (d : Nat) (h : check_0b7f46101442_19 d) (later : Nat) (le : d ≤ later) :
    check_0b7f46101442_19 later := reached_later h le
example : ¬ check_0b7f46101442_19 20220531 ∧ check_0b7f46101442_19 20220601 := by
  unfold check_0b7f46101442_19 reached
  decide

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第三十条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3391d8373615_30 := reached 20230101
theorem rule_3391d8373615_30 (d : Nat) (h : check_3391d8373615_30 d) (later : Nat) (le : d ≤ later) :
    check_3391d8373615_30 later := reached_later h le
example : ¬ check_3391d8373615_30 20221231 ∧ check_3391d8373615_30 20230101 := by
  unfold check_3391d8373615_30 reached
  decide

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第六十六条（节选）　本条例自2024年12月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0deb042d1e21_66 := reached 20241220
theorem rule_0deb042d1e21_66 (d : Nat) (h : check_0deb042d1e21_66 d) (later : Nat) (le : d ≤ later) :
    check_0deb042d1e21_66 later := reached_later h le
example : ¬ check_0deb042d1e21_66 20241219 ∧ check_0deb042d1e21_66 20241220 := by
  unfold check_0deb042d1e21_66 reached
  decide

end LocalLaw.Supplement
