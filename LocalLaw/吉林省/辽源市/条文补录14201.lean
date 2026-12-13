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

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第四十二条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d12b3eb342e_42 := reached 20191101
theorem rule_3d12b3eb342e_42 (d : Nat) (h : check_3d12b3eb342e_42 d) (later : Nat) (le : d ≤ later) :
    check_3d12b3eb342e_42 later := reached_later h le
example : ¬ check_3d12b3eb342e_42 20191031 ∧ check_3d12b3eb342e_42 20191101 := by
  unfold check_3d12b3eb342e_42 reached
  decide

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第三十八条（节选）　本条例自2021年7月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b3804afb5945_38 := reached 20210701
theorem rule_b3804afb5945_38 (d : Nat) (h : check_b3804afb5945_38 d) (later : Nat) (le : d ≤ later) :
    check_b3804afb5945_38 later := reached_later h le
example : ¬ check_b3804afb5945_38 20210630 ∧ check_b3804afb5945_38 20210701 := by
  unfold check_b3804afb5945_38 reached
  decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第七十条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8899824e13c3_70 := reached 20200501
theorem rule_8899824e13c3_70 (d : Nat) (h : check_8899824e13c3_70 d) (later : Nat) (le : d ≤ later) :
    check_8899824e13c3_70 later := reached_later h le
example : ¬ check_8899824e13c3_70 20200430 ∧ check_8899824e13c3_70 20200501 := by
  unfold check_8899824e13c3_70 reached
  decide

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第三十一条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b2583f55ed4_31 := reached 20260101
theorem rule_1b2583f55ed4_31 (d : Nat) (h : check_1b2583f55ed4_31 d) (later : Nat) (le : d ≤ later) :
    check_1b2583f55ed4_31 later := reached_later h le
example : ¬ check_1b2583f55ed4_31 20251231 ∧ check_1b2583f55ed4_31 20260101 := by
  unfold check_1b2583f55ed4_31 reached
  decide

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第二十三条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bb748823ec89_23 := reached 20230601
theorem rule_bb748823ec89_23 (d : Nat) (h : check_bb748823ec89_23 d) (later : Nat) (le : d ≤ later) :
    check_bb748823ec89_23 later := reached_later h le
example : ¬ check_bb748823ec89_23 20230531 ∧ check_bb748823ec89_23 20230601 := by
  unfold check_bb748823ec89_23 reached
  decide

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第三十八条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4bd7faafca9d_38 := reached 20210101
theorem rule_4bd7faafca9d_38 (d : Nat) (h : check_4bd7faafca9d_38 d) (later : Nat) (le : d ≤ later) :
    check_4bd7faafca9d_38 later := reached_later h le
example : ¬ check_4bd7faafca9d_38 20201231 ∧ check_4bd7faafca9d_38 20210101 := by
  unfold check_4bd7faafca9d_38 reached
  decide

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第四十九条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84ac870ae1df_49 := reached 20170101
theorem rule_84ac870ae1df_49 (d : Nat) (h : check_84ac870ae1df_49 d) (later : Nat) (le : d ≤ later) :
    check_84ac870ae1df_49 later := reached_later h le
example : ¬ check_84ac870ae1df_49 20161231 ∧ check_84ac870ae1df_49 20170101 := by
  unfold check_84ac870ae1df_49 reached
  decide

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第四十六条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_70e8aa592c56_46 := reached 20221001
theorem rule_70e8aa592c56_46 (d : Nat) (h : check_70e8aa592c56_46 d) (later : Nat) (le : d ≤ later) :
    check_70e8aa592c56_46 later := reached_later h le
example : ¬ check_70e8aa592c56_46 20220930 ∧ check_70e8aa592c56_46 20221001 := by
  unfold check_70e8aa592c56_46 reached
  decide

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第二十四条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e7102f40bf4_24 := reached 20201001
theorem rule_5e7102f40bf4_24 (d : Nat) (h : check_5e7102f40bf4_24 d) (later : Nat) (le : d ≤ later) :
    check_5e7102f40bf4_24 later := reached_later h le
example : ¬ check_5e7102f40bf4_24 20200930 ∧ check_5e7102f40bf4_24 20201001 := by
  unfold check_5e7102f40bf4_24 reached
  decide

end LocalLaw.Supplement
