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

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第七十四条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9749cb09df81_74 := reached 20170501
theorem rule_9749cb09df81_74 (d : Nat) (h : check_9749cb09df81_74 d) (later : Nat) (le : d ≤ later) :
    check_9749cb09df81_74 later := reached_later h le
example : ¬ check_9749cb09df81_74 20170430 ∧ check_9749cb09df81_74 20170501 := by
  unfold check_9749cb09df81_74 reached
  decide

/- 《济宁市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9
原文节选
第二十条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_99903a929475_20 := reached 20180101
theorem rule_99903a929475_20 (d : Nat) (h : check_99903a929475_20 d) (later : Nat) (le : d ≤ later) :
    check_99903a929475_20 later := reached_later h le
example : ¬ check_99903a929475_20 20171231 ∧ check_99903a929475_20 20180101 := by
  unfold check_99903a929475_20 reached
  decide

end LocalLaw.Supplement
