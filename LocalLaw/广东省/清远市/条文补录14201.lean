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

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第八十一条（节选）　本条例自2016年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_90a8829823c6_81 := reached 20160401
theorem rule_90a8829823c6_81 (d : Nat) (h : check_90a8829823c6_81 d) (later : Nat) (le : d ≤ later) :
    check_90a8829823c6_81 later := reached_later h le
example : ¬ check_90a8829823c6_81 20160331 ∧ check_90a8829823c6_81 20160401 := by
  unfold check_90a8829823c6_81 reached
  decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第四十九条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e48ce5b602c7_49 := reached 20180101
theorem rule_e48ce5b602c7_49 (d : Nat) (h : check_e48ce5b602c7_49 d) (later : Nat) (le : d ≤ later) :
    check_e48ce5b602c7_49 later := reached_later h le
example : ¬ check_e48ce5b602c7_49 20171231 ∧ check_e48ce5b602c7_49 20180101 := by
  unfold check_e48ce5b602c7_49 reached
  decide

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文节选
第三十八条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cddae4f5473_38 := reached 20170101
theorem rule_7cddae4f5473_38 (d : Nat) (h : check_7cddae4f5473_38 d) (later : Nat) (le : d ≤ later) :
    check_7cddae4f5473_38 later := reached_later h le
example : ¬ check_7cddae4f5473_38 20161231 ∧ check_7cddae4f5473_38 20170101 := by
  unfold check_7cddae4f5473_38 reached
  decide

end LocalLaw.Supplement
