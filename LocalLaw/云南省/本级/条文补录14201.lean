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

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第三十条（节选）　本条例自2005年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_66a9e790836c_30 := reached 20050701
theorem rule_66a9e790836c_30 (d : Nat) (h : check_66a9e790836c_30 d) (later : Nat) (le : d ≤ later) :
    check_66a9e790836c_30 later := reached_later h le
example : ¬ check_66a9e790836c_30 20050630 ∧ check_66a9e790836c_30 20050701 := by
  unfold check_66a9e790836c_30 reached
  decide

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第二十三条（节选）　本条例自2000年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d91c83b2b61_23 := reached 20000101
theorem rule_8d91c83b2b61_23 (d : Nat) (h : check_8d91c83b2b61_23 d) (later : Nat) (le : d ≤ later) :
    check_8d91c83b2b61_23 later := reached_later h le
example : ¬ check_8d91c83b2b61_23 19991231 ∧ check_8d91c83b2b61_23 20000101 := by
  unfold check_8d91c83b2b61_23 reached
  decide

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第四十条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8db0bf5a8a17_40 := reached 20130301
theorem rule_8db0bf5a8a17_40 (d : Nat) (h : check_8db0bf5a8a17_40 d) (later : Nat) (le : d ≤ later) :
    check_8db0bf5a8a17_40 later := reached_later h le
example : ¬ check_8db0bf5a8a17_40 20130228 ∧ check_8db0bf5a8a17_40 20130301 := by
  unfold check_8db0bf5a8a17_40 reached
  decide

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ba4a75d5e8c_37 (published day : Nat) := reached published day
theorem rule_0ba4a75d5e8c_37 (published d later : Nat) (h : check_0ba4a75d5e8c_37 published d) (le : d ≤ later) :
    check_0ba4a75d5e8c_37 published later := reached_later h le
example : ¬ check_0ba4a75d5e8c_37 20240229 20240228 := by
  unfold check_0ba4a75d5e8c_37 reached
  decide
example : check_0ba4a75d5e8c_37 20240229 20240229 ∧ check_0ba4a75d5e8c_37 20240229 20240301 := by
  unfold check_0ba4a75d5e8c_37 reached
  decide

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第五十条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c7f832d92d2_50 := reached 20211001
theorem rule_4c7f832d92d2_50 (d : Nat) (h : check_4c7f832d92d2_50 d) (later : Nat) (le : d ≤ later) :
    check_4c7f832d92d2_50 later := reached_later h le
example : ¬ check_4c7f832d92d2_50 20210930 ∧ check_4c7f832d92d2_50 20211001 := by
  unfold check_4c7f832d92d2_50 reached
  decide

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第三十五条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94c6a4fb732b_35 := reached 20060301
theorem rule_94c6a4fb732b_35 (d : Nat) (h : check_94c6a4fb732b_35 d) (later : Nat) (le : d ≤ later) :
    check_94c6a4fb732b_35 later := reached_later h le
example : ¬ check_94c6a4fb732b_35 20060228 ∧ check_94c6a4fb732b_35 20060301 := by
  unfold check_94c6a4fb732b_35 reached
  decide

/- 《云南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e090971f77
原文节选
第十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5ca48b12460_13 (published day : Nat) := reached published day
theorem rule_d5ca48b12460_13 (published d later : Nat) (h : check_d5ca48b12460_13 published d) (le : d ≤ later) :
    check_d5ca48b12460_13 published later := reached_later h le
example : ¬ check_d5ca48b12460_13 20240229 20240228 := by
  unfold check_d5ca48b12460_13 reached
  decide
example : check_d5ca48b12460_13 20240229 20240229 ∧ check_d5ca48b12460_13 20240229 20240301 := by
  unfold check_d5ca48b12460_13 reached
  decide

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第三十八条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_59a511bca632_38 := reached 20140101
theorem rule_59a511bca632_38 (d : Nat) (h : check_59a511bca632_38 d) (later : Nat) (le : d ≤ later) :
    check_59a511bca632_38 later := reached_later h le
example : ¬ check_59a511bca632_38 20131231 ∧ check_59a511bca632_38 20140101 := by
  unfold check_59a511bca632_38 reached
  decide

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a038fca6cae9_29 (published day : Nat) := reached published day
theorem rule_a038fca6cae9_29 (published d later : Nat) (h : check_a038fca6cae9_29 published d) (le : d ≤ later) :
    check_a038fca6cae9_29 published later := reached_later h le
example : ¬ check_a038fca6cae9_29 20240229 20240228 := by
  unfold check_a038fca6cae9_29 reached
  decide
example : check_a038fca6cae9_29 20240229 20240229 ∧ check_a038fca6cae9_29 20240229 20240301 := by
  unfold check_a038fca6cae9_29 reached
  decide

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f5246af47fb_27 (published day : Nat) := reached published day
theorem rule_0f5246af47fb_27 (published d later : Nat) (h : check_0f5246af47fb_27 published d) (le : d ≤ later) :
    check_0f5246af47fb_27 published later := reached_later h le
example : ¬ check_0f5246af47fb_27 20240229 20240228 := by
  unfold check_0f5246af47fb_27 reached
  decide
example : check_0f5246af47fb_27 20240229 20240229 ∧ check_0f5246af47fb_27 20240229 20240301 := by
  unfold check_0f5246af47fb_27 reached
  decide

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第三十二条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f96a3e24ac96_32 := reached 20070101
theorem rule_f96a3e24ac96_32 (d : Nat) (h : check_f96a3e24ac96_32 d) (later : Nat) (le : d ≤ later) :
    check_f96a3e24ac96_32 later := reached_later h le
example : ¬ check_f96a3e24ac96_32 20061231 ∧ check_f96a3e24ac96_32 20070101 := by
  unfold check_f96a3e24ac96_32 reached
  decide

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第二十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e9109e2158a0_20 (published day : Nat) := reached published day
theorem rule_e9109e2158a0_20 (published d later : Nat) (h : check_e9109e2158a0_20 published d) (le : d ≤ later) :
    check_e9109e2158a0_20 published later := reached_later h le
example : ¬ check_e9109e2158a0_20 20240229 20240228 := by
  unfold check_e9109e2158a0_20 reached
  decide
