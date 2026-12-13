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

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第六十九条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d5ed61d42c6_69 := reached 20210301
theorem rule_1d5ed61d42c6_69 (d : Nat) (h : check_1d5ed61d42c6_69 d) (later : Nat) (le : d ≤ later) :
    check_1d5ed61d42c6_69 later := reached_later h le
example : ¬ check_1d5ed61d42c6_69 20210228 ∧ check_1d5ed61d42c6_69 20210301 := by
  unfold check_1d5ed61d42c6_69 reached
  decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第八十四条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c558358b5288_84 := reached 20170301
theorem rule_c558358b5288_84 (d : Nat) (h : check_c558358b5288_84 d) (later : Nat) (le : d ≤ later) :
    check_c558358b5288_84 later := reached_later h le
example : ¬ check_c558358b5288_84 20170228 ∧ check_c558358b5288_84 20170301 := by
  unfold check_c558358b5288_84 reached
  decide

end LocalLaw.Supplement
