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

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第三十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8fdd60fcc0de_38 (published day : Nat) := reached published day
theorem rule_8fdd60fcc0de_38 (published d later : Nat) (h : check_8fdd60fcc0de_38 published d) (le : d ≤ later) :
    check_8fdd60fcc0de_38 published later := reached_later h le
example : ¬ check_8fdd60fcc0de_38 20240229 20240228 := by
  unfold check_8fdd60fcc0de_38 reached
  decide
example : check_8fdd60fcc0de_38 20240229 20240229 ∧ check_8fdd60fcc0de_38 20240229 20240301 := by
  unfold check_8fdd60fcc0de_38 reached
  decide

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第四十三条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c9c807c1a6a_43 := reached 20250101
theorem rule_7c9c807c1a6a_43 (d : Nat) (h : check_7c9c807c1a6a_43 d) (later : Nat) (le : d ≤ later) :
    check_7c9c807c1a6a_43 later := reached_later h le
example : ¬ check_7c9c807c1a6a_43 20241231 ∧ check_7c9c807c1a6a_43 20250101 := by
  unfold check_7c9c807c1a6a_43 reached
  decide

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第四十九条（节选）　本条例自2024年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c94361fb9ef_49 := reached 20240701
theorem rule_5c94361fb9ef_49 (d : Nat) (h : check_5c94361fb9ef_49 d) (later : Nat) (le : d ≤ later) :
    check_5c94361fb9ef_49 later := reached_later h le
example : ¬ check_5c94361fb9ef_49 20240630 ∧ check_5c94361fb9ef_49 20240701 := by
  unfold check_5c94361fb9ef_49 reached
  decide

/- 《河南省义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0149d896ae4
原文节选
第二十条（节选）　本条例自2003年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc9f9c34a959_20 := reached 20031201
theorem rule_cc9f9c34a959_20 (d : Nat) (h : check_cc9f9c34a959_20 d) (later : Nat) (le : d ≤ later) :
    check_cc9f9c34a959_20 later := reached_later h le
example : ¬ check_cc9f9c34a959_20 20031130 ∧ check_cc9f9c34a959_20 20031201 := by
  unfold check_cc9f9c34a959_20 reached
  decide

/- 《河南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128459f9104df
原文节选
第十一条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e05bcc8fbce_11 := reached 20170101
theorem rule_5e05bcc8fbce_11 (d : Nat) (h : check_5e05bcc8fbce_11 d) (later : Nat) (le : d ≤ later) :
    check_5e05bcc8fbce_11 later := reached_later h le
example : ¬ check_5e05bcc8fbce_11 20161231 ∧ check_5e05bcc8fbce_11 20170101 := by
  unfold check_5e05bcc8fbce_11 reached
  decide

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第三十五条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d14d090eaf7_35 := reached 20131201
theorem rule_9d14d090eaf7_35 (d : Nat) (h : check_9d14d090eaf7_35 d) (later : Nat) (le : d ≤ later) :
    check_9d14d090eaf7_35 later := reached_later h le
example : ¬ check_9d14d090eaf7_35 20131130 ∧ check_9d14d090eaf7_35 20131201 := by
  unfold check_9d14d090eaf7_35 reached
  decide

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第四十一条（节选）　本条例自2003年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b58a1ca4ad30_41 := reached 20030801
theorem rule_b58a1ca4ad30_41 (d : Nat) (h : check_b58a1ca4ad30_41 d) (later : Nat) (le : d ≤ later) :
    check_b58a1ca4ad30_41 later := reached_later h le
example : ¬ check_b58a1ca4ad30_41 20030731 ∧ check_b58a1ca4ad30_41 20030801 := by
  unfold check_b58a1ca4ad30_41 reached
  decide

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第四十九条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60274f72c4ac_49 := reached 20230101
theorem rule_60274f72c4ac_49 (d : Nat) (h : check_60274f72c4ac_49 d) (later : Nat) (le : d ≤ later) :
    check_60274f72c4ac_49 later := reached_later h le
example : ¬ check_60274f72c4ac_49 20221231 ∧ check_60274f72c4ac_49 20230101 := by
  unfold check_60274f72c4ac_49 reached
  decide

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第二十九条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d38401746cb_29 := reached 20030101
theorem rule_8d38401746cb_29 (d : Nat) (h : check_8d38401746cb_29 d) (later : Nat) (le : d ≤ later) :
    check_8d38401746cb_29 later := reached_later h le
example : ¬ check_8d38401746cb_29 20021231 ∧ check_8d38401746cb_29 20030101 := by
  unfold check_8d38401746cb_29 reached
  decide

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第三十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5030e1fb82bc_33 (published day : Nat) := reached published day
theorem rule_5030e1fb82bc_33 (published d later : Nat) (h : check_5030e1fb82bc_33 published d) (le : d ≤ later) :
    check_5030e1fb82bc_33 published later := reached_later h le
example : ¬ check_5030e1fb82bc_33 20240229 20240228 := by
  unfold check_5030e1fb82bc_33 reached
  decide
example : check_5030e1fb82bc_33 20240229 20240229 ∧ check_5030e1fb82bc_33 20240229 20240301 := by
  unfold check_5030e1fb82bc_33 reached
  decide

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第三十二条（节选）　本办法自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_399f28a2a29b_32 := reached 20170801
theorem rule_399f28a2a29b_32 (d : Nat) (h : check_399f28a2a29b_32 d) (later : Nat) (le : d ≤ later) :
    check_399f28a2a29b_32 later := reached_later h le
example : ¬ check_399f28a2a29b_32 20170731 ∧ check_399f28a2a29b_32 20170801 := by
  unfold check_399f28a2a29b_32 reached
  decide

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第五十三条（节选）　本办法自2011年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3d9d05d8c08_53 := reached 20110801
theorem rule_a3d9d05d8c08_53 (d : Nat) (h : check_a3d9d05d8c08_53 d) (later : Nat) (le : d ≤ later) :
    check_a3d9d05d8c08_53 later := reached_later h le
example : ¬ check_a3d9d05d8c08_53 20110731 ∧ check_a3d9d05d8c08_53 20110801 := by
  unfold check_a3d9d05d8c08_53 reached
  decide

