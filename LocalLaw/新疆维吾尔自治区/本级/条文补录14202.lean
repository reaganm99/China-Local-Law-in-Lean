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

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第二十六条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f1681b35eb3d_26 := reached 20250501
theorem rule_f1681b35eb3d_26 (d : Nat) (h : check_f1681b35eb3d_26 d) (later : Nat) (le : d ≤ later) :
    check_f1681b35eb3d_26 later := reached_later h le
example : ¬ check_f1681b35eb3d_26 20250430 ∧ check_f1681b35eb3d_26 20250501 := by
  unfold check_f1681b35eb3d_26 reached
  decide

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第六十七条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b58c4cce1097_67 := reached 20170101
theorem rule_b58c4cce1097_67 (d : Nat) (h : check_b58c4cce1097_67 d) (later : Nat) (le : d ≤ later) :
    check_b58c4cce1097_67 later := reached_later h le
example : ¬ check_b58c4cce1097_67 20161231 ∧ check_b58c4cce1097_67 20170101 := by
  unfold check_b58c4cce1097_67 reached
  decide

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第五十条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa1568400a61_50 := reached 20260101
theorem rule_fa1568400a61_50 (d : Nat) (h : check_fa1568400a61_50 d) (later : Nat) (le : d ≤ later) :
    check_fa1568400a61_50 later := reached_later h le
example : ¬ check_fa1568400a61_50 20251231 ∧ check_fa1568400a61_50 20260101 := by
  unfold check_fa1568400a61_50 reached
  decide

/- 《新疆维吾尔自治区矿产资源勘查投入监督管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b4a7cb472999
原文节选
第十一条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_55eebc574f1b_11 (published day : Nat) := reached published day
theorem rule_55eebc574f1b_11 (published d later : Nat) (h : check_55eebc574f1b_11 published d) (le : d ≤ later) :
    check_55eebc574f1b_11 published later := reached_later h le
example : ¬ check_55eebc574f1b_11 20240229 20240228 := by
  unfold check_55eebc574f1b_11 reached
  decide
example : check_55eebc574f1b_11 20240229 20240229 ∧ check_55eebc574f1b_11 20240229 20240301 := by
  unfold check_55eebc574f1b_11 reached
  decide

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第四十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_262cd64c1084_49 (published day : Nat) := reached published day
theorem rule_262cd64c1084_49 (published d later : Nat) (h : check_262cd64c1084_49 published d) (le : d ≤ later) :
    check_262cd64c1084_49 published later := reached_later h le
example : ¬ check_262cd64c1084_49 20240229 20240228 := by
  unfold check_262cd64c1084_49 reached
  decide
example : check_262cd64c1084_49 20240229 20240229 ∧ check_262cd64c1084_49 20240229 20240301 := by
  unfold check_262cd64c1084_49 reached
  decide

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第五十一条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e1a22fb29741_51 := reached 20241001
theorem rule_e1a22fb29741_51 (d : Nat) (h : check_e1a22fb29741_51 d) (later : Nat) (le : d ≤ later) :
    check_e1a22fb29741_51 later := reached_later h le
example : ¬ check_e1a22fb29741_51 20240930 ∧ check_e1a22fb29741_51 20241001 := by
  unfold check_e1a22fb29741_51 reached
  decide

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第四十五条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2908167ed3f8_45 := reached 20210701
theorem rule_2908167ed3f8_45 (d : Nat) (h : check_2908167ed3f8_45 d) (later : Nat) (le : d ≤ later) :
    check_2908167ed3f8_45 later := reached_later h le
example : ¬ check_2908167ed3f8_45 20210630 ∧ check_2908167ed3f8_45 20210701 := by
  unfold check_2908167ed3f8_45 reached
  decide

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第三十二条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea2f880d44ee_32 := reached 20240701
theorem rule_ea2f880d44ee_32 (d : Nat) (h : check_ea2f880d44ee_32 d) (later : Nat) (le : d ≤ later) :
    check_ea2f880d44ee_32 later := reached_later h le
example : ¬ check_ea2f880d44ee_32 20240630 ∧ check_ea2f880d44ee_32 20240701 := by
  unfold check_ea2f880d44ee_32 reached
  decide

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第三十五条（节选）　本条例自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48693efb5448_35 := reached 20100501
theorem rule_48693efb5448_35 (d : Nat) (h : check_48693efb5448_35 d) (later : Nat) (le : d ≤ later) :
    check_48693efb5448_35 later := reached_later h le
