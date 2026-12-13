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

/- 《海口市万绿园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd81d4122142
原文节选
第十三条（节选）　本规定自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3e6b904af512_13 := reached 20010101
theorem rule_3e6b904af512_13 (d : Nat) (h : check_3e6b904af512_13 d) (later : Nat) (le : d ≤ later) :
    check_3e6b904af512_13 later := reached_later h le
example : ¬ check_3e6b904af512_13 20001231 ∧ check_3e6b904af512_13 20010101 := by
  unfold check_3e6b904af512_13 reached
  decide

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第三十条（节选）　本规定自2006年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d452c2f4128a_30 := reached 20060901
theorem rule_d452c2f4128a_30 (d : Nat) (h : check_d452c2f4128a_30 d) (later : Nat) (le : d ≤ later) :
    check_d452c2f4128a_30 later := reached_later h le
example : ¬ check_d452c2f4128a_30 20060831 ∧ check_d452c2f4128a_30 20060901 := by
  unfold check_d452c2f4128a_30 reached
  decide

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第十八条（节选）　本办法自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c70c2068c099_18 := reached 20110301
theorem rule_c70c2068c099_18 (d : Nat) (h : check_c70c2068c099_18 d) (later : Nat) (le : d ≤ later) :
    check_c70c2068c099_18 later := reached_later h le
example : ¬ check_c70c2068c099_18 20110228 ∧ check_c70c2068c099_18 20110301 := by
  unfold check_c70c2068c099_18 reached
  decide

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第六十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7088bbed4a44_67 (published day : Nat) := reached published day
theorem rule_7088bbed4a44_67 (published d later : Nat) (h : check_7088bbed4a44_67 published d) (le : d ≤ later) :
    check_7088bbed4a44_67 published later := reached_later h le
example : ¬ check_7088bbed4a44_67 20240229 20240228 := by
  unfold check_7088bbed4a44_67 reached
  decide
example : check_7088bbed4a44_67 20240229 20240229 ∧ check_7088bbed4a44_67 20240229 20240301 := by
  unfold check_7088bbed4a44_67 reached
  decide

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第五十六条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_91a3e2e534f7_56 := reached 20140101
theorem rule_91a3e2e534f7_56 (d : Nat) (h : check_91a3e2e534f7_56 d) (later : Nat) (le : d ≤ later) :
    check_91a3e2e534f7_56 later := reached_later h le
example : ¬ check_91a3e2e534f7_56 20131231 ∧ check_91a3e2e534f7_56 20140101 := by
  unfold check_91a3e2e534f7_56 reached
  decide

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第五十条（节选）　本条例自2008年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb2336caf7cb_50 := reached 20081201
theorem rule_eb2336caf7cb_50 (d : Nat) (h : check_eb2336caf7cb_50 d) (later : Nat) (le : d ≤ later) :
    check_eb2336caf7cb_50 later := reached_later h le
example : ¬ check_eb2336caf7cb_50 20081130 ∧ check_eb2336caf7cb_50 20081201 := by
  unfold check_eb2336caf7cb_50 reached
  decide

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第六十二条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8857ef91bd5b_62 := reached 20170501
theorem rule_8857ef91bd5b_62 (d : Nat) (h : check_8857ef91bd5b_62 d) (later : Nat) (le : d ≤ later) :
    check_8857ef91bd5b_62 later := reached_later h le
example : ¬ check_8857ef91bd5b_62 20170430 ∧ check_8857ef91bd5b_62 20170501 := by
  unfold check_8857ef91bd5b_62 reached
  decide

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第六十一条（节选）　本条例自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_606fdc3be4c2_61 := reached 20100901
theorem rule_606fdc3be4c2_61 (d : Nat) (h : check_606fdc3be4c2_61 d) (later : Nat) (le : d ≤ later) :
    check_606fdc3be4c2_61 later := reached_later h le
example : ¬ check_606fdc3be4c2_61 20100831 ∧ check_606fdc3be4c2_61 20100901 := by
  unfold check_606fdc3be4c2_61 reached
  decide

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第三十三条（节选）　本规定自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d1ddec3364b8_33 := reached 20070301
theorem rule_d1ddec3364b8_33 (d : Nat) (h : check_d1ddec3364b8_33 d) (later : Nat) (le : d ≤ later) :
    check_d1ddec3364b8_33 later := reached_later h le
example : ¬ check_d1ddec3364b8_33 20070228 ∧ check_d1ddec3364b8_33 20070301 := by
  unfold check_d1ddec3364b8_33 reached
  decide

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第二十九条（节选）　本办法自2025年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6b1965e2153_29 := reached 20250201
theorem rule_c6b1965e2153_29 (d : Nat) (h : check_c6b1965e2153_29 d) (later : Nat) (le : d ≤ later) :
    check_c6b1965e2153_29 later := reached_later h le
