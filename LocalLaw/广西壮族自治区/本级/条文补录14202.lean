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

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第二十九条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e11178799758_29 := reached 20080101
theorem rule_e11178799758_29 (d : Nat) (h : check_e11178799758_29 d) (later : Nat) (le : d ≤ later) :
    check_e11178799758_29 later := reached_later h le
example : ¬ check_e11178799758_29 20071231 ∧ check_e11178799758_29 20080101 := by
  unfold check_e11178799758_29 reached
  decide

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第六十二条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_568236a136d9_62 := reached 20161001
theorem rule_568236a136d9_62 (d : Nat) (h : check_568236a136d9_62 d) (later : Nat) (le : d ≤ later) :
    check_568236a136d9_62 later := reached_later h le
example : ¬ check_568236a136d9_62 20160930 ∧ check_568236a136d9_62 20161001 := by
  unfold check_568236a136d9_62 reached
  decide

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第四十条（节选）　本条例自2017年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_33235bf33820_40 := reached 20170201
theorem rule_33235bf33820_40 (d : Nat) (h : check_33235bf33820_40 d) (later : Nat) (le : d ≤ later) :
    check_33235bf33820_40 later := reached_later h le
example : ¬ check_33235bf33820_40 20170131 ∧ check_33235bf33820_40 20170201 := by
  unfold check_33235bf33820_40 reached
  decide

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第三十条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b91ffc9bf2c_30 := reached 20231001
theorem rule_1b91ffc9bf2c_30 (d : Nat) (h : check_1b91ffc9bf2c_30 d) (later : Nat) (le : d ≤ later) :
    check_1b91ffc9bf2c_30 later := reached_later h le
example : ¬ check_1b91ffc9bf2c_30 20230930 ∧ check_1b91ffc9bf2c_30 20231001 := by
  unfold check_1b91ffc9bf2c_30 reached
  decide

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第四十条（节选）　本办法自2013年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94fa0fd9c1e6_40 := reached 20131101
theorem rule_94fa0fd9c1e6_40 (d : Nat) (h : check_94fa0fd9c1e6_40 d) (later : Nat) (le : d ≤ later) :
    check_94fa0fd9c1e6_40 later := reached_later h le
example : ¬ check_94fa0fd9c1e6_40 20131031 ∧ check_94fa0fd9c1e6_40 20131101 := by
  unfold check_94fa0fd9c1e6_40 reached
  decide

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第四十九条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1748d8fa2ae_49 := reached 20210901
theorem rule_a1748d8fa2ae_49 (d : Nat) (h : check_a1748d8fa2ae_49 d) (later : Nat) (le : d ≤ later) :
    check_a1748d8fa2ae_49 later := reached_later h le
example : ¬ check_a1748d8fa2ae_49 20210831 ∧ check_a1748d8fa2ae_49 20210901 := by
  unfold check_a1748d8fa2ae_49 reached
  decide

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第二十条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_067042761f6a_20 := reached 20251001
theorem rule_067042761f6a_20 (d : Nat) (h : check_067042761f6a_20 d) (later : Nat) (le : d ≤ later) :
    check_067042761f6a_20 later := reached_later h le
example : ¬ check_067042761f6a_20 20250930 ∧ check_067042761f6a_20 20251001 := by
  unfold check_067042761f6a_20 reached
  decide

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第二十五条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_224adb9e9170_25 := reached 20140601
theorem rule_224adb9e9170_25 (d : Nat) (h : check_224adb9e9170_25 d) (later : Nat) (le : d ≤ later) :
    check_224adb9e9170_25 later := reached_later h le
example : ¬ check_224adb9e9170_25 20140531 ∧ check_224adb9e9170_25 20140601 := by
  unfold check_224adb9e9170_25 reached
  decide

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第四十六条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b45c14116b7_46 := reached 20161001
theorem rule_5b45c14116b7_46 (d : Nat) (h : check_5b45c14116b7_46 d) (later : Nat) (le : d ≤ later) :
    check_5b45c14116b7_46 later := reached_later h le
example : ¬ check_5b45c14116b7_46 20160930 ∧ check_5b45c14116b7_46 20161001 := by
  unfold check_5b45c14116b7_46 reached
  decide

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第二十七条（节选）　本条例自2001年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_357a4e09601b_27 := reached 20010601
theorem rule_357a4e09601b_27 (d : Nat) (h : check_357a4e09601b_27 d) (later : Nat) (le : d ≤ later) :
    check_357a4e09601b_27 later := reached_later h le
example : ¬ check_357a4e09601b_27 20010531 ∧ check_357a4e09601b_27 20010601 := by
  unfold check_357a4e09601b_27 reached
  decide

