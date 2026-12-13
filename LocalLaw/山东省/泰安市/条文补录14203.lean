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

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第六十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_deea71102baa_63 (published day : Nat) := reached published day
theorem rule_deea71102baa_63 (published d later : Nat) (h : check_deea71102baa_63 published d) (le : d ≤ later) :
    check_deea71102baa_63 published later := reached_later h le
example : ¬ check_deea71102baa_63 20240229 20240228 := by
  unfold check_deea71102baa_63 reached
  decide
example : check_deea71102baa_63 20240229 20240229 ∧ check_deea71102baa_63 20240229 20240301 := by
  unfold check_deea71102baa_63 reached
  decide

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第四十四条（节选）　本条例自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2c5ca888163_44 := reached 20181101
theorem rule_b2c5ca888163_44 (d : Nat) (h : check_b2c5ca888163_44 d) (later : Nat) (le : d ≤ later) :
    check_b2c5ca888163_44 later := reached_later h le
example : ¬ check_b2c5ca888163_44 20181031 ∧ check_b2c5ca888163_44 20181101 := by
  unfold check_b2c5ca888163_44 reached
  decide

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第三十九条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e8a7e200f7a_39 := reached 20230901
theorem rule_0e8a7e200f7a_39 (d : Nat) (h : check_0e8a7e200f7a_39 d) (later : Nat) (le : d ≤ later) :
    check_0e8a7e200f7a_39 later := reached_later h le
example : ¬ check_0e8a7e200f7a_39 20230831 ∧ check_0e8a7e200f7a_39 20230901 := by
  unfold check_0e8a7e200f7a_39 reached
  decide

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第四十八条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b547e52de0d2_48 := reached 20200301
theorem rule_b547e52de0d2_48 (d : Nat) (h : check_b547e52de0d2_48 d) (later : Nat) (le : d ≤ later) :
    check_b547e52de0d2_48 later := reached_later h le
example : ¬ check_b547e52de0d2_48 20200229 ∧ check_b547e52de0d2_48 20200301 := by
  unfold check_b547e52de0d2_48 reached
  decide

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第四十八条（节选）　本条例自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b36fc171dda_48 := reached 20201101
theorem rule_0b36fc171dda_48 (d : Nat) (h : check_0b36fc171dda_48 d) (later : Nat) (le : d ≤ later) :
    check_0b36fc171dda_48 later := reached_later h le
example : ¬ check_0b36fc171dda_48 20201031 ∧ check_0b36fc171dda_48 20201101 := by
  unfold check_0b36fc171dda_48 reached
  decide

end LocalLaw.Supplement