example : check_e9109e2158a0_20 20240229 20240229 ∧ check_e9109e2158a0_20 20240229 20240301 := by
  unfold check_e9109e2158a0_20 reached
  decide

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第七十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_97c3cc85b930_73 (published day : Nat) := reached published day
theorem rule_97c3cc85b930_73 (published d later : Nat) (h : check_97c3cc85b930_73 published d) (le : d ≤ later) :
    check_97c3cc85b930_73 published later := reached_later h le
example : ¬ check_97c3cc85b930_73 20240229 20240228 := by
  unfold check_97c3cc85b930_73 reached
  decide
example : check_97c3cc85b930_73 20240229 20240229 ∧ check_97c3cc85b930_73 20240229 20240301 := by
  unfold check_97c3cc85b930_73 reached
  decide

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第三十二条（节选）　本办法自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_07c036b9f43e_32 := reached 20221101
theorem rule_07c036b9f43e_32 (d : Nat) (h : check_07c036b9f43e_32 d) (later : Nat) (le : d ≤ later) :
    check_07c036b9f43e_32 later := reached_later h le
example : ¬ check_07c036b9f43e_32 20221031 ∧ check_07c036b9f43e_32 20221101 := by
  unfold check_07c036b9f43e_32 reached
  decide

/- 《云南省人民代表大会常务委员会关于政府规章设定罚款限额的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd02c81bca
原文节选
第五条（节选）　本规定自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a905e253c3d_5 := reached 20160601
theorem rule_4a905e253c3d_5 (d : Nat) (h : check_4a905e253c3d_5 d) (later : Nat) (le : d ≤ later) :
    check_4a905e253c3d_5 later := reached_later h le
example : ¬ check_4a905e253c3d_5 20160531 ∧ check_4a905e253c3d_5 20160601 := by
  unfold check_4a905e253c3d_5 reached
  decide

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第三十条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_45e8c844b237_30 := reached 20120701
theorem rule_45e8c844b237_30 (d : Nat) (h : check_45e8c844b237_30 d) (later : Nat) (le : d ≤ later) :
    check_45e8c844b237_30 later := reached_later h le
example : ¬ check_45e8c844b237_30 20120630 ∧ check_45e8c844b237_30 20120701 := by
  unfold check_45e8c844b237_30 reached
  decide

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_801d57c97d13_19 (published day : Nat) := reached published day
theorem rule_801d57c97d13_19 (published d later : Nat) (h : check_801d57c97d13_19 published d) (le : d ≤ later) :
    check_801d57c97d13_19 published later := reached_later h le
example : ¬ check_801d57c97d13_19 20240229 20240228 := by
  unfold check_801d57c97d13_19 reached
  decide
example : check_801d57c97d13_19 20240229 20240229 ∧ check_801d57c97d13_19 20240229 20240301 := by
  unfold check_801d57c97d13_19 reached
  decide

/- 《云南省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284451d203c1
原文节选
第十五条（节选）　本规定自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0669701bbd59_15 := reached 20160101
theorem rule_0669701bbd59_15 (d : Nat) (h : check_0669701bbd59_15 d) (later : Nat) (le : d ≤ later) :
    check_0669701bbd59_15 later := reached_later h le
example : ¬ check_0669701bbd59_15 20151231 ∧ check_0669701bbd59_15 20160101 := by
  unfold check_0669701bbd59_15 reached
  decide

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第四十九条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3160e2171dd0_49 (published day : Nat) := reached published day
theorem rule_3160e2171dd0_49 (published d later : Nat) (h : check_3160e2171dd0_49 published d) (le : d ≤ later) :
    check_3160e2171dd0_49 published later := reached_later h le
example : ¬ check_3160e2171dd0_49 20240229 20240228 := by
  unfold check_3160e2171dd0_49 reached
  decide
example : check_3160e2171dd0_49 20240229 20240229 ∧ check_3160e2171dd0_49 20240229 20240301 := by
  unfold check_3160e2171dd0_49 reached
  decide

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第七十六条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8a7c30951b7_76 (published day : Nat) := reached published day
theorem rule_b8a7c30951b7_76 (published d later : Nat) (h : check_b8a7c30951b7_76 published d) (le : d ≤ later) :
    check_b8a7c30951b7_76 published later := reached_later h le
example : ¬ check_b8a7c30951b7_76 20240229 20240228 := by
  unfold check_b8a7c30951b7_76 reached
  decide
example : check_b8a7c30951b7_76 20240229 20240229 ∧ check_b8a7c30951b7_76 20240229 20240301 := by
  unfold check_b8a7c30951b7_76 reached
  decide

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第四十二条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7f8c9d6542a0_42 := reached 20110501
theorem rule_7f8c9d6542a0_42 (d : Nat) (h : check_7f8c9d6542a0_42 d) (later : Nat) (le : d ≤ later) :
    check_7f8c9d6542a0_42 later := reached_later h le
example : ¬ check_7f8c9d6542a0_42 20110430 ∧ check_7f8c9d6542a0_42 20110501 := by
  unfold check_7f8c9d6542a0_42 reached
  decide

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第四十七条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0cffaca70271_47 := reached 20120501
theorem rule_0cffaca70271_47 (d : Nat) (h : check_0cffaca70271_47 d) (later : Nat) (le : d ≤ later) :
    check_0cffaca70271_47 later := reached_later h le
example : ¬ check_0cffaca70271_47 20120430 ∧ check_0cffaca70271_47 20120501 := by
  unfold check_0cffaca70271_47 reached
  decide

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第三十一条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b22d08aeb300_31 := reached 19990101
theorem rule_b22d08aeb300_31 (d : Nat) (h : check_b22d08aeb300_31 d) (later : Nat) (le : d ≤ later) :
    check_b22d08aeb300_31 later := reached_later h le
example : ¬ check_b22d08aeb300_31 19981231 ∧ check_b22d08aeb300_31 19990101 := by
  unfold check_b22d08aeb300_31 reached
  decide

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文节选
第二十三条（节选）　本条例自1996年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_700b1c6fe47b_23 := reached 19960101
theorem rule_700b1c6fe47b_23 (d : Nat) (h : check_700b1c6fe47b_23 d) (later : Nat) (le : d ≤ later) :
    check_700b1c6fe47b_23 later := reached_later h le