/- 《广西壮族自治区民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50dd268ac7a5_23 (published day : Nat) := reached published day
theorem rule_50dd268ac7a5_23 (published d later : Nat) (h : check_50dd268ac7a5_23 published d) (le : d ≤ later) :
    check_50dd268ac7a5_23 published later := reached_later h le
example : ¬ check_50dd268ac7a5_23 20240229 20240228 := by
  unfold check_50dd268ac7a5_23 reached
  decide
example : check_50dd268ac7a5_23 20240229 20240229 ∧ check_50dd268ac7a5_23 20240229 20240301 := by
  unfold check_50dd268ac7a5_23 reached
  decide

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第四十二条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc71b5b9cbe7_42 := reached 20170101
theorem rule_bc71b5b9cbe7_42 (d : Nat) (h : check_bc71b5b9cbe7_42 d) (later : Nat) (le : d ≤ later) :
    check_bc71b5b9cbe7_42 later := reached_later h le
example : ¬ check_bc71b5b9cbe7_42 20161231 ∧ check_bc71b5b9cbe7_42 20170101 := by
  unfold check_bc71b5b9cbe7_42 reached
  decide

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第三十六条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9444dac13ef7_36 := reached 20020101
theorem rule_9444dac13ef7_36 (d : Nat) (h : check_9444dac13ef7_36 d) (later : Nat) (le : d ≤ later) :
    check_9444dac13ef7_36 later := reached_later h le
example : ¬ check_9444dac13ef7_36 20011231 ∧ check_9444dac13ef7_36 20020101 := by
  unfold check_9444dac13ef7_36 reached
  decide

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第二十六条（节选）　本条例自2026年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f0c7729a1d4_26 := reached 20260601
theorem rule_9f0c7729a1d4_26 (d : Nat) (h : check_9f0c7729a1d4_26 d) (later : Nat) (le : d ≤ later) :
    check_9f0c7729a1d4_26 later := reached_later h le
example : ¬ check_9f0c7729a1d4_26 20260531 ∧ check_9f0c7729a1d4_26 20260601 := by
  unfold check_9f0c7729a1d4_26 reached
  decide

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第三十七条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a70b631d5a6_37 := reached 20120101
theorem rule_2a70b631d5a6_37 (d : Nat) (h : check_2a70b631d5a6_37 d) (later : Nat) (le : d ≤ later) :
    check_2a70b631d5a6_37 later := reached_later h le
example : ¬ check_2a70b631d5a6_37 20111231 ∧ check_2a70b631d5a6_37 20120101 := by
  unfold check_2a70b631d5a6_37 reached
  decide

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第三十六条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11b53b821def_36 := reached 20080101
theorem rule_11b53b821def_36 (d : Nat) (h : check_11b53b821def_36 d) (later : Nat) (le : d ≤ later) :
    check_11b53b821def_36 later := reached_later h le
example : ¬ check_11b53b821def_36 20071231 ∧ check_11b53b821def_36 20080101 := by
  unfold check_11b53b821def_36 reached
  decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第八十八条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d2ad24e5d8b_88 := reached 20200501
theorem rule_3d2ad24e5d8b_88 (d : Nat) (h : check_3d2ad24e5d8b_88 d) (later : Nat) (le : d ≤ later) :
    check_3d2ad24e5d8b_88 later := reached_later h le
example : ¬ check_3d2ad24e5d8b_88 20200430 ∧ check_3d2ad24e5d8b_88 20200501 := by
  unfold check_3d2ad24e5d8b_88 reached
  decide

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第三十六条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dcc5af0d7460_36 := reached 20131001
theorem rule_dcc5af0d7460_36 (d : Nat) (h : check_dcc5af0d7460_36 d) (later : Nat) (le : d ≤ later) :
    check_dcc5af0d7460_36 later := reached_later h le
example : ¬ check_dcc5af0d7460_36 20130930 ∧ check_dcc5af0d7460_36 20131001 := by
  unfold check_dcc5af0d7460_36 reached
  decide

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第三十三条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_df6a4cf76645_33 := reached 20200101
theorem rule_df6a4cf76645_33 (d : Nat) (h : check_df6a4cf76645_33 d) (later : Nat) (le : d ≤ later) :
    check_df6a4cf76645_33 later := reached_later h le
example : ¬ check_df6a4cf76645_33 20191231 ∧ check_df6a4cf76645_33 20200101 := by
  unfold check_df6a4cf76645_33 reached
  decide

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第四十二条（节选）　本规定自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43bbf5a33ccd_42 := reached 20010101
theorem rule_43bbf5a33ccd_42 (d : Nat) (h : check_43bbf5a33ccd_42 d) (later : Nat) (le : d ≤ later) :
    check_43bbf5a33ccd_42 later := reached_later h le
