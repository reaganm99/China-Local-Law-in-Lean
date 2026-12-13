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

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第五十七条（节选）　本条例自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5d37619ae8b_57 := reached 20191201
theorem rule_f5d37619ae8b_57 (d : Nat) (h : check_f5d37619ae8b_57 d) (later : Nat) (le : d ≤ later) :
    check_f5d37619ae8b_57 later := reached_later h le
example : ¬ check_f5d37619ae8b_57 20191130 ∧ check_f5d37619ae8b_57 20191201 := by
  unfold check_f5d37619ae8b_57 reached
  decide

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第二十三条（节选）　本条例自2010年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8070c128766c_23 := reached 20100201
theorem rule_8070c128766c_23 (d : Nat) (h : check_8070c128766c_23 d) (later : Nat) (le : d ≤ later) :
    check_8070c128766c_23 later := reached_later h le
example : ¬ check_8070c128766c_23 20100131 ∧ check_8070c128766c_23 20100201 := by
  unfold check_8070c128766c_23 reached
  decide

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第二十六条（节选）　本条例自2019年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72351ed1f65a_26 := reached 20191101
theorem rule_72351ed1f65a_26 (d : Nat) (h : check_72351ed1f65a_26 d) (later : Nat) (le : d ≤ later) :
    check_72351ed1f65a_26 later := reached_later h le
example : ¬ check_72351ed1f65a_26 20191031 ∧ check_72351ed1f65a_26 20191101 := by
  unfold check_72351ed1f65a_26 reached
  decide

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第三十九条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53686dbd0bf8_39 := reached 20200101
theorem rule_53686dbd0bf8_39 (d : Nat) (h : check_53686dbd0bf8_39 d) (later : Nat) (le : d ≤ later) :
    check_53686dbd0bf8_39 later := reached_later h le
example : ¬ check_53686dbd0bf8_39 20191231 ∧ check_53686dbd0bf8_39 20200101 := by
  unfold check_53686dbd0bf8_39 reached
  decide

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第三十七条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7472505594c4_37 := reached 20220701
theorem rule_7472505594c4_37 (d : Nat) (h : check_7472505594c4_37 d) (later : Nat) (le : d ≤ later) :
    check_7472505594c4_37 later := reached_later h le
example : ¬ check_7472505594c4_37 20220630 ∧ check_7472505594c4_37 20220701 := by
  unfold check_7472505594c4_37 reached
  decide

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第四十四条（节选）　本办法自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9fc243516b90_44 := reached 20020101
theorem rule_9fc243516b90_44 (d : Nat) (h : check_9fc243516b90_44 d) (later : Nat) (le : d ≤ later) :
    check_9fc243516b90_44 later := reached_later h le
example : ¬ check_9fc243516b90_44 20011231 ∧ check_9fc243516b90_44 20020101 := by
  unfold check_9fc243516b90_44 reached
  decide

/- 《内蒙古自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
原文节选
第十九条（节选）　本办法自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_353ec9772371_19 := reached 20030101
theorem rule_353ec9772371_19 (d : Nat) (h : check_353ec9772371_19 d) (later : Nat) (le : d ≤ later) :
    check_353ec9772371_19 later := reached_later h le
example : ¬ check_353ec9772371_19 20021231 ∧ check_353ec9772371_19 20030101 := by
  unfold check_353ec9772371_19 reached
  decide

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第三十九条（节选）　本办法自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e1a6b7767d7_39 := reached 20040701
theorem rule_6e1a6b7767d7_39 (d : Nat) (h : check_6e1a6b7767d7_39 d) (later : Nat) (le : d ≤ later) :
    check_6e1a6b7767d7_39 later := reached_later h le
example : ¬ check_6e1a6b7767d7_39 20040630 ∧ check_6e1a6b7767d7_39 20040701 := by
  unfold check_6e1a6b7767d7_39 reached
  decide

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第八十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da16ed88b4cb_87 (published day : Nat) := reached published day
theorem rule_da16ed88b4cb_87 (published d later : Nat) (h : check_da16ed88b4cb_87 published d) (le : d ≤ later) :
    check_da16ed88b4cb_87 published later := reached_later h le
example : ¬ check_da16ed88b4cb_87 20240229 20240228 := by
  unfold check_da16ed88b4cb_87 reached
  decide
example : check_da16ed88b4cb_87 20240229 20240229 ∧ check_da16ed88b4cb_87 20240229 20240301 := by
  unfold check_da16ed88b4cb_87 reached
  decide

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第三十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_297a9f0ac344_38 (published day : Nat) := reached published day
theorem rule_297a9f0ac344_38 (published d later : Nat) (h : check_297a9f0ac344_38 published d) (le : d ≤ later) :
    check_297a9f0ac344_38 published later := reached_later h le
example : ¬ check_297a9f0ac344_38 20240229 20240228 := by
  unfold check_297a9f0ac344_38 reached
  decide
example : check_297a9f0ac344_38 20240229 20240229 ∧ check_297a9f0ac344_38 20240229 20240301 := by
  unfold check_297a9f0ac344_38 reached
  decide

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第五十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3f6593e7d9cb_53 (published day : Nat) := reached published day
theorem rule_3f6593e7d9cb_53 (published d later : Nat) (h : check_3f6593e7d9cb_53 published d) (le : d ≤ later) :
    check_3f6593e7d9cb_53 published later := reached_later h le
example : ¬ check_3f6593e7d9cb_53 20240229 20240228 := by
  unfold check_3f6593e7d9cb_53 reached
  decide
example : check_3f6593e7d9cb_53 20240229 20240229 ∧ check_3f6593e7d9cb_53 20240229 20240301 := by
  unfold check_3f6593e7d9cb_53 reached
  decide

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_74bbc57e69f8_23 (published day : Nat) := reached published day
theorem rule_74bbc57e69f8_23 (published d later : Nat) (h : check_74bbc57e69f8_23 published d) (le : d ≤ later) :
    check_74bbc57e69f8_23 published later := reached_later h le
example : ¬ check_74bbc57e69f8_23 20240229 20240228 := by
  unfold check_74bbc57e69f8_23 reached
  decide
