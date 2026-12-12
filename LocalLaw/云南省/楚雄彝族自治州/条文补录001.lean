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

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文
第四十七条　经省人民代表大会常务委员会批准的法规，常务委员会应当在30日内发布公告予以公布，并及时在常务委员会公报、网站以及自治州内的主要报刊、网站上刊载。在常务委员会公报上刊登的法规文本为标准文本。
法规被修改的，应当公布新的法规文本；法规被废止的，除由其他法规规定废止该法规的以外，由常务委员会发布公告予以公布。
日数余量 · 「30日内」
-/
def check_8758a9f61eb9_47 := remaining .day 30
theorem rule_8758a9f61eb9_47 (used : Nat) :
    (∃ r : Int, check_8758a9f61eb9_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8758a9f61eb9_47 .day 29, check_8758a9f61eb9_47 .day 30, check_8758a9f61eb9_47 .day 31, check_8758a9f61eb9_47 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文
第四十八条　常务委员会在法规公布后15日内将公告、法规文本、草案的说明等有关材料报送省人民代表大会常务委员会。自治条例和单行条例对法律、行政法规、地方性法规作出变通规定的，应当说明变通的情况。
日数余量 · 「15日内」
-/
def check_8758a9f61eb9_48 := remaining .day 15
theorem rule_8758a9f61eb9_48 (used : Nat) :
    (∃ r : Int, check_8758a9f61eb9_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8758a9f61eb9_48 .day 14, check_8758a9f61eb9_48 .day 15, check_8758a9f61eb9_48 .day 16, check_8758a9f61eb9_48 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
