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

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第六十一条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_489506208185_61 := reached 20180101
theorem rule_489506208185_61 (d : Nat) (h : check_489506208185_61 d) (later : Nat) (le : d ≤ later) :
    check_489506208185_61 later := reached_later h le
example : ¬ check_489506208185_61 20171231 ∧ check_489506208185_61 20180101 := by
  unfold check_489506208185_61 reached
  decide

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第四十条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c5f5dd99b720_40 := reached 20170101
theorem rule_c5f5dd99b720_40 (d : Nat) (h : check_c5f5dd99b720_40 d) (later : Nat) (le : d ≤ later) :
    check_c5f5dd99b720_40 later := reached_later h le
example : ¬ check_c5f5dd99b720_40 20161231 ∧ check_c5f5dd99b720_40 20170101 := by
  unfold check_c5f5dd99b720_40 reached
  decide

end LocalLaw.Supplement
