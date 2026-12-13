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

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第三十五条（节选）　本条例自2025年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7050ce6b1e91_35 := reached 20250801
theorem rule_7050ce6b1e91_35 (d : Nat) (h : check_7050ce6b1e91_35 d) (later : Nat) (le : d ≤ later) :
    check_7050ce6b1e91_35 later := reached_later h le
example : ¬ check_7050ce6b1e91_35 20250731 ∧ check_7050ce6b1e91_35 20250801 := by
  unfold check_7050ce6b1e91_35 reached
  decide

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第四十二条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de46115e1705_42 := reached 20180101
theorem rule_de46115e1705_42 (d : Nat) (h : check_de46115e1705_42 d) (later : Nat) (le : d ≤ later) :
    check_de46115e1705_42 later := reached_later h le
example : ¬ check_de46115e1705_42 20171231 ∧ check_de46115e1705_42 20180101 := by
  unfold check_de46115e1705_42 reached
  decide

end LocalLaw.Supplement
