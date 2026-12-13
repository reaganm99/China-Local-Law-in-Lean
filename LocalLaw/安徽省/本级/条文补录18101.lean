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

/- 《安徽省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dce578ea3239
原文节选
第二十六条（节选）　本守则自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_31e115af7719_26 := reached 20230701
theorem rule_31e115af7719_26 (d : Nat) (h : check_31e115af7719_26 d) (later : Nat) (le : d ≤ later) :
    check_31e115af7719_26 later := reached_later h le
example : ¬ check_31e115af7719_26 20230630 ∧ check_31e115af7719_26 20230701 := by
  unfold check_31e115af7719_26 reached
  decide

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第五十九条（节选）　本实施细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8238333422ae_59 (published day : Nat) := reached published day
theorem rule_8238333422ae_59 (published d later : Nat) (h : check_8238333422ae_59 published d) (le : d ≤ later) :
    check_8238333422ae_59 published later := reached_later h le
example : ¬ check_8238333422ae_59 20240229 20240228 := by
  unfold check_8238333422ae_59 reached
  decide
example : check_8238333422ae_59 20240229 20240229 ∧ check_8238333422ae_59 20240229 20240301 := by
  unfold check_8238333422ae_59 reached
  decide

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第三十三条（节选）　本条例自一九九六年九月一日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65c0a827f5db_33 := reached 19960901
theorem rule_65c0a827f5db_33 (d : Nat) (h : check_65c0a827f5db_33 d) (later : Nat) (le : d ≤ later) :
    check_65c0a827f5db_33 later := reached_later h le
example : ¬ check_65c0a827f5db_33 19960831 ∧ check_65c0a827f5db_33 19960901 := by
  unfold check_65c0a827f5db_33 reached
  decide

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第二十六条（节选）　本办法自2021年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c36008aaeb7_26 := reached 20211201
theorem rule_5c36008aaeb7_26 (d : Nat) (h : check_5c36008aaeb7_26 d) (later : Nat) (le : d ≤ later) :
    check_5c36008aaeb7_26 later := reached_later h le
example : ¬ check_5c36008aaeb7_26 20211130 ∧ check_5c36008aaeb7_26 20211201 := by
  unfold check_5c36008aaeb7_26 reached
  decide

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第二十八条（节选）　本条例自一九九六年一月一日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ddacd40fa304_28 := reached 19960101
theorem rule_ddacd40fa304_28 (d : Nat) (h : check_ddacd40fa304_28 d) (later : Nat) (le : d ≤ later) :
    check_ddacd40fa304_28 later := reached_later h le
example : ¬ check_ddacd40fa304_28 19951231 ∧ check_ddacd40fa304_28 19960101 := by
  unfold check_ddacd40fa304_28 reached
  decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第五十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60c97001bf12_55 := reached 20180101
theorem rule_60c97001bf12_55 (d : Nat) (h : check_60c97001bf12_55 d) (later : Nat) (le : d ≤ later) :
    check_60c97001bf12_55 later := reached_later h le
example : ¬ check_60c97001bf12_55 20171231 ∧ check_60c97001bf12_55 20180101 := by
  unfold check_60c97001bf12_55 reached
  decide

end LocalLaw.Supplement
