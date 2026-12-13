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

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第六十二条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e0cec71978f7_62 (published day : Nat) := reached published day
theorem rule_e0cec71978f7_62 (published d later : Nat) (h : check_e0cec71978f7_62 published d) (le : d ≤ later) :
    check_e0cec71978f7_62 published later := reached_later h le
example : ¬ check_e0cec71978f7_62 20240229 20240228 := by
  unfold check_e0cec71978f7_62 reached
  decide
example : check_e0cec71978f7_62 20240229 20240229 ∧ check_e0cec71978f7_62 20240229 20240301 := by
  unfold check_e0cec71978f7_62 reached
  decide

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第六十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a70113aa015_68 (published day : Nat) := reached published day
theorem rule_6a70113aa015_68 (published d later : Nat) (h : check_6a70113aa015_68 published d) (le : d ≤ later) :
    check_6a70113aa015_68 published later := reached_later h le
example : ¬ check_6a70113aa015_68 20240229 20240228 := by
  unfold check_6a70113aa015_68 reached
  decide
example : check_6a70113aa015_68 20240229 20240229 ∧ check_6a70113aa015_68 20240229 20240301 := by
  unfold check_6a70113aa015_68 reached
  decide

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第三十二条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c22d4a6dd07b_32 := reached 20201201
theorem rule_c22d4a6dd07b_32 (d : Nat) (h : check_c22d4a6dd07b_32 d) (later : Nat) (le : d ≤ later) :
    check_c22d4a6dd07b_32 later := reached_later h le
example : ¬ check_c22d4a6dd07b_32 20201130 ∧ check_c22d4a6dd07b_32 20201201 := by
  unfold check_c22d4a6dd07b_32 reached
  decide

end LocalLaw.Supplement
