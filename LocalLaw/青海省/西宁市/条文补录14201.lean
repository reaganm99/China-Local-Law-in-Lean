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

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第五十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e740532c39c_56 (published day : Nat) := reached published day
theorem rule_7e740532c39c_56 (published d later : Nat) (h : check_7e740532c39c_56 published d) (le : d ≤ later) :
    check_7e740532c39c_56 published later := reached_later h le
example : ¬ check_7e740532c39c_56 20240229 20240228 := by
  unfold check_7e740532c39c_56 reached
  decide
example : check_7e740532c39c_56 20240229 20240229 ∧ check_7e740532c39c_56 20240229 20240301 := by
  unfold check_7e740532c39c_56 reached
  decide

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第二十条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_57a001b8b52d_20 := reached 20210901
theorem rule_57a001b8b52d_20 (d : Nat) (h : check_57a001b8b52d_20 d) (later : Nat) (le : d ≤ later) :
    check_57a001b8b52d_20 later := reached_later h le
example : ¬ check_57a001b8b52d_20 20210831 ∧ check_57a001b8b52d_20 20210901 := by
  unfold check_57a001b8b52d_20 reached
  decide

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第三十七条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_313ea1f1c963_37 := reached 20141201
theorem rule_313ea1f1c963_37 (d : Nat) (h : check_313ea1f1c963_37 d) (later : Nat) (le : d ≤ later) :
    check_313ea1f1c963_37 later := reached_later h le
example : ¬ check_313ea1f1c963_37 20141130 ∧ check_313ea1f1c963_37 20141201 := by
  unfold check_313ea1f1c963_37 reached
  decide

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第四十九条（节选）　本条例自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_162beafa22b5_49 := reached 20150901
theorem rule_162beafa22b5_49 (d : Nat) (h : check_162beafa22b5_49 d) (later : Nat) (le : d ≤ later) :
    check_162beafa22b5_49 later := reached_later h le
example : ¬ check_162beafa22b5_49 20150831 ∧ check_162beafa22b5_49 20150901 := by
  unfold check_162beafa22b5_49 reached
  decide

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第五十条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1afd785b7837_50 := reached 20210101
theorem rule_1afd785b7837_50 (d : Nat) (h : check_1afd785b7837_50 d) (later : Nat) (le : d ≤ later) :
    check_1afd785b7837_50 later := reached_later h le
example : ¬ check_1afd785b7837_50 20201231 ∧ check_1afd785b7837_50 20210101 := by
  unfold check_1afd785b7837_50 reached
  decide

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第三十三条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9fb75a0608cc_33 := reached 20050701
theorem rule_9fb75a0608cc_33 (d : Nat) (h : check_9fb75a0608cc_33 d) (later : Nat) (le : d ≤ later) :
    check_9fb75a0608cc_33 later := reached_later h le
example : ¬ check_9fb75a0608cc_33 20050630 ∧ check_9fb75a0608cc_33 20050701 := by
  unfold check_9fb75a0608cc_33 reached
  decide

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第六十一条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_28e72d5853b2_61 := reached 20160301
theorem rule_28e72d5853b2_61 (d : Nat) (h : check_28e72d5853b2_61 d) (later : Nat) (le : d ≤ later) :
    check_28e72d5853b2_61 later := reached_later h le
example : ¬ check_28e72d5853b2_61 20160229 ∧ check_28e72d5853b2_61 20160301 := by
  unfold check_28e72d5853b2_61 reached
  decide

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第六十条（节选）　本条例自2014年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1b654bc03ab_60 := reached 20141101
theorem rule_c1b654bc03ab_60 (d : Nat) (h : check_c1b654bc03ab_60 d) (later : Nat) (le : d ≤ later) :
    check_c1b654bc03ab_60 later := reached_later h le
example : ¬ check_c1b654bc03ab_60 20141031 ∧ check_c1b654bc03ab_60 20141101 := by
  unfold check_c1b654bc03ab_60 reached
  decide

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文节选
第二十三条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d9a8cfb5862_23 := reached 20140101
theorem rule_1d9a8cfb5862_23 (d : Nat) (h : check_1d9a8cfb5862_23 d) (later : Nat) (le : d ≤ later) :
    check_1d9a8cfb5862_23 later := reached_later h le
example : ¬ check_1d9a8cfb5862_23 20131231 ∧ check_1d9a8cfb5862_23 20140101 := by
  unfold check_1d9a8cfb5862_23 reached
  decide

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第三十一条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c66e1fa99fdb_31 := reached 20050701
theorem rule_c66e1fa99fdb_31 (d : Nat) (h : check_c66e1fa99fdb_31 d) (later : Nat) (le : d ≤ later) :
    check_c66e1fa99fdb_31 later := reached_later h le
