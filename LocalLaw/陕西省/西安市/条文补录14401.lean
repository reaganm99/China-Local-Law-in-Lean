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

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第四十条（节选）　本条例自2006年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_143a44566586_40 := reached 20061101
theorem rule_143a44566586_40 (d : Nat) (h : check_143a44566586_40 d) (later : Nat) (le : d ≤ later) :
    check_143a44566586_40 later := reached_later h le
example : ¬ check_143a44566586_40 20061031 ∧ check_143a44566586_40 20061101 := by
  unfold check_143a44566586_40 reached
  decide

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第四十四条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89ac5b2ca3da_44 := reached 20171201
theorem rule_89ac5b2ca3da_44 (d : Nat) (h : check_89ac5b2ca3da_44 d) (later : Nat) (le : d ≤ later) :
    check_89ac5b2ca3da_44 later := reached_later h le
example : ¬ check_89ac5b2ca3da_44 20171130 ∧ check_89ac5b2ca3da_44 20171201 := by
  unfold check_89ac5b2ca3da_44 reached
  decide

/- 《西安市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d
原文节选
第三十一条（节选）　本条例自2003年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c93f040a9dc9_31 := reached 20031201
theorem rule_c93f040a9dc9_31 (d : Nat) (h : check_c93f040a9dc9_31 d) (later : Nat) (le : d ≤ later) :
    check_c93f040a9dc9_31 later := reached_later h le
example : ¬ check_c93f040a9dc9_31 20031130 ∧ check_c93f040a9dc9_31 20031201 := by
  unfold check_c93f040a9dc9_31 reached
  decide

/- 《西安市销售燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284916dd081a
原文节选
第二十条（节选）　本条例自1994年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f28e34783284_20 := reached 19940701
theorem rule_f28e34783284_20 (d : Nat) (h : check_f28e34783284_20 d) (later : Nat) (le : d ≤ later) :
    check_f28e34783284_20 later := reached_later h le
example : ¬ check_f28e34783284_20 19940630 ∧ check_f28e34783284_20 19940701 := by
  unfold check_f28e34783284_20 reached
  decide

/- 《西安市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49
原文节选
第二十三条（节选）　本条例自2005年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e210d04a60f_23 := reached 20051101
theorem rule_0e210d04a60f_23 (d : Nat) (h : check_0e210d04a60f_23 d) (later : Nat) (le : d ≤ later) :
    check_0e210d04a60f_23 later := reached_later h le
example : ¬ check_0e210d04a60f_23 20051031 ∧ check_0e210d04a60f_23 20051101 := by
  unfold check_0e210d04a60f_23 reached
  decide

end LocalLaw.Supplement
