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

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第八十七条（节选）　本规则自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2655412843ea_87 := reached 20160901
theorem rule_2655412843ea_87 (d : Nat) (h : check_2655412843ea_87 d) (later : Nat) (le : d ≤ later) :
    check_2655412843ea_87 later := reached_later h le
example : ¬ check_2655412843ea_87 20160831 ∧ check_2655412843ea_87 20160901 := by
  unfold check_2655412843ea_87 reached
  decide

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第六十四条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ded606e038a1_64 := reached 20211001
theorem rule_ded606e038a1_64 (d : Nat) (h : check_ded606e038a1_64 d) (later : Nat) (le : d ≤ later) :
    check_ded606e038a1_64 later := reached_later h le
example : ¬ check_ded606e038a1_64 20210930 ∧ check_ded606e038a1_64 20211001 := by
  unfold check_ded606e038a1_64 reached
  decide

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第三十二条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b3c8297760d_32 := reached 20221101
theorem rule_1b3c8297760d_32 (d : Nat) (h : check_1b3c8297760d_32 d) (later : Nat) (le : d ≤ later) :
    check_1b3c8297760d_32 later := reached_later h le
example : ¬ check_1b3c8297760d_32 20221031 ∧ check_1b3c8297760d_32 20221101 := by
  unfold check_1b3c8297760d_32 reached
  decide

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第四十九条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4e54edfe860c_49 := reached 20210101
theorem rule_4e54edfe860c_49 (d : Nat) (h : check_4e54edfe860c_49 d) (later : Nat) (le : d ≤ later) :
    check_4e54edfe860c_49 later := reached_later h le
example : ¬ check_4e54edfe860c_49 20201231 ∧ check_4e54edfe860c_49 20210101 := by
  unfold check_4e54edfe860c_49 reached
  decide

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第四十二条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39c0eee88c4c_42 := reached 20190301
theorem rule_39c0eee88c4c_42 (d : Nat) (h : check_39c0eee88c4c_42 d) (later : Nat) (le : d ≤ later) :
    check_39c0eee88c4c_42 later := reached_later h le
example : ¬ check_39c0eee88c4c_42 20190228 ∧ check_39c0eee88c4c_42 20190301 := by
  unfold check_39c0eee88c4c_42 reached
  decide

end LocalLaw.Supplement
