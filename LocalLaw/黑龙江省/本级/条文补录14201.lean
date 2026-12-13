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

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第三十四条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5798946539f6_34 := reached 20040301
theorem rule_5798946539f6_34 (d : Nat) (h : check_5798946539f6_34 d) (later : Nat) (le : d ≤ later) :
    check_5798946539f6_34 later := reached_later h le
example : ¬ check_5798946539f6_34 20040229 ∧ check_5798946539f6_34 20040301 := by
  unfold check_5798946539f6_34 reached
  decide

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第三十八条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5e50f10c443_38 := reached 20160901
theorem rule_a5e50f10c443_38 (d : Nat) (h : check_a5e50f10c443_38 d) (later : Nat) (le : d ≤ later) :
    check_a5e50f10c443_38 later := reached_later h le
example : ¬ check_a5e50f10c443_38 20160831 ∧ check_a5e50f10c443_38 20160901 := by
  unfold check_a5e50f10c443_38 reached
  decide

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第四十一条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c8471662bcb3_41 := reached 20070101
theorem rule_c8471662bcb3_41 (d : Nat) (h : check_c8471662bcb3_41 d) (later : Nat) (le : d ≤ later) :
    check_c8471662bcb3_41 later := reached_later h le
example : ¬ check_c8471662bcb3_41 20061231 ∧ check_c8471662bcb3_41 20070101 := by
  unfold check_c8471662bcb3_41 reached
  decide

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第五十一条（节选）　本条例自2001年12月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5e72f3df432_51 := reached 20011201
theorem rule_d5e72f3df432_51 (d : Nat) (h : check_d5e72f3df432_51 d) (later : Nat) (le : d ≤ later) :
    check_d5e72f3df432_51 later := reached_later h le
example : ¬ check_d5e72f3df432_51 20011130 ∧ check_d5e72f3df432_51 20011201 := by
  unfold check_d5e72f3df432_51 reached
  decide

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第三十八条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0637f9d1bc83_38 := reached 20170301
theorem rule_0637f9d1bc83_38 (d : Nat) (h : check_0637f9d1bc83_38 d) (later : Nat) (le : d ≤ later) :
    check_0637f9d1bc83_38 later := reached_later h le
example : ¬ check_0637f9d1bc83_38 20170228 ∧ check_0637f9d1bc83_38 20170301 := by
  unfold check_0637f9d1bc83_38 reached
  decide

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第二十三条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ec88050963a_23 := reached 20140101
theorem rule_9ec88050963a_23 (d : Nat) (h : check_9ec88050963a_23 d) (later : Nat) (le : d ≤ later) :
    check_9ec88050963a_23 later := reached_later h le
example : ¬ check_9ec88050963a_23 20131231 ∧ check_9ec88050963a_23 20140101 := by
  unfold check_9ec88050963a_23 reached
  decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第一百零七条（节选）　本条例自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56ec4f7d4708_107 := reached 20160301
theorem rule_56ec4f7d4708_107 (d : Nat) (h : check_56ec4f7d4708_107 d) (later : Nat) (le : d ≤ later) :
    check_56ec4f7d4708_107 later := reached_later h le
example : ¬ check_56ec4f7d4708_107 20160229 ∧ check_56ec4f7d4708_107 20160301 := by
  unfold check_56ec4f7d4708_107 reached
  decide

/- 《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085
原文节选
第十五条（节选）　本条例自2024年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4327833460a0_15 := reached 20240801
theorem rule_4327833460a0_15 (d : Nat) (h : check_4327833460a0_15 d) (later : Nat) (le : d ≤ later) :
    check_4327833460a0_15 later := reached_later h le
example : ¬ check_4327833460a0_15 20240731 ∧ check_4327833460a0_15 20240801 := by
  unfold check_4327833460a0_15 reached
  decide

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第六十一条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e6495edd671_61 (published day : Nat) := reached published day
theorem rule_7e6495edd671_61 (published d later : Nat) (h : check_7e6495edd671_61 published d) (le : d ≤ later) :
    check_7e6495edd671_61 published later := reached_later h le
example : ¬ check_7e6495edd671_61 20240229 20240228 := by
  unfold check_7e6495edd671_61 reached
  decide
example : check_7e6495edd671_61 20240229 20240229 ∧ check_7e6495edd671_61 20240229 20240301 := by
  unfold check_7e6495edd671_61 reached
  decide

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第七十条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_812790524f39_70 (published day : Nat) := reached published day
theorem rule_812790524f39_70 (published d later : Nat) (h : check_812790524f39_70 published d) (le : d ≤ later) :
    check_812790524f39_70 published later := reached_later h le
example : ¬ check_812790524f39_70 20240229 20240228 := by
  unfold check_812790524f39_70 reached
  decide
example : check_812790524f39_70 20240229 20240229 ∧ check_812790524f39_70 20240229 20240301 := by
  unfold check_812790524f39_70 reached
  decide

/- 《黑龙江省企业事业单位公开管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b
原文节选
第十七条（节选）　本条例自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee18577bbcff_17 := reached 20041001
theorem rule_ee18577bbcff_17 (d : Nat) (h : check_ee18577bbcff_17 d) (later : Nat) (le : d ≤ later) :
    check_ee18577bbcff_17 later := reached_later h le
example : ¬ check_ee18577bbcff_17 20040930 ∧ check_ee18577bbcff_17 20041001 := by
  unfold check_ee18577bbcff_17 reached
  decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第八十六条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2ed5c52b1e0_86 := reached 20210301
theorem rule_e2ed5c52b1e0_86 (d : Nat) (h : check_e2ed5c52b1e0_86 d) (later : Nat) (le : d ≤ later) :
    check_e2ed5c52b1e0_86 later := reached_later h le
example : ¬ check_e2ed5c52b1e0_86 20210228 ∧ check_e2ed5c52b1e0_86 20210301 := by
  unfold check_e2ed5c52b1e0_86 reached
  decide

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第四十四条（节选）　本条例自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bb38994544c2_44 := reached 20021001
theorem rule_bb38994544c2_44 (d : Nat) (h : check_bb38994544c2_44 d) (later : Nat) (le : d ≤ later) :
    check_bb38994544c2_44 later := reached_later h le
