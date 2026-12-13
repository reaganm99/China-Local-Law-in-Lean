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

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第八十七条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_59faf37ad97a_87 := reached 20200301
theorem rule_59faf37ad97a_87 (d : Nat) (h : check_59faf37ad97a_87 d) (later : Nat) (le : d ≤ later) :
    check_59faf37ad97a_87 later := reached_later h le
example : ¬ check_59faf37ad97a_87 20200229 ∧ check_59faf37ad97a_87 20200301 := by
  unfold check_59faf37ad97a_87 reached
  decide

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第六十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd807b6b9127_69 (published day : Nat) := reached published day
theorem rule_fd807b6b9127_69 (published d later : Nat) (h : check_fd807b6b9127_69 published d) (le : d ≤ later) :
    check_fd807b6b9127_69 published later := reached_later h le
example : ¬ check_fd807b6b9127_69 20240229 20240228 := by
  unfold check_fd807b6b9127_69 reached
  decide
example : check_fd807b6b9127_69 20240229 20240229 ∧ check_fd807b6b9127_69 20240229 20240301 := by
  unfold check_fd807b6b9127_69 reached
  decide

end LocalLaw.Supplement