example : check_74bbc57e69f8_23 20240229 20240229 ∧ check_74bbc57e69f8_23 20240229 20240301 := by
  unfold check_74bbc57e69f8_23 reached
  decide

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第二十二条（节选）　本规定自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6adf3da2e57b_22 := reached 20030101
theorem rule_6adf3da2e57b_22 (d : Nat) (h : check_6adf3da2e57b_22 d) (later : Nat) (le : d ≤ later) :
    check_6adf3da2e57b_22 later := reached_later h le
example : ¬ check_6adf3da2e57b_22 20021231 ∧ check_6adf3da2e57b_22 20030101 := by
  unfold check_6adf3da2e57b_22 reached
  decide

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第四十三条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b034799a37f9_43 (published day : Nat) := reached published day
theorem rule_b034799a37f9_43 (published d later : Nat) (h : check_b034799a37f9_43 published d) (le : d ≤ later) :
    check_b034799a37f9_43 published later := reached_later h le
example : ¬ check_b034799a37f9_43 20240229 20240228 := by
  unfold check_b034799a37f9_43 reached
  decide
example : check_b034799a37f9_43 20240229 20240229 ∧ check_b034799a37f9_43 20240229 20240301 := by
  unfold check_b034799a37f9_43 reached
  decide

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第二十条（节选）　本规定自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84ac6b8d23b8_20 := reached 20140901
theorem rule_84ac6b8d23b8_20 (d : Nat) (h : check_84ac6b8d23b8_20 d) (later : Nat) (le : d ≤ later) :
    check_84ac6b8d23b8_20 later := reached_later h le
example : ¬ check_84ac6b8d23b8_20 20140831 ∧ check_84ac6b8d23b8_20 20140901 := by
  unfold check_84ac6b8d23b8_20 reached
  decide

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第七十九条（节选）　本规则自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3c0ede61e6b_79 := reached 20220301
theorem rule_f3c0ede61e6b_79 (d : Nat) (h : check_f3c0ede61e6b_79 d) (later : Nat) (le : d ≤ later) :
    check_f3c0ede61e6b_79 later := reached_later h le
example : ¬ check_f3c0ede61e6b_79 20220228 ∧ check_f3c0ede61e6b_79 20220301 := by
  unfold check_f3c0ede61e6b_79 reached
  decide

/- 《内蒙古自治区价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115
原文节选
第十八条（节选）　本条例自2015年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b691a735d832_18 := reached 20150701
theorem rule_b691a735d832_18 (d : Nat) (h : check_b691a735d832_18 d) (later : Nat) (le : d ≤ later) :
    check_b691a735d832_18 later := reached_later h le
example : ¬ check_b691a735d832_18 20150630 ∧ check_b691a735d832_18 20150701 := by
  unfold check_b691a735d832_18 reached
  decide

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第五十条（节选）　本条例自2018年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f2e590ff8ada_50 := reached 20180601
theorem rule_f2e590ff8ada_50 (d : Nat) (h : check_f2e590ff8ada_50 d) (later : Nat) (le : d ≤ later) :
    check_f2e590ff8ada_50 later := reached_later h le
example : ¬ check_f2e590ff8ada_50 20180531 ∧ check_f2e590ff8ada_50 20180601 := by
  unfold check_f2e590ff8ada_50 reached
  decide

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第四十三条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a1dbb6d9782_43 := reached 20121001
theorem rule_4a1dbb6d9782_43 (d : Nat) (h : check_4a1dbb6d9782_43 d) (later : Nat) (le : d ≤ later) :
    check_4a1dbb6d9782_43 later := reached_later h le
example : ¬ check_4a1dbb6d9782_43 20120930 ∧ check_4a1dbb6d9782_43 20121001 := by
  unfold check_4a1dbb6d9782_43 reached
  decide

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第三十一条（节选）　本条例自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_29dc5e47fe27_31 := reached 20260501
theorem rule_29dc5e47fe27_31 (d : Nat) (h : check_29dc5e47fe27_31 d) (later : Nat) (le : d ≤ later) :
    check_29dc5e47fe27_31 later := reached_later h le
example : ¬ check_29dc5e47fe27_31 20260430 ∧ check_29dc5e47fe27_31 20260501 := by
  unfold check_29dc5e47fe27_31 reached
  decide

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_71cb23cbecdd_38 (published day : Nat) := reached published day
theorem rule_71cb23cbecdd_38 (published d later : Nat) (h : check_71cb23cbecdd_38 published d) (le : d ≤ later) :
    check_71cb23cbecdd_38 published later := reached_later h le
example : ¬ check_71cb23cbecdd_38 20240229 20240228 := by
  unfold check_71cb23cbecdd_38 reached
  decide
example : check_71cb23cbecdd_38 20240229 20240229 ∧ check_71cb23cbecdd_38 20240229 20240301 := by
  unfold check_71cb23cbecdd_38 reached
  decide

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文节选
第十九条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89fee36667d9_19 := reached 20111001
theorem rule_89fee36667d9_19 (d : Nat) (h : check_89fee36667d9_19 d) (later : Nat) (le : d ≤ later) :
    check_89fee36667d9_19 later := reached_later h le
example : ¬ check_89fee36667d9_19 20110930 ∧ check_89fee36667d9_19 20111001 := by
  unfold check_89fee36667d9_19 reached
  decide

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第七十条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_097263a8fa0a_70 := reached 20210501
theorem rule_097263a8fa0a_70 (d : Nat) (h : check_097263a8fa0a_70 d) (later : Nat) (le : d ≤ later) :
    check_097263a8fa0a_70 later := reached_later h le
example : ¬ check_097263a8fa0a_70 20210430 ∧ check_097263a8fa0a_70 20210501 := by
  unfold check_097263a8fa0a_70 reached
  decide

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第四十四条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f430d07044b0_44 := reached 20190301
theorem rule_f430d07044b0_44 (d : Nat) (h : check_f430d07044b0_44 d) (later : Nat) (le : d ≤ later) :
    check_f430d07044b0_44 later := reached_later h le
