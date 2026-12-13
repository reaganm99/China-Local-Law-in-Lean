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

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第五十三条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0cdb35d78054_53 := reached 20200501
theorem rule_0cdb35d78054_53 (d : Nat) (h : check_0cdb35d78054_53 d) (later : Nat) (le : d ≤ later) :
    check_0cdb35d78054_53 later := reached_later h le
example : ¬ check_0cdb35d78054_53 20200430 ∧ check_0cdb35d78054_53 20200501 := by
  unfold check_0cdb35d78054_53 reached
  decide

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第三十三条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_381442d90b91_33 := reached 20200501
theorem rule_381442d90b91_33 (d : Nat) (h : check_381442d90b91_33 d) (later : Nat) (le : d ≤ later) :
    check_381442d90b91_33 later := reached_later h le
example : ¬ check_381442d90b91_33 20200430 ∧ check_381442d90b91_33 20200501 := by
  unfold check_381442d90b91_33 reached
  decide

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第三十八条（节选）　本条例自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0aa6eda68f80_38 := reached 20191201
theorem rule_0aa6eda68f80_38 (d : Nat) (h : check_0aa6eda68f80_38 d) (later : Nat) (le : d ≤ later) :
    check_0aa6eda68f80_38 later := reached_later h le
example : ¬ check_0aa6eda68f80_38 20191130 ∧ check_0aa6eda68f80_38 20191201 := by
  unfold check_0aa6eda68f80_38 reached
  decide

end LocalLaw.Supplement
