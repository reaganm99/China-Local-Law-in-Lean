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

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第四十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2916068213cd_45 := reached 20180101
theorem rule_2916068213cd_45 (d : Nat) (h : check_2916068213cd_45 d) (later : Nat) (le : d ≤ later) :
    check_2916068213cd_45 later := reached_later h le
example : ¬ check_2916068213cd_45 20171231 ∧ check_2916068213cd_45 20180101 := by
  unfold check_2916068213cd_45 reached
  decide

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第三十五条（节选）　本条例自2002年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1194d1dd4b28_35 := reached 20020301
theorem rule_1194d1dd4b28_35 (d : Nat) (h : check_1194d1dd4b28_35 d) (later : Nat) (le : d ≤ later) :
    check_1194d1dd4b28_35 later := reached_later h le
example : ¬ check_1194d1dd4b28_35 20020228 ∧ check_1194d1dd4b28_35 20020301 := by
  unfold check_1194d1dd4b28_35 reached
  decide

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第二十条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a8312104dc2c_20 := reached 20160701
theorem rule_a8312104dc2c_20 (d : Nat) (h : check_a8312104dc2c_20 d) (later : Nat) (le : d ≤ later) :
    check_a8312104dc2c_20 later := reached_later h le
example : ¬ check_a8312104dc2c_20 20160630 ∧ check_a8312104dc2c_20 20160701 := by
  unfold check_a8312104dc2c_20 reached
  decide

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第二十五条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d40ee9839b61_25 := reached 20140101
theorem rule_d40ee9839b61_25 (d : Nat) (h : check_d40ee9839b61_25 d) (later : Nat) (le : d ≤ later) :
    check_d40ee9839b61_25 later := reached_later h le
example : ¬ check_d40ee9839b61_25 20131231 ∧ check_d40ee9839b61_25 20140101 := by
  unfold check_d40ee9839b61_25 reached
  decide

/- 《湖南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26412794c91
原文节选
第二十五条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6454d1955f5a_25 := reached 20230101
theorem rule_6454d1955f5a_25 (d : Nat) (h : check_6454d1955f5a_25 d) (later : Nat) (le : d ≤ later) :
    check_6454d1955f5a_25 later := reached_later h le
example : ¬ check_6454d1955f5a_25 20221231 ∧ check_6454d1955f5a_25 20230101 := by
  unfold check_6454d1955f5a_25 reached
  decide

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第四十二条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42ec4a660a56_42 := reached 20200801
theorem rule_42ec4a660a56_42 (d : Nat) (h : check_42ec4a660a56_42 d) (later : Nat) (le : d ≤ later) :
    check_42ec4a660a56_42 later := reached_later h le
example : ¬ check_42ec4a660a56_42 20200731 ∧ check_42ec4a660a56_42 20200801 := by
  unfold check_42ec4a660a56_42 reached
  decide

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第四十三条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3165bd450e6_43 := reached 20150301
theorem rule_a3165bd450e6_43 (d : Nat) (h : check_a3165bd450e6_43 d) (later : Nat) (le : d ≤ later) :
    check_a3165bd450e6_43 later := reached_later h le
example : ¬ check_a3165bd450e6_43 20150228 ∧ check_a3165bd450e6_43 20150301 := by
  unfold check_a3165bd450e6_43 reached
  decide

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第二十六条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_402b560b7c07_26 := reached 20150101
theorem rule_402b560b7c07_26 (d : Nat) (h : check_402b560b7c07_26 d) (later : Nat) (le : d ≤ later) :
    check_402b560b7c07_26 later := reached_later h le
example : ¬ check_402b560b7c07_26 20141231 ∧ check_402b560b7c07_26 20150101 := by
  unfold check_402b560b7c07_26 reached
  decide

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第三十五条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06004adb6b71_35 := reached 20150501
theorem rule_06004adb6b71_35 (d : Nat) (h : check_06004adb6b71_35 d) (later : Nat) (le : d ≤ later) :
    check_06004adb6b71_35 later := reached_later h le
example : ¬ check_06004adb6b71_35 20150430 ∧ check_06004adb6b71_35 20150501 := by
  unfold check_06004adb6b71_35 reached
  decide

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第二十四条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_78973d791531_24 := reached 20170101
theorem rule_78973d791531_24 (d : Nat) (h : check_78973d791531_24 d) (later : Nat) (le : d ≤ later) :
    check_78973d791531_24 later := reached_later h le
example : ¬ check_78973d791531_24 20161231 ∧ check_78973d791531_24 20170101 := by
  unfold check_78973d791531_24 reached
  decide

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第二十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b30b4b9e108_29 (published day : Nat) := reached published day
theorem rule_6b30b4b9e108_29 (published d later : Nat) (h : check_6b30b4b9e108_29 published d) (le : d ≤ later) :
    check_6b30b4b9e108_29 published later := reached_later h le
example : ¬ check_6b30b4b9e108_29 20240229 20240228 := by
  unfold check_6b30b4b9e108_29 reached
  decide
example : check_6b30b4b9e108_29 20240229 20240229 ∧ check_6b30b4b9e108_29 20240229 20240301 := by
  unfold check_6b30b4b9e108_29 reached
  decide

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第二十一条（节选）　本规定自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89b11d5aa2ba_21 := reached 20190101
theorem rule_89b11d5aa2ba_21 (d : Nat) (h : check_89b11d5aa2ba_21 d) (later : Nat) (le : d ≤ later) :
    check_89b11d5aa2ba_21 later := reached_later h le
example : ¬ check_89b11d5aa2ba_21 20181231 ∧ check_89b11d5aa2ba_21 20190101 := by
  unfold check_89b11d5aa2ba_21 reached
  decide

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第三十一条（节选）　本规则自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c4c3da238b9_31 := reached 20160301
theorem rule_6c4c3da238b9_31 (d : Nat) (h : check_6c4c3da238b9_31 d) (later : Nat) (le : d ≤ later) :
    check_6c4c3da238b9_31 later := reached_later h le
