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

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第五十六条（节选）　本条例自2026年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9c6f3c48c5e0_56 := reached 20260701
theorem rule_9c6f3c48c5e0_56 (d : Nat) (h : check_9c6f3c48c5e0_56 d) (later : Nat) (le : d ≤ later) :
    check_9c6f3c48c5e0_56 later := reached_later h le
example : ¬ check_9c6f3c48c5e0_56 20260630 ∧ check_9c6f3c48c5e0_56 20260701 := by
  unfold check_9c6f3c48c5e0_56 reached
  decide

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第四十条（节选）　本条例自2015年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36ace71d0dac_40 := reached 20150401
theorem rule_36ace71d0dac_40 (d : Nat) (h : check_36ace71d0dac_40 d) (later : Nat) (le : d ≤ later) :
    check_36ace71d0dac_40 later := reached_later h le
example : ¬ check_36ace71d0dac_40 20150331 ∧ check_36ace71d0dac_40 20150401 := by
  unfold check_36ace71d0dac_40 reached
  decide

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第二十九条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b08650ee011_29 := reached 20140601
theorem rule_2b08650ee011_29 (d : Nat) (h : check_2b08650ee011_29 d) (later : Nat) (le : d ≤ later) :
    check_2b08650ee011_29 later := reached_later h le
example : ¬ check_2b08650ee011_29 20140531 ∧ check_2b08650ee011_29 20140601 := by
  unfold check_2b08650ee011_29 reached
  decide

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第三十一条（节选）　本条例自1998年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_df2e58e35d50_31 := reached 19981001
theorem rule_df2e58e35d50_31 (d : Nat) (h : check_df2e58e35d50_31 d) (later : Nat) (le : d ≤ later) :
    check_df2e58e35d50_31 later := reached_later h le
example : ¬ check_df2e58e35d50_31 19980930 ∧ check_df2e58e35d50_31 19981001 := by
  unfold check_df2e58e35d50_31 reached
  decide

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第三十五条（节选）　本规定自1999年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_553514854e2c_35 := reached 19990601
theorem rule_553514854e2c_35 (d : Nat) (h : check_553514854e2c_35 d) (later : Nat) (le : d ≤ later) :
    check_553514854e2c_35 later := reached_later h le
example : ¬ check_553514854e2c_35 19990531 ∧ check_553514854e2c_35 19990601 := by
  unfold check_553514854e2c_35 reached
  decide

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文节选
第十八条（节选）　本规定自2014年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e6828a162da1_18 := reached 20141101
theorem rule_e6828a162da1_18 (d : Nat) (h : check_e6828a162da1_18 d) (later : Nat) (le : d ≤ later) :
    check_e6828a162da1_18 later := reached_later h le
example : ¬ check_e6828a162da1_18 20141031 ∧ check_e6828a162da1_18 20141101 := by
  unfold check_e6828a162da1_18 reached
  decide

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第六十八条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7790d977aa8b_68 (published day : Nat) := reached published day
theorem rule_7790d977aa8b_68 (published d later : Nat) (h : check_7790d977aa8b_68 published d) (le : d ≤ later) :
    check_7790d977aa8b_68 published later := reached_later h le
example : ¬ check_7790d977aa8b_68 20240229 20240228 := by
  unfold check_7790d977aa8b_68 reached
  decide
example : check_7790d977aa8b_68 20240229 20240229 ∧ check_7790d977aa8b_68 20240229 20240301 := by
  unfold check_7790d977aa8b_68 reached
  decide

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第二十五条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7eb19cb50f17_25 := reached 20151001
theorem rule_7eb19cb50f17_25 (d : Nat) (h : check_7eb19cb50f17_25 d) (later : Nat) (le : d ≤ later) :
    check_7eb19cb50f17_25 later := reached_later h le
example : ¬ check_7eb19cb50f17_25 20150930 ∧ check_7eb19cb50f17_25 20151001 := by
  unfold check_7eb19cb50f17_25 reached
  decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第八十九条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d36b2fd5de1_89 := reached 20160701
