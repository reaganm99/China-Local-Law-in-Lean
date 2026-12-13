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

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第三十八条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af72032b615f_38 := reached 20151001
theorem rule_af72032b615f_38 (d : Nat) (h : check_af72032b615f_38 d) (later : Nat) (le : d ≤ later) :
    check_af72032b615f_38 later := reached_later h le
example : ¬ check_af72032b615f_38 20150930 ∧ check_af72032b615f_38 20151001 := by
  unfold check_af72032b615f_38 reached
  decide

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第三十二条（节选）　本条例自2004年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d78400280e99_32 := reached 20041101
theorem rule_d78400280e99_32 (d : Nat) (h : check_d78400280e99_32 d) (later : Nat) (le : d ≤ later) :
    check_d78400280e99_32 later := reached_later h le
example : ¬ check_d78400280e99_32 20041031 ∧ check_d78400280e99_32 20041101 := by
  unfold check_d78400280e99_32 reached
  decide

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第三十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0aaffe2a5415_37 (published day : Nat) := reached published day
theorem rule_0aaffe2a5415_37 (published d later : Nat) (h : check_0aaffe2a5415_37 published d) (le : d ≤ later) :
    check_0aaffe2a5415_37 published later := reached_later h le
example : ¬ check_0aaffe2a5415_37 20240229 20240228 := by
  unfold check_0aaffe2a5415_37 reached
  decide
example : check_0aaffe2a5415_37 20240229 20240229 ∧ check_0aaffe2a5415_37 20240229 20240301 := by
  unfold check_0aaffe2a5415_37 reached
  decide

/- 《长春市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1
原文节选
第十六条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9cd8f479527a_16 (published day : Nat) := reached published day
theorem rule_9cd8f479527a_16 (published d later : Nat) (h : check_9cd8f479527a_16 published d) (le : d ≤ later) :
    check_9cd8f479527a_16 published later := reached_later h le
example : ¬ check_9cd8f479527a_16 20240229 20240228 := by
  unfold check_9cd8f479527a_16 reached
  decide
example : check_9cd8f479527a_16 20240229 20240229 ∧ check_9cd8f479527a_16 20240229 20240301 := by
  unfold check_9cd8f479527a_16 reached
  decide

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第三十七条（节选）　本办法自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca8334b4bb06_37 := reached 20140101
theorem rule_ca8334b4bb06_37 (d : Nat) (h : check_ca8334b4bb06_37 d) (later : Nat) (le : d ≤ later) :
    check_ca8334b4bb06_37 later := reached_later h le
example : ¬ check_ca8334b4bb06_37 20131231 ∧ check_ca8334b4bb06_37 20140101 := by
  unfold check_ca8334b4bb06_37 reached
  decide

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第五十四条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9873515ea450_54 (published day : Nat) := reached published day
theorem rule_9873515ea450_54 (published d later : Nat) (h : check_9873515ea450_54 published d) (le : d ≤ later) :
    check_9873515ea450_54 published later := reached_later h le
example : ¬ check_9873515ea450_54 20240229 20240228 := by
  unfold check_9873515ea450_54 reached
  decide
example : check_9873515ea450_54 20240229 20240229 ∧ check_9873515ea450_54 20240229 20240301 := by
  unfold check_9873515ea450_54 reached
  decide

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第七十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba56b5dabdff_77 (published day : Nat) := reached published day
theorem rule_ba56b5dabdff_77 (published d later : Nat) (h : check_ba56b5dabdff_77 published d) (le : d ≤ later) :
    check_ba56b5dabdff_77 published later := reached_later h le
example : ¬ check_ba56b5dabdff_77 20240229 20240228 := by
  unfold check_ba56b5dabdff_77 reached
  decide
example : check_ba56b5dabdff_77 20240229 20240229 ∧ check_ba56b5dabdff_77 20240229 20240301 := by
  unfold check_ba56b5dabdff_77 reached
  decide

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第二十三条（节选）　本条例自2007年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b9d7096a1780_23 := reached 20070501
theorem rule_b9d7096a1780_23 (d : Nat) (h : check_b9d7096a1780_23 d) (later : Nat) (le : d ≤ later) :
    check_b9d7096a1780_23 later := reached_later h le
