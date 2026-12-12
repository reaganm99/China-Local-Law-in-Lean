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

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文
第四十七条　自治州人民代表大会及其常务委员会制定的地方性法规、自治条例和单行条例应当自公布之日起十五日内，由自治州人民代表大会常务委员会将有关备案材料报自治区人民代表大会常务委员会。
日数余量 · 「自治州人民代表大会及其常务委员会制定的地方性法规、自治条例和单行条例应当自公布之日起十五日内」
-/
def check_1d541eeecafa_47 := remaining .day 15
theorem rule_1d541eeecafa_47 (used : Nat) :
    (∃ r : Int, check_1d541eeecafa_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1d541eeecafa_47 .day 14, check_1d541eeecafa_47 .day 15, check_1d541eeecafa_47 .day 16, check_1d541eeecafa_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
原文
第四十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_2c428dda46f2_40 := reached 20240101
theorem rule_2c428dda46f2_40 (d : Nat) (h : check_2c428dda46f2_40 d) (later : Nat) (le : d ≤ later) :
    check_2c428dda46f2_40 later := reached_later h le
example : ¬ check_2c428dda46f2_40 20231231 ∧ check_2c428dda46f2_40 20240101 := by
  unfold check_2c428dda46f2_40 reached
  decide

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文
第二十八条　本条例自2017年10月1日起施行。
施行日 · 「本条例自2017年10月1日起施行。」
-/
def check_31e098dac39d_28 := reached 20171001
theorem rule_31e098dac39d_28 (d : Nat) (h : check_31e098dac39d_28 d) (later : Nat) (le : d ≤ later) :
    check_31e098dac39d_28 later := reached_later h le
example : ¬ check_31e098dac39d_28 20170930 ∧ check_31e098dac39d_28 20171001 := by
  unfold check_31e098dac39d_28 reached
  decide

end LocalLaw.Supplement
