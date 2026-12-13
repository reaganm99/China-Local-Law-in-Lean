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

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第三十条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a218b639cc4c_30 := reached 20180301
theorem rule_a218b639cc4c_30 (d : Nat) (h : check_a218b639cc4c_30 d) (later : Nat) (le : d ≤ later) :
    check_a218b639cc4c_30 later := reached_later h le
example : ¬ check_a218b639cc4c_30 20180228 ∧ check_a218b639cc4c_30 20180301 := by
  unfold check_a218b639cc4c_30 reached
  decide

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第四十三条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e148edcf900_43 := reached 20190101
theorem rule_5e148edcf900_43 (d : Nat) (h : check_5e148edcf900_43 d) (later : Nat) (le : d ≤ later) :
    check_5e148edcf900_43 later := reached_later h le
example : ¬ check_5e148edcf900_43 20181231 ∧ check_5e148edcf900_43 20190101 := by
  unfold check_5e148edcf900_43 reached
  decide

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第二十八条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dda2eaa1bdba_28 := reached 20221001
theorem rule_dda2eaa1bdba_28 (d : Nat) (h : check_dda2eaa1bdba_28 d) (later : Nat) (le : d ≤ later) :
    check_dda2eaa1bdba_28 later := reached_later h le
example : ¬ check_dda2eaa1bdba_28 20220930 ∧ check_dda2eaa1bdba_28 20221001 := by
  unfold check_dda2eaa1bdba_28 reached
  decide

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第三十一条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f6e60c8bd0c_31 := reached 20180301
theorem rule_1f6e60c8bd0c_31 (d : Nat) (h : check_1f6e60c8bd0c_31 d) (later : Nat) (le : d ≤ later) :
    check_1f6e60c8bd0c_31 later := reached_later h le
example : ¬ check_1f6e60c8bd0c_31 20180228 ∧ check_1f6e60c8bd0c_31 20180301 := by
  unfold check_1f6e60c8bd0c_31 reached
  decide

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第八十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a34a827487c2_82 (published day : Nat) := reached published day
theorem rule_a34a827487c2_82 (published d later : Nat) (h : check_a34a827487c2_82 published d) (le : d ≤ later) :
    check_a34a827487c2_82 published later := reached_later h le
example : ¬ check_a34a827487c2_82 20240229 20240228 := by
  unfold check_a34a827487c2_82 reached
  decide
example : check_a34a827487c2_82 20240229 20240229 ∧ check_a34a827487c2_82 20240229 20240301 := by
  unfold check_a34a827487c2_82 reached
  decide

end LocalLaw.Supplement