example : ¬ check_f430d07044b0_44 20190228 ∧ check_f430d07044b0_44 20190301 := by
  unfold check_f430d07044b0_44 reached
  decide

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第三十七条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_853764cc5acd_37 := reached 20160701
theorem rule_853764cc5acd_37 (d : Nat) (h : check_853764cc5acd_37 d) (later : Nat) (le : d ≤ later) :
    check_853764cc5acd_37 later := reached_later h le
example : ¬ check_853764cc5acd_37 20160630 ∧ check_853764cc5acd_37 20160701 := by
  unfold check_853764cc5acd_37 reached
  decide

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第四十三条（节选）　本条例自2021年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3c87271b1e8_43 := reached 20210601
theorem rule_d3c87271b1e8_43 (d : Nat) (h : check_d3c87271b1e8_43 d) (later : Nat) (le : d ≤ later) :
    check_d3c87271b1e8_43 later := reached_later h le
example : ¬ check_d3c87271b1e8_43 20210531 ∧ check_d3c87271b1e8_43 20210601 := by
  unfold check_d3c87271b1e8_43 reached
  decide

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第二十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f58708f0fc6f_21 (published day : Nat) := reached published day
theorem rule_f58708f0fc6f_21 (published d later : Nat) (h : check_f58708f0fc6f_21 published d) (le : d ≤ later) :
    check_f58708f0fc6f_21 published later := reached_later h le
example : ¬ check_f58708f0fc6f_21 20240229 20240228 := by
  unfold check_f58708f0fc6f_21 reached
  decide
example : check_f58708f0fc6f_21 20240229 20240229 ∧ check_f58708f0fc6f_21 20240229 20240301 := by
  unfold check_f58708f0fc6f_21 reached
  decide

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文节选
第二十二条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_71d722be9832_22 := reached 20070101
theorem rule_71d722be9832_22 (d : Nat) (h : check_71d722be9832_22 d) (later : Nat) (le : d ≤ later) :
    check_71d722be9832_22 later := reached_later h le
example : ¬ check_71d722be9832_22 20061231 ∧ check_71d722be9832_22 20070101 := by
  unfold check_71d722be9832_22 reached
  decide

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第三十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72f411ea4910_30 (published day : Nat) := reached published day
theorem rule_72f411ea4910_30 (published d later : Nat) (h : check_72f411ea4910_30 published d) (le : d ≤ later) :
    check_72f411ea4910_30 published later := reached_later h le
example : ¬ check_72f411ea4910_30 20240229 20240228 := by
  unfold check_72f411ea4910_30 reached
  decide
example : check_72f411ea4910_30 20240229 20240229 ∧ check_72f411ea4910_30 20240229 20240301 := by
  unfold check_72f411ea4910_30 reached
  decide

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第五十四条（节选）　本条例自2018年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1c634755d37_54 := reached 20181201
theorem rule_a1c634755d37_54 (d : Nat) (h : check_a1c634755d37_54 d) (later : Nat) (le : d ≤ later) :
    check_a1c634755d37_54 later := reached_later h le
example : ¬ check_a1c634755d37_54 20181130 ∧ check_a1c634755d37_54 20181201 := by
  unfold check_a1c634755d37_54 reached
  decide

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第四十七条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4efbf2d4673e_47 := reached 20090101
theorem rule_4efbf2d4673e_47 (d : Nat) (h : check_4efbf2d4673e_47 d) (later : Nat) (le : d ≤ later) :
    check_4efbf2d4673e_47 later := reached_later h le
example : ¬ check_4efbf2d4673e_47 20081231 ∧ check_4efbf2d4673e_47 20090101 := by
  unfold check_4efbf2d4673e_47 reached
  decide

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第八十条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_91f81fe3da07_80 := reached 20220101
theorem rule_91f81fe3da07_80 (d : Nat) (h : check_91f81fe3da07_80 d) (later : Nat) (le : d ≤ later) :
    check_91f81fe3da07_80 later := reached_later h le
example : ¬ check_91f81fe3da07_80 20211231 ∧ check_91f81fe3da07_80 20220101 := by
  unfold check_91f81fe3da07_80 reached
  decide

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第三十六条（节选）　本条例自2002年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39abc3102604_36 := reached 20020501
theorem rule_39abc3102604_36 (d : Nat) (h : check_39abc3102604_36 d) (later : Nat) (le : d ≤ later) :
    check_39abc3102604_36 later := reached_later h le
example : ¬ check_39abc3102604_36 20020430 ∧ check_39abc3102604_36 20020501 := by
  unfold check_39abc3102604_36 reached
  decide

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第四十六条（节选）　本条例自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5708e579131_46 := reached 20190701
theorem rule_f5708e579131_46 (d : Nat) (h : check_f5708e579131_46 d) (later : Nat) (le : d ≤ later) :
    check_f5708e579131_46 later := reached_later h le
example : ¬ check_f5708e579131_46 20190630 ∧ check_f5708e579131_46 20190701 := by
  unfold check_f5708e579131_46 reached
  decide

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第六十一条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96b796410faf_61 := reached 20210101
theorem rule_96b796410faf_61 (d : Nat) (h : check_96b796410faf_61 d) (later : Nat) (le : d ≤ later) :
    check_96b796410faf_61 later := reached_later h le
example : ¬ check_96b796410faf_61 20201231 ∧ check_96b796410faf_61 20210101 := by
  unfold check_96b796410faf_61 reached
  decide

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第三十三条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0448ab8b6778_33 := reached 20110101
theorem rule_0448ab8b6778_33 (d : Nat) (h : check_0448ab8b6778_33 d) (later : Nat) (le : d ≤ later) :
    check_0448ab8b6778_33 later := reached_later h le
example : ¬ check_0448ab8b6778_33 20101231 ∧ check_0448ab8b6778_33 20110101 := by
  unfold check_0448ab8b6778_33 reached
  decide

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第五十二条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f030eb92fbd2_52 := reached 20070101
theorem rule_f030eb92fbd2_52 (d : Nat) (h : check_f030eb92fbd2_52 d) (later : Nat) (le : d ≤ later) :
    check_f030eb92fbd2_52 later := reached_later h le
