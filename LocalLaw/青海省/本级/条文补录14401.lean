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

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第五十三条（节选）　本条例自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2856aecad94c_53 := reached 20220601
theorem rule_2856aecad94c_53 (d : Nat) (h : check_2856aecad94c_53 d) (later : Nat) (le : d ≤ later) :
    check_2856aecad94c_53 later := reached_later h le
example : ¬ check_2856aecad94c_53 20220531 ∧ check_2856aecad94c_53 20220601 := by
  unfold check_2856aecad94c_53 reached
  decide

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第三十条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b889432c816e_30 := reached 20010101
theorem rule_b889432c816e_30 (d : Nat) (h : check_b889432c816e_30 d) (later : Nat) (le : d ≤ later) :
    check_b889432c816e_30 later := reached_later h le
example : ¬ check_b889432c816e_30 20001231 ∧ check_b889432c816e_30 20010101 := by
  unfold check_b889432c816e_30 reached
  decide

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第三十七条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a22419e101fd_37 := reached 20240101
theorem rule_a22419e101fd_37 (d : Nat) (h : check_a22419e101fd_37 d) (later : Nat) (le : d ≤ later) :
    check_a22419e101fd_37 later := reached_later h le
example : ¬ check_a22419e101fd_37 20231231 ∧ check_a22419e101fd_37 20240101 := by
  unfold check_a22419e101fd_37 reached
  decide

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第三十四条（节选）　本办法自1995年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af9bf155eacf_34 := reached 19951101
theorem rule_af9bf155eacf_34 (d : Nat) (h : check_af9bf155eacf_34 d) (later : Nat) (le : d ≤ later) :
    check_af9bf155eacf_34 later := reached_later h le
example : ¬ check_af9bf155eacf_34 19951031 ∧ check_af9bf155eacf_34 19951101 := by
  unfold check_af9bf155eacf_34 reached
  decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第六十六条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_355d2b53d59e_66 := reached 20211101
theorem rule_355d2b53d59e_66 (d : Nat) (h : check_355d2b53d59e_66 d) (later : Nat) (le : d ≤ later) :
    check_355d2b53d59e_66 later := reached_later h le
example : ¬ check_355d2b53d59e_66 20211031 ∧ check_355d2b53d59e_66 20211101 := by
  unfold check_355d2b53d59e_66 reached
  decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第三十八条（节选）　本条例自2021年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_58cc30052bb3_38 := reached 20210401
theorem rule_58cc30052bb3_38 (d : Nat) (h : check_58cc30052bb3_38 d) (later : Nat) (le : d ≤ later) :
    check_58cc30052bb3_38 later := reached_later h le
example : ¬ check_58cc30052bb3_38 20210331 ∧ check_58cc30052bb3_38 20210401 := by
  unfold check_58cc30052bb3_38 reached
  decide

end LocalLaw.Supplement