/- 《河南省人民代表大会常务委员会济源产城融合示范区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194011abc4e0266
原文节选
第十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4b9f16e0b73_13 (published day : Nat) := reached published day
theorem rule_c4b9f16e0b73_13 (published d later : Nat) (h : check_c4b9f16e0b73_13 published d) (le : d ≤ later) :
    check_c4b9f16e0b73_13 published later := reached_later h le
example : ¬ check_c4b9f16e0b73_13 20240229 20240228 := by
  unfold check_c4b9f16e0b73_13 reached
  decide
example : check_c4b9f16e0b73_13 20240229 20240229 ∧ check_c4b9f16e0b73_13 20240229 20240301 := by
  unfold check_c4b9f16e0b73_13 reached
  decide

/- 《河南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0eb47838b2
原文节选
第十一条（节选）　本办法自2000年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d91c0076f87_11 := reached 20000901
theorem rule_8d91c0076f87_11 (d : Nat) (h : check_8d91c0076f87_11 d) (later : Nat) (le : d ≤ later) :
    check_8d91c0076f87_11 later := reached_later h le
example : ¬ check_8d91c0076f87_11 20000831 ∧ check_8d91c0076f87_11 20000901 := by
  unfold check_8d91c0076f87_11 reached
  decide

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第二十二条（节选）　本规定自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3f32698cdd79_22 := reached 20030101
theorem rule_3f32698cdd79_22 (d : Nat) (h : check_3f32698cdd79_22 d) (later : Nat) (le : d ≤ later) :
    check_3f32698cdd79_22 later := reached_later h le
example : ¬ check_3f32698cdd79_22 20021231 ∧ check_3f32698cdd79_22 20030101 := by
  unfold check_3f32698cdd79_22 reached
  decide

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第四十九条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eeb93629a5ec_49 (published day : Nat) := reached published day
theorem rule_eeb93629a5ec_49 (published d later : Nat) (h : check_eeb93629a5ec_49 published d) (le : d ≤ later) :
    check_eeb93629a5ec_49 published later := reached_later h le
example : ¬ check_eeb93629a5ec_49 20240229 20240228 := by
  unfold check_eeb93629a5ec_49 reached
  decide
example : check_eeb93629a5ec_49 20240229 20240229 ∧ check_eeb93629a5ec_49 20240229 20240301 := by
  unfold check_eeb93629a5ec_49 reached
  decide

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第七十六条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f58f26040028_76 (published day : Nat) := reached published day
theorem rule_f58f26040028_76 (published d later : Nat) (h : check_f58f26040028_76 published d) (le : d ≤ later) :
    check_f58f26040028_76 published later := reached_later h le
example : ¬ check_f58f26040028_76 20240229 20240228 := by
  unfold check_f58f26040028_76 reached
  decide
example : check_f58f26040028_76 20240229 20240229 ∧ check_f58f26040028_76 20240229 20240301 := by
  unfold check_f58f26040028_76 reached
  decide

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第四十一条（节选）　本条例自1997年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36cc2c82e290_41 := reached 19971101
theorem rule_36cc2c82e290_41 (d : Nat) (h : check_36cc2c82e290_41 d) (later : Nat) (le : d ≤ later) :
    check_36cc2c82e290_41 later := reached_later h le
example : ¬ check_36cc2c82e290_41 19971031 ∧ check_36cc2c82e290_41 19971101 := by
  unfold check_36cc2c82e290_41 reached
  decide

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第四十四条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1cd99d1303c2_44 := reached 20140101
theorem rule_1cd99d1303c2_44 (d : Nat) (h : check_1cd99d1303c2_44 d) (later : Nat) (le : d ≤ later) :
    check_1cd99d1303c2_44 later := reached_later h le
example : ¬ check_1cd99d1303c2_44 20131231 ∧ check_1cd99d1303c2_44 20140101 := by
  unfold check_1cd99d1303c2_44 reached
  decide

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第三十八条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0fc8ef0cdff_38 := reached 20080101
theorem rule_f0fc8ef0cdff_38 (d : Nat) (h : check_f0fc8ef0cdff_38 d) (later : Nat) (le : d ≤ later) :
    check_f0fc8ef0cdff_38 later := reached_later h le
example : ¬ check_f0fc8ef0cdff_38 20071231 ∧ check_f0fc8ef0cdff_38 20080101 := by
  unfold check_f0fc8ef0cdff_38 reached
  decide

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第三十八条（节选）　本条例自1999年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7badb2e6bccf_38 := reached 19991201
theorem rule_7badb2e6bccf_38 (d : Nat) (h : check_7badb2e6bccf_38 d) (later : Nat) (le : d ≤ later) :
    check_7badb2e6bccf_38 later := reached_later h le
example : ¬ check_7badb2e6bccf_38 19991130 ∧ check_7badb2e6bccf_38 19991201 := by
  unfold check_7badb2e6bccf_38 reached
  decide

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第一百零二条（节选）　本条例自2026年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_691b26ad3739_102 := reached 20260301
theorem rule_691b26ad3739_102 (d : Nat) (h : check_691b26ad3739_102 d) (later : Nat) (le : d ≤ later) :
    check_691b26ad3739_102 later := reached_later h le
example : ¬ check_691b26ad3739_102 20260228 ∧ check_691b26ad3739_102 20260301 := by
  unfold check_691b26ad3739_102 reached
  decide

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第五十一条（节选）　本条例自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_df76a975640b_51 := reached 20041001
theorem rule_df76a975640b_51 (d : Nat) (h : check_df76a975640b_51 d) (later : Nat) (le : d ≤ later) :
    check_df76a975640b_51 later := reached_later h le
example : ¬ check_df76a975640b_51 20040930 ∧ check_df76a975640b_51 20041001 := by
  unfold check_df76a975640b_51 reached
  decide

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第五十五条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4568346432a9_55 := reached 20100301
theorem rule_4568346432a9_55 (d : Nat) (h : check_4568346432a9_55 d) (later : Nat) (le : d ≤ later) :
    check_4568346432a9_55 later := reached_later h le