example : ¬ check_700b1c6fe47b_23 19951231 ∧ check_700b1c6fe47b_23 19960101 := by
  unfold check_700b1c6fe47b_23 reached
  decide

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第四十七条（节选）　本条例自2004年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_84dfb87b5f1a_47 := reached 20040601
theorem rule_84dfb87b5f1a_47 (d : Nat) (h : check_84dfb87b5f1a_47 d) (later : Nat) (le : d ≤ later) :
    check_84dfb87b5f1a_47 later := reached_later h le
example : ¬ check_84dfb87b5f1a_47 20040531 ∧ check_84dfb87b5f1a_47 20040601 := by
  unfold check_84dfb87b5f1a_47 reached
  decide

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第四十条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_063ba18f75c9_40 := reached 20200701
theorem rule_063ba18f75c9_40 (d : Nat) (h : check_063ba18f75c9_40 d) (later : Nat) (le : d ≤ later) :
    check_063ba18f75c9_40 later := reached_later h le
example : ¬ check_063ba18f75c9_40 20200630 ∧ check_063ba18f75c9_40 20200701 := by
  unfold check_063ba18f75c9_40 reached
  decide

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第四十五条（节选）　本条例自2008年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e153af2ce67c_45 := reached 20080601
theorem rule_e153af2ce67c_45 (d : Nat) (h : check_e153af2ce67c_45 d) (later : Nat) (le : d ≤ later) :
    check_e153af2ce67c_45 later := reached_later h le
example : ¬ check_e153af2ce67c_45 20080531 ∧ check_e153af2ce67c_45 20080601 := by
  unfold check_e153af2ce67c_45 reached
  decide

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第二十七条（节选）　本条例自2004年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f94b97ff836f_27 := reached 20040501
theorem rule_f94b97ff836f_27 (d : Nat) (h : check_f94b97ff836f_27 d) (later : Nat) (le : d ≤ later) :
    check_f94b97ff836f_27 later := reached_later h le
example : ¬ check_f94b97ff836f_27 20040430 ∧ check_f94b97ff836f_27 20040501 := by
  unfold check_f94b97ff836f_27 reached
  decide

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第五十二条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2cb45fe740c_52 := reached 20220901
theorem rule_e2cb45fe740c_52 (d : Nat) (h : check_e2cb45fe740c_52 d) (later : Nat) (le : d ≤ later) :
    check_e2cb45fe740c_52 later := reached_later h le
example : ¬ check_e2cb45fe740c_52 20220831 ∧ check_e2cb45fe740c_52 20220901 := by
  unfold check_e2cb45fe740c_52 reached
  decide

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第四十四条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf49fd4f3a54_44 := reached 20181001
theorem rule_cf49fd4f3a54_44 (d : Nat) (h : check_cf49fd4f3a54_44 d) (later : Nat) (le : d ≤ later) :
    check_cf49fd4f3a54_44 later := reached_later h le
example : ¬ check_cf49fd4f3a54_44 20180930 ∧ check_cf49fd4f3a54_44 20181001 := by
  unfold check_cf49fd4f3a54_44 reached
  decide

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_20cb3e65ad13_29 (published day : Nat) := reached published day
theorem rule_20cb3e65ad13_29 (published d later : Nat) (h : check_20cb3e65ad13_29 published d) (le : d ≤ later) :
    check_20cb3e65ad13_29 published later := reached_later h le
example : ¬ check_20cb3e65ad13_29 20240229 20240228 := by
  unfold check_20cb3e65ad13_29 reached
  decide
example : check_20cb3e65ad13_29 20240229 20240229 ∧ check_20cb3e65ad13_29 20240229 20240301 := by
  unfold check_20cb3e65ad13_29 reached
  decide

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第三十三条（节选）　本条例自1998年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_98bcad48424e_33 := reached 19980301
theorem rule_98bcad48424e_33 (d : Nat) (h : check_98bcad48424e_33 d) (later : Nat) (le : d ≤ later) :
    check_98bcad48424e_33 later := reached_later h le
example : ¬ check_98bcad48424e_33 19980228 ∧ check_98bcad48424e_33 19980301 := by
  unfold check_98bcad48424e_33 reached
  decide

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第二十五条（节选）　本条例自1997年6月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5daa6db1bd0f_25 := reached 19970605
theorem rule_5daa6db1bd0f_25 (d : Nat) (h : check_5daa6db1bd0f_25 d) (later : Nat) (le : d ≤ later) :
    check_5daa6db1bd0f_25 later := reached_later h le
example : ¬ check_5daa6db1bd0f_25 19970604 ∧ check_5daa6db1bd0f_25 19970605 := by
  unfold check_5daa6db1bd0f_25 reached
  decide

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第四十八条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d68e3d3cfcfe_48 := reached 20140101
theorem rule_d68e3d3cfcfe_48 (d : Nat) (h : check_d68e3d3cfcfe_48 d) (later : Nat) (le : d ≤ later) :
    check_d68e3d3cfcfe_48 later := reached_later h le
example : ¬ check_d68e3d3cfcfe_48 20131231 ∧ check_d68e3d3cfcfe_48 20140101 := by
  unfold check_d68e3d3cfcfe_48 reached
  decide

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第三十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ec6f9c60497f_35 (published day : Nat) := reached published day
theorem rule_ec6f9c60497f_35 (published d later : Nat) (h : check_ec6f9c60497f_35 published d) (le : d ≤ later) :
    check_ec6f9c60497f_35 published later := reached_later h le
example : ¬ check_ec6f9c60497f_35 20240229 20240228 := by
  unfold check_ec6f9c60497f_35 reached
  decide
example : check_ec6f9c60497f_35 20240229 20240229 ∧ check_ec6f9c60497f_35 20240229 20240301 := by
  unfold check_ec6f9c60497f_35 reached
  decide

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第四十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2599469c35d0_46 (published day : Nat) := reached published day
theorem rule_2599469c35d0_46 (published d later : Nat) (h : check_2599469c35d0_46 published d) (le : d ≤ later) :
    check_2599469c35d0_46 published later := reached_later h le
example : ¬ check_2599469c35d0_46 20240229 20240228 := by
  unfold check_2599469c35d0_46 reached
  decide
