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

/- 《六盘水市六枝河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d
原文节选
第二十六条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e150380bf383_26 := reached 20240101
theorem rule_e150380bf383_26 (d : Nat) (h : check_e150380bf383_26 d) (later : Nat) (le : d ≤ later) :
    check_e150380bf383_26 later := reached_later h le
example : ¬ check_e150380bf383_26 20231231 ∧ check_e150380bf383_26 20240101 := by
  unfold check_e150380bf383_26 reached
  decide

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第六十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d653614b330a_66 (published day : Nat) := reached published day
theorem rule_d653614b330a_66 (published d later : Nat) (h : check_d653614b330a_66 published d) (le : d ≤ later) :
    check_d653614b330a_66 published later := reached_later h le
example : ¬ check_d653614b330a_66 20240229 20240228 := by
  unfold check_d653614b330a_66 reached
  decide
example : check_d653614b330a_66 20240229 20240229 ∧ check_d653614b330a_66 20240229 20240301 := by
  unfold check_d653614b330a_66 reached
  decide

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第二十三条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32e302150251_23 := reached 20210101
theorem rule_32e302150251_23 (d : Nat) (h : check_32e302150251_23 d) (later : Nat) (le : d ≤ later) :
    check_32e302150251_23 later := reached_later h le
example : ¬ check_32e302150251_23 20201231 ∧ check_32e302150251_23 20210101 := by
  unfold check_32e302150251_23 reached
  decide

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第四十五条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39885dfe01e3_45 := reached 20170601
theorem rule_39885dfe01e3_45 (d : Nat) (h : check_39885dfe01e3_45 d) (later : Nat) (le : d ≤ later) :
    check_39885dfe01e3_45 later := reached_later h le
example : ¬ check_39885dfe01e3_45 20170531 ∧ check_39885dfe01e3_45 20170601 := by
  unfold check_39885dfe01e3_45 reached
  decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第三十九条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_057b76f6d51c_39 := reached 20210501
theorem rule_057b76f6d51c_39 (d : Nat) (h : check_057b76f6d51c_39 d) (later : Nat) (le : d ≤ later) :
    check_057b76f6d51c_39 later := reached_later h le
example : ¬ check_057b76f6d51c_39 20210430 ∧ check_057b76f6d51c_39 20210501 := by
  unfold check_057b76f6d51c_39 reached
  decide

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第二十九条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d6174c76a2a0_29 := reached 20230301
theorem rule_d6174c76a2a0_29 (d : Nat) (h : check_d6174c76a2a0_29 d) (later : Nat) (le : d ≤ later) :
    check_d6174c76a2a0_29 later := reached_later h le
example : ¬ check_d6174c76a2a0_29 20230228 ∧ check_d6174c76a2a0_29 20230301 := by
  unfold check_d6174c76a2a0_29 reached
  decide

end LocalLaw.Supplement
