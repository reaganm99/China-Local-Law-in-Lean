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

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第六十一条（节选）　本条例自2013年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d81521eaaf1_61 := reached 20131101
theorem rule_2d81521eaaf1_61 (d : Nat) (h : check_2d81521eaaf1_61 d) (later : Nat) (le : d ≤ later) :
    check_2d81521eaaf1_61 later := reached_later h le
example : ¬ check_2d81521eaaf1_61 20131031 ∧ check_2d81521eaaf1_61 20131101 := by
  unfold check_2d81521eaaf1_61 reached
  decide

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第五十二条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f367c1328ca0_52 := reached 20070101
theorem rule_f367c1328ca0_52 (d : Nat) (h : check_f367c1328ca0_52 d) (later : Nat) (le : d ≤ later) :
    check_f367c1328ca0_52 later := reached_later h le
example : ¬ check_f367c1328ca0_52 20061231 ∧ check_f367c1328ca0_52 20070101 := by
  unfold check_f367c1328ca0_52 reached
  decide

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第三十七条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e237a72c83b_37 := reached 20181001
theorem rule_0e237a72c83b_37 (d : Nat) (h : check_0e237a72c83b_37 d) (later : Nat) (le : d ≤ later) :
    check_0e237a72c83b_37 later := reached_later h le
example : ¬ check_0e237a72c83b_37 20180930 ∧ check_0e237a72c83b_37 20181001 := by
  unfold check_0e237a72c83b_37 reached
  decide

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第四十三条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_161f3c56700e_43 := reached 20141201
theorem rule_161f3c56700e_43 (d : Nat) (h : check_161f3c56700e_43 d) (later : Nat) (le : d ≤ later) :
    check_161f3c56700e_43 later := reached_later h le
example : ¬ check_161f3c56700e_43 20141130 ∧ check_161f3c56700e_43 20141201 := by
  unfold check_161f3c56700e_43 reached
  decide

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第三十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4d6dc9cb056_39 (published day : Nat) := reached published day
theorem rule_e4d6dc9cb056_39 (published d later : Nat) (h : check_e4d6dc9cb056_39 published d) (le : d ≤ later) :
    check_e4d6dc9cb056_39 published later := reached_later h le
example : ¬ check_e4d6dc9cb056_39 20240229 20240228 := by
  unfold check_e4d6dc9cb056_39 reached
  decide
example : check_e4d6dc9cb056_39 20240229 20240229 ∧ check_e4d6dc9cb056_39 20240229 20240301 := by
  unfold check_e4d6dc9cb056_39 reached
  decide

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第四十条（节选）　本条例自2009年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1719c6a94816_40 := reached 20090901
theorem rule_1719c6a94816_40 (d : Nat) (h : check_1719c6a94816_40 d) (later : Nat) (le : d ≤ later) :
    check_1719c6a94816_40 later := reached_later h le
example : ¬ check_1719c6a94816_40 20090831 ∧ check_1719c6a94816_40 20090901 := by
  unfold check_1719c6a94816_40 reached
  decide

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第六十三条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0bbe7789089_63 := reached 20160601
theorem rule_a0bbe7789089_63 (d : Nat) (h : check_a0bbe7789089_63 d) (later : Nat) (le : d ≤ later) :
    check_a0bbe7789089_63 later := reached_later h le
example : ¬ check_a0bbe7789089_63 20160531 ∧ check_a0bbe7789089_63 20160601 := by
  unfold check_a0bbe7789089_63 reached
  decide

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第六十四条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_44737141bb83_64 := reached 20220301
theorem rule_44737141bb83_64 (d : Nat) (h : check_44737141bb83_64 d) (later : Nat) (le : d ≤ later) :
    check_44737141bb83_64 later := reached_later h le
example : ¬ check_44737141bb83_64 20220228 ∧ check_44737141bb83_64 20220301 := by
  unfold check_44737141bb83_64 reached
  decide

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第五十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_228549236539_54 (published day : Nat) := reached published day
theorem rule_228549236539_54 (published d later : Nat) (h : check_228549236539_54 published d) (le : d ≤ later) :
    check_228549236539_54 published later := reached_later h le
