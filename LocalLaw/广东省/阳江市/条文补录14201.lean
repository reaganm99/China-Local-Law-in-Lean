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

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第三十五条（节选）　本条例自2020年12月30日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_556298360920_35 := reached 20201230
theorem rule_556298360920_35 (d : Nat) (h : check_556298360920_35 d) (later : Nat) (le : d ≤ later) :
    check_556298360920_35 later := reached_later h le
example : ¬ check_556298360920_35 20201229 ∧ check_556298360920_35 20201230 := by
  unfold check_556298360920_35 reached
  decide

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第七十四条（节选）　本条例自2016年4月18日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39c4f781ddd1_74 := reached 20160418
theorem rule_39c4f781ddd1_74 (d : Nat) (h : check_39c4f781ddd1_74 d) (later : Nat) (le : d ≤ later) :
    check_39c4f781ddd1_74 later := reached_later h le
example : ¬ check_39c4f781ddd1_74 20160417 ∧ check_39c4f781ddd1_74 20160418 := by
  unfold check_39c4f781ddd1_74 reached
  decide

end LocalLaw.Supplement