theorem rule_0d36b2fd5de1_89 (d : Nat) (h : check_0d36b2fd5de1_89 d) (later : Nat) (le : d ≤ later) :
    check_0d36b2fd5de1_89 later := reached_later h le
example : ¬ check_0d36b2fd5de1_89 20160630 ∧ check_0d36b2fd5de1_89 20160701 := by
  unfold check_0d36b2fd5de1_89 reached
  decide

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第五十条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3bb4f3e4859a_50 := reached 20070101
theorem rule_3bb4f3e4859a_50 (d : Nat) (h : check_3bb4f3e4859a_50 d) (later : Nat) (le : d ≤ later) :
    check_3bb4f3e4859a_50 later := reached_later h le
example : ¬ check_3bb4f3e4859a_50 20061231 ∧ check_3bb4f3e4859a_50 20070101 := by
  unfold check_3bb4f3e4859a_50 reached
  decide

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第五十六条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_489c86034bc0_56 := reached 20210101
theorem rule_489c86034bc0_56 (d : Nat) (h : check_489c86034bc0_56 d) (later : Nat) (le : d ≤ later) :
    check_489c86034bc0_56 later := reached_later h le
example : ¬ check_489c86034bc0_56 20201231 ∧ check_489c86034bc0_56 20210101 := by
  unfold check_489c86034bc0_56 reached
  decide

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第六十条（节选）　本条例自2011年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69fd8b4c0f87_60 := reached 20110401
theorem rule_69fd8b4c0f87_60 (d : Nat) (h : check_69fd8b4c0f87_60 d) (later : Nat) (le : d ≤ later) :
    check_69fd8b4c0f87_60 later := reached_later h le
example : ¬ check_69fd8b4c0f87_60 20110331 ∧ check_69fd8b4c0f87_60 20110401 := by
  unfold check_69fd8b4c0f87_60 reached
  decide

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第七十二条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea838167428b_72 := reached 20120101
theorem rule_ea838167428b_72 (d : Nat) (h : check_ea838167428b_72 d) (later : Nat) (le : d ≤ later) :
    check_ea838167428b_72 later := reached_later h le
example : ¬ check_ea838167428b_72 20111231 ∧ check_ea838167428b_72 20120101 := by
  unfold check_ea838167428b_72 reached
  decide

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第三十七条（节选）　本条例自1997年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62b28c224f87_37 := reached 19970101
theorem rule_62b28c224f87_37 (d : Nat) (h : check_62b28c224f87_37 d) (later : Nat) (le : d ≤ later) :
    check_62b28c224f87_37 later := reached_later h le
example : ¬ check_62b28c224f87_37 19961231 ∧ check_62b28c224f87_37 19970101 := by
  unfold check_62b28c224f87_37 reached
  decide

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第五十三条（节选）　本条例自2007年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7856588b0f28_53 := reached 20071101
theorem rule_7856588b0f28_53 (d : Nat) (h : check_7856588b0f28_53 d) (later : Nat) (le : d ≤ later) :
    check_7856588b0f28_53 later := reached_later h le
example : ¬ check_7856588b0f28_53 20071031 ∧ check_7856588b0f28_53 20071101 := by
  unfold check_7856588b0f28_53 reached
  decide

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第七十四条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bec7f38206cb_74 := reached 20200701
theorem rule_bec7f38206cb_74 (d : Nat) (h : check_bec7f38206cb_74 d) (later : Nat) (le : d ≤ later) :
    check_bec7f38206cb_74 later := reached_later h le
example : ¬ check_bec7f38206cb_74 20200630 ∧ check_bec7f38206cb_74 20200701 := by
  unfold check_bec7f38206cb_74 reached
  decide

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第四十一条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a7603b28a18e_41 := reached 20100101
theorem rule_a7603b28a18e_41 (d : Nat) (h : check_a7603b28a18e_41 d) (later : Nat) (le : d ≤ later) :
    check_a7603b28a18e_41 later := reached_later h le