example : ¬ check_6c4c3da238b9_31 20160229 ∧ check_6c4c3da238b9_31 20160301 := by
  unfold check_6c4c3da238b9_31 reached
  decide

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第六十一条（节选）　本规则自1994年3月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af71b7de1f3a_61 := reached 19940315
theorem rule_af71b7de1f3a_61 (d : Nat) (h : check_af71b7de1f3a_61 d) (later : Nat) (le : d ≤ later) :
    check_af71b7de1f3a_61 later := reached_later h le
example : ¬ check_af71b7de1f3a_61 19940314 ∧ check_af71b7de1f3a_61 19940315 := by
  unfold check_af71b7de1f3a_61 reached
  decide

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第四十四条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_44b241a4025d_44 := reached 20090301
theorem rule_44b241a4025d_44 (d : Nat) (h : check_44b241a4025d_44 d) (later : Nat) (le : d ≤ later) :
    check_44b241a4025d_44 later := reached_later h le
example : ¬ check_44b241a4025d_44 20090228 ∧ check_44b241a4025d_44 20090301 := by
  unfold check_44b241a4025d_44 reached
  decide

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第五十一条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89b834292f78_51 := reached 20120501
theorem rule_89b834292f78_51 (d : Nat) (h : check_89b834292f78_51 d) (later : Nat) (le : d ≤ later) :
    check_89b834292f78_51 later := reached_later h le
example : ¬ check_89b834292f78_51 20120430 ∧ check_89b834292f78_51 20120501 := by
  unfold check_89b834292f78_51 reached
  decide

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第二十条（节选）　本条例自1997年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_673dbdadd69f_20 := reached 19970301
theorem rule_673dbdadd69f_20 (d : Nat) (h : check_673dbdadd69f_20 d) (later : Nat) (le : d ≤ later) :
    check_673dbdadd69f_20 later := reached_later h le
example : ¬ check_673dbdadd69f_20 19970228 ∧ check_673dbdadd69f_20 19970301 := by
  unfold check_673dbdadd69f_20 reached
  decide

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第三十八条（节选）　本条例自2012年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b53a8b4113ec_38 := reached 20120801
theorem rule_b53a8b4113ec_38 (d : Nat) (h : check_b53a8b4113ec_38 d) (later : Nat) (le : d ≤ later) :
    check_b53a8b4113ec_38 later := reached_later h le
example : ¬ check_b53a8b4113ec_38 20120731 ∧ check_b53a8b4113ec_38 20120801 := by
  unfold check_b53a8b4113ec_38 reached
  decide

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第三十八条（节选）　本条例自2007年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_45a90e957fdf_38 := reached 20070601
theorem rule_45a90e957fdf_38 (d : Nat) (h : check_45a90e957fdf_38 d) (later : Nat) (le : d ≤ later) :
    check_45a90e957fdf_38 later := reached_later h le
example : ¬ check_45a90e957fdf_38 20070531 ∧ check_45a90e957fdf_38 20070601 := by
  unfold check_45a90e957fdf_38 reached
  decide

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第三十六条（节选）　本条例自2003年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0da9261f43f9_36 := reached 20030201
theorem rule_0da9261f43f9_36 (d : Nat) (h : check_0da9261f43f9_36 d) (later : Nat) (le : d ≤ later) :
    check_0da9261f43f9_36 later := reached_later h le
example : ¬ check_0da9261f43f9_36 20030131 ∧ check_0da9261f43f9_36 20030201 := by
  unfold check_0da9261f43f9_36 reached
  decide

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第三十三条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c4cde2b26c8_33 := reached 20060301
theorem rule_3c4cde2b26c8_33 (d : Nat) (h : check_3c4cde2b26c8_33 d) (later : Nat) (le : d ≤ later) :
    check_3c4cde2b26c8_33 later := reached_later h le
example : ¬ check_3c4cde2b26c8_33 20060228 ∧ check_3c4cde2b26c8_33 20060301 := by
  unfold check_3c4cde2b26c8_33 reached
  decide

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第四十条（节选）　本条例自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_869b89dc5a13_40 := reached 20050301
theorem rule_869b89dc5a13_40 (d : Nat) (h : check_869b89dc5a13_40 d) (later : Nat) (le : d ≤ later) :
    check_869b89dc5a13_40 later := reached_later h le
example : ¬ check_869b89dc5a13_40 20050228 ∧ check_869b89dc5a13_40 20050301 := by
  unfold check_869b89dc5a13_40 reached
  decide

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第四十一条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34028403cd11_41 := reached 20110501
theorem rule_34028403cd11_41 (d : Nat) (h : check_34028403cd11_41 d) (later : Nat) (le : d ≤ later) :
    check_34028403cd11_41 later := reached_later h le
example : ¬ check_34028403cd11_41 20110430 ∧ check_34028403cd11_41 20110501 := by
  unfold check_34028403cd11_41 reached
  decide

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第三十六条（节选）　本条例自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2190882a59d1_36 := reached 20051201
theorem rule_2190882a59d1_36 (d : Nat) (h : check_2190882a59d1_36 d) (later : Nat) (le : d ≤ later) :
    check_2190882a59d1_36 later := reached_later h le
example : ¬ check_2190882a59d1_36 20051130 ∧ check_2190882a59d1_36 20051201 := by
  unfold check_2190882a59d1_36 reached
  decide

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第六十五条（节选）　本条例自2008年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_937e2cef25da_65 := reached 20080901
theorem rule_937e2cef25da_65 (d : Nat) (h : check_937e2cef25da_65 d) (later : Nat) (le : d ≤ later) :
    check_937e2cef25da_65 later := reached_later h le
example : ¬ check_937e2cef25da_65 20080831 ∧ check_937e2cef25da_65 20080901 := by
  unfold check_937e2cef25da_65 reached
  decide

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第二十五条（节选）　本规定自1996年3月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4ca434741c2d_25 := reached 19960315
theorem rule_4ca434741c2d_25 (d : Nat) (h : check_4ca434741c2d_25 d) (later : Nat) (le : d ≤ later) :
    check_4ca434741c2d_25 later := reached_later h le
