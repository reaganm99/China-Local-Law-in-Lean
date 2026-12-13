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

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第八十四条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c8889f3aa24_84 := reached 20160501
theorem rule_7c8889f3aa24_84 (d : Nat) (h : check_7c8889f3aa24_84 d) (later : Nat) (le : d ≤ later) :
    check_7c8889f3aa24_84 later := reached_later h le
example : ¬ check_7c8889f3aa24_84 20160430 ∧ check_7c8889f3aa24_84 20160501 := by
  unfold check_7c8889f3aa24_84 reached
  decide

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第四十二条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_08d869833df1_42 := reached 20210101
theorem rule_08d869833df1_42 (d : Nat) (h : check_08d869833df1_42 d) (later : Nat) (le : d ≤ later) :
    check_08d869833df1_42 later := reached_later h le
example : ¬ check_08d869833df1_42 20201231 ∧ check_08d869833df1_42 20210101 := by
  unfold check_08d869833df1_42 reached
  decide

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第五十五条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f77949ce1559_55 := reached 20180901
theorem rule_f77949ce1559_55 (d : Nat) (h : check_f77949ce1559_55 d) (later : Nat) (le : d ≤ later) :
    check_f77949ce1559_55 later := reached_later h le
example : ¬ check_f77949ce1559_55 20180831 ∧ check_f77949ce1559_55 20180901 := by
  unfold check_f77949ce1559_55 reached
  decide

end LocalLaw.Supplement
