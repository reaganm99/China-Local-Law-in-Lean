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

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第五十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ec086671e9d_53 (published day : Nat) := reached published day
theorem rule_7ec086671e9d_53 (published d later : Nat) (h : check_7ec086671e9d_53 published d) (le : d ≤ later) :
    check_7ec086671e9d_53 published later := reached_later h le
example : ¬ check_7ec086671e9d_53 20240229 20240228 := by
  unfold check_7ec086671e9d_53 reached
  decide
example : check_7ec086671e9d_53 20240229 20240229 ∧ check_7ec086671e9d_53 20240229 20240301 := by
  unfold check_7ec086671e9d_53 reached
  decide

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第四十一条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_635bac02ae35_41 := reached 20170301
theorem rule_635bac02ae35_41 (d : Nat) (h : check_635bac02ae35_41 d) (later : Nat) (le : d ≤ later) :
    check_635bac02ae35_41 later := reached_later h le
example : ¬ check_635bac02ae35_41 20170228 ∧ check_635bac02ae35_41 20170301 := by
  unfold check_635bac02ae35_41 reached
  decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文节选
第三十二条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ad360d7d3af_32 := reached 20211001
theorem rule_7ad360d7d3af_32 (d : Nat) (h : check_7ad360d7d3af_32 d) (later : Nat) (le : d ≤ later) :
    check_7ad360d7d3af_32 later := reached_later h le
example : ¬ check_7ad360d7d3af_32 20210930 ∧ check_7ad360d7d3af_32 20211001 := by
  unfold check_7ad360d7d3af_32 reached
  decide

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文节选
第三十二条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0faa1de155e8_32 := reached 20160601
theorem rule_0faa1de155e8_32 (d : Nat) (h : check_0faa1de155e8_32 d) (later : Nat) (le : d ≤ later) :
    check_0faa1de155e8_32 later := reached_later h le
example : ¬ check_0faa1de155e8_32 20160531 ∧ check_0faa1de155e8_32 20160601 := by
  unfold check_0faa1de155e8_32 reached
  decide

end LocalLaw.Supplement
