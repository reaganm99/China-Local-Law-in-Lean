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

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第五十七条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5f2004d02a6_57 := reached 20230601
theorem rule_d5f2004d02a6_57 (d : Nat) (h : check_d5f2004d02a6_57 d) (later : Nat) (le : d ≤ later) :
    check_d5f2004d02a6_57 later := reached_later h le
example : ¬ check_d5f2004d02a6_57 20230531 ∧ check_d5f2004d02a6_57 20230601 := by
  unfold check_d5f2004d02a6_57 reached
  decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第四十五条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97f30cab418c_45 := reached 20210301
theorem rule_97f30cab418c_45 (d : Nat) (h : check_97f30cab418c_45 d) (later : Nat) (le : d ≤ later) :
    check_97f30cab418c_45 later := reached_later h le
example : ¬ check_97f30cab418c_45 20210228 ∧ check_97f30cab418c_45 20210301 := by
  unfold check_97f30cab418c_45 reached
  decide

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第四十一条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d8df5b731ae0_41 := reached 20220101
theorem rule_d8df5b731ae0_41 (d : Nat) (h : check_d8df5b731ae0_41 d) (later : Nat) (le : d ≤ later) :
    check_d8df5b731ae0_41 later := reached_later h le
example : ¬ check_d8df5b731ae0_41 20211231 ∧ check_d8df5b731ae0_41 20220101 := by
  unfold check_d8df5b731ae0_41 reached
  decide

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第六十四条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ddf1a8e5ec8_64 := reached 20170101
theorem rule_9ddf1a8e5ec8_64 (d : Nat) (h : check_9ddf1a8e5ec8_64 d) (later : Nat) (le : d ≤ later) :
    check_9ddf1a8e5ec8_64 later := reached_later h le
example : ¬ check_9ddf1a8e5ec8_64 20161231 ∧ check_9ddf1a8e5ec8_64 20170101 := by
  unfold check_9ddf1a8e5ec8_64 reached
  decide

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第三十三条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13d2d2e04aa2_33 := reached 20200901
theorem rule_13d2d2e04aa2_33 (d : Nat) (h : check_13d2d2e04aa2_33 d) (later : Nat) (le : d ≤ later) :
    check_13d2d2e04aa2_33 later := reached_later h le
example : ¬ check_13d2d2e04aa2_33 20200831 ∧ check_13d2d2e04aa2_33 20200901 := by
  unfold check_13d2d2e04aa2_33 reached
  decide

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文节选
第十七条（节选）　本办法自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_258bd5866c6b_17 := reached 20240101
theorem rule_258bd5866c6b_17 (d : Nat) (h : check_258bd5866c6b_17 d) (later : Nat) (le : d ≤ later) :
    check_258bd5866c6b_17 later := reached_later h le
example : ¬ check_258bd5866c6b_17 20231231 ∧ check_258bd5866c6b_17 20240101 := by
  unfold check_258bd5866c6b_17 reached
  decide

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第四十一条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d04df693b27_41 := reached 20180501
theorem rule_5d04df693b27_41 (d : Nat) (h : check_5d04df693b27_41 d) (later : Nat) (le : d ≤ later) :
    check_5d04df693b27_41 later := reached_later h le
example : ¬ check_5d04df693b27_41 20180430 ∧ check_5d04df693b27_41 20180501 := by
  unfold check_5d04df693b27_41 reached
  decide

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第三十四条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f9b970f7a58_34 := reached 20200101
theorem rule_6f9b970f7a58_34 (d : Nat) (h : check_6f9b970f7a58_34 d) (later : Nat) (le : d ≤ later) :
    check_6f9b970f7a58_34 later := reached_later h le
example : ¬ check_6f9b970f7a58_34 20191231 ∧ check_6f9b970f7a58_34 20200101 := by
  unfold check_6f9b970f7a58_34 reached
  decide

end LocalLaw.Supplement
