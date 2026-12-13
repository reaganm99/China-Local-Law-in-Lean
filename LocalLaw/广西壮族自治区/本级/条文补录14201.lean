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

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第五十七条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d28d182bb973_57 := reached 20171001
theorem rule_d28d182bb973_57 (d : Nat) (h : check_d28d182bb973_57 d) (later : Nat) (le : d ≤ later) :
    check_d28d182bb973_57 later := reached_later h le
example : ¬ check_d28d182bb973_57 20170930 ∧ check_d28d182bb973_57 20171001 := by
  unfold check_d28d182bb973_57 reached
  decide

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第五十条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2448ebc1a6ee_50 := reached 20200901
theorem rule_2448ebc1a6ee_50 (d : Nat) (h : check_2448ebc1a6ee_50 d) (later : Nat) (le : d ≤ later) :
    check_2448ebc1a6ee_50 later := reached_later h le
example : ¬ check_2448ebc1a6ee_50 20200831 ∧ check_2448ebc1a6ee_50 20200901 := by
  unfold check_2448ebc1a6ee_50 reached
  decide

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第三十六条（节选）　本条例自2012年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eff5ff5e8164_36 := reached 20120901
theorem rule_eff5ff5e8164_36 (d : Nat) (h : check_eff5ff5e8164_36 d) (later : Nat) (le : d ≤ later) :
    check_eff5ff5e8164_36 later := reached_later h le
example : ¬ check_eff5ff5e8164_36 20120831 ∧ check_eff5ff5e8164_36 20120901 := by
  unfold check_eff5ff5e8164_36 reached
  decide

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第二十条（节选）　本条例自2008年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7dfbe8463b86_20 := reached 20081101
theorem rule_7dfbe8463b86_20 (d : Nat) (h : check_7dfbe8463b86_20 d) (later : Nat) (le : d ≤ later) :
    check_7dfbe8463b86_20 later := reached_later h le
example : ¬ check_7dfbe8463b86_20 20081031 ∧ check_7dfbe8463b86_20 20081101 := by
  unfold check_7dfbe8463b86_20 reached
  decide

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第五十三条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d5c2d7c2c8b_53 := reached 20241001
theorem rule_1d5c2d7c2c8b_53 (d : Nat) (h : check_1d5c2d7c2c8b_53 d) (later : Nat) (le : d ≤ later) :
    check_1d5c2d7c2c8b_53 later := reached_later h le
example : ¬ check_1d5c2d7c2c8b_53 20240930 ∧ check_1d5c2d7c2c8b_53 20241001 := by
  unfold check_1d5c2d7c2c8b_53 reached
  decide

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第五十二条（节选）　本条例自2009年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4a1151fe19d_52 := reached 20090701
theorem rule_d4a1151fe19d_52 (d : Nat) (h : check_d4a1151fe19d_52 d) (later : Nat) (le : d ≤ later) :
    check_d4a1151fe19d_52 later := reached_later h le
example : ¬ check_d4a1151fe19d_52 20090630 ∧ check_d4a1151fe19d_52 20090701 := by
  unfold check_d4a1151fe19d_52 reached
  decide

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第八十七条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0abd633ae6c7_87 := reached 20220501
theorem rule_0abd633ae6c7_87 (d : Nat) (h : check_0abd633ae6c7_87 d) (later : Nat) (le : d ≤ later) :
    check_0abd633ae6c7_87 later := reached_later h le
example : ¬ check_0abd633ae6c7_87 20220430 ∧ check_0abd633ae6c7_87 20220501 := by
  unfold check_0abd633ae6c7_87 reached
  decide

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第四十五条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72bb4eca39cd_45 := reached 20160701
theorem rule_72bb4eca39cd_45 (d : Nat) (h : check_72bb4eca39cd_45 d) (later : Nat) (le : d ≤ later) :
    check_72bb4eca39cd_45 later := reached_later h le
example : ¬ check_72bb4eca39cd_45 20160630 ∧ check_72bb4eca39cd_45 20160701 := by
  unfold check_72bb4eca39cd_45 reached
  decide

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第六十六条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0506156c8070_66 := reached 20190501
theorem rule_0506156c8070_66 (d : Nat) (h : check_0506156c8070_66 d) (later : Nat) (le : d ≤ later) :
    check_0506156c8070_66 later := reached_later h le
example : ¬ check_0506156c8070_66 20190430 ∧ check_0506156c8070_66 20190501 := by
  unfold check_0506156c8070_66 reached
  decide

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第二十九条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b689571f0aea_29 := reached 20121001
theorem rule_b689571f0aea_29 (d : Nat) (h : check_b689571f0aea_29 d) (later : Nat) (le : d ≤ later) :
    check_b689571f0aea_29 later := reached_later h le
example : ¬ check_b689571f0aea_29 20120930 ∧ check_b689571f0aea_29 20121001 := by
  unfold check_b689571f0aea_29 reached
  decide

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第五十五条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9384ca51bc0b_55 := reached 20220501
theorem rule_9384ca51bc0b_55 (d : Nat) (h : check_9384ca51bc0b_55 d) (later : Nat) (le : d ≤ later) :
    check_9384ca51bc0b_55 later := reached_later h le
example : ¬ check_9384ca51bc0b_55 20220430 ∧ check_9384ca51bc0b_55 20220501 := by
  unfold check_9384ca51bc0b_55 reached
  decide

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第五十三条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0dc394c97bb9_53 := reached 20210101
theorem rule_0dc394c97bb9_53 (d : Nat) (h : check_0dc394c97bb9_53 d) (later : Nat) (le : d ≤ later) :
    check_0dc394c97bb9_53 later := reached_later h le
example : ¬ check_0dc394c97bb9_53 20201231 ∧ check_0dc394c97bb9_53 20210101 := by
  unfold check_0dc394c97bb9_53 reached
  decide

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第十九条（节选）　本办法自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_617d30719cef_19 := reached 20080101
theorem rule_617d30719cef_19 (d : Nat) (h : check_617d30719cef_19 d) (later : Nat) (le : d ≤ later) :
    check_617d30719cef_19 later := reached_later h le
