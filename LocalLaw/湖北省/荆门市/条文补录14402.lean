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

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第四十六条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ac4e1145cbad_46 := reached 20210101
theorem rule_ac4e1145cbad_46 (d : Nat) (h : check_ac4e1145cbad_46 d) (later : Nat) (le : d ≤ later) :
    check_ac4e1145cbad_46 later := reached_later h le
example : ¬ check_ac4e1145cbad_46 20201231 ∧ check_ac4e1145cbad_46 20210101 := by
  unfold check_ac4e1145cbad_46 reached
  decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第七十五条（节选）　本条例自2017年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0369012b6af4_75 := reached 20170201
theorem rule_0369012b6af4_75 (d : Nat) (h : check_0369012b6af4_75 d) (later : Nat) (le : d ≤ later) :
    check_0369012b6af4_75 later := reached_later h le
example : ¬ check_0369012b6af4_75 20170131 ∧ check_0369012b6af4_75 20170201 := by
  unfold check_0369012b6af4_75 reached
  decide

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第三十五条（节选）　本条例自2020年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b688ea95188a_35 := reached 20200401
theorem rule_b688ea95188a_35 (d : Nat) (h : check_b688ea95188a_35 d) (later : Nat) (le : d ≤ later) :
    check_b688ea95188a_35 later := reached_later h le
example : ¬ check_b688ea95188a_35 20200331 ∧ check_b688ea95188a_35 20200401 := by
  unfold check_b688ea95188a_35 reached
  decide

end LocalLaw.Supplement
