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

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第七十条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a86f31bf00d7_70 := reached 20250501
theorem rule_a86f31bf00d7_70 (d : Nat) (h : check_a86f31bf00d7_70 d) (later : Nat) (le : d ≤ later) :
    check_a86f31bf00d7_70 later := reached_later h le
example : ¬ check_a86f31bf00d7_70 20250430 ∧ check_a86f31bf00d7_70 20250501 := by
  unfold check_a86f31bf00d7_70 reached
  decide

/- 《广安市城市公共汽车客运安全规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7988f1c82422
原文节选
第十条（节选）　本规定自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c036ffcaf24_10 := reached 20190701
theorem rule_8c036ffcaf24_10 (d : Nat) (h : check_8c036ffcaf24_10 d) (later : Nat) (le : d ≤ later) :
    check_8c036ffcaf24_10 later := reached_later h le
example : ¬ check_8c036ffcaf24_10 20190630 ∧ check_8c036ffcaf24_10 20190701 := by
  unfold check_8c036ffcaf24_10 reached
  decide

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第五十一条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95a3f9332520_51 := reached 20200101
theorem rule_95a3f9332520_51 (d : Nat) (h : check_95a3f9332520_51 d) (later : Nat) (le : d ≤ later) :
    check_95a3f9332520_51 later := reached_later h le
example : ¬ check_95a3f9332520_51 20191231 ∧ check_95a3f9332520_51 20200101 := by
  unfold check_95a3f9332520_51 reached
  decide

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第三十三条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35c5acb87b53_33 := reached 20220101
theorem rule_35c5acb87b53_33 (d : Nat) (h : check_35c5acb87b53_33 d) (later : Nat) (le : d ≤ later) :
    check_35c5acb87b53_33 later := reached_later h le
example : ¬ check_35c5acb87b53_33 20211231 ∧ check_35c5acb87b53_33 20220101 := by
  unfold check_35c5acb87b53_33 reached
  decide

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第五十四条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_23d23624f703_54 := reached 20220101
theorem rule_23d23624f703_54 (d : Nat) (h : check_23d23624f703_54 d) (later : Nat) (le : d ≤ later) :
    check_23d23624f703_54 later := reached_later h le
example : ¬ check_23d23624f703_54 20211231 ∧ check_23d23624f703_54 20220101 := by
  unfold check_23d23624f703_54 reached
  decide

end LocalLaw.Supplement
