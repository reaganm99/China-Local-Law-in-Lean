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

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第三十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2bcc2f292a39_30 (published day : Nat) := reached published day
theorem rule_2bcc2f292a39_30 (published d later : Nat) (h : check_2bcc2f292a39_30 published d) (le : d ≤ later) :
    check_2bcc2f292a39_30 published later := reached_later h le
example : ¬ check_2bcc2f292a39_30 20240229 20240228 := by
  unfold check_2bcc2f292a39_30 reached
  decide
example : check_2bcc2f292a39_30 20240229 20240229 ∧ check_2bcc2f292a39_30 20240229 20240301 := by
  unfold check_2bcc2f292a39_30 reached
  decide

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第三十九条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72f7661f52a4_39 := reached 20111201
theorem rule_72f7661f52a4_39 (d : Nat) (h : check_72f7661f52a4_39 d) (later : Nat) (le : d ≤ later) :
    check_72f7661f52a4_39 later := reached_later h le
example : ¬ check_72f7661f52a4_39 20111130 ∧ check_72f7661f52a4_39 20111201 := by
  unfold check_72f7661f52a4_39 reached
  decide

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第二十条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d6e0292b4402_20 (published day : Nat) := reached published day
theorem rule_d6e0292b4402_20 (published d later : Nat) (h : check_d6e0292b4402_20 published d) (le : d ≤ later) :
    check_d6e0292b4402_20 published later := reached_later h le
example : ¬ check_d6e0292b4402_20 20240229 20240228 := by
  unfold check_d6e0292b4402_20 reached
  decide
example : check_d6e0292b4402_20 20240229 20240229 ∧ check_d6e0292b4402_20 20240229 20240301 := by
  unfold check_d6e0292b4402_20 reached
  decide

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第五十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad2f08168a05_59 (published day : Nat) := reached published day
theorem rule_ad2f08168a05_59 (published d later : Nat) (h : check_ad2f08168a05_59 published d) (le : d ≤ later) :
    check_ad2f08168a05_59 published later := reached_later h le
example : ¬ check_ad2f08168a05_59 20240229 20240228 := by
  unfold check_ad2f08168a05_59 reached
  decide
example : check_ad2f08168a05_59 20240229 20240229 ∧ check_ad2f08168a05_59 20240229 20240301 := by
  unfold check_ad2f08168a05_59 reached
  decide

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第七十九条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a43a59234a9_79 (published day : Nat) := reached published day
theorem rule_2a43a59234a9_79 (published d later : Nat) (h : check_2a43a59234a9_79 published d) (le : d ≤ later) :
    check_2a43a59234a9_79 published later := reached_later h le
example : ¬ check_2a43a59234a9_79 20240229 20240228 := by
  unfold check_2a43a59234a9_79 reached
  decide
example : check_2a43a59234a9_79 20240229 20240229 ∧ check_2a43a59234a9_79 20240229 20240301 := by
  unfold check_2a43a59234a9_79 reached
  decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第五十二条（节选）　本条例自2013年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d63762267307_52 := reached 20130701
theorem rule_d63762267307_52 (d : Nat) (h : check_d63762267307_52 d) (later : Nat) (le : d ≤ later) :
    check_d63762267307_52 later := reached_later h le
example : ¬ check_d63762267307_52 20130630 ∧ check_d63762267307_52 20130701 := by
  unfold check_d63762267307_52 reached
  decide

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第二十五条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e033b96895f6_25 := reached 20110301
theorem rule_e033b96895f6_25 (d : Nat) (h : check_e033b96895f6_25 d) (later : Nat) (le : d ≤ later) :
    check_e033b96895f6_25 later := reached_later h le
example : ¬ check_e033b96895f6_25 20110228 ∧ check_e033b96895f6_25 20110301 := by
  unfold check_e033b96895f6_25 reached
  decide

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第三十五条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95439ec4bd5f_35 := reached 20140101
theorem rule_95439ec4bd5f_35 (d : Nat) (h : check_95439ec4bd5f_35 d) (later : Nat) (le : d ≤ later) :
    check_95439ec4bd5f_35 later := reached_later h le
