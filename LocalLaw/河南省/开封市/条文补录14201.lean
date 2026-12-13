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

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第四十八条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fdace2a45291_48 := reached 20210101
theorem rule_fdace2a45291_48 (d : Nat) (h : check_fdace2a45291_48 d) (later : Nat) (le : d ≤ later) :
    check_fdace2a45291_48 later := reached_later h le
example : ¬ check_fdace2a45291_48 20201231 ∧ check_fdace2a45291_48 20210101 := by
  unfold check_fdace2a45291_48 reached
  decide

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第三十八条（节选）　本条例自2022年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d65569935e14_38 := reached 20220201
theorem rule_d65569935e14_38 (d : Nat) (h : check_d65569935e14_38 d) (later : Nat) (le : d ≤ later) :
    check_d65569935e14_38 later := reached_later h le
example : ¬ check_d65569935e14_38 20220131 ∧ check_d65569935e14_38 20220201 := by
  unfold check_d65569935e14_38 reached
  decide

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第四十二条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c5f62fb3172_42 := reached 20161001
theorem rule_9c5f62fb3172_42 (d : Nat) (h : check_9c5f62fb3172_42 d) (later : Nat) (le : d ≤ later) :
    check_9c5f62fb3172_42 later := reached_later h le
example : ¬ check_9c5f62fb3172_42 20160930 ∧ check_9c5f62fb3172_42 20161001 := by
  unfold check_9c5f62fb3172_42 reached
  decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第四十八条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_025ff1eca78b_48 := reached 20180101
theorem rule_025ff1eca78b_48 (d : Nat) (h : check_025ff1eca78b_48 d) (later : Nat) (le : d ≤ later) :
    check_025ff1eca78b_48 later := reached_later h le
example : ¬ check_025ff1eca78b_48 20171231 ∧ check_025ff1eca78b_48 20180101 := by
  unfold check_025ff1eca78b_48 reached
  decide

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第四十条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf13622f74fc_40 := reached 20170701
theorem rule_bf13622f74fc_40 (d : Nat) (h : check_bf13622f74fc_40 d) (later : Nat) (le : d ≤ later) :
    check_bf13622f74fc_40 later := reached_later h le
example : ¬ check_bf13622f74fc_40 20170630 ∧ check_bf13622f74fc_40 20170701 := by
  unfold check_bf13622f74fc_40 reached
  decide

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第四十六条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c89daa6b24a1_46 := reached 20200301
theorem rule_c89daa6b24a1_46 (d : Nat) (h : check_c89daa6b24a1_46 d) (later : Nat) (le : d ≤ later) :
    check_c89daa6b24a1_46 later := reached_later h le
example : ¬ check_c89daa6b24a1_46 20200229 ∧ check_c89daa6b24a1_46 20200301 := by
  unfold check_c89daa6b24a1_46 reached
  decide

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第四十九条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8defeea56dd_49 := reached 20211001
theorem rule_f8defeea56dd_49 (d : Nat) (h : check_f8defeea56dd_49 d) (later : Nat) (le : d ≤ later) :
    check_f8defeea56dd_49 later := reached_later h le
example : ¬ check_f8defeea56dd_49 20210930 ∧ check_f8defeea56dd_49 20211001 := by
  unfold check_f8defeea56dd_49 reached
  decide

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第五十条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f66a9407ccef_50 := reached 20250301
theorem rule_f66a9407ccef_50 (d : Nat) (h : check_f66a9407ccef_50 d) (later : Nat) (le : d ≤ later) :
    check_f66a9407ccef_50 later := reached_later h le
example : ¬ check_f66a9407ccef_50 20250228 ∧ check_f66a9407ccef_50 20250301 := by
  unfold check_f66a9407ccef_50 reached
  decide

end LocalLaw.Supplement
