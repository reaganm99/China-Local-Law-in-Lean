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

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第四十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4af20b95db40_41 (published day : Nat) := reached published day
theorem rule_4af20b95db40_41 (published d later : Nat) (h : check_4af20b95db40_41 published d) (le : d ≤ later) :
    check_4af20b95db40_41 published later := reached_later h le
example : ¬ check_4af20b95db40_41 20240229 20240228 := by
  unfold check_4af20b95db40_41 reached
  decide
example : check_4af20b95db40_41 20240229 20240229 ∧ check_4af20b95db40_41 20240229 20240301 := by
  unfold check_4af20b95db40_41 reached
  decide

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第四十七条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf892b4be120_47 := reached 20130301
theorem rule_cf892b4be120_47 (d : Nat) (h : check_cf892b4be120_47 d) (later : Nat) (le : d ≤ later) :
    check_cf892b4be120_47 later := reached_later h le
example : ¬ check_cf892b4be120_47 20130228 ∧ check_cf892b4be120_47 20130301 := by
  unfold check_cf892b4be120_47 reached
  decide

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文节选
第二十七条（节选）　本办法自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a840bd639631_27 := reached 20080101
theorem rule_a840bd639631_27 (d : Nat) (h : check_a840bd639631_27 d) (later : Nat) (le : d ≤ later) :
    check_a840bd639631_27 later := reached_later h le
example : ¬ check_a840bd639631_27 20071231 ∧ check_a840bd639631_27 20080101 := by
  unfold check_a840bd639631_27 reached
  decide

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第五十条（节选）　本条例自2018年6月3日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_454554ce01c4_50 := reached 20180603
theorem rule_454554ce01c4_50 (d : Nat) (h : check_454554ce01c4_50 d) (later : Nat) (le : d ≤ later) :
    check_454554ce01c4_50 later := reached_later h le
example : ¬ check_454554ce01c4_50 20180602 ∧ check_454554ce01c4_50 20180603 := by
  unfold check_454554ce01c4_50 reached
  decide

end LocalLaw.Supplement
