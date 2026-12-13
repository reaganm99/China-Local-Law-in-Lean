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

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第二十五条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4fb45ad8b517_25 := reached 20251001
theorem rule_4fb45ad8b517_25 (d : Nat) (h : check_4fb45ad8b517_25 d) (later : Nat) (le : d ≤ later) :
    check_4fb45ad8b517_25 later := reached_later h le
example : ¬ check_4fb45ad8b517_25 20250930 ∧ check_4fb45ad8b517_25 20251001 := by
  unfold check_4fb45ad8b517_25 reached
  decide

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第三十六条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_15d61d2c412f_36 := reached 20190301
theorem rule_15d61d2c412f_36 (d : Nat) (h : check_15d61d2c412f_36 d) (later : Nat) (le : d ≤ later) :
    check_15d61d2c412f_36 later := reached_later h le
example : ¬ check_15d61d2c412f_36 20190228 ∧ check_15d61d2c412f_36 20190301 := by
  unfold check_15d61d2c412f_36 reached
  decide

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第六十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae10cae5e257_69 (published day : Nat) := reached published day
theorem rule_ae10cae5e257_69 (published d later : Nat) (h : check_ae10cae5e257_69 published d) (le : d ≤ later) :
    check_ae10cae5e257_69 published later := reached_later h le
example : ¬ check_ae10cae5e257_69 20240229 20240228 := by
  unfold check_ae10cae5e257_69 reached
  decide
example : check_ae10cae5e257_69 20240229 20240229 ∧ check_ae10cae5e257_69 20240229 20240301 := by
  unfold check_ae10cae5e257_69 reached
  decide

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第三十五条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc82d0858a7d_35 := reached 20231101
theorem rule_fc82d0858a7d_35 (d : Nat) (h : check_fc82d0858a7d_35 d) (later : Nat) (le : d ≤ later) :
    check_fc82d0858a7d_35 later := reached_later h le
example : ¬ check_fc82d0858a7d_35 20231031 ∧ check_fc82d0858a7d_35 20231101 := by
  unfold check_fc82d0858a7d_35 reached
  decide

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第四十九条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e556fc8ed1b_49 := reached 20221001
theorem rule_7e556fc8ed1b_49 (d : Nat) (h : check_7e556fc8ed1b_49 d) (later : Nat) (le : d ≤ later) :
    check_7e556fc8ed1b_49 later := reached_later h le
example : ¬ check_7e556fc8ed1b_49 20220930 ∧ check_7e556fc8ed1b_49 20221001 := by
  unfold check_7e556fc8ed1b_49 reached
  decide

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第二十四条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a80637c54d00_24 := reached 20230101
theorem rule_a80637c54d00_24 (d : Nat) (h : check_a80637c54d00_24 d) (later : Nat) (le : d ≤ later) :
    check_a80637c54d00_24 later := reached_later h le
example : ¬ check_a80637c54d00_24 20221231 ∧ check_a80637c54d00_24 20230101 := by
  unfold check_a80637c54d00_24 reached
  decide

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第三十五条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_82603b88909e_35 := reached 20170101
theorem rule_82603b88909e_35 (d : Nat) (h : check_82603b88909e_35 d) (later : Nat) (le : d ≤ later) :
    check_82603b88909e_35 later := reached_later h le
example : ¬ check_82603b88909e_35 20161231 ∧ check_82603b88909e_35 20170101 := by
  unfold check_82603b88909e_35 reached
  decide

end LocalLaw.Supplement