example : ¬ check_617d30719cef_19 20071231 ∧ check_617d30719cef_19 20080101 := by
  unfold check_617d30719cef_19 reached
  decide

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第三十条（节选）　本规则自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e269e9779c04_30 := reached 20090101
theorem rule_e269e9779c04_30 (d : Nat) (h : check_e269e9779c04_30 d) (later : Nat) (le : d ≤ later) :
    check_e269e9779c04_30 later := reached_later h le
example : ¬ check_e269e9779c04_30 20081231 ∧ check_e269e9779c04_30 20090101 := by
  unfold check_e269e9779c04_30 reached
  decide

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第二十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b669e38535e_26 (published day : Nat) := reached published day
theorem rule_5b669e38535e_26 (published d later : Nat) (h : check_5b669e38535e_26 published d) (le : d ≤ later) :
    check_5b669e38535e_26 published later := reached_later h le
example : ¬ check_5b669e38535e_26 20240229 20240228 := by
  unfold check_5b669e38535e_26 reached
  decide
example : check_5b669e38535e_26 20240229 20240229 ∧ check_5b669e38535e_26 20240229 20240301 := by
  unfold check_5b669e38535e_26 reached
  decide

/- 《广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb
原文节选
第十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_254c8ffc1a27_14 (published day : Nat) := reached published day
theorem rule_254c8ffc1a27_14 (published d later : Nat) (h : check_254c8ffc1a27_14 published d) (le : d ≤ later) :
    check_254c8ffc1a27_14 published later := reached_later h le
example : ¬ check_254c8ffc1a27_14 20240229 20240228 := by
  unfold check_254c8ffc1a27_14 reached
  decide
example : check_254c8ffc1a27_14 20240229 20240229 ∧ check_254c8ffc1a27_14 20240229 20240301 := by
  unfold check_254c8ffc1a27_14 reached
  decide

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第五十五条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_20a0ab9dc7a3_55 (published day : Nat) := reached published day
theorem rule_20a0ab9dc7a3_55 (published d later : Nat) (h : check_20a0ab9dc7a3_55 published d) (le : d ≤ later) :
    check_20a0ab9dc7a3_55 published later := reached_later h le
example : ¬ check_20a0ab9dc7a3_55 20240229 20240228 := by
  unfold check_20a0ab9dc7a3_55 reached
  decide
example : check_20a0ab9dc7a3_55 20240229 20240229 ∧ check_20a0ab9dc7a3_55 20240229 20240301 := by
  unfold check_20a0ab9dc7a3_55 reached
  decide

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第七十二条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0c84ee8f95e_72 (published day : Nat) := reached published day
theorem rule_b0c84ee8f95e_72 (published d later : Nat) (h : check_b0c84ee8f95e_72 published d) (le : d ≤ later) :
    check_b0c84ee8f95e_72 published later := reached_later h le
example : ¬ check_b0c84ee8f95e_72 20240229 20240228 := by
  unfold check_b0c84ee8f95e_72 reached
  decide
example : check_b0c84ee8f95e_72 20240229 20240229 ∧ check_b0c84ee8f95e_72 20240229 20240301 := by
  unfold check_b0c84ee8f95e_72 reached
  decide

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第五十八条（节选）　本条例自2015年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_666f3d3ea3ae_58 := reached 20150701
theorem rule_666f3d3ea3ae_58 (d : Nat) (h : check_666f3d3ea3ae_58 d) (later : Nat) (le : d ≤ later) :
    check_666f3d3ea3ae_58 later := reached_later h le
example : ¬ check_666f3d3ea3ae_58 20150630 ∧ check_666f3d3ea3ae_58 20150701 := by
  unfold check_666f3d3ea3ae_58 reached
  decide

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第十八条（节选）　本规定自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_971ee6c30b3c_18 := reached 20220901
theorem rule_971ee6c30b3c_18 (d : Nat) (h : check_971ee6c30b3c_18 d) (later : Nat) (le : d ≤ later) :
    check_971ee6c30b3c_18 later := reached_later h le
example : ¬ check_971ee6c30b3c_18 20220831 ∧ check_971ee6c30b3c_18 20220901 := by
  unfold check_971ee6c30b3c_18 reached
  decide

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第五十七条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b25e711425e5_57 := reached 20121001
theorem rule_b25e711425e5_57 (d : Nat) (h : check_b25e711425e5_57 d) (later : Nat) (le : d ≤ later) :
    check_b25e711425e5_57 later := reached_later h le
example : ¬ check_b25e711425e5_57 20120930 ∧ check_b25e711425e5_57 20121001 := by
  unfold check_b25e711425e5_57 reached
  decide

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第七十六条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_07de1756cc35_76 := reached 20200701
theorem rule_07de1756cc35_76 (d : Nat) (h : check_07de1756cc35_76 d) (later : Nat) (le : d ≤ later) :
    check_07de1756cc35_76 later := reached_later h le
example : ¬ check_07de1756cc35_76 20200630 ∧ check_07de1756cc35_76 20200701 := by
  unfold check_07de1756cc35_76 reached
  decide

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad8573023733_23 (published day : Nat) := reached published day
theorem rule_ad8573023733_23 (published d later : Nat) (h : check_ad8573023733_23 published d) (le : d ≤ later) :
    check_ad8573023733_23 published later := reached_later h le
example : ¬ check_ad8573023733_23 20240229 20240228 := by
  unfold check_ad8573023733_23 reached
  decide
example : check_ad8573023733_23 20240229 20240229 ∧ check_ad8573023733_23 20240229 20240301 := by
  unfold check_ad8573023733_23 reached
  decide

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第二十五条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97341722720b_25 := reached 20040101
theorem rule_97341722720b_25 (d : Nat) (h : check_97341722720b_25 d) (later : Nat) (le : d ≤ later) :
    check_97341722720b_25 later := reached_later h le
example : ¬ check_97341722720b_25 20031231 ∧ check_97341722720b_25 20040101 := by
  unfold check_97341722720b_25 reached
  decide

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第三十四条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bb61ac1fccbc_34 := reached 20150101
theorem rule_bb61ac1fccbc_34 (d : Nat) (h : check_bb61ac1fccbc_34 d) (later : Nat) (le : d ≤ later) :
    check_bb61ac1fccbc_34 later := reached_later h le