example : ¬ check_95439ec4bd5f_35 20131231 ∧ check_95439ec4bd5f_35 20140101 := by
  unfold check_95439ec4bd5f_35 reached
  decide

/- 《昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4
原文节选
第十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_40cac6144dfc_16 (published day : Nat) := reached published day
theorem rule_40cac6144dfc_16 (published d later : Nat) (h : check_40cac6144dfc_16 published d) (le : d ≤ later) :
    check_40cac6144dfc_16 published later := reached_later h le
example : ¬ check_40cac6144dfc_16 20240229 20240228 := by
  unfold check_40cac6144dfc_16 reached
  decide
example : check_40cac6144dfc_16 20240229 20240229 ∧ check_40cac6144dfc_16 20240229 20240301 := by
  unfold check_40cac6144dfc_16 reached
  decide

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第四十六条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1fb030bb8a9d_46 := reached 20200501
theorem rule_1fb030bb8a9d_46 (d : Nat) (h : check_1fb030bb8a9d_46 d) (later : Nat) (le : d ≤ later) :
    check_1fb030bb8a9d_46 later := reached_later h le
example : ¬ check_1fb030bb8a9d_46 20200430 ∧ check_1fb030bb8a9d_46 20200501 := by
  unfold check_1fb030bb8a9d_46 reached
  decide

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第三十一条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_849a9b82c6da_31 := reached 20120101
theorem rule_849a9b82c6da_31 (d : Nat) (h : check_849a9b82c6da_31 d) (later : Nat) (le : d ≤ later) :
    check_849a9b82c6da_31 later := reached_later h le
example : ¬ check_849a9b82c6da_31 20111231 ∧ check_849a9b82c6da_31 20120101 := by
  unfold check_849a9b82c6da_31 reached
  decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第六十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56aa018d56cd_65 := reached 20180101
theorem rule_56aa018d56cd_65 (d : Nat) (h : check_56aa018d56cd_65 d) (later : Nat) (le : d ≤ later) :
    check_56aa018d56cd_65 later := reached_later h le
example : ¬ check_56aa018d56cd_65 20171231 ∧ check_56aa018d56cd_65 20180101 := by
  unfold check_56aa018d56cd_65 reached
  decide

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第四十九条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc9b53592022_49 := reached 20220101
theorem rule_bc9b53592022_49 (d : Nat) (h : check_bc9b53592022_49 d) (later : Nat) (le : d ≤ later) :
    check_bc9b53592022_49 later := reached_later h le
example : ¬ check_bc9b53592022_49 20211231 ∧ check_bc9b53592022_49 20220101 := by
  unfold check_bc9b53592022_49 reached
  decide

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第四十一条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ada2b8e38d2_41 := reached 20130301
theorem rule_7ada2b8e38d2_41 (d : Nat) (h : check_7ada2b8e38d2_41 d) (later : Nat) (le : d ≤ later) :
    check_7ada2b8e38d2_41 later := reached_later h le
example : ¬ check_7ada2b8e38d2_41 20130228 ∧ check_7ada2b8e38d2_41 20130301 := by
  unfold check_7ada2b8e38d2_41 reached
  decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第四十六条（节选）　本条例自2015年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2c1eed80d09_46 := reached 20150701
theorem rule_b2c1eed80d09_46 (d : Nat) (h : check_b2c1eed80d09_46 d) (later : Nat) (le : d ≤ later) :
    check_b2c1eed80d09_46 later := reached_later h le
example : ¬ check_b2c1eed80d09_46 20150630 ∧ check_b2c1eed80d09_46 20150701 := by
  unfold check_b2c1eed80d09_46 reached
  decide

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第三十九条（节选）　本条例自2013年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e0b7f11ad147_39 := reached 20130701
theorem rule_e0b7f11ad147_39 (d : Nat) (h : check_e0b7f11ad147_39 d) (later : Nat) (le : d ≤ later) :
    check_e0b7f11ad147_39 later := reached_later h le
example : ¬ check_e0b7f11ad147_39 20130630 ∧ check_e0b7f11ad147_39 20130701 := by
  unfold check_e0b7f11ad147_39 reached
  decide

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第五十四条（节选）　本条例自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_07a174633bef_54 := reached 20060501
theorem rule_07a174633bef_54 (d : Nat) (h : check_07a174633bef_54 d) (later : Nat) (le : d ≤ later) :
    check_07a174633bef_54 later := reached_later h le
