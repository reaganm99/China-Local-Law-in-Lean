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

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第四十九条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1328765c49c7_49 := reached 20130301
theorem rule_1328765c49c7_49 (d : Nat) (h : check_1328765c49c7_49 d) (later : Nat) (le : d ≤ later) :
    check_1328765c49c7_49 later := reached_later h le
example : ¬ check_1328765c49c7_49 20130228 ∧ check_1328765c49c7_49 20130301 := by
  unfold check_1328765c49c7_49 reached
  decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第四十五条（节选）　本实施办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2393661c19f3_45 (published day : Nat) := reached published day
theorem rule_2393661c19f3_45 (published d later : Nat) (h : check_2393661c19f3_45 published d) (le : d ≤ later) :
    check_2393661c19f3_45 published later := reached_later h le
example : ¬ check_2393661c19f3_45 20240229 20240228 := by
  unfold check_2393661c19f3_45 reached
  decide
example : check_2393661c19f3_45 20240229 20240229 ∧ check_2393661c19f3_45 20240229 20240301 := by
  unfold check_2393661c19f3_45 reached
  decide

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第五十四条（节选）　本条例自2025年5月22日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_022ee3b00685_54 := reached 20250522
theorem rule_022ee3b00685_54 (d : Nat) (h : check_022ee3b00685_54 d) (later : Nat) (le : d ≤ later) :
    check_022ee3b00685_54 later := reached_later h le
example : ¬ check_022ee3b00685_54 20250521 ∧ check_022ee3b00685_54 20250522 := by
  unfold check_022ee3b00685_54 reached
  decide

end LocalLaw.Supplement