example : ¬ check_bb38994544c2_44 20020930 ∧ check_bb38994544c2_44 20021001 := by
  unfold check_bb38994544c2_44 reached
  decide

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第二十七条（节选）　本条例自1999年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb96892ab8e8_27 := reached 19990801
theorem rule_cb96892ab8e8_27 (d : Nat) (h : check_cb96892ab8e8_27 d) (later : Nat) (le : d ≤ later) :
    check_cb96892ab8e8_27 later := reached_later h le
example : ¬ check_cb96892ab8e8_27 19990731 ∧ check_cb96892ab8e8_27 19990801 := by
  unfold check_cb96892ab8e8_27 reached
  decide

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第六十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_579466a734db_60 (published day : Nat) := reached published day
theorem rule_579466a734db_60 (published d later : Nat) (h : check_579466a734db_60 published d) (le : d ≤ later) :
    check_579466a734db_60 published later := reached_later h le
example : ¬ check_579466a734db_60 20240229 20240228 := by
  unfold check_579466a734db_60 reached
  decide
example : check_579466a734db_60 20240229 20240229 ∧ check_579466a734db_60 20240229 20240301 := by
  unfold check_579466a734db_60 reached
  decide

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第四十二条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7511d632e827_42 := reached 20110101
theorem rule_7511d632e827_42 (d : Nat) (h : check_7511d632e827_42 d) (later : Nat) (le : d ≤ later) :
    check_7511d632e827_42 later := reached_later h le
example : ¬ check_7511d632e827_42 20101231 ∧ check_7511d632e827_42 20110101 := by
  unfold check_7511d632e827_42 reached
  decide

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第六十二条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d49744e4d96_62 := reached 20220301
theorem rule_1d49744e4d96_62 (d : Nat) (h : check_1d49744e4d96_62 d) (later : Nat) (le : d ≤ later) :
    check_1d49744e4d96_62 later := reached_later h le
example : ¬ check_1d49744e4d96_62 20220228 ∧ check_1d49744e4d96_62 20220301 := by
  unfold check_1d49744e4d96_62 reached
  decide

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第二十七条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4b01a578af5_27 := reached 20130301
theorem rule_b4b01a578af5_27 (d : Nat) (h : check_b4b01a578af5_27 d) (later : Nat) (le : d ≤ later) :
    check_b4b01a578af5_27 later := reached_later h le
example : ¬ check_b4b01a578af5_27 20130228 ∧ check_b4b01a578af5_27 20130301 := by
  unfold check_b4b01a578af5_27 reached
  decide

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第三十五条（节选）　本条例自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8a8b0246b34_35 := reached 20041001
theorem rule_b8a8b0246b34_35 (d : Nat) (h : check_b8a8b0246b34_35 d) (later : Nat) (le : d ≤ later) :
    check_b8a8b0246b34_35 later := reached_later h le
example : ¬ check_b8a8b0246b34_35 20040930 ∧ check_b8a8b0246b34_35 20041001 := by
  unfold check_b8a8b0246b34_35 reached
  decide

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第四十六条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f51e910a6a9_46 := reached 20110301
theorem rule_9f51e910a6a9_46 (d : Nat) (h : check_9f51e910a6a9_46 d) (later : Nat) (le : d ≤ later) :
    check_9f51e910a6a9_46 later := reached_later h le
example : ¬ check_9f51e910a6a9_46 20110228 ∧ check_9f51e910a6a9_46 20110301 := by
  unfold check_9f51e910a6a9_46 reached
  decide

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第四十三条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fbffbd5cd8bd_43 := reached 20080301
theorem rule_fbffbd5cd8bd_43 (d : Nat) (h : check_fbffbd5cd8bd_43 d) (later : Nat) (le : d ≤ later) :
    check_fbffbd5cd8bd_43 later := reached_later h le
example : ¬ check_fbffbd5cd8bd_43 20080229 ∧ check_fbffbd5cd8bd_43 20080301 := by
  unfold check_fbffbd5cd8bd_43 reached
  decide

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第二十七条（节选）　本条例自1988年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0df572eb6a0a_27 := reached 19881201
theorem rule_0df572eb6a0a_27 (d : Nat) (h : check_0df572eb6a0a_27 d) (later : Nat) (le : d ≤ later) :
    check_0df572eb6a0a_27 later := reached_later h le
example : ¬ check_0df572eb6a0a_27 19881130 ∧ check_0df572eb6a0a_27 19881201 := by
  unfold check_0df572eb6a0a_27 reached
  decide

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文节选
第二十五条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3fe91283670b_25 := reached 20160701
theorem rule_3fe91283670b_25 (d : Nat) (h : check_3fe91283670b_25 d) (later : Nat) (le : d ≤ later) :
    check_3fe91283670b_25 later := reached_later h le
example : ¬ check_3fe91283670b_25 20160630 ∧ check_3fe91283670b_25 20160701 := by
  unfold check_3fe91283670b_25 reached
  decide

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第五十七条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dfdb2f762c2a_57 := reached 20201001
theorem rule_dfdb2f762c2a_57 (d : Nat) (h : check_dfdb2f762c2a_57 d) (later : Nat) (le : d ≤ later) :
    check_dfdb2f762c2a_57 later := reached_later h le
example : ¬ check_dfdb2f762c2a_57 20200930 ∧ check_dfdb2f762c2a_57 20201001 := by
  unfold check_dfdb2f762c2a_57 reached
  decide

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第二十九条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d6745983cbc_29 := reached 20100301
theorem rule_6d6745983cbc_29 (d : Nat) (h : check_6d6745983cbc_29 d) (later : Nat) (le : d ≤ later) :
    check_6d6745983cbc_29 later := reached_later h le
