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

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第二十条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c0b764f00d2f_20 := reached 20201201
theorem rule_c0b764f00d2f_20 (d : Nat) (h : check_c0b764f00d2f_20 d) (later : Nat) (le : d ≤ later) :
    check_c0b764f00d2f_20 later := reached_later h le
example : ¬ check_c0b764f00d2f_20 20201130 ∧ check_c0b764f00d2f_20 20201201 := by
  unfold check_c0b764f00d2f_20 reached
  decide

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第五十三条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_75fba41cc3e6_53 := reached 20200601
theorem rule_75fba41cc3e6_53 (d : Nat) (h : check_75fba41cc3e6_53 d) (later : Nat) (le : d ≤ later) :
    check_75fba41cc3e6_53 later := reached_later h le
example : ¬ check_75fba41cc3e6_53 20200531 ∧ check_75fba41cc3e6_53 20200601 := by
  unfold check_75fba41cc3e6_53 reached
  decide

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第三十二条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a75f9036b285_32 := reached 20210101
theorem rule_a75f9036b285_32 (d : Nat) (h : check_a75f9036b285_32 d) (later : Nat) (le : d ≤ later) :
    check_a75f9036b285_32 later := reached_later h le
example : ¬ check_a75f9036b285_32 20201231 ∧ check_a75f9036b285_32 20210101 := by
  unfold check_a75f9036b285_32 reached
  decide

/- 《邵阳市武冈历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7e1efc795a
原文节选
第十六条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_18fa914de3e6_16 := reached 20260101
theorem rule_18fa914de3e6_16 (d : Nat) (h : check_18fa914de3e6_16 d) (later : Nat) (le : d ≤ later) :
    check_18fa914de3e6_16 later := reached_later h le
example : ¬ check_18fa914de3e6_16 20251231 ∧ check_18fa914de3e6_16 20260101 := by
  unfold check_18fa914de3e6_16 reached
  decide

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第三十条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_324d4842daa0_30 := reached 20200101
theorem rule_324d4842daa0_30 (d : Nat) (h : check_324d4842daa0_30 d) (later : Nat) (le : d ≤ later) :
    check_324d4842daa0_30 later := reached_later h le
example : ¬ check_324d4842daa0_30 20191231 ∧ check_324d4842daa0_30 20200101 := by
  unfold check_324d4842daa0_30 reached
  decide

end LocalLaw.Supplement