example : ¬ check_228549236539_54 20240229 20240228 := by
  unfold check_228549236539_54 reached
  decide
example : check_228549236539_54 20240229 20240229 ∧ check_228549236539_54 20240229 20240301 := by
  unfold check_228549236539_54 reached
  decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第四十九条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7414f8ad09ff_49 := reached 20170101
theorem rule_7414f8ad09ff_49 (d : Nat) (h : check_7414f8ad09ff_49 d) (later : Nat) (le : d ≤ later) :
    check_7414f8ad09ff_49 later := reached_later h le
example : ¬ check_7414f8ad09ff_49 20161231 ∧ check_7414f8ad09ff_49 20170101 := by
  unfold check_7414f8ad09ff_49 reached
  decide

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第二十七条（节选）　本条例自1997年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cfff438c4e64_27 := reached 19970101
theorem rule_cfff438c4e64_27 (d : Nat) (h : check_cfff438c4e64_27 d) (later : Nat) (le : d ≤ later) :
    check_cfff438c4e64_27 later := reached_later h le
example : ¬ check_cfff438c4e64_27 19961231 ∧ check_cfff438c4e64_27 19970101 := by
  unfold check_cfff438c4e64_27 reached
  decide

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第三十七条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95320414b178_37 := reached 20140101
theorem rule_95320414b178_37 (d : Nat) (h : check_95320414b178_37 d) (later : Nat) (le : d ≤ later) :
    check_95320414b178_37 later := reached_later h le
example : ¬ check_95320414b178_37 20131231 ∧ check_95320414b178_37 20140101 := by
  unfold check_95320414b178_37 reached
  decide

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第二十六条（节选）　本条例自2003年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d005060d1f86_26 := reached 20031001
theorem rule_d005060d1f86_26 (d : Nat) (h : check_d005060d1f86_26 d) (later : Nat) (le : d ≤ later) :
    check_d005060d1f86_26 later := reached_later h le
example : ¬ check_d005060d1f86_26 20030930 ∧ check_d005060d1f86_26 20031001 := by
  unfold check_d005060d1f86_26 reached
  decide

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第五十六条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1aa3b7c3a431_56 := reached 20120701
theorem rule_1aa3b7c3a431_56 (d : Nat) (h : check_1aa3b7c3a431_56 d) (later : Nat) (le : d ≤ later) :
    check_1aa3b7c3a431_56 later := reached_later h le
example : ¬ check_1aa3b7c3a431_56 20120630 ∧ check_1aa3b7c3a431_56 20120701 := by
  unfold check_1aa3b7c3a431_56 reached
  decide

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第三十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7b5c707d80f_30 (published day : Nat) := reached published day
theorem rule_d7b5c707d80f_30 (published d later : Nat) (h : check_d7b5c707d80f_30 published d) (le : d ≤ later) :
    check_d7b5c707d80f_30 published later := reached_later h le
example : ¬ check_d7b5c707d80f_30 20240229 20240228 := by
  unfold check_d7b5c707d80f_30 reached
  decide
example : check_d7b5c707d80f_30 20240229 20240229 ∧ check_d7b5c707d80f_30 20240229 20240301 := by
  unfold check_d7b5c707d80f_30 reached
  decide

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第五十条（节选）　本条例自2018年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9fd83f97aa05_50 := reached 20180601
theorem rule_9fd83f97aa05_50 (d : Nat) (h : check_9fd83f97aa05_50 d) (later : Nat) (le : d ≤ later) :
    check_9fd83f97aa05_50 later := reached_later h le
example : ¬ check_9fd83f97aa05_50 20180531 ∧ check_9fd83f97aa05_50 20180601 := by
  unfold check_9fd83f97aa05_50 reached
  decide

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第五十二条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_017f367cf7cb_52 := reached 20120501
theorem rule_017f367cf7cb_52 (d : Nat) (h : check_017f367cf7cb_52 d) (later : Nat) (le : d ≤ later) :
    check_017f367cf7cb_52 later := reached_later h le
