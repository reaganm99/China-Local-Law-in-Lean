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

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第五十条（节选）　本条例自2013年1月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c79355125bd7_50 := reached 20130101
theorem rule_c79355125bd7_50 (d : Nat) (h : check_c79355125bd7_50 d) (later : Nat) (le : d ≤ later) :
    check_c79355125bd7_50 later := reached_later h le
example : ¬ check_c79355125bd7_50 20121231 ∧ check_c79355125bd7_50 20130101 := by
  unfold check_c79355125bd7_50 reached
  decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第五十七条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ece0de69ede_57 := reached 20141201
theorem rule_5ece0de69ede_57 (d : Nat) (h : check_5ece0de69ede_57 d) (later : Nat) (le : d ≤ later) :
    check_5ece0de69ede_57 later := reached_later h le
example : ¬ check_5ece0de69ede_57 20141130 ∧ check_5ece0de69ede_57 20141201 := by
  unfold check_5ece0de69ede_57 reached
  decide

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第三十七条（节选）　本条例自一九九一年一月一日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ff5b670963e_37 := reached 19910101
theorem rule_1ff5b670963e_37 (d : Nat) (h : check_1ff5b670963e_37 d) (later : Nat) (le : d ≤ later) :
    check_1ff5b670963e_37 later := reached_later h le
example : ¬ check_1ff5b670963e_37 19901231 ∧ check_1ff5b670963e_37 19910101 := by
  unfold check_1ff5b670963e_37 reached
  decide

end LocalLaw.Supplement
