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

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第三十六条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a22f20a4fa58_36 := reached 20200701
theorem rule_a22f20a4fa58_36 (d : Nat) (h : check_a22f20a4fa58_36 d) (later : Nat) (le : d ≤ later) :
    check_a22f20a4fa58_36 later := reached_later h le
example : ¬ check_a22f20a4fa58_36 20200630 ∧ check_a22f20a4fa58_36 20200701 := by
  unfold check_a22f20a4fa58_36 reached
  decide

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第五十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be098a8d2e5b_57 (published day : Nat) := reached published day
theorem rule_be098a8d2e5b_57 (published d later : Nat) (h : check_be098a8d2e5b_57 published d) (le : d ≤ later) :
    check_be098a8d2e5b_57 published later := reached_later h le
example : ¬ check_be098a8d2e5b_57 20240229 20240228 := by
  unfold check_be098a8d2e5b_57 reached
  decide
example : check_be098a8d2e5b_57 20240229 20240229 ∧ check_be098a8d2e5b_57 20240229 20240301 := by
  unfold check_be098a8d2e5b_57 reached
  decide

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第二十九条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ba834c66766_29 := reached 20200901
theorem rule_1ba834c66766_29 (d : Nat) (h : check_1ba834c66766_29 d) (later : Nat) (le : d ≤ later) :
    check_1ba834c66766_29 later := reached_later h le
example : ¬ check_1ba834c66766_29 20200831 ∧ check_1ba834c66766_29 20200901 := by
  unfold check_1ba834c66766_29 reached
  decide

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第三十八条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7d4f54d272e5_38 := reached 20190701
theorem rule_7d4f54d272e5_38 (d : Nat) (h : check_7d4f54d272e5_38 d) (later : Nat) (le : d ≤ later) :
    check_7d4f54d272e5_38 later := reached_later h le
example : ¬ check_7d4f54d272e5_38 20190630 ∧ check_7d4f54d272e5_38 20190701 := by
  unfold check_7d4f54d272e5_38 reached
  decide

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第二十九条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7fa16089cf9_29 := reached 20210701
theorem rule_d7fa16089cf9_29 (d : Nat) (h : check_d7fa16089cf9_29 d) (later : Nat) (le : d ≤ later) :
    check_d7fa16089cf9_29 later := reached_later h le
example : ¬ check_d7fa16089cf9_29 20210630 ∧ check_d7fa16089cf9_29 20210701 := by
  unfold check_d7fa16089cf9_29 reached
  decide

end LocalLaw.Supplement
