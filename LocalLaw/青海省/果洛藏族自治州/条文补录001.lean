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

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文
第五十九条　经省人大常委会批准的自治条例、单行条例、地方性法规，由州人大常务委员会在批准后的三十日内发布公告予以公布，并在《果洛藏族自治州人民代表大会常务委员会公报》《果洛报》、果洛人大网和州人民政府网站上刊载。
在《果洛藏族自治州人民代表大会常务委员会公报》上刊登的自治条例、单行条例、地方性法规文本为标准文本。
日数余量 · 「三十日内」
-/
def check_07667c5b673a_59 := remaining .day 30
theorem rule_07667c5b673a_59 (used : Nat) :
    (∃ r : Int, check_07667c5b673a_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_07667c5b673a_59 .day 29, check_07667c5b673a_59 .day 30, check_07667c5b673a_59 .day 31, check_07667c5b673a_59 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
