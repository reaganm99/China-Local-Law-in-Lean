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

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第二十九条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7695cffe7983_29 := reached 20251001
theorem rule_7695cffe7983_29 (d : Nat) (h : check_7695cffe7983_29 d) (later : Nat) (le : d ≤ later) :
    check_7695cffe7983_29 later := reached_later h le
example : ¬ check_7695cffe7983_29 20250930 ∧ check_7695cffe7983_29 20251001 := by
  unfold check_7695cffe7983_29 reached
  decide

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第二十九条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dbaa281283b3_29 := reached 20190501
theorem rule_dbaa281283b3_29 (d : Nat) (h : check_dbaa281283b3_29 d) (later : Nat) (le : d ≤ later) :
    check_dbaa281283b3_29 later := reached_later h le
example : ¬ check_dbaa281283b3_29 20190430 ∧ check_dbaa281283b3_29 20190501 := by
  unfold check_dbaa281283b3_29 reached
  decide

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第六十二条（节选）　本条例自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5839faa4836e_62 := reached 20170901
theorem rule_5839faa4836e_62 (d : Nat) (h : check_5839faa4836e_62 d) (later : Nat) (le : d ≤ later) :
    check_5839faa4836e_62 later := reached_later h le
example : ¬ check_5839faa4836e_62 20170831 ∧ check_5839faa4836e_62 20170901 := by
  unfold check_5839faa4836e_62 reached
  decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第五十一条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c9df224107f8_51 := reached 20180701
theorem rule_c9df224107f8_51 (d : Nat) (h : check_c9df224107f8_51 d) (later : Nat) (le : d ≤ later) :
    check_c9df224107f8_51 later := reached_later h le
example : ¬ check_c9df224107f8_51 20180630 ∧ check_c9df224107f8_51 20180701 := by
  unfold check_c9df224107f8_51 reached
  decide

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文节选
第二十四条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2c08dbbbb647_24 := reached 20250101
theorem rule_2c08dbbbb647_24 (d : Nat) (h : check_2c08dbbbb647_24 d) (later : Nat) (le : d ≤ later) :
    check_2c08dbbbb647_24 later := reached_later h le
example : ¬ check_2c08dbbbb647_24 20241231 ∧ check_2c08dbbbb647_24 20250101 := by
  unfold check_2c08dbbbb647_24 reached
  decide

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第五十三条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_815670e9a2aa_53 := reached 20161201
theorem rule_815670e9a2aa_53 (d : Nat) (h : check_815670e9a2aa_53 d) (later : Nat) (le : d ≤ later) :
    check_815670e9a2aa_53 later := reached_later h le
example : ¬ check_815670e9a2aa_53 20161130 ∧ check_815670e9a2aa_53 20161201 := by
  unfold check_815670e9a2aa_53 reached
  decide

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第三十一条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b57c8a14ed80_31 := reached 20210301
theorem rule_b57c8a14ed80_31 (d : Nat) (h : check_b57c8a14ed80_31 d) (later : Nat) (le : d ≤ later) :
    check_b57c8a14ed80_31 later := reached_later h le
example : ¬ check_b57c8a14ed80_31 20210228 ∧ check_b57c8a14ed80_31 20210301 := by
  unfold check_b57c8a14ed80_31 reached
  decide

end LocalLaw.Supplement