example : ¬ check_b9d7096a1780_23 20070430 ∧ check_b9d7096a1780_23 20070501 := by
  unfold check_b9d7096a1780_23 reached
  decide

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第二十九条（节选）　本条例自2007年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e9fe6c53d35b_29 := reached 20071101
theorem rule_e9fe6c53d35b_29 (d : Nat) (h : check_e9fe6c53d35b_29 d) (later : Nat) (le : d ≤ later) :
    check_e9fe6c53d35b_29 later := reached_later h le
example : ¬ check_e9fe6c53d35b_29 20071031 ∧ check_e9fe6c53d35b_29 20071101 := by
  unfold check_e9fe6c53d35b_29 reached
  decide

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第八十三条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_45549668c7df_83 := reached 20240101
theorem rule_45549668c7df_83 (d : Nat) (h : check_45549668c7df_83 d) (later : Nat) (le : d ≤ later) :
    check_45549668c7df_83 later := reached_later h le
example : ¬ check_45549668c7df_83 20231231 ∧ check_45549668c7df_83 20240101 := by
  unfold check_45549668c7df_83 reached
  decide

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第六十六条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7b8391d0e3f8_66 := reached 20200101
theorem rule_7b8391d0e3f8_66 (d : Nat) (h : check_7b8391d0e3f8_66 d) (later : Nat) (le : d ≤ later) :
    check_7b8391d0e3f8_66 later := reached_later h le
example : ¬ check_7b8391d0e3f8_66 20191231 ∧ check_7b8391d0e3f8_66 20200101 := by
  unfold check_7b8391d0e3f8_66 reached
  decide

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第二十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80470668d3a0_28 (published day : Nat) := reached published day
theorem rule_80470668d3a0_28 (published d later : Nat) (h : check_80470668d3a0_28 published d) (le : d ≤ later) :
    check_80470668d3a0_28 published later := reached_later h le
example : ¬ check_80470668d3a0_28 20240229 20240228 := by
  unfold check_80470668d3a0_28 reached
  decide
example : check_80470668d3a0_28 20240229 20240229 ∧ check_80470668d3a0_28 20240229 20240301 := by
  unfold check_80470668d3a0_28 reached
  decide

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第三十八条（节选）　本条例自2008年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a12901c45cbf_38 := reached 20081201
theorem rule_a12901c45cbf_38 (d : Nat) (h : check_a12901c45cbf_38 d) (later : Nat) (le : d ≤ later) :
    check_a12901c45cbf_38 later := reached_later h le
example : ¬ check_a12901c45cbf_38 20081130 ∧ check_a12901c45cbf_38 20081201 := by
  unfold check_a12901c45cbf_38 reached
  decide

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第四十五条（节选）　本条例自2013年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5dd8178d2b35_45 := reached 20131101
theorem rule_5dd8178d2b35_45 (d : Nat) (h : check_5dd8178d2b35_45 d) (later : Nat) (le : d ≤ later) :
    check_5dd8178d2b35_45 later := reached_later h le
example : ¬ check_5dd8178d2b35_45 20131031 ∧ check_5dd8178d2b35_45 20131101 := by
  unfold check_5dd8178d2b35_45 reached
  decide

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f2cfa542b52f_37 (published day : Nat) := reached published day
theorem rule_f2cfa542b52f_37 (published d later : Nat) (h : check_f2cfa542b52f_37 published d) (le : d ≤ later) :
    check_f2cfa542b52f_37 published later := reached_later h le
example : ¬ check_f2cfa542b52f_37 20240229 20240228 := by
  unfold check_f2cfa542b52f_37 reached
  decide
example : check_f2cfa542b52f_37 20240229 20240229 ∧ check_f2cfa542b52f_37 20240229 20240301 := by
  unfold check_f2cfa542b52f_37 reached
  decide

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第五十四条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b66879de6dcf_54 := reached 20200101
theorem rule_b66879de6dcf_54 (d : Nat) (h : check_b66879de6dcf_54 d) (later : Nat) (le : d ≤ later) :
    check_b66879de6dcf_54 later := reached_later h le