example : ¬ check_a7603b28a18e_41 20091231 ∧ check_a7603b28a18e_41 20100101 := by
  unfold check_a7603b28a18e_41 reached
  decide

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第三十五条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48671c1c494c_35 := reached 20160101
theorem rule_48671c1c494c_35 (d : Nat) (h : check_48671c1c494c_35 d) (later : Nat) (le : d ≤ later) :
    check_48671c1c494c_35 later := reached_later h le
example : ¬ check_48671c1c494c_35 20151231 ∧ check_48671c1c494c_35 20160101 := by
  unfold check_48671c1c494c_35 reached
  decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第七十九条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e31a4b6b7a9_79 := reached 20190501
theorem rule_6e31a4b6b7a9_79 (d : Nat) (h : check_6e31a4b6b7a9_79 d) (later : Nat) (le : d ≤ later) :
    check_6e31a4b6b7a9_79 later := reached_later h le
example : ¬ check_6e31a4b6b7a9_79 20190430 ∧ check_6e31a4b6b7a9_79 20190501 := by
  unfold check_6e31a4b6b7a9_79 reached
  decide

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第四十九条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b0c94a089c5_49 := reached 20110101
theorem rule_6b0c94a089c5_49 (d : Nat) (h : check_6b0c94a089c5_49 d) (later : Nat) (le : d ≤ later) :
    check_6b0c94a089c5_49 later := reached_later h le
example : ¬ check_6b0c94a089c5_49 20101231 ∧ check_6b0c94a089c5_49 20110101 := by
  unfold check_6b0c94a089c5_49 reached
  decide

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第六十四条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_569a40208a01_64 := reached 20230101
theorem rule_569a40208a01_64 (d : Nat) (h : check_569a40208a01_64 d) (later : Nat) (le : d ≤ later) :
    check_569a40208a01_64 later := reached_later h le
example : ¬ check_569a40208a01_64 20221231 ∧ check_569a40208a01_64 20230101 := by
  unfold check_569a40208a01_64 reached
  decide

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第四十五条（节选）　本条例自2018年12月13日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b818cb4a569f_45 := reached 20181213
theorem rule_b818cb4a569f_45 (d : Nat) (h : check_b818cb4a569f_45 d) (later : Nat) (le : d ≤ later) :
    check_b818cb4a569f_45 later := reached_later h le
example : ¬ check_b818cb4a569f_45 20181212 ∧ check_b818cb4a569f_45 20181213 := by
  unfold check_b818cb4a569f_45 reached
  decide

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第三十八条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5fb432bb24b_38 := reached 20190301
theorem rule_e5fb432bb24b_38 (d : Nat) (h : check_e5fb432bb24b_38 d) (later : Nat) (le : d ≤ later) :
    check_e5fb432bb24b_38 later := reached_later h le
example : ¬ check_e5fb432bb24b_38 20190228 ∧ check_e5fb432bb24b_38 20190301 := by
  unfold check_e5fb432bb24b_38 reached
  decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第四十五条（节选）　本条例自2008年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_607306b04582_45 := reached 20080701
theorem rule_607306b04582_45 (d : Nat) (h : check_607306b04582_45 d) (later : Nat) (le : d ≤ later) :
    check_607306b04582_45 later := reached_later h le
example : ¬ check_607306b04582_45 20080630 ∧ check_607306b04582_45 20080701 := by
  unfold check_607306b04582_45 reached
  decide

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第三十六条（节选）　本条例自2004年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_70a9780dd790_36 := reached 20041101
theorem rule_70a9780dd790_36 (d : Nat) (h : check_70a9780dd790_36 d) (later : Nat) (le : d ≤ later) :
    check_70a9780dd790_36 later := reached_later h le
example : ¬ check_70a9780dd790_36 20041031 ∧ check_70a9780dd790_36 20041101 := by
  unfold check_70a9780dd790_36 reached
  decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第八十六条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d8a6dd6de064_86 := reached 20130301