example : ¬ check_4ca434741c2d_25 19960314 ∧ check_4ca434741c2d_25 19960315 := by
  unfold check_4ca434741c2d_25 reached
  decide

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第二十三条（节选）　本规定自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6363cb16537e_23 := reached 20260101
theorem rule_6363cb16537e_23 (d : Nat) (h : check_6363cb16537e_23 d) (later : Nat) (le : d ≤ later) :
    check_6363cb16537e_23 later := reached_later h le
example : ¬ check_6363cb16537e_23 20251231 ∧ check_6363cb16537e_23 20260101 := by
  unfold check_6363cb16537e_23 reached
  decide

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7d17c1adf523_27 (published day : Nat) := reached published day
theorem rule_7d17c1adf523_27 (published d later : Nat) (h : check_7d17c1adf523_27 published d) (le : d ≤ later) :
    check_7d17c1adf523_27 published later := reached_later h le
example : ¬ check_7d17c1adf523_27 20240229 20240228 := by
  unfold check_7d17c1adf523_27 reached
  decide
example : check_7d17c1adf523_27 20240229 20240229 ∧ check_7d17c1adf523_27 20240229 20240301 := by
  unfold check_7d17c1adf523_27 reached
  decide

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第三十三条（节选）　本条例自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1cfac0445d67_33 := reached 20070301
theorem rule_1cfac0445d67_33 (d : Nat) (h : check_1cfac0445d67_33 d) (later : Nat) (le : d ≤ later) :
    check_1cfac0445d67_33 later := reached_later h le
example : ¬ check_1cfac0445d67_33 20070228 ∧ check_1cfac0445d67_33 20070301 := by
  unfold check_1cfac0445d67_33 reached
  decide

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第三十六条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5139f0d95453_36 := reached 19980101
theorem rule_5139f0d95453_36 (d : Nat) (h : check_5139f0d95453_36 d) (later : Nat) (le : d ≤ later) :
    check_5139f0d95453_36 later := reached_later h le
example : ¬ check_5139f0d95453_36 19971231 ∧ check_5139f0d95453_36 19980101 := by
  unfold check_5139f0d95453_36 reached
  decide

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第六十六条（节选）　本条例自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc8a9b27dd84_66 := reached 20010301
theorem rule_fc8a9b27dd84_66 (d : Nat) (h : check_fc8a9b27dd84_66 d) (later : Nat) (le : d ≤ later) :
    check_fc8a9b27dd84_66 later := reached_later h le
example : ¬ check_fc8a9b27dd84_66 20010228 ∧ check_fc8a9b27dd84_66 20010301 := by
  unfold check_fc8a9b27dd84_66 reached
  decide

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第五十条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3267d4dc36fb_50 := reached 20221001
theorem rule_3267d4dc36fb_50 (d : Nat) (h : check_3267d4dc36fb_50 d) (later : Nat) (le : d ≤ later) :
    check_3267d4dc36fb_50 later := reached_later h le
example : ¬ check_3267d4dc36fb_50 20220930 ∧ check_3267d4dc36fb_50 20221001 := by
  unfold check_3267d4dc36fb_50 reached
  decide

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第六十条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c80f74b9c063_60 := reached 20170801
theorem rule_c80f74b9c063_60 (d : Nat) (h : check_c80f74b9c063_60 d) (later : Nat) (le : d ≤ later) :
    check_c80f74b9c063_60 later := reached_later h le
example : ¬ check_c80f74b9c063_60 20170731 ∧ check_c80f74b9c063_60 20170801 := by
  unfold check_c80f74b9c063_60 reached
  decide

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第二十二条（节选）　本条例自1997年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76d5e200440f_22 := reached 19970401
theorem rule_76d5e200440f_22 (d : Nat) (h : check_76d5e200440f_22 d) (later : Nat) (le : d ≤ later) :
    check_76d5e200440f_22 later := reached_later h le
example : ¬ check_76d5e200440f_22 19970331 ∧ check_76d5e200440f_22 19970401 := by
  unfold check_76d5e200440f_22 reached
  decide

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文节选
第二十三条（节选）　本条例自1996年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5265bac1856e_23 := reached 19961001
theorem rule_5265bac1856e_23 (d : Nat) (h : check_5265bac1856e_23 d) (later : Nat) (le : d ≤ later) :
    check_5265bac1856e_23 later := reached_later h le
example : ¬ check_5265bac1856e_23 19960930 ∧ check_5265bac1856e_23 19961001 := by
  unfold check_5265bac1856e_23 reached
  decide

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第二十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4dcc74973216_25 (published day : Nat) := reached published day
theorem rule_4dcc74973216_25 (published d later : Nat) (h : check_4dcc74973216_25 published d) (le : d ≤ later) :
    check_4dcc74973216_25 published later := reached_later h le
example : ¬ check_4dcc74973216_25 20240229 20240228 := by
  unfold check_4dcc74973216_25 reached
  decide
example : check_4dcc74973216_25 20240229 20240229 ∧ check_4dcc74973216_25 20240229 20240301 := by
  unfold check_4dcc74973216_25 reached
  decide

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第三十六条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a23e6517915b_36 := reached 20111001
theorem rule_a23e6517915b_36 (d : Nat) (h : check_a23e6517915b_36 d) (later : Nat) (le : d ≤ later) :
    check_a23e6517915b_36 later := reached_later h le
example : ¬ check_a23e6517915b_36 20110930 ∧ check_a23e6517915b_36 20111001 := by
  unfold check_a23e6517915b_36 reached
  decide

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第五十四条（节选）　本条例自2003年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_154248f7cd84_54 := reached 20030301
theorem rule_154248f7cd84_54 (d : Nat) (h : check_154248f7cd84_54 d) (later : Nat) (le : d ≤ later) :
    check_154248f7cd84_54 later := reached_later h le