example : ¬ check_b66879de6dcf_54 20191231 ∧ check_b66879de6dcf_54 20200101 := by
  unfold check_b66879de6dcf_54 reached
  decide

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第五十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3808b0159140_56 (published day : Nat) := reached published day
theorem rule_3808b0159140_56 (published d later : Nat) (h : check_3808b0159140_56 published d) (le : d ≤ later) :
    check_3808b0159140_56 published later := reached_later h le
example : ¬ check_3808b0159140_56 20240229 20240228 := by
  unfold check_3808b0159140_56 reached
  decide
example : check_3808b0159140_56 20240229 20240229 ∧ check_3808b0159140_56 20240229 20240301 := by
  unfold check_3808b0159140_56 reached
  decide

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文节选
第三十六条（节选）　本条例自2017年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_05eda03d566b_36 := reached 20170201
theorem rule_05eda03d566b_36 (d : Nat) (h : check_05eda03d566b_36 d) (later : Nat) (le : d ≤ later) :
    check_05eda03d566b_36 later := reached_later h le
example : ¬ check_05eda03d566b_36 20170131 ∧ check_05eda03d566b_36 20170201 := by
  unfold check_05eda03d566b_36 reached
  decide

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第五十二条（节选）　本条例自2024年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7ea3c4dc2b8_52 := reached 20241201
theorem rule_f7ea3c4dc2b8_52 (d : Nat) (h : check_f7ea3c4dc2b8_52 d) (later : Nat) (le : d ≤ later) :
    check_f7ea3c4dc2b8_52 later := reached_later h le
example : ¬ check_f7ea3c4dc2b8_52 20241130 ∧ check_f7ea3c4dc2b8_52 20241201 := by
  unfold check_f7ea3c4dc2b8_52 reached
  decide

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第二十六条（节选）　本条例自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30883d445a01_26 := reached 20220601
theorem rule_30883d445a01_26 (d : Nat) (h : check_30883d445a01_26 d) (later : Nat) (le : d ≤ later) :
    check_30883d445a01_26 later := reached_later h le
example : ¬ check_30883d445a01_26 20220531 ∧ check_30883d445a01_26 20220601 := by
  unfold check_30883d445a01_26 reached
  decide

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第三十二条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a81fb0719e0_32 := reached 20140601
theorem rule_9a81fb0719e0_32 (d : Nat) (h : check_9a81fb0719e0_32 d) (later : Nat) (le : d ≤ later) :
    check_9a81fb0719e0_32 later := reached_later h le
example : ¬ check_9a81fb0719e0_32 20140531 ∧ check_9a81fb0719e0_32 20140601 := by
  unfold check_9a81fb0719e0_32 reached
  decide

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
原文节选
第十七条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a6b89065aaa_17 := reached 20040301
theorem rule_2a6b89065aaa_17 (d : Nat) (h : check_2a6b89065aaa_17 d) (later : Nat) (le : d ≤ later) :
    check_2a6b89065aaa_17 later := reached_later h le
example : ¬ check_2a6b89065aaa_17 20040229 ∧ check_2a6b89065aaa_17 20040301 := by
  unfold check_2a6b89065aaa_17 reached
  decide

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第八十四条（节选）　本条例自2010年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5152916e18a2_84 := reached 20100601
theorem rule_5152916e18a2_84 (d : Nat) (h : check_5152916e18a2_84 d) (later : Nat) (le : d ≤ later) :
    check_5152916e18a2_84 later := reached_later h le
example : ¬ check_5152916e18a2_84 20100531 ∧ check_5152916e18a2_84 20100601 := by
  unfold check_5152916e18a2_84 reached
  decide

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第六十五条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50454684dd2d_65 := reached 20181001
theorem rule_50454684dd2d_65 (d : Nat) (h : check_50454684dd2d_65 d) (later : Nat) (le : d ≤ later) :
    check_50454684dd2d_65 later := reached_later h le
example : ¬ check_50454684dd2d_65 20180930 ∧ check_50454684dd2d_65 20181001 := by
  unfold check_50454684dd2d_65 reached
  decide

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8fad988accee_34 (published day : Nat) := reached published day
theorem rule_8fad988accee_34 (published d later : Nat) (h : check_8fad988accee_34 published d) (le : d ≤ later) :
    check_8fad988accee_34 published later := reached_later h le
