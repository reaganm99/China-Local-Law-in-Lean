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

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第七十三条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4702428dd60a_73 := reached 20210701
theorem rule_4702428dd60a_73 (d : Nat) (h : check_4702428dd60a_73 d) (later : Nat) (le : d ≤ later) :
    check_4702428dd60a_73 later := reached_later h le
example : ¬ check_4702428dd60a_73 20210630 ∧ check_4702428dd60a_73 20210701 := by
  unfold check_4702428dd60a_73 reached
  decide

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第四十条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3bca8d2c5830_40 := reached 20200301
theorem rule_3bca8d2c5830_40 (d : Nat) (h : check_3bca8d2c5830_40 d) (later : Nat) (le : d ≤ later) :
    check_3bca8d2c5830_40 later := reached_later h le
example : ¬ check_3bca8d2c5830_40 20200229 ∧ check_3bca8d2c5830_40 20200301 := by
  unfold check_3bca8d2c5830_40 reached
  decide

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第四十七条（节选）　本条例自2014年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_df810be7c986_47 := reached 20141101
theorem rule_df810be7c986_47 (d : Nat) (h : check_df810be7c986_47 d) (later : Nat) (le : d ≤ later) :
    check_df810be7c986_47 later := reached_later h le
example : ¬ check_df810be7c986_47 20141031 ∧ check_df810be7c986_47 20141101 := by
  unfold check_df810be7c986_47 reached
  decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第四十六条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e776f1680922_46 := reached 20110501
theorem rule_e776f1680922_46 (d : Nat) (h : check_e776f1680922_46 d) (later : Nat) (le : d ≤ later) :
    check_e776f1680922_46 later := reached_later h le
example : ¬ check_e776f1680922_46 20110430 ∧ check_e776f1680922_46 20110501 := by
  unfold check_e776f1680922_46 reached
  decide

end LocalLaw.Supplement
