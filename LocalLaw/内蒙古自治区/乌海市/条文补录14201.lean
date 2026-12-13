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

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第七十一条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41f2a22450c3_71 := reached 20160701
theorem rule_41f2a22450c3_71 (d : Nat) (h : check_41f2a22450c3_71 d) (later : Nat) (le : d ≤ later) :
    check_41f2a22450c3_71 later := reached_later h le
example : ¬ check_41f2a22450c3_71 20160630 ∧ check_41f2a22450c3_71 20160701 := by
  unfold check_41f2a22450c3_71 reached
  decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第四十九条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c3302dcfc62a_49 := reached 20220701
theorem rule_c3302dcfc62a_49 (d : Nat) (h : check_c3302dcfc62a_49 d) (later : Nat) (le : d ≤ later) :
    check_c3302dcfc62a_49 later := reached_later h le
example : ¬ check_c3302dcfc62a_49 20220630 ∧ check_c3302dcfc62a_49 20220701 := by
  unfold check_c3302dcfc62a_49 reached
  decide

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第三十一条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_219fd1f3191a_31 := reached 20210101
theorem rule_219fd1f3191a_31 (d : Nat) (h : check_219fd1f3191a_31 d) (later : Nat) (le : d ≤ later) :
    check_219fd1f3191a_31 later := reached_later h le
example : ¬ check_219fd1f3191a_31 20201231 ∧ check_219fd1f3191a_31 20210101 := by
  unfold check_219fd1f3191a_31 reached
  decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第四十六条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_86381279d0c8_46 := reached 20200101
theorem rule_86381279d0c8_46 (d : Nat) (h : check_86381279d0c8_46 d) (later : Nat) (le : d ≤ later) :
    check_86381279d0c8_46 later := reached_later h le
example : ¬ check_86381279d0c8_46 20191231 ∧ check_86381279d0c8_46 20200101 := by
  unfold check_86381279d0c8_46 reached
  decide

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第三十三条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f521d3dd0251_33 := reached 20230701
theorem rule_f521d3dd0251_33 (d : Nat) (h : check_f521d3dd0251_33 d) (later : Nat) (le : d ≤ later) :
    check_f521d3dd0251_33 later := reached_later h le
example : ¬ check_f521d3dd0251_33 20230630 ∧ check_f521d3dd0251_33 20230701 := by
  unfold check_f521d3dd0251_33 reached
  decide

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第四十一条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_57ba10c74ad3_41 := reached 20220701
theorem rule_57ba10c74ad3_41 (d : Nat) (h : check_57ba10c74ad3_41 d) (later : Nat) (le : d ≤ later) :
    check_57ba10c74ad3_41 later := reached_later h le
example : ¬ check_57ba10c74ad3_41 20220630 ∧ check_57ba10c74ad3_41 20220701 := by
  unfold check_57ba10c74ad3_41 reached
  decide

end LocalLaw.Supplement
