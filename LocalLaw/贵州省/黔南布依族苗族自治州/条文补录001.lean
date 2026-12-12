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

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文
第三十九条　自治州人民代表大会制定的自治条例、单行条例、地方性法规以及常务委员会制定的地方性法规，由常务委员会在会议通过后三十日内报省人民代表大会常务委员会批准。
日数余量 · 「三十日内」
-/
def check_e6983cc7edef_39 := remaining .day 30
theorem rule_e6983cc7edef_39 (used : Nat) :
    (∃ r : Int, check_e6983cc7edef_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e6983cc7edef_39 .day 29, check_e6983cc7edef_39 .day 30, check_e6983cc7edef_39 .day 31, check_e6983cc7edef_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文
第四十条　经省人民代表大会常务委员会批准的自治条例、单行条例、地方性法规，由常务委员会在批准后的三十日内发布公告予以公布，其文本以及草案的说明、审议结果报告等，应当及时在州人民代表大会常务委员会公报、网站以及本行政区域范围内发行的报纸上刊载。
修改的自治条例、单行条例、地方性法规，应当同时公布新的法规文本。
自治条例、单行条例、地方性法规被废止的，除由其他法规规定废止该法规的以外，由常务委员会发布公告予以公布。
在常务委员会公报上刊登的自治条例、单行条例、地方性法规文本为标准文本。
日数余量 · 「三十日内」
-/
def check_e6983cc7edef_40 := remaining .day 30
theorem rule_e6983cc7edef_40 (used : Nat) :
    (∃ r : Int, check_e6983cc7edef_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e6983cc7edef_40 .day 29, check_e6983cc7edef_40 .day 30, check_e6983cc7edef_40 .day 31, check_e6983cc7edef_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文
第五十一条　自治州人民政府制定的规章应当于公布之日起三十日内报常务委员会备案。
日数余量 · 「自治州人民政府制定的规章应当于公布之日起三十日内」
-/
def check_e6983cc7edef_51 := remaining .day 30
theorem rule_e6983cc7edef_51 (used : Nat) :
    (∃ r : Int, check_e6983cc7edef_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_e6983cc7edef_51 .day 29, check_e6983cc7edef_51 .day 30, check_e6983cc7edef_51 .day 31, check_e6983cc7edef_51 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文
第五十七条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_e6983cc7edef_57 := reached 20260501
theorem rule_e6983cc7edef_57 (d : Nat) (h : check_e6983cc7edef_57 d) (later : Nat) (le : d ≤ later) :
    check_e6983cc7edef_57 later := reached_later h le
example : ¬ check_e6983cc7edef_57 20260430 ∧ check_e6983cc7edef_57 20260501 := by
  unfold check_e6983cc7edef_57 reached
  decide

end LocalLaw.Supplement