example : ¬ check_017f367cf7cb_52 20120430 ∧ check_017f367cf7cb_52 20120501 := by
  unfold check_017f367cf7cb_52 reached
  decide

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第二十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e30e448815a4_24 (published day : Nat) := reached published day
theorem rule_e30e448815a4_24 (published d later : Nat) (h : check_e30e448815a4_24 published d) (le : d ≤ later) :
    check_e30e448815a4_24 published later := reached_later h le
example : ¬ check_e30e448815a4_24 20240229 20240228 := by
  unfold check_e30e448815a4_24 reached
  decide
example : check_e30e448815a4_24 20240229 20240229 ∧ check_e30e448815a4_24 20240229 20240301 := by
  unfold check_e30e448815a4_24 reached
  decide

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第四十五条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_980be898e706_45 := reached 20250301
theorem rule_980be898e706_45 (d : Nat) (h : check_980be898e706_45 d) (later : Nat) (le : d ≤ later) :
    check_980be898e706_45 later := reached_later h le
example : ¬ check_980be898e706_45 20250228 ∧ check_980be898e706_45 20250301 := by
  unfold check_980be898e706_45 reached
  decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第八十二条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f620ce6e5e2_82 := reached 20121001
theorem rule_6f620ce6e5e2_82 (d : Nat) (h : check_6f620ce6e5e2_82 d) (later : Nat) (le : d ≤ later) :
    check_6f620ce6e5e2_82 later := reached_later h le
example : ¬ check_6f620ce6e5e2_82 20120930 ∧ check_6f620ce6e5e2_82 20121001 := by
  unfold check_6f620ce6e5e2_82 reached
  decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第六十五条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b111b306bc3f_65 := reached 20180301
theorem rule_b111b306bc3f_65 (d : Nat) (h : check_b111b306bc3f_65 d) (later : Nat) (le : d ≤ later) :
    check_b111b306bc3f_65 later := reached_later h le
example : ¬ check_b111b306bc3f_65 20180228 ∧ check_b111b306bc3f_65 20180301 := by
  unfold check_b111b306bc3f_65 reached
  decide

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第四十三条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4cf6228e3d8f_43 := reached 20250101
theorem rule_4cf6228e3d8f_43 (d : Nat) (h : check_4cf6228e3d8f_43 d) (later : Nat) (le : d ≤ later) :
    check_4cf6228e3d8f_43 later := reached_later h le
example : ¬ check_4cf6228e3d8f_43 20241231 ∧ check_4cf6228e3d8f_43 20250101 := by
  unfold check_4cf6228e3d8f_43 reached
  decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第七十三条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d9d8aef24565_73 := reached 20090101
theorem rule_d9d8aef24565_73 (d : Nat) (h : check_d9d8aef24565_73 d) (later : Nat) (le : d ≤ later) :
    check_d9d8aef24565_73 later := reached_later h le
example : ¬ check_d9d8aef24565_73 20081231 ∧ check_d9d8aef24565_73 20090101 := by
  unfold check_d9d8aef24565_73 reached
  decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第六十五条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e12f1ac97a7b_65 := reached 20181001
theorem rule_e12f1ac97a7b_65 (d : Nat) (h : check_e12f1ac97a7b_65 d) (later : Nat) (le : d ≤ later) :
    check_e12f1ac97a7b_65 later := reached_later h le
example : ¬ check_e12f1ac97a7b_65 20180930 ∧ check_e12f1ac97a7b_65 20181001 := by
  unfold check_e12f1ac97a7b_65 reached
  decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第八十一条（节选）　本条例自2015年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf45389dc0e3_81 := reached 20150701
theorem rule_bf45389dc0e3_81 (d : Nat) (h : check_bf45389dc0e3_81 d) (later : Nat) (le : d ≤ later) :
    check_bf45389dc0e3_81 later := reached_later h le
