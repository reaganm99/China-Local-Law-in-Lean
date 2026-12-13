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

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第四十四条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5f91d80b5c7_44 (published day : Nat) := reached published day
theorem rule_d5f91d80b5c7_44 (published d later : Nat) (h : check_d5f91d80b5c7_44 published d) (le : d ≤ later) :
    check_d5f91d80b5c7_44 published later := reached_later h le
example : ¬ check_d5f91d80b5c7_44 20240229 20240228 := by
  unfold check_d5f91d80b5c7_44 reached
  decide
example : check_d5f91d80b5c7_44 20240229 20240229 ∧ check_d5f91d80b5c7_44 20240229 20240301 := by
  unfold check_d5f91d80b5c7_44 reached
  decide

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文节选
第二十六条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0b99f4349c8_26 := reached 20200101
theorem rule_b0b99f4349c8_26 (d : Nat) (h : check_b0b99f4349c8_26 d) (later : Nat) (le : d ≤ later) :
    check_b0b99f4349c8_26 later := reached_later h le
example : ¬ check_b0b99f4349c8_26 20191231 ∧ check_b0b99f4349c8_26 20200101 := by
  unfold check_b0b99f4349c8_26 reached
  decide

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文节选
第二十七条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b33ce7ed29b7_27 := reached 20190101
theorem rule_b33ce7ed29b7_27 (d : Nat) (h : check_b33ce7ed29b7_27 d) (later : Nat) (le : d ≤ later) :
    check_b33ce7ed29b7_27 later := reached_later h le
example : ¬ check_b33ce7ed29b7_27 20181231 ∧ check_b33ce7ed29b7_27 20190101 := by
  unfold check_b33ce7ed29b7_27 reached
  decide

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第二十八条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee9e0fdf7f8b_28 := reached 20171101
theorem rule_ee9e0fdf7f8b_28 (d : Nat) (h : check_ee9e0fdf7f8b_28 d) (later : Nat) (le : d ≤ later) :
    check_ee9e0fdf7f8b_28 later := reached_later h le
example : ¬ check_ee9e0fdf7f8b_28 20171031 ∧ check_ee9e0fdf7f8b_28 20171101 := by
  unfold check_ee9e0fdf7f8b_28 reached
  decide

end LocalLaw.Supplement
