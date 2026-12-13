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

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第六十条（节选）　本条例自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc288d91b5cd_60 := reached 20060501
theorem rule_fc288d91b5cd_60 (d : Nat) (h : check_fc288d91b5cd_60 d) (later : Nat) (le : d ≤ later) :
    check_fc288d91b5cd_60 later := reached_later h le
example : ¬ check_fc288d91b5cd_60 20060430 ∧ check_fc288d91b5cd_60 20060501 := by
  unfold check_fc288d91b5cd_60 reached
  decide

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第四十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d62ee5de5ed7_45 (published day : Nat) := reached published day
theorem rule_d62ee5de5ed7_45 (published d later : Nat) (h : check_d62ee5de5ed7_45 published d) (le : d ≤ later) :
    check_d62ee5de5ed7_45 published later := reached_later h le
example : ¬ check_d62ee5de5ed7_45 20240229 20240228 := by
  unfold check_d62ee5de5ed7_45 reached
  decide
example : check_d62ee5de5ed7_45 20240229 20240229 ∧ check_d62ee5de5ed7_45 20240229 20240301 := by
  unfold check_d62ee5de5ed7_45 reached
  decide

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f8c9b50beff_36 (published day : Nat) := reached published day
theorem rule_4f8c9b50beff_36 (published d later : Nat) (h : check_4f8c9b50beff_36 published d) (le : d ≤ later) :
    check_4f8c9b50beff_36 published later := reached_later h le
example : ¬ check_4f8c9b50beff_36 20240229 20240228 := by
  unfold check_4f8c9b50beff_36 reached
  decide
example : check_4f8c9b50beff_36 20240229 20240229 ∧ check_4f8c9b50beff_36 20240229 20240301 := by
  unfold check_4f8c9b50beff_36 reached
  decide

end LocalLaw.Supplement