example : check_2599469c35d0_46 20240229 20240229 ∧ check_2599469c35d0_46 20240229 20240301 := by
  unfold check_2599469c35d0_46 reached
  decide

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文节选
第二十八条（节选）　本条例自2000年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a799242c1e6_28 := reached 20000701
theorem rule_1a799242c1e6_28 (d : Nat) (h : check_1a799242c1e6_28 d) (later : Nat) (le : d ≤ later) :
    check_1a799242c1e6_28 later := reached_later h le
example : ¬ check_1a799242c1e6_28 20000630 ∧ check_1a799242c1e6_28 20000701 := by
  unfold check_1a799242c1e6_28 reached
  decide

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第三十三条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3721f41a2614_33 := reached 19990101
theorem rule_3721f41a2614_33 (d : Nat) (h : check_3721f41a2614_33 d) (later : Nat) (le : d ≤ later) :
    check_3721f41a2614_33 later := reached_later h le
example : ¬ check_3721f41a2614_33 19981231 ∧ check_3721f41a2614_33 19990101 := by
  unfold check_3721f41a2614_33 reached
  decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第四十四条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de6d0d43c97f_44 := reached 20080101
theorem rule_de6d0d43c97f_44 (d : Nat) (h : check_de6d0d43c97f_44 d) (later : Nat) (le : d ≤ later) :
    check_de6d0d43c97f_44 later := reached_later h le
example : ¬ check_de6d0d43c97f_44 20071231 ∧ check_de6d0d43c97f_44 20080101 := by
  unfold check_de6d0d43c97f_44 reached
  decide

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第三十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e934690c6559_33 (published day : Nat) := reached published day
theorem rule_e934690c6559_33 (published d later : Nat) (h : check_e934690c6559_33 published d) (le : d ≤ later) :
    check_e934690c6559_33 published later := reached_later h le
example : ¬ check_e934690c6559_33 20240229 20240228 := by
  unfold check_e934690c6559_33 reached
  decide
example : check_e934690c6559_33 20240229 20240229 ∧ check_e934690c6559_33 20240229 20240301 := by
  unfold check_e934690c6559_33 reached
  decide

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第二十六条（节选）　本条例自2010年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_224995b3831f_26 := reached 20100601
theorem rule_224995b3831f_26 (d : Nat) (h : check_224995b3831f_26 d) (later : Nat) (le : d ≤ later) :
    check_224995b3831f_26 later := reached_later h le
example : ¬ check_224995b3831f_26 20100531 ∧ check_224995b3831f_26 20100601 := by
  unfold check_224995b3831f_26 reached
  decide

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第三十四条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d41f376829e3_34 := reached 20140101
theorem rule_d41f376829e3_34 (d : Nat) (h : check_d41f376829e3_34 d) (later : Nat) (le : d ≤ later) :
    check_d41f376829e3_34 later := reached_later h le
example : ¬ check_d41f376829e3_34 20131231 ∧ check_d41f376829e3_34 20140101 := by
  unfold check_d41f376829e3_34 reached
  decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第五十条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e78d0a27883_50 := reached 20170101
theorem rule_1e78d0a27883_50 (d : Nat) (h : check_1e78d0a27883_50 d) (later : Nat) (le : d ≤ later) :
    check_1e78d0a27883_50 later := reached_later h le
example : ¬ check_1e78d0a27883_50 20161231 ∧ check_1e78d0a27883_50 20170101 := by
  unfold check_1e78d0a27883_50 reached
  decide

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第二十五条（节选）　本条例自1998年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5fb545428a6_25 := reached 19981101
theorem rule_d5fb545428a6_25 (d : Nat) (h : check_d5fb545428a6_25 d) (later : Nat) (le : d ≤ later) :
    check_d5fb545428a6_25 later := reached_later h le
example : ¬ check_d5fb545428a6_25 19981031 ∧ check_d5fb545428a6_25 19981101 := by
  unfold check_d5fb545428a6_25 reached
  decide

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第八十三条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_88f520676101_83 := reached 20230301
theorem rule_88f520676101_83 (d : Nat) (h : check_88f520676101_83 d) (later : Nat) (le : d ≤ later) :
    check_88f520676101_83 later := reached_later h le
example : ¬ check_88f520676101_83 20230228 ∧ check_88f520676101_83 20230301 := by
  unfold check_88f520676101_83 reached
  decide

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第三十四条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a1f5f75a109_34 := reached 20160101
theorem rule_2a1f5f75a109_34 (d : Nat) (h : check_2a1f5f75a109_34 d) (later : Nat) (le : d ≤ later) :
    check_2a1f5f75a109_34 later := reached_later h le
example : ¬ check_2a1f5f75a109_34 20151231 ∧ check_2a1f5f75a109_34 20160101 := by
  unfold check_2a1f5f75a109_34 reached
  decide

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第二十一条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9425964b76fa_21 := reached 20050101
theorem rule_9425964b76fa_21 (d : Nat) (h : check_9425964b76fa_21 d) (later : Nat) (le : d ≤ later) :
    check_9425964b76fa_21 later := reached_later h le
example : ¬ check_9425964b76fa_21 20041231 ∧ check_9425964b76fa_21 20050101 := by
  unfold check_9425964b76fa_21 reached
  decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第六十七条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_05f6355fd45e_67 := reached 20250101
theorem rule_05f6355fd45e_67 (d : Nat) (h : check_05f6355fd45e_67 d) (later : Nat) (le : d ≤ later) :
    check_05f6355fd45e_67 later := reached_later h le
example : ¬ check_05f6355fd45e_67 20241231 ∧ check_05f6355fd45e_67 20250101 := by
  unfold check_05f6355fd45e_67 reached
  decide

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第六十条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab2f3d2a2ddd_60 := reached 20220501
theorem rule_ab2f3d2a2ddd_60 (d : Nat) (h : check_ab2f3d2a2ddd_60 d) (later : Nat) (le : d ≤ later) :
    check_ab2f3d2a2ddd_60 later := reached_later h le
example : ¬ check_ab2f3d2a2ddd_60 20220430 ∧ check_ab2f3d2a2ddd_60 20220501 := by
  unfold check_ab2f3d2a2ddd_60 reached
  decide

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第二十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_edc736bcaab6_25 (published day : Nat) := reached published day
theorem rule_edc736bcaab6_25 (published d later : Nat) (h : check_edc736bcaab6_25 published d) (le : d ≤ later) :
    check_edc736bcaab6_25 published later := reached_later h le