example : ¬ check_6d6745983cbc_29 20100228 ∧ check_6d6745983cbc_29 20100301 := by
  unfold check_6d6745983cbc_29 reached
  decide

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第四十五条（节选）　本条例自2010年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_342de8a767b8_45 := reached 20100201
theorem rule_342de8a767b8_45 (d : Nat) (h : check_342de8a767b8_45 d) (later : Nat) (le : d ≤ later) :
    check_342de8a767b8_45 later := reached_later h le
example : ¬ check_342de8a767b8_45 20100131 ∧ check_342de8a767b8_45 20100201 := by
  unfold check_342de8a767b8_45 reached
  decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第五十四条（节选）　本条例自2009年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87247e0a3ac6_54 := reached 20090401
theorem rule_87247e0a3ac6_54 (d : Nat) (h : check_87247e0a3ac6_54 d) (later : Nat) (le : d ≤ later) :
    check_87247e0a3ac6_54 later := reached_later h le
example : ¬ check_87247e0a3ac6_54 20090331 ∧ check_87247e0a3ac6_54 20090401 := by
  unfold check_87247e0a3ac6_54 reached
  decide

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第四十二条（节选）　本条例自2002年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84da2867285b_42 := reached 20020201
theorem rule_84da2867285b_42 (d : Nat) (h : check_84da2867285b_42 d) (later : Nat) (le : d ≤ later) :
    check_84da2867285b_42 later := reached_later h le
example : ¬ check_84da2867285b_42 20020131 ∧ check_84da2867285b_42 20020201 := by
  unfold check_84da2867285b_42 reached
  decide

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第四十二条（节选）　本条例自1998年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_edfff2d48ad5_42 := reached 19981201
theorem rule_edfff2d48ad5_42 (d : Nat) (h : check_edfff2d48ad5_42 d) (later : Nat) (le : d ≤ later) :
    check_edfff2d48ad5_42 later := reached_later h le
example : ¬ check_edfff2d48ad5_42 19981130 ∧ check_edfff2d48ad5_42 19981201 := by
  unfold check_edfff2d48ad5_42 reached
  decide

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第三十四条（节选）　本条例自2001年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be3312706a53_34 := reached 20011001
theorem rule_be3312706a53_34 (d : Nat) (h : check_be3312706a53_34 d) (later : Nat) (le : d ≤ later) :
    check_be3312706a53_34 later := reached_later h le
example : ¬ check_be3312706a53_34 20010930 ∧ check_be3312706a53_34 20011001 := by
  unfold check_be3312706a53_34 reached
  decide

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第四十八条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a7757cac9279_48 := reached 20210101
theorem rule_a7757cac9279_48 (d : Nat) (h : check_a7757cac9279_48 d) (later : Nat) (le : d ≤ later) :
    check_a7757cac9279_48 later := reached_later h le
example : ¬ check_a7757cac9279_48 20201231 ∧ check_a7757cac9279_48 20210101 := by
  unfold check_a7757cac9279_48 reached
  decide

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第四十五条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f488c3c61add_45 := reached 20250301
theorem rule_f488c3c61add_45 (d : Nat) (h : check_f488c3c61add_45 d) (later : Nat) (le : d ≤ later) :
    check_f488c3c61add_45 later := reached_later h le
example : ¬ check_f488c3c61add_45 20250228 ∧ check_f488c3c61add_45 20250301 := by
  unfold check_f488c3c61add_45 reached
  decide

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第二十六条（节选）　本规定自2019年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bfd7338bf585_26 := reached 20190701
theorem rule_bfd7338bf585_26 (d : Nat) (h : check_bfd7338bf585_26 d) (later : Nat) (le : d ≤ later) :
    check_bfd7338bf585_26 later := reached_later h le
example : ¬ check_bfd7338bf585_26 20190630 ∧ check_bfd7338bf585_26 20190701 := by
  unfold check_bfd7338bf585_26 reached
  decide

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第三十三条（节选）　本条例自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65200513a5f1_33 := reached 20061001
theorem rule_65200513a5f1_33 (d : Nat) (h : check_65200513a5f1_33 d) (later : Nat) (le : d ≤ later) :
    check_65200513a5f1_33 later := reached_later h le
example : ¬ check_65200513a5f1_33 20060930 ∧ check_65200513a5f1_33 20061001 := by
  unfold check_65200513a5f1_33 reached
  decide

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第四十一条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e85cf7fb87a_41 := reached 20250101
theorem rule_9e85cf7fb87a_41 (d : Nat) (h : check_9e85cf7fb87a_41 d) (later : Nat) (le : d ≤ later) :
    check_9e85cf7fb87a_41 later := reached_later h le
example : ¬ check_9e85cf7fb87a_41 20241231 ∧ check_9e85cf7fb87a_41 20250101 := by
  unfold check_9e85cf7fb87a_41 reached
  decide

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第五十七条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c35184502caf_57 := reached 20230301
theorem rule_c35184502caf_57 (d : Nat) (h : check_c35184502caf_57 d) (later : Nat) (le : d ≤ later) :
    check_c35184502caf_57 later := reached_later h le
example : ¬ check_c35184502caf_57 20230228 ∧ check_c35184502caf_57 20230301 := by
  unfold check_c35184502caf_57 reached
  decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第五十八条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2f5df1a2147b_58 := reached 20150301
theorem rule_2f5df1a2147b_58 (d : Nat) (h : check_2f5df1a2147b_58 d) (later : Nat) (le : d ≤ later) :
    check_2f5df1a2147b_58 later := reached_later h le
example : ¬ check_2f5df1a2147b_58 20150228 ∧ check_2f5df1a2147b_58 20150301 := by
  unfold check_2f5df1a2147b_58 reached
  decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第六十一条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4e963ceef32e_61 := reached 20111001
theorem rule_4e963ceef32e_61 (d : Nat) (h : check_4e963ceef32e_61 d) (later : Nat) (le : d ≤ later) :
    check_4e963ceef32e_61 later := reached_later h le
