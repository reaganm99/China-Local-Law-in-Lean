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

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第六十三条（节选）　本条例自2024年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_79f67560119f_63 := reached 20240801
theorem rule_79f67560119f_63 (d : Nat) (h : check_79f67560119f_63 d) (later : Nat) (le : d ≤ later) :
    check_79f67560119f_63 later := reached_later h le
example : ¬ check_79f67560119f_63 20240731 ∧ check_79f67560119f_63 20240801 := by
  unfold check_79f67560119f_63 reached
  decide

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第四十二条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7bc50d582a7c_42 := reached 20241001
theorem rule_7bc50d582a7c_42 (d : Nat) (h : check_7bc50d582a7c_42 d) (later : Nat) (le : d ≤ later) :
    check_7bc50d582a7c_42 later := reached_later h le
example : ¬ check_7bc50d582a7c_42 20240930 ∧ check_7bc50d582a7c_42 20241001 := by
  unfold check_7bc50d582a7c_42 reached
  decide

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第四十六条（节选）　本条例自2024年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f6c8d4063a37_46 := reached 20241201
theorem rule_f6c8d4063a37_46 (d : Nat) (h : check_f6c8d4063a37_46 d) (later : Nat) (le : d ≤ later) :
    check_f6c8d4063a37_46 later := reached_later h le
example : ¬ check_f6c8d4063a37_46 20241130 ∧ check_f6c8d4063a37_46 20241201 := by
  unfold check_f6c8d4063a37_46 reached
  decide

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第四十九条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77c69c4c8cf1_49 := reached 20221001
theorem rule_77c69c4c8cf1_49 (d : Nat) (h : check_77c69c4c8cf1_49 d) (later : Nat) (le : d ≤ later) :
    check_77c69c4c8cf1_49 later := reached_later h le
example : ¬ check_77c69c4c8cf1_49 20220930 ∧ check_77c69c4c8cf1_49 20221001 := by
  unfold check_77c69c4c8cf1_49 reached
  decide

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第三十三条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4116681597b_33 := reached 20200801
theorem rule_d4116681597b_33 (d : Nat) (h : check_d4116681597b_33 d) (later : Nat) (le : d ≤ later) :
    check_d4116681597b_33 later := reached_later h le
example : ¬ check_d4116681597b_33 20200731 ∧ check_d4116681597b_33 20200801 := by
  unfold check_d4116681597b_33 reached
  decide

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第三十五条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b4c7cf3796f_35 := reached 20260101
theorem rule_9b4c7cf3796f_35 (d : Nat) (h : check_9b4c7cf3796f_35 d) (later : Nat) (le : d ≤ later) :
    check_9b4c7cf3796f_35 later := reached_later h le
example : ¬ check_9b4c7cf3796f_35 20251231 ∧ check_9b4c7cf3796f_35 20260101 := by
  unfold check_9b4c7cf3796f_35 reached
  decide

end LocalLaw.Supplement