example : ¬ check_bb61ac1fccbc_34 20141231 ∧ check_bb61ac1fccbc_34 20150101 := by
  unfold check_bb61ac1fccbc_34 reached
  decide

/- 《广西壮族自治区保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720
原文节选
第十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_971a5fdc17ba_15 (published day : Nat) := reached published day
theorem rule_971a5fdc17ba_15 (published d later : Nat) (h : check_971a5fdc17ba_15 published d) (le : d ≤ later) :
    check_971a5fdc17ba_15 published later := reached_later h le
example : ¬ check_971a5fdc17ba_15 20240229 20240228 := by
  unfold check_971a5fdc17ba_15 reached
  decide
example : check_971a5fdc17ba_15 20240229 20240229 ∧ check_971a5fdc17ba_15 20240229 20240301 := by
  unfold check_971a5fdc17ba_15 reached
  decide

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第二十九条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8100787380ef_29 := reached 20260101
theorem rule_8100787380ef_29 (d : Nat) (h : check_8100787380ef_29 d) (later : Nat) (le : d ≤ later) :
    check_8100787380ef_29 later := reached_later h le
example : ¬ check_8100787380ef_29 20251231 ∧ check_8100787380ef_29 20260101 := by
  unfold check_8100787380ef_29 reached
  decide

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第七十八条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d2660b36a4d_78 := reached 20230101
theorem rule_9d2660b36a4d_78 (d : Nat) (h : check_9d2660b36a4d_78 d) (later : Nat) (le : d ≤ later) :
    check_9d2660b36a4d_78 later := reached_later h le
example : ¬ check_9d2660b36a4d_78 20221231 ∧ check_9d2660b36a4d_78 20230101 := by
  unfold check_9d2660b36a4d_78 reached
  decide

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第三十三条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b059cde410f3_33 := reached 20170601
theorem rule_b059cde410f3_33 (d : Nat) (h : check_b059cde410f3_33 d) (later : Nat) (le : d ≤ later) :
    check_b059cde410f3_33 later := reached_later h le
example : ¬ check_b059cde410f3_33 20170531 ∧ check_b059cde410f3_33 20170601 := by
  unfold check_b059cde410f3_33 reached
  decide

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第四十一条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db16ac8789e5_41 := reached 20050701
theorem rule_db16ac8789e5_41 (d : Nat) (h : check_db16ac8789e5_41 d) (later : Nat) (le : d ≤ later) :
    check_db16ac8789e5_41 later := reached_later h le
example : ¬ check_db16ac8789e5_41 20050630 ∧ check_db16ac8789e5_41 20050701 := by
  unfold check_db16ac8789e5_41 reached
  decide

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第三十条（节选）　本条例自1995年5月30日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_38c2bb4ab0e1_30 := reached 19950530
theorem rule_38c2bb4ab0e1_30 (d : Nat) (h : check_38c2bb4ab0e1_30 d) (later : Nat) (le : d ≤ later) :
    check_38c2bb4ab0e1_30 later := reached_later h le
example : ¬ check_38c2bb4ab0e1_30 19950529 ∧ check_38c2bb4ab0e1_30 19950530 := by
  unfold check_38c2bb4ab0e1_30 reached
  decide

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第四十条（节选）　本条例自2025年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4664004c6ae_40 := reached 20251201
theorem rule_d4664004c6ae_40 (d : Nat) (h : check_d4664004c6ae_40 d) (later : Nat) (le : d ≤ later) :
    check_d4664004c6ae_40 later := reached_later h le
example : ¬ check_d4664004c6ae_40 20251130 ∧ check_d4664004c6ae_40 20251201 := by
  unfold check_d4664004c6ae_40 reached
  decide

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第四十二条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a762b80d8c52_42 := reached 20210501
theorem rule_a762b80d8c52_42 (d : Nat) (h : check_a762b80d8c52_42 d) (later : Nat) (le : d ≤ later) :
    check_a762b80d8c52_42 later := reached_later h le
example : ¬ check_a762b80d8c52_42 20210430 ∧ check_a762b80d8c52_42 20210501 := by
  unfold check_a762b80d8c52_42 reached
  decide

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第五十八条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b794883fe0ab_58 := reached 20210501
theorem rule_b794883fe0ab_58 (d : Nat) (h : check_b794883fe0ab_58 d) (later : Nat) (le : d ≤ later) :
    check_b794883fe0ab_58 later := reached_later h le
example : ¬ check_b794883fe0ab_58 20210430 ∧ check_b794883fe0ab_58 20210501 := by
  unfold check_b794883fe0ab_58 reached
  decide

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第二十六条（节选）　本条例自2001年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81c1f7a66fad_26 := reached 20010801
theorem rule_81c1f7a66fad_26 (d : Nat) (h : check_81c1f7a66fad_26 d) (later : Nat) (le : d ≤ later) :
    check_81c1f7a66fad_26 later := reached_later h le
example : ¬ check_81c1f7a66fad_26 20010731 ∧ check_81c1f7a66fad_26 20010801 := by
  unfold check_81c1f7a66fad_26 reached
  decide

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第三十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3b4bc875ad85_33 (published day : Nat) := reached published day
theorem rule_3b4bc875ad85_33 (published d later : Nat) (h : check_3b4bc875ad85_33 published d) (le : d ≤ later) :
    check_3b4bc875ad85_33 published later := reached_later h le
example : ¬ check_3b4bc875ad85_33 20240229 20240228 := by
  unfold check_3b4bc875ad85_33 reached
  decide
example : check_3b4bc875ad85_33 20240229 20240229 ∧ check_3b4bc875ad85_33 20240229 20240301 := by
  unfold check_3b4bc875ad85_33 reached
  decide

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第三十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7fdd8cbc6f7a_35 (published day : Nat) := reached published day
theorem rule_7fdd8cbc6f7a_35 (published d later : Nat) (h : check_7fdd8cbc6f7a_35 published d) (le : d ≤ later) :
    check_7fdd8cbc6f7a_35 published later := reached_later h le
