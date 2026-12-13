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

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa8180bf238a_44 (published day : Nat) := reached published day
theorem rule_fa8180bf238a_44 (published d later : Nat) (h : check_fa8180bf238a_44 published d) (le : d ≤ later) :
    check_fa8180bf238a_44 published later := reached_later h le
example : ¬ check_fa8180bf238a_44 20240229 20240228 := by
  unfold check_fa8180bf238a_44 reached
  decide
example : check_fa8180bf238a_44 20240229 20240229 ∧ check_fa8180bf238a_44 20240229 20240301 := by
  unfold check_fa8180bf238a_44 reached
  decide

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第八十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de3dc0281809_83 (published day : Nat) := reached published day
theorem rule_de3dc0281809_83 (published d later : Nat) (h : check_de3dc0281809_83 published d) (le : d ≤ later) :
    check_de3dc0281809_83 published later := reached_later h le
example : ¬ check_de3dc0281809_83 20240229 20240228 := by
  unfold check_de3dc0281809_83 reached
  decide
example : check_de3dc0281809_83 20240229 20240229 ∧ check_de3dc0281809_83 20240229 20240301 := by
  unfold check_de3dc0281809_83 reached
  decide

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第四十四条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab4a4b09ee0a_44 := reached 20170101
theorem rule_ab4a4b09ee0a_44 (d : Nat) (h : check_ab4a4b09ee0a_44 d) (later : Nat) (le : d ≤ later) :
    check_ab4a4b09ee0a_44 later := reached_later h le
example : ¬ check_ab4a4b09ee0a_44 20161231 ∧ check_ab4a4b09ee0a_44 20170101 := by
  unfold check_ab4a4b09ee0a_44 reached
  decide

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第四十九条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2db1b8a357d7_49 := reached 20221101
theorem rule_2db1b8a357d7_49 (d : Nat) (h : check_2db1b8a357d7_49 d) (later : Nat) (le : d ≤ later) :
    check_2db1b8a357d7_49 later := reached_later h le
example : ¬ check_2db1b8a357d7_49 20221031 ∧ check_2db1b8a357d7_49 20221101 := by
  unfold check_2db1b8a357d7_49 reached
  decide

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文节选
第二十四条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1135f33da792_24 := reached 20200101
theorem rule_1135f33da792_24 (d : Nat) (h : check_1135f33da792_24 d) (later : Nat) (le : d ≤ later) :
    check_1135f33da792_24 later := reached_later h le
example : ¬ check_1135f33da792_24 20191231 ∧ check_1135f33da792_24 20200101 := by
  unfold check_1135f33da792_24 reached
  decide

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第四十一条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f21cdff5701b_41 := reached 20200301
theorem rule_f21cdff5701b_41 (d : Nat) (h : check_f21cdff5701b_41 d) (later : Nat) (le : d ≤ later) :
    check_f21cdff5701b_41 later := reached_later h le
example : ¬ check_f21cdff5701b_41 20200229 ∧ check_f21cdff5701b_41 20200301 := by
  unfold check_f21cdff5701b_41 reached
  decide

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第二十条（节选）　本条例自2024年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d22a4a909097_20 := reached 20241201
theorem rule_d22a4a909097_20 (d : Nat) (h : check_d22a4a909097_20 d) (later : Nat) (le : d ≤ later) :
    check_d22a4a909097_20 later := reached_later h le
example : ¬ check_d22a4a909097_20 20241130 ∧ check_d22a4a909097_20 20241201 := by
  unfold check_d22a4a909097_20 reached
  decide

end LocalLaw.Supplement
