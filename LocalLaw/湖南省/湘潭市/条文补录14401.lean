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

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第五十条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_12f1d109c61f_50 := reached 20230101
theorem rule_12f1d109c61f_50 (d : Nat) (h : check_12f1d109c61f_50 d) (later : Nat) (le : d ≤ later) :
    check_12f1d109c61f_50 later := reached_later h le
example : ¬ check_12f1d109c61f_50 20221231 ∧ check_12f1d109c61f_50 20230101 := by
  unfold check_12f1d109c61f_50 reached
  decide

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第三十八条（节选）　本条例自2021年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d06fbeb054ee_38 := reached 20210601
theorem rule_d06fbeb054ee_38 (d : Nat) (h : check_d06fbeb054ee_38 d) (later : Nat) (le : d ≤ later) :
    check_d06fbeb054ee_38 later := reached_later h le
example : ¬ check_d06fbeb054ee_38 20210531 ∧ check_d06fbeb054ee_38 20210601 := by
  unfold check_d06fbeb054ee_38 reached
  decide

end LocalLaw.Supplement
