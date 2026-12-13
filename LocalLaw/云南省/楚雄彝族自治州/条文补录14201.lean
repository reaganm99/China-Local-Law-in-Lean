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

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第二十五条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d0d36481cb91_25 := reached 20210101
theorem rule_d0d36481cb91_25 (d : Nat) (h : check_d0d36481cb91_25 d) (later : Nat) (le : d ≤ later) :
    check_d0d36481cb91_25 later := reached_later h le
example : ¬ check_d0d36481cb91_25 20201231 ∧ check_d0d36481cb91_25 20210101 := by
  unfold check_d0d36481cb91_25 reached
  decide

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第三十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bbf0491bf909_35 := reached 20180101
theorem rule_bbf0491bf909_35 (d : Nat) (h : check_bbf0491bf909_35 d) (later : Nat) (le : d ≤ later) :
    check_bbf0491bf909_35 later := reached_later h le
example : ¬ check_bbf0491bf909_35 20171231 ∧ check_bbf0491bf909_35 20180101 := by
  unfold check_bbf0491bf909_35 reached
  decide

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第三十二条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0425870c453e_32 := reached 20190701
theorem rule_0425870c453e_32 (d : Nat) (h : check_0425870c453e_32 d) (later : Nat) (le : d ≤ later) :
    check_0425870c453e_32 later := reached_later h le
example : ¬ check_0425870c453e_32 20190630 ∧ check_0425870c453e_32 20190701 := by
  unfold check_0425870c453e_32 reached
  decide

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第三十五条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5982e5ac7c04_35 := reached 20240701
theorem rule_5982e5ac7c04_35 (d : Nat) (h : check_5982e5ac7c04_35 d) (later : Nat) (le : d ≤ later) :
    check_5982e5ac7c04_35 later := reached_later h le
example : ¬ check_5982e5ac7c04_35 20240630 ∧ check_5982e5ac7c04_35 20240701 := by
  unfold check_5982e5ac7c04_35 reached
  decide

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第三十七条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bb2e60a752e5_37 := reached 20230101
theorem rule_bb2e60a752e5_37 (d : Nat) (h : check_bb2e60a752e5_37 d) (later : Nat) (le : d ≤ later) :
    check_bb2e60a752e5_37 later := reached_later h le
example : ¬ check_bb2e60a752e5_37 20221231 ∧ check_bb2e60a752e5_37 20230101 := by
  unfold check_bb2e60a752e5_37 reached
  decide

end LocalLaw.Supplement