example : ¬ check_edc736bcaab6_25 20240229 20240228 := by
  unfold check_edc736bcaab6_25 reached
  decide
example : check_edc736bcaab6_25 20240229 20240229 ∧ check_edc736bcaab6_25 20240229 20240301 := by
  unfold check_edc736bcaab6_25 reached
  decide

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第二十五条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e38c14fe24de_25 := reached 20020101
theorem rule_e38c14fe24de_25 (d : Nat) (h : check_e38c14fe24de_25 d) (later : Nat) (le : d ≤ later) :
    check_e38c14fe24de_25 later := reached_later h le
example : ¬ check_e38c14fe24de_25 20011231 ∧ check_e38c14fe24de_25 20020101 := by
  unfold check_e38c14fe24de_25 reached
  decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第五十条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bba0e05a6b9b_50 := reached 20130101
theorem rule_bba0e05a6b9b_50 (d : Nat) (h : check_bba0e05a6b9b_50 d) (later : Nat) (le : d ≤ later) :
    check_bba0e05a6b9b_50 later := reached_later h le
example : ¬ check_bba0e05a6b9b_50 20121231 ∧ check_bba0e05a6b9b_50 20130101 := by
  unfold check_bba0e05a6b9b_50 reached
  decide

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第四十一条（节选）　本条例自2000年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b2ce50a859b_41 := reached 20001101
theorem rule_0b2ce50a859b_41 (d : Nat) (h : check_0b2ce50a859b_41 d) (later : Nat) (le : d ≤ later) :
    check_0b2ce50a859b_41 later := reached_later h le
example : ¬ check_0b2ce50a859b_41 20001031 ∧ check_0b2ce50a859b_41 20001101 := by
  unfold check_0b2ce50a859b_41 reached
  decide

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第二十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68a1d5296313_28 (published day : Nat) := reached published day
theorem rule_68a1d5296313_28 (published d later : Nat) (h : check_68a1d5296313_28 published d) (le : d ≤ later) :
    check_68a1d5296313_28 published later := reached_later h le
example : ¬ check_68a1d5296313_28 20240229 20240228 := by
  unfold check_68a1d5296313_28 reached
  decide
example : check_68a1d5296313_28 20240229 20240229 ∧ check_68a1d5296313_28 20240229 20240301 := by
  unfold check_68a1d5296313_28 reached
  decide

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文节选
第二十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9db4b5cfef9b_21 (published day : Nat) := reached published day
theorem rule_9db4b5cfef9b_21 (published d later : Nat) (h : check_9db4b5cfef9b_21 published d) (le : d ≤ later) :
    check_9db4b5cfef9b_21 published later := reached_later h le
example : ¬ check_9db4b5cfef9b_21 20240229 20240228 := by
  unfold check_9db4b5cfef9b_21 reached
  decide
example : check_9db4b5cfef9b_21 20240229 20240229 ∧ check_9db4b5cfef9b_21 20240229 20240301 := by
  unfold check_9db4b5cfef9b_21 reached
  decide

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第五十条（节选）　本条例自2006年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_29ddc9b31494_50 := reached 20060601
theorem rule_29ddc9b31494_50 (d : Nat) (h : check_29ddc9b31494_50 d) (later : Nat) (le : d ≤ later) :
    check_29ddc9b31494_50 later := reached_later h le
example : ¬ check_29ddc9b31494_50 20060531 ∧ check_29ddc9b31494_50 20060601 := by
  unfold check_29ddc9b31494_50 reached
  decide

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第五十一条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7174976d2d29_51 := reached 20190101
theorem rule_7174976d2d29_51 (d : Nat) (h : check_7174976d2d29_51 d) (later : Nat) (le : d ≤ later) :
    check_7174976d2d29_51 later := reached_later h le
example : ¬ check_7174976d2d29_51 20181231 ∧ check_7174976d2d29_51 20190101 := by
  unfold check_7174976d2d29_51 reached
  decide

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第四十一条（节选）　本条例自2006年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5613db692789_41 := reached 20060701
theorem rule_5613db692789_41 (d : Nat) (h : check_5613db692789_41 d) (later : Nat) (le : d ≤ later) :
    check_5613db692789_41 later := reached_later h le
example : ¬ check_5613db692789_41 20060630 ∧ check_5613db692789_41 20060701 := by
  unfold check_5613db692789_41 reached
  decide

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第五十二条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f8a63c1ff232_52 := reached 20130301
theorem rule_f8a63c1ff232_52 (d : Nat) (h : check_f8a63c1ff232_52 d) (later : Nat) (le : d ≤ later) :
    check_f8a63c1ff232_52 later := reached_later h le
example : ¬ check_f8a63c1ff232_52 20130228 ∧ check_f8a63c1ff232_52 20130301 := by
  unfold check_f8a63c1ff232_52 reached
  decide

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第四十五条（节选）　本办法自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e8176409a317_45 := reached 20100901
theorem rule_e8176409a317_45 (d : Nat) (h : check_e8176409a317_45 d) (later : Nat) (le : d ≤ later) :
    check_e8176409a317_45 later := reached_later h le
example : ¬ check_e8176409a317_45 20100831 ∧ check_e8176409a317_45 20100901 := by
  unfold check_e8176409a317_45 reached
  decide

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第三十条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_18edefbcb7cf_30 (published day : Nat) := reached published day
theorem rule_18edefbcb7cf_30 (published d later : Nat) (h : check_18edefbcb7cf_30 published d) (le : d ≤ later) :
    check_18edefbcb7cf_30 published later := reached_later h le
example : ¬ check_18edefbcb7cf_30 20240229 20240228 := by
  unfold check_18edefbcb7cf_30 reached
  decide
example : check_18edefbcb7cf_30 20240229 20240229 ∧ check_18edefbcb7cf_30 20240229 20240301 := by
  unfold check_18edefbcb7cf_30 reached
  decide

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第五十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_45c62a798ac7_53 (published day : Nat) := reached published day
theorem rule_45c62a798ac7_53 (published d later : Nat) (h : check_45c62a798ac7_53 published d) (le : d ≤ later) :
    check_45c62a798ac7_53 published later := reached_later h le
example : ¬ check_45c62a798ac7_53 20240229 20240228 := by
  unfold check_45c62a798ac7_53 reached
  decide