example : ¬ check_7fdd8cbc6f7a_35 20240229 20240228 := by
  unfold check_7fdd8cbc6f7a_35 reached
  decide
example : check_7fdd8cbc6f7a_35 20240229 20240229 ∧ check_7fdd8cbc6f7a_35 20240229 20240301 := by
  unfold check_7fdd8cbc6f7a_35 reached
  decide

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第六十七条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee0877faad2f_67 := reached 20210701
theorem rule_ee0877faad2f_67 (d : Nat) (h : check_ee0877faad2f_67 d) (later : Nat) (le : d ≤ later) :
    check_ee0877faad2f_67 later := reached_later h le
example : ¬ check_ee0877faad2f_67 20210630 ∧ check_ee0877faad2f_67 20210701 := by
  unfold check_ee0877faad2f_67 reached
  decide

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第三十九条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a758dd9a3a8e_39 := reached 20131001
theorem rule_a758dd9a3a8e_39 (d : Nat) (h : check_a758dd9a3a8e_39 d) (later : Nat) (le : d ≤ later) :
    check_a758dd9a3a8e_39 later := reached_later h le
example : ¬ check_a758dd9a3a8e_39 20130930 ∧ check_a758dd9a3a8e_39 20131001 := by
  unfold check_a758dd9a3a8e_39 reached
  decide

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第三十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1249672d3bd7_39 (published day : Nat) := reached published day
theorem rule_1249672d3bd7_39 (published d later : Nat) (h : check_1249672d3bd7_39 published d) (le : d ≤ later) :
    check_1249672d3bd7_39 published later := reached_later h le
example : ¬ check_1249672d3bd7_39 20240229 20240228 := by
  unfold check_1249672d3bd7_39 reached
  decide
example : check_1249672d3bd7_39 20240229 20240229 ∧ check_1249672d3bd7_39 20240229 20240301 := by
  unfold check_1249672d3bd7_39 reached
  decide

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第四十四条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84cb87b14cc1_44 := reached 20170601
theorem rule_84cb87b14cc1_44 (d : Nat) (h : check_84cb87b14cc1_44 d) (later : Nat) (le : d ≤ later) :
    check_84cb87b14cc1_44 later := reached_later h le
example : ¬ check_84cb87b14cc1_44 20170531 ∧ check_84cb87b14cc1_44 20170601 := by
  unfold check_84cb87b14cc1_44 reached
  decide

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第五十条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_31a6894971ec_50 := reached 20161201
theorem rule_31a6894971ec_50 (d : Nat) (h : check_31a6894971ec_50 d) (later : Nat) (le : d ≤ later) :
    check_31a6894971ec_50 later := reached_later h le
example : ¬ check_31a6894971ec_50 20161130 ∧ check_31a6894971ec_50 20161201 := by
  unfold check_31a6894971ec_50 reached
  decide

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第二十条（节选）　本条例自2009年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4bcaa70420bf_20 := reached 20091101
theorem rule_4bcaa70420bf_20 (d : Nat) (h : check_4bcaa70420bf_20 d) (later : Nat) (le : d ≤ later) :
    check_4bcaa70420bf_20 later := reached_later h le
example : ¬ check_4bcaa70420bf_20 20091031 ∧ check_4bcaa70420bf_20 20091101 := by
  unfold check_4bcaa70420bf_20 reached
  decide

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第二十二条（节选）　本条例自2009年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8472b5f24357_22 := reached 20091101
theorem rule_8472b5f24357_22 (d : Nat) (h : check_8472b5f24357_22 d) (later : Nat) (le : d ≤ later) :
    check_8472b5f24357_22 later := reached_later h le
example : ¬ check_8472b5f24357_22 20091031 ∧ check_8472b5f24357_22 20091101 := by
  unfold check_8472b5f24357_22 reached
  decide

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第五十三条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2d3e0481cbb_53 := reached 20090101
theorem rule_e2d3e0481cbb_53 (d : Nat) (h : check_e2d3e0481cbb_53 d) (later : Nat) (le : d ≤ later) :
    check_e2d3e0481cbb_53 later := reached_later h le
example : ¬ check_e2d3e0481cbb_53 20081231 ∧ check_e2d3e0481cbb_53 20090101 := by
  unfold check_e2d3e0481cbb_53 reached
  decide

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第二十一条（节选）　本规定自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d16c39584e59_21 := reached 20141001
theorem rule_d16c39584e59_21 (d : Nat) (h : check_d16c39584e59_21 d) (later : Nat) (le : d ≤ later) :
    check_d16c39584e59_21 later := reached_later h le
example : ¬ check_d16c39584e59_21 20140930 ∧ check_d16c39584e59_21 20141001 := by
  unfold check_d16c39584e59_21 reached
  decide

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第三十四条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27510068e21b_34 := reached 20151001
theorem rule_27510068e21b_34 (d : Nat) (h : check_27510068e21b_34 d) (later : Nat) (le : d ≤ later) :
    check_27510068e21b_34 later := reached_later h le
example : ¬ check_27510068e21b_34 20150930 ∧ check_27510068e21b_34 20151001 := by
  unfold check_27510068e21b_34 reached
  decide

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第六十条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1bb91f5e4999_60 := reached 20220701
theorem rule_1bb91f5e4999_60 (d : Nat) (h : check_1bb91f5e4999_60 d) (later : Nat) (le : d ≤ later) :
    check_1bb91f5e4999_60 later := reached_later h le
example : ¬ check_1bb91f5e4999_60 20220630 ∧ check_1bb91f5e4999_60 20220701 := by
  unfold check_1bb91f5e4999_60 reached
  decide

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第四十四条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_edea94233596_44 := reached 20131201
theorem rule_edea94233596_44 (d : Nat) (h : check_edea94233596_44 d) (later : Nat) (le : d ≤ later) :
    check_edea94233596_44 later := reached_later h le
example : ¬ check_edea94233596_44 20131130 ∧ check_edea94233596_44 20131201 := by
  unfold check_edea94233596_44 reached
  decide

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0955e979829f_38 (published day : Nat) := reached published day
theorem rule_0955e979829f_38 (published d later : Nat) (h : check_0955e979829f_38 published d) (le : d ≤ later) :
    check_0955e979829f_38 published later := reached_later h le
