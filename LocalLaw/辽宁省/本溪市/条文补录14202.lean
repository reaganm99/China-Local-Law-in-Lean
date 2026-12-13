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

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第四十条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3f46e00aabba_40 := reached 20130101
theorem rule_3f46e00aabba_40 (d : Nat) (h : check_3f46e00aabba_40 d) (later : Nat) (le : d ≤ later) :
    check_3f46e00aabba_40 later := reached_later h le
example : ¬ check_3f46e00aabba_40 20121231 ∧ check_3f46e00aabba_40 20130101 := by
  unfold check_3f46e00aabba_40 reached
  decide

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第三十二条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3672ba66ac04_32 := reached 20220701
theorem rule_3672ba66ac04_32 (d : Nat) (h : check_3672ba66ac04_32 d) (later : Nat) (le : d ≤ later) :
    check_3672ba66ac04_32 later := reached_later h le
example : ¬ check_3672ba66ac04_32 20220630 ∧ check_3672ba66ac04_32 20220701 := by
  unfold check_3672ba66ac04_32 reached
  decide

/- 《本溪市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f
原文节选
第十三条（节选）　本规定自1997年5月31日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_00c9a1bca066_13 := reached 19970531
theorem rule_00c9a1bca066_13 (d : Nat) (h : check_00c9a1bca066_13 d) (later : Nat) (le : d ≤ later) :
    check_00c9a1bca066_13 later := reached_later h le
example : ¬ check_00c9a1bca066_13 19970530 ∧ check_00c9a1bca066_13 19970531 := by
  unfold check_00c9a1bca066_13 reached
  decide

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第四十条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d80fd827f5dc_40 (published day : Nat) := reached published day
theorem rule_d80fd827f5dc_40 (published d later : Nat) (h : check_d80fd827f5dc_40 published d) (le : d ≤ later) :
    check_d80fd827f5dc_40 published later := reached_later h le
example : ¬ check_d80fd827f5dc_40 20240229 20240228 := by
  unfold check_d80fd827f5dc_40 reached
  decide
example : check_d80fd827f5dc_40 20240229 20240229 ∧ check_d80fd827f5dc_40 20240229 20240301 := by
  unfold check_d80fd827f5dc_40 reached
  decide

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第五十一条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e50890532d3_51 := reached 20070101
theorem rule_2e50890532d3_51 (d : Nat) (h : check_2e50890532d3_51 d) (later : Nat) (le : d ≤ later) :
    check_2e50890532d3_51 later := reached_later h le
example : ¬ check_2e50890532d3_51 20061231 ∧ check_2e50890532d3_51 20070101 := by
  unfold check_2e50890532d3_51 reached
  decide

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第三十六条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d01c37a854c2_36 := reached 20190501
theorem rule_d01c37a854c2_36 (d : Nat) (h : check_d01c37a854c2_36 d) (later : Nat) (le : d ≤ later) :
    check_d01c37a854c2_36 later := reached_later h le
example : ¬ check_d01c37a854c2_36 20190430 ∧ check_d01c37a854c2_36 20190501 := by
  unfold check_d01c37a854c2_36 reached
  decide

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第四十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85417078c8b3_46 (published day : Nat) := reached published day
theorem rule_85417078c8b3_46 (published d later : Nat) (h : check_85417078c8b3_46 published d) (le : d ≤ later) :
    check_85417078c8b3_46 published later := reached_later h le
example : ¬ check_85417078c8b3_46 20240229 20240228 := by
  unfold check_85417078c8b3_46 reached
  decide
example : check_85417078c8b3_46 20240229 20240229 ∧ check_85417078c8b3_46 20240229 20240301 := by
  unfold check_85417078c8b3_46 reached
  decide

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_706c2240a204_38 (published day : Nat) := reached published day
theorem rule_706c2240a204_38 (published d later : Nat) (h : check_706c2240a204_38 published d) (le : d ≤ later) :
    check_706c2240a204_38 published later := reached_later h le
example : ¬ check_706c2240a204_38 20240229 20240228 := by
  unfold check_706c2240a204_38 reached
  decide
