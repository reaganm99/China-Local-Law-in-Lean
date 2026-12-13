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

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第五十条（节选）　本细则自2011年1月1日起生效。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27397d0c188a_50 := reached 20110101
theorem rule_27397d0c188a_50 (d : Nat) (h : check_27397d0c188a_50 d) (later : Nat) (le : d ≤ later) :
    check_27397d0c188a_50 later := reached_later h le
example : ¬ check_27397d0c188a_50 20101231 ∧ check_27397d0c188a_50 20110101 := by
  unfold check_27397d0c188a_50 reached
  decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第六十条（节选）　本办法自2022年3月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_291b9d3cfd4d_60 := reached 20220301
theorem rule_291b9d3cfd4d_60 (d : Nat) (h : check_291b9d3cfd4d_60 d) (later : Nat) (le : d ≤ later) :
    check_291b9d3cfd4d_60 later := reached_later h le
example : ¬ check_291b9d3cfd4d_60 20220228 ∧ check_291b9d3cfd4d_60 20220301 := by
  unfold check_291b9d3cfd4d_60 reached
  decide

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第三十条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0dada6e1046a_30 := reached 20090301
theorem rule_0dada6e1046a_30 (d : Nat) (h : check_0dada6e1046a_30 d) (later : Nat) (le : d ≤ later) :
    check_0dada6e1046a_30 later := reached_later h le
example : ¬ check_0dada6e1046a_30 20090228 ∧ check_0dada6e1046a_30 20090301 := by
  unfold check_0dada6e1046a_30 reached
  decide

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第三十六条（节选）　本条例自1988年7月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_120c656d809b_36 := reached 19880701
theorem rule_120c656d809b_36 (d : Nat) (h : check_120c656d809b_36 d) (later : Nat) (le : d ≤ later) :
    check_120c656d809b_36 later := reached_later h le
example : ¬ check_120c656d809b_36 19880630 ∧ check_120c656d809b_36 19880701 := by
  unfold check_120c656d809b_36 reached
  decide

end LocalLaw.Supplement
