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

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第五十九条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7431e7d7edf4_59 := reached 20180501
theorem rule_7431e7d7edf4_59 (d : Nat) (h : check_7431e7d7edf4_59 d) (later : Nat) (le : d ≤ later) :
    check_7431e7d7edf4_59 later := reached_later h le
example : ¬ check_7431e7d7edf4_59 20180430 ∧ check_7431e7d7edf4_59 20180501 := by
  unfold check_7431e7d7edf4_59 reached
  decide

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第二十三条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_31bcd5be220a_23 := reached 20210501
theorem rule_31bcd5be220a_23 (d : Nat) (h : check_31bcd5be220a_23 d) (later : Nat) (le : d ≤ later) :
    check_31bcd5be220a_23 later := reached_later h le
example : ¬ check_31bcd5be220a_23 20210430 ∧ check_31bcd5be220a_23 20210501 := by
  unfold check_31bcd5be220a_23 reached
  decide

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第三十七条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8dc7d9afe504_37 := reached 20210501
theorem rule_8dc7d9afe504_37 (d : Nat) (h : check_8dc7d9afe504_37 d) (later : Nat) (le : d ≤ later) :
    check_8dc7d9afe504_37 later := reached_later h le
example : ¬ check_8dc7d9afe504_37 20210430 ∧ check_8dc7d9afe504_37 20210501 := by
  unfold check_8dc7d9afe504_37 reached
  decide

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第三十八条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94ed7415319b_38 := reached 20200501
theorem rule_94ed7415319b_38 (d : Nat) (h : check_94ed7415319b_38 d) (later : Nat) (le : d ≤ later) :
    check_94ed7415319b_38 later := reached_later h le
example : ¬ check_94ed7415319b_38 20200430 ∧ check_94ed7415319b_38 20200501 := by
  unfold check_94ed7415319b_38 reached
  decide

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第三十八条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53638b5fc022_38 := reached 20210501
theorem rule_53638b5fc022_38 (d : Nat) (h : check_53638b5fc022_38 d) (later : Nat) (le : d ≤ later) :
    check_53638b5fc022_38 later := reached_later h le
example : ¬ check_53638b5fc022_38 20210430 ∧ check_53638b5fc022_38 20210501 := by
  unfold check_53638b5fc022_38 reached
  decide

end LocalLaw.Supplement