example : ¬ check_48693efb5448_35 20100430 ∧ check_48693efb5448_35 20100501 := by
  unfold check_48693efb5448_35 reached
  decide

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第六十八条（节选）　本条例自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a983a44f3999_68 := reached 20260501
theorem rule_a983a44f3999_68 (d : Nat) (h : check_a983a44f3999_68 d) (later : Nat) (le : d ≤ later) :
    check_a983a44f3999_68 later := reached_later h le
example : ¬ check_a983a44f3999_68 20260430 ∧ check_a983a44f3999_68 20260501 := by
  unfold check_a983a44f3999_68 reached
  decide

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第五十六条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66cf3fe83bc4_56 := reached 20221101
theorem rule_66cf3fe83bc4_56 (d : Nat) (h : check_66cf3fe83bc4_56 d) (later : Nat) (le : d ≤ later) :
    check_66cf3fe83bc4_56 later := reached_later h le
example : ¬ check_66cf3fe83bc4_56 20221031 ∧ check_66cf3fe83bc4_56 20221101 := by
  unfold check_66cf3fe83bc4_56 reached
  decide

/- 《新疆维吾尔自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c
原文节选
第十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e1d3c94569c8_15 (published day : Nat) := reached published day
theorem rule_e1d3c94569c8_15 (published d later : Nat) (h : check_e1d3c94569c8_15 published d) (le : d ≤ later) :
    check_e1d3c94569c8_15 published later := reached_later h le
example : ¬ check_e1d3c94569c8_15 20240229 20240228 := by
  unfold check_e1d3c94569c8_15 reached
  decide
example : check_e1d3c94569c8_15 20240229 20240229 ∧ check_e1d3c94569c8_15 20240229 20240301 := by
  unfold check_e1d3c94569c8_15 reached
  decide

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_411e0661be46_29 (published day : Nat) := reached published day
theorem rule_411e0661be46_29 (published d later : Nat) (h : check_411e0661be46_29 published d) (le : d ≤ later) :
    check_411e0661be46_29 published later := reached_later h le
example : ¬ check_411e0661be46_29 20240229 20240228 := by
  unfold check_411e0661be46_29 reached
  decide
example : check_411e0661be46_29 20240229 20240229 ∧ check_411e0661be46_29 20240229 20240301 := by
  unfold check_411e0661be46_29 reached
  decide

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第三十三条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5b18d4c8fee_33 := reached 20260101
theorem rule_d5b18d4c8fee_33 (d : Nat) (h : check_d5b18d4c8fee_33 d) (later : Nat) (le : d ≤ later) :
    check_d5b18d4c8fee_33 later := reached_later h le
example : ¬ check_d5b18d4c8fee_33 20251231 ∧ check_d5b18d4c8fee_33 20260101 := by
  unfold check_d5b18d4c8fee_33 reached
  decide

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第四十七条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5483536fd485_47 := reached 20220901
theorem rule_5483536fd485_47 (d : Nat) (h : check_5483536fd485_47 d) (later : Nat) (le : d ≤ later) :
    check_5483536fd485_47 later := reached_later h le
example : ¬ check_5483536fd485_47 20220831 ∧ check_5483536fd485_47 20220901 := by
  unfold check_5483536fd485_47 reached
  decide

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第四十二条（节选）　本条例自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5bd4de48afe_42 := reached 20051201
theorem rule_f5bd4de48afe_42 (d : Nat) (h : check_f5bd4de48afe_42 d) (later : Nat) (le : d ≤ later) :
    check_f5bd4de48afe_42 later := reached_later h le
example : ¬ check_f5bd4de48afe_42 20051130 ∧ check_f5bd4de48afe_42 20051201 := by
  unfold check_f5bd4de48afe_42 reached
  decide

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第五十五条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff72401dd178_55 := reached 20191001
theorem rule_ff72401dd178_55 (d : Nat) (h : check_ff72401dd178_55 d) (later : Nat) (le : d ≤ later) :
    check_ff72401dd178_55 later := reached_later h le
example : ¬ check_ff72401dd178_55 20190930 ∧ check_ff72401dd178_55 20191001 := by
  unfold check_ff72401dd178_55 reached
  decide

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第三十九条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1852eeacfb2_39 := reached 20240101
theorem rule_a1852eeacfb2_39 (d : Nat) (h : check_a1852eeacfb2_39 d) (later : Nat) (le : d ≤ later) :
    check_a1852eeacfb2_39 later := reached_later h le
example : ¬ check_a1852eeacfb2_39 20231231 ∧ check_a1852eeacfb2_39 20240101 := by
  unfold check_a1852eeacfb2_39 reached
  decide