example : ¬ check_4568346432a9_55 20100228 ∧ check_4568346432a9_55 20100301 := by
  unfold check_4568346432a9_55 reached
  decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第六十二条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_257d9f1ff3e6_62 := reached 20130101
theorem rule_257d9f1ff3e6_62 (d : Nat) (h : check_257d9f1ff3e6_62 d) (later : Nat) (le : d ≤ later) :
    check_257d9f1ff3e6_62 later := reached_later h le
example : ¬ check_257d9f1ff3e6_62 20121231 ∧ check_257d9f1ff3e6_62 20130101 := by
  unfold check_257d9f1ff3e6_62 reached
  decide

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第五十九条（节选）　本条例自2011年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5e5278600723_59 := reached 20110801
theorem rule_5e5278600723_59 (d : Nat) (h : check_5e5278600723_59 d) (later : Nat) (le : d ≤ later) :
    check_5e5278600723_59 later := reached_later h le
example : ¬ check_5e5278600723_59 20110731 ∧ check_5e5278600723_59 20110801 := by
  unfold check_5e5278600723_59 reached
  decide

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第四十六条（节选）　本条例自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87e005b3f4a7_46 := reached 20081001
theorem rule_87e005b3f4a7_46 (d : Nat) (h : check_87e005b3f4a7_46 d) (later : Nat) (le : d ≤ later) :
    check_87e005b3f4a7_46 later := reached_later h le
example : ¬ check_87e005b3f4a7_46 20080930 ∧ check_87e005b3f4a7_46 20081001 := by
  unfold check_87e005b3f4a7_46 reached
  decide

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第三十八条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_396681e8ad0c_38 := reached 20100101
theorem rule_396681e8ad0c_38 (d : Nat) (h : check_396681e8ad0c_38 d) (later : Nat) (le : d ≤ later) :
    check_396681e8ad0c_38 later := reached_later h le
example : ¬ check_396681e8ad0c_38 20091231 ∧ check_396681e8ad0c_38 20100101 := by
  unfold check_396681e8ad0c_38 reached
  decide

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第四十二条（节选）　本条例自1995年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_23b4da955db5_42 := reached 19951101
theorem rule_23b4da955db5_42 (d : Nat) (h : check_23b4da955db5_42 d) (later : Nat) (le : d ≤ later) :
    check_23b4da955db5_42 later := reached_later h le
example : ¬ check_23b4da955db5_42 19951031 ∧ check_23b4da955db5_42 19951101 := by
  unfold check_23b4da955db5_42 reached
  decide

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第三十二条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_479d8f8e07ee_32 := reached 20090101
theorem rule_479d8f8e07ee_32 (d : Nat) (h : check_479d8f8e07ee_32 d) (later : Nat) (le : d ≤ later) :
    check_479d8f8e07ee_32 later := reached_later h le
example : ¬ check_479d8f8e07ee_32 20081231 ∧ check_479d8f8e07ee_32 20090101 := by
  unfold check_479d8f8e07ee_32 reached
  decide

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第五十七条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9104310cc12f_57 := reached 20101001
theorem rule_9104310cc12f_57 (d : Nat) (h : check_9104310cc12f_57 d) (later : Nat) (le : d ≤ later) :
    check_9104310cc12f_57 later := reached_later h le
example : ¬ check_9104310cc12f_57 20100930 ∧ check_9104310cc12f_57 20101001 := by
  unfold check_9104310cc12f_57 reached
  decide

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文节选
第二十八条（节选）　本条例自2003年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_693524add130_28 := reached 20030301
theorem rule_693524add130_28 (d : Nat) (h : check_693524add130_28 d) (later : Nat) (le : d ≤ later) :
    check_693524add130_28 later := reached_later h le
example : ¬ check_693524add130_28 20030228 ∧ check_693524add130_28 20030301 := by
  unfold check_693524add130_28 reached
  decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第七十条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c4887704ab6_70 := reached 20220301
theorem rule_8c4887704ab6_70 (d : Nat) (h : check_8c4887704ab6_70 d) (later : Nat) (le : d ≤ later) :
    check_8c4887704ab6_70 later := reached_later h le
example : ¬ check_8c4887704ab6_70 20220228 ∧ check_8c4887704ab6_70 20220301 := by
  unfold check_8c4887704ab6_70 reached
  decide

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第三十条（节选）　本条例自2005年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_053fc9e6f8cb_30 := reached 20051001
theorem rule_053fc9e6f8cb_30 (d : Nat) (h : check_053fc9e6f8cb_30 d) (later : Nat) (le : d ≤ later) :
    check_053fc9e6f8cb_30 later := reached_later h le
example : ¬ check_053fc9e6f8cb_30 20050930 ∧ check_053fc9e6f8cb_30 20051001 := by
  unfold check_053fc9e6f8cb_30 reached
  decide

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第四十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3f887d66067d_46 (published day : Nat) := reached published day
theorem rule_3f887d66067d_46 (published d later : Nat) (h : check_3f887d66067d_46 published d) (le : d ≤ later) :
    check_3f887d66067d_46 published later := reached_later h le
example : ¬ check_3f887d66067d_46 20240229 20240228 := by
  unfold check_3f887d66067d_46 reached
  decide
example : check_3f887d66067d_46 20240229 20240229 ∧ check_3f887d66067d_46 20240229 20240301 := by
  unfold check_3f887d66067d_46 reached
  decide

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第二十九条（节选）　本条例自1999年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dbcb42a5546b_29 := reached 19990501
theorem rule_dbcb42a5546b_29 (d : Nat) (h : check_dbcb42a5546b_29 d) (later : Nat) (le : d ≤ later) :
    check_dbcb42a5546b_29 later := reached_later h le
example : ¬ check_dbcb42a5546b_29 19990430 ∧ check_dbcb42a5546b_29 19990501 := by
  unfold check_dbcb42a5546b_29 reached
  decide

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d8803f276de1_38 (published day : Nat) := reached published day
theorem rule_d8803f276de1_38 (published d later : Nat) (h : check_d8803f276de1_38 published d) (le : d ≤ later) :
    check_d8803f276de1_38 published later := reached_later h le
example : ¬ check_d8803f276de1_38 20240229 20240228 := by
  unfold check_d8803f276de1_38 reached
  decide
