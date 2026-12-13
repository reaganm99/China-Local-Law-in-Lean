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

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第四十二条（节选）　本条例自2024年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e6731c08208_42 := reached 20240801
theorem rule_3e6731c08208_42 (d : Nat) (h : check_3e6731c08208_42 d) (later : Nat) (le : d ≤ later) :
    check_3e6731c08208_42 later := reached_later h le
example : ¬ check_3e6731c08208_42 20240731 ∧ check_3e6731c08208_42 20240801 := by
  unfold check_3e6731c08208_42 reached
  decide

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第五十七条（节选）　本实施细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d618a471594d_57 (published day : Nat) := reached published day
theorem rule_d618a471594d_57 (published d later : Nat) (h : check_d618a471594d_57 published d) (le : d ≤ later) :
    check_d618a471594d_57 published later := reached_later h le
example : ¬ check_d618a471594d_57 20240229 20240228 := by
  unfold check_d618a471594d_57 reached
  decide
example : check_d618a471594d_57 20240229 20240229 ∧ check_d618a471594d_57 20240229 20240301 := by
  unfold check_d618a471594d_57 reached
  decide

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第六十六条（节选）　本条例自2024年1月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0cca74435909_66 := reached 20240101
theorem rule_0cca74435909_66 (d : Nat) (h : check_0cca74435909_66 d) (later : Nat) (le : d ≤ later) :
    check_0cca74435909_66 later := reached_later h le
example : ¬ check_0cca74435909_66 20231231 ∧ check_0cca74435909_66 20240101 := by
  unfold check_0cca74435909_66 reached
  decide

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第二十八条（节选）　本规定自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_869e5ca53212_28 := reached 20191101
theorem rule_869e5ca53212_28 (d : Nat) (h : check_869e5ca53212_28 d) (later : Nat) (le : d ≤ later) :
    check_869e5ca53212_28 later := reached_later h le
example : ¬ check_869e5ca53212_28 20191031 ∧ check_869e5ca53212_28 20191101 := by
  unfold check_869e5ca53212_28 reached
  decide

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第二十五条（节选）　本条例自颁布之日起施行。
由调用者提供原文所指的颁布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad12079c27ff_25 (promulgated day : Nat) := reached promulgated day
theorem rule_ad12079c27ff_25 (promulgated d later : Nat) (h : check_ad12079c27ff_25 promulgated d) (le : d ≤ later) :
    check_ad12079c27ff_25 promulgated later := reached_later h le
example : ¬ check_ad12079c27ff_25 20240229 20240228 := by
  unfold check_ad12079c27ff_25 reached
  decide
example : check_ad12079c27ff_25 20240229 20240229 ∧ check_ad12079c27ff_25 20240229 20240301 := by
  unfold check_ad12079c27ff_25 reached
  decide

end LocalLaw.Supplement
