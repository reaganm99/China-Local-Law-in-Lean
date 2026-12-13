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

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第三十三条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6a002628e8d_33 := reached 20220701
theorem rule_c6a002628e8d_33 (d : Nat) (h : check_c6a002628e8d_33 d) (later : Nat) (le : d ≤ later) :
    check_c6a002628e8d_33 later := reached_later h le
example : ¬ check_c6a002628e8d_33 20220630 ∧ check_c6a002628e8d_33 20220701 := by
  unfold check_c6a002628e8d_33 reached
  decide

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第六十九条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff67299ea24b_69 := reached 20170701
theorem rule_ff67299ea24b_69 (d : Nat) (h : check_ff67299ea24b_69 d) (later : Nat) (le : d ≤ later) :
    check_ff67299ea24b_69 later := reached_later h le
example : ¬ check_ff67299ea24b_69 20170630 ∧ check_ff67299ea24b_69 20170701 := by
  unfold check_ff67299ea24b_69 reached
  decide

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第四十二条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d76088cec0c_42 := reached 20180701
theorem rule_2d76088cec0c_42 (d : Nat) (h : check_2d76088cec0c_42 d) (later : Nat) (le : d ≤ later) :
    check_2d76088cec0c_42 later := reached_later h le
example : ¬ check_2d76088cec0c_42 20180630 ∧ check_2d76088cec0c_42 20180701 := by
  unfold check_2d76088cec0c_42 reached
  decide

end LocalLaw.Supplement