example : ¬ check_4e963ceef32e_61 20110930 ∧ check_4e963ceef32e_61 20111001 := by
  unfold check_4e963ceef32e_61 reached
  decide

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第四十八条（节选）　本条例自2007年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0de4efdd2590_48 := reached 20071201
theorem rule_0de4efdd2590_48 (d : Nat) (h : check_0de4efdd2590_48 d) (later : Nat) (le : d ≤ later) :
    check_0de4efdd2590_48 later := reached_later h le
example : ¬ check_0de4efdd2590_48 20071130 ∧ check_0de4efdd2590_48 20071201 := by
  unfold check_0de4efdd2590_48 reached
  decide

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第三十二条（节选）　本条例自1997年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd1a5c8936f2_32 := reached 19971001
theorem rule_cd1a5c8936f2_32 (d : Nat) (h : check_cd1a5c8936f2_32 d) (later : Nat) (le : d ≤ later) :
    check_cd1a5c8936f2_32 later := reached_later h le
example : ¬ check_cd1a5c8936f2_32 19970930 ∧ check_cd1a5c8936f2_32 19971001 := by
  unfold check_cd1a5c8936f2_32 reached
  decide

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ffe702c5e8ef_34 (published day : Nat) := reached published day
theorem rule_ffe702c5e8ef_34 (published d later : Nat) (h : check_ffe702c5e8ef_34 published d) (le : d ≤ later) :
    check_ffe702c5e8ef_34 published later := reached_later h le
example : ¬ check_ffe702c5e8ef_34 20240229 20240228 := by
  unfold check_ffe702c5e8ef_34 reached
  decide
example : check_ffe702c5e8ef_34 20240229 20240229 ∧ check_ffe702c5e8ef_34 20240229 20240301 := by
  unfold check_ffe702c5e8ef_34 reached
  decide

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第二十八条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7c3712e1ee0_28 := reached 20141001
theorem rule_b7c3712e1ee0_28 (d : Nat) (h : check_b7c3712e1ee0_28 d) (later : Nat) (le : d ≤ later) :
    check_b7c3712e1ee0_28 later := reached_later h le
example : ¬ check_b7c3712e1ee0_28 20140930 ∧ check_b7c3712e1ee0_28 20141001 := by
  unfold check_b7c3712e1ee0_28 reached
  decide

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第四十七条（节选）　本条例自1986年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3cb78e362f64_47 := reached 19860701
theorem rule_3cb78e362f64_47 (d : Nat) (h : check_3cb78e362f64_47 d) (later : Nat) (le : d ≤ later) :
    check_3cb78e362f64_47 later := reached_later h le
example : ¬ check_3cb78e362f64_47 19860630 ∧ check_3cb78e362f64_47 19860701 := by
  unfold check_3cb78e362f64_47 reached
  decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第五十六条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a5e361c8c30_56 := reached 20170101
theorem rule_0a5e361c8c30_56 (d : Nat) (h : check_0a5e361c8c30_56 d) (later : Nat) (le : d ≤ later) :
    check_0a5e361c8c30_56 later := reached_later h le
example : ¬ check_0a5e361c8c30_56 20161231 ∧ check_0a5e361c8c30_56 20170101 := by
  unfold check_0a5e361c8c30_56 reached
  decide

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第七十二条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97badc8bd6e7_72 := reached 20170501
theorem rule_97badc8bd6e7_72 (d : Nat) (h : check_97badc8bd6e7_72 d) (later : Nat) (le : d ≤ later) :
    check_97badc8bd6e7_72 later := reached_later h le
example : ¬ check_97badc8bd6e7_72 20170430 ∧ check_97badc8bd6e7_72 20170501 := by
  unfold check_97badc8bd6e7_72 reached
  decide

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第五十一条（节选）　本条例自1999年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fe251720b6fc_51 := reached 19991001
theorem rule_fe251720b6fc_51 (d : Nat) (h : check_fe251720b6fc_51 d) (later : Nat) (le : d ≤ later) :
    check_fe251720b6fc_51 later := reached_later h le
example : ¬ check_fe251720b6fc_51 19990930 ∧ check_fe251720b6fc_51 19991001 := by
  unfold check_fe251720b6fc_51 reached
  decide

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第五十五条（节选）　本条例自2004年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0256bb63654b_55 := reached 20041201
theorem rule_0256bb63654b_55 (d : Nat) (h : check_0256bb63654b_55 d) (later : Nat) (le : d ≤ later) :
    check_0256bb63654b_55 later := reached_later h le
example : ¬ check_0256bb63654b_55 20041130 ∧ check_0256bb63654b_55 20041201 := by
  unfold check_0256bb63654b_55 reached
  decide

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第四十六条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_38e54e2cbd06_46 := reached 20240101
theorem rule_38e54e2cbd06_46 (d : Nat) (h : check_38e54e2cbd06_46 d) (later : Nat) (le : d ≤ later) :
    check_38e54e2cbd06_46 later := reached_later h le
example : ¬ check_38e54e2cbd06_46 20231231 ∧ check_38e54e2cbd06_46 20240101 := by
  unfold check_38e54e2cbd06_46 reached
  decide

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第四十六条（节选）　本条例自1986年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32b7abce4e02_46 := reached 19860701
theorem rule_32b7abce4e02_46 (d : Nat) (h : check_32b7abce4e02_46 d) (later : Nat) (le : d ≤ later) :
    check_32b7abce4e02_46 later := reached_later h le
example : ¬ check_32b7abce4e02_46 19860630 ∧ check_32b7abce4e02_46 19860701 := by
  unfold check_32b7abce4e02_46 reached
  decide

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第三十二条（节选）　本条例自1997年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93bd5f27463b_32 := reached 19970901
theorem rule_93bd5f27463b_32 (d : Nat) (h : check_93bd5f27463b_32 d) (later : Nat) (le : d ≤ later) :
    check_93bd5f27463b_32 later := reached_later h le
example : ¬ check_93bd5f27463b_32 19970831 ∧ check_93bd5f27463b_32 19970901 := by
  unfold check_93bd5f27463b_32 reached
  decide

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第三十二条（节选）　本办法自2002年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cfc5bd2fa3b_32 := reached 20020201
theorem rule_7cfc5bd2fa3b_32 (d : Nat) (h : check_7cfc5bd2fa3b_32 d) (later : Nat) (le : d ≤ later) :
    check_7cfc5bd2fa3b_32 later := reached_later h le
