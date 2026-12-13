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

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第四十九条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba257292c685_49 := reached 20240701
theorem rule_ba257292c685_49 (d : Nat) (h : check_ba257292c685_49 d) (later : Nat) (le : d ≤ later) :
    check_ba257292c685_49 later := reached_later h le
example : ¬ check_ba257292c685_49 20240630 ∧ check_ba257292c685_49 20240701 := by
  unfold check_ba257292c685_49 reached
  decide

/- 《临汾市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d0f1b703e
原文节选
第十六条（节选）　本规定自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3aa56ace5c8f_16 := reached 20171001
theorem rule_3aa56ace5c8f_16 (d : Nat) (h : check_3aa56ace5c8f_16 d) (later : Nat) (le : d ≤ later) :
    check_3aa56ace5c8f_16 later := reached_later h le
example : ¬ check_3aa56ace5c8f_16 20170930 ∧ check_3aa56ace5c8f_16 20171001 := by
  unfold check_3aa56ace5c8f_16 reached
  decide

end LocalLaw.Supplement