example : ¬ check_43bbf5a33ccd_42 20001231 ∧ check_43bbf5a33ccd_42 20010101 := by
  unfold check_43bbf5a33ccd_42 reached
  decide

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第四十四条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef0837f3a3ad_44 := reached 20170101
theorem rule_ef0837f3a3ad_44 (d : Nat) (h : check_ef0837f3a3ad_44 d) (later : Nat) (le : d ≤ later) :
    check_ef0837f3a3ad_44 later := reached_later h le
example : ¬ check_ef0837f3a3ad_44 20161231 ∧ check_ef0837f3a3ad_44 20170101 := by
  unfold check_ef0837f3a3ad_44 reached
  decide

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第三十七条（节选）　本条例自2025年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0418f6275e43_37 := reached 20250901
theorem rule_0418f6275e43_37 (d : Nat) (h : check_0418f6275e43_37 d) (later : Nat) (le : d ≤ later) :
    check_0418f6275e43_37 later := reached_later h le
example : ¬ check_0418f6275e43_37 20250831 ∧ check_0418f6275e43_37 20250901 := by
  unfold check_0418f6275e43_37 reached
  decide

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第四十九条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_577d70d66d58_49 := reached 20211101
theorem rule_577d70d66d58_49 (d : Nat) (h : check_577d70d66d58_49 d) (later : Nat) (le : d ≤ later) :
    check_577d70d66d58_49 later := reached_later h le
example : ¬ check_577d70d66d58_49 20211031 ∧ check_577d70d66d58_49 20211101 := by
  unfold check_577d70d66d58_49 reached
  decide

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第三十四条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2042e8c3318b_34 := reached 20070101
theorem rule_2042e8c3318b_34 (d : Nat) (h : check_2042e8c3318b_34 d) (later : Nat) (le : d ≤ later) :
    check_2042e8c3318b_34 later := reached_later h le
example : ¬ check_2042e8c3318b_34 20061231 ∧ check_2042e8c3318b_34 20070101 := by
  unfold check_2042e8c3318b_34 reached
  decide

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第四十四条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed6d36e39005_44 := reached 20160301
theorem rule_ed6d36e39005_44 (d : Nat) (h : check_ed6d36e39005_44 d) (later : Nat) (le : d ≤ later) :
    check_ed6d36e39005_44 later := reached_later h le
example : ¬ check_ed6d36e39005_44 20160229 ∧ check_ed6d36e39005_44 20160301 := by
  unfold check_ed6d36e39005_44 reached
  decide

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第四十五条（节选）　本条例自2014年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14f0bb271a82_45 := reached 20140201
theorem rule_14f0bb271a82_45 (d : Nat) (h : check_14f0bb271a82_45 d) (later : Nat) (le : d ≤ later) :
    check_14f0bb271a82_45 later := reached_later h le
example : ¬ check_14f0bb271a82_45 20140131 ∧ check_14f0bb271a82_45 20140201 := by
  unfold check_14f0bb271a82_45 reached
  decide

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第六十六条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_806d2f66e240_66 := reached 20180101
theorem rule_806d2f66e240_66 (d : Nat) (h : check_806d2f66e240_66 d) (later : Nat) (le : d ≤ later) :
    check_806d2f66e240_66 later := reached_later h le
example : ¬ check_806d2f66e240_66 20171231 ∧ check_806d2f66e240_66 20180101 := by
  unfold check_806d2f66e240_66 reached
  decide

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第三十七条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea0fab5e7bb2_37 := reached 20020101
theorem rule_ea0fab5e7bb2_37 (d : Nat) (h : check_ea0fab5e7bb2_37 d) (later : Nat) (le : d ≤ later) :
    check_ea0fab5e7bb2_37 later := reached_later h le
example : ¬ check_ea0fab5e7bb2_37 20011231 ∧ check_ea0fab5e7bb2_37 20020101 := by
  unfold check_ea0fab5e7bb2_37 reached
  decide

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第四十六条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e68db408a5d3_46 := reached 20110101
theorem rule_e68db408a5d3_46 (d : Nat) (h : check_e68db408a5d3_46 d) (later : Nat) (le : d ≤ later) :
    check_e68db408a5d3_46 later := reached_later h le
example : ¬ check_e68db408a5d3_46 20101231 ∧ check_e68db408a5d3_46 20110101 := by
  unfold check_e68db408a5d3_46 reached
  decide

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第四十条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36065208b626_40 := reached 20150101
theorem rule_36065208b626_40 (d : Nat) (h : check_36065208b626_40 d) (later : Nat) (le : d ≤ later) :
    check_36065208b626_40 later := reached_later h le
example : ¬ check_36065208b626_40 20141231 ∧ check_36065208b626_40 20150101 := by
  unfold check_36065208b626_40 reached
  decide

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第八十一条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7f50d9566151_81 := reached 20120101
theorem rule_7f50d9566151_81 (d : Nat) (h : check_7f50d9566151_81 d) (later : Nat) (le : d ≤ later) :
    check_7f50d9566151_81 later := reached_later h le
