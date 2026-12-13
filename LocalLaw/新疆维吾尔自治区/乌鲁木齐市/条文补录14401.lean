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

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第三十四条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1750f1c76530_34 := reached 20250101
theorem rule_1750f1c76530_34 (d : Nat) (h : check_1750f1c76530_34 d) (later : Nat) (le : d ≤ later) :
    check_1750f1c76530_34 later := reached_later h le
example : ¬ check_1750f1c76530_34 20241231 ∧ check_1750f1c76530_34 20250101 := by
  unfold check_1750f1c76530_34 reached
  decide

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第四十九条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69ddfbab9c65_49 := reached 20211101
theorem rule_69ddfbab9c65_49 (d : Nat) (h : check_69ddfbab9c65_49 d) (later : Nat) (le : d ≤ later) :
    check_69ddfbab9c65_49 later := reached_later h le
example : ¬ check_69ddfbab9c65_49 20211031 ∧ check_69ddfbab9c65_49 20211101 := by
  unfold check_69ddfbab9c65_49 reached
  decide

end LocalLaw.Supplement
