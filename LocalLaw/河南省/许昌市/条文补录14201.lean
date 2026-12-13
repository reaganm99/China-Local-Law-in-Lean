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

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第三十条（节选）　本条例自2021年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8a509f1694d2_30 := reached 20210601
theorem rule_8a509f1694d2_30 (d : Nat) (h : check_8a509f1694d2_30 d) (later : Nat) (le : d ≤ later) :
    check_8a509f1694d2_30 later := reached_later h le
example : ¬ check_8a509f1694d2_30 20210531 ∧ check_8a509f1694d2_30 20210601 := by
  unfold check_8a509f1694d2_30 reached
  decide

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第三十七条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a4212af67cb9_37 := reached 20200301
theorem rule_a4212af67cb9_37 (d : Nat) (h : check_a4212af67cb9_37 d) (later : Nat) (le : d ≤ later) :
    check_a4212af67cb9_37 later := reached_later h le
example : ¬ check_a4212af67cb9_37 20200229 ∧ check_a4212af67cb9_37 20200301 := by
  unfold check_a4212af67cb9_37 reached
  decide

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第三十七条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5baf8e9b95c_37 := reached 20210101
theorem rule_f5baf8e9b95c_37 (d : Nat) (h : check_f5baf8e9b95c_37 d) (later : Nat) (le : d ≤ later) :
    check_f5baf8e9b95c_37 later := reached_later h le
example : ¬ check_f5baf8e9b95c_37 20201231 ∧ check_f5baf8e9b95c_37 20210101 := by
  unfold check_f5baf8e9b95c_37 reached
  decide

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第二十九条（节选）　本条例自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52e7d72d2274_29 := reached 20200601
theorem rule_52e7d72d2274_29 (d : Nat) (h : check_52e7d72d2274_29 d) (later : Nat) (le : d ≤ later) :
    check_52e7d72d2274_29 later := reached_later h le
example : ¬ check_52e7d72d2274_29 20200531 ∧ check_52e7d72d2274_29 20200601 := by
  unfold check_52e7d72d2274_29 reached
  decide

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第三十条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_603d82e533de_30 := reached 20250301
theorem rule_603d82e533de_30 (d : Nat) (h : check_603d82e533de_30 d) (later : Nat) (le : d ≤ later) :
    check_603d82e533de_30 later := reached_later h le
example : ¬ check_603d82e533de_30 20250228 ∧ check_603d82e533de_30 20250301 := by
  unfold check_603d82e533de_30 reached
  decide

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文节选
第二十八条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_00fb21695229_28 := reached 20250101
theorem rule_00fb21695229_28 (d : Nat) (h : check_00fb21695229_28 d) (later : Nat) (le : d ≤ later) :
    check_00fb21695229_28 later := reached_later h le
example : ¬ check_00fb21695229_28 20241231 ∧ check_00fb21695229_28 20250101 := by
  unfold check_00fb21695229_28 reached
  decide

end LocalLaw.Supplement
