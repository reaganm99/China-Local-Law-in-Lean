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

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文节选
第三十五条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01e2342ef382_35 := reached 20220701
theorem rule_01e2342ef382_35 (d : Nat) (h : check_01e2342ef382_35 d) (later : Nat) (le : d ≤ later) :
    check_01e2342ef382_35 later := reached_later h le
example : ¬ check_01e2342ef382_35 20220630 ∧ check_01e2342ef382_35 20220701 := by
  unfold check_01e2342ef382_35 reached
  decide

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第四十五条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3054a57c1cae_45 := reached 20170101
theorem rule_3054a57c1cae_45 (d : Nat) (h : check_3054a57c1cae_45 d) (later : Nat) (le : d ≤ later) :
    check_3054a57c1cae_45 later := reached_later h le
example : ¬ check_3054a57c1cae_45 20161231 ∧ check_3054a57c1cae_45 20170101 := by
  unfold check_3054a57c1cae_45 reached
  decide

/- 《桂林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade63ace70ed1
原文节选
第二十一条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a10ba7c18188_21 := reached 20191001
theorem rule_a10ba7c18188_21 (d : Nat) (h : check_a10ba7c18188_21 d) (later : Nat) (le : d ≤ later) :
    check_a10ba7c18188_21 later := reached_later h le
example : ¬ check_a10ba7c18188_21 20190930 ∧ check_a10ba7c18188_21 20191001 := by
  unfold check_a10ba7c18188_21 reached
  decide

end LocalLaw.Supplement