example : ¬ check_7f50d9566151_81 20111231 ∧ check_7f50d9566151_81 20120101 := by
  unfold check_7f50d9566151_81 reached
  decide

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第五十六条（节选）　本条例自1997年7月25日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d61dcf6cbba_56 := reached 19970725
theorem rule_4d61dcf6cbba_56 (d : Nat) (h : check_4d61dcf6cbba_56 d) (later : Nat) (le : d ≤ later) :
    check_4d61dcf6cbba_56 later := reached_later h le
example : ¬ check_4d61dcf6cbba_56 19970724 ∧ check_4d61dcf6cbba_56 19970725 := by
  unfold check_4d61dcf6cbba_56 reached
  decide

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第五十八条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b298f7706940_58 := reached 20230501
theorem rule_b298f7706940_58 (d : Nat) (h : check_b298f7706940_58 d) (later : Nat) (le : d ≤ later) :
    check_b298f7706940_58 later := reached_later h le
example : ¬ check_b298f7706940_58 20230430 ∧ check_b298f7706940_58 20230501 := by
  unfold check_b298f7706940_58 reached
  decide

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第六十二条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ffdad61ffdf1_62 := reached 20210501
theorem rule_ffdad61ffdf1_62 (d : Nat) (h : check_ffdad61ffdf1_62 d) (later : Nat) (le : d ≤ later) :
    check_ffdad61ffdf1_62 later := reached_later h le
example : ¬ check_ffdad61ffdf1_62 20210430 ∧ check_ffdad61ffdf1_62 20210501 := by
  unfold check_ffdad61ffdf1_62 reached
  decide

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第一百一十条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d2c63f5fc350_110 := reached 20210101
theorem rule_d2c63f5fc350_110 (d : Nat) (h : check_d2c63f5fc350_110 d) (later : Nat) (le : d ≤ later) :
    check_d2c63f5fc350_110 later := reached_later h le
example : ¬ check_d2c63f5fc350_110 20201231 ∧ check_d2c63f5fc350_110 20210101 := by
  unfold check_d2c63f5fc350_110 reached
  decide

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第二十七条（节选）　本条例自2001年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7bc53df7de51_27 := reached 20011101
theorem rule_7bc53df7de51_27 (d : Nat) (h : check_7bc53df7de51_27 d) (later : Nat) (le : d ≤ later) :
    check_7bc53df7de51_27 later := reached_later h le
example : ¬ check_7bc53df7de51_27 20011031 ∧ check_7bc53df7de51_27 20011101 := by
  unfold check_7bc53df7de51_27 reached
  decide

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第六十九条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bb557d6e4999_69 := reached 20160901
theorem rule_bb557d6e4999_69 (d : Nat) (h : check_bb557d6e4999_69 d) (later : Nat) (le : d ≤ later) :
    check_bb557d6e4999_69 later := reached_later h le
example : ¬ check_bb557d6e4999_69 20160831 ∧ check_bb557d6e4999_69 20160901 := by
  unfold check_bb557d6e4999_69 reached
  decide

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第四十七条（节选）　本条例自2018年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_26eca55bd551_47 := reached 20180601
theorem rule_26eca55bd551_47 (d : Nat) (h : check_26eca55bd551_47 d) (later : Nat) (le : d ≤ later) :
    check_26eca55bd551_47 later := reached_later h le
example : ¬ check_26eca55bd551_47 20180531 ∧ check_26eca55bd551_47 20180601 := by
  unfold check_26eca55bd551_47 reached
  decide

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第五十一条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa9480b84d91_51 := reached 20190601
theorem rule_aa9480b84d91_51 (d : Nat) (h : check_aa9480b84d91_51 d) (later : Nat) (le : d ≤ later) :
    check_aa9480b84d91_51 later := reached_later h le
example : ¬ check_aa9480b84d91_51 20190531 ∧ check_aa9480b84d91_51 20190601 := by
  unfold check_aa9480b84d91_51 reached
  decide

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第四十七条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce6ed26cd901_47 := reached 20241001
theorem rule_ce6ed26cd901_47 (d : Nat) (h : check_ce6ed26cd901_47 d) (later : Nat) (le : d ≤ later) :
    check_ce6ed26cd901_47 later := reached_later h le
example : ¬ check_ce6ed26cd901_47 20240930 ∧ check_ce6ed26cd901_47 20241001 := by
  unfold check_ce6ed26cd901_47 reached
  decide

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第四十七条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_965f39e06827_47 := reached 20010101
theorem rule_965f39e06827_47 (d : Nat) (h : check_965f39e06827_47 d) (later : Nat) (le : d ≤ later) :
    check_965f39e06827_47 later := reached_later h le
