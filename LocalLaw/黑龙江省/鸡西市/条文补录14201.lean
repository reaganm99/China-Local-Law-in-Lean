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

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第七十一条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e95efa563557_71 := reached 20170501
theorem rule_e95efa563557_71 (d : Nat) (h : check_e95efa563557_71 d) (later : Nat) (le : d ≤ later) :
    check_e95efa563557_71 later := reached_later h le
example : ¬ check_e95efa563557_71 20170430 ∧ check_e95efa563557_71 20170501 := by
  unfold check_e95efa563557_71 reached
  decide

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第二十九条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8bd34c755d81_29 := reached 20210301
theorem rule_8bd34c755d81_29 (d : Nat) (h : check_8bd34c755d81_29 d) (later : Nat) (le : d ≤ later) :
    check_8bd34c755d81_29 later := reached_later h le
example : ¬ check_8bd34c755d81_29 20210228 ∧ check_8bd34c755d81_29 20210301 := by
  unfold check_8bd34c755d81_29 reached
  decide

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第四十四条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d944cdefc289_44 := reached 20190301
theorem rule_d944cdefc289_44 (d : Nat) (h : check_d944cdefc289_44 d) (later : Nat) (le : d ≤ later) :
    check_d944cdefc289_44 later := reached_later h le
example : ¬ check_d944cdefc289_44 20190228 ∧ check_d944cdefc289_44 20190301 := by
  unfold check_d944cdefc289_44 reached
  decide

/- 《鸡西市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379
原文节选
第十六条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d5192c0df9d_16 := reached 20230101
theorem rule_9d5192c0df9d_16 (d : Nat) (h : check_9d5192c0df9d_16 d) (later : Nat) (le : d ≤ later) :
    check_9d5192c0df9d_16 later := reached_later h le
example : ¬ check_9d5192c0df9d_16 20221231 ∧ check_9d5192c0df9d_16 20230101 := by
  unfold check_9d5192c0df9d_16 reached
  decide

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第二十九条（节选）　本条例自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4ebd1e790f6a_29 := reached 20260501
theorem rule_4ebd1e790f6a_29 (d : Nat) (h : check_4ebd1e790f6a_29 d) (later : Nat) (le : d ≤ later) :
    check_4ebd1e790f6a_29 later := reached_later h le
example : ¬ check_4ebd1e790f6a_29 20260430 ∧ check_4ebd1e790f6a_29 20260501 := by
  unfold check_4ebd1e790f6a_29 reached
  decide

end LocalLaw.Supplement