example : ¬ check_f030eb92fbd2_52 20061231 ∧ check_f030eb92fbd2_52 20070101 := by
  unfold check_f030eb92fbd2_52 reached
  decide

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第三十条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d63519564a1_30 := reached 20231101
theorem rule_9d63519564a1_30 (d : Nat) (h : check_9d63519564a1_30 d) (later : Nat) (le : d ≤ later) :
    check_9d63519564a1_30 later := reached_later h le
example : ¬ check_9d63519564a1_30 20231031 ∧ check_9d63519564a1_30 20231101 := by
  unfold check_9d63519564a1_30 reached
  decide

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第三十条（节选）　本条例自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84d842b52e57_30 := reached 20100501
theorem rule_84d842b52e57_30 (d : Nat) (h : check_84d842b52e57_30 d) (later : Nat) (le : d ≤ later) :
    check_84d842b52e57_30 later := reached_later h le
example : ¬ check_84d842b52e57_30 20100430 ∧ check_84d842b52e57_30 20100501 := by
  unfold check_84d842b52e57_30 reached
  decide

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第二十八条（节选）　本规定自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c0ce60d7837_28 := reached 20091001
theorem rule_1c0ce60d7837_28 (d : Nat) (h : check_1c0ce60d7837_28 d) (later : Nat) (le : d ≤ later) :
    check_1c0ce60d7837_28 later := reached_later h le
example : ¬ check_1c0ce60d7837_28 20090930 ∧ check_1c0ce60d7837_28 20091001 := by
  unfold check_1c0ce60d7837_28 reached
  decide

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第五十九条（节选）　本细则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7af522fa468a_59 (published day : Nat) := reached published day
theorem rule_7af522fa468a_59 (published d later : Nat) (h : check_7af522fa468a_59 published d) (le : d ≤ later) :
    check_7af522fa468a_59 published later := reached_later h le
example : ¬ check_7af522fa468a_59 20240229 20240228 := by
  unfold check_7af522fa468a_59 reached
  decide
example : check_7af522fa468a_59 20240229 20240229 ∧ check_7af522fa468a_59 20240229 20240301 := by
  unfold check_7af522fa468a_59 reached
  decide

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第三十八条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67ce7b90eb86_38 := reached 20161001
theorem rule_67ce7b90eb86_38 (d : Nat) (h : check_67ce7b90eb86_38 d) (later : Nat) (le : d ≤ later) :
    check_67ce7b90eb86_38 later := reached_later h le
example : ¬ check_67ce7b90eb86_38 20160930 ∧ check_67ce7b90eb86_38 20161001 := by
  unfold check_67ce7b90eb86_38 reached
  decide

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第四十五条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66d365ca3cf3_45 := reached 20260101
theorem rule_66d365ca3cf3_45 (d : Nat) (h : check_66d365ca3cf3_45 d) (later : Nat) (le : d ≤ later) :
    check_66d365ca3cf3_45 later := reached_later h le
example : ¬ check_66d365ca3cf3_45 20251231 ∧ check_66d365ca3cf3_45 20260101 := by
  unfold check_66d365ca3cf3_45 reached
  decide

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第五十三条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36263f3e8730_53 := reached 20230101
theorem rule_36263f3e8730_53 (d : Nat) (h : check_36263f3e8730_53 d) (later : Nat) (le : d ≤ later) :
    check_36263f3e8730_53 later := reached_later h le
example : ¬ check_36263f3e8730_53 20221231 ∧ check_36263f3e8730_53 20230101 := by
  unfold check_36263f3e8730_53 reached
  decide

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第四十七条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ffa789dfe62e_47 := reached 20160301
theorem rule_ffa789dfe62e_47 (d : Nat) (h : check_ffa789dfe62e_47 d) (later : Nat) (le : d ≤ later) :
    check_ffa789dfe62e_47 later := reached_later h le
example : ¬ check_ffa789dfe62e_47 20160229 ∧ check_ffa789dfe62e_47 20160301 := by
  unfold check_ffa789dfe62e_47 reached
  decide

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第四十二条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e57b1f6a8cd_42 := reached 20210101
theorem rule_9e57b1f6a8cd_42 (d : Nat) (h : check_9e57b1f6a8cd_42 d) (later : Nat) (le : d ≤ later) :
    check_9e57b1f6a8cd_42 later := reached_later h le
example : ¬ check_9e57b1f6a8cd_42 20201231 ∧ check_9e57b1f6a8cd_42 20210101 := by
  unfold check_9e57b1f6a8cd_42 reached
  decide

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第三十八条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68fb8c479f28_38 := reached 20220101
theorem rule_68fb8c479f28_38 (d : Nat) (h : check_68fb8c479f28_38 d) (later : Nat) (le : d ≤ later) :
    check_68fb8c479f28_38 later := reached_later h le
example : ¬ check_68fb8c479f28_38 20211231 ∧ check_68fb8c479f28_38 20220101 := by
  unfold check_68fb8c479f28_38 reached
  decide

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第二十五条（节选）　本条例自2001年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d67b3554f5c8_25 := reached 20010901
theorem rule_d67b3554f5c8_25 (d : Nat) (h : check_d67b3554f5c8_25 d) (later : Nat) (le : d ≤ later) :
    check_d67b3554f5c8_25 later := reached_later h le
example : ¬ check_d67b3554f5c8_25 20010831 ∧ check_d67b3554f5c8_25 20010901 := by
  unfold check_d67b3554f5c8_25 reached
  decide

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第五十三条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a9879d8c88d0_53 := reached 20201201
theorem rule_a9879d8c88d0_53 (d : Nat) (h : check_a9879d8c88d0_53 d) (later : Nat) (le : d ≤ later) :
    check_a9879d8c88d0_53 later := reached_later h le
example : ¬ check_a9879d8c88d0_53 20201130 ∧ check_a9879d8c88d0_53 20201201 := by
  unfold check_a9879d8c88d0_53 reached
  decide

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第五十二条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e14b1fca1121_52 := reached 20220101
theorem rule_e14b1fca1121_52 (d : Nat) (h : check_e14b1fca1121_52 d) (later : Nat) (le : d ≤ later) :
    check_e14b1fca1121_52 later := reached_later h le
example : ¬ check_e14b1fca1121_52 20211231 ∧ check_e14b1fca1121_52 20220101 := by
  unfold check_e14b1fca1121_52 reached
  decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第六十五条（节选）　本条例自2013年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb61adabdd67_65 := reached 20130701
