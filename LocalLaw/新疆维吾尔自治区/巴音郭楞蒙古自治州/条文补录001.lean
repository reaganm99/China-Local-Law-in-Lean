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

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文
第二十九条　自治州人民代表大会通过的自治条例、单行条例和地方性法规，应当自通过之日起三十日内，由常务委员会报请自治区人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起三十日内」
-/
def check_995ca5643240_29 := remaining .day 30
theorem rule_995ca5643240_29 (used : Nat) :
    (∃ r : Int, check_995ca5643240_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_995ca5643240_29 .day 29, check_995ca5643240_29 .day 30, check_995ca5643240_29 .day 31, check_995ca5643240_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文
第五十四条　常务委员会通过的地方性法规，应当自通过之日起三十日内，由常务委员会报请自治区人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起三十日内」
-/
def check_995ca5643240_54 := remaining .day 30
theorem rule_995ca5643240_54 (used : Nat) :
    (∃ r : Int, check_995ca5643240_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_995ca5643240_54 .day 29, check_995ca5643240_54 .day 30, check_995ca5643240_54 .day 31, check_995ca5643240_54 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文
第五十八条　法规解释草案由常务委员会全体组成人员的过半数通过。自通过之日起三十日内由常务委员会报请自治区人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
法规解释的公布适用本条例第六章有关规定。
日数余量 · 「自通过之日起三十日内」
-/
def check_995ca5643240_58 := remaining .day 30
theorem rule_995ca5643240_58 (used : Nat) :
    (∃ r : Int, check_995ca5643240_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_995ca5643240_58 .day 29, check_995ca5643240_58 .day 30, check_995ca5643240_58 .day 31, check_995ca5643240_58 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文
第六十四条　自地方性法规、自治条例、单行条例公布后十五日内，将备案材料报送自治区人大常委会，由其报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「十五日内」
-/
def check_995ca5643240_64 := remaining .day 15
theorem rule_995ca5643240_64 (used : Nat) :
    (∃ r : Int, check_995ca5643240_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_995ca5643240_64 .day 14, check_995ca5643240_64 .day 15, check_995ca5643240_64 .day 16, check_995ca5643240_64 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文
第七十二条　本条例自2025年4月16日起施行。
施行日 · 「本条例自2025年4月16日起施行。」
-/
def check_995ca5643240_72 := reached 20250416
theorem rule_995ca5643240_72 (d : Nat) (h : check_995ca5643240_72 d) (later : Nat) (le : d ≤ later) :
    check_995ca5643240_72 later := reached_later h le
example : ¬ check_995ca5643240_72 20250415 ∧ check_995ca5643240_72 20250416 := by
  unfold check_995ca5643240_72 reached
  decide

end LocalLaw.Supplement