example : ¬ check_7cfc5bd2fa3b_32 20020131 ∧ check_7cfc5bd2fa3b_32 20020201 := by
  unfold check_7cfc5bd2fa3b_32 reached
  decide

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第七十五条（节选）　本办法自2007年6月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c1bc09cc0a7_75 := reached 20070601
theorem rule_4c1bc09cc0a7_75 (d : Nat) (h : check_4c1bc09cc0a7_75 d) (later : Nat) (le : d ≤ later) :
    check_4c1bc09cc0a7_75 later := reached_later h le
example : ¬ check_4c1bc09cc0a7_75 20070531 ∧ check_4c1bc09cc0a7_75 20070601 := by
  unfold check_4c1bc09cc0a7_75 reached
  decide

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第四十八条（节选）　本办法自2007年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e9ac0e0265f_48 := reached 20070101
theorem rule_2e9ac0e0265f_48 (d : Nat) (h : check_2e9ac0e0265f_48 d) (later : Nat) (le : d ≤ later) :
    check_2e9ac0e0265f_48 later := reached_later h le
example : ¬ check_2e9ac0e0265f_48 20061231 ∧ check_2e9ac0e0265f_48 20070101 := by
  unfold check_2e9ac0e0265f_48 reached
  decide

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第三十七条（节选）　本条例自1996年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_34ed1c097421_37 := reached 19960301
theorem rule_34ed1c097421_37 (d : Nat) (h : check_34ed1c097421_37 d) (later : Nat) (le : d ≤ later) :
    check_34ed1c097421_37 later := reached_later h le
example : ¬ check_34ed1c097421_37 19960229 ∧ check_34ed1c097421_37 19960301 := by
  unfold check_34ed1c097421_37 reached
  decide

/- 《黑龙江省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2f88532df
原文节选
第三十三条（节选）　本办法自2007年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4304734b002e_33 := reached 20071201
theorem rule_4304734b002e_33 (d : Nat) (h : check_4304734b002e_33 d) (later : Nat) (le : d ≤ later) :
    check_4304734b002e_33 later := reached_later h le
example : ¬ check_4304734b002e_33 20071130 ∧ check_4304734b002e_33 20071201 := by
  unfold check_4304734b002e_33 reached
  decide

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第五十条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_abb45b412ec9_50 := reached 20140101
theorem rule_abb45b412ec9_50 (d : Nat) (h : check_abb45b412ec9_50 d) (later : Nat) (le : d ≤ later) :
    check_abb45b412ec9_50 later := reached_later h le
example : ¬ check_abb45b412ec9_50 20131231 ∧ check_abb45b412ec9_50 20140101 := by
  unfold check_abb45b412ec9_50 reached
  decide

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第二十四条（节选）　本条例自1996年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bc1c7fcb64f3_24 := reached 19960601
theorem rule_bc1c7fcb64f3_24 (d : Nat) (h : check_bc1c7fcb64f3_24 d) (later : Nat) (le : d ≤ later) :
    check_bc1c7fcb64f3_24 later := reached_later h le
example : ¬ check_bc1c7fcb64f3_24 19960531 ∧ check_bc1c7fcb64f3_24 19960601 := by
  unfold check_bc1c7fcb64f3_24 reached
  decide

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第五十六条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8b5bce993c6_56 := reached 19990101
theorem rule_b8b5bce993c6_56 (d : Nat) (h : check_b8b5bce993c6_56 d) (later : Nat) (le : d ≤ later) :
    check_b8b5bce993c6_56 later := reached_later h le
example : ¬ check_b8b5bce993c6_56 19981231 ∧ check_b8b5bce993c6_56 19990101 := by
  unfold check_b8b5bce993c6_56 reached
  decide

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第三十八条（节选）　本条例自2025年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d15cef4cd80c_38 := reached 20250201
theorem rule_d15cef4cd80c_38 (d : Nat) (h : check_d15cef4cd80c_38 d) (later : Nat) (le : d ≤ later) :
    check_d15cef4cd80c_38 later := reached_later h le
example : ¬ check_d15cef4cd80c_38 20250131 ∧ check_d15cef4cd80c_38 20250201 := by
  unfold check_d15cef4cd80c_38 reached
  decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第六十条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad3088d52116_60 := reached 20230101
theorem rule_ad3088d52116_60 (d : Nat) (h : check_ad3088d52116_60 d) (later : Nat) (le : d ≤ later) :
    check_ad3088d52116_60 later := reached_later h le
example : ¬ check_ad3088d52116_60 20221231 ∧ check_ad3088d52116_60 20230101 := by
  unfold check_ad3088d52116_60 reached
  decide

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第四十三条（节选）　本条例自2008年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2c080fa5a85_43 := reached 20080801
theorem rule_c2c080fa5a85_43 (d : Nat) (h : check_c2c080fa5a85_43 d) (later : Nat) (le : d ≤ later) :
    check_c2c080fa5a85_43 later := reached_later h le
example : ¬ check_c2c080fa5a85_43 20080731 ∧ check_c2c080fa5a85_43 20080801 := by
  unfold check_c2c080fa5a85_43 reached
  decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第四十五条（节选）　本条例自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_751d72f078e2_45 := reached 20061001
theorem rule_751d72f078e2_45 (d : Nat) (h : check_751d72f078e2_45 d) (later : Nat) (le : d ≤ later) :
    check_751d72f078e2_45 later := reached_later h le
example : ¬ check_751d72f078e2_45 20060930 ∧ check_751d72f078e2_45 20061001 := by
  unfold check_751d72f078e2_45 reached
  decide

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67b1e7f64844_27 (published day : Nat) := reached published day
theorem rule_67b1e7f64844_27 (published d later : Nat) (h : check_67b1e7f64844_27 published d) (le : d ≤ later) :
    check_67b1e7f64844_27 published later := reached_later h le