example : ¬ check_154248f7cd84_54 20030228 ∧ check_154248f7cd84_54 20030301 := by
  unfold check_154248f7cd84_54 reached
  decide

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第四十条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f247cf0f2efd_40 := reached 20170601
theorem rule_f247cf0f2efd_40 (d : Nat) (h : check_f247cf0f2efd_40 d) (later : Nat) (le : d ≤ later) :
    check_f247cf0f2efd_40 later := reached_later h le
example : ¬ check_f247cf0f2efd_40 20170531 ∧ check_f247cf0f2efd_40 20170601 := by
  unfold check_f247cf0f2efd_40 reached
  decide

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第五十五条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a33ab50857a3_55 := reached 20220901
theorem rule_a33ab50857a3_55 (d : Nat) (h : check_a33ab50857a3_55 d) (later : Nat) (le : d ≤ later) :
    check_a33ab50857a3_55 later := reached_later h le
example : ¬ check_a33ab50857a3_55 20220831 ∧ check_a33ab50857a3_55 20220901 := by
  unfold check_a33ab50857a3_55 reached
  decide

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第五十九条（节选）　本办法自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_86fa7b368847_59 := reached 20100901
theorem rule_86fa7b368847_59 (d : Nat) (h : check_86fa7b368847_59 d) (later : Nat) (le : d ≤ later) :
    check_86fa7b368847_59 later := reached_later h le
example : ¬ check_86fa7b368847_59 20100831 ∧ check_86fa7b368847_59 20100901 := by
  unfold check_86fa7b368847_59 reached
  decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第四十二条（节选）　本办法自2011年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e41c11b29d9b_42 := reached 20110701
theorem rule_e41c11b29d9b_42 (d : Nat) (h : check_e41c11b29d9b_42 d) (later : Nat) (le : d ≤ later) :
    check_e41c11b29d9b_42 later := reached_later h le
example : ¬ check_e41c11b29d9b_42 20110630 ∧ check_e41c11b29d9b_42 20110701 := by
  unfold check_e41c11b29d9b_42 reached
  decide

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第二十六条（节选）　本办法自2003年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a645d43621d8_26 := reached 20030301
theorem rule_a645d43621d8_26 (d : Nat) (h : check_a645d43621d8_26 d) (later : Nat) (le : d ≤ later) :
    check_a645d43621d8_26 later := reached_later h le
example : ¬ check_a645d43621d8_26 20030228 ∧ check_a645d43621d8_26 20030301 := by
  unfold check_a645d43621d8_26 reached
  decide

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第三十八条（节选）　本办法自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34628f8b2e6d_38 := reached 20021001
theorem rule_34628f8b2e6d_38 (d : Nat) (h : check_34628f8b2e6d_38 d) (later : Nat) (le : d ≤ later) :
    check_34628f8b2e6d_38 later := reached_later h le
example : ¬ check_34628f8b2e6d_38 20020930 ∧ check_34628f8b2e6d_38 20021001 := by
  unfold check_34628f8b2e6d_38 reached
  decide

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第二十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0850954ee4bd_26 (published day : Nat) := reached published day
theorem rule_0850954ee4bd_26 (published d later : Nat) (h : check_0850954ee4bd_26 published d) (le : d ≤ later) :
    check_0850954ee4bd_26 published later := reached_later h le
example : ¬ check_0850954ee4bd_26 20240229 20240228 := by
  unfold check_0850954ee4bd_26 reached
  decide
example : check_0850954ee4bd_26 20240229 20240229 ∧ check_0850954ee4bd_26 20240229 20240301 := by
  unfold check_0850954ee4bd_26 reached
  decide

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第三十四条（节选）　本办法自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48c22238d545_34 := reached 20041001
theorem rule_48c22238d545_34 (d : Nat) (h : check_48c22238d545_34 d) (later : Nat) (le : d ≤ later) :
    check_48c22238d545_34 later := reached_later h le
example : ¬ check_48c22238d545_34 20040930 ∧ check_48c22238d545_34 20041001 := by
  unfold check_48c22238d545_34 reached
  decide

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第三十条（节选）　本办法自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f303f6afd141_30 := reached 20100101
theorem rule_f303f6afd141_30 (d : Nat) (h : check_f303f6afd141_30 d) (later : Nat) (le : d ≤ later) :
    check_f303f6afd141_30 later := reached_later h le
example : ¬ check_f303f6afd141_30 20091231 ∧ check_f303f6afd141_30 20100101 := by
  unfold check_f303f6afd141_30 reached
  decide

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第三十三条（节选）　本办法自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48b801e6f720_33 := reached 20110101
theorem rule_48b801e6f720_33 (d : Nat) (h : check_48b801e6f720_33 d) (later : Nat) (le : d ≤ later) :
    check_48b801e6f720_33 later := reached_later h le
example : ¬ check_48b801e6f720_33 20101231 ∧ check_48b801e6f720_33 20110101 := by
  unfold check_48b801e6f720_33 reached
  decide

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第三十六条（节选）　本办法自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc4674586c53_36 := reached 20180501
theorem rule_fc4674586c53_36 (d : Nat) (h : check_fc4674586c53_36 d) (later : Nat) (le : d ≤ later) :
    check_fc4674586c53_36 later := reached_later h le
example : ¬ check_fc4674586c53_36 20180430 ∧ check_fc4674586c53_36 20180501 := by
  unfold check_fc4674586c53_36 reached
  decide

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第二十五条（节选）　本办法自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_113011d98c25_25 := reached 20060501
theorem rule_113011d98c25_25 (d : Nat) (h : check_113011d98c25_25 d) (later : Nat) (le : d ≤ later) :
    check_113011d98c25_25 later := reached_later h le
example : ¬ check_113011d98c25_25 20060430 ∧ check_113011d98c25_25 20060501 := by
  unfold check_113011d98c25_25 reached
  decide

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第五十三条（节选）　本办法自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1c5fb2e22f5_53 := reached 20160501
theorem rule_b1c5fb2e22f5_53 (d : Nat) (h : check_b1c5fb2e22f5_53 d) (later : Nat) (le : d ≤ later) :
    check_b1c5fb2e22f5_53 later := reached_later h le
