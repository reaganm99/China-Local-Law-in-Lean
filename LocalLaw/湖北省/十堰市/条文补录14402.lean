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

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第三十七条（节选）　本条例自2017年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7adbee12c46d_37 := reached 20170201
theorem rule_7adbee12c46d_37 (d : Nat) (h : check_7adbee12c46d_37 d) (later : Nat) (le : d ≤ later) :
    check_7adbee12c46d_37 later := reached_later h le
example : ¬ check_7adbee12c46d_37 20170131 ∧ check_7adbee12c46d_37 20170201 := by
  unfold check_7adbee12c46d_37 reached
  decide

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第三十八条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2fa121d39c19_38 := reached 20240301
theorem rule_2fa121d39c19_38 (d : Nat) (h : check_2fa121d39c19_38 d) (later : Nat) (le : d ≤ later) :
    check_2fa121d39c19_38 later := reached_later h le
example : ¬ check_2fa121d39c19_38 20240229 ∧ check_2fa121d39c19_38 20240301 := by
  unfold check_2fa121d39c19_38 reached
  decide

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第五十五条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a029a726531_55 := reached 20210101
theorem rule_5a029a726531_55 (d : Nat) (h : check_5a029a726531_55 d) (later : Nat) (le : d ≤ later) :
    check_5a029a726531_55 later := reached_later h le
example : ¬ check_5a029a726531_55 20201231 ∧ check_5a029a726531_55 20210101 := by
  unfold check_5a029a726531_55 reached
  decide

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第六十二条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c55f873407d4_62 := reached 20180501
theorem rule_c55f873407d4_62 (d : Nat) (h : check_c55f873407d4_62 d) (later : Nat) (le : d ≤ later) :
    check_c55f873407d4_62 later := reached_later h le
example : ¬ check_c55f873407d4_62 20180430 ∧ check_c55f873407d4_62 20180501 := by
  unfold check_c55f873407d4_62 reached
  decide

end LocalLaw.Supplement