example : ¬ check_965f39e06827_47 20001231 ∧ check_965f39e06827_47 20010101 := by
  unfold check_965f39e06827_47 reached
  decide

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第二十四条（节选）　本条例自2025年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65ff37285e87_24 := reached 20251201
theorem rule_65ff37285e87_24 (d : Nat) (h : check_65ff37285e87_24 d) (later : Nat) (le : d ≤ later) :
    check_65ff37285e87_24 later := reached_later h le
example : ¬ check_65ff37285e87_24 20251130 ∧ check_65ff37285e87_24 20251201 := by
  unfold check_65ff37285e87_24 reached
  decide

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第七十四条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7b050c547da_74 := reached 20230501
theorem rule_c7b050c547da_74 (d : Nat) (h : check_c7b050c547da_74 d) (later : Nat) (le : d ≤ later) :
    check_c7b050c547da_74 later := reached_later h le
example : ¬ check_c7b050c547da_74 20230430 ∧ check_c7b050c547da_74 20230501 := by
  unfold check_c7b050c547da_74 reached
  decide

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第四十条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9bac753f9712_40 := reached 20171001
theorem rule_9bac753f9712_40 (d : Nat) (h : check_9bac753f9712_40 d) (later : Nat) (le : d ≤ later) :
    check_9bac753f9712_40 later := reached_later h le
example : ¬ check_9bac753f9712_40 20170930 ∧ check_9bac753f9712_40 20171001 := by
  unfold check_9bac753f9712_40 reached
  decide

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第三十条（节选）　本规定自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff5086ee6d4a_30 := reached 20111001
theorem rule_ff5086ee6d4a_30 (d : Nat) (h : check_ff5086ee6d4a_30 d) (later : Nat) (le : d ≤ later) :
    check_ff5086ee6d4a_30 later := reached_later h le
example : ¬ check_ff5086ee6d4a_30 20110930 ∧ check_ff5086ee6d4a_30 20111001 := by
  unfold check_ff5086ee6d4a_30 reached
  decide

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第二十八条（节选）　本条例自2008年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a9b32ae00ee_28 := reached 20081101
theorem rule_7a9b32ae00ee_28 (d : Nat) (h : check_7a9b32ae00ee_28 d) (later : Nat) (le : d ≤ later) :
    check_7a9b32ae00ee_28 later := reached_later h le
example : ¬ check_7a9b32ae00ee_28 20081031 ∧ check_7a9b32ae00ee_28 20081101 := by
  unfold check_7a9b32ae00ee_28 reached
  decide

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第二十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bcadcf823a91_22 (published day : Nat) := reached published day
theorem rule_bcadcf823a91_22 (published d later : Nat) (h : check_bcadcf823a91_22 published d) (le : d ≤ later) :
    check_bcadcf823a91_22 published later := reached_later h le
example : ¬ check_bcadcf823a91_22 20240229 20240228 := by
  unfold check_bcadcf823a91_22 reached
  decide
example : check_bcadcf823a91_22 20240229 20240229 ∧ check_bcadcf823a91_22 20240229 20240301 := by
  unfold check_bcadcf823a91_22 reached
  decide

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第二十六条（节选）　本条例自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a2780e125de7_26 := reached 20050901
theorem rule_a2780e125de7_26 (d : Nat) (h : check_a2780e125de7_26 d) (later : Nat) (le : d ≤ later) :
    check_a2780e125de7_26 later := reached_later h le
example : ¬ check_a2780e125de7_26 20050831 ∧ check_a2780e125de7_26 20050901 := by
  unfold check_a2780e125de7_26 reached
  decide

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第九十条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_54b7a84fb807_90 := reached 20220701
theorem rule_54b7a84fb807_90 (d : Nat) (h : check_54b7a84fb807_90 d) (later : Nat) (le : d ≤ later) :
    check_54b7a84fb807_90 later := reached_later h le
example : ¬ check_54b7a84fb807_90 20220630 ∧ check_54b7a84fb807_90 20220701 := by
  unfold check_54b7a84fb807_90 reached
  decide

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第四十一条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7fee84fa050b_41 := reached 20171001
theorem rule_7fee84fa050b_41 (d : Nat) (h : check_7fee84fa050b_41 d) (later : Nat) (le : d ≤ later) :
    check_7fee84fa050b_41 later := reached_later h le
example : ¬ check_7fee84fa050b_41 20170930 ∧ check_7fee84fa050b_41 20171001 := by
  unfold check_7fee84fa050b_41 reached
  decide

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第九十三条（节选）　本条例自2001年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c4bde179be1_93 := reached 20010201
theorem rule_0c4bde179be1_93 (d : Nat) (h : check_0c4bde179be1_93 d) (later : Nat) (le : d ≤ later) :
    check_0c4bde179be1_93 later := reached_later h le
