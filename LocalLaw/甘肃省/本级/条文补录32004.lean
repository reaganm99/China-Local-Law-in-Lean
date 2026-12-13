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

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第三十二条（节选）　本办法自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1355fee6d584_32 := reached 20211001
theorem rule_1355fee6d584_32 (d : Nat) (h : check_1355fee6d584_32 d) (later : Nat) (le : d ≤ later) :
    check_1355fee6d584_32 later := reached_later h le
example : ¬ check_1355fee6d584_32 20210930 ∧ check_1355fee6d584_32 20211001 := by
  unfold check_1355fee6d584_32 reached
  decide

end LocalLaw.Supplement
