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

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第二十八条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_71b5291fa827_28 := reached 20211001
theorem rule_71b5291fa827_28 (d : Nat) (h : check_71b5291fa827_28 d) (later : Nat) (le : d ≤ later) :
    check_71b5291fa827_28 later := reached_later h le
example : ¬ check_71b5291fa827_28 20210930 ∧ check_71b5291fa827_28 20211001 := by
  unfold check_71b5291fa827_28 reached
  decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第四十五条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_49cd2bc0ffd3_45 := reached 20191001
theorem rule_49cd2bc0ffd3_45 (d : Nat) (h : check_49cd2bc0ffd3_45 d) (later : Nat) (le : d ≤ later) :
    check_49cd2bc0ffd3_45 later := reached_later h le
example : ¬ check_49cd2bc0ffd3_45 20190930 ∧ check_49cd2bc0ffd3_45 20191001 := by
  unfold check_49cd2bc0ffd3_45 reached
  decide

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第三十九条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad7f44e6dc70_39 := reached 20190101
theorem rule_ad7f44e6dc70_39 (d : Nat) (h : check_ad7f44e6dc70_39 d) (later : Nat) (le : d ≤ later) :
    check_ad7f44e6dc70_39 later := reached_later h le
example : ¬ check_ad7f44e6dc70_39 20181231 ∧ check_ad7f44e6dc70_39 20190101 := by
  unfold check_ad7f44e6dc70_39 reached
  decide

end LocalLaw.Supplement
