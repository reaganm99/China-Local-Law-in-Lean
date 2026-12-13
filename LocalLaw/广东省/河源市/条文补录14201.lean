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

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第三十四条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1ef0ed3419a_34 := reached 20190501
theorem rule_c1ef0ed3419a_34 (d : Nat) (h : check_c1ef0ed3419a_34 d) (later : Nat) (le : d ≤ later) :
    check_c1ef0ed3419a_34 later := reached_later h le
example : ¬ check_c1ef0ed3419a_34 20190430 ∧ check_c1ef0ed3419a_34 20190501 := by
  unfold check_c1ef0ed3419a_34 reached
  decide

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第七十九条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e7f25b64f67b_79 := reached 20170701
theorem rule_e7f25b64f67b_79 (d : Nat) (h : check_e7f25b64f67b_79 d) (later : Nat) (le : d ≤ later) :
    check_e7f25b64f67b_79 later := reached_later h le
example : ¬ check_e7f25b64f67b_79 20170630 ∧ check_e7f25b64f67b_79 20170701 := by
  unfold check_e7f25b64f67b_79 reached
  decide

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第三十九条（节选）　本条例自2026年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_55b6f8f85cc9_39 := reached 20260301
theorem rule_55b6f8f85cc9_39 (d : Nat) (h : check_55b6f8f85cc9_39 d) (later : Nat) (le : d ≤ later) :
    check_55b6f8f85cc9_39 later := reached_later h le
example : ¬ check_55b6f8f85cc9_39 20260228 ∧ check_55b6f8f85cc9_39 20260301 := by
  unfold check_55b6f8f85cc9_39 reached
  decide

end LocalLaw.Supplement