example : ¬ check_67b1e7f64844_27 20240229 20240228 := by
  unfold check_67b1e7f64844_27 reached
  decide
example : check_67b1e7f64844_27 20240229 20240229 ∧ check_67b1e7f64844_27 20240229 20240301 := by
  unfold check_67b1e7f64844_27 reached
  decide

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第三十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6a58f4084db_35 := reached 20180101
theorem rule_c6a58f4084db_35 (d : Nat) (h : check_c6a58f4084db_35 d) (later : Nat) (le : d ≤ later) :
    check_c6a58f4084db_35 later := reached_later h le
example : ¬ check_c6a58f4084db_35 20171231 ∧ check_c6a58f4084db_35 20180101 := by
  unfold check_c6a58f4084db_35 reached
  decide

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第四十条（节选）　本条例自1986年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68dcd8146f67_40 := reached 19860501
theorem rule_68dcd8146f67_40 (d : Nat) (h : check_68dcd8146f67_40 d) (later : Nat) (le : d ≤ later) :
    check_68dcd8146f67_40 later := reached_later h le
example : ¬ check_68dcd8146f67_40 19860430 ∧ check_68dcd8146f67_40 19860501 := by
  unfold check_68dcd8146f67_40 reached
  decide

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第六十八条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8e306630cda0_68 := reached 20091001
theorem rule_8e306630cda0_68 (d : Nat) (h : check_8e306630cda0_68 d) (later : Nat) (le : d ≤ later) :
    check_8e306630cda0_68 later := reached_later h le
example : ¬ check_8e306630cda0_68 20090930 ∧ check_8e306630cda0_68 20091001 := by
  unfold check_8e306630cda0_68 reached
  decide

/- 《黑龙江省森林植物园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce
原文节选
第十九条（节选）　本条例自2003年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ee4c4ac4371_19 := reached 20031201
theorem rule_8ee4c4ac4371_19 (d : Nat) (h : check_8ee4c4ac4371_19 d) (later : Nat) (le : d ≤ later) :
    check_8ee4c4ac4371_19 later := reached_later h le
example : ¬ check_8ee4c4ac4371_19 20031130 ∧ check_8ee4c4ac4371_19 20031201 := by
  unfold check_8ee4c4ac4371_19 reached
  decide

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第四十九条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca5fde6b4452_49 := reached 20160901
theorem rule_ca5fde6b4452_49 (d : Nat) (h : check_ca5fde6b4452_49 d) (later : Nat) (le : d ≤ later) :
    check_ca5fde6b4452_49 later := reached_later h le
example : ¬ check_ca5fde6b4452_49 20160831 ∧ check_ca5fde6b4452_49 20160901 := by
  unfold check_ca5fde6b4452_49 reached
  decide

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第六十条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c10d98d54c1_60 := reached 20111001
theorem rule_0c10d98d54c1_60 (d : Nat) (h : check_0c10d98d54c1_60 d) (later : Nat) (le : d ≤ later) :
    check_0c10d98d54c1_60 later := reached_later h le
example : ¬ check_0c10d98d54c1_60 20110930 ∧ check_0c10d98d54c1_60 20111001 := by
  unfold check_0c10d98d54c1_60 reached
  decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第五十八条（节选）　本条例自2000年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2faecfb8e650_58 := reached 20001201
theorem rule_2faecfb8e650_58 (d : Nat) (h : check_2faecfb8e650_58 d) (later : Nat) (le : d ≤ later) :
    check_2faecfb8e650_58 later := reached_later h le
example : ¬ check_2faecfb8e650_58 20001130 ∧ check_2faecfb8e650_58 20001201 := by
  unfold check_2faecfb8e650_58 reached
  decide

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第五十八条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22f965fc617c_58 := reached 20080101
theorem rule_22f965fc617c_58 (d : Nat) (h : check_22f965fc617c_58 d) (later : Nat) (le : d ≤ later) :
    check_22f965fc617c_58 later := reached_later h le
example : ¬ check_22f965fc617c_58 20071231 ∧ check_22f965fc617c_58 20080101 := by
  unfold check_22f965fc617c_58 reached
  decide

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第三十九条（节选）　本条例自1988年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d80eb2d91e9_39 := reached 19880301
theorem rule_8d80eb2d91e9_39 (d : Nat) (h : check_8d80eb2d91e9_39 d) (later : Nat) (le : d ≤ later) :
    check_8d80eb2d91e9_39 later := reached_later h le
example : ¬ check_8d80eb2d91e9_39 19880229 ∧ check_8d80eb2d91e9_39 19880301 := by
  unfold check_8d80eb2d91e9_39 reached
  decide

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第三十七条（节选）　本条例自1998年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a82d1d841bfd_37 := reached 19980301
theorem rule_a82d1d841bfd_37 (d : Nat) (h : check_a82d1d841bfd_37 d) (later : Nat) (le : d ≤ later) :
    check_a82d1d841bfd_37 later := reached_later h le
example : ¬ check_a82d1d841bfd_37 19980228 ∧ check_a82d1d841bfd_37 19980301 := by
  unfold check_a82d1d841bfd_37 reached
  decide

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文节选
第二十二条（节选）　本条例自2012年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3fdf289c8f88_22 := reached 20120801
theorem rule_3fdf289c8f88_22 (d : Nat) (h : check_3fdf289c8f88_22 d) (later : Nat) (le : d ≤ later) :
    check_3fdf289c8f88_22 later := reached_later h le
example : ¬ check_3fdf289c8f88_22 20120731 ∧ check_3fdf289c8f88_22 20120801 := by
  unfold check_3fdf289c8f88_22 reached
  decide

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第三十五条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d08e0b01843_35 := reached 20071001
theorem rule_4d08e0b01843_35 (d : Nat) (h : check_4d08e0b01843_35 d) (later : Nat) (le : d ≤ later) :
    check_4d08e0b01843_35 later := reached_later h le
