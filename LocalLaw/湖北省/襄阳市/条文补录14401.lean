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

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第四十一条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98cb4917326c_41 := reached 20200101
theorem rule_98cb4917326c_41 (d : Nat) (h : check_98cb4917326c_41 d) (later : Nat) (le : d ≤ later) :
    check_98cb4917326c_41 later := reached_later h le
example : ¬ check_98cb4917326c_41 20191231 ∧ check_98cb4917326c_41 20200101 := by
  unfold check_98cb4917326c_41 reached
  decide

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第四十四条（节选）　本条例自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67eb48eeb82e_44 := reached 20260501
theorem rule_67eb48eeb82e_44 (d : Nat) (h : check_67eb48eeb82e_44 d) (later : Nat) (le : d ≤ later) :
    check_67eb48eeb82e_44 later := reached_later h le
example : ¬ check_67eb48eeb82e_44 20260430 ∧ check_67eb48eeb82e_44 20260501 := by
  unfold check_67eb48eeb82e_44 reached
  decide

end LocalLaw.Supplement
