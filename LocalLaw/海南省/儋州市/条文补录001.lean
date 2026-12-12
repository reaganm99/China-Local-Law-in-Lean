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

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文
第二十一条　本规定自2025年6月10日起施行。
施行日 · 「本规定自2025年6月10日起施行。」
-/
def check_8065ca860bdc_21 := reached 20250610
theorem rule_8065ca860bdc_21 (d : Nat) (h : check_8065ca860bdc_21 d) (later : Nat) (le : d ≤ later) :
    check_8065ca860bdc_21 later := reached_later h le
example : ¬ check_8065ca860bdc_21 20250609 ∧ check_8065ca860bdc_21 20250610 := by
  unfold check_8065ca860bdc_21 reached
  decide

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文
第六十六条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_739ad2d3b121_66 := reached 20250501
theorem rule_739ad2d3b121_66 (d : Nat) (h : check_739ad2d3b121_66 d) (later : Nat) (le : d ≤ later) :
    check_739ad2d3b121_66 later := reached_later h le
example : ¬ check_739ad2d3b121_66 20250430 ∧ check_739ad2d3b121_66 20250501 := by
  unfold check_739ad2d3b121_66 reached
  decide

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文
第二十八条　本规定自2024年9月1日起施行。
施行日 · 「本规定自2024年9月1日起施行。」
-/
def check_8287cffa24ff_28 := reached 20240901
theorem rule_8287cffa24ff_28 (d : Nat) (h : check_8287cffa24ff_28 d) (later : Nat) (le : d ≤ later) :
    check_8287cffa24ff_28 later := reached_later h le
example : ¬ check_8287cffa24ff_28 20240831 ∧ check_8287cffa24ff_28 20240901 := by
  unfold check_8287cffa24ff_28 reached
  decide

end LocalLaw.Supplement
