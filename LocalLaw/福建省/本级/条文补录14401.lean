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

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第六十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8238a70eabf2_65 (published day : Nat) := reached published day
theorem rule_8238a70eabf2_65 (published d later : Nat) (h : check_8238a70eabf2_65 published d) (le : d ≤ later) :
    check_8238a70eabf2_65 published later := reached_later h le
example : ¬ check_8238a70eabf2_65 20240229 20240228 := by
  unfold check_8238a70eabf2_65 reached
  decide
example : check_8238a70eabf2_65 20240229 20240229 ∧ check_8238a70eabf2_65 20240229 20240301 := by
  unfold check_8238a70eabf2_65 reached
  decide

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c2a5e439b99_44 (published day : Nat) := reached published day
theorem rule_8c2a5e439b99_44 (published d later : Nat) (h : check_8c2a5e439b99_44 published d) (le : d ≤ later) :
    check_8c2a5e439b99_44 published later := reached_later h le
example : ¬ check_8c2a5e439b99_44 20240229 20240228 := by
  unfold check_8c2a5e439b99_44 reached
  decide
example : check_8c2a5e439b99_44 20240229 20240229 ∧ check_8c2a5e439b99_44 20240229 20240301 := by
  unfold check_8c2a5e439b99_44 reached
  decide

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第三十八条（节选）　本条例自2025年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a297d8fe7c6_38 := reached 20251201
theorem rule_2a297d8fe7c6_38 (d : Nat) (h : check_2a297d8fe7c6_38 d) (later : Nat) (le : d ≤ later) :
    check_2a297d8fe7c6_38 later := reached_later h le
example : ¬ check_2a297d8fe7c6_38 20251130 ∧ check_2a297d8fe7c6_38 20251201 := by
  unfold check_2a297d8fe7c6_38 reached
  decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第五十三条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_573f0acfc483_53 := reached 20160101
theorem rule_573f0acfc483_53 (d : Nat) (h : check_573f0acfc483_53 d) (later : Nat) (le : d ≤ later) :
    check_573f0acfc483_53 later := reached_later h le
example : ¬ check_573f0acfc483_53 20151231 ∧ check_573f0acfc483_53 20160101 := by
  unfold check_573f0acfc483_53 reached
  decide

end LocalLaw.Supplement
