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

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文
第四十条　自治州人民代表大会制定的自治条例、单行条例、地方性法规以及常务委员会制定的地方性法规，由常务委员会在会议通过后三十日内报省人民代表大会常务委员会批准。
日数余量 · 「三十日内」
-/
def check_0e5a96aecc88_40 := remaining .day 30
theorem rule_0e5a96aecc88_40 (used : Nat) :
    (∃ r : Int, check_0e5a96aecc88_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0e5a96aecc88_40 .day 29, check_0e5a96aecc88_40 .day 30, check_0e5a96aecc88_40 .day 31, check_0e5a96aecc88_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文
第四十一条　经省人民代表大会常务委员会批准的自治条例、单行条例、地方性法规，由常务委员会在批准后的三十日内发布公告予以公布，并在常务委员会公报、网站和黔东南日报等州内主要媒体上刊载。
修改的自治条例、单行条例、地方性法规，应当同时公布新的法规文本。
单行条例、地方性法规被废止的，除由其他法规规定废止的以外，由常务委员会发布公告予以公布。
在常务委员会公报上刊登的自治条例、单行条例、地方性法规文本为标准文本。
日数余量 · 「三十日内」
-/
def check_0e5a96aecc88_41 := remaining .day 30
theorem rule_0e5a96aecc88_41 (used : Nat) :
    (∃ r : Int, check_0e5a96aecc88_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0e5a96aecc88_41 .day 29, check_0e5a96aecc88_41 .day 30, check_0e5a96aecc88_41 .day 31, check_0e5a96aecc88_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文
第五十二条　自治州人民政府制定的规章应当于公布后三十日内报常务委员会备案。
政府规章报送备案应当提交规章文本、说明和备案报告。
日数余量 · 「三十日内」
-/
def check_0e5a96aecc88_52 := remaining .day 30
theorem rule_0e5a96aecc88_52 (used : Nat) :
    (∃ r : Int, check_0e5a96aecc88_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0e5a96aecc88_52 .day 29, check_0e5a96aecc88_52 .day 30, check_0e5a96aecc88_52 .day 31, check_0e5a96aecc88_52 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
