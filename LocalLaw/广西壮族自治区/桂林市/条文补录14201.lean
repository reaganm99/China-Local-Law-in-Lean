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

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第三十三条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b515a7a18f3_33 := reached 20220101
theorem rule_1b515a7a18f3_33 (d : Nat) (h : check_1b515a7a18f3_33 d) (later : Nat) (le : d ≤ later) :
    check_1b515a7a18f3_33 later := reached_later h le
example : ¬ check_1b515a7a18f3_33 20211231 ∧ check_1b515a7a18f3_33 20220101 := by
  unfold check_1b515a7a18f3_33 reached
  decide

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第六十九条（节选）　本条例自2016年4月19日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fdd75db03942_69 := reached 20160419
theorem rule_fdd75db03942_69 (d : Nat) (h : check_fdd75db03942_69 d) (later : Nat) (le : d ≤ later) :
    check_fdd75db03942_69 later := reached_later h le
example : ¬ check_fdd75db03942_69 20160418 ∧ check_fdd75db03942_69 20160419 := by
  unfold check_fdd75db03942_69 reached
  decide

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第三十九条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7d08e748f54f_39 := reached 20220101
theorem rule_7d08e748f54f_39 (d : Nat) (h : check_7d08e748f54f_39 d) (later : Nat) (le : d ≤ later) :
    check_7d08e748f54f_39 later := reached_later h le
example : ¬ check_7d08e748f54f_39 20211231 ∧ check_7d08e748f54f_39 20220101 := by
  unfold check_7d08e748f54f_39 reached
  decide

end LocalLaw.Supplement