example : ¬ check_b1c5fb2e22f5_53 20160430 ∧ check_b1c5fb2e22f5_53 20160501 := by
  unfold check_b1c5fb2e22f5_53 reached
  decide

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第二十八条（节选）　本办法自1991年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6751b24836d2_28 := reached 19911001
theorem rule_6751b24836d2_28 (d : Nat) (h : check_6751b24836d2_28 d) (later : Nat) (le : d ≤ later) :
    check_6751b24836d2_28 later := reached_later h le
example : ¬ check_6751b24836d2_28 19910930 ∧ check_6751b24836d2_28 19911001 := by
  unfold check_6751b24836d2_28 reached
  decide

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第四十五条（节选）　本办法自2009年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af64e3cfc67c_45 := reached 20090901
theorem rule_af64e3cfc67c_45 (d : Nat) (h : check_af64e3cfc67c_45 d) (later : Nat) (le : d ≤ later) :
    check_af64e3cfc67c_45 later := reached_later h le
example : ¬ check_af64e3cfc67c_45 20090831 ∧ check_af64e3cfc67c_45 20090901 := by
  unfold check_af64e3cfc67c_45 reached
  decide

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第三十三条（节选）　本办法自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b42be4ab311_33 := reached 20040101
theorem rule_5b42be4ab311_33 (d : Nat) (h : check_5b42be4ab311_33 d) (later : Nat) (le : d ≤ later) :
    check_5b42be4ab311_33 later := reached_later h le
example : ¬ check_5b42be4ab311_33 20031231 ∧ check_5b42be4ab311_33 20040101 := by
  unfold check_5b42be4ab311_33 reached
  decide

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第二十六条（节选）　本办法自2007年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1fc0502039e_26 := reached 20070501
theorem rule_b1fc0502039e_26 (d : Nat) (h : check_b1fc0502039e_26 d) (later : Nat) (le : d ≤ later) :
    check_b1fc0502039e_26 later := reached_later h le
example : ¬ check_b1fc0502039e_26 20070430 ∧ check_b1fc0502039e_26 20070501 := by
  unfold check_b1fc0502039e_26 reached
  decide

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第四十八条（节选）　本办法自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4067b4996b07_48 := reached 20020101
theorem rule_4067b4996b07_48 (d : Nat) (h : check_4067b4996b07_48 d) (later : Nat) (le : d ≤ later) :
    check_4067b4996b07_48 later := reached_later h le
example : ¬ check_4067b4996b07_48 20011231 ∧ check_4067b4996b07_48 20020101 := by
  unfold check_4067b4996b07_48 reached
  decide

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第二十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_971b2ff5f8e6_23 (published day : Nat) := reached published day
theorem rule_971b2ff5f8e6_23 (published d later : Nat) (h : check_971b2ff5f8e6_23 published d) (le : d ≤ later) :
    check_971b2ff5f8e6_23 published later := reached_later h le
example : ¬ check_971b2ff5f8e6_23 20240229 20240228 := by
  unfold check_971b2ff5f8e6_23 reached
  decide
example : check_971b2ff5f8e6_23 20240229 20240229 ∧ check_971b2ff5f8e6_23 20240229 20240301 := by
  unfold check_971b2ff5f8e6_23 reached
  decide

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第三十八条（节选）　本办法自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bfc04408d493_38 := reached 20170101
theorem rule_bfc04408d493_38 (d : Nat) (h : check_bfc04408d493_38 d) (later : Nat) (le : d ≤ later) :
    check_bfc04408d493_38 later := reached_later h le
example : ¬ check_bfc04408d493_38 20161231 ∧ check_bfc04408d493_38 20170101 := by
  unfold check_bfc04408d493_38 reached
  decide

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第二十一条（节选）　本办法自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e5d76538edc_21 := reached 20131001
theorem rule_6e5d76538edc_21 (d : Nat) (h : check_6e5d76538edc_21 d) (later : Nat) (le : d ≤ later) :
    check_6e5d76538edc_21 later := reached_later h le
example : ¬ check_6e5d76538edc_21 20130930 ∧ check_6e5d76538edc_21 20131001 := by
  unfold check_6e5d76538edc_21 reached
  decide

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第四十四条（节选）　本办法自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ff6bb81b949_44 := reached 20171101
theorem rule_8ff6bb81b949_44 (d : Nat) (h : check_8ff6bb81b949_44 d) (later : Nat) (le : d ≤ later) :
    check_8ff6bb81b949_44 later := reached_later h le
example : ¬ check_8ff6bb81b949_44 20171031 ∧ check_8ff6bb81b949_44 20171101 := by
  unfold check_8ff6bb81b949_44 reached
  decide

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第二十九条（节选）　本办法自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72f84cd5052d_29 := reached 20070301
theorem rule_72f84cd5052d_29 (d : Nat) (h : check_72f84cd5052d_29 d) (later : Nat) (le : d ≤ later) :
    check_72f84cd5052d_29 later := reached_later h le
example : ¬ check_72f84cd5052d_29 20070228 ∧ check_72f84cd5052d_29 20070301 := by
  unfold check_72f84cd5052d_29 reached
  decide

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第三十九条（节选）　本规定自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_643b93908dd5_39 := reached 20120301
theorem rule_643b93908dd5_39 (d : Nat) (h : check_643b93908dd5_39 d) (later : Nat) (le : d ≤ later) :
    check_643b93908dd5_39 later := reached_later h le
example : ¬ check_643b93908dd5_39 20120229 ∧ check_643b93908dd5_39 20120301 := by
  unfold check_643b93908dd5_39 reached
  decide

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第三十条（节选）　本办法自2003年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_33a8cb61dc35_30 := reached 20031201
theorem rule_33a8cb61dc35_30 (d : Nat) (h : check_33a8cb61dc35_30 d) (later : Nat) (le : d ≤ later) :
    check_33a8cb61dc35_30 later := reached_later h le
