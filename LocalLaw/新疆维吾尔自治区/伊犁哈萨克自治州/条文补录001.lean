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

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文
第四十六条　自治州人民代表大会及其常务委员会制定的地方性法规、自治条例和单行条例，由自治州人民代表大会常务委员会在法规公布后三十日内报自治区人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_de809fdb6188_46 := remaining .day 30
theorem rule_de809fdb6188_46 (used : Nat) :
    (∃ r : Int, check_de809fdb6188_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_de809fdb6188_46 .day 29, check_de809fdb6188_46 .day 30, check_de809fdb6188_46 .day 31, check_de809fdb6188_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