example : ¬ check_0c4bde179be1_93 20010131 ∧ check_0c4bde179be1_93 20010201 := by
  unfold check_0c4bde179be1_93 reached
  decide

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第四十六条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84890e31113d_46 := reached 20240701
theorem rule_84890e31113d_46 (d : Nat) (h : check_84890e31113d_46 d) (later : Nat) (le : d ≤ later) :
    check_84890e31113d_46 later := reached_later h le
example : ¬ check_84890e31113d_46 20240630 ∧ check_84890e31113d_46 20240701 := by
  unfold check_84890e31113d_46 reached
  decide

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第三十一条（节选）　本条例自2025年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22f85990662f_31 := reached 20250601
theorem rule_22f85990662f_31 (d : Nat) (h : check_22f85990662f_31 d) (later : Nat) (le : d ≤ later) :
    check_22f85990662f_31 later := reached_later h le
example : ¬ check_22f85990662f_31 20250531 ∧ check_22f85990662f_31 20250601 := by
  unfold check_22f85990662f_31 reached
  decide

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第六十一条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e52eec342f2_61 := reached 20221001
theorem rule_0e52eec342f2_61 (d : Nat) (h : check_0e52eec342f2_61 d) (later : Nat) (le : d ≤ later) :
    check_0e52eec342f2_61 later := reached_later h le
example : ¬ check_0e52eec342f2_61 20220930 ∧ check_0e52eec342f2_61 20221001 := by
  unfold check_0e52eec342f2_61 reached
  decide

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第二十六条（节选）　本条例自1995年5月30日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a95482820f0a_26 := reached 19950530
theorem rule_a95482820f0a_26 (d : Nat) (h : check_a95482820f0a_26 d) (later : Nat) (le : d ≤ later) :
    check_a95482820f0a_26 later := reached_later h le
example : ¬ check_a95482820f0a_26 19950529 ∧ check_a95482820f0a_26 19950530 := by
  unfold check_a95482820f0a_26 reached
  decide

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第四十一条（节选）　本条例自2011年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_389391b7d573_41 := reached 20110701
theorem rule_389391b7d573_41 (d : Nat) (h : check_389391b7d573_41 d) (later : Nat) (le : d ≤ later) :
    check_389391b7d573_41 later := reached_later h le
example : ¬ check_389391b7d573_41 20110630 ∧ check_389391b7d573_41 20110701 := by
  unfold check_389391b7d573_41 reached
  decide

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第三十六条（节选）　本条例自2024年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d04208e346a6_36 := reached 20241201
theorem rule_d04208e346a6_36 (d : Nat) (h : check_d04208e346a6_36 d) (later : Nat) (le : d ≤ later) :
    check_d04208e346a6_36 later := reached_later h le
example : ¬ check_d04208e346a6_36 20241130 ∧ check_d04208e346a6_36 20241201 := by
  unfold check_d04208e346a6_36 reached
  decide

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第五十条（节选）　本条例自2013年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6bd0c9510954_50 := reached 20130701
theorem rule_6bd0c9510954_50 (d : Nat) (h : check_6bd0c9510954_50 d) (later : Nat) (le : d ≤ later) :
    check_6bd0c9510954_50 later := reached_later h le
example : ¬ check_6bd0c9510954_50 20130630 ∧ check_6bd0c9510954_50 20130701 := by
  unfold check_6bd0c9510954_50 reached
  decide

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第三十二条（节选）　本条例自1998年1月7日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_efda952372af_32 := reached 19980107
theorem rule_efda952372af_32 (d : Nat) (h : check_efda952372af_32 d) (later : Nat) (le : d ≤ later) :
    check_efda952372af_32 later := reached_later h le
example : ¬ check_efda952372af_32 19980106 ∧ check_efda952372af_32 19980107 := by
  unfold check_efda952372af_32 reached
  decide

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第三十九条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8917d8171631_39 := reached 20160701
theorem rule_8917d8171631_39 (d : Nat) (h : check_8917d8171631_39 d) (later : Nat) (le : d ≤ later) :
    check_8917d8171631_39 later := reached_later h le
example : ¬ check_8917d8171631_39 20160630 ∧ check_8917d8171631_39 20160701 := by
  unfold check_8917d8171631_39 reached
  decide

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第二十八条（节选）　本条例自1994年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_78251c3ff5b0_28 := reached 19940101
theorem rule_78251c3ff5b0_28 (d : Nat) (h : check_78251c3ff5b0_28 d) (later : Nat) (le : d ≤ later) :
    check_78251c3ff5b0_28 later := reached_later h le
example : ¬ check_78251c3ff5b0_28 19931231 ∧ check_78251c3ff5b0_28 19940101 := by
  unfold check_78251c3ff5b0_28 reached
  decide

/- 《广西壮族自治区规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92c19cf34662
原文节选
第五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94065afd3386_5 (published day : Nat) := reached published day
theorem rule_94065afd3386_5 (published d later : Nat) (h : check_94065afd3386_5 published d) (le : d ≤ later) :
    check_94065afd3386_5 published later := reached_later h le
