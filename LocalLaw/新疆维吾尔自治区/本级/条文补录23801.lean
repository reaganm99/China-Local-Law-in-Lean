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

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第三十八条（节选）　本办法自2013年10月1日起施行
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8e3612cdba1d_38 := reached 20131001
theorem rule_8e3612cdba1d_38 (d : Nat) (h : check_8e3612cdba1d_38 d) (later : Nat) (le : d ≤ later) :
    check_8e3612cdba1d_38 later := reached_later h le
example : ¬ check_8e3612cdba1d_38 20130930 ∧ check_8e3612cdba1d_38 20131001 := by
  unfold check_8e3612cdba1d_38 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6cfece8c2d25
原文节选
第十四条（节选）　本规定自２０００年１２月１日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eca7fd3c7a87_14 := reached 20001201
theorem rule_eca7fd3c7a87_14 (d : Nat) (h : check_eca7fd3c7a87_14 d) (later : Nat) (le : d ≤ later) :
    check_eca7fd3c7a87_14 later := reached_later h le
example : ¬ check_eca7fd3c7a87_14 20001130 ∧ check_eca7fd3c7a87_14 20001201 := by
  unfold check_eca7fd3c7a87_14 reached
  decide

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第三十四条（节选）　本条例自２００１年５月１日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f13fb516ab1d_34 := reached 20010501
theorem rule_f13fb516ab1d_34 (d : Nat) (h : check_f13fb516ab1d_34 d) (later : Nat) (le : d ≤ later) :
    check_f13fb516ab1d_34 later := reached_later h le
example : ¬ check_f13fb516ab1d_34 20010430 ∧ check_f13fb516ab1d_34 20010501 := by
  unfold check_f13fb516ab1d_34 reached
  decide

end LocalLaw.Supplement