/- 《新疆维吾尔自治区街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901816060f51126d2
原文节选
第十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c65f2acec7a_12 (published day : Nat) := reached published day
theorem rule_1c65f2acec7a_12 (published d later : Nat) (h : check_1c65f2acec7a_12 published d) (le : d ≤ later) :
    check_1c65f2acec7a_12 published later := reached_later h le
example : ¬ check_1c65f2acec7a_12 20240229 20240228 := by
  unfold check_1c65f2acec7a_12 reached
  decide
example : check_1c65f2acec7a_12 20240229 20240229 ∧ check_1c65f2acec7a_12 20240229 20240301 := by
  unfold check_1c65f2acec7a_12 reached
  decide

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第十九条（节选）　本条例自2000年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b2bb085cd4e_19 := reached 20001201
theorem rule_5b2bb085cd4e_19 (d : Nat) (h : check_5b2bb085cd4e_19 d) (later : Nat) (le : d ≤ later) :
    check_5b2bb085cd4e_19 later := reached_later h le
example : ¬ check_5b2bb085cd4e_19 20001130 ∧ check_5b2bb085cd4e_19 20001201 := by
  unfold check_5b2bb085cd4e_19 reached
  decide

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第三十四条（节选）　本条例自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a65e1a4bdf0d_34 := reached 20241101
theorem rule_a65e1a4bdf0d_34 (d : Nat) (h : check_a65e1a4bdf0d_34 d) (later : Nat) (le : d ≤ later) :
    check_a65e1a4bdf0d_34 later := reached_later h le
example : ¬ check_a65e1a4bdf0d_34 20241031 ∧ check_a65e1a4bdf0d_34 20241101 := by
  unfold check_a65e1a4bdf0d_34 reached
  decide

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第四十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a83d2f297a4a_43 (published day : Nat) := reached published day
theorem rule_a83d2f297a4a_43 (published d later : Nat) (h : check_a83d2f297a4a_43 published d) (le : d ≤ later) :
    check_a83d2f297a4a_43 published later := reached_later h le
example : ¬ check_a83d2f297a4a_43 20240229 20240228 := by
  unfold check_a83d2f297a4a_43 reached
  decide
example : check_a83d2f297a4a_43 20240229 20240229 ∧ check_a83d2f297a4a_43 20240229 20240301 := by
  unfold check_a83d2f297a4a_43 reached
  decide

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第三十四条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3afcb192b6e7_34 := reached 20171201
theorem rule_3afcb192b6e7_34 (d : Nat) (h : check_3afcb192b6e7_34 d) (later : Nat) (le : d ≤ later) :
    check_3afcb192b6e7_34 later := reached_later h le
example : ¬ check_3afcb192b6e7_34 20171130 ∧ check_3afcb192b6e7_34 20171201 := by
  unfold check_3afcb192b6e7_34 reached
  decide

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第四十八条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf90d061170f_48 := reached 20150101
theorem rule_cf90d061170f_48 (d : Nat) (h : check_cf90d061170f_48 d) (later : Nat) (le : d ≤ later) :
    check_cf90d061170f_48 later := reached_later h le
example : ¬ check_cf90d061170f_48 20141231 ∧ check_cf90d061170f_48 20150101 := by
  unfold check_cf90d061170f_48 reached
  decide

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第六十一条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a37d639f7de_61 := reached 20190101
theorem rule_2a37d639f7de_61 (d : Nat) (h : check_2a37d639f7de_61 d) (later : Nat) (le : d ≤ later) :
    check_2a37d639f7de_61 later := reached_later h le
example : ¬ check_2a37d639f7de_61 20181231 ∧ check_2a37d639f7de_61 20190101 := by
  unfold check_2a37d639f7de_61 reached
  decide

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第三十二条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2f21b789202_32 := reached 20061201
theorem rule_e2f21b789202_32 (d : Nat) (h : check_e2f21b789202_32 d) (later : Nat) (le : d ≤ later) :
    check_e2f21b789202_32 later := reached_later h le
example : ¬ check_e2f21b789202_32 20061130 ∧ check_e2f21b789202_32 20061201 := by
  unfold check_e2f21b789202_32 reached
  decide

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第四十六条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4dbc59060259_46 := reached 20260101
theorem rule_4dbc59060259_46 (d : Nat) (h : check_4dbc59060259_46 d) (later : Nat) (le : d ≤ later) :
    check_4dbc59060259_46 later := reached_later h le
