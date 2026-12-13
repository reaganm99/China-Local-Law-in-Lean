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

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第二十一条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d798d109d404_21 := reached 20220501
theorem rule_d798d109d404_21 (d : Nat) (h : check_d798d109d404_21 d) (later : Nat) (le : d ≤ later) :
    check_d798d109d404_21 later := reached_later h le
example : ¬ check_d798d109d404_21 20220430 ∧ check_d798d109d404_21 20220501 := by
  unfold check_d798d109d404_21 reached
  decide

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第三十一条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_409e03e541f8_31 := reached 20200101
theorem rule_409e03e541f8_31 (d : Nat) (h : check_409e03e541f8_31 d) (later : Nat) (le : d ≤ later) :
    check_409e03e541f8_31 later := reached_later h le
example : ¬ check_409e03e541f8_31 20191231 ∧ check_409e03e541f8_31 20200101 := by
  unfold check_409e03e541f8_31 reached
  decide

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第四十二条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ade3587b5d82_42 := reached 20240501
theorem rule_ade3587b5d82_42 (d : Nat) (h : check_ade3587b5d82_42 d) (later : Nat) (le : d ≤ later) :
    check_ade3587b5d82_42 later := reached_later h le
example : ¬ check_ade3587b5d82_42 20240430 ∧ check_ade3587b5d82_42 20240501 := by
  unfold check_ade3587b5d82_42 reached
  decide

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第七十五条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8197d3d17f94_75 := reached 20170701
theorem rule_8197d3d17f94_75 (d : Nat) (h : check_8197d3d17f94_75 d) (later : Nat) (le : d ≤ later) :
    check_8197d3d17f94_75 later := reached_later h le
example : ¬ check_8197d3d17f94_75 20170630 ∧ check_8197d3d17f94_75 20170701 := by
  unfold check_8197d3d17f94_75 reached
  decide

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第四十二条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_076c07539ec0_42 := reached 20230101
theorem rule_076c07539ec0_42 (d : Nat) (h : check_076c07539ec0_42 d) (later : Nat) (le : d ≤ later) :
    check_076c07539ec0_42 later := reached_later h le
example : ¬ check_076c07539ec0_42 20221231 ∧ check_076c07539ec0_42 20230101 := by
  unfold check_076c07539ec0_42 reached
  decide

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文节选
第二十七条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3577e14b683f_27 := reached 20221001
theorem rule_3577e14b683f_27 (d : Nat) (h : check_3577e14b683f_27 d) (later : Nat) (le : d ≤ later) :
    check_3577e14b683f_27 later := reached_later h le
example : ¬ check_3577e14b683f_27 20220930 ∧ check_3577e14b683f_27 20221001 := by
  unfold check_3577e14b683f_27 reached
  decide

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文节选
第十八条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4025a4eb01d_18 := reached 20200901
theorem rule_e4025a4eb01d_18 (d : Nat) (h : check_e4025a4eb01d_18 d) (later : Nat) (le : d ≤ later) :
    check_e4025a4eb01d_18 later := reached_later h le
example : ¬ check_e4025a4eb01d_18 20200831 ∧ check_e4025a4eb01d_18 20200901 := by
  unfold check_e4025a4eb01d_18 reached
  decide

end LocalLaw.Supplement
