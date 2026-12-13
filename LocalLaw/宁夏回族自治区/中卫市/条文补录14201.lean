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

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第五十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14fac2b78656_56 (published day : Nat) := reached published day
theorem rule_14fac2b78656_56 (published d later : Nat) (h : check_14fac2b78656_56 published d) (le : d ≤ later) :
    check_14fac2b78656_56 published later := reached_later h le
example : ¬ check_14fac2b78656_56 20240229 20240228 := by
  unfold check_14fac2b78656_56 reached
  decide
example : check_14fac2b78656_56 20240229 20240229 ∧ check_14fac2b78656_56 20240229 20240301 := by
  unfold check_14fac2b78656_56 reached
  decide

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第四十一条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4b1c1c3b9c8_41 := reached 20180101
theorem rule_c4b1c1c3b9c8_41 (d : Nat) (h : check_c4b1c1c3b9c8_41 d) (later : Nat) (le : d ≤ later) :
    check_c4b1c1c3b9c8_41 later := reached_later h le
example : ¬ check_c4b1c1c3b9c8_41 20171231 ∧ check_c4b1c1c3b9c8_41 20180101 := by
  unfold check_c4b1c1c3b9c8_41 reached
  decide

end LocalLaw.Supplement
