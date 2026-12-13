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

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第四十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d09ea93f6dae_46 (published day : Nat) := reached published day
theorem rule_d09ea93f6dae_46 (published d later : Nat) (h : check_d09ea93f6dae_46 published d) (le : d ≤ later) :
    check_d09ea93f6dae_46 published later := reached_later h le
example : ¬ check_d09ea93f6dae_46 20240229 20240228 := by
  unfold check_d09ea93f6dae_46 reached
  decide
example : check_d09ea93f6dae_46 20240229 20240229 ∧ check_d09ea93f6dae_46 20240229 20240301 := by
  unfold check_d09ea93f6dae_46 reached
  decide

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第三十四条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11c9488d5318_34 := reached 20200801
theorem rule_11c9488d5318_34 (d : Nat) (h : check_11c9488d5318_34 d) (later : Nat) (le : d ≤ later) :
    check_11c9488d5318_34 later := reached_later h le
example : ¬ check_11c9488d5318_34 20200731 ∧ check_11c9488d5318_34 20200801 := by
  unfold check_11c9488d5318_34 reached
  decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第八十二条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_788e56ce49a4_82 := reached 20220101
theorem rule_788e56ce49a4_82 (d : Nat) (h : check_788e56ce49a4_82 d) (later : Nat) (le : d ≤ later) :
    check_788e56ce49a4_82 later := reached_later h le
example : ¬ check_788e56ce49a4_82 20211231 ∧ check_788e56ce49a4_82 20220101 := by
  unfold check_788e56ce49a4_82 reached
  decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第七十一条（节选）　本条例自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25a3e998ed82_71 := reached 20120601
theorem rule_25a3e998ed82_71 (d : Nat) (h : check_25a3e998ed82_71 d) (later : Nat) (le : d ≤ later) :
    check_25a3e998ed82_71 later := reached_later h le
example : ¬ check_25a3e998ed82_71 20120531 ∧ check_25a3e998ed82_71 20120601 := by
  unfold check_25a3e998ed82_71 reached
  decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第五十八条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ec210b2fe84_58 := reached 20220901
theorem rule_2ec210b2fe84_58 (d : Nat) (h : check_2ec210b2fe84_58 d) (later : Nat) (le : d ≤ later) :
    check_2ec210b2fe84_58 later := reached_later h le
example : ¬ check_2ec210b2fe84_58 20220831 ∧ check_2ec210b2fe84_58 20220901 := by
  unfold check_2ec210b2fe84_58 reached
  decide

end LocalLaw.Supplement
