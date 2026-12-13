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

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文节选
第二十六条（节选）　本条例（原称《山东省涉案物品价格鉴证条例》）自2002年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34e1f9b0d3fe_26 := reached 20020901
theorem rule_34e1f9b0d3fe_26 (d : Nat) (h : check_34e1f9b0d3fe_26 d) (later : Nat) (le : d ≤ later) :
    check_34e1f9b0d3fe_26 later := reached_later h le
example : ¬ check_34e1f9b0d3fe_26 20020831 ∧ check_34e1f9b0d3fe_26 20020901 := by
  unfold check_34e1f9b0d3fe_26 reached
  decide

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第三十五条（节选）　本条例自1996年10月1日起施行
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed99be269c28_35 := reached 19961001
theorem rule_ed99be269c28_35 (d : Nat) (h : check_ed99be269c28_35 d) (later : Nat) (le : d ≤ later) :
    check_ed99be269c28_35 later := reached_later h le
example : ¬ check_ed99be269c28_35 19960930 ∧ check_ed99be269c28_35 19961001 := by
  unfold check_ed99be269c28_35 reached
  decide

/- 《山东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df91634095415
原文节选
第十五条（节选）　本条例（原称《山东省行政性事业性收费管理条例》）自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_31db93e940da_15 (published day : Nat) := reached published day
theorem rule_31db93e940da_15 (published d later : Nat) (h : check_31db93e940da_15 published d) (le : d ≤ later) :
    check_31db93e940da_15 published later := reached_later h le
example : ¬ check_31db93e940da_15 20240229 20240228 := by
  unfold check_31db93e940da_15 reached
  decide
example : check_31db93e940da_15 20240229 20240229 ∧ check_31db93e940da_15 20240229 20240301 := by
  unfold check_31db93e940da_15 reached
  decide

end LocalLaw.Supplement