example : check_d8803f276de1_38 20240229 20240229 ∧ check_d8803f276de1_38 20240229 20240301 := by
  unfold check_d8803f276de1_38 reached
  decide

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第四十三条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3a4547c00b5_43 := reached 20020101
theorem rule_d3a4547c00b5_43 (d : Nat) (h : check_d3a4547c00b5_43 d) (later : Nat) (le : d ≤ later) :
    check_d3a4547c00b5_43 later := reached_later h le
example : ¬ check_d3a4547c00b5_43 20011231 ∧ check_d3a4547c00b5_43 20020101 := by
  unfold check_d3a4547c00b5_43 reached
  decide

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第二十八条（节选）　本办法自1995年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_79487aff9e8d_28 := reached 19950101
theorem rule_79487aff9e8d_28 (d : Nat) (h : check_79487aff9e8d_28 d) (later : Nat) (le : d ≤ later) :
    check_79487aff9e8d_28 later := reached_later h le
example : ¬ check_79487aff9e8d_28 19941231 ∧ check_79487aff9e8d_28 19950101 := by
  unfold check_79487aff9e8d_28 reached
  decide

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第六十九条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_044d9136fc0b_69 := reached 20250301
theorem rule_044d9136fc0b_69 (d : Nat) (h : check_044d9136fc0b_69 d) (later : Nat) (le : d ≤ later) :
    check_044d9136fc0b_69 later := reached_later h le
example : ¬ check_044d9136fc0b_69 20250228 ∧ check_044d9136fc0b_69 20250301 := by
  unfold check_044d9136fc0b_69 reached
  decide

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文节选
第二十条（节选）　本条例自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5dacc0773899_20 := reached 20081001
theorem rule_5dacc0773899_20 (d : Nat) (h : check_5dacc0773899_20 d) (later : Nat) (le : d ≤ later) :
    check_5dacc0773899_20 later := reached_later h le
example : ¬ check_5dacc0773899_20 20080930 ∧ check_5dacc0773899_20 20081001 := by
  unfold check_5dacc0773899_20 reached
  decide

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第三十四条（节选）　本条例自1997年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da4667a964d0_34 := reached 19970501
theorem rule_da4667a964d0_34 (d : Nat) (h : check_da4667a964d0_34 d) (later : Nat) (le : d ≤ later) :
    check_da4667a964d0_34 later := reached_later h le
example : ¬ check_da4667a964d0_34 19970430 ∧ check_da4667a964d0_34 19970501 := by
  unfold check_da4667a964d0_34 reached
  decide

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第六十八条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e299141fd178_68 := reached 20211001
theorem rule_e299141fd178_68 (d : Nat) (h : check_e299141fd178_68 d) (later : Nat) (le : d ≤ later) :
    check_e299141fd178_68 later := reached_later h le
example : ¬ check_e299141fd178_68 20210930 ∧ check_e299141fd178_68 20211001 := by
  unfold check_e299141fd178_68 reached
  decide

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第九十八条（节选）　本条例自2016年1月31日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8f72b9c1c125_98 := reached 20160131
theorem rule_8f72b9c1c125_98 (d : Nat) (h : check_8f72b9c1c125_98 d) (later : Nat) (le : d ≤ later) :
    check_8f72b9c1c125_98 later := reached_later h le
example : ¬ check_8f72b9c1c125_98 20160130 ∧ check_8f72b9c1c125_98 20160131 := by
  unfold check_8f72b9c1c125_98 reached
  decide

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a94fb1f6351_44 (published day : Nat) := reached published day
theorem rule_0a94fb1f6351_44 (published d later : Nat) (h : check_0a94fb1f6351_44 published d) (le : d ≤ later) :
    check_0a94fb1f6351_44 published later := reached_later h le
example : ¬ check_0a94fb1f6351_44 20240229 20240228 := by
  unfold check_0a94fb1f6351_44 reached
  decide
example : check_0a94fb1f6351_44 20240229 20240229 ∧ check_0a94fb1f6351_44 20240229 20240301 := by
  unfold check_0a94fb1f6351_44 reached
  decide

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第四十二条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c9dd69faef50_42 := reached 20120701
theorem rule_c9dd69faef50_42 (d : Nat) (h : check_c9dd69faef50_42 d) (later : Nat) (le : d ≤ later) :
    check_c9dd69faef50_42 later := reached_later h le
example : ¬ check_c9dd69faef50_42 20120630 ∧ check_c9dd69faef50_42 20120701 := by
  unfold check_c9dd69faef50_42 reached
  decide

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第四十五条（节选）　本条例自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_05959a896a9e_45 := reached 20021001
theorem rule_05959a896a9e_45 (d : Nat) (h : check_05959a896a9e_45 d) (later : Nat) (le : d ≤ later) :
    check_05959a896a9e_45 later := reached_later h le
example : ¬ check_05959a896a9e_45 20020930 ∧ check_05959a896a9e_45 20021001 := by
  unfold check_05959a896a9e_45 reached
  decide

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第五十九条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_169e13b00238_59 (published day : Nat) := reached published day
theorem rule_169e13b00238_59 (published d later : Nat) (h : check_169e13b00238_59 published d) (le : d ≤ later) :
    check_169e13b00238_59 published later := reached_later h le
example : ¬ check_169e13b00238_59 20240229 20240228 := by
  unfold check_169e13b00238_59 reached
  decide
example : check_169e13b00238_59 20240229 20240229 ∧ check_169e13b00238_59 20240229 20240301 := by
  unfold check_169e13b00238_59 reached
  decide

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第五十四条（节选）　本条例自2025年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3cca5c803ff5_54 := reached 20250201
theorem rule_3cca5c803ff5_54 (d : Nat) (h : check_3cca5c803ff5_54 d) (later : Nat) (le : d ≤ later) :
    check_3cca5c803ff5_54 later := reached_later h le