example : check_45c62a798ac7_53 20240229 20240229 ∧ check_45c62a798ac7_53 20240229 20240301 := by
  unfold check_45c62a798ac7_53 reached
  decide

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第二十四条（节选）　本办法自1998年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_793b1d32662b_24 := reached 19981101
theorem rule_793b1d32662b_24 (d : Nat) (h : check_793b1d32662b_24 d) (later : Nat) (le : d ≤ later) :
    check_793b1d32662b_24 later := reached_later h le
example : ¬ check_793b1d32662b_24 19981031 ∧ check_793b1d32662b_24 19981101 := by
  unfold check_793b1d32662b_24 reached
  decide

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第七十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3bc990566fe4_73 (published day : Nat) := reached published day
theorem rule_3bc990566fe4_73 (published d later : Nat) (h : check_3bc990566fe4_73 published d) (le : d ≤ later) :
    check_3bc990566fe4_73 published later := reached_later h le
example : ¬ check_3bc990566fe4_73 20240229 20240228 := by
  unfold check_3bc990566fe4_73 reached
  decide
example : check_3bc990566fe4_73 20240229 20240229 ∧ check_3bc990566fe4_73 20240229 20240301 := by
  unfold check_3bc990566fe4_73 reached
  decide

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第二十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ec663dc1983d_26 (published day : Nat) := reached published day
theorem rule_ec663dc1983d_26 (published d later : Nat) (h : check_ec663dc1983d_26 published d) (le : d ≤ later) :
    check_ec663dc1983d_26 published later := reached_later h le
example : ¬ check_ec663dc1983d_26 20240229 20240228 := by
  unfold check_ec663dc1983d_26 reached
  decide
example : check_ec663dc1983d_26 20240229 20240229 ∧ check_ec663dc1983d_26 20240229 20240301 := by
  unfold check_ec663dc1983d_26 reached
  decide

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第五十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8db231baf677_53 (published day : Nat) := reached published day
theorem rule_8db231baf677_53 (published d later : Nat) (h : check_8db231baf677_53 published d) (le : d ≤ later) :
    check_8db231baf677_53 published later := reached_later h le
example : ¬ check_8db231baf677_53 20240229 20240228 := by
  unfold check_8db231baf677_53 reached
  decide
example : check_8db231baf677_53 20240229 20240229 ∧ check_8db231baf677_53 20240229 20240301 := by
  unfold check_8db231baf677_53 reached
  decide

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第三十九条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_422f3b11db0d_39 (published day : Nat) := reached published day
theorem rule_422f3b11db0d_39 (published d later : Nat) (h : check_422f3b11db0d_39 published d) (le : d ≤ later) :
    check_422f3b11db0d_39 published later := reached_later h le
example : ¬ check_422f3b11db0d_39 20240229 20240228 := by
  unfold check_422f3b11db0d_39 reached
  decide
example : check_422f3b11db0d_39 20240229 20240229 ∧ check_422f3b11db0d_39 20240229 20240301 := by
  unfold check_422f3b11db0d_39 reached
  decide

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第三十一条（节选）　本办法自1993年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e50a3e8d0d6a_31 := reached 19931101
theorem rule_e50a3e8d0d6a_31 (d : Nat) (h : check_e50a3e8d0d6a_31 d) (later : Nat) (le : d ≤ later) :
    check_e50a3e8d0d6a_31 later := reached_later h le
example : ¬ check_e50a3e8d0d6a_31 19931031 ∧ check_e50a3e8d0d6a_31 19931101 := by
  unfold check_e50a3e8d0d6a_31 reached
  decide

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第二十八条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de55a09ceed6_28 (published day : Nat) := reached published day
theorem rule_de55a09ceed6_28 (published d later : Nat) (h : check_de55a09ceed6_28 published d) (le : d ≤ later) :
    check_de55a09ceed6_28 published later := reached_later h le
example : ¬ check_de55a09ceed6_28 20240229 20240228 := by
  unfold check_de55a09ceed6_28 reached
  decide
example : check_de55a09ceed6_28 20240229 20240229 ∧ check_de55a09ceed6_28 20240229 20240301 := by
  unfold check_de55a09ceed6_28 reached
  decide

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第五十一条（节选）　本办法自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56303d26da9f_51 := reached 20221001
theorem rule_56303d26da9f_51 (d : Nat) (h : check_56303d26da9f_51 d) (later : Nat) (le : d ≤ later) :
    check_56303d26da9f_51 later := reached_later h le
example : ¬ check_56303d26da9f_51 20220930 ∧ check_56303d26da9f_51 20221001 := by
  unfold check_56303d26da9f_51 reached
  decide

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第四十条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_338b9f9fd12f_40 (published day : Nat) := reached published day
theorem rule_338b9f9fd12f_40 (published d later : Nat) (h : check_338b9f9fd12f_40 published d) (le : d ≤ later) :
    check_338b9f9fd12f_40 published later := reached_later h le
example : ¬ check_338b9f9fd12f_40 20240229 20240228 := by
  unfold check_338b9f9fd12f_40 reached
  decide
example : check_338b9f9fd12f_40 20240229 20240229 ∧ check_338b9f9fd12f_40 20240229 20240301 := by
  unfold check_338b9f9fd12f_40 reached
  decide

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第四十九条（节选）　本办法自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f6470282491c_49 := reached 20041001
theorem rule_f6470282491c_49 (d : Nat) (h : check_f6470282491c_49 d) (later : Nat) (le : d ≤ later) :
    check_f6470282491c_49 later := reached_later h le
example : ¬ check_f6470282491c_49 20040930 ∧ check_f6470282491c_49 20041001 := by
  unfold check_f6470282491c_49 reached
  decide

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第四十二条（节选）　本办法自2005年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69744c08ff10_42 := reached 20051001
theorem rule_69744c08ff10_42 (d : Nat) (h : check_69744c08ff10_42 d) (later : Nat) (le : d ≤ later) :
    check_69744c08ff10_42 later := reached_later h le
example : ¬ check_69744c08ff10_42 20050930 ∧ check_69744c08ff10_42 20051001 := by
  unfold check_69744c08ff10_42 reached
  decide

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第二十七条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e0f5dbee46f3_27 := reached 20131001
theorem rule_e0f5dbee46f3_27 (d : Nat) (h : check_e0f5dbee46f3_27 d) (later : Nat) (le : d ≤ later) :
    check_e0f5dbee46f3_27 later := reached_later h le