example : ¬ check_33a8cb61dc35_30 20031130 ∧ check_33a8cb61dc35_30 20031201 := by
  unfold check_33a8cb61dc35_30 reached
  decide

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第三十五条（节选）　本办法自2004年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85db4955626b_35 := reached 20040901
theorem rule_85db4955626b_35 (d : Nat) (h : check_85db4955626b_35 d) (later : Nat) (le : d ≤ later) :
    check_85db4955626b_35 later := reached_later h le
example : ¬ check_85db4955626b_35 20040831 ∧ check_85db4955626b_35 20040901 := by
  unfold check_85db4955626b_35 reached
  decide

/- 《湖南省实施《中华人民共和国法治宣传教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eb0a2cee11cc3
原文节选
第十九条（节选）　本办法自2026年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2eaf0377d442_19 := reached 20260701
theorem rule_2eaf0377d442_19 (d : Nat) (h : check_2eaf0377d442_19 d) (later : Nat) (le : d ≤ later) :
    check_2eaf0377d442_19 later := reached_later h le
example : ¬ check_2eaf0377d442_19 20260630 ∧ check_2eaf0377d442_19 20260701 := by
  unfold check_2eaf0377d442_19 reached
  decide

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第三十一条（节选）　本办法自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60933b87521f_31 := reached 20100101
theorem rule_60933b87521f_31 (d : Nat) (h : check_60933b87521f_31 d) (later : Nat) (le : d ≤ later) :
    check_60933b87521f_31 later := reached_later h le
example : ¬ check_60933b87521f_31 20091231 ∧ check_60933b87521f_31 20100101 := by
  unfold check_60933b87521f_31 reached
  decide

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第四十一条（节选）　本办法自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_45418695b22d_41 := reached 20071001
theorem rule_45418695b22d_41 (d : Nat) (h : check_45418695b22d_41 d) (later : Nat) (le : d ≤ later) :
    check_45418695b22d_41 later := reached_later h le
example : ¬ check_45418695b22d_41 20070930 ∧ check_45418695b22d_41 20071001 := by
  unfold check_45418695b22d_41 reached
  decide

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第三十九条（节选）　本办法自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47a5c4ea0190_39 := reached 20070101
theorem rule_47a5c4ea0190_39 (d : Nat) (h : check_47a5c4ea0190_39 d) (later : Nat) (le : d ≤ later) :
    check_47a5c4ea0190_39 later := reached_later h le
example : ¬ check_47a5c4ea0190_39 20061231 ∧ check_47a5c4ea0190_39 20070101 := by
  unfold check_47a5c4ea0190_39 reached
  decide

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第二十九条（节选）　本办法自1994年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd41d37ee818_29 := reached 19940701
theorem rule_fd41d37ee818_29 (d : Nat) (h : check_fd41d37ee818_29 d) (later : Nat) (le : d ≤ later) :
    check_fd41d37ee818_29 later := reached_later h le
example : ¬ check_fd41d37ee818_29 19940630 ∧ check_fd41d37ee818_29 19940701 := by
  unfold check_fd41d37ee818_29 reached
  decide

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第三十八条（节选）　本办法自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7771e2965c12_38 := reached 20160101
theorem rule_7771e2965c12_38 (d : Nat) (h : check_7771e2965c12_38 d) (later : Nat) (le : d ≤ later) :
    check_7771e2965c12_38 later := reached_later h le
example : ¬ check_7771e2965c12_38 20151231 ∧ check_7771e2965c12_38 20160101 := by
  unfold check_7771e2965c12_38 reached
  decide

/- 《湖南省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a288383ef1
原文节选
第二十二条（节选）　本办法自2001年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c35e58240bc_22 := reached 20010701
theorem rule_4c35e58240bc_22 (d : Nat) (h : check_4c35e58240bc_22 d) (later : Nat) (le : d ≤ later) :
    check_4c35e58240bc_22 later := reached_later h le
example : ¬ check_4c35e58240bc_22 20010630 ∧ check_4c35e58240bc_22 20010701 := by
  unfold check_4c35e58240bc_22 reached
  decide

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第六十七条（节选）　本办法自2006年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd2f37a387fe_67 := reached 20060901
theorem rule_bd2f37a387fe_67 (d : Nat) (h : check_bd2f37a387fe_67 d) (later : Nat) (le : d ≤ later) :
    check_bd2f37a387fe_67 later := reached_later h le
example : ¬ check_bd2f37a387fe_67 20060831 ∧ check_bd2f37a387fe_67 20060901 := by
  unfold check_bd2f37a387fe_67 reached
  decide

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第三十一条（节选）　本办法自2004年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_edab4d55ca21_31 := reached 20041101
theorem rule_edab4d55ca21_31 (d : Nat) (h : check_edab4d55ca21_31 d) (later : Nat) (le : d ≤ later) :
    check_edab4d55ca21_31 later := reached_later h le
example : ¬ check_edab4d55ca21_31 20041031 ∧ check_edab4d55ca21_31 20041101 := by
  unfold check_edab4d55ca21_31 reached
  decide

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第三十一条（节选）　本办法自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d743c0f69e36_31 := reached 20030101
theorem rule_d743c0f69e36_31 (d : Nat) (h : check_d743c0f69e36_31 d) (later : Nat) (le : d ≤ later) :
    check_d743c0f69e36_31 later := reached_later h le
example : ¬ check_d743c0f69e36_31 20021231 ∧ check_d743c0f69e36_31 20030101 := by
  unfold check_d743c0f69e36_31 reached
  decide

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第三十七条（节选）　本条例自2003年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eea4adf1c38c_37 := reached 20030301
theorem rule_eea4adf1c38c_37 (d : Nat) (h : check_eea4adf1c38c_37 d) (later : Nat) (le : d ≤ later) :
    check_eea4adf1c38c_37 later := reached_later h le