theorem rule_d8a6dd6de064_86 (d : Nat) (h : check_d8a6dd6de064_86 d) (later : Nat) (le : d ≤ later) :
    check_d8a6dd6de064_86 later := reached_later h le
example : ¬ check_d8a6dd6de064_86 20130228 ∧ check_d8a6dd6de064_86 20130301 := by
  unfold check_d8a6dd6de064_86 reached
  decide

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第三十七条（节选）　本条例自1995年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bb4c8abab332_37 := reached 19950401
theorem rule_bb4c8abab332_37 (d : Nat) (h : check_bb4c8abab332_37 d) (later : Nat) (le : d ≤ later) :
    check_bb4c8abab332_37 later := reached_later h le
example : ¬ check_bb4c8abab332_37 19950331 ∧ check_bb4c8abab332_37 19950401 := by
  unfold check_bb4c8abab332_37 reached
  decide

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第六十条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7be9f2a3a457_60 := reached 20190501
theorem rule_7be9f2a3a457_60 (d : Nat) (h : check_7be9f2a3a457_60 d) (later : Nat) (le : d ≤ later) :
    check_7be9f2a3a457_60 later := reached_later h le
example : ¬ check_7be9f2a3a457_60 20190430 ∧ check_7be9f2a3a457_60 20190501 := by
  unfold check_7be9f2a3a457_60 reached
  decide

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第六十四条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76c6519fcf02_64 := reached 20210101
theorem rule_76c6519fcf02_64 (d : Nat) (h : check_76c6519fcf02_64 d) (later : Nat) (le : d ≤ later) :
    check_76c6519fcf02_64 later := reached_later h le
example : ¬ check_76c6519fcf02_64 20201231 ∧ check_76c6519fcf02_64 20210101 := by
  unfold check_76c6519fcf02_64 reached
  decide

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第四十七条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7f7dfbdd987e_47 := reached 20170101
theorem rule_7f7dfbdd987e_47 (d : Nat) (h : check_7f7dfbdd987e_47 d) (later : Nat) (le : d ≤ later) :
    check_7f7dfbdd987e_47 later := reached_later h le
example : ¬ check_7f7dfbdd987e_47 20161231 ∧ check_7f7dfbdd987e_47 20170101 := by
  unfold check_7f7dfbdd987e_47 reached
  decide

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第三十二条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da3237635d9a_32 := reached 20050701
theorem rule_da3237635d9a_32 (d : Nat) (h : check_da3237635d9a_32 d) (later : Nat) (le : d ≤ later) :
    check_da3237635d9a_32 later := reached_later h le
example : ¬ check_da3237635d9a_32 20050630 ∧ check_da3237635d9a_32 20050701 := by
  unfold check_da3237635d9a_32 reached
  decide

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第七十四条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d2f56e34b06_74 := reached 20180101
theorem rule_6d2f56e34b06_74 (d : Nat) (h : check_6d2f56e34b06_74 d) (later : Nat) (le : d ≤ later) :
    check_6d2f56e34b06_74 later := reached_later h le
example : ¬ check_6d2f56e34b06_74 20171231 ∧ check_6d2f56e34b06_74 20180101 := by
  unfold check_6d2f56e34b06_74 reached
  decide

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第三十六条（节选）　本条例自2008年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6746d94ace10_36 := reached 20080901
theorem rule_6746d94ace10_36 (d : Nat) (h : check_6746d94ace10_36 d) (later : Nat) (le : d ≤ later) :
    check_6746d94ace10_36 later := reached_later h le
example : ¬ check_6746d94ace10_36 20080831 ∧ check_6746d94ace10_36 20080901 := by
  unfold check_6746d94ace10_36 reached
  decide

/- 《南京市授予荣誉市民称号条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24
原文节选
第十五条（节选）　本条例自2019年6月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_09e123a1c40b_15 := reached 20190605
theorem rule_09e123a1c40b_15 (d : Nat) (h : check_09e123a1c40b_15 d) (later : Nat) (le : d ≤ later) :
    check_09e123a1c40b_15 later := reached_later h le
