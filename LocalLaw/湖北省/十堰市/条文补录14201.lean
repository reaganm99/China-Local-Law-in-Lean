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

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第五十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e85621a53e60_57 (published day : Nat) := reached published day
theorem rule_e85621a53e60_57 (published d later : Nat) (h : check_e85621a53e60_57 published d) (le : d ≤ later) :
    check_e85621a53e60_57 published later := reached_later h le
example : ¬ check_e85621a53e60_57 20240229 20240228 := by
  unfold check_e85621a53e60_57 reached
  decide
example : check_e85621a53e60_57 20240229 20240229 ∧ check_e85621a53e60_57 20240229 20240301 := by
  unfold check_e85621a53e60_57 reached
  decide

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第三十条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3641c42cccde_30 := reached 20210301
theorem rule_3641c42cccde_30 (d : Nat) (h : check_3641c42cccde_30 d) (later : Nat) (le : d ≤ later) :
    check_3641c42cccde_30 later := reached_later h le
example : ¬ check_3641c42cccde_30 20210228 ∧ check_3641c42cccde_30 20210301 := by
  unfold check_3641c42cccde_30 reached
  decide

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第四十四条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc817380cd62_44 := reached 20190301
theorem rule_cc817380cd62_44 (d : Nat) (h : check_cc817380cd62_44 d) (later : Nat) (le : d ≤ later) :
    check_cc817380cd62_44 later := reached_later h le
example : ¬ check_cc817380cd62_44 20190228 ∧ check_cc817380cd62_44 20190301 := by
  unfold check_cc817380cd62_44 reached
  decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第四十二条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ac9a2dbc9d8_42 := reached 20200101
theorem rule_9ac9a2dbc9d8_42 (d : Nat) (h : check_9ac9a2dbc9d8_42 d) (later : Nat) (le : d ≤ later) :
    check_9ac9a2dbc9d8_42 later := reached_later h le
example : ¬ check_9ac9a2dbc9d8_42 20191231 ∧ check_9ac9a2dbc9d8_42 20200101 := by
  unfold check_9ac9a2dbc9d8_42 reached
  decide

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第二十四条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0528f446874_24 := reached 20220301
theorem rule_b0528f446874_24 (d : Nat) (h : check_b0528f446874_24 d) (later : Nat) (le : d ≤ later) :
    check_b0528f446874_24 later := reached_later h le
example : ¬ check_b0528f446874_24 20220228 ∧ check_b0528f446874_24 20220301 := by
  unfold check_b0528f446874_24 reached
  decide

end LocalLaw.Supplement
