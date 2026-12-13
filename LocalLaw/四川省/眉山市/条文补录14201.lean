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

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第七十一条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e94d9ca5beb4_71 := reached 20210901
theorem rule_e94d9ca5beb4_71 (d : Nat) (h : check_e94d9ca5beb4_71 d) (later : Nat) (le : d ≤ later) :
    check_e94d9ca5beb4_71 later := reached_later h le
example : ¬ check_e94d9ca5beb4_71 20210831 ∧ check_e94d9ca5beb4_71 20210901 := by
  unfold check_e94d9ca5beb4_71 reached
  decide

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第三十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35ace803d647_33 (published day : Nat) := reached published day
theorem rule_35ace803d647_33 (published d later : Nat) (h : check_35ace803d647_33 published d) (le : d ≤ later) :
    check_35ace803d647_33 published later := reached_later h le
example : ¬ check_35ace803d647_33 20240229 20240228 := by
  unfold check_35ace803d647_33 reached
  decide
example : check_35ace803d647_33 20240229 20240229 ∧ check_35ace803d647_33 20240229 20240301 := by
  unfold check_35ace803d647_33 reached
  decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第七十九条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8d46ccd85fa_79 := reached 20210101
theorem rule_f8d46ccd85fa_79 (d : Nat) (h : check_f8d46ccd85fa_79 d) (later : Nat) (le : d ≤ later) :
    check_f8d46ccd85fa_79 later := reached_later h le
example : ¬ check_f8d46ccd85fa_79 20201231 ∧ check_f8d46ccd85fa_79 20210101 := by
  unfold check_f8d46ccd85fa_79 reached
  decide

end LocalLaw.Supplement