example : ¬ check_3cca5c803ff5_54 20250131 ∧ check_3cca5c803ff5_54 20250201 := by
  unfold check_3cca5c803ff5_54 reached
  decide

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第三十六条（节选）　本条例自1999年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f35c2731f1ab_36 := reached 19991201
theorem rule_f35c2731f1ab_36 (d : Nat) (h : check_f35c2731f1ab_36 d) (later : Nat) (le : d ≤ later) :
    check_f35c2731f1ab_36 later := reached_later h le
example : ¬ check_f35c2731f1ab_36 19991130 ∧ check_f35c2731f1ab_36 19991201 := by
  unfold check_f35c2731f1ab_36 reached
  decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第八十条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_770015c23e98_80 := reached 20180301
theorem rule_770015c23e98_80 (d : Nat) (h : check_770015c23e98_80 d) (later : Nat) (le : d ≤ later) :
    check_770015c23e98_80 later := reached_later h le
example : ¬ check_770015c23e98_80 20180228 ∧ check_770015c23e98_80 20180301 := by
  unfold check_770015c23e98_80 reached
  decide

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第四十三条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7cb307de9bd4_43 := reached 20250301
theorem rule_7cb307de9bd4_43 (d : Nat) (h : check_7cb307de9bd4_43 d) (later : Nat) (le : d ≤ later) :
    check_7cb307de9bd4_43 later := reached_later h le
example : ¬ check_7cb307de9bd4_43 20250228 ∧ check_7cb307de9bd4_43 20250301 := by
  unfold check_7cb307de9bd4_43 reached
  decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第六十四条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7112b0c8b543_64 := reached 20191001
theorem rule_7112b0c8b543_64 (d : Nat) (h : check_7112b0c8b543_64 d) (later : Nat) (le : d ≤ later) :
    check_7112b0c8b543_64 later := reached_later h le
example : ¬ check_7112b0c8b543_64 20190930 ∧ check_7112b0c8b543_64 20191001 := by
  unfold check_7112b0c8b543_64 reached
  decide

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第三十七条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76fb7f13717f_37 := reached 20211001
theorem rule_76fb7f13717f_37 (d : Nat) (h : check_76fb7f13717f_37 d) (later : Nat) (le : d ≤ later) :
    check_76fb7f13717f_37 later := reached_later h le
example : ¬ check_76fb7f13717f_37 20210930 ∧ check_76fb7f13717f_37 20211001 := by
  unfold check_76fb7f13717f_37 reached
  decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第六十九条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ac7202f8442_69 := reached 20200301
theorem rule_8ac7202f8442_69 (d : Nat) (h : check_8ac7202f8442_69 d) (later : Nat) (le : d ≤ later) :
    check_8ac7202f8442_69 later := reached_later h le
example : ¬ check_8ac7202f8442_69 20200229 ∧ check_8ac7202f8442_69 20200301 := by
  unfold check_8ac7202f8442_69 reached
  decide

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第六十五条（节选）　本办法自2013年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f5560a58513_65 := reached 20130901
theorem rule_4f5560a58513_65 (d : Nat) (h : check_4f5560a58513_65 d) (later : Nat) (le : d ≤ later) :
    check_4f5560a58513_65 later := reached_later h le
example : ¬ check_4f5560a58513_65 20130831 ∧ check_4f5560a58513_65 20130901 := by
  unfold check_4f5560a58513_65 reached
  decide

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第四十条（节选）　本办法自2000年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_40d2b33f9872_40 := reached 20001101
theorem rule_40d2b33f9872_40 (d : Nat) (h : check_40d2b33f9872_40 d) (later : Nat) (le : d ≤ later) :
    check_40d2b33f9872_40 later := reached_later h le
example : ¬ check_40d2b33f9872_40 20001031 ∧ check_40d2b33f9872_40 20001101 := by
  unfold check_40d2b33f9872_40 reached
  decide

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第三十四条（节选）　本办法自1998年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d12e171e09d9_34 := reached 19981001
theorem rule_d12e171e09d9_34 (d : Nat) (h : check_d12e171e09d9_34 d) (later : Nat) (le : d ≤ later) :
    check_d12e171e09d9_34 later := reached_later h le
example : ¬ check_d12e171e09d9_34 19980930 ∧ check_d12e171e09d9_34 19981001 := by
  unfold check_d12e171e09d9_34 reached
  decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第五十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f1c7849e8b92_54 (published day : Nat) := reached published day
theorem rule_f1c7849e8b92_54 (published d later : Nat) (h : check_f1c7849e8b92_54 published d) (le : d ≤ later) :
    check_f1c7849e8b92_54 published later := reached_later h le
example : ¬ check_f1c7849e8b92_54 20240229 20240228 := by
  unfold check_f1c7849e8b92_54 reached
  decide
example : check_f1c7849e8b92_54 20240229 20240229 ∧ check_f1c7849e8b92_54 20240229 20240301 := by
  unfold check_f1c7849e8b92_54 reached
  decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第五十九条（节选）　本细则自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e172c3ca7463_59 := reached 20211101
theorem rule_e172c3ca7463_59 (d : Nat) (h : check_e172c3ca7463_59 d) (later : Nat) (le : d ≤ later) :
    check_e172c3ca7463_59 later := reached_later h le
example : ¬ check_e172c3ca7463_59 20211031 ∧ check_e172c3ca7463_59 20211101 := by
  unfold check_e172c3ca7463_59 reached
  decide

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第三十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_961dcc051eac_33 (published day : Nat) := reached published day
theorem rule_961dcc051eac_33 (published d later : Nat) (h : check_961dcc051eac_33 published d) (le : d ≤ later) :
    check_961dcc051eac_33 published later := reached_later h le
example : ¬ check_961dcc051eac_33 20240229 20240228 := by
  unfold check_961dcc051eac_33 reached
  decide
example : check_961dcc051eac_33 20240229 20240229 ∧ check_961dcc051eac_33 20240229 20240301 := by
  unfold check_961dcc051eac_33 reached
  decide

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第四十八条（节选）　本办法自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b94ffa642ef2_48 := reached 20131001
theorem rule_b94ffa642ef2_48 (d : Nat) (h : check_b94ffa642ef2_48 d) (later : Nat) (le : d ≤ later) :
    check_b94ffa642ef2_48 later := reached_later h le