example : ¬ check_0955e979829f_38 20240229 20240228 := by
  unfold check_0955e979829f_38 reached
  decide
example : check_0955e979829f_38 20240229 20240229 ∧ check_0955e979829f_38 20240229 20240301 := by
  unfold check_0955e979829f_38 reached
  decide

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第六十五条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47c7ed41ecfb_65 := reached 20210901
theorem rule_47c7ed41ecfb_65 (d : Nat) (h : check_47c7ed41ecfb_65 d) (later : Nat) (le : d ≤ later) :
    check_47c7ed41ecfb_65 later := reached_later h le
example : ¬ check_47c7ed41ecfb_65 20210831 ∧ check_47c7ed41ecfb_65 20210901 := by
  unfold check_47c7ed41ecfb_65 reached
  decide

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第四十六条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d3eb1b531dd_46 := reached 20201201
theorem rule_5d3eb1b531dd_46 (d : Nat) (h : check_5d3eb1b531dd_46 d) (later : Nat) (le : d ≤ later) :
    check_5d3eb1b531dd_46 later := reached_later h le
example : ¬ check_5d3eb1b531dd_46 20201130 ∧ check_5d3eb1b531dd_46 20201201 := by
  unfold check_5d3eb1b531dd_46 reached
  decide

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第二十五条（节选）　本条例自2006年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_092116ffa523_25 := reached 20060501
theorem rule_092116ffa523_25 (d : Nat) (h : check_092116ffa523_25 d) (later : Nat) (le : d ≤ later) :
    check_092116ffa523_25 later := reached_later h le
example : ¬ check_092116ffa523_25 20060430 ∧ check_092116ffa523_25 20060501 := by
  unfold check_092116ffa523_25 reached
  decide

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第四十三条（节选）　本条例自1997年1月18日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9dd09d1d19e5_43 := reached 19970118
theorem rule_9dd09d1d19e5_43 (d : Nat) (h : check_9dd09d1d19e5_43 d) (later : Nat) (le : d ≤ later) :
    check_9dd09d1d19e5_43 later := reached_later h le
example : ¬ check_9dd09d1d19e5_43 19970117 ∧ check_9dd09d1d19e5_43 19970118 := by
  unfold check_9dd09d1d19e5_43 reached
  decide

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第四十七条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_168518b7c9d2_47 := reached 20210901
theorem rule_168518b7c9d2_47 (d : Nat) (h : check_168518b7c9d2_47 d) (later : Nat) (le : d ≤ later) :
    check_168518b7c9d2_47 later := reached_later h le
example : ¬ check_168518b7c9d2_47 20210831 ∧ check_168518b7c9d2_47 20210901 := by
  unfold check_168518b7c9d2_47 reached
  decide

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56290dbb403d_36 (published day : Nat) := reached published day
theorem rule_56290dbb403d_36 (published d later : Nat) (h : check_56290dbb403d_36 published d) (le : d ≤ later) :
    check_56290dbb403d_36 published later := reached_later h le
example : ¬ check_56290dbb403d_36 20240229 20240228 := by
  unfold check_56290dbb403d_36 reached
  decide
example : check_56290dbb403d_36 20240229 20240229 ∧ check_56290dbb403d_36 20240229 20240301 := by
  unfold check_56290dbb403d_36 reached
  decide

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第四十九条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e482dc81a3c5_49 := reached 20250101
theorem rule_e482dc81a3c5_49 (d : Nat) (h : check_e482dc81a3c5_49 d) (later : Nat) (le : d ≤ later) :
    check_e482dc81a3c5_49 later := reached_later h le
example : ¬ check_e482dc81a3c5_49 20241231 ∧ check_e482dc81a3c5_49 20250101 := by
  unfold check_e482dc81a3c5_49 reached
  decide

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第七十八条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_78b8edc354ce_78 := reached 20230101
theorem rule_78b8edc354ce_78 (d : Nat) (h : check_78b8edc354ce_78 d) (later : Nat) (le : d ≤ later) :
    check_78b8edc354ce_78 later := reached_later h le
example : ¬ check_78b8edc354ce_78 20221231 ∧ check_78b8edc354ce_78 20230101 := by
  unfold check_78b8edc354ce_78 reached
  decide

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第六十二条（节选）　本条例自2024年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a84430c13b4_62 := reached 20240601
theorem rule_5a84430c13b4_62 (d : Nat) (h : check_5a84430c13b4_62 d) (later : Nat) (le : d ≤ later) :
    check_5a84430c13b4_62 later := reached_later h le
example : ¬ check_5a84430c13b4_62 20240531 ∧ check_5a84430c13b4_62 20240601 := by
  unfold check_5a84430c13b4_62 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第三十四条（节选）　本办法自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef1d1c65a24d_34 := reached 20100901
theorem rule_ef1d1c65a24d_34 (d : Nat) (h : check_ef1d1c65a24d_34 d) (later : Nat) (le : d ≤ later) :
    check_ef1d1c65a24d_34 later := reached_later h le
example : ¬ check_ef1d1c65a24d_34 20100831 ∧ check_ef1d1c65a24d_34 20100901 := by
  unfold check_ef1d1c65a24d_34 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第四十四条（节选）　本办法自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_46bc5766f329_44 := reached 20120101
theorem rule_46bc5766f329_44 (d : Nat) (h : check_46bc5766f329_44 d) (later : Nat) (le : d ≤ later) :
    check_46bc5766f329_44 later := reached_later h le
example : ¬ check_46bc5766f329_44 20111231 ∧ check_46bc5766f329_44 20120101 := by
  unfold check_46bc5766f329_44 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第三十条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ffa403c61c12_30 (published day : Nat) := reached published day
theorem rule_ffa403c61c12_30 (published d later : Nat) (h : check_ffa403c61c12_30 published d) (le : d ≤ later) :
    check_ffa403c61c12_30 published later := reached_later h le
