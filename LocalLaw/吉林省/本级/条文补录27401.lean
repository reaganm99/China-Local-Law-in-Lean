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

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第五十条（节选）　本条例自2021年1月1日开始施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e13ee705a9d1_50 := reached 20210101
theorem rule_e13ee705a9d1_50 (d : Nat) (h : check_e13ee705a9d1_50 d) (later : Nat) (le : d ≤ later) :
    check_e13ee705a9d1_50 later := reached_later h le
example : ¬ check_e13ee705a9d1_50 20201231 ∧ check_e13ee705a9d1_50 20210101 := by
  unfold check_e13ee705a9d1_50 reached
  decide

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文节选
第二十三条（节选）　本条例自2007年1月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c89f8631037f_23 := reached 20070101
theorem rule_c89f8631037f_23 (d : Nat) (h : check_c89f8631037f_23 d) (later : Nat) (le : d ≤ later) :
    check_c89f8631037f_23 later := reached_later h le
example : ¬ check_c89f8631037f_23 20061231 ∧ check_c89f8631037f_23 20070101 := by
  unfold check_c89f8631037f_23 reached
  decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第五十九条（节选）　本条例自公布之日起实行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01dab53e3469_59 (published day : Nat) := reached published day
theorem rule_01dab53e3469_59 (published d later : Nat) (h : check_01dab53e3469_59 published d) (le : d ≤ later) :
    check_01dab53e3469_59 published later := reached_later h le
example : ¬ check_01dab53e3469_59 20240229 20240228 := by
  unfold check_01dab53e3469_59 reached
  decide
example : check_01dab53e3469_59 20240229 20240229 ∧ check_01dab53e3469_59 20240229 20240301 := by
  unfold check_01dab53e3469_59 reached
  decide

end LocalLaw.Supplement