example : ¬ check_09e123a1c40b_15 20190604 ∧ check_09e123a1c40b_15 20190605 := by
  unfold check_09e123a1c40b_15 reached
  decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第五十五条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c0d80ebec7c_55 := reached 20180301
theorem rule_6c0d80ebec7c_55 (d : Nat) (h : check_6c0d80ebec7c_55 d) (later : Nat) (le : d ≤ later) :
    check_6c0d80ebec7c_55 later := reached_later h le
example : ¬ check_6c0d80ebec7c_55 20180228 ∧ check_6c0d80ebec7c_55 20180301 := by
  unfold check_6c0d80ebec7c_55 reached
  decide

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文节选
第二十八条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b57331b048d5_28 := reached 20150101
theorem rule_b57331b048d5_28 (d : Nat) (h : check_b57331b048d5_28 d) (later : Nat) (le : d ≤ later) :
    check_b57331b048d5_28 later := reached_later h le
example : ¬ check_b57331b048d5_28 20141231 ∧ check_b57331b048d5_28 20150101 := by
  unfold check_b57331b048d5_28 reached
  decide

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第三十五条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2eec7f81bf0_35 := reached 20190701
theorem rule_b2eec7f81bf0_35 (d : Nat) (h : check_b2eec7f81bf0_35 d) (later : Nat) (le : d ≤ later) :
    check_b2eec7f81bf0_35 later := reached_later h le
example : ¬ check_b2eec7f81bf0_35 20190630 ∧ check_b2eec7f81bf0_35 20190701 := by
  unfold check_b2eec7f81bf0_35 reached
  decide

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第五十条（节选）　本条例自2020年8月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_df0d94c62513_50 := reached 20200820
theorem rule_df0d94c62513_50 (d : Nat) (h : check_df0d94c62513_50 d) (later : Nat) (le : d ≤ later) :
    check_df0d94c62513_50 later := reached_later h le
example : ¬ check_df0d94c62513_50 20200819 ∧ check_df0d94c62513_50 20200820 := by
  unfold check_df0d94c62513_50 reached
  decide

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第三十四条（节选）　本条例自2002年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8467310cf4b0_34 := reached 20020301
theorem rule_8467310cf4b0_34 (d : Nat) (h : check_8467310cf4b0_34 d) (later : Nat) (le : d ≤ later) :
    check_8467310cf4b0_34 later := reached_later h le
example : ¬ check_8467310cf4b0_34 20020228 ∧ check_8467310cf4b0_34 20020301 := by
  unfold check_8467310cf4b0_34 reached
  decide

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第六十四条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f4392cc579cb_64 := reached 20180301
theorem rule_f4392cc579cb_64 (d : Nat) (h : check_f4392cc579cb_64 d) (later : Nat) (le : d ≤ later) :
    check_f4392cc579cb_64 later := reached_later h le
example : ¬ check_f4392cc579cb_64 20180228 ∧ check_f4392cc579cb_64 20180301 := by
  unfold check_f4392cc579cb_64 reached
  decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第六十七条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e2eff7eb2ce_67 := reached 20160501
theorem rule_5e2eff7eb2ce_67 (d : Nat) (h : check_5e2eff7eb2ce_67 d) (later : Nat) (le : d ≤ later) :
    check_5e2eff7eb2ce_67 later := reached_later h le
example : ¬ check_5e2eff7eb2ce_67 20160430 ∧ check_5e2eff7eb2ce_67 20160501 := by
  unfold check_5e2eff7eb2ce_67 reached
  decide

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第三十一条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e9aaedc9ae2_31 := reached 20060101
theorem rule_9e9aaedc9ae2_31 (d : Nat) (h : check_9e9aaedc9ae2_31 d) (later : Nat) (le : d ≤ later) :
    check_9e9aaedc9ae2_31 later := reached_later h le
example : ¬ check_9e9aaedc9ae2_31 20051231 ∧ check_9e9aaedc9ae2_31 20060101 := by
  unfold check_9e9aaedc9ae2_31 reached
  decide

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第五十九条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b6dd69a2af10_59 := reached 20230101
theorem rule_b6dd69a2af10_59 (d : Nat) (h : check_b6dd69a2af10_59 d) (later : Nat) (le : d ≤ later) :
    check_b6dd69a2af10_59 later := reached_later h le