example : ¬ check_eea4adf1c38c_37 20030228 ∧ check_eea4adf1c38c_37 20030301 := by
  unfold check_eea4adf1c38c_37 reached
  decide

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文节选
第二十四条（节选）　本条例自2010年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1dfa1eef3b32_24 := reached 20101101
theorem rule_1dfa1eef3b32_24 (d : Nat) (h : check_1dfa1eef3b32_24 d) (later : Nat) (le : d ≤ later) :
    check_1dfa1eef3b32_24 later := reached_later h le
example : ¬ check_1dfa1eef3b32_24 20101031 ∧ check_1dfa1eef3b32_24 20101101 := by
  unfold check_1dfa1eef3b32_24 reached
  decide

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文节选
第二十一条（节选）　本规定自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_908427f30307_21 := reached 20230101
theorem rule_908427f30307_21 (d : Nat) (h : check_908427f30307_21 d) (later : Nat) (le : d ≤ later) :
    check_908427f30307_21 later := reached_later h le
example : ¬ check_908427f30307_21 20221231 ∧ check_908427f30307_21 20230101 := by
  unfold check_908427f30307_21 reached
  decide

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第三十八条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a7a7aa1d3ac1_38 := reached 20050101
theorem rule_a7a7aa1d3ac1_38 (d : Nat) (h : check_a7a7aa1d3ac1_38 d) (later : Nat) (le : d ≤ later) :
    check_a7a7aa1d3ac1_38 later := reached_later h le
example : ¬ check_a7a7aa1d3ac1_38 20041231 ∧ check_a7a7aa1d3ac1_38 20050101 := by
  unfold check_a7a7aa1d3ac1_38 reached
  decide

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第三十三条（节选）　本条例自1995年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67368b9b6757_33 := reached 19950101
theorem rule_67368b9b6757_33 (d : Nat) (h : check_67368b9b6757_33 d) (later : Nat) (le : d ≤ later) :
    check_67368b9b6757_33 later := reached_later h le
example : ¬ check_67368b9b6757_33 19941231 ∧ check_67368b9b6757_33 19950101 := by
  unfold check_67368b9b6757_33 reached
  decide

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第四十八条（节选）　本条例自2000年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a45e4edce13_48 := reached 20000301
theorem rule_3a45e4edce13_48 (d : Nat) (h : check_3a45e4edce13_48 d) (later : Nat) (le : d ≤ later) :
    check_3a45e4edce13_48 later := reached_later h le
example : ¬ check_3a45e4edce13_48 20000229 ∧ check_3a45e4edce13_48 20000301 := by
  unfold check_3a45e4edce13_48 reached
  decide

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第三十八条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_abcd02e455d4_38 := reached 19990101
theorem rule_abcd02e455d4_38 (d : Nat) (h : check_abcd02e455d4_38 d) (later : Nat) (le : d ≤ later) :
    check_abcd02e455d4_38 later := reached_later h le
example : ¬ check_abcd02e455d4_38 19981231 ∧ check_abcd02e455d4_38 19990101 := by
  unfold check_abcd02e455d4_38 reached
  decide

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第四十九条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7d028f60503_49 := reached 20071001
theorem rule_c7d028f60503_49 (d : Nat) (h : check_c7d028f60503_49 d) (later : Nat) (le : d ≤ later) :
    check_c7d028f60503_49 later := reached_later h le
example : ¬ check_c7d028f60503_49 20070930 ∧ check_c7d028f60503_49 20071001 := by
  unfold check_c7d028f60503_49 reached
  decide

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aee67845f267_44 (published day : Nat) := reached published day
theorem rule_aee67845f267_44 (published d later : Nat) (h : check_aee67845f267_44 published d) (le : d ≤ later) :
    check_aee67845f267_44 published later := reached_later h le
example : ¬ check_aee67845f267_44 20240229 20240228 := by
  unfold check_aee67845f267_44 reached
  decide
example : check_aee67845f267_44 20240229 20240229 ∧ check_aee67845f267_44 20240229 20240301 := by
  unfold check_aee67845f267_44 reached
  decide

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第三十五条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f2c037b88ce_35 := reached 20121201
theorem rule_5f2c037b88ce_35 (d : Nat) (h : check_5f2c037b88ce_35 d) (later : Nat) (le : d ≤ later) :
    check_5f2c037b88ce_35 later := reached_later h le
example : ¬ check_5f2c037b88ce_35 20121130 ∧ check_5f2c037b88ce_35 20121201 := by
  unfold check_5f2c037b88ce_35 reached
  decide

/- 《湖南省扶持革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826770f6902
原文节选
第十七条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e03cfe2ca23_17 := reached 20090101
theorem rule_6e03cfe2ca23_17 (d : Nat) (h : check_6e03cfe2ca23_17 d) (later : Nat) (le : d ≤ later) :
    check_6e03cfe2ca23_17 later := reached_later h le
example : ¬ check_6e03cfe2ca23_17 20081231 ∧ check_6e03cfe2ca23_17 20090101 := by
  unfold check_6e03cfe2ca23_17 reached
  decide

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文节选
第二十五条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af5d1b19f8e4_25 := reached 20070101
theorem rule_af5d1b19f8e4_25 (d : Nat) (h : check_af5d1b19f8e4_25 d) (later : Nat) (le : d ≤ later) :
    check_af5d1b19f8e4_25 later := reached_later h le
example : ¬ check_af5d1b19f8e4_25 20061231 ∧ check_af5d1b19f8e4_25 20070101 := by
  unfold check_af5d1b19f8e4_25 reached
  decide

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第三十一条（节选）　本条例自1988年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f3a8252a692_31 := reached 19880101
theorem rule_1f3a8252a692_31 (d : Nat) (h : check_1f3a8252a692_31 d) (later : Nat) (le : d ≤ later) :
    check_1f3a8252a692_31 later := reached_later h le
example : ¬ check_1f3a8252a692_31 19871231 ∧ check_1f3a8252a692_31 19880101 := by
  unfold check_1f3a8252a692_31 reached
  decide

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第二十六条（节选）　本条例自2008年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b23c350477b5_26 := reached 20080201
theorem rule_b23c350477b5_26 (d : Nat) (h : check_b23c350477b5_26 d) (later : Nat) (le : d ≤ later) :
    check_b23c350477b5_26 later := reached_later h le