theorem rule_cb61adabdd67_65 (d : Nat) (h : check_cb61adabdd67_65 d) (later : Nat) (le : d ≤ later) :
    check_cb61adabdd67_65 later := reached_later h le
example : ¬ check_cb61adabdd67_65 20130630 ∧ check_cb61adabdd67_65 20130701 := by
  unfold check_cb61adabdd67_65 reached
  decide

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第四十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7887108c40f_40 (published day : Nat) := reached published day
theorem rule_d7887108c40f_40 (published d later : Nat) (h : check_d7887108c40f_40 published d) (le : d ≤ later) :
    check_d7887108c40f_40 published later := reached_later h le
example : ¬ check_d7887108c40f_40 20240229 20240228 := by
  unfold check_d7887108c40f_40 reached
  decide
example : check_d7887108c40f_40 20240229 20240229 ∧ check_d7887108c40f_40 20240229 20240301 := by
  unfold check_d7887108c40f_40 reached
  decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第五十九条（节选）　本条例自2022年10月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf8296c44935_59 := reached 20221015
theorem rule_bf8296c44935_59 (d : Nat) (h : check_bf8296c44935_59 d) (later : Nat) (le : d ≤ later) :
    check_bf8296c44935_59 later := reached_later h le
example : ¬ check_bf8296c44935_59 20221014 ∧ check_bf8296c44935_59 20221015 := by
  unfold check_bf8296c44935_59 reached
  decide

/- 《内蒙古自治区基层综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3
原文节选
第二十一条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_498c1b783817_21 := reached 20201001
theorem rule_498c1b783817_21 (d : Nat) (h : check_498c1b783817_21 d) (later : Nat) (le : d ≤ later) :
    check_498c1b783817_21 later := reached_later h le
example : ¬ check_498c1b783817_21 20200930 ∧ check_498c1b783817_21 20201001 := by
  unfold check_498c1b783817_21 reached
  decide

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第六十七条（节选）　本条例自2019年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4b55fb3a4a9_67 := reached 20190301
theorem rule_d4b55fb3a4a9_67 (d : Nat) (h : check_d4b55fb3a4a9_67 d) (later : Nat) (le : d ≤ later) :
    check_d4b55fb3a4a9_67 later := reached_later h le
example : ¬ check_d4b55fb3a4a9_67 20190228 ∧ check_d4b55fb3a4a9_67 20190301 := by
  unfold check_d4b55fb3a4a9_67 reached
  decide

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第三十三条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f312c8f03281_33 := reached 20131201
theorem rule_f312c8f03281_33 (d : Nat) (h : check_f312c8f03281_33 d) (later : Nat) (le : d ≤ later) :
    check_f312c8f03281_33 later := reached_later h le
example : ¬ check_f312c8f03281_33 20131130 ∧ check_f312c8f03281_33 20131201 := by
  unfold check_f312c8f03281_33 reached
  decide

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第六十八条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fafc701849f9_68 := reached 20170701
theorem rule_fafc701849f9_68 (d : Nat) (h : check_fafc701849f9_68 d) (later : Nat) (le : d ≤ later) :
    check_fafc701849f9_68 later := reached_later h le
example : ¬ check_fafc701849f9_68 20170630 ∧ check_fafc701849f9_68 20170701 := by
  unfold check_fafc701849f9_68 reached
  decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第六十八条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e018201071f_68 := reached 20200101
theorem rule_2e018201071f_68 (d : Nat) (h : check_2e018201071f_68 d) (later : Nat) (le : d ≤ later) :
    check_2e018201071f_68 later := reached_later h le
example : ¬ check_2e018201071f_68 20191231 ∧ check_2e018201071f_68 20200101 := by
  unfold check_2e018201071f_68 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第四十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ea174deb3c7_42 (published day : Nat) := reached published day
theorem rule_1ea174deb3c7_42 (published d later : Nat) (h : check_1ea174deb3c7_42 published d) (le : d ≤ later) :
    check_1ea174deb3c7_42 published later := reached_later h le
example : ¬ check_1ea174deb3c7_42 20240229 20240228 := by
  unfold check_1ea174deb3c7_42 reached
  decide
example : check_1ea174deb3c7_42 20240229 20240229 ∧ check_1ea174deb3c7_42 20240229 20240301 := by
  unfold check_1ea174deb3c7_42 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第六十八条（节选）　本办法自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_527de15b9cc5_68 := reached 20121001
theorem rule_527de15b9cc5_68 (d : Nat) (h : check_527de15b9cc5_68 d) (later : Nat) (le : d ≤ later) :
    check_527de15b9cc5_68 later := reached_later h le
example : ¬ check_527de15b9cc5_68 20120930 ∧ check_527de15b9cc5_68 20121001 := by
  unfold check_527de15b9cc5_68 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第四十六条（节选）　本办法自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4e427d19eb2_46 := reached 20091001
theorem rule_b4e427d19eb2_46 (d : Nat) (h : check_b4e427d19eb2_46 d) (later : Nat) (le : d ≤ later) :
    check_b4e427d19eb2_46 later := reached_later h le
example : ¬ check_b4e427d19eb2_46 20090930 ∧ check_b4e427d19eb2_46 20091001 := by
  unfold check_b4e427d19eb2_46 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第二十八条（节选）　本办法自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b478eeaee30_28 := reached 20220101
theorem rule_8b478eeaee30_28 (d : Nat) (h : check_8b478eeaee30_28 d) (later : Nat) (le : d ≤ later) :
    check_8b478eeaee30_28 later := reached_later h le
example : ¬ check_8b478eeaee30_28 20211231 ∧ check_8b478eeaee30_28 20220101 := by
  unfold check_8b478eeaee30_28 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第七十五条（节选）　本办法自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e04ed47fe64_75 := reached 20230301
theorem rule_6e04ed47fe64_75 (d : Nat) (h : check_6e04ed47fe64_75 d) (later : Nat) (le : d ≤ later) :
    check_6e04ed47fe64_75 later := reached_later h le
