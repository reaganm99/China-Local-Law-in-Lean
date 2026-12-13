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

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第四十九条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e99cd823179_49 := reached 20190501
theorem rule_3e99cd823179_49 (d : Nat) (h : check_3e99cd823179_49 d) (later : Nat) (le : d ≤ later) :
    check_3e99cd823179_49 later := reached_later h le
example : ¬ check_3e99cd823179_49 20190430 ∧ check_3e99cd823179_49 20190501 := by
  unfold check_3e99cd823179_49 reached
  decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第四十条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2aa627e0ad32_40 := reached 20180301
theorem rule_2aa627e0ad32_40 (d : Nat) (h : check_2aa627e0ad32_40 d) (later : Nat) (le : d ≤ later) :
    check_2aa627e0ad32_40 later := reached_later h le
example : ¬ check_2aa627e0ad32_40 20180228 ∧ check_2aa627e0ad32_40 20180301 := by
  unfold check_2aa627e0ad32_40 reached
  decide

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第四十七条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c1549533e0f_47 := reached 20200301
theorem rule_3c1549533e0f_47 (d : Nat) (h : check_3c1549533e0f_47 d) (later : Nat) (le : d ≤ later) :
    check_3c1549533e0f_47 later := reached_later h le
example : ¬ check_3c1549533e0f_47 20200229 ∧ check_3c1549533e0f_47 20200301 := by
  unfold check_3c1549533e0f_47 reached
  decide

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第六十三条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1626f539fee1_63 := reached 20210101
theorem rule_1626f539fee1_63 (d : Nat) (h : check_1626f539fee1_63 d) (later : Nat) (le : d ≤ later) :
    check_1626f539fee1_63 later := reached_later h le
example : ¬ check_1626f539fee1_63 20201231 ∧ check_1626f539fee1_63 20210101 := by
  unfold check_1626f539fee1_63 reached
  decide

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第四十二条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_041fa2996583_42 := reached 20170601
theorem rule_041fa2996583_42 (d : Nat) (h : check_041fa2996583_42 d) (later : Nat) (le : d ≤ later) :
    check_041fa2996583_42 later := reached_later h le
example : ¬ check_041fa2996583_42 20170531 ∧ check_041fa2996583_42 20170601 := by
  unfold check_041fa2996583_42 reached
  decide

end LocalLaw.Supplement
