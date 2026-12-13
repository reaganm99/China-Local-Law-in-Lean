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

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第四十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee8032f9c823_45 (published day : Nat) := reached published day
theorem rule_ee8032f9c823_45 (published d later : Nat) (h : check_ee8032f9c823_45 published d) (le : d ≤ later) :
    check_ee8032f9c823_45 published later := reached_later h le
example : ¬ check_ee8032f9c823_45 20240229 20240228 := by
  unfold check_ee8032f9c823_45 reached
  decide
example : check_ee8032f9c823_45 20240229 20240229 ∧ check_ee8032f9c823_45 20240229 20240301 := by
  unfold check_ee8032f9c823_45 reached
  decide

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第四十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_485532ed9ccc_48 (published day : Nat) := reached published day
theorem rule_485532ed9ccc_48 (published d later : Nat) (h : check_485532ed9ccc_48 published d) (le : d ≤ later) :
    check_485532ed9ccc_48 published later := reached_later h le
example : ¬ check_485532ed9ccc_48 20240229 20240228 := by
  unfold check_485532ed9ccc_48 reached
  decide
example : check_485532ed9ccc_48 20240229 20240229 ∧ check_485532ed9ccc_48 20240229 20240301 := by
  unfold check_485532ed9ccc_48 reached
  decide

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第五十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_79ab1049284c_55 (published day : Nat) := reached published day
theorem rule_79ab1049284c_55 (published d later : Nat) (h : check_79ab1049284c_55 published d) (le : d ≤ later) :
    check_79ab1049284c_55 published later := reached_later h le
example : ¬ check_79ab1049284c_55 20240229 20240228 := by
  unfold check_79ab1049284c_55 reached
  decide
example : check_79ab1049284c_55 20240229 20240229 ∧ check_79ab1049284c_55 20240229 20240301 := by
  unfold check_79ab1049284c_55 reached
  decide

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第四十三条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_820c4fada633_43 (published day : Nat) := reached published day
theorem rule_820c4fada633_43 (published d later : Nat) (h : check_820c4fada633_43 published d) (le : d ≤ later) :
    check_820c4fada633_43 published later := reached_later h le
example : ¬ check_820c4fada633_43 20240229 20240228 := by
  unfold check_820c4fada633_43 reached
  decide
example : check_820c4fada633_43 20240229 20240229 ∧ check_820c4fada633_43 20240229 20240301 := by
  unfold check_820c4fada633_43 reached
  decide

end LocalLaw.Supplement