example : ¬ check_6e04ed47fe64_75 20230228 ∧ check_6e04ed47fe64_75 20230301 := by
  unfold check_6e04ed47fe64_75 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第二十三条（节选）　本办法自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a6b2de6fe3bb_23 := reached 20061201
theorem rule_a6b2de6fe3bb_23 (d : Nat) (h : check_a6b2de6fe3bb_23 d) (later : Nat) (le : d ≤ later) :
    check_a6b2de6fe3bb_23 later := reached_later h le
example : ¬ check_a6b2de6fe3bb_23 20061130 ∧ check_a6b2de6fe3bb_23 20061201 := by
  unfold check_a6b2de6fe3bb_23 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第二十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ffca3d5b83f3_26 (published day : Nat) := reached published day
theorem rule_ffca3d5b83f3_26 (published d later : Nat) (h : check_ffca3d5b83f3_26 published d) (le : d ≤ later) :
    check_ffca3d5b83f3_26 published later := reached_later h le
example : ¬ check_ffca3d5b83f3_26 20240229 20240228 := by
  unfold check_ffca3d5b83f3_26 reached
  decide
example : check_ffca3d5b83f3_26 20240229 20240229 ∧ check_ffca3d5b83f3_26 20240229 20240301 := by
  unfold check_ffca3d5b83f3_26 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第六十五条（节选）　本办法自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_701d4899eb57_65 := reached 20111001
theorem rule_701d4899eb57_65 (d : Nat) (h : check_701d4899eb57_65 d) (later : Nat) (le : d ≤ later) :
    check_701d4899eb57_65 later := reached_later h le
example : ¬ check_701d4899eb57_65 20110930 ∧ check_701d4899eb57_65 20111001 := by
  unfold check_701d4899eb57_65 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第三十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1465f11e94df_32 (published day : Nat) := reached published day
theorem rule_1465f11e94df_32 (published d later : Nat) (h : check_1465f11e94df_32 published d) (le : d ≤ later) :
    check_1465f11e94df_32 published later := reached_later h le
example : ¬ check_1465f11e94df_32 20240229 20240228 := by
  unfold check_1465f11e94df_32 reached
  decide
example : check_1465f11e94df_32 20240229 20240229 ∧ check_1465f11e94df_32 20240229 20240301 := by
  unfold check_1465f11e94df_32 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第四十条（节选）　本办法自2004年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f3810f119ebd_40 := reached 20040801
theorem rule_f3810f119ebd_40 (d : Nat) (h : check_f3810f119ebd_40 d) (later : Nat) (le : d ≤ later) :
    check_f3810f119ebd_40 later := reached_later h le
example : ¬ check_f3810f119ebd_40 20040731 ∧ check_f3810f119ebd_40 20040801 := by
  unfold check_f3810f119ebd_40 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第六十六条（节选）　本办法自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea70e8b522a3_66 := reached 20040701
theorem rule_ea70e8b522a3_66 (d : Nat) (h : check_ea70e8b522a3_66 d) (later : Nat) (le : d ≤ later) :
    check_ea70e8b522a3_66 later := reached_later h le
example : ¬ check_ea70e8b522a3_66 20040630 ∧ check_ea70e8b522a3_66 20040701 := by
  unfold check_ea70e8b522a3_66 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文节选
第二十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e00354ccbff2_21 (published day : Nat) := reached published day
theorem rule_e00354ccbff2_21 (published d later : Nat) (h : check_e00354ccbff2_21 published d) (le : d ≤ later) :
    check_e00354ccbff2_21 published later := reached_later h le
example : ¬ check_e00354ccbff2_21 20240229 20240228 := by
  unfold check_e00354ccbff2_21 reached
  decide
example : check_e00354ccbff2_21 20240229 20240229 ∧ check_e00354ccbff2_21 20240229 20240301 := by
  unfold check_e00354ccbff2_21 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第五十七条（节选）　本办法自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bba3928a378a_57 := reached 20121001
theorem rule_bba3928a378a_57 (d : Nat) (h : check_bba3928a378a_57 d) (later : Nat) (le : d ≤ later) :
    check_bba3928a378a_57 later := reached_later h le
example : ¬ check_bba3928a378a_57 20120930 ∧ check_bba3928a378a_57 20121001 := by
  unfold check_bba3928a378a_57 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第七十四条（节选）　本办法自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01492ff1935c_74 := reached 20140501
theorem rule_01492ff1935c_74 (d : Nat) (h : check_01492ff1935c_74 d) (later : Nat) (le : d ≤ later) :
    check_01492ff1935c_74 later := reached_later h le
example : ¬ check_01492ff1935c_74 20140430 ∧ check_01492ff1935c_74 20140501 := by
  unfold check_01492ff1935c_74 reached
  decide

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第二十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1c170cfee18_26 (published day : Nat) := reached published day
theorem rule_c1c170cfee18_26 (published d later : Nat) (h : check_c1c170cfee18_26 published d) (le : d ≤ later) :
    check_c1c170cfee18_26 published later := reached_later h le
example : ¬ check_c1c170cfee18_26 20240229 20240228 := by
  unfold check_c1c170cfee18_26 reached
  decide
example : check_c1c170cfee18_26 20240229 20240229 ∧ check_c1c170cfee18_26 20240229 20240301 := by
  unfold check_c1c170cfee18_26 reached
  decide

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第四十四条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2f69495977ac_44 := reached 20120101
theorem rule_2f69495977ac_44 (d : Nat) (h : check_2f69495977ac_44 d) (later : Nat) (le : d ≤ later) :
    check_2f69495977ac_44 later := reached_later h le
example : ¬ check_2f69495977ac_44 20111231 ∧ check_2f69495977ac_44 20120101 := by
  unfold check_2f69495977ac_44 reached
  decide

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第三十九条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2def0354ec73_39 := reached 20210501
theorem rule_2def0354ec73_39 (d : Nat) (h : check_2def0354ec73_39 d) (later : Nat) (le : d ≤ later) :
    check_2def0354ec73_39 later := reached_later h le
