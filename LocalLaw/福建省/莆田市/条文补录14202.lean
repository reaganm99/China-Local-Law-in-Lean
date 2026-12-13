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

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第四十九条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e06f906e2bcf_49 := reached 20190101
theorem rule_e06f906e2bcf_49 (d : Nat) (h : check_e06f906e2bcf_49 d) (later : Nat) (le : d ≤ later) :
    check_e06f906e2bcf_49 later := reached_later h le
example : ¬ check_e06f906e2bcf_49 20181231 ∧ check_e06f906e2bcf_49 20190101 := by
  unfold check_e06f906e2bcf_49 reached
  decide

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第六十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2653133ec44d_65 (published day : Nat) := reached published day
theorem rule_2653133ec44d_65 (published d later : Nat) (h : check_2653133ec44d_65 published d) (le : d ≤ later) :
    check_2653133ec44d_65 published later := reached_later h le
example : ¬ check_2653133ec44d_65 20240229 20240228 := by
  unfold check_2653133ec44d_65 reached
  decide
example : check_2653133ec44d_65 20240229 20240229 ∧ check_2653133ec44d_65 20240229 20240301 := by
  unfold check_2653133ec44d_65 reached
  decide

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第四十六条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eed03bb2e2ef_46 := reached 20200501
theorem rule_eed03bb2e2ef_46 (d : Nat) (h : check_eed03bb2e2ef_46 d) (later : Nat) (le : d ≤ later) :
    check_eed03bb2e2ef_46 later := reached_later h le
example : ¬ check_eed03bb2e2ef_46 20200430 ∧ check_eed03bb2e2ef_46 20200501 := by
  unfold check_eed03bb2e2ef_46 reached
  decide

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文节选
第二十二条（节选）　本条例自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af721c0a1854_22 := reached 20260501
theorem rule_af721c0a1854_22 (d : Nat) (h : check_af721c0a1854_22 d) (later : Nat) (le : d ≤ later) :
    check_af721c0a1854_22 later := reached_later h le
example : ¬ check_af721c0a1854_22 20260430 ∧ check_af721c0a1854_22 20260501 := by
  unfold check_af721c0a1854_22 reached
  decide

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第三十六条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11ff289ebeb2_36 := reached 20230101
theorem rule_11ff289ebeb2_36 (d : Nat) (h : check_11ff289ebeb2_36 d) (later : Nat) (le : d ≤ later) :
    check_11ff289ebeb2_36 later := reached_later h le
example : ¬ check_11ff289ebeb2_36 20221231 ∧ check_11ff289ebeb2_36 20230101 := by
  unfold check_11ff289ebeb2_36 reached
  decide

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第三十三条（节选）　本条例自2021年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4e72af1d765_33 := reached 20210601
theorem rule_d4e72af1d765_33 (d : Nat) (h : check_d4e72af1d765_33 d) (later : Nat) (le : d ≤ later) :
    check_d4e72af1d765_33 later := reached_later h le
example : ¬ check_d4e72af1d765_33 20210531 ∧ check_d4e72af1d765_33 20210601 := by
  unfold check_d4e72af1d765_33 reached
  decide

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第五十三条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cbbd90c03a4a_53 := reached 20210101
theorem rule_cbbd90c03a4a_53 (d : Nat) (h : check_cbbd90c03a4a_53 d) (later : Nat) (le : d ≤ later) :
    check_cbbd90c03a4a_53 later := reached_later h le
example : ¬ check_cbbd90c03a4a_53 20201231 ∧ check_cbbd90c03a4a_53 20210101 := by
  unfold check_cbbd90c03a4a_53 reached
  decide

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文节选
第二十条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_684c6c0030a3_20 := reached 20250101
theorem rule_684c6c0030a3_20 (d : Nat) (h : check_684c6c0030a3_20 d) (later : Nat) (le : d ≤ later) :
    check_684c6c0030a3_20 later := reached_later h le
example : ¬ check_684c6c0030a3_20 20241231 ∧ check_684c6c0030a3_20 20250101 := by
  unfold check_684c6c0030a3_20 reached
  decide

end LocalLaw.Supplement
