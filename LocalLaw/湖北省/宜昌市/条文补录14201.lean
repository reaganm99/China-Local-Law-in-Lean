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

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第五十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_661ebb005e7d_57 (published day : Nat) := reached published day
theorem rule_661ebb005e7d_57 (published d later : Nat) (h : check_661ebb005e7d_57 published d) (le : d ≤ later) :
    check_661ebb005e7d_57 published later := reached_later h le
example : ¬ check_661ebb005e7d_57 20240229 20240228 := by
  unfold check_661ebb005e7d_57 reached
  decide
example : check_661ebb005e7d_57 20240229 20240229 ∧ check_661ebb005e7d_57 20240229 20240301 := by
  unfold check_661ebb005e7d_57 reached
  decide

/- 《宜昌市城区重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596
原文节选
第二十一条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0a44e93ee50_21 := reached 20170101
theorem rule_b0a44e93ee50_21 (d : Nat) (h : check_b0a44e93ee50_21 d) (later : Nat) (le : d ≤ later) :
    check_b0a44e93ee50_21 later := reached_later h le
example : ¬ check_b0a44e93ee50_21 20161231 ∧ check_b0a44e93ee50_21 20170101 := by
  unfold check_b0a44e93ee50_21 reached
  decide

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第二十九条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_31de57e66cc9_29 := reached 20200301
theorem rule_31de57e66cc9_29 (d : Nat) (h : check_31de57e66cc9_29 d) (later : Nat) (le : d ≤ later) :
    check_31de57e66cc9_29 later := reached_later h le
example : ¬ check_31de57e66cc9_29 20200229 ∧ check_31de57e66cc9_29 20200301 := by
  unfold check_31de57e66cc9_29 reached
  decide

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第五十四条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5322ac292f95_54 := reached 20250101
theorem rule_5322ac292f95_54 (d : Nat) (h : check_5322ac292f95_54 d) (later : Nat) (le : d ≤ later) :
    check_5322ac292f95_54 later := reached_later h le
example : ¬ check_5322ac292f95_54 20241231 ∧ check_5322ac292f95_54 20250101 := by
  unfold check_5322ac292f95_54 reached
  decide

end LocalLaw.Supplement
