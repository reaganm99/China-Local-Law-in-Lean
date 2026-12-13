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

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第三十五条（节选）　本条例自一九九八年八月十八日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ebc8a4e6165_35 := reached 19980818
theorem rule_9ebc8a4e6165_35 (d : Nat) (h : check_9ebc8a4e6165_35 d) (later : Nat) (le : d ≤ later) :
    check_9ebc8a4e6165_35 later := reached_later h le
example : ¬ check_9ebc8a4e6165_35 19980817 ∧ check_9ebc8a4e6165_35 19980818 := by
  unfold check_9ebc8a4e6165_35 reached
  decide

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文节选
第二十七条（节选）　本规定自1996年6月1日起执行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4db21f02bdcc_27 := reached 19960601
theorem rule_4db21f02bdcc_27 (d : Nat) (h : check_4db21f02bdcc_27 d) (later : Nat) (le : d ≤ later) :
    check_4db21f02bdcc_27 later := reached_later h le
example : ¬ check_4db21f02bdcc_27 19960531 ∧ check_4db21f02bdcc_27 19960601 := by
  unfold check_4db21f02bdcc_27 reached
  decide

end LocalLaw.Supplement