example : ¬ check_07a174633bef_54 20060430 ∧ check_07a174633bef_54 20060501 := by
  unfold check_07a174633bef_54 reached
  decide

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第六十二条（节选）　本条例自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9fe057337e06_62 := reached 20181101
theorem rule_9fe057337e06_62 (d : Nat) (h : check_9fe057337e06_62 d) (later : Nat) (le : d ≤ later) :
    check_9fe057337e06_62 later := reached_later h le
example : ¬ check_9fe057337e06_62 20181031 ∧ check_9fe057337e06_62 20181101 := by
  unfold check_9fe057337e06_62 reached
  decide

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第三十五条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_683f3652a228_35 := reached 20110101
theorem rule_683f3652a228_35 (d : Nat) (h : check_683f3652a228_35 d) (later : Nat) (le : d ≤ later) :
    check_683f3652a228_35 later := reached_later h le
example : ¬ check_683f3652a228_35 20101231 ∧ check_683f3652a228_35 20110101 := by
  unfold check_683f3652a228_35 reached
  decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第五十七条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b731d81dfe0d_57 := reached 20260101
theorem rule_b731d81dfe0d_57 (d : Nat) (h : check_b731d81dfe0d_57 d) (later : Nat) (le : d ≤ later) :
    check_b731d81dfe0d_57 later := reached_later h le
example : ¬ check_b731d81dfe0d_57 20251231 ∧ check_b731d81dfe0d_57 20260101 := by
  unfold check_b731d81dfe0d_57 reached
  decide

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第四十七条（节选）　本条例自2019年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9068056a7dfd_47 := reached 20190801
theorem rule_9068056a7dfd_47 (d : Nat) (h : check_9068056a7dfd_47 d) (later : Nat) (le : d ≤ later) :
    check_9068056a7dfd_47 later := reached_later h le
example : ¬ check_9068056a7dfd_47 20190731 ∧ check_9068056a7dfd_47 20190801 := by
  unfold check_9068056a7dfd_47 reached
  decide

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第五十九条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2de1d706e95b_59 := reached 20210301
theorem rule_2de1d706e95b_59 (d : Nat) (h : check_2de1d706e95b_59 d) (later : Nat) (le : d ≤ later) :
    check_2de1d706e95b_59 later := reached_later h le
example : ¬ check_2de1d706e95b_59 20210228 ∧ check_2de1d706e95b_59 20210301 := by
  unfold check_2de1d706e95b_59 reached
  decide

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第二十二条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe97ab6ebb28_22 := reached 20170301
theorem rule_fe97ab6ebb28_22 (d : Nat) (h : check_fe97ab6ebb28_22 d) (later : Nat) (le : d ≤ later) :
    check_fe97ab6ebb28_22 later := reached_later h le
example : ¬ check_fe97ab6ebb28_22 20170228 ∧ check_fe97ab6ebb28_22 20170301 := by
  unfold check_fe97ab6ebb28_22 reached
  decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第五十二条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8e5cba23f30_52 := reached 20200101
theorem rule_b8e5cba23f30_52 (d : Nat) (h : check_b8e5cba23f30_52 d) (later : Nat) (le : d ≤ later) :
    check_b8e5cba23f30_52 later := reached_later h le
example : ¬ check_b8e5cba23f30_52 20191231 ∧ check_b8e5cba23f30_52 20200101 := by
  unfold check_b8e5cba23f30_52 reached
  decide

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第二十六条（节选）　本条例自2004年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34dc228e38ec_26 := reached 20040501
theorem rule_34dc228e38ec_26 (d : Nat) (h : check_34dc228e38ec_26 d) (later : Nat) (le : d ≤ later) :
    check_34dc228e38ec_26 later := reached_later h le
example : ¬ check_34dc228e38ec_26 20040430 ∧ check_34dc228e38ec_26 20040501 := by
  unfold check_34dc228e38ec_26 reached
  decide

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第四十九条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3aa9a383fe68_49 := reached 20190901
theorem rule_3aa9a383fe68_49 (d : Nat) (h : check_3aa9a383fe68_49 d) (later : Nat) (le : d ≤ later) :
    check_3aa9a383fe68_49 later := reached_later h le