example : ¬ check_c6b1965e2153_29 20250131 ∧ check_c6b1965e2153_29 20250201 := by
  unfold check_c6b1965e2153_29 reached
  decide

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第八十八条（节选）　本条例自2011年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bfbbf9ab7d58_88 := reached 20110901
theorem rule_bfbbf9ab7d58_88 (d : Nat) (h : check_bfbbf9ab7d58_88 d) (later : Nat) (le : d ≤ later) :
    check_bfbbf9ab7d58_88 later := reached_later h le
example : ¬ check_bfbbf9ab7d58_88 20110831 ∧ check_bfbbf9ab7d58_88 20110901 := by
  unfold check_bfbbf9ab7d58_88 reached
  decide

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第八十六条（节选）　本条例自2008年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e7d249ff2f7c_86 := reached 20080901
theorem rule_e7d249ff2f7c_86 (d : Nat) (h : check_e7d249ff2f7c_86 d) (later : Nat) (le : d ≤ later) :
    check_e7d249ff2f7c_86 later := reached_later h le
example : ¬ check_e7d249ff2f7c_86 20080831 ∧ check_e7d249ff2f7c_86 20080901 := by
  unfold check_e7d249ff2f7c_86 reached
  decide

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第五十六条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11d0d8697cc2_56 := reached 20080301
theorem rule_11d0d8697cc2_56 (d : Nat) (h : check_11d0d8697cc2_56 d) (later : Nat) (le : d ≤ later) :
    check_11d0d8697cc2_56 later := reached_later h le
example : ¬ check_11d0d8697cc2_56 20080229 ∧ check_11d0d8697cc2_56 20080301 := by
  unfold check_11d0d8697cc2_56 reached
  decide

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第四十一条（节选）　本规定自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_383742da7f32_41 := reached 20131001
theorem rule_383742da7f32_41 (d : Nat) (h : check_383742da7f32_41 d) (later : Nat) (le : d ≤ later) :
    check_383742da7f32_41 later := reached_later h le
example : ¬ check_383742da7f32_41 20130930 ∧ check_383742da7f32_41 20131001 := by
  unfold check_383742da7f32_41 reached
  decide

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第四十七条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d98fb19957b8_47 := reached 20170301
theorem rule_d98fb19957b8_47 (d : Nat) (h : check_d98fb19957b8_47 d) (later : Nat) (le : d ≤ later) :
    check_d98fb19957b8_47 later := reached_later h le
example : ¬ check_d98fb19957b8_47 20170228 ∧ check_d98fb19957b8_47 20170301 := by
  unfold check_d98fb19957b8_47 reached
  decide

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第二十七条（节选）　本办法自2011年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_478a8727bc8a_27 := reached 20111101
theorem rule_478a8727bc8a_27 (d : Nat) (h : check_478a8727bc8a_27 d) (later : Nat) (le : d ≤ later) :
    check_478a8727bc8a_27 later := reached_later h le
example : ¬ check_478a8727bc8a_27 20111031 ∧ check_478a8727bc8a_27 20111101 := by
  unfold check_478a8727bc8a_27 reached
  decide

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第五十四条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3b0caa63b752_54 := reached 20100301
theorem rule_3b0caa63b752_54 (d : Nat) (h : check_3b0caa63b752_54 d) (later : Nat) (le : d ≤ later) :
    check_3b0caa63b752_54 later := reached_later h le
example : ¬ check_3b0caa63b752_54 20100228 ∧ check_3b0caa63b752_54 20100301 := by
  unfold check_3b0caa63b752_54 reached
  decide

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第二十五条（节选）　本条例自2023年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53b99561f587_25 := reached 20230701
theorem rule_53b99561f587_25 (d : Nat) (h : check_53b99561f587_25 d) (later : Nat) (le : d ≤ later) :
    check_53b99561f587_25 later := reached_later h le
example : ¬ check_53b99561f587_25 20230630 ∧ check_53b99561f587_25 20230701 := by
  unfold check_53b99561f587_25 reached
  decide

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第三十七条（节选）　本办法自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30a32e3b248e_37 := reached 20090501
theorem rule_30a32e3b248e_37 (d : Nat) (h : check_30a32e3b248e_37 d) (later : Nat) (le : d ≤ later) :
    check_30a32e3b248e_37 later := reached_later h le
example : ¬ check_30a32e3b248e_37 20090430 ∧ check_30a32e3b248e_37 20090501 := by
  unfold check_30a32e3b248e_37 reached
  decide

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第三十七条（节选）　本条例自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_817aa7a2d896_37 := reached 20151201
theorem rule_817aa7a2d896_37 (d : Nat) (h : check_817aa7a2d896_37 d) (later : Nat) (le : d ≤ later) :
    check_817aa7a2d896_37 later := reached_later h le
example : ¬ check_817aa7a2d896_37 20151130 ∧ check_817aa7a2d896_37 20151201 := by
  unfold check_817aa7a2d896_37 reached
  decide

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第三十九条（节选）　本办法自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11e05a88ce23_39 := reached 20170701
theorem rule_11e05a88ce23_39 (d : Nat) (h : check_11e05a88ce23_39 d) (later : Nat) (le : d ≤ later) :
    check_11e05a88ce23_39 later := reached_later h le