example : ¬ check_4d08e0b01843_35 20070930 ∧ check_4d08e0b01843_35 20071001 := by
  unfold check_4d08e0b01843_35 reached
  decide

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第三十九条（节选）　本条例自1991年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8db6c6f9919e_39 := reached 19911001
theorem rule_8db6c6f9919e_39 (d : Nat) (h : check_8db6c6f9919e_39 d) (later : Nat) (le : d ≤ later) :
    check_8db6c6f9919e_39 later := reached_later h le
example : ¬ check_8db6c6f9919e_39 19910930 ∧ check_8db6c6f9919e_39 19911001 := by
  unfold check_8db6c6f9919e_39 reached
  decide

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第五十四条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a7349b3b443_54 := reached 20180301
theorem rule_6a7349b3b443_54 (d : Nat) (h : check_6a7349b3b443_54 d) (later : Nat) (le : d ≤ later) :
    check_6a7349b3b443_54 later := reached_later h le
example : ¬ check_6a7349b3b443_54 20180228 ∧ check_6a7349b3b443_54 20180301 := by
  unfold check_6a7349b3b443_54 reached
  decide

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第四十七条（节选）　本条例自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2c25f6946a96_47 := reached 20231201
theorem rule_2c25f6946a96_47 (d : Nat) (h : check_2c25f6946a96_47 d) (later : Nat) (le : d ≤ later) :
    check_2c25f6946a96_47 later := reached_later h le
example : ¬ check_2c25f6946a96_47 20231130 ∧ check_2c25f6946a96_47 20231201 := by
  unfold check_2c25f6946a96_47 reached
  decide

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第三十三条（节选）　本条例自1998年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb04d6a5d824_33 := reached 19980301
theorem rule_eb04d6a5d824_33 (d : Nat) (h : check_eb04d6a5d824_33 d) (later : Nat) (le : d ≤ later) :
    check_eb04d6a5d824_33 later := reached_later h le
example : ¬ check_eb04d6a5d824_33 19980228 ∧ check_eb04d6a5d824_33 19980301 := by
  unfold check_eb04d6a5d824_33 reached
  decide

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第四十一条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e30c4a30459d_41 := reached 20250501
theorem rule_e30c4a30459d_41 (d : Nat) (h : check_e30c4a30459d_41 d) (later : Nat) (le : d ≤ later) :
    check_e30c4a30459d_41 later := reached_later h le
example : ¬ check_e30c4a30459d_41 20250430 ∧ check_e30c4a30459d_41 20250501 := by
  unfold check_e30c4a30459d_41 reached
  decide

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第四十四条（节选）　本条例自2026年5月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e6885318f8d5_44 := reached 20260520
theorem rule_e6885318f8d5_44 (d : Nat) (h : check_e6885318f8d5_44 d) (later : Nat) (le : d ≤ later) :
    check_e6885318f8d5_44 later := reached_later h le
example : ¬ check_e6885318f8d5_44 20260519 ∧ check_e6885318f8d5_44 20260520 := by
  unfold check_e6885318f8d5_44 reached
  decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第七十二条（节选）　本条例自2016年3月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f56872ff003_72 := reached 20160315
theorem rule_5f56872ff003_72 (d : Nat) (h : check_5f56872ff003_72 d) (later : Nat) (le : d ≤ later) :
    check_5f56872ff003_72 later := reached_later h le
example : ¬ check_5f56872ff003_72 20160314 ∧ check_5f56872ff003_72 20160315 := by
  unfold check_5f56872ff003_72 reached
  decide

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文节选
第十七条（节选）　本条例自2000年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_08b29f66ad82_17 := reached 20001001
theorem rule_08b29f66ad82_17 (d : Nat) (h : check_08b29f66ad82_17 d) (later : Nat) (le : d ≤ later) :
    check_08b29f66ad82_17 later := reached_later h le
example : ¬ check_08b29f66ad82_17 20000930 ∧ check_08b29f66ad82_17 20001001 := by
  unfold check_08b29f66ad82_17 reached
  decide

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第三十五条（节选）　本条例自1995年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ef417de5629_35 := reached 19951001
theorem rule_7ef417de5629_35 (d : Nat) (h : check_7ef417de5629_35 d) (later : Nat) (le : d ≤ later) :
    check_7ef417de5629_35 later := reached_later h le
example : ¬ check_7ef417de5629_35 19950930 ∧ check_7ef417de5629_35 19951001 := by
  unfold check_7ef417de5629_35 reached
  decide

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第四十七条（节选）　本条例自1999年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0bad8bc0616e_47 := reached 19991201
theorem rule_0bad8bc0616e_47 (d : Nat) (h : check_0bad8bc0616e_47 d) (later : Nat) (le : d ≤ later) :
    check_0bad8bc0616e_47 later := reached_later h le
example : ¬ check_0bad8bc0616e_47 19991130 ∧ check_0bad8bc0616e_47 19991201 := by
  unfold check_0bad8bc0616e_47 reached
  decide

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第四十七条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dd381af9db56_47 := reached 20151001
theorem rule_dd381af9db56_47 (d : Nat) (h : check_dd381af9db56_47 d) (later : Nat) (le : d ≤ later) :
    check_dd381af9db56_47 later := reached_later h le
example : ¬ check_dd381af9db56_47 20150930 ∧ check_dd381af9db56_47 20151001 := by
  unfold check_dd381af9db56_47 reached
  decide

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第五十一条（节选）　本条例自2009年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6609f2a8cf6b_51 := reached 20090601
theorem rule_6609f2a8cf6b_51 (d : Nat) (h : check_6609f2a8cf6b_51 d) (later : Nat) (le : d ≤ later) :
    check_6609f2a8cf6b_51 later := reached_later h le
example : ¬ check_6609f2a8cf6b_51 20090531 ∧ check_6609f2a8cf6b_51 20090601 := by
  unfold check_6609f2a8cf6b_51 reached
  decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第四十八条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d706d33accc0_48 := reached 20190101
theorem rule_d706d33accc0_48 (d : Nat) (h : check_d706d33accc0_48 d) (later : Nat) (le : d ≤ later) :
    check_d706d33accc0_48 later := reached_later h le
