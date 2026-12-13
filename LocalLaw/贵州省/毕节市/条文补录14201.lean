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

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第三十三条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a2992bc77491_33 := reached 20220901
theorem rule_a2992bc77491_33 (d : Nat) (h : check_a2992bc77491_33 d) (later : Nat) (le : d ≤ later) :
    check_a2992bc77491_33 later := reached_later h le
example : ¬ check_a2992bc77491_33 20220831 ∧ check_a2992bc77491_33 20220901 := by
  unfold check_a2992bc77491_33 reached
  decide

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第六十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_637dda4ef60e_66 (published day : Nat) := reached published day
theorem rule_637dda4ef60e_66 (published d later : Nat) (h : check_637dda4ef60e_66 published d) (le : d ≤ later) :
    check_637dda4ef60e_66 published later := reached_later h le
example : ¬ check_637dda4ef60e_66 20240229 20240228 := by
  unfold check_637dda4ef60e_66 reached
  decide
example : check_637dda4ef60e_66 20240229 20240229 ∧ check_637dda4ef60e_66 20240229 20240301 := by
  unfold check_637dda4ef60e_66 reached
  decide

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第四十条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ffff0f50957_40 := reached 20201001
theorem rule_5ffff0f50957_40 (d : Nat) (h : check_5ffff0f50957_40 d) (later : Nat) (le : d ≤ later) :
    check_5ffff0f50957_40 later := reached_later h le
example : ¬ check_5ffff0f50957_40 20200930 ∧ check_5ffff0f50957_40 20201001 := by
  unfold check_5ffff0f50957_40 reached
  decide

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第四十一条（节选）　本条例自2020年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ce9f09745cc_41 := reached 20200101
theorem rule_3ce9f09745cc_41 (d : Nat) (h : check_3ce9f09745cc_41 d) (later : Nat) (le : d ≤ later) :
    check_3ce9f09745cc_41 later := reached_later h le
example : ¬ check_3ce9f09745cc_41 20191231 ∧ check_3ce9f09745cc_41 20200101 := by
  unfold check_3ce9f09745cc_41 reached
  decide

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第三十四条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf28c853c3ef_34 := reached 20230301
theorem rule_cf28c853c3ef_34 (d : Nat) (h : check_cf28c853c3ef_34 d) (later : Nat) (le : d ≤ later) :
    check_cf28c853c3ef_34 later := reached_later h le
example : ¬ check_cf28c853c3ef_34 20230228 ∧ check_cf28c853c3ef_34 20230301 := by
  unfold check_cf28c853c3ef_34 reached
  decide

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文节选
第二十三条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7b60aeb3e06_23 := reached 20231001
theorem rule_b7b60aeb3e06_23 (d : Nat) (h : check_b7b60aeb3e06_23 d) (later : Nat) (le : d ≤ later) :
    check_b7b60aeb3e06_23 later := reached_later h le
example : ¬ check_b7b60aeb3e06_23 20230930 ∧ check_b7b60aeb3e06_23 20231001 := by
  unfold check_b7b60aeb3e06_23 reached
  decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第五十七条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c65d18a93cf7_57 := reached 20170701
theorem rule_c65d18a93cf7_57 (d : Nat) (h : check_c65d18a93cf7_57 d) (later : Nat) (le : d ≤ later) :
    check_c65d18a93cf7_57 later := reached_later h le
example : ¬ check_c65d18a93cf7_57 20170630 ∧ check_c65d18a93cf7_57 20170701 := by
  unfold check_c65d18a93cf7_57 reached
  decide

end LocalLaw.Supplement