example : ¬ check_bf45389dc0e3_81 20150630 ∧ check_bf45389dc0e3_81 20150701 := by
  unfold check_bf45389dc0e3_81 reached
  decide

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第二十七条（节选）　本条例自2018年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3812f88f3c4d_27 := reached 20180101
theorem rule_3812f88f3c4d_27 (d : Nat) (h : check_3812f88f3c4d_27 d) (later : Nat) (le : d ≤ later) :
    check_3812f88f3c4d_27 later := reached_later h le
example : ¬ check_3812f88f3c4d_27 20171231 ∧ check_3812f88f3c4d_27 20180101 := by
  unfold check_3812f88f3c4d_27 reached
  decide

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第四十条（节选）　本条例自2007年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e9b7ef3c1a1_40 := reached 20071201
theorem rule_3e9b7ef3c1a1_40 (d : Nat) (h : check_3e9b7ef3c1a1_40 d) (later : Nat) (le : d ≤ later) :
    check_3e9b7ef3c1a1_40 later := reached_later h le
example : ¬ check_3e9b7ef3c1a1_40 20071130 ∧ check_3e9b7ef3c1a1_40 20071201 := by
  unfold check_3e9b7ef3c1a1_40 reached
  decide

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第五十二条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10edd4804f41_52 := reached 20250701
theorem rule_10edd4804f41_52 (d : Nat) (h : check_10edd4804f41_52 d) (later : Nat) (le : d ≤ later) :
    check_10edd4804f41_52 later := reached_later h le
example : ¬ check_10edd4804f41_52 20250630 ∧ check_10edd4804f41_52 20250701 := by
  unfold check_10edd4804f41_52 reached
  decide

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第八十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_797d3d25c0f4_85 (published day : Nat) := reached published day
theorem rule_797d3d25c0f4_85 (published d later : Nat) (h : check_797d3d25c0f4_85 published d) (le : d ≤ later) :
    check_797d3d25c0f4_85 published later := reached_later h le
example : ¬ check_797d3d25c0f4_85 20240229 20240228 := by
  unfold check_797d3d25c0f4_85 reached
  decide
example : check_797d3d25c0f4_85 20240229 20240229 ∧ check_797d3d25c0f4_85 20240229 20240301 := by
  unfold check_797d3d25c0f4_85 reached
  decide

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第三十六条（节选）　本条例自1991年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a56f8a6a5c0d_36 := reached 19910501
theorem rule_a56f8a6a5c0d_36 (d : Nat) (h : check_a56f8a6a5c0d_36 d) (later : Nat) (le : d ≤ later) :
    check_a56f8a6a5c0d_36 later := reached_later h le
example : ¬ check_a56f8a6a5c0d_36 19910430 ∧ check_a56f8a6a5c0d_36 19910501 := by
  unfold check_a56f8a6a5c0d_36 reached
  decide

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第五十二条（节选）　本条例自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ca409835cf5_52 := reached 20060501
theorem rule_1ca409835cf5_52 (d : Nat) (h : check_1ca409835cf5_52 d) (later : Nat) (le : d ≤ later) :
    check_1ca409835cf5_52 later := reached_later h le
example : ¬ check_1ca409835cf5_52 20060430 ∧ check_1ca409835cf5_52 20060501 := by
  unfold check_1ca409835cf5_52 reached
  decide

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第三十七条（节选）　本条例自2006年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4717c4274ad_37 := reached 20060901
theorem rule_e4717c4274ad_37 (d : Nat) (h : check_e4717c4274ad_37 d) (later : Nat) (le : d ≤ later) :
    check_e4717c4274ad_37 later := reached_later h le
example : ¬ check_e4717c4274ad_37 20060831 ∧ check_e4717c4274ad_37 20060901 := by
  unfold check_e4717c4274ad_37 reached
  decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第五十七条（节选）　本条例自1996年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_05dc7d1961b0_57 := reached 19960301
theorem rule_05dc7d1961b0_57 (d : Nat) (h : check_05dc7d1961b0_57 d) (later : Nat) (le : d ≤ later) :
    check_05dc7d1961b0_57 later := reached_later h le
example : ¬ check_05dc7d1961b0_57 19960229 ∧ check_05dc7d1961b0_57 19960301 := by
  unfold check_05dc7d1961b0_57 reached
  decide

