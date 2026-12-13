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

/- 《山东省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3bfc453311f
原文节选
第二十五条（节选）　本守则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5938445851bf_25 (published day : Nat) := reached published day
theorem rule_5938445851bf_25 (published d later : Nat) (h : check_5938445851bf_25 published d) (le : d ≤ later) :
    check_5938445851bf_25 published later := reached_later h le
example : ¬ check_5938445851bf_25 20240229 20240228 := by
  unfold check_5938445851bf_25 reached
  decide
example : check_5938445851bf_25 20240229 20240229 ∧ check_5938445851bf_25 20240229 20240301 := by
  unfold check_5938445851bf_25 reached
  decide

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第二十六条（节选）　本条例自发布之日起施行。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7333a7e5c99c_26 (released day : Nat) := reached released day
theorem rule_7333a7e5c99c_26 (released d later : Nat) (h : check_7333a7e5c99c_26 released d) (le : d ≤ later) :
    check_7333a7e5c99c_26 released later := reached_later h le
example : ¬ check_7333a7e5c99c_26 20240229 20240228 := by
  unfold check_7333a7e5c99c_26 reached
  decide
example : check_7333a7e5c99c_26 20240229 20240229 ∧ check_7333a7e5c99c_26 20240229 20240301 := by
  unfold check_7333a7e5c99c_26 reached
  decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第六十五条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25adf47f94ad_65 := reached 20170501
theorem rule_25adf47f94ad_65 (d : Nat) (h : check_25adf47f94ad_65 d) (later : Nat) (le : d ≤ later) :
    check_25adf47f94ad_65 later := reached_later h le
example : ¬ check_25adf47f94ad_65 20170430 ∧ check_25adf47f94ad_65 20170501 := by
  unfold check_25adf47f94ad_65 reached
  decide

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第四十三条（节选）　本条例自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5fa8420741b_43 := reached 20070301
theorem rule_e5fa8420741b_43 (d : Nat) (h : check_e5fa8420741b_43 d) (later : Nat) (le : d ≤ later) :
    check_e5fa8420741b_43 later := reached_later h le
example : ¬ check_e5fa8420741b_43 20070228 ∧ check_e5fa8420741b_43 20070301 := by
  unfold check_e5fa8420741b_43 reached
  decide

end LocalLaw.Supplement