example : ¬ check_c66e1fa99fdb_31 20050630 ∧ check_c66e1fa99fdb_31 20050701 := by
  unfold check_c66e1fa99fdb_31 reached
  decide

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第二十三条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6468c4915423_23 := reached 20150501
theorem rule_6468c4915423_23 (d : Nat) (h : check_6468c4915423_23 d) (later : Nat) (le : d ≤ later) :
    check_6468c4915423_23 later := reached_later h le
example : ¬ check_6468c4915423_23 20150430 ∧ check_6468c4915423_23 20150501 := by
  unfold check_6468c4915423_23 reached
  decide

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第二十五条（节选）　本条例自2007年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_61f8618d7f65_25 := reached 20070401
theorem rule_61f8618d7f65_25 (d : Nat) (h : check_61f8618d7f65_25 d) (later : Nat) (le : d ≤ later) :
    check_61f8618d7f65_25 later := reached_later h le
example : ¬ check_61f8618d7f65_25 20070331 ∧ check_61f8618d7f65_25 20070401 := by
  unfold check_61f8618d7f65_25 reached
  decide

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第三十六条（节选）　本条例自2005年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_907ec1880fad_36 := reached 20050501
theorem rule_907ec1880fad_36 (d : Nat) (h : check_907ec1880fad_36 d) (later : Nat) (le : d ≤ later) :
    check_907ec1880fad_36 later := reached_later h le
example : ¬ check_907ec1880fad_36 20050430 ∧ check_907ec1880fad_36 20050501 := by
  unfold check_907ec1880fad_36 reached
  decide

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第二十六条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87d5b40165a1_26 := reached 20040101
theorem rule_87d5b40165a1_26 (d : Nat) (h : check_87d5b40165a1_26 d) (later : Nat) (le : d ≤ later) :
    check_87d5b40165a1_26 later := reached_later h le
example : ¬ check_87d5b40165a1_26 20031231 ∧ check_87d5b40165a1_26 20040101 := by
  unfold check_87d5b40165a1_26 reached
  decide

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第三十条（节选）　本条例自2025年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ace1ba4279a_30 := reached 20250101
theorem rule_6ace1ba4279a_30 (d : Nat) (h : check_6ace1ba4279a_30 d) (later : Nat) (le : d ≤ later) :
    check_6ace1ba4279a_30 later := reached_later h le
example : ¬ check_6ace1ba4279a_30 20241231 ∧ check_6ace1ba4279a_30 20250101 := by
  unfold check_6ace1ba4279a_30 reached
  decide

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第七十三条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e50ab69a8e7_73 := reached 20210101
theorem rule_0e50ab69a8e7_73 (d : Nat) (h : check_0e50ab69a8e7_73 d) (later : Nat) (le : d ≤ later) :
    check_0e50ab69a8e7_73 later := reached_later h le
example : ¬ check_0e50ab69a8e7_73 20201231 ∧ check_0e50ab69a8e7_73 20210101 := by
  unfold check_0e50ab69a8e7_73 reached
  decide

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第四十八条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_666ea80f18bf_48 := reached 20240101
theorem rule_666ea80f18bf_48 (d : Nat) (h : check_666ea80f18bf_48 d) (later : Nat) (le : d ≤ later) :
    check_666ea80f18bf_48 later := reached_later h le
example : ¬ check_666ea80f18bf_48 20231231 ∧ check_666ea80f18bf_48 20240101 := by
  unfold check_666ea80f18bf_48 reached
  decide

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第二十二条（节选）　本条例自2004年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c9ecac3a64b9_22 := reached 20040501
theorem rule_c9ecac3a64b9_22 (d : Nat) (h : check_c9ecac3a64b9_22 d) (later : Nat) (le : d ≤ later) :
    check_c9ecac3a64b9_22 later := reached_later h le
example : ¬ check_c9ecac3a64b9_22 20040430 ∧ check_c9ecac3a64b9_22 20040501 := by
  unfold check_c9ecac3a64b9_22 reached
  decide

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第四十二条（节选）　本条例自2009年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4c7f8dc6bba_42 := reached 20091101
theorem rule_d4c7f8dc6bba_42 (d : Nat) (h : check_d4c7f8dc6bba_42 d) (later : Nat) (le : d ≤ later) :
    check_d4c7f8dc6bba_42 later := reached_later h le
example : ¬ check_d4c7f8dc6bba_42 20091031 ∧ check_d4c7f8dc6bba_42 20091101 := by
  unfold check_d4c7f8dc6bba_42 reached
  decide

end LocalLaw.Supplement