example : ¬ check_b94ffa642ef2_48 20130930 ∧ check_b94ffa642ef2_48 20131001 := by
  unfold check_b94ffa642ef2_48 reached
  decide

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第二十五条（节选）　本办法自1997年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ff30bc3e53e_25 := reached 19970401
theorem rule_2ff30bc3e53e_25 (d : Nat) (h : check_2ff30bc3e53e_25 d) (later : Nat) (le : d ≤ later) :
    check_2ff30bc3e53e_25 later := reached_later h le
example : ¬ check_2ff30bc3e53e_25 19970331 ∧ check_2ff30bc3e53e_25 19970401 := by
  unfold check_2ff30bc3e53e_25 reached
  decide

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第七十三条（节选）　本办法自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_139da42093eb_73 := reached 20251001
theorem rule_139da42093eb_73 (d : Nat) (h : check_139da42093eb_73 d) (later : Nat) (le : d ≤ later) :
    check_139da42093eb_73 later := reached_later h le
example : ¬ check_139da42093eb_73 20250930 ∧ check_139da42093eb_73 20251001 := by
  unfold check_139da42093eb_73 reached
  decide

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第七十四条（节选）　本办法自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c587b7d92cc5_74 := reached 20240101
theorem rule_c587b7d92cc5_74 (d : Nat) (h : check_c587b7d92cc5_74 d) (later : Nat) (le : d ≤ later) :
    check_c587b7d92cc5_74 later := reached_later h le
example : ¬ check_c587b7d92cc5_74 20231231 ∧ check_c587b7d92cc5_74 20240101 := by
  unfold check_c587b7d92cc5_74 reached
  decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第七十八条（节选）　本办法自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dfa23be1148e_78 := reached 20101201
theorem rule_dfa23be1148e_78 (d : Nat) (h : check_dfa23be1148e_78 d) (later : Nat) (le : d ≤ later) :
    check_dfa23be1148e_78 later := reached_later h le
example : ¬ check_dfa23be1148e_78 20101130 ∧ check_dfa23be1148e_78 20101201 := by
  unfold check_dfa23be1148e_78 reached
  decide

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第三十四条（节选）　本办法自2008年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cdbfca7e26ee_34 := reached 20081101
theorem rule_cdbfca7e26ee_34 (d : Nat) (h : check_cdbfca7e26ee_34 d) (later : Nat) (le : d ≤ later) :
    check_cdbfca7e26ee_34 later := reached_later h le
example : ¬ check_cdbfca7e26ee_34 20081031 ∧ check_cdbfca7e26ee_34 20081101 := by
  unfold check_cdbfca7e26ee_34 reached
  decide

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第二十九条（节选）　本办法自2005年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89606e9ec8ea_29 := reached 20051001
theorem rule_89606e9ec8ea_29 (d : Nat) (h : check_89606e9ec8ea_29 d) (later : Nat) (le : d ≤ later) :
    check_89606e9ec8ea_29 later := reached_later h le
example : ¬ check_89606e9ec8ea_29 20050930 ∧ check_89606e9ec8ea_29 20051001 := by
  unfold check_89606e9ec8ea_29 reached
  decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第六十条（节选）　本办法自2003年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25a91bd07b24_60 := reached 20030301
theorem rule_25a91bd07b24_60 (d : Nat) (h : check_25a91bd07b24_60 d) (later : Nat) (le : d ≤ later) :
    check_25a91bd07b24_60 later := reached_later h le
example : ¬ check_25a91bd07b24_60 20030228 ∧ check_25a91bd07b24_60 20030301 := by
  unfold check_25a91bd07b24_60 reached
  decide

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第三十六条（节选）　本办法自1996年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b1068a9293d_36 := reached 19960101
theorem rule_4b1068a9293d_36 (d : Nat) (h : check_4b1068a9293d_36 d) (later : Nat) (le : d ≤ later) :
    check_4b1068a9293d_36 later := reached_later h le
example : ¬ check_4b1068a9293d_36 19951231 ∧ check_4b1068a9293d_36 19960101 := by
  unfold check_4b1068a9293d_36 reached
  decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第七十条（节选）　本办法自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25ba3f7da0ea_70 := reached 20101001
theorem rule_25ba3f7da0ea_70 (d : Nat) (h : check_25ba3f7da0ea_70 d) (later : Nat) (le : d ≤ later) :
    check_25ba3f7da0ea_70 later := reached_later h le
example : ¬ check_25ba3f7da0ea_70 20100930 ∧ check_25ba3f7da0ea_70 20101001 := by
  unfold check_25ba3f7da0ea_70 reached
  decide

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第五十一条（节选）　本办法自2001年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e22dfacb51db_51 := reached 20010501
theorem rule_e22dfacb51db_51 (d : Nat) (h : check_e22dfacb51db_51 d) (later : Nat) (le : d ≤ later) :
    check_e22dfacb51db_51 later := reached_later h le
example : ¬ check_e22dfacb51db_51 20010430 ∧ check_e22dfacb51db_51 20010501 := by
  unfold check_e22dfacb51db_51 reached
  decide

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第四十八条（节选）　本办法自1993年5月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69a281abd2c7_48 := reached 19930515
theorem rule_69a281abd2c7_48 (d : Nat) (h : check_69a281abd2c7_48 d) (later : Nat) (le : d ≤ later) :
    check_69a281abd2c7_48 later := reached_later h le
example : ¬ check_69a281abd2c7_48 19930514 ∧ check_69a281abd2c7_48 19930515 := by
  unfold check_69a281abd2c7_48 reached
  decide

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第四十八条（节选）　本办法自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b68b592b27e_48 := reached 20141201
theorem rule_2b68b592b27e_48 (d : Nat) (h : check_2b68b592b27e_48 d) (later : Nat) (le : d ≤ later) :
    check_2b68b592b27e_48 later := reached_later h le
example : ¬ check_2b68b592b27e_48 20141130 ∧ check_2b68b592b27e_48 20141201 := by
  unfold check_2b68b592b27e_48 reached
  decide

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第四十六条（节选）　本办法自2006年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3241d34b8d9a_46 := reached 20060801
theorem rule_3241d34b8d9a_46 (d : Nat) (h : check_3241d34b8d9a_46 d) (later : Nat) (le : d ≤ later) :
    check_3241d34b8d9a_46 later := reached_later h le
