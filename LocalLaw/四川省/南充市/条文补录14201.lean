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

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第三十三条（节选）　本实施办法自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca9bca9bef45_33 := reached 20240101
theorem rule_ca9bca9bef45_33 (d : Nat) (h : check_ca9bca9bef45_33 d) (later : Nat) (le : d ≤ later) :
    check_ca9bca9bef45_33 later := reached_later h le
example : ¬ check_ca9bca9bef45_33 20231231 ∧ check_ca9bca9bef45_33 20240101 := by
  unfold check_ca9bca9bef45_33 reached
  decide

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第八十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d463517bf8b4_80 (published day : Nat) := reached published day
theorem rule_d463517bf8b4_80 (published d later : Nat) (h : check_d463517bf8b4_80 published d) (le : d ≤ later) :
    check_d463517bf8b4_80 published later := reached_later h le
example : ¬ check_d463517bf8b4_80 20240229 20240228 := by
  unfold check_d463517bf8b4_80 reached
  decide
example : check_d463517bf8b4_80 20240229 20240229 ∧ check_d463517bf8b4_80 20240229 20240301 := by
  unfold check_d463517bf8b4_80 reached
  decide

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第三十八条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76e0923632b9_38 := reached 20170301
theorem rule_76e0923632b9_38 (d : Nat) (h : check_76e0923632b9_38 d) (later : Nat) (le : d ≤ later) :
    check_76e0923632b9_38 later := reached_later h le
example : ¬ check_76e0923632b9_38 20170228 ∧ check_76e0923632b9_38 20170301 := by
  unfold check_76e0923632b9_38 reached
  decide

end LocalLaw.Supplement