example : ¬ check_ffa403c61c12_30 20240229 20240228 := by
  unfold check_ffa403c61c12_30 reached
  decide
example : check_ffa403c61c12_30 20240229 20240229 ∧ check_ffa403c61c12_30 20240229 20240301 := by
  unfold check_ffa403c61c12_30 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第三十八条（节选）　本办法自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_88f858509487_38 := reached 20051201
theorem rule_88f858509487_38 (d : Nat) (h : check_88f858509487_38 d) (later : Nat) (le : d ≤ later) :
    check_88f858509487_38 later := reached_later h le
example : ¬ check_88f858509487_38 20051130 ∧ check_88f858509487_38 20051201 := by
  unfold check_88f858509487_38 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第二十六条（节选）　本办法自1997年12月4日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6397d64f1279_26 := reached 19971204
theorem rule_6397d64f1279_26 (d : Nat) (h : check_6397d64f1279_26 d) (later : Nat) (le : d ≤ later) :
    check_6397d64f1279_26 later := reached_later h le
example : ¬ check_6397d64f1279_26 19971203 ∧ check_6397d64f1279_26 19971204 := by
  unfold check_6397d64f1279_26 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第二十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60290c8d1d1c_29 (published day : Nat) := reached published day
theorem rule_60290c8d1d1c_29 (published d later : Nat) (h : check_60290c8d1d1c_29 published d) (le : d ≤ later) :
    check_60290c8d1d1c_29 published later := reached_later h le
example : ¬ check_60290c8d1d1c_29 20240229 20240228 := by
  unfold check_60290c8d1d1c_29 reached
  decide
example : check_60290c8d1d1c_29 20240229 20240229 ∧ check_60290c8d1d1c_29 20240229 20240301 := by
  unfold check_60290c8d1d1c_29 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第二十二条（节选）　本办法自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_598f5d1b749b_22 := reached 20060701
theorem rule_598f5d1b749b_22 (d : Nat) (h : check_598f5d1b749b_22 d) (later : Nat) (le : d ≤ later) :
    check_598f5d1b749b_22 later := reached_later h le
example : ¬ check_598f5d1b749b_22 20060630 ∧ check_598f5d1b749b_22 20060701 := by
  unfold check_598f5d1b749b_22 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第六十七条（节选）　本办法自2010年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb01f3285929_67 := reached 20100601
theorem rule_eb01f3285929_67 (d : Nat) (h : check_eb01f3285929_67 d) (later : Nat) (le : d ≤ later) :
    check_eb01f3285929_67 later := reached_later h le
example : ¬ check_eb01f3285929_67 20100531 ∧ check_eb01f3285929_67 20100601 := by
  unfold check_eb01f3285929_67 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第三十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f322ead241b9_32 (published day : Nat) := reached published day
theorem rule_f322ead241b9_32 (published d later : Nat) (h : check_f322ead241b9_32 published d) (le : d ≤ later) :
    check_f322ead241b9_32 published later := reached_later h le
example : ¬ check_f322ead241b9_32 20240229 20240228 := by
  unfold check_f322ead241b9_32 reached
  decide
example : check_f322ead241b9_32 20240229 20240229 ∧ check_f322ead241b9_32 20240229 20240301 := by
  unfold check_f322ead241b9_32 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第四十六条（节选）　本办法自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_33663d30cb0a_46 := reached 20100901
theorem rule_33663d30cb0a_46 (d : Nat) (h : check_33663d30cb0a_46 d) (later : Nat) (le : d ≤ later) :
    check_33663d30cb0a_46 later := reached_later h le
example : ¬ check_33663d30cb0a_46 20100831 ∧ check_33663d30cb0a_46 20100901 := by
  unfold check_33663d30cb0a_46 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第三十八条（节选）　本办法自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b85398524fc_38 := reached 20050901
theorem rule_2b85398524fc_38 (d : Nat) (h : check_2b85398524fc_38 d) (later : Nat) (le : d ≤ later) :
    check_2b85398524fc_38 later := reached_later h le
example : ¬ check_2b85398524fc_38 20050831 ∧ check_2b85398524fc_38 20050901 := by
  unfold check_2b85398524fc_38 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第十八条（节选）　本办法自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc59ea3c9b87_18 := reached 20060101
theorem rule_fc59ea3c9b87_18 (d : Nat) (h : check_fc59ea3c9b87_18 d) (later : Nat) (le : d ≤ later) :
    check_fc59ea3c9b87_18 later := reached_later h le
example : ¬ check_fc59ea3c9b87_18 20051231 ∧ check_fc59ea3c9b87_18 20060101 := by
  unfold check_fc59ea3c9b87_18 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第四十条（节选）　本办法自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a840c81e489b_40 := reached 20160301
theorem rule_a840c81e489b_40 (d : Nat) (h : check_a840c81e489b_40 d) (later : Nat) (le : d ≤ later) :
    check_a840c81e489b_40 later := reached_later h le
example : ¬ check_a840c81e489b_40 20160229 ∧ check_a840c81e489b_40 20160301 := by
  unfold check_a840c81e489b_40 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第三十六条（节选）　本办法自2010年9月10日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dc5ccb12a94a_36 := reached 20100910
theorem rule_dc5ccb12a94a_36 (d : Nat) (h : check_dc5ccb12a94a_36 d) (later : Nat) (le : d ≤ later) :
    check_dc5ccb12a94a_36 later := reached_later h le
example : ¬ check_dc5ccb12a94a_36 20100909 ∧ check_dc5ccb12a94a_36 20100910 := by
  unfold check_dc5ccb12a94a_36 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第五十七条（节选）　本办法自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8874921c0d76_57 := reached 20171201
theorem rule_8874921c0d76_57 (d : Nat) (h : check_8874921c0d76_57 d) (later : Nat) (le : d ≤ later) :
    check_8874921c0d76_57 later := reached_later h le
example : ¬ check_8874921c0d76_57 20171130 ∧ check_8874921c0d76_57 20171201 := by
  unfold check_8874921c0d76_57 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第三十九条（节选）　本办法自2013年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3eb5c590b56d_39 := reached 20131101
