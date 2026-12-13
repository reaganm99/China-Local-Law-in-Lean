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

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第六十二条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b10c271d7b12_62 := reached 20180101
theorem rule_b10c271d7b12_62 (d : Nat) (h : check_b10c271d7b12_62 d) (later : Nat) (le : d ≤ later) :
    check_b10c271d7b12_62 later := reached_later h le
example : ¬ check_b10c271d7b12_62 20171231 ∧ check_b10c271d7b12_62 20180101 := by
  unfold check_b10c271d7b12_62 reached
  decide

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第四十三条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c1199979800_43 := reached 20240501
theorem rule_7c1199979800_43 (d : Nat) (h : check_7c1199979800_43 d) (later : Nat) (le : d ≤ later) :
    check_7c1199979800_43 later := reached_later h le
example : ¬ check_7c1199979800_43 20240430 ∧ check_7c1199979800_43 20240501 := by
  unfold check_7c1199979800_43 reached
  decide

/- 《漯河市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66
原文节选
第十五条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d1ab598c05ba_15 := reached 20200101
theorem rule_d1ab598c05ba_15 (d : Nat) (h : check_d1ab598c05ba_15 d) (later : Nat) (le : d ≤ later) :
    check_d1ab598c05ba_15 later := reached_later h le
example : ¬ check_d1ab598c05ba_15 20191231 ∧ check_d1ab598c05ba_15 20200101 := by
  unfold check_d1ab598c05ba_15 reached
  decide

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第二十八条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d63706766b0d_28 := reached 20211001
theorem rule_d63706766b0d_28 (d : Nat) (h : check_d63706766b0d_28 d) (later : Nat) (le : d ≤ later) :
    check_d63706766b0d_28 later := reached_later h le
example : ¬ check_d63706766b0d_28 20210930 ∧ check_d63706766b0d_28 20211001 := by
  unfold check_d63706766b0d_28 reached
  decide

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第四十一条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dca7a61bd553_41 := reached 20221201
theorem rule_dca7a61bd553_41 (d : Nat) (h : check_dca7a61bd553_41 d) (later : Nat) (le : d ≤ later) :
    check_dca7a61bd553_41 later := reached_later h le
example : ¬ check_dca7a61bd553_41 20221130 ∧ check_dca7a61bd553_41 20221201 := by
  unfold check_dca7a61bd553_41 reached
  decide

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文节选
第二十三条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3f0334e0b49b_23 := reached 20250101
theorem rule_3f0334e0b49b_23 (d : Nat) (h : check_3f0334e0b49b_23 d) (later : Nat) (le : d ≤ later) :
    check_3f0334e0b49b_23 later := reached_later h le
example : ¬ check_3f0334e0b49b_23 20241231 ∧ check_3f0334e0b49b_23 20250101 := by
  unfold check_3f0334e0b49b_23 reached
  decide

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第二十条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eef22d6a95b2_20 := reached 20220301
theorem rule_eef22d6a95b2_20 (d : Nat) (h : check_eef22d6a95b2_20 d) (later : Nat) (le : d ≤ later) :
    check_eef22d6a95b2_20 later := reached_later h le
example : ¬ check_eef22d6a95b2_20 20220228 ∧ check_eef22d6a95b2_20 20220301 := by
  unfold check_eef22d6a95b2_20 reached
  decide

end LocalLaw.Supplement