example : ¬ check_3aa9a383fe68_49 20190831 ∧ check_3aa9a383fe68_49 20190901 := by
  unfold check_3aa9a383fe68_49 reached
  decide

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fde551179e24_31 (published day : Nat) := reached published day
theorem rule_fde551179e24_31 (published d later : Nat) (h : check_fde551179e24_31 published d) (le : d ≤ later) :
    check_fde551179e24_31 published later := reached_later h le
example : ¬ check_fde551179e24_31 20240229 20240228 := by
  unfold check_fde551179e24_31 reached
  decide
example : check_fde551179e24_31 20240229 20240229 ∧ check_fde551179e24_31 20240229 20240301 := by
  unfold check_fde551179e24_31 reached
  decide

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第三十七条（节选）　本条例自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c29325dfb70_37 := reached 20100901
theorem rule_1c29325dfb70_37 (d : Nat) (h : check_1c29325dfb70_37 d) (later : Nat) (le : d ≤ later) :
    check_1c29325dfb70_37 later := reached_later h le
example : ¬ check_1c29325dfb70_37 20100831 ∧ check_1c29325dfb70_37 20100901 := by
  unfold check_1c29325dfb70_37 reached
  decide

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第三十五条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ba129a496f0_35 := reached 20110101
theorem rule_9ba129a496f0_35 (d : Nat) (h : check_9ba129a496f0_35 d) (later : Nat) (le : d ≤ later) :
    check_9ba129a496f0_35 later := reached_later h le
example : ¬ check_9ba129a496f0_35 20101231 ∧ check_9ba129a496f0_35 20110101 := by
  unfold check_9ba129a496f0_35 reached
  decide

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第四十一条（节选）　本条例自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1205c19a06f3_41 := reached 20041001
theorem rule_1205c19a06f3_41 (d : Nat) (h : check_1205c19a06f3_41 d) (later : Nat) (le : d ≤ later) :
    check_1205c19a06f3_41 later := reached_later h le
example : ¬ check_1205c19a06f3_41 20040930 ∧ check_1205c19a06f3_41 20041001 := by
  unfold check_1205c19a06f3_41 reached
  decide

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第三十九条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16951e37d460_39 := reached 20170101
theorem rule_16951e37d460_39 (d : Nat) (h : check_16951e37d460_39 d) (later : Nat) (le : d ≤ later) :
    check_16951e37d460_39 later := reached_later h le
example : ¬ check_16951e37d460_39 20161231 ∧ check_16951e37d460_39 20170101 := by
  unfold check_16951e37d460_39 reached
  decide

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第二十四条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b486ba50a4e7_24 := reached 20110501
theorem rule_b486ba50a4e7_24 (d : Nat) (h : check_b486ba50a4e7_24 d) (later : Nat) (le : d ≤ later) :
    check_b486ba50a4e7_24 later := reached_later h le
example : ¬ check_b486ba50a4e7_24 20110430 ∧ check_b486ba50a4e7_24 20110501 := by
  unfold check_b486ba50a4e7_24 reached
  decide

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第三十九条（节选）　本条例自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_846d07661d62_39 := reached 20060501
theorem rule_846d07661d62_39 (d : Nat) (h : check_846d07661d62_39 d) (later : Nat) (le : d ≤ later) :
    check_846d07661d62_39 later := reached_later h le
example : ¬ check_846d07661d62_39 20060430 ∧ check_846d07661d62_39 20060501 := by
  unfold check_846d07661d62_39 reached
  decide

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第四十五条（节选）　本条例自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89fe06818301_45 := reached 20100501
theorem rule_89fe06818301_45 (d : Nat) (h : check_89fe06818301_45 d) (later : Nat) (le : d ≤ later) :
    check_89fe06818301_45 later := reached_later h le