example : ¬ check_3241d34b8d9a_46 20060731 ∧ check_3241d34b8d9a_46 20060801 := by
  unfold check_3241d34b8d9a_46 reached
  decide

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第五十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ecc53321c72_53 (published day : Nat) := reached published day
theorem rule_6ecc53321c72_53 (published d later : Nat) (h : check_6ecc53321c72_53 published d) (le : d ≤ later) :
    check_6ecc53321c72_53 published later := reached_later h le
example : ¬ check_6ecc53321c72_53 20240229 20240228 := by
  unfold check_6ecc53321c72_53 reached
  decide
example : check_6ecc53321c72_53 20240229 20240229 ∧ check_6ecc53321c72_53 20240229 20240301 := by
  unfold check_6ecc53321c72_53 reached
  decide

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第二十八条（节选）　本办法自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_58f859f8a158_28 := reached 20040701
theorem rule_58f859f8a158_28 (d : Nat) (h : check_58f859f8a158_28 d) (later : Nat) (le : d ≤ later) :
    check_58f859f8a158_28 later := reached_later h le
example : ¬ check_58f859f8a158_28 20040630 ∧ check_58f859f8a158_28 20040701 := by
  unfold check_58f859f8a158_28 reached
  decide

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第二十三条（节选）　本办法自1996年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43d84fba478b_23 := reached 19960801
theorem rule_43d84fba478b_23 (d : Nat) (h : check_43d84fba478b_23 d) (later : Nat) (le : d ≤ later) :
    check_43d84fba478b_23 later := reached_later h le
example : ¬ check_43d84fba478b_23 19960731 ∧ check_43d84fba478b_23 19960801 := by
  unfold check_43d84fba478b_23 reached
  decide

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第五十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_07f843d22685_53 (published day : Nat) := reached published day
theorem rule_07f843d22685_53 (published d later : Nat) (h : check_07f843d22685_53 published d) (le : d ≤ later) :
    check_07f843d22685_53 published later := reached_later h le
example : ¬ check_07f843d22685_53 20240229 20240228 := by
  unfold check_07f843d22685_53 reached
  decide
example : check_07f843d22685_53 20240229 20240229 ∧ check_07f843d22685_53 20240229 20240301 := by
  unfold check_07f843d22685_53 reached
  decide

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第五十七条（节选）　本条例自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4e74e50d9c5_57 := reached 20090501
theorem rule_c4e74e50d9c5_57 (d : Nat) (h : check_c4e74e50d9c5_57 d) (later : Nat) (le : d ≤ later) :
    check_c4e74e50d9c5_57 later := reached_later h le
example : ¬ check_c4e74e50d9c5_57 20090430 ∧ check_c4e74e50d9c5_57 20090501 := by
  unfold check_c4e74e50d9c5_57 reached
  decide

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第六十一条（节选）　本条例自2026年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c347c7af640_61 := reached 20261001
theorem rule_8c347c7af640_61 (d : Nat) (h : check_8c347c7af640_61 d) (later : Nat) (le : d ≤ later) :
    check_8c347c7af640_61 later := reached_later h le
example : ¬ check_8c347c7af640_61 20260930 ∧ check_8c347c7af640_61 20261001 := by
  unfold check_8c347c7af640_61 reached
  decide

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第五十九条（节选）　本条例自1997年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea0cb3dc4372_59 := reached 19970701
theorem rule_ea0cb3dc4372_59 (d : Nat) (h : check_ea0cb3dc4372_59 d) (later : Nat) (le : d ≤ later) :
    check_ea0cb3dc4372_59 later := reached_later h le
example : ¬ check_ea0cb3dc4372_59 19970630 ∧ check_ea0cb3dc4372_59 19970701 := by
  unfold check_ea0cb3dc4372_59 reached
  decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第六十五条（节选）　本条例自2026年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e283fb819b8_65 := reached 20260301
theorem rule_7e283fb819b8_65 (d : Nat) (h : check_7e283fb819b8_65 d) (later : Nat) (le : d ≤ later) :
    check_7e283fb819b8_65 later := reached_later h le
example : ¬ check_7e283fb819b8_65 20260228 ∧ check_7e283fb819b8_65 20260301 := by
  unfold check_7e283fb819b8_65 reached
  decide

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第五十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_904001405ac8_54 (published day : Nat) := reached published day
theorem rule_904001405ac8_54 (published d later : Nat) (h : check_904001405ac8_54 published d) (le : d ≤ later) :
    check_904001405ac8_54 published later := reached_later h le
example : ¬ check_904001405ac8_54 20240229 20240228 := by
  unfold check_904001405ac8_54 reached
  decide
example : check_904001405ac8_54 20240229 20240229 ∧ check_904001405ac8_54 20240229 20240301 := by
  unfold check_904001405ac8_54 reached
  decide

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第六十九条（节选）　本条例自2024年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1674a4dea68b_69 := reached 20240301
theorem rule_1674a4dea68b_69 (d : Nat) (h : check_1674a4dea68b_69 d) (later : Nat) (le : d ≤ later) :
    check_1674a4dea68b_69 later := reached_later h le
example : ¬ check_1674a4dea68b_69 20240229 ∧ check_1674a4dea68b_69 20240301 := by
  unfold check_1674a4dea68b_69 reached
  decide

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第二十八条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56719b7be624_28 := reached 20101001
theorem rule_56719b7be624_28 (d : Nat) (h : check_56719b7be624_28 d) (later : Nat) (le : d ≤ later) :
    check_56719b7be624_28 later := reached_later h le
example : ¬ check_56719b7be624_28 20100930 ∧ check_56719b7be624_28 20101001 := by
  unfold check_56719b7be624_28 reached
  decide

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第五十条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84b20201eed3_50 := reached 20260101
theorem rule_84b20201eed3_50 (d : Nat) (h : check_84b20201eed3_50 d) (later : Nat) (le : d ≤ later) :
    check_84b20201eed3_50 later := reached_later h le
