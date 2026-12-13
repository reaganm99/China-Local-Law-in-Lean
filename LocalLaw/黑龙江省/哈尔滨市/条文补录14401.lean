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

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第六十条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5631913bfe46_60 := reached 20181001
theorem rule_5631913bfe46_60 (d : Nat) (h : check_5631913bfe46_60 d) (later : Nat) (le : d ≤ later) :
    check_5631913bfe46_60 later := reached_later h le
example : ¬ check_5631913bfe46_60 20180930 ∧ check_5631913bfe46_60 20181001 := by
  unfold check_5631913bfe46_60 reached
  decide

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第三十五条（节选）　本条例自2014年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cb2c352e524_35 := reached 20141101
theorem rule_7cb2c352e524_35 (d : Nat) (h : check_7cb2c352e524_35 d) (later : Nat) (le : d ≤ later) :
    check_7cb2c352e524_35 later := reached_later h le
example : ¬ check_7cb2c352e524_35 20141031 ∧ check_7cb2c352e524_35 20141101 := by
  unfold check_7cb2c352e524_35 reached
  decide

end LocalLaw.Supplement
