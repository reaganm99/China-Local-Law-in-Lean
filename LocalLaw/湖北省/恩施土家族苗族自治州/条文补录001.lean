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

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文
第三十一条　州人民代表大会通过的法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_e974b325f56d_31 := remaining .day 15
theorem rule_e974b325f56d_31 (used : Nat) :
    (∃ r : Int, check_e974b325f56d_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e974b325f56d_31 .day 14, check_e974b325f56d_31 .day 15, check_e974b325f56d_31 .day 16, check_e974b325f56d_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文
第五十一条　常务委员会通过的法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起十五日内」
-/
def check_e974b325f56d_51 := remaining .day 15
theorem rule_e974b325f56d_51 (used : Nat) :
    (∃ r : Int, check_e974b325f56d_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e974b325f56d_51 .day 14, check_e974b325f56d_51 .day 15, check_e974b325f56d_51 .day 16, check_e974b325f56d_51 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文
第五十五条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
常务委员会通过的法规解释，应当自公布之日起七日内，由常务委员会报省人民代表大会常务委员会备案。
日数余量 · 「自公布之日起七日内」
-/
def check_e974b325f56d_55 := remaining .day 7
theorem rule_e974b325f56d_55 (used : Nat) :
    (∃ r : Int, check_e974b325f56d_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e974b325f56d_55 .day 6, check_e974b325f56d_55 .day 7, check_e974b325f56d_55 .day 8, check_e974b325f56d_55 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文
第五十九条　常务委员会报请省人民代表大会常务委员会批准法规，应当提供法规文本、说明和必要的参阅资料。
法规经批准后，常务委员会发布的公告应当载明该法规的制定、批准机关和通过、批准、施行日期；经过修改的法规，应当依次载明修改、批准机关和修改、批准日期。
对涉及公民、法人和其他组织权利义务以及其他重要事项的法规，从公布到施行的日期，一般不得少于六十日。
法规经批准后，法规文本以及发布的公告、草案的说明、修改情况的说明等，应当及时在常务委员会公报上刊登，在恩施人大网公布，并于十五日内在《恩施日报》上刊登。
在常务委员会公报上刊登的法规文本为标准文本。
日数余量 · 「十五日内」
-/
def check_e974b325f56d_59 := remaining .day 15
theorem rule_e974b325f56d_59 (used : Nat) :
    (∃ r : Int, check_e974b325f56d_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e974b325f56d_59 .day 14, check_e974b325f56d_59 .day 15, check_e974b325f56d_59 .day 16, check_e974b325f56d_59 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
