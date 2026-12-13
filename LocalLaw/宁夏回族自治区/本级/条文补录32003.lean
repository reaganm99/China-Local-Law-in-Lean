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

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第四十六条（节选）　本条例自1999年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_256171ac2db3_46 := reached 19991001
theorem rule_256171ac2db3_46 (d : Nat) (h : check_256171ac2db3_46 d) (later : Nat) (le : d ≤ later) :
    check_256171ac2db3_46 later := reached_later h le
example : ¬ check_256171ac2db3_46 19990930 ∧ check_256171ac2db3_46 19991001 := by
  unfold check_256171ac2db3_46 reached
  decide

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第二十一条（节选）　本办法自2007年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3b9d52bebc2_21 := reached 20071101
theorem rule_d3b9d52bebc2_21 (d : Nat) (h : check_d3b9d52bebc2_21 d) (later : Nat) (le : d ≤ later) :
    check_d3b9d52bebc2_21 later := reached_later h le
example : ¬ check_d3b9d52bebc2_21 20071031 ∧ check_d3b9d52bebc2_21 20071101 := by
  unfold check_d3b9d52bebc2_21 reached
  decide

end LocalLaw.Supplement