theorem rule_3eb5c590b56d_39 (d : Nat) (h : check_3eb5c590b56d_39 d) (later : Nat) (le : d ≤ later) :
    check_3eb5c590b56d_39 later := reached_later h le
example : ¬ check_3eb5c590b56d_39 20131031 ∧ check_3eb5c590b56d_39 20131101 := by
  unfold check_3eb5c590b56d_39 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第四十三条（节选）　本办法自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62b6d113b4d1_43 := reached 20070101
theorem rule_62b6d113b4d1_43 (d : Nat) (h : check_62b6d113b4d1_43 d) (later : Nat) (le : d ≤ later) :
    check_62b6d113b4d1_43 later := reached_later h le
example : ¬ check_62b6d113b4d1_43 20061231 ∧ check_62b6d113b4d1_43 20070101 := by
  unfold check_62b6d113b4d1_43 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第四十二条（节选）　本办法自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aabcd80cb4c1_42 := reached 20130101
theorem rule_aabcd80cb4c1_42 (d : Nat) (h : check_aabcd80cb4c1_42 d) (later : Nat) (le : d ≤ later) :
    check_aabcd80cb4c1_42 later := reached_later h le
example : ¬ check_aabcd80cb4c1_42 20121231 ∧ check_aabcd80cb4c1_42 20130101 := by
  unfold check_aabcd80cb4c1_42 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第十八条（节选）　本办法自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_02fabbaf05f7_18 := reached 20141001
theorem rule_02fabbaf05f7_18 (d : Nat) (h : check_02fabbaf05f7_18 d) (later : Nat) (le : d ≤ later) :
    check_02fabbaf05f7_18 later := reached_later h le
example : ¬ check_02fabbaf05f7_18 20140930 ∧ check_02fabbaf05f7_18 20141001 := by
  unfold check_02fabbaf05f7_18 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第三十四条（节选）　本办法自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1082d7ebd9a5_34 := reached 20040701
theorem rule_1082d7ebd9a5_34 (d : Nat) (h : check_1082d7ebd9a5_34 d) (later : Nat) (le : d ≤ later) :
    check_1082d7ebd9a5_34 later := reached_later h le
example : ¬ check_1082d7ebd9a5_34 20040630 ∧ check_1082d7ebd9a5_34 20040701 := by
  unfold check_1082d7ebd9a5_34 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第四十八条（节选）　本办法自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c58b2087891c_48 := reached 20100501
theorem rule_c58b2087891c_48 (d : Nat) (h : check_c58b2087891c_48 d) (later : Nat) (le : d ≤ later) :
    check_c58b2087891c_48 later := reached_later h le
example : ¬ check_c58b2087891c_48 20100430 ∧ check_c58b2087891c_48 20100501 := by
  unfold check_c58b2087891c_48 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第五十四条（节选）　本办法自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f21668d2bba_54 := reached 20130501
theorem rule_1f21668d2bba_54 (d : Nat) (h : check_1f21668d2bba_54 d) (later : Nat) (le : d ≤ later) :
    check_1f21668d2bba_54 later := reached_later h le
example : ¬ check_1f21668d2bba_54 20130430 ∧ check_1f21668d2bba_54 20130501 := by
  unfold check_1f21668d2bba_54 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第二十五条（节选）　本办法自2026年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bedbd3cbe742_25 := reached 20260801
theorem rule_bedbd3cbe742_25 (d : Nat) (h : check_bedbd3cbe742_25 d) (later : Nat) (le : d ≤ later) :
    check_bedbd3cbe742_25 later := reached_later h le
example : ¬ check_bedbd3cbe742_25 20260731 ∧ check_bedbd3cbe742_25 20260801 := by
  unfold check_bedbd3cbe742_25 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第六十一条（节选）　本办法自2017年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3d3cafba063_61 := reached 20170901
theorem rule_d3d3cafba063_61 (d : Nat) (h : check_d3d3cafba063_61 d) (later : Nat) (le : d ≤ later) :
    check_d3d3cafba063_61 later := reached_later h le
example : ¬ check_d3d3cafba063_61 20170831 ∧ check_d3d3cafba063_61 20170901 := by
  unfold check_d3d3cafba063_61 reached
  decide

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第三十七条（节选）　本办法自2013年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42a2ead5104d_37 := reached 20130901
theorem rule_42a2ead5104d_37 (d : Nat) (h : check_42a2ead5104d_37 d) (later : Nat) (le : d ≤ later) :
    check_42a2ead5104d_37 later := reached_later h le
example : ¬ check_42a2ead5104d_37 20130831 ∧ check_42a2ead5104d_37 20130901 := by
  unfold check_42a2ead5104d_37 reached
  decide

/- 《广西壮族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3a50e6917a1f
原文节选
第十一条（节选）　本办法自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4bc314b5ed1b_11 := reached 20160101
theorem rule_4bc314b5ed1b_11 (d : Nat) (h : check_4bc314b5ed1b_11 d) (later : Nat) (le : d ≤ later) :
    check_4bc314b5ed1b_11 later := reached_later h le
example : ¬ check_4bc314b5ed1b_11 20151231 ∧ check_4bc314b5ed1b_11 20160101 := by
  unfold check_4bc314b5ed1b_11 reached
  decide

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第三十五条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8980488282e3_35 := reached 20161201
theorem rule_8980488282e3_35 (d : Nat) (h : check_8980488282e3_35 d) (later : Nat) (le : d ≤ later) :
    check_8980488282e3_35 later := reached_later h le
example : ¬ check_8980488282e3_35 20161130 ∧ check_8980488282e3_35 20161201 := by
  unfold check_8980488282e3_35 reached
  decide

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第四十二条（节选）　本条例自1996年8月6日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6dcfe50c32d3_42 := reached 19960806
theorem rule_6dcfe50c32d3_42 (d : Nat) (h : check_6dcfe50c32d3_42 d) (later : Nat) (le : d ≤ later) :
    check_6dcfe50c32d3_42 later := reached_later h le