example : ¬ check_b6dd69a2af10_59 20221231 ∧ check_b6dd69a2af10_59 20230101 := by
  unfold check_b6dd69a2af10_59 reached
  decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第四十七条（节选）　本条例自2012年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef787242ea2c_47 := reached 20120401
theorem rule_ef787242ea2c_47 (d : Nat) (h : check_ef787242ea2c_47 d) (later : Nat) (le : d ≤ later) :
    check_ef787242ea2c_47 later := reached_later h le
example : ¬ check_ef787242ea2c_47 20120331 ∧ check_ef787242ea2c_47 20120401 := by
  unfold check_ef787242ea2c_47 reached
  decide

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第四十五条（节选）　本条例自2013年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4e05b612cca1_45 := reached 20130201
theorem rule_4e05b612cca1_45 (d : Nat) (h : check_4e05b612cca1_45 d) (later : Nat) (le : d ≤ later) :
    check_4e05b612cca1_45 later := reached_later h le
example : ¬ check_4e05b612cca1_45 20130131 ∧ check_4e05b612cca1_45 20130201 := by
  unfold check_4e05b612cca1_45 reached
  decide

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第四十五条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7554387f4172_45 := reached 20220101
theorem rule_7554387f4172_45 (d : Nat) (h : check_7554387f4172_45 d) (later : Nat) (le : d ≤ later) :
    check_7554387f4172_45 later := reached_later h le
example : ¬ check_7554387f4172_45 20211231 ∧ check_7554387f4172_45 20220101 := by
  unfold check_7554387f4172_45 reached
  decide

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第四十条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64ce80d6b047_40 := reached 20180101
theorem rule_64ce80d6b047_40 (d : Nat) (h : check_64ce80d6b047_40 d) (later : Nat) (le : d ≤ later) :
    check_64ce80d6b047_40 later := reached_later h le
example : ¬ check_64ce80d6b047_40 20171231 ∧ check_64ce80d6b047_40 20180101 := by
  unfold check_64ce80d6b047_40 reached
  decide

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第四十条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9cf3b30dee67_40 := reached 20101001
theorem rule_9cf3b30dee67_40 (d : Nat) (h : check_9cf3b30dee67_40 d) (later : Nat) (le : d ≤ later) :
    check_9cf3b30dee67_40 later := reached_later h le
example : ¬ check_9cf3b30dee67_40 20100930 ∧ check_9cf3b30dee67_40 20101001 := by
  unfold check_9cf3b30dee67_40 reached
  decide

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第五十五条（节选）　本条例自2020年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed9d801dc2e4_55 := reached 20201101
theorem rule_ed9d801dc2e4_55 (d : Nat) (h : check_ed9d801dc2e4_55 d) (later : Nat) (le : d ≤ later) :
    check_ed9d801dc2e4_55 later := reached_later h le
example : ¬ check_ed9d801dc2e4_55 20201031 ∧ check_ed9d801dc2e4_55 20201101 := by
  unfold check_ed9d801dc2e4_55 reached
  decide

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第六十四条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f55a0c3ff2b0_64 := reached 20211101
theorem rule_f55a0c3ff2b0_64 (d : Nat) (h : check_f55a0c3ff2b0_64 d) (later : Nat) (le : d ≤ later) :
    check_f55a0c3ff2b0_64 later := reached_later h le
example : ¬ check_f55a0c3ff2b0_64 20211031 ∧ check_f55a0c3ff2b0_64 20211101 := by
  unfold check_f55a0c3ff2b0_64 reached
  decide

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第七十六条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_515e0fb155dc_76 := reached 20200701
theorem rule_515e0fb155dc_76 (d : Nat) (h : check_515e0fb155dc_76 d) (later : Nat) (le : d ≤ later) :
    check_515e0fb155dc_76 later := reached_later h le
