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

/- 《遵义市城市文明建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177
原文节选
第十六条（节选）　本规定自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8df35d46570e_16 := reached 20191101
theorem rule_8df35d46570e_16 (d : Nat) (h : check_8df35d46570e_16 d) (later : Nat) (le : d ≤ later) :
    check_8df35d46570e_16 later := reached_later h le
example : ¬ check_8df35d46570e_16 20191031 ∧ check_8df35d46570e_16 20191101 := by
  unfold check_8df35d46570e_16 reached
  decide

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第三十九条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_45ea263bbe27_39 := reached 20170101
theorem rule_45ea263bbe27_39 (d : Nat) (h : check_45ea263bbe27_39 d) (later : Nat) (le : d ≤ later) :
    check_45ea263bbe27_39 later := reached_later h le
example : ¬ check_45ea263bbe27_39 20161231 ∧ check_45ea263bbe27_39 20170101 := by
  unfold check_45ea263bbe27_39 reached
  decide

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第四十条（节选）　本条例自2021年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a47651b214d0_40 := reached 20210801
theorem rule_a47651b214d0_40 (d : Nat) (h : check_a47651b214d0_40 d) (later : Nat) (le : d ≤ later) :
    check_a47651b214d0_40 later := reached_later h le
example : ¬ check_a47651b214d0_40 20210731 ∧ check_a47651b214d0_40 20210801 := by
  unfold check_a47651b214d0_40 reached
  decide

end LocalLaw.Supplement
