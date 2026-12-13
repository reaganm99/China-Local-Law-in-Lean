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

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第六十二条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c8ed213a6287_62 := reached 20250701
theorem rule_c8ed213a6287_62 (d : Nat) (h : check_c8ed213a6287_62 d) (later : Nat) (le : d ≤ later) :
    check_c8ed213a6287_62 later := reached_later h le
example : ¬ check_c8ed213a6287_62 20250630 ∧ check_c8ed213a6287_62 20250701 := by
  unfold check_c8ed213a6287_62 reached
  decide

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第五十二条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8f1bbb8eef54_52 := reached 20230101
theorem rule_8f1bbb8eef54_52 (d : Nat) (h : check_8f1bbb8eef54_52 d) (later : Nat) (le : d ≤ later) :
    check_8f1bbb8eef54_52 later := reached_later h le
example : ¬ check_8f1bbb8eef54_52 20221231 ∧ check_8f1bbb8eef54_52 20230101 := by
  unfold check_8f1bbb8eef54_52 reached
  decide

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第五十六条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_731d4972a73f_56 := reached 20240501
theorem rule_731d4972a73f_56 (d : Nat) (h : check_731d4972a73f_56 d) (later : Nat) (le : d ≤ later) :
    check_731d4972a73f_56 later := reached_later h le
example : ¬ check_731d4972a73f_56 20240430 ∧ check_731d4972a73f_56 20240501 := by
  unfold check_731d4972a73f_56 reached
  decide

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第二十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b4a4ddc488d_20 (published day : Nat) := reached published day
theorem rule_9b4a4ddc488d_20 (published d later : Nat) (h : check_9b4a4ddc488d_20 published d) (le : d ≤ later) :
    check_9b4a4ddc488d_20 published later := reached_later h le
example : ¬ check_9b4a4ddc488d_20 20240229 20240228 := by
  unfold check_9b4a4ddc488d_20 reached
  decide
example : check_9b4a4ddc488d_20 20240229 20240229 ∧ check_9b4a4ddc488d_20 20240229 20240301 := by
  unfold check_9b4a4ddc488d_20 reached
  decide

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第四十五条（节选）　本条例自2026年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e7a6b658a8c_45 := reached 20260301
theorem rule_9e7a6b658a8c_45 (d : Nat) (h : check_9e7a6b658a8c_45 d) (later : Nat) (le : d ≤ later) :
    check_9e7a6b658a8c_45 later := reached_later h le
example : ¬ check_9e7a6b658a8c_45 20260228 ∧ check_9e7a6b658a8c_45 20260301 := by
  unfold check_9e7a6b658a8c_45 reached
  decide

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第二十三条（节选）　本条例自2022年6月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_379f0cf36cae_23 := reached 20220615
theorem rule_379f0cf36cae_23 (d : Nat) (h : check_379f0cf36cae_23 d) (later : Nat) (le : d ≤ later) :
    check_379f0cf36cae_23 later := reached_later h le
example : ¬ check_379f0cf36cae_23 20220614 ∧ check_379f0cf36cae_23 20220615 := by
  unfold check_379f0cf36cae_23 reached
  decide

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第三十一条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0741402ce39f_31 := reached 20170701
theorem rule_0741402ce39f_31 (d : Nat) (h : check_0741402ce39f_31 d) (later : Nat) (le : d ≤ later) :
    check_0741402ce39f_31 later := reached_later h le
example : ¬ check_0741402ce39f_31 20170630 ∧ check_0741402ce39f_31 20170701 := by
  unfold check_0741402ce39f_31 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第三十八条（节选）　本办法自2020年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52977c5b15ff_38 := reached 20200601
theorem rule_52977c5b15ff_38 (d : Nat) (h : check_52977c5b15ff_38 d) (later : Nat) (le : d ≤ later) :
    check_52977c5b15ff_38 later := reached_later h le
example : ¬ check_52977c5b15ff_38 20200531 ∧ check_52977c5b15ff_38 20200601 := by
  unfold check_52977c5b15ff_38 reached
  decide

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第二十七条（节选）　本办法自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_305ee87dcfeb_27 := reached 20260101
theorem rule_305ee87dcfeb_27 (d : Nat) (h : check_305ee87dcfeb_27 d) (later : Nat) (le : d ≤ later) :
    check_305ee87dcfeb_27 later := reached_later h le
example : ¬ check_305ee87dcfeb_27 20251231 ∧ check_305ee87dcfeb_27 20260101 := by
  unfold check_305ee87dcfeb_27 reached
  decide

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第八十二条（节选）　本条例自2011年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a2e0db76f97d_82 := reached 20110601
theorem rule_a2e0db76f97d_82 (d : Nat) (h : check_a2e0db76f97d_82 d) (later : Nat) (le : d ≤ later) :
    check_a2e0db76f97d_82 later := reached_later h le
example : ¬ check_a2e0db76f97d_82 20110531 ∧ check_a2e0db76f97d_82 20110601 := by
  unfold check_a2e0db76f97d_82 reached
  decide

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第五十六条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2931ddd6b3a4_56 := reached 20250101
theorem rule_2931ddd6b3a4_56 (d : Nat) (h : check_2931ddd6b3a4_56 d) (later : Nat) (le : d ≤ later) :
    check_2931ddd6b3a4_56 later := reached_later h le
example : ¬ check_2931ddd6b3a4_56 20241231 ∧ check_2931ddd6b3a4_56 20250101 := by
  unfold check_2931ddd6b3a4_56 reached
  decide

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第四十九条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9287342dd5f6_49 := reached 20211101
theorem rule_9287342dd5f6_49 (d : Nat) (h : check_9287342dd5f6_49 d) (later : Nat) (le : d ≤ later) :
    check_9287342dd5f6_49 later := reached_later h le
example : ¬ check_9287342dd5f6_49 20211031 ∧ check_9287342dd5f6_49 20211101 := by
  unfold check_9287342dd5f6_49 reached
  decide

end LocalLaw.Supplement