example : ¬ check_515e0fb155dc_76 20200630 ∧ check_515e0fb155dc_76 20200701 := by
  unfold check_515e0fb155dc_76 reached
  decide

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第六十六条（节选）　本条例自2021年3月10日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5567adcc145b_66 := reached 20210310
theorem rule_5567adcc145b_66 (d : Nat) (h : check_5567adcc145b_66 d) (later : Nat) (le : d ≤ later) :
    check_5567adcc145b_66 later := reached_later h le
example : ¬ check_5567adcc145b_66 20210309 ∧ check_5567adcc145b_66 20210310 := by
  unfold check_5567adcc145b_66 reached
  decide

/- 《南京市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995
原文节选
第十六条（节选）　本条例自1998年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eadd4a8c392f_16 := reached 19980901
theorem rule_eadd4a8c392f_16 (d : Nat) (h : check_eadd4a8c392f_16 d) (later : Nat) (le : d ≤ later) :
    check_eadd4a8c392f_16 later := reached_later h le
example : ¬ check_eadd4a8c392f_16 19980831 ∧ check_eadd4a8c392f_16 19980901 := by
  unfold check_eadd4a8c392f_16 reached
  decide

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第四十四条（节选）　本条例自2009年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f49981c16bb1_44 := reached 20090801
theorem rule_f49981c16bb1_44 (d : Nat) (h : check_f49981c16bb1_44 d) (later : Nat) (le : d ≤ later) :
    check_f49981c16bb1_44 later := reached_later h le
example : ¬ check_f49981c16bb1_44 20090731 ∧ check_f49981c16bb1_44 20090801 := by
  unfold check_f49981c16bb1_44 reached
  decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第六十条（节选）　本条例自2018年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6713cf1183f8_60 := reached 20180901
theorem rule_6713cf1183f8_60 (d : Nat) (h : check_6713cf1183f8_60 d) (later : Nat) (le : d ≤ later) :
    check_6713cf1183f8_60 later := reached_later h le
example : ¬ check_6713cf1183f8_60 20180831 ∧ check_6713cf1183f8_60 20180901 := by
  unfold check_6713cf1183f8_60 reached
  decide

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第四十六条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95c5d8b0a110_46 := reached 20210701
theorem rule_95c5d8b0a110_46 (d : Nat) (h : check_95c5d8b0a110_46 d) (later : Nat) (le : d ≤ later) :
    check_95c5d8b0a110_46 later := reached_later h le
example : ¬ check_95c5d8b0a110_46 20210630 ∧ check_95c5d8b0a110_46 20210701 := by
  unfold check_95c5d8b0a110_46 reached
  decide

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第五十二条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_24d951f38b16_52 := reached 20131001
theorem rule_24d951f38b16_52 (d : Nat) (h : check_24d951f38b16_52 d) (later : Nat) (le : d ≤ later) :
    check_24d951f38b16_52 later := reached_later h le
example : ¬ check_24d951f38b16_52 20130930 ∧ check_24d951f38b16_52 20131001 := by
  unfold check_24d951f38b16_52 reached
  decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第七十七条（节选）　本条例自2019年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3b6f3942ad4_77 := reached 20190501
theorem rule_e3b6f3942ad4_77 (d : Nat) (h : check_e3b6f3942ad4_77 d) (later : Nat) (le : d ≤ later) :
    check_e3b6f3942ad4_77 later := reached_later h le
example : ¬ check_e3b6f3942ad4_77 20190430 ∧ check_e3b6f3942ad4_77 20190501 := by
  unfold check_e3b6f3942ad4_77 reached
  decide

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第三十八条（节选）　本条例自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_54df3155a453_38 := reached 20151201
theorem rule_54df3155a453_38 (d : Nat) (h : check_54df3155a453_38 d) (later : Nat) (le : d ≤ later) :
    check_54df3155a453_38 later := reached_later h le
