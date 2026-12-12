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

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
原文
第三十一条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_663943060dda_31 := reached 20201101
theorem rule_663943060dda_31 (d : Nat) (h : check_663943060dda_31 d) (later : Nat) (le : d ≤ later) :
    check_663943060dda_31 later := reached_later h le
example : ¬ check_663943060dda_31 20201031 ∧ check_663943060dda_31 20201101 := by
  unfold check_663943060dda_31 reached
  decide

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文
第四十四条　规章应当自公布之日起三十日内报送常务委员会备案。
报送备案的文件应当包括下列内容：
（一）备案报告；
（二）规章正式文本及其说明；
（三）制定规章的法律、行政法规、地方性法规依据。
日数余量 · 「自公布之日起三十日内」
-/
def check_c870e5fa9ef4_44 := remaining .day 30
theorem rule_c870e5fa9ef4_44 (used : Nat) :
    (∃ r : Int, check_c870e5fa9ef4_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c870e5fa9ef4_44 .day 29, check_c870e5fa9ef4_44 .day 30, check_c870e5fa9ef4_44 .day 31, check_c870e5fa9ef4_44 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文
第四十六条　规章有下列情形之一的，常务委员会有权予以撤销：
（一）超越法定权限的；
（二）与法律、行政法规、地方性法规相抵触的；
（三）没有法律、行政法规、地方性法规依据，减损公民、法人和其他组织的合法权利，或者增加公民、法人和其他组织的义务的；
（四）违反法定程序的；
（五）规章的规定被认为不适当，应当予以撤销的；
（六）其他不符合规定情形的。
任一情形 · 「规章有下列情形之一的，常务委员会有权予以撤销：」
-/
def check_c870e5fa9ef4_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c870e5fa9ef4_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c870e5fa9ef4_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c870e5fa9ef4_46, and_assoc]
example : (check_c870e5fa9ef4_46 false false false false false false, check_c870e5fa9ef4_46 false false false false false true, check_c870e5fa9ef4_46 true false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
