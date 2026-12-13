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

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第二十九条（节选）　本条例自2025年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d25c599932f0_29 := reached 20251101
theorem rule_d25c599932f0_29 (d : Nat) (h : check_d25c599932f0_29 d) (later : Nat) (le : d ≤ later) :
    check_d25c599932f0_29 later := reached_later h le
example : ¬ check_d25c599932f0_29 20251031 ∧ check_d25c599932f0_29 20251101 := by
  unfold check_d25c599932f0_29 reached
  decide

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第六十条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5fbb5c80a713_60 := reached 20220101
theorem rule_5fbb5c80a713_60 (d : Nat) (h : check_5fbb5c80a713_60 d) (later : Nat) (le : d ≤ later) :
    check_5fbb5c80a713_60 later := reached_later h le
example : ¬ check_5fbb5c80a713_60 20211231 ∧ check_5fbb5c80a713_60 20220101 := by
  unfold check_5fbb5c80a713_60 reached
  decide

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第七十条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25d18bb74d44_70 := reached 20231101
theorem rule_25d18bb74d44_70 (d : Nat) (h : check_25d18bb74d44_70 d) (later : Nat) (le : d ≤ later) :
    check_25d18bb74d44_70 later := reached_later h le
example : ¬ check_25d18bb74d44_70 20231031 ∧ check_25d18bb74d44_70 20231101 := by
  unfold check_25d18bb74d44_70 reached
  decide

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第三十七条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73fb3fb68f61_37 := reached 20240101
theorem rule_73fb3fb68f61_37 (d : Nat) (h : check_73fb3fb68f61_37 d) (later : Nat) (le : d ≤ later) :
    check_73fb3fb68f61_37 later := reached_later h le
example : ¬ check_73fb3fb68f61_37 20231231 ∧ check_73fb3fb68f61_37 20240101 := by
  unfold check_73fb3fb68f61_37 reached
  decide

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第五十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c870e5fa9ef4_52 (published day : Nat) := reached published day
theorem rule_c870e5fa9ef4_52 (published d later : Nat) (h : check_c870e5fa9ef4_52 published d) (le : d ≤ later) :
    check_c870e5fa9ef4_52 published later := reached_later h le
example : ¬ check_c870e5fa9ef4_52 20240229 20240228 := by
  unfold check_c870e5fa9ef4_52 reached
  decide
example : check_c870e5fa9ef4_52 20240229 20240229 ∧ check_c870e5fa9ef4_52 20240229 20240301 := by
  unfold check_c870e5fa9ef4_52 reached
  decide

end LocalLaw.Supplement
