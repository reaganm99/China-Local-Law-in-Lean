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

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第五十一条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95c5dd905a4d_51 := reached 20230701
theorem rule_95c5dd905a4d_51 (d : Nat) (h : check_95c5dd905a4d_51 d) (later : Nat) (le : d ≤ later) :
    check_95c5dd905a4d_51 later := reached_later h le
example : ¬ check_95c5dd905a4d_51 20230630 ∧ check_95c5dd905a4d_51 20230701 := by
  unfold check_95c5dd905a4d_51 reached
  decide

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第二十三条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_74554da5cc20_23 := reached 20210501
theorem rule_74554da5cc20_23 (d : Nat) (h : check_74554da5cc20_23 d) (later : Nat) (le : d ≤ later) :
    check_74554da5cc20_23 later := reached_later h le
example : ¬ check_74554da5cc20_23 20210430 ∧ check_74554da5cc20_23 20210501 := by
  unfold check_74554da5cc20_23 reached
  decide

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第七十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_905f717b5231_75 (published day : Nat) := reached published day
theorem rule_905f717b5231_75 (published d later : Nat) (h : check_905f717b5231_75 published d) (le : d ≤ later) :
    check_905f717b5231_75 published later := reached_later h le
example : ¬ check_905f717b5231_75 20240229 20240228 := by
  unfold check_905f717b5231_75 reached
  decide
example : check_905f717b5231_75 20240229 20240229 ∧ check_905f717b5231_75 20240229 20240301 := by
  unfold check_905f717b5231_75 reached
  decide

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第二十七条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7554250bfca3_27 := reached 20180101
theorem rule_7554250bfca3_27 (d : Nat) (h : check_7554250bfca3_27 d) (later : Nat) (le : d ≤ later) :
    check_7554250bfca3_27 later := reached_later h le
example : ¬ check_7554250bfca3_27 20171231 ∧ check_7554250bfca3_27 20180101 := by
  unfold check_7554250bfca3_27 reached
  decide

end LocalLaw.Supplement