example : ¬ check_6dcfe50c32d3_42 19960805 ∧ check_6dcfe50c32d3_42 19960806 := by
  unfold check_6dcfe50c32d3_42 reached
  decide

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第三十七条（节选）　本条例自1999年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_992dd5d68951_37 := reached 19990501
theorem rule_992dd5d68951_37 (d : Nat) (h : check_992dd5d68951_37 d) (later : Nat) (le : d ≤ later) :
    check_992dd5d68951_37 later := reached_later h le
example : ¬ check_992dd5d68951_37 19990430 ∧ check_992dd5d68951_37 19990501 := by
  unfold check_992dd5d68951_37 reached
  decide

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第三十六条（节选）　本条例自2001年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e8d6f1c2289c_36 := reached 20010801
theorem rule_e8d6f1c2289c_36 (d : Nat) (h : check_e8d6f1c2289c_36 d) (later : Nat) (le : d ≤ later) :
    check_e8d6f1c2289c_36 later := reached_later h le
example : ¬ check_e8d6f1c2289c_36 20010731 ∧ check_e8d6f1c2289c_36 20010801 := by
  unfold check_e8d6f1c2289c_36 reached
  decide

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第五十八条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be749c895b3d_58 := reached 20200901
theorem rule_be749c895b3d_58 (d : Nat) (h : check_be749c895b3d_58 d) (later : Nat) (le : d ≤ later) :
    check_be749c895b3d_58 later := reached_later h le
example : ¬ check_be749c895b3d_58 20200831 ∧ check_be749c895b3d_58 20200901 := by
  unfold check_be749c895b3d_58 reached
  decide

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第二十九条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e77a4d17dba5_29 := reached 20260101
theorem rule_e77a4d17dba5_29 (d : Nat) (h : check_e77a4d17dba5_29 d) (later : Nat) (le : d ≤ later) :
    check_e77a4d17dba5_29 later := reached_later h le
example : ¬ check_e77a4d17dba5_29 20251231 ∧ check_e77a4d17dba5_29 20260101 := by
  unfold check_e77a4d17dba5_29 reached
  decide

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第五十条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36cb7aec25a5_50 := reached 20200901
theorem rule_36cb7aec25a5_50 (d : Nat) (h : check_36cb7aec25a5_50 d) (later : Nat) (le : d ≤ later) :
    check_36cb7aec25a5_50 later := reached_later h le
example : ¬ check_36cb7aec25a5_50 20200831 ∧ check_36cb7aec25a5_50 20200901 := by
  unfold check_36cb7aec25a5_50 reached
  decide

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第六十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc06983fe49c_65 := reached 20180101
theorem rule_cc06983fe49c_65 (d : Nat) (h : check_cc06983fe49c_65 d) (later : Nat) (le : d ≤ later) :
    check_cc06983fe49c_65 later := reached_later h le
example : ¬ check_cc06983fe49c_65 20171231 ∧ check_cc06983fe49c_65 20180101 := by
  unfold check_cc06983fe49c_65 reached
  decide

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第四十五条（节选）　本条例自1995年7月29日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c787f8783220_45 := reached 19950729
theorem rule_c787f8783220_45 (d : Nat) (h : check_c787f8783220_45 d) (later : Nat) (le : d ≤ later) :
    check_c787f8783220_45 later := reached_later h le
example : ¬ check_c787f8783220_45 19950728 ∧ check_c787f8783220_45 19950729 := by
  unfold check_c787f8783220_45 reached
  decide

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第五十一条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_589507efeda6_51 := reached 20210901
theorem rule_589507efeda6_51 (d : Nat) (h : check_589507efeda6_51 d) (later : Nat) (le : d ≤ later) :
    check_589507efeda6_51 later := reached_later h le
example : ¬ check_589507efeda6_51 20210831 ∧ check_589507efeda6_51 20210901 := by
  unfold check_589507efeda6_51 reached
  decide

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第三十条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c0ff846b905_30 := reached 20170701
theorem rule_3c0ff846b905_30 (d : Nat) (h : check_3c0ff846b905_30 d) (later : Nat) (le : d ≤ later) :
    check_3c0ff846b905_30 later := reached_later h le
example : ¬ check_3c0ff846b905_30 20170630 ∧ check_3c0ff846b905_30 20170701 := by
  unfold check_3c0ff846b905_30 reached
  decide

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第三十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a4b86dedb239_32 (published day : Nat) := reached published day
theorem rule_a4b86dedb239_32 (published d later : Nat) (h : check_a4b86dedb239_32 published d) (le : d ≤ later) :
    check_a4b86dedb239_32 published later := reached_later h le
example : ¬ check_a4b86dedb239_32 20240229 20240228 := by
  unfold check_a4b86dedb239_32 reached
  decide
example : check_a4b86dedb239_32 20240229 20240229 ∧ check_a4b86dedb239_32 20240229 20240301 := by
  unfold check_a4b86dedb239_32 reached
  decide

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第三十条（节选）　本条例自2007年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_875437753adb_30 := reached 20071201
theorem rule_875437753adb_30 (d : Nat) (h : check_875437753adb_30 d) (later : Nat) (le : d ≤ later) :
    check_875437753adb_30 later := reached_later h le
example : ¬ check_875437753adb_30 20071130 ∧ check_875437753adb_30 20071201 := by
  unfold check_875437753adb_30 reached
  decide

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第七十四条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_641e3d33b94c_74 := reached 20190901
theorem rule_641e3d33b94c_74 (d : Nat) (h : check_641e3d33b94c_74 d) (later : Nat) (le : d ≤ later) :
    check_641e3d33b94c_74 later := reached_later h le
example : ¬ check_641e3d33b94c_74 20190831 ∧ check_641e3d33b94c_74 20190901 := by
  unfold check_641e3d33b94c_74 reached
  decide

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第四十三条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a7551d8aa07_43 := reached 20140101
theorem rule_9a7551d8aa07_43 (d : Nat) (h : check_9a7551d8aa07_43 d) (later : Nat) (le : d ≤ later) :
    check_9a7551d8aa07_43 later := reached_later h le
example : ¬ check_9a7551d8aa07_43 20131231 ∧ check_9a7551d8aa07_43 20140101 := by
  unfold check_9a7551d8aa07_43 reached
  decide

end LocalLaw.Supplement
