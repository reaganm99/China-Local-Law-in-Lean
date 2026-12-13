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

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第二十八条（节选）　本条例自2018年1月18日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3fbcb742542d_28 := reached 20180118
theorem rule_3fbcb742542d_28 (d : Nat) (h : check_3fbcb742542d_28 d) (later : Nat) (le : d ≤ later) :
    check_3fbcb742542d_28 later := reached_later h le
example : ¬ check_3fbcb742542d_28 20180117 ∧ check_3fbcb742542d_28 20180118 := by
  unfold check_3fbcb742542d_28 reached
  decide

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第三十条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_29a86f92f04e_30 := reached 20220101
theorem rule_29a86f92f04e_30 (d : Nat) (h : check_29a86f92f04e_30 d) (later : Nat) (le : d ≤ later) :
    check_29a86f92f04e_30 later := reached_later h le
example : ¬ check_29a86f92f04e_30 20211231 ∧ check_29a86f92f04e_30 20220101 := by
  unfold check_29a86f92f04e_30 reached
  decide

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第二十八条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd4986b2bce7_28 := reached 20180101
theorem rule_cd4986b2bce7_28 (d : Nat) (h : check_cd4986b2bce7_28 d) (later : Nat) (le : d ≤ later) :
    check_cd4986b2bce7_28 later := reached_later h le
example : ¬ check_cd4986b2bce7_28 20171231 ∧ check_cd4986b2bce7_28 20180101 := by
  unfold check_cd4986b2bce7_28 reached
  decide

end LocalLaw.Supplement
