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

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第三十四条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4ce3e9d15f02_34 := reached 20150501
theorem rule_4ce3e9d15f02_34 (d : Nat) (h : check_4ce3e9d15f02_34 d) (later : Nat) (le : d ≤ later) :
    check_4ce3e9d15f02_34 later := reached_later h le
example : ¬ check_4ce3e9d15f02_34 20150430 ∧ check_4ce3e9d15f02_34 20150501 := by
  unfold check_4ce3e9d15f02_34 reached
  decide

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文节选
第二十一条（节选）　本规定自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_18dd069506f0_21 := reached 20241101
theorem rule_18dd069506f0_21 (d : Nat) (h : check_18dd069506f0_21 d) (later : Nat) (le : d ≤ later) :
    check_18dd069506f0_21 later := reached_later h le
example : ¬ check_18dd069506f0_21 20241031 ∧ check_18dd069506f0_21 20241101 := by
  unfold check_18dd069506f0_21 reached
  decide

end LocalLaw.Supplement