example : ¬ check_54df3155a453_38 20151130 ∧ check_54df3155a453_38 20151201 := by
  unfold check_54df3155a453_38 reached
  decide

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第五十条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_263f170233a2_50 := reached 20160901
theorem rule_263f170233a2_50 (d : Nat) (h : check_263f170233a2_50 d) (later : Nat) (le : d ≤ later) :
    check_263f170233a2_50 later := reached_later h le
example : ¬ check_263f170233a2_50 20160831 ∧ check_263f170233a2_50 20160901 := by
  unfold check_263f170233a2_50 reached
  decide

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第五十六条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_44474dc3f795_56 := reached 20230101
theorem rule_44474dc3f795_56 (d : Nat) (h : check_44474dc3f795_56 d) (later : Nat) (le : d ≤ later) :
    check_44474dc3f795_56 later := reached_later h le
example : ¬ check_44474dc3f795_56 20221231 ∧ check_44474dc3f795_56 20230101 := by
  unfold check_44474dc3f795_56 reached
  decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第六十一条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0bd80b8b2bd0_61 := reached 20191101
theorem rule_0bd80b8b2bd0_61 (d : Nat) (h : check_0bd80b8b2bd0_61 d) (later : Nat) (le : d ≤ later) :
    check_0bd80b8b2bd0_61 later := reached_later h le
example : ¬ check_0bd80b8b2bd0_61 20191031 ∧ check_0bd80b8b2bd0_61 20191101 := by
  unfold check_0bd80b8b2bd0_61 reached
  decide

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第二十九条（节选）　本条例自2000年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a06e3ccb353_29 := reached 20000101
theorem rule_4a06e3ccb353_29 (d : Nat) (h : check_4a06e3ccb353_29 d) (later : Nat) (le : d ≤ later) :
    check_4a06e3ccb353_29 later := reached_later h le
example : ¬ check_4a06e3ccb353_29 19991231 ∧ check_4a06e3ccb353_29 20000101 := by
  unfold check_4a06e3ccb353_29 reached
  decide

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第四十四条（节选）　本条例自2022年4月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3cadbf8f573a_44 := reached 20220405
theorem rule_3cadbf8f573a_44 (d : Nat) (h : check_3cadbf8f573a_44 d) (later : Nat) (le : d ≤ later) :
    check_3cadbf8f573a_44 later := reached_later h le
example : ¬ check_3cadbf8f573a_44 20220404 ∧ check_3cadbf8f573a_44 20220405 := by
  unfold check_3cadbf8f573a_44 reached
  decide

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第三十三条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d17ffa001aa2_33 := reached 20170301
theorem rule_d17ffa001aa2_33 (d : Nat) (h : check_d17ffa001aa2_33 d) (later : Nat) (le : d ≤ later) :
    check_d17ffa001aa2_33 later := reached_later h le
example : ¬ check_d17ffa001aa2_33 20170228 ∧ check_d17ffa001aa2_33 20170301 := by
  unfold check_d17ffa001aa2_33 reached
  decide

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第三十条（节选）　本条例自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_05ec6cf29c2d_30 := reached 20040701
theorem rule_05ec6cf29c2d_30 (d : Nat) (h : check_05ec6cf29c2d_30 d) (later : Nat) (le : d ≤ later) :
    check_05ec6cf29c2d_30 later := reached_later h le
example : ¬ check_05ec6cf29c2d_30 20040630 ∧ check_05ec6cf29c2d_30 20040701 := by
  unfold check_05ec6cf29c2d_30 reached
  decide

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第四十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d2c817345546_45 (published day : Nat) := reached published day
theorem rule_d2c817345546_45 (published d later : Nat) (h : check_d2c817345546_45 published d) (le : d ≤ later) :
    check_d2c817345546_45 published later := reached_later h le
example : ¬ check_d2c817345546_45 20240229 20240228 := by
  unfold check_d2c817345546_45 reached
  decide
example : check_d2c817345546_45 20240229 20240229 ∧ check_d2c817345546_45 20240229 20240301 := by
  unfold check_d2c817345546_45 reached
  decide

end LocalLaw.Supplement
