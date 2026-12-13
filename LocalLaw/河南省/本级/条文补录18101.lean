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

/- 《河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ffe8e4f7143e
原文节选
第十五条（节选）　本办法自通过之日起施行。
由调用者提供原文所指的通过之日，不以题录中的其他日期替代。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a88871655d06_15 (adopted day : Nat) := reached adopted day
theorem rule_a88871655d06_15 (adopted d later : Nat) (h : check_a88871655d06_15 adopted d) (le : d ≤ later) :
    check_a88871655d06_15 adopted later := reached_later h le
example : ¬ check_a88871655d06_15 20240229 20240228 := by
  unfold check_a88871655d06_15 reached
  decide
example : check_a88871655d06_15 20240229 20240229 ∧ check_a88871655d06_15 20240229 20240301 := by
  unfold check_a88871655d06_15 reached
  decide

/- 《河南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164d44e9d030788
原文节选
第二十条（节选）　本守则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5dfc67c0671_20 (published day : Nat) := reached published day
theorem rule_f5dfc67c0671_20 (published d later : Nat) (h : check_f5dfc67c0671_20 published d) (le : d ≤ later) :
    check_f5dfc67c0671_20 published later := reached_later h le
example : ¬ check_f5dfc67c0671_20 20240229 20240228 := by
  unfold check_f5dfc67c0671_20 reached
  decide
example : check_f5dfc67c0671_20 20240229 20240229 ∧ check_f5dfc67c0671_20 20240229 20240301 := by
  unfold check_f5dfc67c0671_20 reached
  decide

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第四十一条（节选）　本办法自2002年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cfaf9c5b680_41 := reached 20021201
theorem rule_7cfaf9c5b680_41 (d : Nat) (h : check_7cfaf9c5b680_41 d) (later : Nat) (le : d ≤ later) :
    check_7cfaf9c5b680_41 later := reached_later h le
example : ¬ check_7cfaf9c5b680_41 20021130 ∧ check_7cfaf9c5b680_41 20021201 := by
  unfold check_7cfaf9c5b680_41 reached
  decide

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第四十五条（节选）　本办法自2026年10月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d2dd28b37cc8_45 := reached 20261001
theorem rule_d2dd28b37cc8_45 (d : Nat) (h : check_d2dd28b37cc8_45 d) (later : Nat) (le : d ≤ later) :
    check_d2dd28b37cc8_45 later := reached_later h le
example : ¬ check_d2dd28b37cc8_45 20260930 ∧ check_d2dd28b37cc8_45 20261001 := by
  unfold check_d2dd28b37cc8_45 reached
  decide

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第五十六条（节选）　本办法自2026年10月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d0c5150030bb_56 := reached 20261001
theorem rule_d0c5150030bb_56 (d : Nat) (h : check_d0c5150030bb_56 d) (later : Nat) (le : d ≤ later) :
    check_d0c5150030bb_56 later := reached_later h le
example : ¬ check_d0c5150030bb_56 20260930 ∧ check_d0c5150030bb_56 20261001 := by
  unfold check_d0c5150030bb_56 reached
  decide

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第四十九条（节选）　本条例自2025年1月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ed7c9915be5_49 := reached 20250101
theorem rule_7ed7c9915be5_49 (d : Nat) (h : check_7ed7c9915be5_49 d) (later : Nat) (le : d ≤ later) :
    check_7ed7c9915be5_49 later := reached_later h le
example : ¬ check_7ed7c9915be5_49 20241231 ∧ check_7ed7c9915be5_49 20250101 := by
  unfold check_7ed7c9915be5_49 reached
  decide

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第二十七条（节选）　本条例自1997年12月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97a24fc89460_27 := reached 19971201
theorem rule_97a24fc89460_27 (d : Nat) (h : check_97a24fc89460_27 d) (later : Nat) (le : d ≤ later) :
    check_97a24fc89460_27 later := reached_later h le
example : ¬ check_97a24fc89460_27 19971130 ∧ check_97a24fc89460_27 19971201 := by
  unfold check_97a24fc89460_27 reached
  decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第三十一条（节选）　本条例自2001年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1dfc8830a085_31 := reached 20011201
theorem rule_1dfc8830a085_31 (d : Nat) (h : check_1dfc8830a085_31 d) (later : Nat) (le : d ≤ later) :
    check_1dfc8830a085_31 later := reached_later h le
example : ¬ check_1dfc8830a085_31 20011130 ∧ check_1dfc8830a085_31 20011201 := by
  unfold check_1dfc8830a085_31 reached
  decide

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第四十五条（节选）　本条例自2022年3月1日起施行，
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e22f5844bb1_45 := reached 20220301
theorem rule_9e22f5844bb1_45 (d : Nat) (h : check_9e22f5844bb1_45 d) (later : Nat) (le : d ≤ later) :
    check_9e22f5844bb1_45 later := reached_later h le
example : ¬ check_9e22f5844bb1_45 20220228 ∧ check_9e22f5844bb1_45 20220301 := by
  unfold check_9e22f5844bb1_45 reached
  decide

end LocalLaw.Supplement