example : ¬ check_4dbc59060259_46 20251231 ∧ check_4dbc59060259_46 20260101 := by
  unfold check_4dbc59060259_46 reached
  decide

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第二十一条（节选）　本条例自2016年12月10日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f36dea8153e_21 := reached 20161210
theorem rule_9f36dea8153e_21 (d : Nat) (h : check_9f36dea8153e_21 d) (later : Nat) (le : d ≤ later) :
    check_9f36dea8153e_21 later := reached_later h le
example : ¬ check_9f36dea8153e_21 20161209 ∧ check_9f36dea8153e_21 20161210 := by
  unfold check_9f36dea8153e_21 reached
  decide

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第五十二条（节选）　本条例自2023年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_505ecf508649_52 := reached 20230901
theorem rule_505ecf508649_52 (d : Nat) (h : check_505ecf508649_52 d) (later : Nat) (le : d ≤ later) :
    check_505ecf508649_52 later := reached_later h le
example : ¬ check_505ecf508649_52 20230831 ∧ check_505ecf508649_52 20230901 := by
  unfold check_505ecf508649_52 reached
  decide

/- 《新疆维吾尔自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a6e41f8169c0
原文节选
第十条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_298db472d5aa_10 (published day : Nat) := reached published day
theorem rule_298db472d5aa_10 (published d later : Nat) (h : check_298db472d5aa_10 published d) (le : d ≤ later) :
    check_298db472d5aa_10 published later := reached_later h le
example : ¬ check_298db472d5aa_10 20240229 20240228 := by
  unfold check_298db472d5aa_10 reached
  decide
example : check_298db472d5aa_10 20240229 20240229 ∧ check_298db472d5aa_10 20240229 20240301 := by
  unfold check_298db472d5aa_10 reached
  decide

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第五十二条（节选）　本条例自2025年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ebf0ceac28a_52 := reached 20250601
theorem rule_6ebf0ceac28a_52 (d : Nat) (h : check_6ebf0ceac28a_52 d) (later : Nat) (le : d ≤ later) :
    check_6ebf0ceac28a_52 later := reached_later h le
example : ¬ check_6ebf0ceac28a_52 20250531 ∧ check_6ebf0ceac28a_52 20250601 := by
  unfold check_6ebf0ceac28a_52 reached
  decide

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第五十四条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60dd0b435128_54 := reached 20190601
theorem rule_60dd0b435128_54 (d : Nat) (h : check_60dd0b435128_54 d) (later : Nat) (le : d ≤ later) :
    check_60dd0b435128_54 later := reached_later h le
example : ¬ check_60dd0b435128_54 20190531 ∧ check_60dd0b435128_54 20190601 := by
  unfold check_60dd0b435128_54 reached
  decide

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第六十六条（节选）　本条例自2026年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da3c012ad40b_66 := reached 20261001
theorem rule_da3c012ad40b_66 (d : Nat) (h : check_da3c012ad40b_66 d) (later : Nat) (le : d ≤ later) :
    check_da3c012ad40b_66 later := reached_later h le
example : ¬ check_da3c012ad40b_66 20260930 ∧ check_da3c012ad40b_66 20261001 := by
  unfold check_da3c012ad40b_66 reached
  decide

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第三十条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a07bc7351f03_30 := reached 20050701
theorem rule_a07bc7351f03_30 (d : Nat) (h : check_a07bc7351f03_30 d) (later : Nat) (le : d ≤ later) :
    check_a07bc7351f03_30 later := reached_later h le
example : ¬ check_a07bc7351f03_30 20050630 ∧ check_a07bc7351f03_30 20050701 := by
  unfold check_a07bc7351f03_30 reached
  decide

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第二十六条（节选）　本条例自2016年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e04ada246c0_26 := reached 20161101
theorem rule_5e04ada246c0_26 (d : Nat) (h : check_5e04ada246c0_26 d) (later : Nat) (le : d ≤ later) :
    check_5e04ada246c0_26 later := reached_later h le
example : ¬ check_5e04ada246c0_26 20161031 ∧ check_5e04ada246c0_26 20161101 := by
  unfold check_5e04ada246c0_26 reached
  decide

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第四十七条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8dbf4e1cf7ea_47 := reached 20180101
theorem rule_8dbf4e1cf7ea_47 (d : Nat) (h : check_8dbf4e1cf7ea_47 d) (later : Nat) (le : d ≤ later) :
    check_8dbf4e1cf7ea_47 later := reached_later h le
example : ¬ check_8dbf4e1cf7ea_47 20171231 ∧ check_8dbf4e1cf7ea_47 20180101 := by
  unfold check_8dbf4e1cf7ea_47 reached
  decide

end LocalLaw.Supplement
