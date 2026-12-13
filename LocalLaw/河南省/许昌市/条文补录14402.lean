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

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第四十六条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27ec65d568d8_46 := reached 20181001
theorem rule_27ec65d568d8_46 (d : Nat) (h : check_27ec65d568d8_46 d) (later : Nat) (le : d ≤ later) :
    check_27ec65d568d8_46 later := reached_later h le
example : ¬ check_27ec65d568d8_46 20180930 ∧ check_27ec65d568d8_46 20181001 := by
  unfold check_27ec65d568d8_46 reached
  decide

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第五十二条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_751fefcb07a5_52 := reached 20190501
theorem rule_751fefcb07a5_52 (d : Nat) (h : check_751fefcb07a5_52 d) (later : Nat) (le : d ≤ later) :
    check_751fefcb07a5_52 later := reached_later h le
example : ¬ check_751fefcb07a5_52 20190430 ∧ check_751fefcb07a5_52 20190501 := by
  unfold check_751fefcb07a5_52 reached
  decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第五十四条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9835f3a0e0aa_54 := reached 20170101
theorem rule_9835f3a0e0aa_54 (d : Nat) (h : check_9835f3a0e0aa_54 d) (later : Nat) (le : d ≤ later) :
    check_9835f3a0e0aa_54 later := reached_later h le
example : ¬ check_9835f3a0e0aa_54 20161231 ∧ check_9835f3a0e0aa_54 20170101 := by
  unfold check_9835f3a0e0aa_54 reached
  decide

end LocalLaw.Supplement
