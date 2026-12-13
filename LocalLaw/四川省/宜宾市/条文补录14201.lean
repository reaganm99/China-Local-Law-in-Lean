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

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第七十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6debdb6cee23_75 (published day : Nat) := reached published day
theorem rule_6debdb6cee23_75 (published d later : Nat) (h : check_6debdb6cee23_75 published d) (le : d ≤ later) :
    check_6debdb6cee23_75 published later := reached_later h le
example : ¬ check_6debdb6cee23_75 20240229 20240228 := by
  unfold check_6debdb6cee23_75 reached
  decide
example : check_6debdb6cee23_75 20240229 20240229 ∧ check_6debdb6cee23_75 20240229 20240301 := by
  unfold check_6debdb6cee23_75 reached
  decide

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第五十一条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4f1c5c264b9_51 := reached 20220101
theorem rule_b4f1c5c264b9_51 (d : Nat) (h : check_b4f1c5c264b9_51 d) (later : Nat) (le : d ≤ later) :
    check_b4f1c5c264b9_51 later := reached_later h le
example : ¬ check_b4f1c5c264b9_51 20211231 ∧ check_b4f1c5c264b9_51 20220101 := by
  unfold check_b4f1c5c264b9_51 reached
  decide

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第五十六条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e0cae0666fa_56 := reached 20231001
theorem rule_3e0cae0666fa_56 (d : Nat) (h : check_3e0cae0666fa_56 d) (later : Nat) (le : d ≤ later) :
    check_3e0cae0666fa_56 later := reached_later h le
example : ¬ check_3e0cae0666fa_56 20230930 ∧ check_3e0cae0666fa_56 20231001 := by
  unfold check_3e0cae0666fa_56 reached
  decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第五十条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5791222809b9_50 := reached 20181001
theorem rule_5791222809b9_50 (d : Nat) (h : check_5791222809b9_50 d) (later : Nat) (le : d ≤ later) :
    check_5791222809b9_50 later := reached_later h le
example : ¬ check_5791222809b9_50 20180930 ∧ check_5791222809b9_50 20181001 := by
  unfold check_5791222809b9_50 reached
  decide

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第四十六条（节选）　本条例自2021年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d25f127fa427_46 := reached 20210601
theorem rule_d25f127fa427_46 (d : Nat) (h : check_d25f127fa427_46 d) (later : Nat) (le : d ≤ later) :
    check_d25f127fa427_46 later := reached_later h le
example : ¬ check_d25f127fa427_46 20210531 ∧ check_d25f127fa427_46 20210601 := by
  unfold check_d25f127fa427_46 reached
  decide

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第三十八条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_17c773133541_38 := reached 20180101
theorem rule_17c773133541_38 (d : Nat) (h : check_17c773133541_38 d) (later : Nat) (le : d ≤ later) :
    check_17c773133541_38 later := reached_later h le
example : ¬ check_17c773133541_38 20171231 ∧ check_17c773133541_38 20180101 := by
  unfold check_17c773133541_38 reached
  decide

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第五十条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f07a1a038f03_50 := reached 20230301
theorem rule_f07a1a038f03_50 (d : Nat) (h : check_f07a1a038f03_50 d) (later : Nat) (le : d ≤ later) :
    check_f07a1a038f03_50 later := reached_later h le
example : ¬ check_f07a1a038f03_50 20230228 ∧ check_f07a1a038f03_50 20230301 := by
  unfold check_f07a1a038f03_50 reached
  decide

end LocalLaw.Supplement