example : ¬ check_94065afd3386_5 20240229 20240228 := by
  unfold check_94065afd3386_5 reached
  decide
example : check_94065afd3386_5 20240229 20240229 ∧ check_94065afd3386_5 20240229 20240301 := by
  unfold check_94065afd3386_5 reached
  decide

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第三十九条（节选）　本条例自1996年11月30日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e9ac936dafa_39 := reached 19961130
theorem rule_0e9ac936dafa_39 (d : Nat) (h : check_0e9ac936dafa_39 d) (later : Nat) (le : d ≤ later) :
    check_0e9ac936dafa_39 later := reached_later h le
example : ¬ check_0e9ac936dafa_39 19961129 ∧ check_0e9ac936dafa_39 19961130 := by
  unfold check_0e9ac936dafa_39 reached
  decide

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第二十九条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39c6fad0c7ba_29 := reached 20071001
theorem rule_39c6fad0c7ba_29 (d : Nat) (h : check_39c6fad0c7ba_29 d) (later : Nat) (le : d ≤ later) :
    check_39c6fad0c7ba_29 later := reached_later h le
example : ¬ check_39c6fad0c7ba_29 20070930 ∧ check_39c6fad0c7ba_29 20071001 := by
  unfold check_39c6fad0c7ba_29 reached
  decide

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第二十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fb53560c8771_21 (published day : Nat) := reached published day
theorem rule_fb53560c8771_21 (published d later : Nat) (h : check_fb53560c8771_21 published d) (le : d ≤ later) :
    check_fb53560c8771_21 published later := reached_later h le
example : ¬ check_fb53560c8771_21 20240229 20240228 := by
  unfold check_fb53560c8771_21 reached
  decide
example : check_fb53560c8771_21 20240229 20240229 ∧ check_fb53560c8771_21 20240229 20240301 := by
  unfold check_fb53560c8771_21 reached
  decide

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第七十九条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ae4e0e4396f_79 := reached 20100101
theorem rule_2ae4e0e4396f_79 (d : Nat) (h : check_2ae4e0e4396f_79 d) (later : Nat) (le : d ≤ later) :
    check_2ae4e0e4396f_79 later := reached_later h le
example : ¬ check_2ae4e0e4396f_79 20091231 ∧ check_2ae4e0e4396f_79 20100101 := by
  unfold check_2ae4e0e4396f_79 reached
  decide

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第三十九条（节选）　本条例自2007年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80f6237fcd7d_39 := reached 20070901
theorem rule_80f6237fcd7d_39 (d : Nat) (h : check_80f6237fcd7d_39 d) (later : Nat) (le : d ≤ later) :
    check_80f6237fcd7d_39 later := reached_later h le
example : ¬ check_80f6237fcd7d_39 20070831 ∧ check_80f6237fcd7d_39 20070901 := by
  unfold check_80f6237fcd7d_39 reached
  decide

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第五十二条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_395b168e7eb3_52 := reached 20121001
theorem rule_395b168e7eb3_52 (d : Nat) (h : check_395b168e7eb3_52 d) (later : Nat) (le : d ≤ later) :
    check_395b168e7eb3_52 later := reached_later h le
example : ¬ check_395b168e7eb3_52 20120930 ∧ check_395b168e7eb3_52 20121001 := by
  unfold check_395b168e7eb3_52 reached
  decide

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第三十二条（节选）　本条例自2002年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_411729dea105_32 := reached 20020701
theorem rule_411729dea105_32 (d : Nat) (h : check_411729dea105_32 d) (later : Nat) (le : d ≤ later) :
    check_411729dea105_32 later := reached_later h le
example : ¬ check_411729dea105_32 20020630 ∧ check_411729dea105_32 20020701 := by
  unfold check_411729dea105_32 reached
  decide

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第六十条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2defe9659d0d_60 := reached 20191001
theorem rule_2defe9659d0d_60 (d : Nat) (h : check_2defe9659d0d_60 d) (later : Nat) (le : d ≤ later) :
    check_2defe9659d0d_60 later := reached_later h le
example : ¬ check_2defe9659d0d_60 20190930 ∧ check_2defe9659d0d_60 20191001 := by
  unfold check_2defe9659d0d_60 reached
  decide

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第五十七条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1bc0869c33b6_57 := reached 20120501
theorem rule_1bc0869c33b6_57 (d : Nat) (h : check_1bc0869c33b6_57 d) (later : Nat) (le : d ≤ later) :
    check_1bc0869c33b6_57 later := reached_later h le
