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

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第五十三条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1085f4ddfce7_53 := reached 20200501
theorem rule_1085f4ddfce7_53 (d : Nat) (h : check_1085f4ddfce7_53 d) (later : Nat) (le : d ≤ later) :
    check_1085f4ddfce7_53 later := reached_later h le
example : ¬ check_1085f4ddfce7_53 20200430 ∧ check_1085f4ddfce7_53 20200501 := by
  unfold check_1085f4ddfce7_53 reached
  decide

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第三十五条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c08062ae83b_35 := reached 20220301
theorem rule_5c08062ae83b_35 (d : Nat) (h : check_5c08062ae83b_35 d) (later : Nat) (le : d ≤ later) :
    check_5c08062ae83b_35 later := reached_later h le
example : ¬ check_5c08062ae83b_35 20220228 ∧ check_5c08062ae83b_35 20220301 := by
  unfold check_5c08062ae83b_35 reached
  decide

end LocalLaw.Supplement
