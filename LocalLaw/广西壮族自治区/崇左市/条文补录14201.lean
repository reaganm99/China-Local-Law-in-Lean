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

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第三十一条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_719c4c6a3d9c_31 := reached 20211001
theorem rule_719c4c6a3d9c_31 (d : Nat) (h : check_719c4c6a3d9c_31 d) (later : Nat) (le : d ≤ later) :
    check_719c4c6a3d9c_31 later := reached_later h le
example : ¬ check_719c4c6a3d9c_31 20210930 ∧ check_719c4c6a3d9c_31 20211001 := by
  unfold check_719c4c6a3d9c_31 reached
  decide

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第七十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95b01c94bf01_72 (published day : Nat) := reached published day
theorem rule_95b01c94bf01_72 (published d later : Nat) (h : check_95b01c94bf01_72 published d) (le : d ≤ later) :
    check_95b01c94bf01_72 published later := reached_later h le
example : ¬ check_95b01c94bf01_72 20240229 20240228 := by
  unfold check_95b01c94bf01_72 reached
  decide
example : check_95b01c94bf01_72 20240229 20240229 ∧ check_95b01c94bf01_72 20240229 20240301 := by
  unfold check_95b01c94bf01_72 reached
  decide

end LocalLaw.Supplement