example : check_706c2240a204_38 20240229 20240229 ∧ check_706c2240a204_38 20240229 20240301 := by
  unfold check_706c2240a204_38 reached
  decide

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第四十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_20d1ccc376ad_47 (published day : Nat) := reached published day
theorem rule_20d1ccc376ad_47 (published d later : Nat) (h : check_20d1ccc376ad_47 published d) (le : d ≤ later) :
    check_20d1ccc376ad_47 published later := reached_later h le
example : ¬ check_20d1ccc376ad_47 20240229 20240228 := by
  unfold check_20d1ccc376ad_47 reached
  decide
example : check_20d1ccc376ad_47 20240229 20240229 ∧ check_20d1ccc376ad_47 20240229 20240301 := by
  unfold check_20d1ccc376ad_47 reached
  decide

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第四十五条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41179af19f2f_45 := reached 20140101
theorem rule_41179af19f2f_45 (d : Nat) (h : check_41179af19f2f_45 d) (later : Nat) (le : d ≤ later) :
    check_41179af19f2f_45 later := reached_later h le
example : ¬ check_41179af19f2f_45 20131231 ∧ check_41179af19f2f_45 20140101 := by
  unfold check_41179af19f2f_45 reached
  decide

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第三十三条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ccc165c7283c_33 := reached 20160301
theorem rule_ccc165c7283c_33 (d : Nat) (h : check_ccc165c7283c_33 d) (later : Nat) (le : d ≤ later) :
    check_ccc165c7283c_33 later := reached_later h le
example : ¬ check_ccc165c7283c_33 20160229 ∧ check_ccc165c7283c_33 20160301 := by
  unfold check_ccc165c7283c_33 reached
  decide

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第五十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2665932de1b0_58 (published day : Nat) := reached published day
theorem rule_2665932de1b0_58 (published d later : Nat) (h : check_2665932de1b0_58 published d) (le : d ≤ later) :
    check_2665932de1b0_58 published later := reached_later h le
example : ¬ check_2665932de1b0_58 20240229 20240228 := by
  unfold check_2665932de1b0_58 reached
  decide
example : check_2665932de1b0_58 20240229 20240229 ∧ check_2665932de1b0_58 20240229 20240301 := by
  unfold check_2665932de1b0_58 reached
  decide

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第二十六条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a96037fe70b4_26 := reached 20121001
theorem rule_a96037fe70b4_26 (d : Nat) (h : check_a96037fe70b4_26 d) (later : Nat) (le : d ≤ later) :
    check_a96037fe70b4_26 later := reached_later h le
example : ¬ check_a96037fe70b4_26 20120930 ∧ check_a96037fe70b4_26 20121001 := by
  unfold check_a96037fe70b4_26 reached
  decide

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第四十九条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95bc22e31300_49 := reached 20120301
theorem rule_95bc22e31300_49 (d : Nat) (h : check_95bc22e31300_49 d) (later : Nat) (le : d ≤ later) :
    check_95bc22e31300_49 later := reached_later h le
example : ¬ check_95bc22e31300_49 20120229 ∧ check_95bc22e31300_49 20120301 := by
  unfold check_95bc22e31300_49 reached
  decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第五十二条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e302e78354fc_52 := reached 20090101
theorem rule_e302e78354fc_52 (d : Nat) (h : check_e302e78354fc_52 d) (later : Nat) (le : d ≤ later) :
    check_e302e78354fc_52 later := reached_later h le
example : ¬ check_e302e78354fc_52 20081231 ∧ check_e302e78354fc_52 20090101 := by
  unfold check_e302e78354fc_52 reached
  decide

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第二十四条（节选）　本条例自2010年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f68e13a011d1_24 := reached 20100401
theorem rule_f68e13a011d1_24 (d : Nat) (h : check_f68e13a011d1_24 d) (later : Nat) (le : d ≤ later) :
    check_f68e13a011d1_24 later := reached_later h le
example : ¬ check_f68e13a011d1_24 20100331 ∧ check_f68e13a011d1_24 20100401 := by
  unfold check_f68e13a011d1_24 reached
  decide

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第四十二条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c08150552c65_42 := reached 20140101
theorem rule_c08150552c65_42 (d : Nat) (h : check_c08150552c65_42 d) (later : Nat) (le : d ≤ later) :
    check_c08150552c65_42 later := reached_later h le
