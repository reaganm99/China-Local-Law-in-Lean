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

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第五十九条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3599a8bb4526_59 := reached 20221201
theorem rule_3599a8bb4526_59 (d : Nat) (h : check_3599a8bb4526_59 d) (later : Nat) (le : d ≤ later) :
    check_3599a8bb4526_59 later := reached_later h le
example : ¬ check_3599a8bb4526_59 20221130 ∧ check_3599a8bb4526_59 20221201 := by
  unfold check_3599a8bb4526_59 reached
  decide

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第三十七条（节选）　本条例自2021年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87d2ab12bcb9_37 := reached 20211201
theorem rule_87d2ab12bcb9_37 (d : Nat) (h : check_87d2ab12bcb9_37 d) (later : Nat) (le : d ≤ later) :
    check_87d2ab12bcb9_37 later := reached_later h le
example : ¬ check_87d2ab12bcb9_37 20211130 ∧ check_87d2ab12bcb9_37 20211201 := by
  unfold check_87d2ab12bcb9_37 reached
  decide

end LocalLaw.Supplement