example : ¬ check_8fad988accee_34 20240229 20240228 := by
  unfold check_8fad988accee_34 reached
  decide
example : check_8fad988accee_34 20240229 20240229 ∧ check_8fad988accee_34 20240229 20240301 := by
  unfold check_8fad988accee_34 reached
  decide

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第三十五条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f1305c0c50b3_35 := reached 20110101
theorem rule_f1305c0c50b3_35 (d : Nat) (h : check_f1305c0c50b3_35 d) (later : Nat) (le : d ≤ later) :
    check_f1305c0c50b3_35 later := reached_later h le
example : ¬ check_f1305c0c50b3_35 20101231 ∧ check_f1305c0c50b3_35 20110101 := by
  unfold check_f1305c0c50b3_35 reached
  decide

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第三十四条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9676546c285_34 := reached 20190701
theorem rule_f9676546c285_34 (d : Nat) (h : check_f9676546c285_34 d) (later : Nat) (le : d ≤ later) :
    check_f9676546c285_34 later := reached_later h le
example : ¬ check_f9676546c285_34 20190630 ∧ check_f9676546c285_34 20190701 := by
  unfold check_f9676546c285_34 reached
  decide

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第五十二条（节选）　本条例自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6bf7c35e6774_52 := reached 20140901
theorem rule_6bf7c35e6774_52 (d : Nat) (h : check_6bf7c35e6774_52 d) (later : Nat) (le : d ≤ later) :
    check_6bf7c35e6774_52 later := reached_later h le
example : ¬ check_6bf7c35e6774_52 20140831 ∧ check_6bf7c35e6774_52 20140901 := by
  unfold check_6bf7c35e6774_52 reached
  decide

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第四十六条（节选）　本条例自1996年12月3日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f14257b68c7_46 := reached 19961203
theorem rule_0f14257b68c7_46 (d : Nat) (h : check_0f14257b68c7_46 d) (later : Nat) (le : d ≤ later) :
    check_0f14257b68c7_46 later := reached_later h le
example : ¬ check_0f14257b68c7_46 19961202 ∧ check_0f14257b68c7_46 19961203 := by
  unfold check_0f14257b68c7_46 reached
  decide

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第七十条（节选）　本条例自2017年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_19bd959a2791_70 := reached 20170201
theorem rule_19bd959a2791_70 (d : Nat) (h : check_19bd959a2791_70 d) (later : Nat) (le : d ≤ later) :
    check_19bd959a2791_70 later := reached_later h le
example : ¬ check_19bd959a2791_70 20170131 ∧ check_19bd959a2791_70 20170201 := by
  unfold check_19bd959a2791_70 reached
  decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第八十三条（节选）　本条例自2010年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d00e61dcbfa1_83 := reached 20100701
theorem rule_d00e61dcbfa1_83 (d : Nat) (h : check_d00e61dcbfa1_83 d) (later : Nat) (le : d ≤ later) :
    check_d00e61dcbfa1_83 later := reached_later h le
example : ¬ check_d00e61dcbfa1_83 20100630 ∧ check_d00e61dcbfa1_83 20100701 := by
  unfold check_d00e61dcbfa1_83 reached
  decide

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第二十五条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5123af847c24_25 := reached 20101001
theorem rule_5123af847c24_25 (d : Nat) (h : check_5123af847c24_25 d) (later : Nat) (le : d ≤ later) :
    check_5123af847c24_25 later := reached_later h le
example : ¬ check_5123af847c24_25 20100930 ∧ check_5123af847c24_25 20101001 := by
  unfold check_5123af847c24_25 reached
  decide

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第三十三条（节选）　本条例自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5308d29a92f2_33 := reached 20120601
theorem rule_5308d29a92f2_33 (d : Nat) (h : check_5308d29a92f2_33 d) (later : Nat) (le : d ≤ later) :
    check_5308d29a92f2_33 later := reached_later h le