example : ¬ check_c08150552c65_42 20131231 ∧ check_c08150552c65_42 20140101 := by
  unfold check_c08150552c65_42 reached
  decide

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第三十七条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85c3ef75d930_37 := reached 20120301
theorem rule_85c3ef75d930_37 (d : Nat) (h : check_85c3ef75d930_37 d) (later : Nat) (le : d ≤ later) :
    check_85c3ef75d930_37 later := reached_later h le
example : ¬ check_85c3ef75d930_37 20120229 ∧ check_85c3ef75d930_37 20120301 := by
  unfold check_85c3ef75d930_37 reached
  decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第六十四条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc71a3922a2c_64 := reached 20120101
theorem rule_cc71a3922a2c_64 (d : Nat) (h : check_cc71a3922a2c_64 d) (later : Nat) (le : d ≤ later) :
    check_cc71a3922a2c_64 later := reached_later h le
example : ¬ check_cc71a3922a2c_64 20111231 ∧ check_cc71a3922a2c_64 20120101 := by
  unfold check_cc71a3922a2c_64 reached
  decide

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文节选
第二十条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8e2d0f0f9375_20 := reached 20240501
theorem rule_8e2d0f0f9375_20 (d : Nat) (h : check_8e2d0f0f9375_20 d) (later : Nat) (le : d ≤ later) :
    check_8e2d0f0f9375_20 later := reached_later h le
example : ¬ check_8e2d0f0f9375_20 20240430 ∧ check_8e2d0f0f9375_20 20240501 := by
  unfold check_8e2d0f0f9375_20 reached
  decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第六十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aebbb4524b01_64 (published day : Nat) := reached published day
theorem rule_aebbb4524b01_64 (published d later : Nat) (h : check_aebbb4524b01_64 published d) (le : d ≤ later) :
    check_aebbb4524b01_64 published later := reached_later h le
example : ¬ check_aebbb4524b01_64 20240229 20240228 := by
  unfold check_aebbb4524b01_64 reached
  decide
example : check_aebbb4524b01_64 20240229 20240229 ∧ check_aebbb4524b01_64 20240229 20240301 := by
  unfold check_aebbb4524b01_64 reached
  decide

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第六十三条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc8565d3c73d_63 := reached 20200501
theorem rule_bc8565d3c73d_63 (d : Nat) (h : check_bc8565d3c73d_63 d) (later : Nat) (le : d ≤ later) :
    check_bc8565d3c73d_63 later := reached_later h le
example : ¬ check_bc8565d3c73d_63 20200430 ∧ check_bc8565d3c73d_63 20200501 := by
  unfold check_bc8565d3c73d_63 reached
  decide

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第四十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01507dc4aa16_48 (published day : Nat) := reached published day
theorem rule_01507dc4aa16_48 (published d later : Nat) (h : check_01507dc4aa16_48 published d) (le : d ≤ later) :
    check_01507dc4aa16_48 published later := reached_later h le
example : ¬ check_01507dc4aa16_48 20240229 20240228 := by
  unfold check_01507dc4aa16_48 reached
  decide
example : check_01507dc4aa16_48 20240229 20240229 ∧ check_01507dc4aa16_48 20240229 20240301 := by
  unfold check_01507dc4aa16_48 reached
  decide

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第三十四条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_316188302870_34 := reached 20210501
theorem rule_316188302870_34 (d : Nat) (h : check_316188302870_34 d) (later : Nat) (le : d ≤ later) :
    check_316188302870_34 later := reached_later h le
example : ¬ check_316188302870_34 20210430 ∧ check_316188302870_34 20210501 := by
  unfold check_316188302870_34 reached
  decide

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第三十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98ce71ba8d75_32 (published day : Nat) := reached published day
theorem rule_98ce71ba8d75_32 (published d later : Nat) (h : check_98ce71ba8d75_32 published d) (le : d ≤ later) :
    check_98ce71ba8d75_32 published later := reached_later h le
example : ¬ check_98ce71ba8d75_32 20240229 20240228 := by
  unfold check_98ce71ba8d75_32 reached
  decide
example : check_98ce71ba8d75_32 20240229 20240229 ∧ check_98ce71ba8d75_32 20240229 20240301 := by
  unfold check_98ce71ba8d75_32 reached
  decide

end LocalLaw.Supplement
