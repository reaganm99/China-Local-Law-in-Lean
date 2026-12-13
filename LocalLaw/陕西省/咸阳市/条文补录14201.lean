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

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第三十二条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d27038124b3_32 (published day : Nat) := reached published day
theorem rule_3d27038124b3_32 (published d later : Nat) (h : check_3d27038124b3_32 published d) (le : d ≤ later) :
    check_3d27038124b3_32 published later := reached_later h le
example : ¬ check_3d27038124b3_32 20240229 20240228 := by
  unfold check_3d27038124b3_32 reached
  decide
example : check_3d27038124b3_32 20240229 20240229 ∧ check_3d27038124b3_32 20240229 20240301 := by
  unfold check_3d27038124b3_32 reached
  decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第八十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6cb0dcf265d9_85 (published day : Nat) := reached published day
theorem rule_6cb0dcf265d9_85 (published d later : Nat) (h : check_6cb0dcf265d9_85 published d) (le : d ≤ later) :
    check_6cb0dcf265d9_85 published later := reached_later h le
example : ¬ check_6cb0dcf265d9_85 20240229 20240228 := by
  unfold check_6cb0dcf265d9_85 reached
  decide
example : check_6cb0dcf265d9_85 20240229 20240229 ∧ check_6cb0dcf265d9_85 20240229 20240301 := by
  unfold check_6cb0dcf265d9_85 reached
  decide

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第二十四条（节选）　本条例自2026年8月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c3614a2155ae_24 := reached 20260815
theorem rule_c3614a2155ae_24 (d : Nat) (h : check_c3614a2155ae_24 d) (later : Nat) (le : d ≤ later) :
    check_c3614a2155ae_24 later := reached_later h le
example : ¬ check_c3614a2155ae_24 20260814 ∧ check_c3614a2155ae_24 20260815 := by
  unfold check_c3614a2155ae_24 reached
  decide

end LocalLaw.Supplement
