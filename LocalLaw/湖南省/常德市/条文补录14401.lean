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

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第三十五条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b9067eec8956_35 := reached 20221001
theorem rule_b9067eec8956_35 (d : Nat) (h : check_b9067eec8956_35 d) (later : Nat) (le : d ≤ later) :
    check_b9067eec8956_35 later := reached_later h le
example : ¬ check_b9067eec8956_35 20220930 ∧ check_b9067eec8956_35 20221001 := by
  unfold check_b9067eec8956_35 reached
  decide

/- 《常德市西洞庭湖国际重要湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f
原文节选
第二十三条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_721238442bfd_23 := reached 20200101
theorem rule_721238442bfd_23 (d : Nat) (h : check_721238442bfd_23 d) (later : Nat) (le : d ≤ later) :
    check_721238442bfd_23 later := reached_later h le
example : ¬ check_721238442bfd_23 20191231 ∧ check_721238442bfd_23 20200101 := by
  unfold check_721238442bfd_23 reached
  decide

end LocalLaw.Supplement
