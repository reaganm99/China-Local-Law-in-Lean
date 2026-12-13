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

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第三十二条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13467acd212a_32 := reached 20040301
theorem rule_13467acd212a_32 (d : Nat) (h : check_13467acd212a_32 d) (later : Nat) (le : d ≤ later) :
    check_13467acd212a_32 later := reached_later h le
example : ¬ check_13467acd212a_32 20040229 ∧ check_13467acd212a_32 20040301 := by
  unfold check_13467acd212a_32 reached
  decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第四十七条（节选）　本条例自2006年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_449cd5692bdf_47 := reached 20061101
theorem rule_449cd5692bdf_47 (d : Nat) (h : check_449cd5692bdf_47 d) (later : Nat) (le : d ≤ later) :
    check_449cd5692bdf_47 later := reached_later h le
example : ¬ check_449cd5692bdf_47 20061031 ∧ check_449cd5692bdf_47 20061101 := by
  unfold check_449cd5692bdf_47 reached
  decide

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第五十二条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c4dcfe661fa_52 := reached 20110101
theorem rule_3c4dcfe661fa_52 (d : Nat) (h : check_3c4dcfe661fa_52 d) (later : Nat) (le : d ≤ later) :
    check_3c4dcfe661fa_52 later := reached_later h le
example : ¬ check_3c4dcfe661fa_52 20101231 ∧ check_3c4dcfe661fa_52 20110101 := by
  unfold check_3c4dcfe661fa_52 reached
  decide

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第五十六条（节选）　本条例自2001年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0624062ffdf0_56 := reached 20011001
theorem rule_0624062ffdf0_56 (d : Nat) (h : check_0624062ffdf0_56 d) (later : Nat) (le : d ≤ later) :
    check_0624062ffdf0_56 later := reached_later h le
example : ¬ check_0624062ffdf0_56 20010930 ∧ check_0624062ffdf0_56 20011001 := by
  unfold check_0624062ffdf0_56 reached
  decide

end LocalLaw.Supplement
