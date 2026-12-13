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

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第三十八条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4863eca0bb04_38 := reached 20180101
theorem rule_4863eca0bb04_38 (d : Nat) (h : check_4863eca0bb04_38 d) (later : Nat) (le : d ≤ later) :
    check_4863eca0bb04_38 later := reached_later h le
example : ¬ check_4863eca0bb04_38 20171231 ∧ check_4863eca0bb04_38 20180101 := by
  unfold check_4863eca0bb04_38 reached
  decide

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第三十五条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_118ab32d3244_35 := reached 20170301
theorem rule_118ab32d3244_35 (d : Nat) (h : check_118ab32d3244_35 d) (later : Nat) (le : d ≤ later) :
    check_118ab32d3244_35 later := reached_later h le
example : ¬ check_118ab32d3244_35 20170228 ∧ check_118ab32d3244_35 20170301 := by
  unfold check_118ab32d3244_35 reached
  decide

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第三十六条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6215f8bd69db_36 := reached 20180101
theorem rule_6215f8bd69db_36 (d : Nat) (h : check_6215f8bd69db_36 d) (later : Nat) (le : d ≤ later) :
    check_6215f8bd69db_36 later := reached_later h le
example : ¬ check_6215f8bd69db_36 20171231 ∧ check_6215f8bd69db_36 20180101 := by
  unfold check_6215f8bd69db_36 reached
  decide

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第四十条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96e99a09e514_40 := reached 20200901
theorem rule_96e99a09e514_40 (d : Nat) (h : check_96e99a09e514_40 d) (later : Nat) (le : d ≤ later) :
    check_96e99a09e514_40 later := reached_later h le
example : ¬ check_96e99a09e514_40 20200831 ∧ check_96e99a09e514_40 20200901 := by
  unfold check_96e99a09e514_40 reached
  decide

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第四十四条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_31ab88d00845_44 := reached 20200601
theorem rule_31ab88d00845_44 (d : Nat) (h : check_31ab88d00845_44 d) (later : Nat) (le : d ≤ later) :
    check_31ab88d00845_44 later := reached_later h le
example : ¬ check_31ab88d00845_44 20200531 ∧ check_31ab88d00845_44 20200601 := by
  unfold check_31ab88d00845_44 reached
  decide

end LocalLaw.Supplement
