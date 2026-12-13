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

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第五十五条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41a42e14d482_55 := reached 20221101
theorem rule_41a42e14d482_55 (d : Nat) (h : check_41a42e14d482_55 d) (later : Nat) (le : d ≤ later) :
    check_41a42e14d482_55 later := reached_later h le
example : ¬ check_41a42e14d482_55 20221031 ∧ check_41a42e14d482_55 20221101 := by
  unfold check_41a42e14d482_55 reached
  decide

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第七十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a1ff0c24bb8_70 (published day : Nat) := reached published day
theorem rule_1a1ff0c24bb8_70 (published d later : Nat) (h : check_1a1ff0c24bb8_70 published d) (le : d ≤ later) :
    check_1a1ff0c24bb8_70 published later := reached_later h le
example : ¬ check_1a1ff0c24bb8_70 20240229 20240228 := by
  unfold check_1a1ff0c24bb8_70 reached
  decide
example : check_1a1ff0c24bb8_70 20240229 20240229 ∧ check_1a1ff0c24bb8_70 20240229 20240301 := by
  unfold check_1a1ff0c24bb8_70 reached
  decide

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第五十三条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_82a418a2be96_53 := reached 20220501
theorem rule_82a418a2be96_53 (d : Nat) (h : check_82a418a2be96_53 d) (later : Nat) (le : d ≤ later) :
    check_82a418a2be96_53 later := reached_later h le
example : ¬ check_82a418a2be96_53 20220430 ∧ check_82a418a2be96_53 20220501 := by
  unfold check_82a418a2be96_53 reached
  decide

end LocalLaw.Supplement