example : ¬ check_2def0354ec73_39 20210430 ∧ check_2def0354ec73_39 20210501 := by
  unfold check_2def0354ec73_39 reached
  decide

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第五十七条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14c79919037a_57 := reached 20221101
theorem rule_14c79919037a_57 (d : Nat) (h : check_14c79919037a_57 d) (later : Nat) (le : d ≤ later) :
    check_14c79919037a_57 later := reached_later h le
example : ¬ check_14c79919037a_57 20221031 ∧ check_14c79919037a_57 20221101 := by
  unfold check_14c79919037a_57 reached
  decide

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第一百一十一条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b3f9693070ff_111 := reached 20220101
theorem rule_b3f9693070ff_111 (d : Nat) (h : check_b3f9693070ff_111 d) (later : Nat) (le : d ≤ later) :
    check_b3f9693070ff_111 later := reached_later h le
example : ¬ check_b3f9693070ff_111 20211231 ∧ check_b3f9693070ff_111 20220101 := by
  unfold check_b3f9693070ff_111 reached
  decide

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第五十九条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65c2a0754ffb_59 := reached 20201201
theorem rule_65c2a0754ffb_59 (d : Nat) (h : check_65c2a0754ffb_59 d) (later : Nat) (le : d ≤ later) :
    check_65c2a0754ffb_59 later := reached_later h le
example : ¬ check_65c2a0754ffb_59 20201130 ∧ check_65c2a0754ffb_59 20201201 := by
  unfold check_65c2a0754ffb_59 reached
  decide

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第七十一条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a3696357db0_71 := reached 20171201
theorem rule_0a3696357db0_71 (d : Nat) (h : check_0a3696357db0_71 d) (later : Nat) (le : d ≤ later) :
    check_0a3696357db0_71 later := reached_later h le
example : ¬ check_0a3696357db0_71 20171130 ∧ check_0a3696357db0_71 20171201 := by
  unfold check_0a3696357db0_71 reached
  decide

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第五十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af4a7468d5b3_58 (published day : Nat) := reached published day
theorem rule_af4a7468d5b3_58 (published d later : Nat) (h : check_af4a7468d5b3_58 published d) (le : d ≤ later) :
    check_af4a7468d5b3_58 published later := reached_later h le
example : ¬ check_af4a7468d5b3_58 20240229 20240228 := by
  unfold check_af4a7468d5b3_58 reached
  decide
example : check_af4a7468d5b3_58 20240229 20240229 ∧ check_af4a7468d5b3_58 20240229 20240301 := by
  unfold check_af4a7468d5b3_58 reached
  decide

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第三十六条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_875b7914b391_36 (published day : Nat) := reached published day
theorem rule_875b7914b391_36 (published d later : Nat) (h : check_875b7914b391_36 published d) (le : d ≤ later) :
    check_875b7914b391_36 published later := reached_later h le
example : ¬ check_875b7914b391_36 20240229 20240228 := by
  unfold check_875b7914b391_36 reached
  decide
example : check_875b7914b391_36 20240229 20240229 ∧ check_875b7914b391_36 20240229 20240301 := by
  unfold check_875b7914b391_36 reached
  decide

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第五十五条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0bcb7d13d80_55 (published day : Nat) := reached published day
theorem rule_b0bcb7d13d80_55 (published d later : Nat) (h : check_b0bcb7d13d80_55 published d) (le : d ≤ later) :
    check_b0bcb7d13d80_55 published later := reached_later h le
example : ¬ check_b0bcb7d13d80_55 20240229 20240228 := by
  unfold check_b0bcb7d13d80_55 reached
  decide
example : check_b0bcb7d13d80_55 20240229 20240229 ∧ check_b0bcb7d13d80_55 20240229 20240301 := by
  unfold check_b0bcb7d13d80_55 reached
  decide

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第三十九条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d214ececace4_39 := reached 20110501
theorem rule_d214ececace4_39 (d : Nat) (h : check_d214ececace4_39 d) (later : Nat) (le : d ≤ later) :
    check_d214ececace4_39 later := reached_later h le
example : ¬ check_d214ececace4_39 20110430 ∧ check_d214ececace4_39 20110501 := by
  unfold check_d214ececace4_39 reached
  decide

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第三十四条（节选）　本条例自2002年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_740fc5c5dd7d_34 := reached 20021201
theorem rule_740fc5c5dd7d_34 (d : Nat) (h : check_740fc5c5dd7d_34 d) (later : Nat) (le : d ≤ later) :
    check_740fc5c5dd7d_34 later := reached_later h le
example : ¬ check_740fc5c5dd7d_34 20021130 ∧ check_740fc5c5dd7d_34 20021201 := by
  unfold check_740fc5c5dd7d_34 reached
  decide

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文节选
第二十三条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2593753e4812_23 (published day : Nat) := reached published day
theorem rule_2593753e4812_23 (published d later : Nat) (h : check_2593753e4812_23 published d) (le : d ≤ later) :
    check_2593753e4812_23 published later := reached_later h le
example : ¬ check_2593753e4812_23 20240229 20240228 := by
  unfold check_2593753e4812_23 reached
  decide
example : check_2593753e4812_23 20240229 20240229 ∧ check_2593753e4812_23 20240229 20240301 := by
  unfold check_2593753e4812_23 reached
  decide

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第三十七条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8d13eb8ca14_37 := reached 20220501
theorem rule_b8d13eb8ca14_37 (d : Nat) (h : check_b8d13eb8ca14_37 d) (later : Nat) (le : d ≤ later) :
    check_b8d13eb8ca14_37 later := reached_later h le
example : ¬ check_b8d13eb8ca14_37 20220430 ∧ check_b8d13eb8ca14_37 20220501 := by
  unfold check_b8d13eb8ca14_37 reached
  decide

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第五十八条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_83290b3f8b79_58 := reached 20230101
theorem rule_83290b3f8b79_58 (d : Nat) (h : check_83290b3f8b79_58 d) (later : Nat) (le : d ≤ later) :
    check_83290b3f8b79_58 later := reached_later h le
example : ¬ check_83290b3f8b79_58 20221231 ∧ check_83290b3f8b79_58 20230101 := by
  unfold check_83290b3f8b79_58 reached
  decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第六十一条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_462d6246078b_61 := reached 20161201