example : ¬ check_11e05a88ce23_39 20170630 ∧ check_11e05a88ce23_39 20170701 := by
  unfold check_11e05a88ce23_39 reached
  decide

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第三十八条（节选）　本办法自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_039f9bb9df6c_38 := reached 20070101
theorem rule_039f9bb9df6c_38 (d : Nat) (h : check_039f9bb9df6c_38 d) (later : Nat) (le : d ≤ later) :
    check_039f9bb9df6c_38 later := reached_later h le
example : ¬ check_039f9bb9df6c_38 20061231 ∧ check_039f9bb9df6c_38 20070101 := by
  unfold check_039f9bb9df6c_38 reached
  decide

/- 《海口市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4e22b49310e
原文节选
第十四条（节选）　本规定自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bae2b395882f_14 := reached 20240501
theorem rule_bae2b395882f_14 (d : Nat) (h : check_bae2b395882f_14 d) (later : Nat) (le : d ≤ later) :
    check_bae2b395882f_14 later := reached_later h le
example : ¬ check_bae2b395882f_14 20240430 ∧ check_bae2b395882f_14 20240501 := by
  unfold check_bae2b395882f_14 reached
  decide

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第三十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a85441047056_35 (published day : Nat) := reached published day
theorem rule_a85441047056_35 (published d later : Nat) (h : check_a85441047056_35 published d) (le : d ≤ later) :
    check_a85441047056_35 published later := reached_later h le
example : ¬ check_a85441047056_35 20240229 20240228 := by
  unfold check_a85441047056_35 reached
  decide
example : check_a85441047056_35 20240229 20240229 ∧ check_a85441047056_35 20240229 20240301 := by
  unfold check_a85441047056_35 reached
  decide

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第五十五条（节选）　本办法自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b5b02c7cf71_55 := reached 20160601
theorem rule_6b5b02c7cf71_55 (d : Nat) (h : check_6b5b02c7cf71_55 d) (later : Nat) (le : d ≤ later) :
    check_6b5b02c7cf71_55 later := reached_later h le
example : ¬ check_6b5b02c7cf71_55 20160531 ∧ check_6b5b02c7cf71_55 20160601 := by
  unfold check_6b5b02c7cf71_55 reached
  decide

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第四十一条（节选）　本办法自2018年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3275fa3ccb9d_41 := reached 20181101
theorem rule_3275fa3ccb9d_41 (d : Nat) (h : check_3275fa3ccb9d_41 d) (later : Nat) (le : d ≤ later) :
    check_3275fa3ccb9d_41 later := reached_later h le
example : ¬ check_3275fa3ccb9d_41 20181031 ∧ check_3275fa3ccb9d_41 20181101 := by
  unfold check_3275fa3ccb9d_41 reached
  decide

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第六十条（节选）　本办法自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6156c519629_60 := reached 20120101
theorem rule_c6156c519629_60 (d : Nat) (h : check_c6156c519629_60 d) (later : Nat) (le : d ≤ later) :
    check_c6156c519629_60 later := reached_later h le
example : ¬ check_c6156c519629_60 20111231 ∧ check_c6156c519629_60 20120101 := by
  unfold check_c6156c519629_60 reached
  decide

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第二十三条（节选）　本办法自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_55762765ede7_23 := reached 20150101
theorem rule_55762765ede7_23 (d : Nat) (h : check_55762765ede7_23 d) (later : Nat) (le : d ≤ later) :
    check_55762765ede7_23 later := reached_later h le
example : ¬ check_55762765ede7_23 20141231 ∧ check_55762765ede7_23 20150101 := by
  unfold check_55762765ede7_23 reached
  decide

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第五十条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_beea3571e9a6_50 := reached 20130101
theorem rule_beea3571e9a6_50 (d : Nat) (h : check_beea3571e9a6_50 d) (later : Nat) (le : d ≤ later) :
    check_beea3571e9a6_50 later := reached_later h le
example : ¬ check_beea3571e9a6_50 20121231 ∧ check_beea3571e9a6_50 20130101 := by
  unfold check_beea3571e9a6_50 reached
  decide

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第三十条（节选）　本规定自2015年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ed4966f512e_30 := reached 20150801
theorem rule_8ed4966f512e_30 (d : Nat) (h : check_8ed4966f512e_30 d) (later : Nat) (le : d ≤ later) :
    check_8ed4966f512e_30 later := reached_later h le
example : ¬ check_8ed4966f512e_30 20150731 ∧ check_8ed4966f512e_30 20150801 := by
  unfold check_8ed4966f512e_30 reached
  decide

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第三十三条（节选）　本规定自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c3860c10e9f3_33 := reached 20190101
theorem rule_c3860c10e9f3_33 (d : Nat) (h : check_c3860c10e9f3_33 d) (later : Nat) (le : d ≤ later) :
    check_c3860c10e9f3_33 later := reached_later h le
example : ¬ check_c3860c10e9f3_33 20181231 ∧ check_c3860c10e9f3_33 20190101 := by
  unfold check_c3860c10e9f3_33 reached
  decide

end LocalLaw.Supplement