/- 《江西省自然资源监督检查条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3abf12339d3
原文节选
第十八条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b5ac868be2cc_18 := reached 20250701
theorem rule_b5ac868be2cc_18 (d : Nat) (h : check_b5ac868be2cc_18 d) (later : Nat) (le : d ≤ later) :
    check_b5ac868be2cc_18 later := reached_later h le
example : ¬ check_b5ac868be2cc_18 20250630 ∧ check_b5ac868be2cc_18 20250701 := by
  unfold check_b5ac868be2cc_18 reached
  decide

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第三十三条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa4bd11ffd86_33 := reached 20130101
theorem rule_aa4bd11ffd86_33 (d : Nat) (h : check_aa4bd11ffd86_33 d) (later : Nat) (le : d ≤ later) :
    check_aa4bd11ffd86_33 later := reached_later h le
example : ¬ check_aa4bd11ffd86_33 20121231 ∧ check_aa4bd11ffd86_33 20130101 := by
  unfold check_aa4bd11ffd86_33 reached
  decide

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第四十四条（节选）　本条例自1999年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43fb2cfbb66b_44 := reached 19991001
theorem rule_43fb2cfbb66b_44 (d : Nat) (h : check_43fb2cfbb66b_44 d) (later : Nat) (le : d ≤ later) :
    check_43fb2cfbb66b_44 later := reached_later h le
example : ¬ check_43fb2cfbb66b_44 19990930 ∧ check_43fb2cfbb66b_44 19991001 := by
  unfold check_43fb2cfbb66b_44 reached
  decide

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第三十一条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_423aa4a7cf33_31 := reached 20091001
theorem rule_423aa4a7cf33_31 (d : Nat) (h : check_423aa4a7cf33_31 d) (later : Nat) (le : d ≤ later) :
    check_423aa4a7cf33_31 later := reached_later h le
example : ¬ check_423aa4a7cf33_31 20090930 ∧ check_423aa4a7cf33_31 20091001 := by
  unfold check_423aa4a7cf33_31 reached
  decide

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第三十五条（节选）　本条例自2001年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2df9c29578e6_35 := reached 20011201
theorem rule_2df9c29578e6_35 (d : Nat) (h : check_2df9c29578e6_35 d) (later : Nat) (le : d ≤ later) :
    check_2df9c29578e6_35 later := reached_later h le
example : ¬ check_2df9c29578e6_35 20011130 ∧ check_2df9c29578e6_35 20011201 := by
  unfold check_2df9c29578e6_35 reached
  decide

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第三十五条（节选）　本条例自2002年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b6d3b098901_35 := reached 20021201
theorem rule_8b6d3b098901_35 (d : Nat) (h : check_8b6d3b098901_35 d) (later : Nat) (le : d ≤ later) :
    check_8b6d3b098901_35 later := reached_later h le
example : ¬ check_8b6d3b098901_35 20021130 ∧ check_8b6d3b098901_35 20021201 := by
  unfold check_8b6d3b098901_35 reached
  decide

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第三十七条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81daaf1c6ef2_37 := reached 20130301
theorem rule_81daaf1c6ef2_37 (d : Nat) (h : check_81daaf1c6ef2_37 d) (later : Nat) (le : d ≤ later) :
    check_81daaf1c6ef2_37 later := reached_later h le
example : ¬ check_81daaf1c6ef2_37 20130228 ∧ check_81daaf1c6ef2_37 20130301 := by
  unfold check_81daaf1c6ef2_37 reached
  decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第五十八条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16f0dc247c9c_58 := reached 20111001
theorem rule_16f0dc247c9c_58 (d : Nat) (h : check_16f0dc247c9c_58 d) (later : Nat) (le : d ≤ later) :
    check_16f0dc247c9c_58 later := reached_later h le
