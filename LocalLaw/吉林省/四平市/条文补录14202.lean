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

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第四十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3315e9bdf69c_43 (published day : Nat) := reached published day
theorem rule_3315e9bdf69c_43 (published d later : Nat) (h : check_3315e9bdf69c_43 published d) (le : d ≤ later) :
    check_3315e9bdf69c_43 published later := reached_later h le
example : ¬ check_3315e9bdf69c_43 20240229 20240228 := by
  unfold check_3315e9bdf69c_43 reached
  decide
example : check_3315e9bdf69c_43 20240229 20240229 ∧ check_3315e9bdf69c_43 20240229 20240301 := by
  unfold check_3315e9bdf69c_43 reached
  decide

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文节选
第十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_238cbec332b4_19 (published day : Nat) := reached published day
theorem rule_238cbec332b4_19 (published d later : Nat) (h : check_238cbec332b4_19 published d) (le : d ≤ later) :
    check_238cbec332b4_19 published later := reached_later h le
example : ¬ check_238cbec332b4_19 20240229 20240228 := by
  unfold check_238cbec332b4_19 reached
  decide
example : check_238cbec332b4_19 20240229 20240229 ∧ check_238cbec332b4_19 20240229 20240301 := by
  unfold check_238cbec332b4_19 reached
  decide

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第三十三条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3161adc50523_33 := reached 20190101
theorem rule_3161adc50523_33 (d : Nat) (h : check_3161adc50523_33 d) (later : Nat) (le : d ≤ later) :
    check_3161adc50523_33 later := reached_later h le
example : ¬ check_3161adc50523_33 20181231 ∧ check_3161adc50523_33 20190101 := by
  unfold check_3161adc50523_33 reached
  decide

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文节选
第二十四条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5058bfab234b_24 := reached 20200101
theorem rule_5058bfab234b_24 (d : Nat) (h : check_5058bfab234b_24 d) (later : Nat) (le : d ≤ later) :
    check_5058bfab234b_24 later := reached_later h le
example : ¬ check_5058bfab234b_24 20191231 ∧ check_5058bfab234b_24 20200101 := by
  unfold check_5058bfab234b_24 reached
  decide

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第三十一条（节选）　本条例自2020年8月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c5f4d9d4e108_31 := reached 20200801
theorem rule_c5f4d9d4e108_31 (d : Nat) (h : check_c5f4d9d4e108_31 d) (later : Nat) (le : d ≤ later) :
    check_c5f4d9d4e108_31 later := reached_later h le
example : ¬ check_c5f4d9d4e108_31 20200731 ∧ check_c5f4d9d4e108_31 20200801 := by
  unfold check_c5f4d9d4e108_31 reached
  decide

/- 《四平市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595
原文节选
第十八条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_88d1553d1381_18 := reached 20211101
theorem rule_88d1553d1381_18 (d : Nat) (h : check_88d1553d1381_18 d) (later : Nat) (le : d ≤ later) :
    check_88d1553d1381_18 later := reached_later h le
example : ¬ check_88d1553d1381_18 20211031 ∧ check_88d1553d1381_18 20211101 := by
  unfold check_88d1553d1381_18 reached
  decide

end LocalLaw.Supplement