example : ¬ check_89fe06818301_45 20100430 ∧ check_89fe06818301_45 20100501 := by
  unfold check_89fe06818301_45 reached
  decide

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第三十七条（节选）　本条例自2015年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_966939bbf22f_37 := reached 20150901
theorem rule_966939bbf22f_37 (d : Nat) (h : check_966939bbf22f_37 d) (later : Nat) (le : d ≤ later) :
    check_966939bbf22f_37 later := reached_later h le
example : ¬ check_966939bbf22f_37 20150831 ∧ check_966939bbf22f_37 20150901 := by
  unfold check_966939bbf22f_37 reached
  decide

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第二十二条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_21dfa473474e_22 := reached 20150301
theorem rule_21dfa473474e_22 (d : Nat) (h : check_21dfa473474e_22 d) (later : Nat) (le : d ≤ later) :
    check_21dfa473474e_22 later := reached_later h le
example : ¬ check_21dfa473474e_22 20150228 ∧ check_21dfa473474e_22 20150301 := by
  unfold check_21dfa473474e_22 reached
  decide

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第三十条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f4e1f81339bd_30 := reached 20240501
theorem rule_f4e1f81339bd_30 (d : Nat) (h : check_f4e1f81339bd_30 d) (later : Nat) (le : d ≤ later) :
    check_f4e1f81339bd_30 later := reached_later h le
example : ¬ check_f4e1f81339bd_30 20240430 ∧ check_f4e1f81339bd_30 20240501 := by
  unfold check_f4e1f81339bd_30 reached
  decide

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3ea0235e0099_27 (published day : Nat) := reached published day
theorem rule_3ea0235e0099_27 (published d later : Nat) (h : check_3ea0235e0099_27 published d) (le : d ≤ later) :
    check_3ea0235e0099_27 published later := reached_later h le
example : ¬ check_3ea0235e0099_27 20240229 20240228 := by
  unfold check_3ea0235e0099_27 reached
  decide
example : check_3ea0235e0099_27 20240229 20240229 ∧ check_3ea0235e0099_27 20240229 20240301 := by
  unfold check_3ea0235e0099_27 reached
  decide

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第三十五条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_09c65fb6cccb_35 := reached 20130301
theorem rule_09c65fb6cccb_35 (d : Nat) (h : check_09c65fb6cccb_35 d) (later : Nat) (le : d ≤ later) :
    check_09c65fb6cccb_35 later := reached_later h le
example : ¬ check_09c65fb6cccb_35 20130228 ∧ check_09c65fb6cccb_35 20130301 := by
  unfold check_09c65fb6cccb_35 reached
  decide

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第三十三条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9134a8b2eaa8_33 := reached 20110301
theorem rule_9134a8b2eaa8_33 (d : Nat) (h : check_9134a8b2eaa8_33 d) (later : Nat) (le : d ≤ later) :
    check_9134a8b2eaa8_33 later := reached_later h le
example : ¬ check_9134a8b2eaa8_33 20110228 ∧ check_9134a8b2eaa8_33 20110301 := by
  unfold check_9134a8b2eaa8_33 reached
  decide

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第四十八条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e1db376a4822_48 := reached 20160601
theorem rule_e1db376a4822_48 (d : Nat) (h : check_e1db376a4822_48 d) (later : Nat) (le : d ≤ later) :
    check_e1db376a4822_48 later := reached_later h le
example : ¬ check_e1db376a4822_48 20160531 ∧ check_e1db376a4822_48 20160601 := by
  unfold check_e1db376a4822_48 reached
  decide

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第四十六条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52a38d29d67c_46 := reached 20201201
theorem rule_52a38d29d67c_46 (d : Nat) (h : check_52a38d29d67c_46 d) (later : Nat) (le : d ≤ later) :
    check_52a38d29d67c_46 later := reached_later h le
example : ¬ check_52a38d29d67c_46 20201130 ∧ check_52a38d29d67c_46 20201201 := by
  unfold check_52a38d29d67c_46 reached
  decide

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第四十七条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8e05d4791ce3_47 := reached 20230601
theorem rule_8e05d4791ce3_47 (d : Nat) (h : check_8e05d4791ce3_47 d) (later : Nat) (le : d ≤ later) :
    check_8e05d4791ce3_47 later := reached_later h le
