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

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文
第十二条　自治州地方性法规规定的事项，有下列情形之一的，应当由自治州人民代表大会通过：
（一）涉及自治州人民代表大会职权和本行政区域特别重大的事项；
（二）自治州人民代表大会认为应当由其制定地方性法规的事项。
任一情形 · 「自治州地方性法规规定的事项，有下列情形之一的，应当由自治州人民代表大会通过：」
-/
def check_f8464127ec6a_12 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_f8464127ec6a_12 (x1 x2 : Bool) :
    check_f8464127ec6a_12 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_f8464127ec6a_12]
example : (check_f8464127ec6a_12 false false, check_f8464127ec6a_12 false true, check_f8464127ec6a_12 true false) =
    (false, true, true) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文
第二十四条　自治州人民代表大会通过的地方性法规、自治条例和单行条例，应当自通过之日起三十日内，由常务委员会报请自治区人民代表大会常务委员会审查批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起三十日内」
-/
def check_f8464127ec6a_24 := remaining .day 30
theorem rule_f8464127ec6a_24 (used : Nat) :
    (∃ r : Int, check_f8464127ec6a_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f8464127ec6a_24 .day 29, check_f8464127ec6a_24 .day 30, check_f8464127ec6a_24 .day 31, check_f8464127ec6a_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文
第四十二条　常务委员会通过的地方性法规，应当自通过之日起三十日内，由常务委员会报请自治区人民代表大会常务委员会审查批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自通过之日起三十日内」
-/
def check_f8464127ec6a_42 := remaining .day 30
theorem rule_f8464127ec6a_42 (used : Nat) :
    (∃ r : Int, check_f8464127ec6a_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f8464127ec6a_42 .day 29, check_f8464127ec6a_42 .day 30, check_f8464127ec6a_42 .day 31, check_f8464127ec6a_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文
第四十九条　地方性法规、自治条例和单行条例解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行统一审议，提出地方性法规、自治条例和单行条例解释草案表决稿，由主任会议决定交付全体会议表决。
地方性法规、自治条例和单行条例解释自通过之日起三十日内报请自治区人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
日数余量 · 「自治条例和单行条例解释自通过之日起三十日内」
-/
def check_f8464127ec6a_49 := remaining .day 30
theorem rule_f8464127ec6a_49 (used : Nat) :
    (∃ r : Int, check_f8464127ec6a_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f8464127ec6a_49 .day 29, check_f8464127ec6a_49 .day 30, check_f8464127ec6a_49 .day 31, check_f8464127ec6a_49 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文
第六十条　自治州人民代表大会及其常务委员会制定的地方性法规、自治条例和单行条例，由常务委员会在法规公布后三十日内报自治区人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_f8464127ec6a_60 := remaining .day 30
theorem rule_f8464127ec6a_60 (used : Nat) :
    (∃ r : Int, check_f8464127ec6a_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f8464127ec6a_60 .day 29, check_f8464127ec6a_60 .day 30, check_f8464127ec6a_60 .day 31, check_f8464127ec6a_60 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文
第六十三条　本规则自2025年5月1日起施行。
施行日 · 「本规则自2025年5月1日起施行。」
-/
def check_073362df1073_63 := reached 20250501
theorem rule_073362df1073_63 (d : Nat) (h : check_073362df1073_63 d) (later : Nat) (le : d ≤ later) :
    check_073362df1073_63 later := reached_later h le
example : ¬ check_073362df1073_63 20250430 ∧ check_073362df1073_63 20250501 := by
  unfold check_073362df1073_63 reached
  decide

end LocalLaw.Supplement