example : ¬ check_d706d33accc0_48 20181231 ∧ check_d706d33accc0_48 20190101 := by
  unfold check_d706d33accc0_48 reached
  decide

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第四十七条（节选）　本条例自2005年6月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e1b3c5ba3ab0_47 := reached 20050605
theorem rule_e1b3c5ba3ab0_47 (d : Nat) (h : check_e1b3c5ba3ab0_47 d) (later : Nat) (le : d ≤ later) :
    check_e1b3c5ba3ab0_47 later := reached_later h le
example : ¬ check_e1b3c5ba3ab0_47 20050604 ∧ check_e1b3c5ba3ab0_47 20050605 := by
  unfold check_e1b3c5ba3ab0_47 reached
  decide

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第五十五条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d20dc786b57_55 := reached 20220701
theorem rule_2d20dc786b57_55 (d : Nat) (h : check_2d20dc786b57_55 d) (later : Nat) (le : d ≤ later) :
    check_2d20dc786b57_55 later := reached_later h le
example : ¬ check_2d20dc786b57_55 20220630 ∧ check_2d20dc786b57_55 20220701 := by
  unfold check_2d20dc786b57_55 reached
  decide

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第二十四条（节选）　本条例自1997年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c65493e8105c_24 := reached 19971201
theorem rule_c65493e8105c_24 (d : Nat) (h : check_c65493e8105c_24 d) (later : Nat) (le : d ≤ later) :
    check_c65493e8105c_24 later := reached_later h le
example : ¬ check_c65493e8105c_24 19971130 ∧ check_c65493e8105c_24 19971201 := by
  unfold check_c65493e8105c_24 reached
  decide

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第五十一条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5fb3084b58f7_51 := reached 20060101
theorem rule_5fb3084b58f7_51 (d : Nat) (h : check_5fb3084b58f7_51 d) (later : Nat) (le : d ≤ later) :
    check_5fb3084b58f7_51 later := reached_later h le
example : ¬ check_5fb3084b58f7_51 20051231 ∧ check_5fb3084b58f7_51 20060101 := by
  unfold check_5fb3084b58f7_51 reached
  decide

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第六十一条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93e5f2919bfa_61 := reached 20150101
theorem rule_93e5f2919bfa_61 (d : Nat) (h : check_93e5f2919bfa_61 d) (later : Nat) (le : d ≤ later) :
    check_93e5f2919bfa_61 later := reached_later h le
example : ¬ check_93e5f2919bfa_61 20141231 ∧ check_93e5f2919bfa_61 20150101 := by
  unfold check_93e5f2919bfa_61 reached
  decide

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第四十六条（节选）　本条例自2001年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b37d833d52df_46 := reached 20010701
theorem rule_b37d833d52df_46 (d : Nat) (h : check_b37d833d52df_46 d) (later : Nat) (le : d ≤ later) :
    check_b37d833d52df_46 later := reached_later h le
example : ¬ check_b37d833d52df_46 20010630 ∧ check_b37d833d52df_46 20010701 := by
  unfold check_b37d833d52df_46 reached
  decide

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第六十七条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73a0691bbe17_67 := reached 20180101
theorem rule_73a0691bbe17_67 (d : Nat) (h : check_73a0691bbe17_67 d) (later : Nat) (le : d ≤ later) :
    check_73a0691bbe17_67 later := reached_later h le
example : ¬ check_73a0691bbe17_67 20171231 ∧ check_73a0691bbe17_67 20180101 := by
  unfold check_73a0691bbe17_67 reached
  decide

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第四十七条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98b9df1fa250_47 := reached 20020101
theorem rule_98b9df1fa250_47 (d : Nat) (h : check_98b9df1fa250_47 d) (later : Nat) (le : d ≤ later) :
    check_98b9df1fa250_47 later := reached_later h le
example : ¬ check_98b9df1fa250_47 20011231 ∧ check_98b9df1fa250_47 20020101 := by
  unfold check_98b9df1fa250_47 reached
  decide

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_05babb19b552_31 (published day : Nat) := reached published day
theorem rule_05babb19b552_31 (published d later : Nat) (h : check_05babb19b552_31 published d) (le : d ≤ later) :
    check_05babb19b552_31 published later := reached_later h le
example : ¬ check_05babb19b552_31 20240229 20240228 := by
  unfold check_05babb19b552_31 reached
  decide
example : check_05babb19b552_31 20240229 20240229 ∧ check_05babb19b552_31 20240229 20240301 := by
  unfold check_05babb19b552_31 reached
  decide

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第七十二条（节选）　本条例自2009年2月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bfb2189f743e_72 := reached 20090201
theorem rule_bfb2189f743e_72 (d : Nat) (h : check_bfb2189f743e_72 d) (later : Nat) (le : d ≤ later) :
    check_bfb2189f743e_72 later := reached_later h le
example : ¬ check_bfb2189f743e_72 20090131 ∧ check_bfb2189f743e_72 20090201 := by
  unfold check_bfb2189f743e_72 reached
  decide

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第四十三条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab04127999c6_43 := reached 20151001
theorem rule_ab04127999c6_43 (d : Nat) (h : check_ab04127999c6_43 d) (later : Nat) (le : d ≤ later) :
    check_ab04127999c6_43 later := reached_later h le
example : ¬ check_ab04127999c6_43 20150930 ∧ check_ab04127999c6_43 20151001 := by
  unfold check_ab04127999c6_43 reached
  decide

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第七十六条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c0b07f7e66c_76 := reached 20150301
theorem rule_5c0b07f7e66c_76 (d : Nat) (h : check_5c0b07f7e66c_76 d) (later : Nat) (le : d ≤ later) :
    check_5c0b07f7e66c_76 later := reached_later h le
example : ¬ check_5c0b07f7e66c_76 20150228 ∧ check_5c0b07f7e66c_76 20150301 := by
  unfold check_5c0b07f7e66c_76 reached
  decide

end LocalLaw.Supplement