example : ¬ check_1bc0869c33b6_57 20120430 ∧ check_1bc0869c33b6_57 20120501 := by
  unfold check_1bc0869c33b6_57 reached
  decide

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第五十二条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7666d3403b1_52 := reached 20170101
theorem rule_f7666d3403b1_52 (d : Nat) (h : check_f7666d3403b1_52 d) (later : Nat) (le : d ≤ later) :
    check_f7666d3403b1_52 later := reached_later h le
example : ¬ check_f7666d3403b1_52 20161231 ∧ check_f7666d3403b1_52 20170101 := by
  unfold check_f7666d3403b1_52 reached
  decide

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第六十二条（节选）　本条例自2023年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_716111822760_62 := reached 20230501
theorem rule_716111822760_62 (d : Nat) (h : check_716111822760_62 d) (later : Nat) (le : d ≤ later) :
    check_716111822760_62 later := reached_later h le
example : ¬ check_716111822760_62 20230430 ∧ check_716111822760_62 20230501 := by
  unfold check_716111822760_62 reached
  decide

/- 《广西壮族自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da
原文节选
第十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ede376892dc_16 (published day : Nat) := reached published day
theorem rule_2ede376892dc_16 (published d later : Nat) (h : check_2ede376892dc_16 published d) (le : d ≤ later) :
    check_2ede376892dc_16 published later := reached_later h le
example : ¬ check_2ede376892dc_16 20240229 20240228 := by
  unfold check_2ede376892dc_16 reached
  decide
example : check_2ede376892dc_16 20240229 20240229 ∧ check_2ede376892dc_16 20240229 20240301 := by
  unfold check_2ede376892dc_16 reached
  decide

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第二十五条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e38e2c5daf31_25 := reached 20080101
theorem rule_e38e2c5daf31_25 (d : Nat) (h : check_e38e2c5daf31_25 d) (later : Nat) (le : d ≤ later) :
    check_e38e2c5daf31_25 later := reached_later h le
example : ¬ check_e38e2c5daf31_25 20071231 ∧ check_e38e2c5daf31_25 20080101 := by
  unfold check_e38e2c5daf31_25 reached
  decide

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第五十三条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7fb4ee274020_53 := reached 20210701
theorem rule_7fb4ee274020_53 (d : Nat) (h : check_7fb4ee274020_53 d) (later : Nat) (le : d ≤ later) :
    check_7fb4ee274020_53 later := reached_later h le
example : ¬ check_7fb4ee274020_53 20210630 ∧ check_7fb4ee274020_53 20210701 := by
  unfold check_7fb4ee274020_53 reached
  decide

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第四十八条（节选）　本条例自1999年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad85c9b891b0_48 := reached 19991101
theorem rule_ad85c9b891b0_48 (d : Nat) (h : check_ad85c9b891b0_48 d) (later : Nat) (le : d ≤ later) :
    check_ad85c9b891b0_48 later := reached_later h le
example : ¬ check_ad85c9b891b0_48 19991031 ∧ check_ad85c9b891b0_48 19991101 := by
  unfold check_ad85c9b891b0_48 reached
  decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第八十七条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_17b6ffb4d880_87 := reached 20190601
theorem rule_17b6ffb4d880_87 (d : Nat) (h : check_17b6ffb4d880_87 d) (later : Nat) (le : d ≤ later) :
    check_17b6ffb4d880_87 later := reached_later h le
example : ¬ check_17b6ffb4d880_87 20190531 ∧ check_17b6ffb4d880_87 20190601 := by
  unfold check_17b6ffb4d880_87 reached
  decide

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第四十九条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5651f64cedf_49 := reached 20170701
theorem rule_a5651f64cedf_49 (d : Nat) (h : check_a5651f64cedf_49 d) (later : Nat) (le : d ≤ later) :
    check_a5651f64cedf_49 later := reached_later h le
example : ¬ check_a5651f64cedf_49 20170630 ∧ check_a5651f64cedf_49 20170701 := by
  unfold check_a5651f64cedf_49 reached
  decide

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第四十条（节选）　本条例自2011年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11b5f0992d8d_40 := reached 20110601
theorem rule_11b5f0992d8d_40 (d : Nat) (h : check_11b5f0992d8d_40 d) (later : Nat) (le : d ≤ later) :
    check_11b5f0992d8d_40 later := reached_later h le
example : ¬ check_11b5f0992d8d_40 20110531 ∧ check_11b5f0992d8d_40 20110601 := by
  unfold check_11b5f0992d8d_40 reached
  decide

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第五十一条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a940fc36abe8_51 := reached 20221001
theorem rule_a940fc36abe8_51 (d : Nat) (h : check_a940fc36abe8_51 d) (later : Nat) (le : d ≤ later) :
    check_a940fc36abe8_51 later := reached_later h le
example : ¬ check_a940fc36abe8_51 20220930 ∧ check_a940fc36abe8_51 20221001 := by
  unfold check_a940fc36abe8_51 reached
  decide

end LocalLaw.Supplement