example : ¬ check_5308d29a92f2_33 20120531 ∧ check_5308d29a92f2_33 20120601 := by
  unfold check_5308d29a92f2_33 reached
  decide

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第四十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ee2f44c6a15_42 (published day : Nat) := reached published day
theorem rule_9ee2f44c6a15_42 (published d later : Nat) (h : check_9ee2f44c6a15_42 published d) (le : d ≤ later) :
    check_9ee2f44c6a15_42 published later := reached_later h le
example : ¬ check_9ee2f44c6a15_42 20240229 20240228 := by
  unfold check_9ee2f44c6a15_42 reached
  decide
example : check_9ee2f44c6a15_42 20240229 20240229 ∧ check_9ee2f44c6a15_42 20240229 20240301 := by
  unfold check_9ee2f44c6a15_42 reached
  decide

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7edb59493f97_23 (published day : Nat) := reached published day
theorem rule_7edb59493f97_23 (published d later : Nat) (h : check_7edb59493f97_23 published d) (le : d ≤ later) :
    check_7edb59493f97_23 published later := reached_later h le
example : ¬ check_7edb59493f97_23 20240229 20240228 := by
  unfold check_7edb59493f97_23 reached
  decide
example : check_7edb59493f97_23 20240229 20240229 ∧ check_7edb59493f97_23 20240229 20240301 := by
  unfold check_7edb59493f97_23 reached
  decide

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第五十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_08b28a7c83e7_58 (published day : Nat) := reached published day
theorem rule_08b28a7c83e7_58 (published d later : Nat) (h : check_08b28a7c83e7_58 published d) (le : d ≤ later) :
    check_08b28a7c83e7_58 published later := reached_later h le
example : ¬ check_08b28a7c83e7_58 20240229 20240228 := by
  unfold check_08b28a7c83e7_58 reached
  decide
example : check_08b28a7c83e7_58 20240229 20240229 ∧ check_08b28a7c83e7_58 20240229 20240301 := by
  unfold check_08b28a7c83e7_58 reached
  decide

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文节选
第二十条（节选）　本规定自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_173809891173_20 := reached 20150501
theorem rule_173809891173_20 (d : Nat) (h : check_173809891173_20 d) (later : Nat) (le : d ≤ later) :
    check_173809891173_20 later := reached_later h le
example : ¬ check_173809891173_20 20150430 ∧ check_173809891173_20 20150501 := by
  unfold check_173809891173_20 reached
  decide

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第三十二条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1bdda1a1df97_32 := reached 20160101
theorem rule_1bdda1a1df97_32 (d : Nat) (h : check_1bdda1a1df97_32 d) (later : Nat) (le : d ≤ later) :
    check_1bdda1a1df97_32 later := reached_later h le
example : ¬ check_1bdda1a1df97_32 20151231 ∧ check_1bdda1a1df97_32 20160101 := by
  unfold check_1bdda1a1df97_32 reached
  decide

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第四十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed6aa9107147_43 (published day : Nat) := reached published day
theorem rule_ed6aa9107147_43 (published d later : Nat) (h : check_ed6aa9107147_43 published d) (le : d ≤ later) :
    check_ed6aa9107147_43 published later := reached_later h le
example : ¬ check_ed6aa9107147_43 20240229 20240228 := by
  unfold check_ed6aa9107147_43 reached
  decide
example : check_ed6aa9107147_43 20240229 20240229 ∧ check_ed6aa9107147_43 20240229 20240301 := by
  unfold check_ed6aa9107147_43 reached
  decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第五十三条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e17ad2032e30_53 := reached 20200301
theorem rule_e17ad2032e30_53 (d : Nat) (h : check_e17ad2032e30_53 d) (later : Nat) (le : d ≤ later) :
    check_e17ad2032e30_53 later := reached_later h le
example : ¬ check_e17ad2032e30_53 20200229 ∧ check_e17ad2032e30_53 20200301 := by
  unfold check_e17ad2032e30_53 reached
  decide

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文节选
第二十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc76fff56a18_22 (published day : Nat) := reached published day
theorem rule_bc76fff56a18_22 (published d later : Nat) (h : check_bc76fff56a18_22 published d) (le : d ≤ later) :
    check_bc76fff56a18_22 published later := reached_later h le
