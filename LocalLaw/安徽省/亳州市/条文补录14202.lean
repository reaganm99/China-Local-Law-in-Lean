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

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第四十一条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba2e2f132241_41 := reached 20200101
theorem rule_ba2e2f132241_41 (d : Nat) (h : check_ba2e2f132241_41 d) (later : Nat) (le : d ≤ later) :
    check_ba2e2f132241_41 later := reached_later h le
example : ¬ check_ba2e2f132241_41 20191231 ∧ check_ba2e2f132241_41 20200101 := by
  unfold check_ba2e2f132241_41 reached
  decide

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第三十四条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf94f0279985_34 := reached 20181201
theorem rule_cf94f0279985_34 (d : Nat) (h : check_cf94f0279985_34 d) (later : Nat) (le : d ≤ later) :
    check_cf94f0279985_34 later := reached_later h le
example : ¬ check_cf94f0279985_34 20181130 ∧ check_cf94f0279985_34 20181201 := by
  unfold check_cf94f0279985_34 reached
  decide

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第二十七条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f4199595f01_27 := reached 20210101
theorem rule_6f4199595f01_27 (d : Nat) (h : check_6f4199595f01_27 d) (later : Nat) (le : d ≤ later) :
    check_6f4199595f01_27 later := reached_later h le
example : ¬ check_6f4199595f01_27 20201231 ∧ check_6f4199595f01_27 20210101 := by
  unfold check_6f4199595f01_27 reached
  decide

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第三十三条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a488190405c7_33 := reached 20220101
theorem rule_a488190405c7_33 (d : Nat) (h : check_a488190405c7_33 d) (later : Nat) (le : d ≤ later) :
    check_a488190405c7_33 later := reached_later h le
example : ¬ check_a488190405c7_33 20211231 ∧ check_a488190405c7_33 20220101 := by
  unfold check_a488190405c7_33 reached
  decide

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文节选
第二十条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3268dfc660fc_20 := reached 20240101
theorem rule_3268dfc660fc_20 (d : Nat) (h : check_3268dfc660fc_20 d) (later : Nat) (le : d ≤ later) :
    check_3268dfc660fc_20 later := reached_later h le
example : ¬ check_3268dfc660fc_20 20231231 ∧ check_3268dfc660fc_20 20240101 := by
  unfold check_3268dfc660fc_20 reached
  decide

/- 《亳州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08508593b2aee
原文节选
第十九条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10f7a59474f3_19 := reached 20240701
theorem rule_10f7a59474f3_19 (d : Nat) (h : check_10f7a59474f3_19 d) (later : Nat) (le : d ≤ later) :
    check_10f7a59474f3_19 later := reached_later h le
example : ¬ check_10f7a59474f3_19 20240630 ∧ check_10f7a59474f3_19 20240701 := by
  unfold check_10f7a59474f3_19 reached
  decide

end LocalLaw.Supplement
