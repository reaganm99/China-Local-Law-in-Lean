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

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第四十六条（节选）　本条例自2017年3月10日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1083206f7556_46 := reached 20170310
theorem rule_1083206f7556_46 (d : Nat) (h : check_1083206f7556_46 d) (later : Nat) (le : d ≤ later) :
    check_1083206f7556_46 later := reached_later h le
example : ¬ check_1083206f7556_46 20170309 ∧ check_1083206f7556_46 20170310 := by
  unfold check_1083206f7556_46 reached
  decide

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第四十六条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad3f4c51018f_46 := reached 20250301
theorem rule_ad3f4c51018f_46 (d : Nat) (h : check_ad3f4c51018f_46 d) (later : Nat) (le : d ≤ later) :
    check_ad3f4c51018f_46 later := reached_later h le
example : ¬ check_ad3f4c51018f_46 20250228 ∧ check_ad3f4c51018f_46 20250301 := by
  unfold check_ad3f4c51018f_46 reached
  decide

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第六十八条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2171a2ca3155_68 := reached 20170501
theorem rule_2171a2ca3155_68 (d : Nat) (h : check_2171a2ca3155_68 d) (later : Nat) (le : d ≤ later) :
    check_2171a2ca3155_68 later := reached_later h le
example : ¬ check_2171a2ca3155_68 20170430 ∧ check_2171a2ca3155_68 20170501 := by
  unfold check_2171a2ca3155_68 reached
  decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第五十二条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_207f9aafe634_52 := reached 20180101
theorem rule_207f9aafe634_52 (d : Nat) (h : check_207f9aafe634_52 d) (later : Nat) (le : d ≤ later) :
    check_207f9aafe634_52 later := reached_later h le
example : ¬ check_207f9aafe634_52 20171231 ∧ check_207f9aafe634_52 20180101 := by
  unfold check_207f9aafe634_52 reached
  decide

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第四十七条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dbc64dfbe1ad_47 := reached 20220501
theorem rule_dbc64dfbe1ad_47 (d : Nat) (h : check_dbc64dfbe1ad_47 d) (later : Nat) (le : d ≤ later) :
    check_dbc64dfbe1ad_47 later := reached_later h le
example : ¬ check_dbc64dfbe1ad_47 20220430 ∧ check_dbc64dfbe1ad_47 20220501 := by
  unfold check_dbc64dfbe1ad_47 reached
  decide

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第五十八条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a155eacb85eb_58 := reached 20210101
theorem rule_a155eacb85eb_58 (d : Nat) (h : check_a155eacb85eb_58 d) (later : Nat) (le : d ≤ later) :
    check_a155eacb85eb_58 later := reached_later h le
example : ¬ check_a155eacb85eb_58 20201231 ∧ check_a155eacb85eb_58 20210101 := by
  unfold check_a155eacb85eb_58 reached
  decide

end LocalLaw.Supplement
