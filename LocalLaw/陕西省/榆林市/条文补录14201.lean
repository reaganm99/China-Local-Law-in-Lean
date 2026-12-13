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

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第八十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ddab9aed31ca_82 (published day : Nat) := reached published day
theorem rule_ddab9aed31ca_82 (published d later : Nat) (h : check_ddab9aed31ca_82 published d) (le : d ≤ later) :
    check_ddab9aed31ca_82 published later := reached_later h le
example : ¬ check_ddab9aed31ca_82 20240229 20240228 := by
  unfold check_ddab9aed31ca_82 reached
  decide
example : check_ddab9aed31ca_82 20240229 20240229 ∧ check_ddab9aed31ca_82 20240229 20240301 := by
  unfold check_ddab9aed31ca_82 reached
  decide

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第四十一条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_58291c31fa99_41 := reached 20181001
theorem rule_58291c31fa99_41 (d : Nat) (h : check_58291c31fa99_41 d) (later : Nat) (le : d ≤ later) :
    check_58291c31fa99_41 later := reached_later h le
example : ¬ check_58291c31fa99_41 20180930 ∧ check_58291c31fa99_41 20181001 := by
  unfold check_58291c31fa99_41 reached
  decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第七十条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4454751c6179_70 := reached 20191001
theorem rule_4454751c6179_70 (d : Nat) (h : check_4454751c6179_70 d) (later : Nat) (le : d ≤ later) :
    check_4454751c6179_70 later := reached_later h le
example : ¬ check_4454751c6179_70 20190930 ∧ check_4454751c6179_70 20191001 := by
  unfold check_4454751c6179_70 reached
  decide

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第四十四条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_749cf656eb43_44 := reached 20200801
theorem rule_749cf656eb43_44 (d : Nat) (h : check_749cf656eb43_44 d) (later : Nat) (le : d ≤ later) :
    check_749cf656eb43_44 later := reached_later h le
example : ¬ check_749cf656eb43_44 20200731 ∧ check_749cf656eb43_44 20200801 := by
  unfold check_749cf656eb43_44 reached
  decide

end LocalLaw.Supplement
