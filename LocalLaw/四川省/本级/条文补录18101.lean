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

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第四十三条（节选）　本实施办法自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_971ca9ff90e5_43 := reached 20140601
theorem rule_971ca9ff90e5_43 (d : Nat) (h : check_971ca9ff90e5_43 d) (later : Nat) (le : d ≤ later) :
    check_971ca9ff90e5_43 later := reached_later h le
example : ¬ check_971ca9ff90e5_43 20140531 ∧ check_971ca9ff90e5_43 20140601 := by
  unfold check_971ca9ff90e5_43 reached
  decide

/- 《四川省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266268fe1063
原文节选
第十八条（节选）　本守则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_33c9f98c0d95_18 (published day : Nat) := reached published day
theorem rule_33c9f98c0d95_18 (published d later : Nat) (h : check_33c9f98c0d95_18 published d) (le : d ≤ later) :
    check_33c9f98c0d95_18 published later := reached_later h le
example : ¬ check_33c9f98c0d95_18 20240229 20240228 := by
  unfold check_33c9f98c0d95_18 reached
  decide
example : check_33c9f98c0d95_18 20240229 20240229 ∧ check_33c9f98c0d95_18 20240229 20240301 := by
  unfold check_33c9f98c0d95_18 reached
  decide

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第二十条（节选）　本条例自发布之日起施行。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cfa0f38d60f_20 (released day : Nat) := reached released day
theorem rule_7cfa0f38d60f_20 (released d later : Nat) (h : check_7cfa0f38d60f_20 released d) (le : d ≤ later) :
    check_7cfa0f38d60f_20 released later := reached_later h le
example : ¬ check_7cfa0f38d60f_20 20240229 20240228 := by
  unfold check_7cfa0f38d60f_20 reached
  decide
example : check_7cfa0f38d60f_20 20240229 20240229 ∧ check_7cfa0f38d60f_20 20240229 20240301 := by
  unfold check_7cfa0f38d60f_20 reached
  decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3255757ff90_44 (published day : Nat) := reached published day
theorem rule_e3255757ff90_44 (published d later : Nat) (h : check_e3255757ff90_44 published d) (le : d ≤ later) :
    check_e3255757ff90_44 published later := reached_later h le
example : ¬ check_e3255757ff90_44 20240229 20240228 := by
  unfold check_e3255757ff90_44 reached
  decide
example : check_e3255757ff90_44 20240229 20240229 ∧ check_e3255757ff90_44 20240229 20240301 := by
  unfold check_e3255757ff90_44 reached
  decide

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第五十四条（节选）　本条例自公布之日起执行，
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1da57659e7a6_54 (published day : Nat) := reached published day
theorem rule_1da57659e7a6_54 (published d later : Nat) (h : check_1da57659e7a6_54 published d) (le : d ≤ later) :
    check_1da57659e7a6_54 published later := reached_later h le
example : ¬ check_1da57659e7a6_54 20240229 20240228 := by
  unfold check_1da57659e7a6_54 reached
  decide
example : check_1da57659e7a6_54 20240229 20240229 ∧ check_1da57659e7a6_54 20240229 20240301 := by
  unfold check_1da57659e7a6_54 reached
  decide

end LocalLaw.Supplement