example : ¬ check_e0f5dbee46f3_27 20130930 ∧ check_e0f5dbee46f3_27 20131001 := by
  unfold check_e0f5dbee46f3_27 reached
  decide

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第二十四条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8eb53944d164_24 := reached 20130501
theorem rule_8eb53944d164_24 (d : Nat) (h : check_8eb53944d164_24 d) (later : Nat) (le : d ≤ later) :
    check_8eb53944d164_24 later := reached_later h le
example : ¬ check_8eb53944d164_24 20130430 ∧ check_8eb53944d164_24 20130501 := by
  unfold check_8eb53944d164_24 reached
  decide

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第三十六条（节选）　本条例自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1b055269ebd_36 := reached 20160501
theorem rule_b1b055269ebd_36 (d : Nat) (h : check_b1b055269ebd_36 d) (later : Nat) (le : d ≤ later) :
    check_b1b055269ebd_36 later := reached_later h le
example : ¬ check_b1b055269ebd_36 20160430 ∧ check_b1b055269ebd_36 20160501 := by
  unfold check_b1b055269ebd_36 reached
  decide

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_729dd2e81900_34 (published day : Nat) := reached published day
theorem rule_729dd2e81900_34 (published d later : Nat) (h : check_729dd2e81900_34 published d) (le : d ≤ later) :
    check_729dd2e81900_34 published later := reached_later h le
example : ¬ check_729dd2e81900_34 20240229 20240228 := by
  unfold check_729dd2e81900_34 reached
  decide
example : check_729dd2e81900_34 20240229 20240229 ∧ check_729dd2e81900_34 20240229 20240301 := by
  unfold check_729dd2e81900_34 reached
  decide

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第四十三条（节选）　本条例自1995年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ef6de54a6c4_43 := reached 19951001
theorem rule_5ef6de54a6c4_43 (d : Nat) (h : check_5ef6de54a6c4_43 d) (later : Nat) (le : d ≤ later) :
    check_5ef6de54a6c4_43 later := reached_later h le
example : ¬ check_5ef6de54a6c4_43 19950930 ∧ check_5ef6de54a6c4_43 19951001 := by
  unfold check_5ef6de54a6c4_43 reached
  decide

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第四十八条（节选）　本条例自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_15849bb47fa9_48 := reached 20090501
theorem rule_15849bb47fa9_48 (d : Nat) (h : check_15849bb47fa9_48 d) (later : Nat) (le : d ≤ later) :
    check_15849bb47fa9_48 later := reached_later h le
example : ¬ check_15849bb47fa9_48 20090430 ∧ check_15849bb47fa9_48 20090501 := by
  unfold check_15849bb47fa9_48 reached
  decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第五十七条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f45621a6835_57 := reached 20071001
theorem rule_6f45621a6835_57 (d : Nat) (h : check_6f45621a6835_57 d) (later : Nat) (le : d ≤ later) :
    check_6f45621a6835_57 later := reached_later h le
example : ¬ check_6f45621a6835_57 20070930 ∧ check_6f45621a6835_57 20071001 := by
  unfold check_6f45621a6835_57 reached
  decide

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第二十四条（节选）　本条例自1997年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_573adf6dec53_24 := reached 19970101
theorem rule_573adf6dec53_24 (d : Nat) (h : check_573adf6dec53_24 d) (later : Nat) (le : d ≤ later) :
    check_573adf6dec53_24 later := reached_later h le
example : ¬ check_573adf6dec53_24 19961231 ∧ check_573adf6dec53_24 19970101 := by
  unfold check_573adf6dec53_24 reached
  decide

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第四十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b13c7f8c6f2_45 (published day : Nat) := reached published day
theorem rule_4b13c7f8c6f2_45 (published d later : Nat) (h : check_4b13c7f8c6f2_45 published d) (le : d ≤ later) :
    check_4b13c7f8c6f2_45 published later := reached_later h le
example : ¬ check_4b13c7f8c6f2_45 20240229 20240228 := by
  unfold check_4b13c7f8c6f2_45 reached
  decide
example : check_4b13c7f8c6f2_45 20240229 20240229 ∧ check_4b13c7f8c6f2_45 20240229 20240301 := by
  unfold check_4b13c7f8c6f2_45 reached
  decide

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第二十九条（节选）　本条例自2002年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1822cd00a144_29 := reached 20021101
theorem rule_1822cd00a144_29 (d : Nat) (h : check_1822cd00a144_29 d) (later : Nat) (le : d ≤ later) :
    check_1822cd00a144_29 later := reached_later h le
example : ¬ check_1822cd00a144_29 20021031 ∧ check_1822cd00a144_29 20021101 := by
  unfold check_1822cd00a144_29 reached
  decide

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第四十四条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4cf538d97d2c_44 := reached 20060101
theorem rule_4cf538d97d2c_44 (d : Nat) (h : check_4cf538d97d2c_44 d) (later : Nat) (le : d ≤ later) :
    check_4cf538d97d2c_44 later := reached_later h le
example : ¬ check_4cf538d97d2c_44 20051231 ∧ check_4cf538d97d2c_44 20060101 := by
  unfold check_4cf538d97d2c_44 reached
  decide

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第三十四条（节选）　本条例自1994年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_082ac1a05497_34 := reached 19940401
theorem rule_082ac1a05497_34 (d : Nat) (h : check_082ac1a05497_34 d) (later : Nat) (le : d ≤ later) :
    check_082ac1a05497_34 later := reached_later h le
example : ¬ check_082ac1a05497_34 19940331 ∧ check_082ac1a05497_34 19940401 := by
  unfold check_082ac1a05497_34 reached
  decide

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第四十三条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a6530fa5b52f_43 := reached 20071001
theorem rule_a6530fa5b52f_43 (d : Nat) (h : check_a6530fa5b52f_43 d) (later : Nat) (le : d ≤ later) :
    check_a6530fa5b52f_43 later := reached_later h le
example : ¬ check_a6530fa5b52f_43 20070930 ∧ check_a6530fa5b52f_43 20071001 := by
  unfold check_a6530fa5b52f_43 reached
  decide

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第七十六条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_825220ef7a38_76 := reached 20240101
theorem rule_825220ef7a38_76 (d : Nat) (h : check_825220ef7a38_76 d) (later : Nat) (le : d ≤ later) :
    check_825220ef7a38_76 later := reached_later h le
