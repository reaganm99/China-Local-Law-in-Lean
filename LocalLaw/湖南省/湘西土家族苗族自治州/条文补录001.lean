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

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文
第三十五条　报请批准的地方性法规在省人民代表大会常务委员会批准后三十日内，由州人民代表大会常务委员会发布公告予以公布，并在《团结报》上刊登公告和地方性法规全文。公告中应当载明该地方性法规的制定机关、通过和施行日期，并注明批准机关和批准时间。
地方性法规公布后，应当在《湘西土家族苗族自治州人民代表大会常务委员会公报》和湘西州人大网上全文刊登。在公报上刊登的地方性法规文本为标准文本。地方性法规被修改的，应当公布新的地方性法规文本。地方性法规被废止的，应当由州人民代表大会常务委员会发布公告予以公布。
地方性法规发布公告予以公布之日起十日内，州人民代表大会常务委员会应当将有关地方性法规标准文本和公告等书面报送省人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_01bc652ff294_35 := remaining .day 30
theorem rule_01bc652ff294_35 (used : Nat) :
    (∃ r : Int, check_01bc652ff294_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_01bc652ff294_35 .day 29, check_01bc652ff294_35 .day 30, check_01bc652ff294_35 .day 31, check_01bc652ff294_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文
第三十八条　法规解释草案表决稿由州人民代表大会常务委员会全体组成人员的过半数通过。法规解释作出后，应当自公布之日起三十日内报省人民代表大会常务委员会备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_01bc652ff294_38 := remaining .day 30
theorem rule_01bc652ff294_38 (used : Nat) :
    (∃ r : Int, check_01bc652ff294_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_01bc652ff294_38 .day 29, check_01bc652ff294_38 .day 30, check_01bc652ff294_38 .day 31, check_01bc652ff294_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文
第五十一条　本条例自2020年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_01bc652ff294_51 := reached 20200801
theorem rule_01bc652ff294_51 (d : Nat) (h : check_01bc652ff294_51 d) (later : Nat) (le : d ≤ later) :
    check_01bc652ff294_51 later := reached_later h le
example : ¬ check_01bc652ff294_51 20200731 ∧ check_01bc652ff294_51 20200801 := by
  unfold check_01bc652ff294_51 reached
  decide

end LocalLaw.Supplement
