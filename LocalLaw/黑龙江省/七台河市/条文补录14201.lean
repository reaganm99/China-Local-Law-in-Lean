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

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第九十六条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d623301e6458_96 := reached 20171201
theorem rule_d623301e6458_96 (d : Nat) (h : check_d623301e6458_96 d) (later : Nat) (le : d ≤ later) :
    check_d623301e6458_96 later := reached_later h le
example : ¬ check_d623301e6458_96 20171130 ∧ check_d623301e6458_96 20171201 := by
  unfold check_d623301e6458_96 reached
  decide

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第三十四条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f04aee2ba23_34 := reached 20220301
theorem rule_4f04aee2ba23_34 (d : Nat) (h : check_4f04aee2ba23_34 d) (later : Nat) (le : d ≤ later) :
    check_4f04aee2ba23_34 later := reached_later h le
example : ¬ check_4f04aee2ba23_34 20220228 ∧ check_4f04aee2ba23_34 20220301 := by
  unfold check_4f04aee2ba23_34 reached
  decide

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文节选
第二十条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e45bb5eadd5_20 := reached 20221201
theorem rule_5e45bb5eadd5_20 (d : Nat) (h : check_5e45bb5eadd5_20 d) (later : Nat) (le : d ≤ later) :
    check_5e45bb5eadd5_20 later := reached_later h le
example : ¬ check_5e45bb5eadd5_20 20221130 ∧ check_5e45bb5eadd5_20 20221201 := by
  unfold check_5e45bb5eadd5_20 reached
  decide

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第三十条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a112754cd8e_30 := reached 20241001
theorem rule_2a112754cd8e_30 (d : Nat) (h : check_2a112754cd8e_30 d) (later : Nat) (le : d ≤ later) :
    check_2a112754cd8e_30 later := reached_later h le
example : ¬ check_2a112754cd8e_30 20240930 ∧ check_2a112754cd8e_30 20241001 := by
  unfold check_2a112754cd8e_30 reached
  decide

end LocalLaw.Supplement
