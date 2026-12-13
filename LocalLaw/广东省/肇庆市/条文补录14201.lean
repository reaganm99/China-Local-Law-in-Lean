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

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第三十九条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6712f5221ae7_39 := reached 20231101
theorem rule_6712f5221ae7_39 (d : Nat) (h : check_6712f5221ae7_39 d) (later : Nat) (le : d ≤ later) :
    check_6712f5221ae7_39 later := reached_later h le
example : ¬ check_6712f5221ae7_39 20231031 ∧ check_6712f5221ae7_39 20231101 := by
  unfold check_6712f5221ae7_39 reached
  decide

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第七十七条（节选）　本条例自2016年6月3日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2c79f8cedf7_77 := reached 20160603
theorem rule_b2c79f8cedf7_77 (d : Nat) (h : check_b2c79f8cedf7_77 d) (later : Nat) (le : d ≤ later) :
    check_b2c79f8cedf7_77 later := reached_later h le
example : ¬ check_b2c79f8cedf7_77 20160602 ∧ check_b2c79f8cedf7_77 20160603 := by
  unfold check_b2c79f8cedf7_77 reached
  decide

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第四十三条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d9a4a2ff15a_43 := reached 20221101
theorem rule_6d9a4a2ff15a_43 (d : Nat) (h : check_6d9a4a2ff15a_43 d) (later : Nat) (le : d ≤ later) :
    check_6d9a4a2ff15a_43 later := reached_later h le
example : ¬ check_6d9a4a2ff15a_43 20221031 ∧ check_6d9a4a2ff15a_43 20221101 := by
  unfold check_6d9a4a2ff15a_43 reached
  decide

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第四十一条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7915c59f7f4d_41 := reached 20190101
theorem rule_7915c59f7f4d_41 (d : Nat) (h : check_7915c59f7f4d_41 d) (later : Nat) (le : d ≤ later) :
    check_7915c59f7f4d_41 later := reached_later h le
example : ¬ check_7915c59f7f4d_41 20181231 ∧ check_7915c59f7f4d_41 20190101 := by
  unfold check_7915c59f7f4d_41 reached
  decide

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第二十三条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a743344a668c_23 := reached 20190101
theorem rule_a743344a668c_23 (d : Nat) (h : check_a743344a668c_23 d) (later : Nat) (le : d ≤ later) :
    check_a743344a668c_23 later := reached_later h le
example : ¬ check_a743344a668c_23 20181231 ∧ check_a743344a668c_23 20190101 := by
  unfold check_a743344a668c_23 reached
  decide

end LocalLaw.Supplement