example : ¬ check_8e05d4791ce3_47 20230531 ∧ check_8e05d4791ce3_47 20230601 := by
  unfold check_8e05d4791ce3_47 reached
  decide

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第四十三条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6932ab7639aa_43 := reached 20141001
theorem rule_6932ab7639aa_43 (d : Nat) (h : check_6932ab7639aa_43 d) (later : Nat) (le : d ≤ later) :
    check_6932ab7639aa_43 later := reached_later h le
example : ¬ check_6932ab7639aa_43 20140930 ∧ check_6932ab7639aa_43 20141001 := by
  unfold check_6932ab7639aa_43 reached
  decide

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第三十八条（节选）　本条例自2008年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_55771e4f3040_38 := reached 20080701
theorem rule_55771e4f3040_38 (d : Nat) (h : check_55771e4f3040_38 d) (later : Nat) (le : d ≤ later) :
    check_55771e4f3040_38 later := reached_later h le
example : ¬ check_55771e4f3040_38 20080630 ∧ check_55771e4f3040_38 20080701 := by
  unfold check_55771e4f3040_38 reached
  decide

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第六十条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e3c948f57b0_60 := reached 20210101
theorem rule_5e3c948f57b0_60 (d : Nat) (h : check_5e3c948f57b0_60 d) (later : Nat) (le : d ≤ later) :
    check_5e3c948f57b0_60 later := reached_later h le
example : ¬ check_5e3c948f57b0_60 20201231 ∧ check_5e3c948f57b0_60 20210101 := by
  unfold check_5e3c948f57b0_60 reached
  decide

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第四十六条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_961704906fb9_46 := reached 20121001
theorem rule_961704906fb9_46 (d : Nat) (h : check_961704906fb9_46 d) (later : Nat) (le : d ≤ later) :
    check_961704906fb9_46 later := reached_later h le
example : ¬ check_961704906fb9_46 20120930 ∧ check_961704906fb9_46 20121001 := by
  unfold check_961704906fb9_46 reached
  decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第八十八条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fbea430a187b_88 := reached 20180701
theorem rule_fbea430a187b_88 (d : Nat) (h : check_fbea430a187b_88 d) (later : Nat) (le : d ≤ later) :
    check_fbea430a187b_88 later := reached_later h le
example : ¬ check_fbea430a187b_88 20180630 ∧ check_fbea430a187b_88 20180701 := by
  unfold check_fbea430a187b_88 reached
  decide

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第二十六条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42ecadf79dfa_26 := reached 20100101
theorem rule_42ecadf79dfa_26 (d : Nat) (h : check_42ecadf79dfa_26 d) (later : Nat) (le : d ≤ later) :
    check_42ecadf79dfa_26 later := reached_later h le
example : ¬ check_42ecadf79dfa_26 20091231 ∧ check_42ecadf79dfa_26 20100101 := by
  unfold check_42ecadf79dfa_26 reached
  decide

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第二十四条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_673143c14a88_24 := reached 20111201
theorem rule_673143c14a88_24 (d : Nat) (h : check_673143c14a88_24 d) (later : Nat) (le : d ≤ later) :
    check_673143c14a88_24 later := reached_later h le
example : ¬ check_673143c14a88_24 20111130 ∧ check_673143c14a88_24 20111201 := by
  unfold check_673143c14a88_24 reached
  decide

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第二十九条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_757eb7f43d28_29 := reached 20141201
theorem rule_757eb7f43d28_29 (d : Nat) (h : check_757eb7f43d28_29 d) (later : Nat) (le : d ≤ later) :
    check_757eb7f43d28_29 later := reached_later h le
example : ¬ check_757eb7f43d28_29 20141130 ∧ check_757eb7f43d28_29 20141201 := by
  unfold check_757eb7f43d28_29 reached
  decide

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第三十三条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6603e1f86389_33 := reached 20141201
theorem rule_6603e1f86389_33 (d : Nat) (h : check_6603e1f86389_33 d) (later : Nat) (le : d ≤ later) :
    check_6603e1f86389_33 later := reached_later h le
example : ¬ check_6603e1f86389_33 20141130 ∧ check_6603e1f86389_33 20141201 := by
  unfold check_6603e1f86389_33 reached
  decide

end LocalLaw.Supplement