example : ¬ check_16f0dc247c9c_58 20110930 ∧ check_16f0dc247c9c_58 20111001 := by
  unfold check_16f0dc247c9c_58 reached
  decide

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第二十四条（节选）　本办法自2006年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_def7f30fb3e0_24 := reached 20061101
theorem rule_def7f30fb3e0_24 (d : Nat) (h : check_def7f30fb3e0_24 d) (later : Nat) (le : d ≤ later) :
    check_def7f30fb3e0_24 later := reached_later h le
example : ¬ check_def7f30fb3e0_24 20061031 ∧ check_def7f30fb3e0_24 20061101 := by
  unfold check_def7f30fb3e0_24 reached
  decide

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第五十三条（节选）　本条例自2007年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee0c0e3e8790_53 := reached 20070701
theorem rule_ee0c0e3e8790_53 (d : Nat) (h : check_ee0c0e3e8790_53 d) (later : Nat) (le : d ≤ later) :
    check_ee0c0e3e8790_53 later := reached_later h le
example : ¬ check_ee0c0e3e8790_53 20070630 ∧ check_ee0c0e3e8790_53 20070701 := by
  unfold check_ee0c0e3e8790_53 reached
  decide

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第三十九条（节选）　本条例自2002年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a9f5c93d8fb4_39 := reached 20021101
theorem rule_a9f5c93d8fb4_39 (d : Nat) (h : check_a9f5c93d8fb4_39 d) (later : Nat) (le : d ≤ later) :
    check_a9f5c93d8fb4_39 later := reached_later h le
example : ¬ check_a9f5c93d8fb4_39 20021031 ∧ check_a9f5c93d8fb4_39 20021101 := by
  unfold check_a9f5c93d8fb4_39 reached
  decide

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第五十八条（节选）　本条例自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_116bace29055_58 := reached 20150901
theorem rule_116bace29055_58 (d : Nat) (h : check_116bace29055_58 d) (later : Nat) (le : d ≤ later) :
    check_116bace29055_58 later := reached_later h le
example : ¬ check_116bace29055_58 20150831 ∧ check_116bace29055_58 20150901 := by
  unfold check_116bace29055_58 reached
  decide

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第五十八条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b335a1bc4d0c_58 := reached 20170501
theorem rule_b335a1bc4d0c_58 (d : Nat) (h : check_b335a1bc4d0c_58 d) (later : Nat) (le : d ≤ later) :
    check_b335a1bc4d0c_58 later := reached_later h le
example : ¬ check_b335a1bc4d0c_58 20170430 ∧ check_b335a1bc4d0c_58 20170501 := by
  unfold check_b335a1bc4d0c_58 reached
  decide

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b01f28c022a5_31 (published day : Nat) := reached published day
theorem rule_b01f28c022a5_31 (published d later : Nat) (h : check_b01f28c022a5_31 published d) (le : d ≤ later) :
    check_b01f28c022a5_31 published later := reached_later h le
example : ¬ check_b01f28c022a5_31 20240229 20240228 := by
  unfold check_b01f28c022a5_31 reached
  decide
example : check_b01f28c022a5_31 20240229 20240229 ∧ check_b01f28c022a5_31 20240229 20240301 := by
  unfold check_b01f28c022a5_31 reached
  decide

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第四十五条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f49e4e0b1b01_45 := reached 20090101
theorem rule_f49e4e0b1b01_45 (d : Nat) (h : check_f49e4e0b1b01_45 d) (later : Nat) (le : d ≤ later) :
    check_f49e4e0b1b01_45 later := reached_later h le
example : ¬ check_f49e4e0b1b01_45 20081231 ∧ check_f49e4e0b1b01_45 20090101 := by
  unfold check_f49e4e0b1b01_45 reached
  decide

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第五十七条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ec50cc93b5b7_57 := reached 20120501
theorem rule_ec50cc93b5b7_57 (d : Nat) (h : check_ec50cc93b5b7_57 d) (later : Nat) (le : d ≤ later) :
    check_ec50cc93b5b7_57 later := reached_later h le
example : ¬ check_ec50cc93b5b7_57 20120430 ∧ check_ec50cc93b5b7_57 20120501 := by
  unfold check_ec50cc93b5b7_57 reached
  decide

end LocalLaw.Supplement
