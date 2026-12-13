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

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第三十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bed2130fce79_35 (published day : Nat) := reached published day
theorem rule_bed2130fce79_35 (published d later : Nat) (h : check_bed2130fce79_35 published d) (le : d ≤ later) :
    check_bed2130fce79_35 published later := reached_later h le
example : ¬ check_bed2130fce79_35 20240229 20240228 := by
  unfold check_bed2130fce79_35 reached
  decide
example : check_bed2130fce79_35 20240229 20240229 ∧ check_bed2130fce79_35 20240229 20240301 := by
  unfold check_bed2130fce79_35 reached
  decide

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第二十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_767fbe7d3fb1_22 (published day : Nat) := reached published day
theorem rule_767fbe7d3fb1_22 (published d later : Nat) (h : check_767fbe7d3fb1_22 published d) (le : d ≤ later) :
    check_767fbe7d3fb1_22 published later := reached_later h le
example : ¬ check_767fbe7d3fb1_22 20240229 20240228 := by
  unfold check_767fbe7d3fb1_22 reached
  decide
example : check_767fbe7d3fb1_22 20240229 20240229 ∧ check_767fbe7d3fb1_22 20240229 20240301 := by
  unfold check_767fbe7d3fb1_22 reached
  decide

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第三十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b04108c9d107_39 (published day : Nat) := reached published day
theorem rule_b04108c9d107_39 (published d later : Nat) (h : check_b04108c9d107_39 published d) (le : d ≤ later) :
    check_b04108c9d107_39 published later := reached_later h le
example : ¬ check_b04108c9d107_39 20240229 20240228 := by
  unfold check_b04108c9d107_39 reached
  decide
example : check_b04108c9d107_39 20240229 20240229 ∧ check_b04108c9d107_39 20240229 20240301 := by
  unfold check_b04108c9d107_39 reached
  decide

end LocalLaw.Supplement