example : ¬ check_b23c350477b5_26 20080131 ∧ check_b23c350477b5_26 20080201 := by
  unfold check_b23c350477b5_26 reached
  decide

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第四十五条（节选）　本条例自2005年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62f449e0197c_45 := reached 20051101
theorem rule_62f449e0197c_45 (d : Nat) (h : check_62f449e0197c_45 d) (later : Nat) (le : d ≤ later) :
    check_62f449e0197c_45 later := reached_later h le
example : ¬ check_62f449e0197c_45 20051031 ∧ check_62f449e0197c_45 20051101 := by
  unfold check_62f449e0197c_45 reached
  decide

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第三十一条（节选）　本条例自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c67da2c6372_31 := reached 20061001
theorem rule_3c67da2c6372_31 (d : Nat) (h : check_3c67da2c6372_31 d) (later : Nat) (le : d ≤ later) :
    check_3c67da2c6372_31 later := reached_later h le
example : ¬ check_3c67da2c6372_31 20060930 ∧ check_3c67da2c6372_31 20061001 := by
  unfold check_3c67da2c6372_31 reached
  decide

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文节选
第十八条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b96e9738f0e_18 := reached 20010101
theorem rule_5b96e9738f0e_18 (d : Nat) (h : check_5b96e9738f0e_18 d) (later : Nat) (le : d ≤ later) :
    check_5b96e9738f0e_18 later := reached_later h le
example : ¬ check_5b96e9738f0e_18 20001231 ∧ check_5b96e9738f0e_18 20010101 := by
  unfold check_5b96e9738f0e_18 reached
  decide

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第二十五条（节选）　本条例自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd04f3864540_25 := reached 20010301
theorem rule_fd04f3864540_25 (d : Nat) (h : check_fd04f3864540_25 d) (later : Nat) (le : d ≤ later) :
    check_fd04f3864540_25 later := reached_later h le
example : ¬ check_fd04f3864540_25 20010228 ∧ check_fd04f3864540_25 20010301 := by
  unfold check_fd04f3864540_25 reached
  decide

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第二十八条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_476285bee129_28 := reached 20100301
theorem rule_476285bee129_28 (d : Nat) (h : check_476285bee129_28 d) (later : Nat) (le : d ≤ later) :
    check_476285bee129_28 later := reached_later h le
example : ¬ check_476285bee129_28 20100228 ∧ check_476285bee129_28 20100301 := by
  unfold check_476285bee129_28 reached
  decide

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第三十条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8a4430e6e9e7_30 := reached 20260101
theorem rule_8a4430e6e9e7_30 (d : Nat) (h : check_8a4430e6e9e7_30 d) (later : Nat) (le : d ≤ later) :
    check_8a4430e6e9e7_30 later := reached_later h le
example : ¬ check_8a4430e6e9e7_30 20251231 ∧ check_8a4430e6e9e7_30 20260101 := by
  unfold check_8a4430e6e9e7_30 reached
  decide

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第四十条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_38973eedc423_40 := reached 20180501
theorem rule_38973eedc423_40 (d : Nat) (h : check_38973eedc423_40 d) (later : Nat) (le : d ≤ later) :
    check_38973eedc423_40 later := reached_later h le
example : ¬ check_38973eedc423_40 20180430 ∧ check_38973eedc423_40 20180501 := by
  unfold check_38973eedc423_40 reached
  decide

/- 《湖南省植物园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939ff72e1863
原文节选
第二十条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_40bd4deff2af_20 := reached 20130101
theorem rule_40bd4deff2af_20 (d : Nat) (h : check_40bd4deff2af_20 d) (later : Nat) (le : d ≤ later) :
    check_40bd4deff2af_20 later := reached_later h le
example : ¬ check_40bd4deff2af_20 20121231 ∧ check_40bd4deff2af_20 20130101 := by
  unfold check_40bd4deff2af_20 reached
  decide

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第四十六条（节选）　本条例自2001年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_74947b0dd3d5_46 := reached 20010101
theorem rule_74947b0dd3d5_46 (d : Nat) (h : check_74947b0dd3d5_46 d) (later : Nat) (le : d ≤ later) :
    check_74947b0dd3d5_46 later := reached_later h le
example : ¬ check_74947b0dd3d5_46 20001231 ∧ check_74947b0dd3d5_46 20010101 := by
  unfold check_74947b0dd3d5_46 reached
  decide

/- 《湖南省民族自治地方科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884d9483cda
原文节选
第十七条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_704c6151e89b_17 (published day : Nat) := reached published day
theorem rule_704c6151e89b_17 (published d later : Nat) (h : check_704c6151e89b_17 published d) (le : d ≤ later) :
    check_704c6151e89b_17 published later := reached_later h le
example : ¬ check_704c6151e89b_17 20240229 20240228 := by
  unfold check_704c6151e89b_17 reached
  decide
example : check_704c6151e89b_17 20240229 20240229 ∧ check_704c6151e89b_17 20240229 20240301 := by
  unfold check_704c6151e89b_17 reached
  decide

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第四十条（节选）　本条例自2010年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98fe292538e0_40 := reached 20100701
theorem rule_98fe292538e0_40 (d : Nat) (h : check_98fe292538e0_40 d) (later : Nat) (le : d ≤ later) :
    check_98fe292538e0_40 later := reached_later h le
example : ¬ check_98fe292538e0_40 20100630 ∧ check_98fe292538e0_40 20100701 := by
  unfold check_98fe292538e0_40 reached
  decide

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第三十八条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dae270e2313d_38 := reached 20250501
theorem rule_dae270e2313d_38 (d : Nat) (h : check_dae270e2313d_38 d) (later : Nat) (le : d ≤ later) :
    check_dae270e2313d_38 later := reached_later h le
example : ¬ check_dae270e2313d_38 20250430 ∧ check_dae270e2313d_38 20250501 := by
  unfold check_dae270e2313d_38 reached
  decide

end LocalLaw.Supplement
