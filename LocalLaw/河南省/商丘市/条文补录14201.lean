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

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第五十条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a6c9aa1e22f1_50 := reached 20180101
theorem rule_a6c9aa1e22f1_50 (d : Nat) (h : check_a6c9aa1e22f1_50 d) (later : Nat) (le : d ≤ later) :
    check_a6c9aa1e22f1_50 later := reached_later h le
example : ¬ check_a6c9aa1e22f1_50 20171231 ∧ check_a6c9aa1e22f1_50 20180101 := by
  unfold check_a6c9aa1e22f1_50 reached
  decide

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文节选
第二十八条（节选）　本条例自2020年4月30日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_331a29eef70e_28 := reached 20200430
theorem rule_331a29eef70e_28 (d : Nat) (h : check_331a29eef70e_28 d) (later : Nat) (le : d ≤ later) :
    check_331a29eef70e_28 later := reached_later h le
example : ¬ check_331a29eef70e_28 20200429 ∧ check_331a29eef70e_28 20200430 := by
  unfold check_331a29eef70e_28 reached
  decide

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第三十条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da10778a139f_30 := reached 20190101
theorem rule_da10778a139f_30 (d : Nat) (h : check_da10778a139f_30 d) (later : Nat) (le : d ≤ later) :
    check_da10778a139f_30 later := reached_later h le
example : ¬ check_da10778a139f_30 20181231 ∧ check_da10778a139f_30 20190101 := by
  unfold check_da10778a139f_30 reached
  decide

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第三十九条（节选）　本条例自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_441ce5c388cc_39 := reached 20191201
theorem rule_441ce5c388cc_39 (d : Nat) (h : check_441ce5c388cc_39 d) (later : Nat) (le : d ≤ later) :
    check_441ce5c388cc_39 later := reached_later h le
example : ¬ check_441ce5c388cc_39 20191130 ∧ check_441ce5c388cc_39 20191201 := by
  unfold check_441ce5c388cc_39 reached
  decide

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第三十六条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7594c013bc0d_36 := reached 20211001
theorem rule_7594c013bc0d_36 (d : Nat) (h : check_7594c013bc0d_36 d) (later : Nat) (le : d ≤ later) :
    check_7594c013bc0d_36 later := reached_later h le
example : ¬ check_7594c013bc0d_36 20210930 ∧ check_7594c013bc0d_36 20211001 := by
  unfold check_7594c013bc0d_36 reached
  decide

end LocalLaw.Supplement