theorem rule_462d6246078b_61 (d : Nat) (h : check_462d6246078b_61 d) (later : Nat) (le : d ≤ later) :
    check_462d6246078b_61 later := reached_later h le
example : ¬ check_462d6246078b_61 20161130 ∧ check_462d6246078b_61 20161201 := by
  unfold check_462d6246078b_61 reached
  decide

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第六十三条（节选）　本条例自2019年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10b765ff0dd5_63 := reached 20190901
theorem rule_10b765ff0dd5_63 (d : Nat) (h : check_10b765ff0dd5_63 d) (later : Nat) (le : d ≤ later) :
    check_10b765ff0dd5_63 later := reached_later h le
example : ¬ check_10b765ff0dd5_63 20190831 ∧ check_10b765ff0dd5_63 20190901 := by
  unfold check_10b765ff0dd5_63 reached
  decide

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb56db333575_34 (published day : Nat) := reached published day
theorem rule_eb56db333575_34 (published d later : Nat) (h : check_eb56db333575_34 published d) (le : d ≤ later) :
    check_eb56db333575_34 published later := reached_later h le
example : ¬ check_eb56db333575_34 20240229 20240228 := by
  unfold check_eb56db333575_34 reached
  decide
example : check_eb56db333575_34 20240229 20240229 ∧ check_eb56db333575_34 20240229 20240301 := by
  unfold check_eb56db333575_34 reached
  decide

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第四十一条（节选）　本条例自2007年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4fe28eddcb00_41 := reached 20070701
theorem rule_4fe28eddcb00_41 (d : Nat) (h : check_4fe28eddcb00_41 d) (later : Nat) (le : d ≤ later) :
    check_4fe28eddcb00_41 later := reached_later h le
example : ¬ check_4fe28eddcb00_41 20070630 ∧ check_4fe28eddcb00_41 20070701 := by
  unfold check_4fe28eddcb00_41 reached
  decide

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文节选
第二十条（节选）　本办法自1995年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8611bd47808c_20 := reached 19950601
theorem rule_8611bd47808c_20 (d : Nat) (h : check_8611bd47808c_20 d) (later : Nat) (le : d ≤ later) :
    check_8611bd47808c_20 later := reached_later h le
example : ¬ check_8611bd47808c_20 19950531 ∧ check_8611bd47808c_20 19950601 := by
  unfold check_8611bd47808c_20 reached
  decide

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第五十六条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e405dbf05f4_56 := reached 20200101
theorem rule_1e405dbf05f4_56 (d : Nat) (h : check_1e405dbf05f4_56 d) (later : Nat) (le : d ≤ later) :
    check_1e405dbf05f4_56 later := reached_later h le
example : ¬ check_1e405dbf05f4_56 20191231 ∧ check_1e405dbf05f4_56 20200101 := by
  unfold check_1e405dbf05f4_56 reached
  decide

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第三十七条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e9a8bd937d9_37 := reached 20230101
theorem rule_9e9a8bd937d9_37 (d : Nat) (h : check_9e9a8bd937d9_37 d) (later : Nat) (le : d ≤ later) :
    check_9e9a8bd937d9_37 later := reached_later h le
example : ¬ check_9e9a8bd937d9_37 20221231 ∧ check_9e9a8bd937d9_37 20230101 := by
  unfold check_9e9a8bd937d9_37 reached
  decide

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第二十七条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b811b8fb2bad_27 := reached 20130101
theorem rule_b811b8fb2bad_27 (d : Nat) (h : check_b811b8fb2bad_27 d) (later : Nat) (le : d ≤ later) :
    check_b811b8fb2bad_27 later := reached_later h le
example : ¬ check_b811b8fb2bad_27 20121231 ∧ check_b811b8fb2bad_27 20130101 := by
  unfold check_b811b8fb2bad_27 reached
  decide

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第五十二条（节选）　本条例自2005年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b2772e0d3f8_52 := reached 20050901
theorem rule_4b2772e0d3f8_52 (d : Nat) (h : check_4b2772e0d3f8_52 d) (later : Nat) (le : d ≤ later) :
    check_4b2772e0d3f8_52 later := reached_later h le
example : ¬ check_4b2772e0d3f8_52 20050831 ∧ check_4b2772e0d3f8_52 20050901 := by
  unfold check_4b2772e0d3f8_52 reached
  decide

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第四十九条（节选）　本条例自2025年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a1bf5b9fc344_49 := reached 20250601
theorem rule_a1bf5b9fc344_49 (d : Nat) (h : check_a1bf5b9fc344_49 d) (later : Nat) (le : d ≤ later) :
    check_a1bf5b9fc344_49 later := reached_later h le
example : ¬ check_a1bf5b9fc344_49 20250531 ∧ check_a1bf5b9fc344_49 20250601 := by
  unfold check_a1bf5b9fc344_49 reached
  decide

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第五十条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_907ec407a9dd_50 := reached 20230101
theorem rule_907ec407a9dd_50 (d : Nat) (h : check_907ec407a9dd_50 d) (later : Nat) (le : d ≤ later) :
    check_907ec407a9dd_50 later := reached_later h le
example : ¬ check_907ec407a9dd_50 20221231 ∧ check_907ec407a9dd_50 20230101 := by
  unfold check_907ec407a9dd_50 reached
  decide

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第五十四条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef5ac17367ca_54 := reached 20220701
theorem rule_ef5ac17367ca_54 (d : Nat) (h : check_ef5ac17367ca_54 d) (later : Nat) (le : d ≤ later) :
    check_ef5ac17367ca_54 later := reached_later h le
example : ¬ check_ef5ac17367ca_54 20220630 ∧ check_ef5ac17367ca_54 20220701 := by
  unfold check_ef5ac17367ca_54 reached
  decide

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第八十一条（节选）　本条例自2018年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a4804a65aff_81 := reached 20180801
theorem rule_3a4804a65aff_81 (d : Nat) (h : check_3a4804a65aff_81 d) (later : Nat) (le : d ≤ later) :
    check_3a4804a65aff_81 later := reached_later h le
example : ¬ check_3a4804a65aff_81 20180731 ∧ check_3a4804a65aff_81 20180801 := by
  unfold check_3a4804a65aff_81 reached
  decide

end LocalLaw.Supplement
