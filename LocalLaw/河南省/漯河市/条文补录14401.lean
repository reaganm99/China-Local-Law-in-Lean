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

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第六十四条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a828623c4362_64 := reached 20190301
theorem rule_a828623c4362_64 (d : Nat) (h : check_a828623c4362_64 d) (later : Nat) (le : d ≤ later) :
    check_a828623c4362_64 later := reached_later h le
example : ¬ check_a828623c4362_64 20190228 ∧ check_a828623c4362_64 20190301 := by
  unfold check_a828623c4362_64 reached
  decide

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第三十三条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da13e6aa35ea_33 := reached 20191001
theorem rule_da13e6aa35ea_33 (d : Nat) (h : check_da13e6aa35ea_33 d) (later : Nat) (le : d ≤ later) :
    check_da13e6aa35ea_33 later := reached_later h le
example : ¬ check_da13e6aa35ea_33 20190930 ∧ check_da13e6aa35ea_33 20191001 := by
  unfold check_da13e6aa35ea_33 reached
  decide

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第四十一条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85561b286fe0_41 := reached 20200301
theorem rule_85561b286fe0_41 (d : Nat) (h : check_85561b286fe0_41 d) (later : Nat) (le : d ≤ later) :
    check_85561b286fe0_41 later := reached_later h le
example : ¬ check_85561b286fe0_41 20200229 ∧ check_85561b286fe0_41 20200301 := by
  unfold check_85561b286fe0_41 reached
  decide

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第三十六条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0db1a9cfba58_36 := reached 20171001
theorem rule_0db1a9cfba58_36 (d : Nat) (h : check_0db1a9cfba58_36 d) (later : Nat) (le : d ≤ later) :
    check_0db1a9cfba58_36 later := reached_later h le
example : ¬ check_0db1a9cfba58_36 20170930 ∧ check_0db1a9cfba58_36 20171001 := by
  unfold check_0db1a9cfba58_36 reached
  decide

end LocalLaw.Supplement
