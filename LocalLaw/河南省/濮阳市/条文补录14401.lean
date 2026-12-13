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

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第五十一条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a5cc839d0b2_51 := reached 20190901
theorem rule_2a5cc839d0b2_51 (d : Nat) (h : check_2a5cc839d0b2_51 d) (later : Nat) (le : d ≤ later) :
    check_2a5cc839d0b2_51 later := reached_later h le
example : ¬ check_2a5cc839d0b2_51 20190831 ∧ check_2a5cc839d0b2_51 20190901 := by
  unfold check_2a5cc839d0b2_51 reached
  decide

/- 《濮阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
原文节选
第三十三条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c24497c05ff_33 := reached 20210101
theorem rule_1c24497c05ff_33 (d : Nat) (h : check_1c24497c05ff_33 d) (later : Nat) (le : d ≤ later) :
    check_1c24497c05ff_33 later := reached_later h le
example : ¬ check_1c24497c05ff_33 20201231 ∧ check_1c24497c05ff_33 20210101 := by
  unfold check_1c24497c05ff_33 reached
  decide

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第五十二条（节选）　本条例自2017年5月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64efa20cae60_52 := reached 20170501
theorem rule_64efa20cae60_52 (d : Nat) (h : check_64efa20cae60_52 d) (later : Nat) (le : d ≤ later) :
    check_64efa20cae60_52 later := reached_later h le
example : ¬ check_64efa20cae60_52 20170430 ∧ check_64efa20cae60_52 20170501 := by
  unfold check_64efa20cae60_52 reached
  decide

end LocalLaw.Supplement
