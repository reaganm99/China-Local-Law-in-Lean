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

/- 《江西省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dea0b1d22
原文节选
第二十二条（节选）　本条例自2005年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6946faa686b2_22 := reached 20051101
theorem rule_6946faa686b2_22 (d : Nat) (h : check_6946faa686b2_22 d) (later : Nat) (le : d ≤ later) :
    check_6946faa686b2_22 later := reached_later h le
example : ¬ check_6946faa686b2_22 20051031 ∧ check_6946faa686b2_22 20051101 := by
  unfold check_6946faa686b2_22 reached
  decide

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第五十六条（节选）　本办法自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b5d1a5ca8b9e_56 := reached 20020101
theorem rule_b5d1a5ca8b9e_56 (d : Nat) (h : check_b5d1a5ca8b9e_56 d) (later : Nat) (le : d ≤ later) :
    check_b5d1a5ca8b9e_56 later := reached_later h le
example : ¬ check_b5d1a5ca8b9e_56 20011231 ∧ check_b5d1a5ca8b9e_56 20020101 := by
  unfold check_b5d1a5ca8b9e_56 reached
  decide

end LocalLaw.Supplement