example : ¬ check_825220ef7a38_76 20231231 ∧ check_825220ef7a38_76 20240101 := by
  unfold check_825220ef7a38_76 reached
  decide

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第五十八条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f542fa7761f_58 := reached 20120501
theorem rule_9f542fa7761f_58 (d : Nat) (h : check_9f542fa7761f_58 d) (later : Nat) (le : d ≤ later) :
    check_9f542fa7761f_58 later := reached_later h le
example : ¬ check_9f542fa7761f_58 20120430 ∧ check_9f542fa7761f_58 20120501 := by
  unfold check_9f542fa7761f_58 reached
  decide

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第三十一条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d5c6e2b6953_31 := reached 20140101
theorem rule_8d5c6e2b6953_31 (d : Nat) (h : check_8d5c6e2b6953_31 d) (later : Nat) (le : d ≤ later) :
    check_8d5c6e2b6953_31 later := reached_later h le
example : ¬ check_8d5c6e2b6953_31 20131231 ∧ check_8d5c6e2b6953_31 20140101 := by
  unfold check_8d5c6e2b6953_31 reached
  decide

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第六十一条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b4b74dd4243_61 := reached 20140501
theorem rule_2b4b74dd4243_61 (d : Nat) (h : check_2b4b74dd4243_61 d) (later : Nat) (le : d ≤ later) :
    check_2b4b74dd4243_61 later := reached_later h le
example : ¬ check_2b4b74dd4243_61 20140430 ∧ check_2b4b74dd4243_61 20140501 := by
  unfold check_2b4b74dd4243_61 reached
  decide

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第四十五条（节选）　本条例自2008年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7de1530649c5_45 := reached 20080601
theorem rule_7de1530649c5_45 (d : Nat) (h : check_7de1530649c5_45 d) (later : Nat) (le : d ≤ later) :
    check_7de1530649c5_45 later := reached_later h le
example : ¬ check_7de1530649c5_45 20080531 ∧ check_7de1530649c5_45 20080601 := by
  unfold check_7de1530649c5_45 reached
  decide

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第三十八条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aeea00442006_38 := reached 20040101
theorem rule_aeea00442006_38 (d : Nat) (h : check_aeea00442006_38 d) (later : Nat) (le : d ≤ later) :
    check_aeea00442006_38 later := reached_later h le
example : ¬ check_aeea00442006_38 20031231 ∧ check_aeea00442006_38 20040101 := by
  unfold check_aeea00442006_38 reached
  decide

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第七十五条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca9129c41251_75 := reached 20240101
theorem rule_ca9129c41251_75 (d : Nat) (h : check_ca9129c41251_75 d) (later : Nat) (le : d ≤ later) :
    check_ca9129c41251_75 later := reached_later h le
example : ¬ check_ca9129c41251_75 20231231 ∧ check_ca9129c41251_75 20240101 := by
  unfold check_ca9129c41251_75 reached
  decide

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第三十一条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_073a43434952_31 := reached 20090101
theorem rule_073a43434952_31 (d : Nat) (h : check_073a43434952_31 d) (later : Nat) (le : d ≤ later) :
    check_073a43434952_31 later := reached_later h le
example : ¬ check_073a43434952_31 20081231 ∧ check_073a43434952_31 20090101 := by
  unfold check_073a43434952_31 reached
  decide

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第二十五条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd7f344690f6_25 := reached 20060101
theorem rule_bd7f344690f6_25 (d : Nat) (h : check_bd7f344690f6_25 d) (later : Nat) (le : d ≤ later) :
    check_bd7f344690f6_25 later := reached_later h le
example : ¬ check_bd7f344690f6_25 20051231 ∧ check_bd7f344690f6_25 20060101 := by
  unfold check_bd7f344690f6_25 reached
  decide

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第六十条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9374027db797_60 := reached 20150101
theorem rule_9374027db797_60 (d : Nat) (h : check_9374027db797_60 d) (later : Nat) (le : d ≤ later) :
    check_9374027db797_60 later := reached_later h le
example : ¬ check_9374027db797_60 20141231 ∧ check_9374027db797_60 20150101 := by
  unfold check_9374027db797_60 reached
  decide

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第五十七条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b5e79f708cb_57 := reached 20150501
theorem rule_1b5e79f708cb_57 (d : Nat) (h : check_1b5e79f708cb_57 d) (later : Nat) (le : d ≤ later) :
    check_1b5e79f708cb_57 later := reached_later h le
example : ¬ check_1b5e79f708cb_57 20150430 ∧ check_1b5e79f708cb_57 20150501 := by
  unfold check_1b5e79f708cb_57 reached
  decide

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第四十七条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e3bf129cc3b_47 := reached 20080101
theorem rule_9e3bf129cc3b_47 (d : Nat) (h : check_9e3bf129cc3b_47 d) (later : Nat) (le : d ≤ later) :
    check_9e3bf129cc3b_47 later := reached_later h le
example : ¬ check_9e3bf129cc3b_47 20071231 ∧ check_9e3bf129cc3b_47 20080101 := by
  unfold check_9e3bf129cc3b_47 reached
  decide

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第四十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b17795a7fa49_42 (published day : Nat) := reached published day
theorem rule_b17795a7fa49_42 (published d later : Nat) (h : check_b17795a7fa49_42 published d) (le : d ≤ later) :
    check_b17795a7fa49_42 published later := reached_later h le
example : ¬ check_b17795a7fa49_42 20240229 20240228 := by
  unfold check_b17795a7fa49_42 reached
  decide
example : check_b17795a7fa49_42 20240229 20240229 ∧ check_b17795a7fa49_42 20240229 20240301 := by
  unfold check_b17795a7fa49_42 reached
  decide

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第七十四条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3987c82b6028_74 := reached 20240101
theorem rule_3987c82b6028_74 (d : Nat) (h : check_3987c82b6028_74 d) (later : Nat) (le : d ≤ later) :
    check_3987c82b6028_74 later := reached_later h le
example : ¬ check_3987c82b6028_74 20231231 ∧ check_3987c82b6028_74 20240101 := by
  unfold check_3987c82b6028_74 reached
  decide

end LocalLaw.Supplement