example : ¬ check_bc76fff56a18_22 20240229 20240228 := by
  unfold check_bc76fff56a18_22 reached
  decide
example : check_bc76fff56a18_22 20240229 20240229 ∧ check_bc76fff56a18_22 20240229 20240301 := by
  unfold check_bc76fff56a18_22 reached
  decide

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第五十五条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9463d9cc8fa7_55 := reached 20181001
theorem rule_9463d9cc8fa7_55 (d : Nat) (h : check_9463d9cc8fa7_55 d) (later : Nat) (le : d ≤ later) :
    check_9463d9cc8fa7_55 later := reached_later h le
example : ¬ check_9463d9cc8fa7_55 20180930 ∧ check_9463d9cc8fa7_55 20181001 := by
  unfold check_9463d9cc8fa7_55 reached
  decide

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第四十九条（节选）　本条例自2017年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3cc866b87cd9_49 := reached 20171101
theorem rule_3cc866b87cd9_49 (d : Nat) (h : check_3cc866b87cd9_49 d) (later : Nat) (le : d ≤ later) :
    check_3cc866b87cd9_49 later := reached_later h le
example : ¬ check_3cc866b87cd9_49 20171031 ∧ check_3cc866b87cd9_49 20171101 := by
  unfold check_3cc866b87cd9_49 reached
  decide

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第二十七条（节选）　本条例自2006年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3affde58831_27 := reached 20061101
theorem rule_a3affde58831_27 (d : Nat) (h : check_a3affde58831_27 d) (later : Nat) (le : d ≤ later) :
    check_a3affde58831_27 later := reached_later h le
example : ¬ check_a3affde58831_27 20061031 ∧ check_a3affde58831_27 20061101 := by
  unfold check_a3affde58831_27 reached
  decide

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第三十九条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ecc38452e79c_39 := reached 20150101
theorem rule_ecc38452e79c_39 (d : Nat) (h : check_ecc38452e79c_39 d) (later : Nat) (le : d ≤ later) :
    check_ecc38452e79c_39 later := reached_later h le
example : ¬ check_ecc38452e79c_39 20141231 ∧ check_ecc38452e79c_39 20150101 := by
  unfold check_ecc38452e79c_39 reached
  decide

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第三十条（节选）　本条例自2004年7月17日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_977e3322a93b_30 := reached 20040717
theorem rule_977e3322a93b_30 (d : Nat) (h : check_977e3322a93b_30 d) (later : Nat) (le : d ≤ later) :
    check_977e3322a93b_30 later := reached_later h le
example : ¬ check_977e3322a93b_30 20040716 ∧ check_977e3322a93b_30 20040717 := by
  unfold check_977e3322a93b_30 reached
  decide

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第四十四条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c11ad1a5271_44 := reached 20200501
theorem rule_5c11ad1a5271_44 (d : Nat) (h : check_5c11ad1a5271_44 d) (later : Nat) (le : d ≤ later) :
    check_5c11ad1a5271_44 later := reached_later h le
example : ¬ check_5c11ad1a5271_44 20200430 ∧ check_5c11ad1a5271_44 20200501 := by
  unfold check_5c11ad1a5271_44 reached
  decide

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第三十二条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a4f77c01dfc_32 := reached 20140601
theorem rule_9a4f77c01dfc_32 (d : Nat) (h : check_9a4f77c01dfc_32 d) (later : Nat) (le : d ≤ later) :
    check_9a4f77c01dfc_32 later := reached_later h le
example : ¬ check_9a4f77c01dfc_32 20140531 ∧ check_9a4f77c01dfc_32 20140601 := by
  unfold check_9a4f77c01dfc_32 reached
  decide

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第五十三条（节选）　本条例自2003年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4604e8b75234_53 := reached 20031001
theorem rule_4604e8b75234_53 (d : Nat) (h : check_4604e8b75234_53 d) (later : Nat) (le : d ≤ later) :
    check_4604e8b75234_53 later := reached_later h le
example : ¬ check_4604e8b75234_53 20030930 ∧ check_4604e8b75234_53 20031001 := by
  unfold check_4604e8b75234_53 reached
  decide

end LocalLaw.Supplement
