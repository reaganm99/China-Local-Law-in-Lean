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

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第八十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77da23ff9927_84 (published day : Nat) := reached published day
theorem rule_77da23ff9927_84 (published d later : Nat) (h : check_77da23ff9927_84 published d) (le : d ≤ later) :
    check_77da23ff9927_84 published later := reached_later h le
example : ¬ check_77da23ff9927_84 20240229 20240228 := by
  unfold check_77da23ff9927_84 reached
  decide
example : check_77da23ff9927_84 20240229 20240229 ∧ check_77da23ff9927_84 20240229 20240301 := by
  unfold check_77da23ff9927_84 reached
  decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第四十一条（节选）　本条例自2026年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc5fd54fd3b5_41 := reached 20260301
theorem rule_cc5fd54fd3b5_41 (d : Nat) (h : check_cc5fd54fd3b5_41 d) (later : Nat) (le : d ≤ later) :
    check_cc5fd54fd3b5_41 later := reached_later h le
example : ¬ check_cc5fd54fd3b5_41 20260228 ∧ check_cc5fd54fd3b5_41 20260301 := by
  unfold check_cc5fd54fd3b5_41 reached
  decide

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第六十五条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01c1ef5b7e52_65 := reached 20190101
theorem rule_01c1ef5b7e52_65 (d : Nat) (h : check_01c1ef5b7e52_65 d) (later : Nat) (le : d ≤ later) :
    check_01c1ef5b7e52_65 later := reached_later h le
example : ¬ check_01c1ef5b7e52_65 20181231 ∧ check_01c1ef5b7e52_65 20190101 := by
  unfold check_01c1ef5b7e52_65 reached
  decide

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第三十九条（节选）　本条例自2023年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5075cc15ef91_39 := reached 20230401
theorem rule_5075cc15ef91_39 (d : Nat) (h : check_5075cc15ef91_39 d) (later : Nat) (le : d ≤ later) :
    check_5075cc15ef91_39 later := reached_later h le
example : ¬ check_5075cc15ef91_39 20230331 ∧ check_5075cc15ef91_39 20230401 := by
  unfold check_5075cc15ef91_39 reached
  decide

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第四十八条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e981f3d65a4_48 := reached 20180701
theorem rule_9e981f3d65a4_48 (d : Nat) (h : check_9e981f3d65a4_48 d) (later : Nat) (le : d ≤ later) :
    check_9e981f3d65a4_48 later := reached_later h le
example : ¬ check_9e981f3d65a4_48 20180630 ∧ check_9e981f3d65a4_48 20180701 := by
  unfold check_9e981f3d65a4_48 reached
  decide

end LocalLaw.Supplement
