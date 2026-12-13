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

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第六十二条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff1f610a09ca_62 (published day : Nat) := reached published day
theorem rule_ff1f610a09ca_62 (published d later : Nat) (h : check_ff1f610a09ca_62 published d) (le : d ≤ later) :
    check_ff1f610a09ca_62 published later := reached_later h le
example : ¬ check_ff1f610a09ca_62 20240229 20240228 := by
  unfold check_ff1f610a09ca_62 reached
  decide
example : check_ff1f610a09ca_62 20240229 20240229 ∧ check_ff1f610a09ca_62 20240229 20240301 := by
  unfold check_ff1f610a09ca_62 reached
  decide

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第二十六条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a6f8fc744702_26 := reached 20210101
theorem rule_a6f8fc744702_26 (d : Nat) (h : check_a6f8fc744702_26 d) (later : Nat) (le : d ≤ later) :
    check_a6f8fc744702_26 later := reached_later h le
example : ¬ check_a6f8fc744702_26 20201231 ∧ check_a6f8fc744702_26 20210101 := by
  unfold check_a6f8fc744702_26 reached
  decide

/- 《巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246
原文节选
第十九条（节选）　本条例自2007年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_587681fe5ce2_19 := reached 20070901
theorem rule_587681fe5ce2_19 (d : Nat) (h : check_587681fe5ce2_19 d) (later : Nat) (le : d ≤ later) :
    check_587681fe5ce2_19 later := reached_later h le
example : ¬ check_587681fe5ce2_19 20070831 ∧ check_587681fe5ce2_19 20070901 := by
  unfold check_587681fe5ce2_19 reached
  decide

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第四十五条（节选）　本条例自2022年6月13日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4649d597b744_45 := reached 20220613
theorem rule_4649d597b744_45 (d : Nat) (h : check_4649d597b744_45 d) (later : Nat) (le : d ≤ later) :
    check_4649d597b744_45 later := reached_later h le
example : ¬ check_4649d597b744_45 20220612 ∧ check_4649d597b744_45 20220613 := by
  unfold check_4649d597b744_45 reached
  decide

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第三十三条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d5572ddccb9_33 := reached 20260101
theorem rule_8d5572ddccb9_33 (d : Nat) (h : check_8d5572ddccb9_33 d) (later : Nat) (le : d ≤ later) :
    check_8d5572ddccb9_33 later := reached_later h le
example : ¬ check_8d5572ddccb9_33 20251231 ∧ check_8d5572ddccb9_33 20260101 := by
  unfold check_8d5572ddccb9_33 reached
  decide

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第四十八条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c0fb7ef6d5ce_48 := reached 20210701
theorem rule_c0fb7ef6d5ce_48 (d : Nat) (h : check_c0fb7ef6d5ce_48 d) (later : Nat) (le : d ≤ later) :
    check_c0fb7ef6d5ce_48 later := reached_later h le
example : ¬ check_c0fb7ef6d5ce_48 20210630 ∧ check_c0fb7ef6d5ce_48 20210701 := by
  unfold check_c0fb7ef6d5ce_48 reached
  decide

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第三十八条（节选）　本办法自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7544b42e8e33_38 := reached 20190301
theorem rule_7544b42e8e33_38 (d : Nat) (h : check_7544b42e8e33_38 d) (later : Nat) (le : d ≤ later) :
    check_7544b42e8e33_38 later := reached_later h le
example : ¬ check_7544b42e8e33_38 20190228 ∧ check_7544b42e8e33_38 20190301 := by
  unfold check_7544b42e8e33_38 reached
  decide

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第三十八条（节选）　本条例自2021年4月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81d2a4ff27d0_38 := reached 20210415
theorem rule_81d2a4ff27d0_38 (d : Nat) (h : check_81d2a4ff27d0_38 d) (later : Nat) (le : d ≤ later) :
    check_81d2a4ff27d0_38 later := reached_later h le
example : ¬ check_81d2a4ff27d0_38 20210414 ∧ check_81d2a4ff27d0_38 20210415 := by
  unfold check_81d2a4ff27d0_38 reached
  decide

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第四十七条（节选）　本条例自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_abde26052107_47 := reached 20201101
theorem rule_abde26052107_47 (d : Nat) (h : check_abde26052107_47 d) (later : Nat) (le : d ≤ later) :
    check_abde26052107_47 later := reached_later h le
example : ¬ check_abde26052107_47 20201031 ∧ check_abde26052107_47 20201101 := by
  unfold check_abde26052107_47 reached
  decide

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第四十条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_573fad5025a7_40 := reached 20190601
theorem rule_573fad5025a7_40 (d : Nat) (h : check_573fad5025a7_40 d) (later : Nat) (le : d ≤ later) :
    check_573fad5025a7_40 later := reached_later h le
example : ¬ check_573fad5025a7_40 20190531 ∧ check_573fad5025a7_40 20190601 := by
  unfold check_573fad5025a7_40 reached
  decide

end LocalLaw.Supplement
