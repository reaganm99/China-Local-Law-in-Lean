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

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第四十六条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8565113714bb_46 := reached 20060101
theorem rule_8565113714bb_46 (d : Nat) (h : check_8565113714bb_46 d) (later : Nat) (le : d ≤ later) :
    check_8565113714bb_46 later := reached_later h le
example : ¬ check_8565113714bb_46 20051231 ∧ check_8565113714bb_46 20060101 := by
  unfold check_8565113714bb_46 reached
  decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第五十条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d8558067ceb3_50 := reached 20210901
theorem rule_d8558067ceb3_50 (d : Nat) (h : check_d8558067ceb3_50 d) (later : Nat) (le : d ≤ later) :
    check_d8558067ceb3_50 later := reached_later h le
example : ¬ check_d8558067ceb3_50 20210831 ∧ check_d8558067ceb3_50 20210901 := by
  unfold check_d8558067ceb3_50 reached
  decide

/- 《济南市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96
原文节选
第十九条（节选）　本规定自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce7f697be9e7_19 := reached 20180101
theorem rule_ce7f697be9e7_19 (d : Nat) (h : check_ce7f697be9e7_19 d) (later : Nat) (le : d ≤ later) :
    check_ce7f697be9e7_19 later := reached_later h le
example : ¬ check_ce7f697be9e7_19 20171231 ∧ check_ce7f697be9e7_19 20180101 := by
  unfold check_ce7f697be9e7_19 reached
  decide

end LocalLaw.Supplement
