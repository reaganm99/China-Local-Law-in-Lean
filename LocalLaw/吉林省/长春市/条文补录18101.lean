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

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第五十四条（节选）　本条例自发布之日起施行。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a302beea501_54 (released day : Nat) := reached released day
theorem rule_9a302beea501_54 (released d later : Nat) (h : check_9a302beea501_54 released d) (le : d ≤ later) :
    check_9a302beea501_54 released later := reached_later h le
example : ¬ check_9a302beea501_54 20240229 20240228 := by
  unfold check_9a302beea501_54 reached
  decide
example : check_9a302beea501_54 20240229 20240229 ∧ check_9a302beea501_54 20240229 20240301 := by
  unfold check_9a302beea501_54 reached
  decide

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第三十九条（节选）　本条例自颁布之日起施行。
由调用者提供原文所指的颁布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fcab172d4a99_39 (promulgated day : Nat) := reached promulgated day
theorem rule_fcab172d4a99_39 (promulgated d later : Nat) (h : check_fcab172d4a99_39 promulgated d) (le : d ≤ later) :
    check_fcab172d4a99_39 promulgated later := reached_later h le
example : ¬ check_fcab172d4a99_39 20240229 20240228 := by
  unfold check_fcab172d4a99_39 reached
  decide
example : check_fcab172d4a99_39 20240229 20240229 ∧ check_fcab172d4a99_39 20240229 20240301 := by
  unfold check_fcab172d4a99_39 reached
  decide

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第四十三条（节选）　本条例自发布之日起施行。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16ca5008cc00_43 (released day : Nat) := reached released day
theorem rule_16ca5008cc00_43 (released d later : Nat) (h : check_16ca5008cc00_43 released d) (le : d ≤ later) :
    check_16ca5008cc00_43 released later := reached_later h le
example : ¬ check_16ca5008cc00_43 20240229 20240228 := by
  unfold check_16ca5008cc00_43 reached
  decide
example : check_16ca5008cc00_43 20240229 20240229 ∧ check_16ca5008cc00_43 20240229 20240301 := by
  unfold check_16ca5008cc00_43 reached
  decide

end LocalLaw.Supplement
