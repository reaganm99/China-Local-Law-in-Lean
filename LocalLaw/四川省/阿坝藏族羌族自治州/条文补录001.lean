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

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文
第五十三条　规章有下列情形之一的，常务委员会有权予以撤销：
(一)超越法定权限的；
(二)与宪法、法律、行政法规、地方性法规相抵触的；
(三)没有法律、行政法规、地方性法规依据，减损公民、法人和其他组织的合法权利，或者增加公民、法人和其他组织义务的；
(四)违反法定程序的；
(五)规章的规定被认为不适当，应当予以撤销的；
(六)其他不符合规定情形的。
任一情形 · 「规章有下列情形之一的，常务委员会有权予以撤销：」
-/
def check_73c48b1aaf1b_53 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_73c48b1aaf1b_53 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_73c48b1aaf1b_53 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_73c48b1aaf1b_53, and_assoc]
example : (check_73c48b1aaf1b_53 false false false false false false, check_73c48b1aaf1b_53 false false false false false true, check_73c48b1aaf1b_53 true false false false false false) =
    (false, true, true) := by decide

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文
第六十一条　本条例自2018年8月1日起施行。
施行日 · 「本条例自2018年8月1日起施行。」
-/
def check_73c48b1aaf1b_61 := reached 20180801
theorem rule_73c48b1aaf1b_61 (d : Nat) (h : check_73c48b1aaf1b_61 d) (later : Nat) (le : d ≤ later) :
    check_73c48b1aaf1b_61 later := reached_later h le
example : ¬ check_73c48b1aaf1b_61 20180731 ∧ check_73c48b1aaf1b_61 20180801 := by
  unfold check_73c48b1aaf1b_61 reached
  decide

end LocalLaw.Supplement
