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

/- 《海南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ae9f2488
原文节选
第十五条（节选）　本守则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b046d4df3410_15 (published day : Nat) := reached published day
theorem rule_b046d4df3410_15 (published d later : Nat) (h : check_b046d4df3410_15 published d) (le : d ≤ later) :
    check_b046d4df3410_15 published later := reached_later h le
example : ¬ check_b046d4df3410_15 20240229 20240228 := by
  unfold check_b046d4df3410_15 reached
  decide
example : check_b046d4df3410_15 20240229 20240229 ∧ check_b046d4df3410_15 20240229 20240301 := by
  unfold check_b046d4df3410_15 reached
  decide

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第六十条（节选）　本实施细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c99e12c1a6d_60 (published day : Nat) := reached published day
theorem rule_0c99e12c1a6d_60 (published d later : Nat) (h : check_0c99e12c1a6d_60 published d) (le : d ≤ later) :
    check_0c99e12c1a6d_60 published later := reached_later h le
example : ¬ check_0c99e12c1a6d_60 20240229 20240228 := by
  unfold check_0c99e12c1a6d_60 reached
  decide
example : check_0c99e12c1a6d_60 20240229 20240229 ∧ check_0c99e12c1a6d_60 20240229 20240301 := by
  unfold check_0c99e12c1a6d_60 reached
  decide

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第五十五条（节选）　本条例自发布之日起施行。
由调用者提供原文所指的发布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_814bb514de71_55 (released day : Nat) := reached released day
theorem rule_814bb514de71_55 (released d later : Nat) (h : check_814bb514de71_55 released d) (le : d ≤ later) :
    check_814bb514de71_55 released later := reached_later h le
example : ¬ check_814bb514de71_55 20240229 20240228 := by
  unfold check_814bb514de71_55 reached
  decide
example : check_814bb514de71_55 20240229 20240229 ∧ check_814bb514de71_55 20240229 20240301 := by
  unfold check_814bb514de71_55 reached
  decide

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第二十四条（节选）　本办法自颁布之日起施行。
由调用者提供原文所指的颁布之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0ec215c7918_24 (promulgated day : Nat) := reached promulgated day
theorem rule_b0ec215c7918_24 (promulgated d later : Nat) (h : check_b0ec215c7918_24 promulgated d) (le : d ≤ later) :
    check_b0ec215c7918_24 promulgated later := reached_later h le
example : ¬ check_b0ec215c7918_24 20240229 20240228 := by
  unfold check_b0ec215c7918_24 reached
  decide
example : check_b0ec215c7918_24 20240229 20240229 ∧ check_b0ec215c7918_24 20240229 20240301 := by
  unfold check_b0ec215c7918_24 reached
  decide

end LocalLaw.Supplement