example : ¬ check_84b20201eed3_50 20251231 ∧ check_84b20201eed3_50 20260101 := by
  unfold check_84b20201eed3_50 reached
  decide

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第三十二条（节选）　本条例自1994年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d08c58887238_32 := reached 19940801
theorem rule_d08c58887238_32 (d : Nat) (h : check_d08c58887238_32 d) (later : Nat) (le : d ≤ later) :
    check_d08c58887238_32 later := reached_later h le
example : ¬ check_d08c58887238_32 19940731 ∧ check_d08c58887238_32 19940801 := by
  unfold check_d08c58887238_32 reached
  decide

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第四十五条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53c7c4463d2e_45 := reached 20100101
theorem rule_53c7c4463d2e_45 (d : Nat) (h : check_53c7c4463d2e_45 d) (later : Nat) (le : d ≤ later) :
    check_53c7c4463d2e_45 later := reached_later h le
example : ¬ check_53c7c4463d2e_45 20091231 ∧ check_53c7c4463d2e_45 20100101 := by
  unfold check_53c7c4463d2e_45 reached
  decide

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第四十六条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9862573d194_46 := reached 20140501
theorem rule_f9862573d194_46 (d : Nat) (h : check_f9862573d194_46 d) (later : Nat) (le : d ≤ later) :
    check_f9862573d194_46 later := reached_later h le
example : ¬ check_f9862573d194_46 20140430 ∧ check_f9862573d194_46 20140501 := by
  unfold check_f9862573d194_46 reached
  decide

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第五十三条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ac54bbdeaf28_53 := reached 20210101
theorem rule_ac54bbdeaf28_53 (d : Nat) (h : check_ac54bbdeaf28_53 d) (later : Nat) (le : d ≤ later) :
    check_ac54bbdeaf28_53 later := reached_later h le
example : ¬ check_ac54bbdeaf28_53 20201231 ∧ check_ac54bbdeaf28_53 20210101 := by
  unfold check_ac54bbdeaf28_53 reached
  decide

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第二十三条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_380f58847a3a_23 := reached 20080101
theorem rule_380f58847a3a_23 (d : Nat) (h : check_380f58847a3a_23 d) (later : Nat) (le : d ≤ later) :
    check_380f58847a3a_23 later := reached_later h le
example : ¬ check_380f58847a3a_23 20071231 ∧ check_380f58847a3a_23 20080101 := by
  unfold check_380f58847a3a_23 reached
  decide

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第一百零三条（节选）　本条例自2020年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a12a0ee0679_103 := reached 20200401
theorem rule_3a12a0ee0679_103 (d : Nat) (h : check_3a12a0ee0679_103 d) (later : Nat) (le : d ≤ later) :
    check_3a12a0ee0679_103 later := reached_later h le
example : ¬ check_3a12a0ee0679_103 20200331 ∧ check_3a12a0ee0679_103 20200401 := by
  unfold check_3a12a0ee0679_103 reached
  decide

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第六十八条（节选）　本条例自2024年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fdb00678f43a_68 := reached 20240901
theorem rule_fdb00678f43a_68 (d : Nat) (h : check_fdb00678f43a_68 d) (later : Nat) (le : d ≤ later) :
    check_fdb00678f43a_68 later := reached_later h le
example : ¬ check_fdb00678f43a_68 20240831 ∧ check_fdb00678f43a_68 20240901 := by
  unfold check_fdb00678f43a_68 reached
  decide

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第四十二条（节选）　本条例自1999年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d27e3fa95473_42 := reached 19990701
theorem rule_d27e3fa95473_42 (d : Nat) (h : check_d27e3fa95473_42 d) (later : Nat) (le : d ≤ later) :
    check_d27e3fa95473_42 later := reached_later h le
example : ¬ check_d27e3fa95473_42 19990630 ∧ check_d27e3fa95473_42 19990701 := by
  unfold check_d27e3fa95473_42 reached
  decide

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第六十五条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_072672fd3846_65 := reached 20241001
theorem rule_072672fd3846_65 (d : Nat) (h : check_072672fd3846_65 d) (later : Nat) (le : d ≤ later) :
    check_072672fd3846_65 later := reached_later h le
example : ¬ check_072672fd3846_65 20240930 ∧ check_072672fd3846_65 20241001 := by
  unfold check_072672fd3846_65 reached
  decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第四十七条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af5eaa2da33e_47 := reached 20120101
theorem rule_af5eaa2da33e_47 (d : Nat) (h : check_af5eaa2da33e_47 d) (later : Nat) (le : d ≤ later) :
    check_af5eaa2da33e_47 later := reached_later h le
example : ¬ check_af5eaa2da33e_47 20111231 ∧ check_af5eaa2da33e_47 20120101 := by
  unfold check_af5eaa2da33e_47 reached
  decide

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第四十六条（节选）　本办法自1999年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64bafba1d763_46 := reached 19991201
theorem rule_64bafba1d763_46 (d : Nat) (h : check_64bafba1d763_46 d) (later : Nat) (le : d ≤ later) :
    check_64bafba1d763_46 later := reached_later h le
example : ¬ check_64bafba1d763_46 19991130 ∧ check_64bafba1d763_46 19991201 := by
  unfold check_64bafba1d763_46 reached
  decide

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第三十八条（节选）　本条例自1995年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2026acef7d8_38 := reached 19951001
theorem rule_e2026acef7d8_38 (d : Nat) (h : check_e2026acef7d8_38 d) (later : Nat) (le : d ≤ later) :
    check_e2026acef7d8_38 later := reached_later h le
example : ¬ check_e2026acef7d8_38 19950930 ∧ check_e2026acef7d8_38 19951001 := by
  unfold check_e2026acef7d8_38 reached
  decide

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第二十四条（节选）　本条例自1999年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94404d7f15c9_24 := reached 19990201
theorem rule_94404d7f15c9_24 (d : Nat) (h : check_94404d7f15c9_24 d) (later : Nat) (le : d ≤ later) :
    check_94404d7f15c9_24 later := reached_later h le
example : ¬ check_94404d7f15c9_24 19990131 ∧ check_94404d7f15c9_24 19990201 := by
  unfold check_94404d7f15c9_24 reached
  decide

end LocalLaw.Supplement
