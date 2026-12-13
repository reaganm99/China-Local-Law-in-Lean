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

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第三十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da67c7d32c61_33 (published day : Nat) := reached published day
theorem rule_da67c7d32c61_33 (published d later : Nat) (h : check_da67c7d32c61_33 published d) (le : d ≤ later) :
    check_da67c7d32c61_33 published later := reached_later h le
example : ¬ check_da67c7d32c61_33 20240229 20240228 := by
  unfold check_da67c7d32c61_33 reached
  decide
example : check_da67c7d32c61_33 20240229 20240229 ∧ check_da67c7d32c61_33 20240229 20240301 := by
  unfold check_da67c7d32c61_33 reached
  decide

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第二十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_83f1a18ed8b6_22 (published day : Nat) := reached published day
theorem rule_83f1a18ed8b6_22 (published d later : Nat) (h : check_83f1a18ed8b6_22 published d) (le : d ≤ later) :
    check_83f1a18ed8b6_22 published later := reached_later h le
example : ¬ check_83f1a18ed8b6_22 20240229 20240228 := by
  unfold check_83f1a18ed8b6_22 reached
  decide
example : check_83f1a18ed8b6_22 20240229 20240229 ∧ check_83f1a18ed8b6_22 20240229 20240301 := by
  unfold check_83f1a18ed8b6_22 reached
  decide

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第五十五条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7f5119d8a14_55 := reached 20121001
theorem rule_f7f5119d8a14_55 (d : Nat) (h : check_f7f5119d8a14_55 d) (later : Nat) (le : d ≤ later) :
    check_f7f5119d8a14_55 later := reached_later h le
example : ¬ check_f7f5119d8a14_55 20120930 ∧ check_f7f5119d8a14_55 20121001 := by
  unfold check_f7f5119d8a14_55 reached
  decide

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b3f3302ce0d_44 (published day : Nat) := reached published day
theorem rule_2b3f3302ce0d_44 (published d later : Nat) (h : check_2b3f3302ce0d_44 published d) (le : d ≤ later) :
    check_2b3f3302ce0d_44 published later := reached_later h le
example : ¬ check_2b3f3302ce0d_44 20240229 20240228 := by
  unfold check_2b3f3302ce0d_44 reached
  decide
example : check_2b3f3302ce0d_44 20240229 20240229 ∧ check_2b3f3302ce0d_44 20240229 20240301 := by
  unfold check_2b3f3302ce0d_44 reached
  decide

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第二十九条（节选）　本条例自1990年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4ad3348aae31_29 := reached 19901001
theorem rule_4ad3348aae31_29 (d : Nat) (h : check_4ad3348aae31_29 d) (later : Nat) (le : d ≤ later) :
    check_4ad3348aae31_29 later := reached_later h le
example : ¬ check_4ad3348aae31_29 19900930 ∧ check_4ad3348aae31_29 19901001 := by
  unfold check_4ad3348aae31_29 reached
  decide

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第三十四条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7d7d74c86e4d_34 := reached 20230601
theorem rule_7d7d74c86e4d_34 (d : Nat) (h : check_7d7d74c86e4d_34 d) (later : Nat) (le : d ≤ later) :
    check_7d7d74c86e4d_34 later := reached_later h le
example : ¬ check_7d7d74c86e4d_34 20230531 ∧ check_7d7d74c86e4d_34 20230601 := by
  unfold check_7d7d74c86e4d_34 reached
  decide

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第六十条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8cf4d2f42fa4_60 := reached 20060301
theorem rule_8cf4d2f42fa4_60 (d : Nat) (h : check_8cf4d2f42fa4_60 d) (later : Nat) (le : d ≤ later) :
    check_8cf4d2f42fa4_60 later := reached_later h le
example : ¬ check_8cf4d2f42fa4_60 20060228 ∧ check_8cf4d2f42fa4_60 20060301 := by
  unfold check_8cf4d2f42fa4_60 reached
  decide

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a51a5bc3d4f_44 (published day : Nat) := reached published day
theorem rule_3a51a5bc3d4f_44 (published d later : Nat) (h : check_3a51a5bc3d4f_44 published d) (le : d ≤ later) :
    check_3a51a5bc3d4f_44 published later := reached_later h le
example : ¬ check_3a51a5bc3d4f_44 20240229 20240228 := by
  unfold check_3a51a5bc3d4f_44 reached
  decide
example : check_3a51a5bc3d4f_44 20240229 20240229 ∧ check_3a51a5bc3d4f_44 20240229 20240301 := by
  unfold check_3a51a5bc3d4f_44 reached
  decide

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3da6f85d14c_36 (published day : Nat) := reached published day
theorem rule_e3da6f85d14c_36 (published d later : Nat) (h : check_e3da6f85d14c_36 published d) (le : d ≤ later) :
    check_e3da6f85d14c_36 published later := reached_later h le
example : ¬ check_e3da6f85d14c_36 20240229 20240228 := by
  unfold check_e3da6f85d14c_36 reached
  decide
example : check_e3da6f85d14c_36 20240229 20240229 ∧ check_e3da6f85d14c_36 20240229 20240301 := by
  unfold check_e3da6f85d14c_36 reached
  decide

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第五十三条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0d5e7ec4a0ea_53 := reached 20190101
theorem rule_0d5e7ec4a0ea_53 (d : Nat) (h : check_0d5e7ec4a0ea_53 d) (later : Nat) (le : d ≤ later) :
    check_0d5e7ec4a0ea_53 later := reached_later h le
example : ¬ check_0d5e7ec4a0ea_53 20181231 ∧ check_0d5e7ec4a0ea_53 20190101 := by
  unfold check_0d5e7ec4a0ea_53 reached
  decide

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第三十三条（节选）　本办法自公布之日起实施。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c57462ae784f_33 (published day : Nat) := reached published day
theorem rule_c57462ae784f_33 (published d later : Nat) (h : check_c57462ae784f_33 published d) (le : d ≤ later) :
    check_c57462ae784f_33 published later := reached_later h le
example : ¬ check_c57462ae784f_33 20240229 20240228 := by
  unfold check_c57462ae784f_33 reached
  decide
example : check_c57462ae784f_33 20240229 20240229 ∧ check_c57462ae784f_33 20240229 20240301 := by
  unfold check_c57462ae784f_33 reached
  decide

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文节选
第十八条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27f331869016_18 (published day : Nat) := reached published day
theorem rule_27f331869016_18 (published d later : Nat) (h : check_27f331869016_18 published d) (le : d ≤ later) :
    check_27f331869016_18 published later := reached_later h le
example : ¬ check_27f331869016_18 20240229 20240228 := by
  unfold check_27f331869016_18 reached
  decide
example : check_27f331869016_18 20240229 20240229 ∧ check_27f331869016_18 20240229 20240301 := by
  unfold check_27f331869016_18 reached
  decide

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第六十条（节选）　本规则自2021年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39dd36ea59f5_60 := reached 20210401
theorem rule_39dd36ea59f5_60 (d : Nat) (h : check_39dd36ea59f5_60 d) (later : Nat) (le : d ≤ later) :
    check_39dd36ea59f5_60 later := reached_later h le
example : ¬ check_39dd36ea59f5_60 20210331 ∧ check_39dd36ea59f5_60 20210401 := by
  unfold check_39dd36ea59f5_60 reached
  decide

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第五十条（节选）　本条例自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f75d21c9deb_50 := reached 20070301
theorem rule_5f75d21c9deb_50 (d : Nat) (h : check_5f75d21c9deb_50 d) (later : Nat) (le : d ≤ later) :
    check_5f75d21c9deb_50 later := reached_later h le
example : ¬ check_5f75d21c9deb_50 20070228 ∧ check_5f75d21c9deb_50 20070301 := by
  unfold check_5f75d21c9deb_50 reached
  decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第六十四条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a4f310e09fc_64 := reached 20111001
theorem rule_1a4f310e09fc_64 (d : Nat) (h : check_1a4f310e09fc_64 d) (later : Nat) (le : d ≤ later) :
    check_1a4f310e09fc_64 later := reached_later h le
example : ¬ check_1a4f310e09fc_64 20110930 ∧ check_1a4f310e09fc_64 20111001 := by
  unfold check_1a4f310e09fc_64 reached
  decide

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第四十五条（节选）　本条例自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0abbfd823baa_45 := reached 20041001
theorem rule_0abbfd823baa_45 (d : Nat) (h : check_0abbfd823baa_45 d) (later : Nat) (le : d ≤ later) :
    check_0abbfd823baa_45 later := reached_later h le
example : ¬ check_0abbfd823baa_45 20040930 ∧ check_0abbfd823baa_45 20041001 := by
  unfold check_0abbfd823baa_45 reached
  decide

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第三十三条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ad3164c83ee_33 := reached 20020101
theorem rule_2ad3164c83ee_33 (d : Nat) (h : check_2ad3164c83ee_33 d) (later : Nat) (le : d ≤ later) :
    check_2ad3164c83ee_33 later := reached_later h le
example : ¬ check_2ad3164c83ee_33 20011231 ∧ check_2ad3164c83ee_33 20020101 := by
  unfold check_2ad3164c83ee_33 reached
  decide

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第二十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cbecf423e4da_22 (published day : Nat) := reached published day
theorem rule_cbecf423e4da_22 (published d later : Nat) (h : check_cbecf423e4da_22 published d) (le : d ≤ later) :
    check_cbecf423e4da_22 published later := reached_later h le
example : ¬ check_cbecf423e4da_22 20240229 20240228 := by
  unfold check_cbecf423e4da_22 reached
  decide
example : check_cbecf423e4da_22 20240229 20240229 ∧ check_cbecf423e4da_22 20240229 20240301 := by
  unfold check_cbecf423e4da_22 reached
  decide

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第五十四条（节选）　本条例自2018年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ca6a00e416d_54 := reached 20180201
theorem rule_5ca6a00e416d_54 (d : Nat) (h : check_5ca6a00e416d_54 d) (later : Nat) (le : d ≤ later) :
    check_5ca6a00e416d_54 later := reached_later h le
example : ¬ check_5ca6a00e416d_54 20180131 ∧ check_5ca6a00e416d_54 20180201 := by
  unfold check_5ca6a00e416d_54 reached
  decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第五十六条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96f5d98f296a_56 := reached 20101001
theorem rule_96f5d98f296a_56 (d : Nat) (h : check_96f5d98f296a_56 d) (later : Nat) (le : d ≤ later) :
    check_96f5d98f296a_56 later := reached_later h le
example : ¬ check_96f5d98f296a_56 20100930 ∧ check_96f5d98f296a_56 20101001 := by
  unfold check_96f5d98f296a_56 reached
  decide

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第二十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7a54b5d0b4a_22 (published day : Nat) := reached published day
theorem rule_b7a54b5d0b4a_22 (published d later : Nat) (h : check_b7a54b5d0b4a_22 published d) (le : d ≤ later) :
    check_b7a54b5d0b4a_22 published later := reached_later h le
example : ¬ check_b7a54b5d0b4a_22 20240229 20240228 := by
  unfold check_b7a54b5d0b4a_22 reached
  decide
example : check_b7a54b5d0b4a_22 20240229 20240229 ∧ check_b7a54b5d0b4a_22 20240229 20240301 := by
  unfold check_b7a54b5d0b4a_22 reached
  decide

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第七十条（节选）　本条例自2014年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d932bb9df816_70 := reached 20140701
theorem rule_d932bb9df816_70 (d : Nat) (h : check_d932bb9df816_70 d) (later : Nat) (le : d ≤ later) :
    check_d932bb9df816_70 later := reached_later h le
example : ¬ check_d932bb9df816_70 20140630 ∧ check_d932bb9df816_70 20140701 := by
  unfold check_d932bb9df816_70 reached
  decide

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第三十九条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ac112346eb59_39 := reached 20020101
theorem rule_ac112346eb59_39 (d : Nat) (h : check_ac112346eb59_39 d) (later : Nat) (le : d ≤ later) :
    check_ac112346eb59_39 later := reached_later h le
example : ¬ check_ac112346eb59_39 20011231 ∧ check_ac112346eb59_39 20020101 := by
  unfold check_ac112346eb59_39 reached
  decide

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第三十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_711a5c838513_33 (published day : Nat) := reached published day
theorem rule_711a5c838513_33 (published d later : Nat) (h : check_711a5c838513_33 published d) (le : d ≤ later) :
    check_711a5c838513_33 published later := reached_later h le
example : ¬ check_711a5c838513_33 20240229 20240228 := by
  unfold check_711a5c838513_33 reached
  decide
example : check_711a5c838513_33 20240229 20240229 ∧ check_711a5c838513_33 20240229 20240301 := by
  unfold check_711a5c838513_33 reached
  decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第六十条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_10a1aa0ae19d_60 := reached 20060301
theorem rule_10a1aa0ae19d_60 (d : Nat) (h : check_10a1aa0ae19d_60 d) (later : Nat) (le : d ≤ later) :
    check_10a1aa0ae19d_60 later := reached_later h le
example : ¬ check_10a1aa0ae19d_60 20060228 ∧ check_10a1aa0ae19d_60 20060301 := by
  unfold check_10a1aa0ae19d_60 reached
  decide

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第三十九条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5b1dab6d0c9_39 := reached 20040101
theorem rule_f5b1dab6d0c9_39 (d : Nat) (h : check_f5b1dab6d0c9_39 d) (later : Nat) (le : d ≤ later) :
    check_f5b1dab6d0c9_39 later := reached_later h le
example : ¬ check_f5b1dab6d0c9_39 20031231 ∧ check_f5b1dab6d0c9_39 20040101 := by
  unfold check_f5b1dab6d0c9_39 reached
  decide

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第四十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4b4f35d218b_47 (published day : Nat) := reached published day
theorem rule_c4b4f35d218b_47 (published d later : Nat) (h : check_c4b4f35d218b_47 published d) (le : d ≤ later) :
    check_c4b4f35d218b_47 published later := reached_later h le
example : ¬ check_c4b4f35d218b_47 20240229 20240228 := by
  unfold check_c4b4f35d218b_47 reached
  decide
example : check_c4b4f35d218b_47 20240229 20240229 ∧ check_c4b4f35d218b_47 20240229 20240301 := by
  unfold check_c4b4f35d218b_47 reached
  decide

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文节选
第二十六条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_956a310048d6_26 := reached 20211101
theorem rule_956a310048d6_26 (d : Nat) (h : check_956a310048d6_26 d) (later : Nat) (le : d ≤ later) :
    check_956a310048d6_26 later := reached_later h le
example : ¬ check_956a310048d6_26 20211031 ∧ check_956a310048d6_26 20211101 := by
  unfold check_956a310048d6_26 reached
  decide

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第五十三条（节选）　本条例自2023年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b507347d699a_53 := reached 20230401
theorem rule_b507347d699a_53 (d : Nat) (h : check_b507347d699a_53 d) (later : Nat) (le : d ≤ later) :
    check_b507347d699a_53 later := reached_later h le
example : ¬ check_b507347d699a_53 20230331 ∧ check_b507347d699a_53 20230401 := by
  unfold check_b507347d699a_53 reached
  decide

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第三十条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94ecc577ad9b_30 (published day : Nat) := reached published day
theorem rule_94ecc577ad9b_30 (published d later : Nat) (h : check_94ecc577ad9b_30 published d) (le : d ≤ later) :
    check_94ecc577ad9b_30 published later := reached_later h le
example : ¬ check_94ecc577ad9b_30 20240229 20240228 := by
  unfold check_94ecc577ad9b_30 reached
  decide
example : check_94ecc577ad9b_30 20240229 20240229 ∧ check_94ecc577ad9b_30 20240229 20240301 := by
  unfold check_94ecc577ad9b_30 reached
  decide

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e73d1826ba70_31 (published day : Nat) := reached published day
theorem rule_e73d1826ba70_31 (published d later : Nat) (h : check_e73d1826ba70_31 published d) (le : d ≤ later) :
    check_e73d1826ba70_31 published later := reached_later h le
example : ¬ check_e73d1826ba70_31 20240229 20240228 := by
  unfold check_e73d1826ba70_31 reached
  decide
example : check_e73d1826ba70_31 20240229 20240229 ∧ check_e73d1826ba70_31 20240229 20240301 := by
  unfold check_e73d1826ba70_31 reached
  decide

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第六十三条（节选）　本条例自2016年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f3bf14badb0_63 := reached 20160401
theorem rule_6f3bf14badb0_63 (d : Nat) (h : check_6f3bf14badb0_63 d) (later : Nat) (le : d ≤ later) :
    check_6f3bf14badb0_63 later := reached_later h le
example : ¬ check_6f3bf14badb0_63 20160331 ∧ check_6f3bf14badb0_63 20160401 := by
  unfold check_6f3bf14badb0_63 reached
  decide

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第四十条（节选）　本条例自2014年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_17f1625481ff_40 := reached 20141101
theorem rule_17f1625481ff_40 (d : Nat) (h : check_17f1625481ff_40 d) (later : Nat) (le : d ≤ later) :
    check_17f1625481ff_40 later := reached_later h le
example : ¬ check_17f1625481ff_40 20141031 ∧ check_17f1625481ff_40 20141101 := by
  unfold check_17f1625481ff_40 reached
  decide

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第四十一条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_550fe6edd2e0_41 (published day : Nat) := reached published day
theorem rule_550fe6edd2e0_41 (published d later : Nat) (h : check_550fe6edd2e0_41 published d) (le : d ≤ later) :
    check_550fe6edd2e0_41 published later := reached_later h le
example : ¬ check_550fe6edd2e0_41 20240229 20240228 := by
  unfold check_550fe6edd2e0_41 reached
  decide
example : check_550fe6edd2e0_41 20240229 20240229 ∧ check_550fe6edd2e0_41 20240229 20240301 := by
  unfold check_550fe6edd2e0_41 reached
  decide

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第五十九条（节选）　本条例自2016年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5cbe3c1717c0_59 := reached 20160401
theorem rule_5cbe3c1717c0_59 (d : Nat) (h : check_5cbe3c1717c0_59 d) (later : Nat) (le : d ≤ later) :
    check_5cbe3c1717c0_59 later := reached_later h le
example : ¬ check_5cbe3c1717c0_59 20160331 ∧ check_5cbe3c1717c0_59 20160401 := by
  unfold check_5cbe3c1717c0_59 reached
  decide

/- 《陕西省地方政府规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ffd5c7384
原文节选
第五条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d235f8a92493_5 (published day : Nat) := reached published day
theorem rule_d235f8a92493_5 (published d later : Nat) (h : check_d235f8a92493_5 published d) (le : d ≤ later) :
    check_d235f8a92493_5 published later := reached_later h le
example : ¬ check_d235f8a92493_5 20240229 20240228 := by
  unfold check_d235f8a92493_5 reached
  decide
example : check_d235f8a92493_5 20240229 20240229 ∧ check_d235f8a92493_5 20240229 20240301 := by
  unfold check_d235f8a92493_5 reached
  decide

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第三十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b07df037f05a_30 (published day : Nat) := reached published day
theorem rule_b07df037f05a_30 (published d later : Nat) (h : check_b07df037f05a_30 published d) (le : d ≤ later) :
    check_b07df037f05a_30 published later := reached_later h le
example : ¬ check_b07df037f05a_30 20240229 20240228 := by
  unfold check_b07df037f05a_30 reached
  decide
example : check_b07df037f05a_30 20240229 20240229 ∧ check_b07df037f05a_30 20240229 20240301 := by
  unfold check_b07df037f05a_30 reached
  decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第九十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_83bf6fcfef56_97 (published day : Nat) := reached published day
theorem rule_83bf6fcfef56_97 (published d later : Nat) (h : check_83bf6fcfef56_97 published d) (le : d ≤ later) :
    check_83bf6fcfef56_97 published later := reached_later h le
example : ¬ check_83bf6fcfef56_97 20240229 20240228 := by
  unfold check_83bf6fcfef56_97 reached
  decide
example : check_83bf6fcfef56_97 20240229 20240229 ∧ check_83bf6fcfef56_97 20240229 20240301 := by
  unfold check_83bf6fcfef56_97 reached
  decide

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第五十条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_370b732889c7_50 := reached 20180101
theorem rule_370b732889c7_50 (d : Nat) (h : check_370b732889c7_50 d) (later : Nat) (le : d ≤ later) :
    check_370b732889c7_50 later := reached_later h le
example : ¬ check_370b732889c7_50 20171231 ∧ check_370b732889c7_50 20180101 := by
  unfold check_370b732889c7_50 reached
  decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第五十条（节选）　本条例自2008年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d676c5667999_50 := reached 20081001
theorem rule_d676c5667999_50 (d : Nat) (h : check_d676c5667999_50 d) (later : Nat) (le : d ≤ later) :
    check_d676c5667999_50 later := reached_later h le
example : ¬ check_d676c5667999_50 20080930 ∧ check_d676c5667999_50 20081001 := by
  unfold check_d676c5667999_50 reached
  decide

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第六十条（节选）　本条例自2009年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ec7ce2025d74_60 := reached 20090701
theorem rule_ec7ce2025d74_60 (d : Nat) (h : check_ec7ce2025d74_60 d) (later : Nat) (le : d ≤ later) :
    check_ec7ce2025d74_60 later := reached_later h le
example : ¬ check_ec7ce2025d74_60 20090630 ∧ check_ec7ce2025d74_60 20090701 := by
  unfold check_ec7ce2025d74_60 reached
  decide

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第四十九条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36bb073df22f_49 := reached 20140101
theorem rule_36bb073df22f_49 (d : Nat) (h : check_36bb073df22f_49 d) (later : Nat) (le : d ≤ later) :
    check_36bb073df22f_49 later := reached_later h le
example : ¬ check_36bb073df22f_49 20131231 ∧ check_36bb073df22f_49 20140101 := by
  unfold check_36bb073df22f_49 reached
  decide

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第六十四条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9243aba48f93_64 := reached 20131001
theorem rule_9243aba48f93_64 (d : Nat) (h : check_9243aba48f93_64 d) (later : Nat) (le : d ≤ later) :
    check_9243aba48f93_64 later := reached_later h le
example : ¬ check_9243aba48f93_64 20130930 ∧ check_9243aba48f93_64 20131001 := by
  unfold check_9243aba48f93_64 reached
  decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第六十五条（节选）　本条例自2005年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e08932e9c88_65 := reached 20050301
theorem rule_2e08932e9c88_65 (d : Nat) (h : check_2e08932e9c88_65 d) (later : Nat) (le : d ≤ later) :
    check_2e08932e9c88_65 later := reached_later h le
example : ¬ check_2e08932e9c88_65 20050228 ∧ check_2e08932e9c88_65 20050301 := by
  unfold check_2e08932e9c88_65 reached
  decide

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第四十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_791e915abcf8_48 (published day : Nat) := reached published day
theorem rule_791e915abcf8_48 (published d later : Nat) (h : check_791e915abcf8_48 published d) (le : d ≤ later) :
    check_791e915abcf8_48 published later := reached_later h le
example : ¬ check_791e915abcf8_48 20240229 20240228 := by
  unfold check_791e915abcf8_48 reached
  decide
example : check_791e915abcf8_48 20240229 20240229 ∧ check_791e915abcf8_48 20240229 20240301 := by
  unfold check_791e915abcf8_48 reached
  decide

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第五十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_08a127f5685d_56 (published day : Nat) := reached published day
theorem rule_08a127f5685d_56 (published d later : Nat) (h : check_08a127f5685d_56 published d) (le : d ≤ later) :
    check_08a127f5685d_56 published later := reached_later h le
example : ¬ check_08a127f5685d_56 20240229 20240228 := by
  unfold check_08a127f5685d_56 reached
  decide
example : check_08a127f5685d_56 20240229 20240229 ∧ check_08a127f5685d_56 20240229 20240301 := by
  unfold check_08a127f5685d_56 reached
  decide

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第五十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2445d4f8a228_54 (published day : Nat) := reached published day
theorem rule_2445d4f8a228_54 (published d later : Nat) (h : check_2445d4f8a228_54 published d) (le : d ≤ later) :
    check_2445d4f8a228_54 published later := reached_later h le
example : ¬ check_2445d4f8a228_54 20240229 20240228 := by
  unfold check_2445d4f8a228_54 reached
  decide
example : check_2445d4f8a228_54 20240229 20240229 ∧ check_2445d4f8a228_54 20240229 20240301 := by
  unfold check_2445d4f8a228_54 reached
  decide

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第四十五条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_71781dd3b785_45 := reached 20110101
theorem rule_71781dd3b785_45 (d : Nat) (h : check_71781dd3b785_45 d) (later : Nat) (le : d ≤ later) :
    check_71781dd3b785_45 later := reached_later h le
example : ¬ check_71781dd3b785_45 20101231 ∧ check_71781dd3b785_45 20110101 := by
  unfold check_71781dd3b785_45 reached
  decide

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第七十一条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_580eaeaf8397_71 := reached 20140101
theorem rule_580eaeaf8397_71 (d : Nat) (h : check_580eaeaf8397_71 d) (later : Nat) (le : d ≤ later) :
    check_580eaeaf8397_71 later := reached_later h le
example : ¬ check_580eaeaf8397_71 20131231 ∧ check_580eaeaf8397_71 20140101 := by
  unfold check_580eaeaf8397_71 reached
  decide

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第六十三条（节选）　本办法自2021年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4bdb5d66fb2b_63 := reached 20210801
theorem rule_4bdb5d66fb2b_63 (d : Nat) (h : check_4bdb5d66fb2b_63 d) (later : Nat) (le : d ≤ later) :
    check_4bdb5d66fb2b_63 later := reached_later h le
example : ¬ check_4bdb5d66fb2b_63 20210731 ∧ check_4bdb5d66fb2b_63 20210801 := by
  unfold check_4bdb5d66fb2b_63 reached
  decide

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第五十条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d267e6151080_50 (published day : Nat) := reached published day
theorem rule_d267e6151080_50 (published d later : Nat) (h : check_d267e6151080_50 published d) (le : d ≤ later) :
    check_d267e6151080_50 published later := reached_later h le
example : ¬ check_d267e6151080_50 20240229 20240228 := by
  unfold check_d267e6151080_50 reached
  decide
example : check_d267e6151080_50 20240229 20240229 ∧ check_d267e6151080_50 20240229 20240301 := by
  unfold check_d267e6151080_50 reached
  decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第三十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b125842349c3_32 (published day : Nat) := reached published day
theorem rule_b125842349c3_32 (published d later : Nat) (h : check_b125842349c3_32 published d) (le : d ≤ later) :
    check_b125842349c3_32 published later := reached_later h le
example : ¬ check_b125842349c3_32 20240229 20240228 := by
  unfold check_b125842349c3_32 reached
  decide
example : check_b125842349c3_32 20240229 20240229 ∧ check_b125842349c3_32 20240229 20240301 := by
  unfold check_b125842349c3_32 reached
  decide

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第四十七条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b2b4f1052571_47 (published day : Nat) := reached published day
theorem rule_b2b4f1052571_47 (published d later : Nat) (h : check_b2b4f1052571_47 published d) (le : d ≤ later) :
    check_b2b4f1052571_47 published later := reached_later h le
example : ¬ check_b2b4f1052571_47 20240229 20240228 := by
  unfold check_b2b4f1052571_47 reached
  decide
example : check_b2b4f1052571_47 20240229 20240229 ∧ check_b2b4f1052571_47 20240229 20240301 := by
  unfold check_b2b4f1052571_47 reached
  decide

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第三十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62363bf19671_36 (published day : Nat) := reached published day
theorem rule_62363bf19671_36 (published d later : Nat) (h : check_62363bf19671_36 published d) (le : d ≤ later) :
    check_62363bf19671_36 published later := reached_later h le
example : ¬ check_62363bf19671_36 20240229 20240228 := by
  unfold check_62363bf19671_36 reached
  decide
example : check_62363bf19671_36 20240229 20240229 ∧ check_62363bf19671_36 20240229 20240301 := by
  unfold check_62363bf19671_36 reached
  decide

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第五十六条（节选）　本办法自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b9076149f48b_56 := reached 20210301
theorem rule_b9076149f48b_56 (d : Nat) (h : check_b9076149f48b_56 d) (later : Nat) (le : d ≤ later) :
    check_b9076149f48b_56 later := reached_later h le
example : ¬ check_b9076149f48b_56 20210228 ∧ check_b9076149f48b_56 20210301 := by
  unfold check_b9076149f48b_56 reached
  decide

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第六十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_221747cf4789_68 (published day : Nat) := reached published day
theorem rule_221747cf4789_68 (published d later : Nat) (h : check_221747cf4789_68 published d) (le : d ≤ later) :
    check_221747cf4789_68 published later := reached_later h le
example : ¬ check_221747cf4789_68 20240229 20240228 := by
  unfold check_221747cf4789_68 reached
  decide
example : check_221747cf4789_68 20240229 20240229 ∧ check_221747cf4789_68 20240229 20240301 := by
  unfold check_221747cf4789_68 reached
  decide

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第二十七条（节选）　本办法自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c41f018e438d_27 := reached 20071001
theorem rule_c41f018e438d_27 (d : Nat) (h : check_c41f018e438d_27 d) (later : Nat) (le : d ≤ later) :
    check_c41f018e438d_27 later := reached_later h le
example : ¬ check_c41f018e438d_27 20070930 ∧ check_c41f018e438d_27 20071001 := by
  unfold check_c41f018e438d_27 reached
  decide

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第二十七条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d59d7ef1b29_27 (published day : Nat) := reached published day
theorem rule_2d59d7ef1b29_27 (published d later : Nat) (h : check_2d59d7ef1b29_27 published d) (le : d ≤ later) :
    check_2d59d7ef1b29_27 published later := reached_later h le
example : ¬ check_2d59d7ef1b29_27 20240229 20240228 := by
  unfold check_2d59d7ef1b29_27 reached
  decide
example : check_2d59d7ef1b29_27 20240229 20240229 ∧ check_2d59d7ef1b29_27 20240229 20240301 := by
  unfold check_2d59d7ef1b29_27 reached
  decide

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第二十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_00cac4a9806e_24 (published day : Nat) := reached published day
theorem rule_00cac4a9806e_24 (published d later : Nat) (h : check_00cac4a9806e_24 published d) (le : d ≤ later) :
    check_00cac4a9806e_24 published later := reached_later h le
example : ¬ check_00cac4a9806e_24 20240229 20240228 := by
  unfold check_00cac4a9806e_24 reached
  decide
example : check_00cac4a9806e_24 20240229 20240229 ∧ check_00cac4a9806e_24 20240229 20240301 := by
  unfold check_00cac4a9806e_24 reached
  decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第七十八条（节选）　本办法自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cea0dbc5abea_78 := reached 20041001
theorem rule_cea0dbc5abea_78 (d : Nat) (h : check_cea0dbc5abea_78 d) (later : Nat) (le : d ≤ later) :
    check_cea0dbc5abea_78 later := reached_later h le
example : ¬ check_cea0dbc5abea_78 20040930 ∧ check_cea0dbc5abea_78 20041001 := by
  unfold check_cea0dbc5abea_78 reached
  decide

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第三十八条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e0bc554e1d1d_38 (published day : Nat) := reached published day
theorem rule_e0bc554e1d1d_38 (published d later : Nat) (h : check_e0bc554e1d1d_38 published d) (le : d ≤ later) :
    check_e0bc554e1d1d_38 published later := reached_later h le
example : ¬ check_e0bc554e1d1d_38 20240229 20240228 := by
  unfold check_e0bc554e1d1d_38 reached
  decide
example : check_e0bc554e1d1d_38 20240229 20240229 ∧ check_e0bc554e1d1d_38 20240229 20240301 := by
  unfold check_e0bc554e1d1d_38 reached
  decide

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第四十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30bb1f1dd100_46 (published day : Nat) := reached published day
theorem rule_30bb1f1dd100_46 (published d later : Nat) (h : check_30bb1f1dd100_46 published d) (le : d ≤ later) :
    check_30bb1f1dd100_46 published later := reached_later h le
example : ¬ check_30bb1f1dd100_46 20240229 20240228 := by
  unfold check_30bb1f1dd100_46 reached
  decide
example : check_30bb1f1dd100_46 20240229 20240229 ∧ check_30bb1f1dd100_46 20240229 20240301 := by
  unfold check_30bb1f1dd100_46 reached
  decide

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第五十六条（节选）　本办法自2012年5月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bed25dc007e5_56 := reached 20120520
theorem rule_bed25dc007e5_56 (d : Nat) (h : check_bed25dc007e5_56 d) (later : Nat) (le : d ≤ later) :
    check_bed25dc007e5_56 later := reached_later h le
example : ¬ check_bed25dc007e5_56 20120519 ∧ check_bed25dc007e5_56 20120520 := by
  unfold check_bed25dc007e5_56 reached
  decide

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第四十七条（节选）　本办法自2001年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9bcc500c60e1_47 := reached 20010701
theorem rule_9bcc500c60e1_47 (d : Nat) (h : check_9bcc500c60e1_47 d) (later : Nat) (le : d ≤ later) :
    check_9bcc500c60e1_47 later := reached_later h le
example : ¬ check_9bcc500c60e1_47 20010630 ∧ check_9bcc500c60e1_47 20010701 := by
  unfold check_9bcc500c60e1_47 reached
  decide

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第六十三条（节选）　本办法自2026年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5824505e4a11_63 := reached 20260701
theorem rule_5824505e4a11_63 (d : Nat) (h : check_5824505e4a11_63 d) (later : Nat) (le : d ≤ later) :
    check_5824505e4a11_63 later := reached_later h le
example : ¬ check_5824505e4a11_63 20260630 ∧ check_5824505e4a11_63 20260701 := by
  unfold check_5824505e4a11_63 reached
  decide

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第五十二条（节选）　本办法自2006年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c8ac1cd755d4_52 := reached 20061001
theorem rule_c8ac1cd755d4_52 (d : Nat) (h : check_c8ac1cd755d4_52 d) (later : Nat) (le : d ≤ later) :
    check_c8ac1cd755d4_52 later := reached_later h le
example : ¬ check_c8ac1cd755d4_52 20060930 ∧ check_c8ac1cd755d4_52 20061001 := by
  unfold check_c8ac1cd755d4_52 reached
  decide

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第三十三条（节选）　本办法自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94e5dbdee1f6_33 := reached 20041001
theorem rule_94e5dbdee1f6_33 (d : Nat) (h : check_94e5dbdee1f6_33 d) (later : Nat) (le : d ≤ later) :
    check_94e5dbdee1f6_33 later := reached_later h le
example : ¬ check_94e5dbdee1f6_33 20040930 ∧ check_94e5dbdee1f6_33 20041001 := by
  unfold check_94e5dbdee1f6_33 reached
  decide

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第三十八条（节选）　本办法自2003年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab29e1352fde_38 := reached 20030501
theorem rule_ab29e1352fde_38 (d : Nat) (h : check_ab29e1352fde_38 d) (later : Nat) (le : d ≤ later) :
    check_ab29e1352fde_38 later := reached_later h le
example : ¬ check_ab29e1352fde_38 20030430 ∧ check_ab29e1352fde_38 20030501 := by
  unfold check_ab29e1352fde_38 reached
  decide

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第三十九条（节选）　本办法自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca61f025824a_39 := reached 20200501
theorem rule_ca61f025824a_39 (d : Nat) (h : check_ca61f025824a_39 d) (later : Nat) (le : d ≤ later) :
    check_ca61f025824a_39 later := reached_later h le
example : ¬ check_ca61f025824a_39 20200430 ∧ check_ca61f025824a_39 20200501 := by
  unfold check_ca61f025824a_39 reached
  decide

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第二十四条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6130e969ab9d_24 (published day : Nat) := reached published day
theorem rule_6130e969ab9d_24 (published d later : Nat) (h : check_6130e969ab9d_24 published d) (le : d ≤ later) :
    check_6130e969ab9d_24 published later := reached_later h le
example : ¬ check_6130e969ab9d_24 20240229 20240228 := by
  unfold check_6130e969ab9d_24 reached
  decide
example : check_6130e969ab9d_24 20240229 20240229 ∧ check_6130e969ab9d_24 20240229 20240301 := by
  unfold check_6130e969ab9d_24 reached
  decide

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第七十四条（节选）　本办法自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d8db80da7842_74 := reached 20150301
theorem rule_d8db80da7842_74 (d : Nat) (h : check_d8db80da7842_74 d) (later : Nat) (le : d ≤ later) :
    check_d8db80da7842_74 later := reached_later h le
example : ¬ check_d8db80da7842_74 20150228 ∧ check_d8db80da7842_74 20150301 := by
  unfold check_d8db80da7842_74 reached
  decide

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第五十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_732fcf0854bd_52 (published day : Nat) := reached published day
theorem rule_732fcf0854bd_52 (published d later : Nat) (h : check_732fcf0854bd_52 published d) (le : d ≤ later) :
    check_732fcf0854bd_52 published later := reached_later h le
example : ¬ check_732fcf0854bd_52 20240229 20240228 := by
  unfold check_732fcf0854bd_52 reached
  decide
example : check_732fcf0854bd_52 20240229 20240229 ∧ check_732fcf0854bd_52 20240229 20240301 := by
  unfold check_732fcf0854bd_52 reached
  decide

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第五十六条（节选）　本办法自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7d01ea47b07_56 := reached 20091001
theorem rule_f7d01ea47b07_56 (d : Nat) (h : check_f7d01ea47b07_56 d) (later : Nat) (le : d ≤ later) :
    check_f7d01ea47b07_56 later := reached_later h le
example : ¬ check_f7d01ea47b07_56 20090930 ∧ check_f7d01ea47b07_56 20091001 := by
  unfold check_f7d01ea47b07_56 reached
  decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第一百零七条（节选）　本办法自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4eb0b0ee6bd_107 := reached 20140501
theorem rule_d4eb0b0ee6bd_107 (d : Nat) (h : check_d4eb0b0ee6bd_107 d) (later : Nat) (le : d ≤ later) :
    check_d4eb0b0ee6bd_107 later := reached_later h le
example : ¬ check_d4eb0b0ee6bd_107 20140430 ∧ check_d4eb0b0ee6bd_107 20140501 := by
  unfold check_d4eb0b0ee6bd_107 reached
  decide

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第二十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a67d45cffd37_26 (published day : Nat) := reached published day
theorem rule_a67d45cffd37_26 (published d later : Nat) (h : check_a67d45cffd37_26 published d) (le : d ≤ later) :
    check_a67d45cffd37_26 published later := reached_later h le
example : ¬ check_a67d45cffd37_26 20240229 20240228 := by
  unfold check_a67d45cffd37_26 reached
  decide
example : check_a67d45cffd37_26 20240229 20240229 ∧ check_a67d45cffd37_26 20240229 20240301 := by
  unfold check_a67d45cffd37_26 reached
  decide

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第六十四条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_561be661a124_64 := reached 20100101
theorem rule_561be661a124_64 (d : Nat) (h : check_561be661a124_64 d) (later : Nat) (le : d ≤ later) :
    check_561be661a124_64 later := reached_later h le
example : ¬ check_561be661a124_64 20091231 ∧ check_561be661a124_64 20100101 := by
  unfold check_561be661a124_64 reached
  decide

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第三十七条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_08393770acca_37 := reached 20131201
theorem rule_08393770acca_37 (d : Nat) (h : check_08393770acca_37 d) (later : Nat) (le : d ≤ later) :
    check_08393770acca_37 later := reached_later h le
example : ¬ check_08393770acca_37 20131130 ∧ check_08393770acca_37 20131201 := by
  unfold check_08393770acca_37 reached
  decide

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第四十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7e62a9b07b49_49 (published day : Nat) := reached published day
theorem rule_7e62a9b07b49_49 (published d later : Nat) (h : check_7e62a9b07b49_49 published d) (le : d ≤ later) :
    check_7e62a9b07b49_49 published later := reached_later h le
example : ¬ check_7e62a9b07b49_49 20240229 20240228 := by
  unfold check_7e62a9b07b49_49 reached
  decide
example : check_7e62a9b07b49_49 20240229 20240229 ∧ check_7e62a9b07b49_49 20240229 20240301 := by
  unfold check_7e62a9b07b49_49 reached
  decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第九十二条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_942a65b11222_92 := reached 20100301
theorem rule_942a65b11222_92 (d : Nat) (h : check_942a65b11222_92 d) (later : Nat) (le : d ≤ later) :
    check_942a65b11222_92 later := reached_later h le
example : ¬ check_942a65b11222_92 20100228 ∧ check_942a65b11222_92 20100301 := by
  unfold check_942a65b11222_92 reached
  decide

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第六十八条（节选）　本条例自2011年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3d8e0b707c23_68 := reached 20111201
theorem rule_3d8e0b707c23_68 (d : Nat) (h : check_3d8e0b707c23_68 d) (later : Nat) (le : d ≤ later) :
    check_3d8e0b707c23_68 later := reached_later h le
example : ¬ check_3d8e0b707c23_68 20111130 ∧ check_3d8e0b707c23_68 20111201 := by
  unfold check_3d8e0b707c23_68 reached
  decide

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第四十二条（节选）　本条例自2010年12月5日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9a8640773da2_42 := reached 20101205
theorem rule_9a8640773da2_42 (d : Nat) (h : check_9a8640773da2_42 d) (later : Nat) (le : d ≤ later) :
    check_9a8640773da2_42 later := reached_later h le
example : ¬ check_9a8640773da2_42 20101204 ∧ check_9a8640773da2_42 20101205 := by
  unfold check_9a8640773da2_42 reached
  decide

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第三十条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0dc05f45e9b9_30 := reached 20120101
theorem rule_0dc05f45e9b9_30 (d : Nat) (h : check_0dc05f45e9b9_30 d) (later : Nat) (le : d ≤ later) :
    check_0dc05f45e9b9_30 later := reached_later h le
example : ¬ check_0dc05f45e9b9_30 20111231 ∧ check_0dc05f45e9b9_30 20120101 := by
  unfold check_0dc05f45e9b9_30 reached
  decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第八十九条（节选）　本条例自2016年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_115f71d614de_89 := reached 20160401
theorem rule_115f71d614de_89 (d : Nat) (h : check_115f71d614de_89 d) (later : Nat) (le : d ≤ later) :
    check_115f71d614de_89 later := reached_later h le
example : ¬ check_115f71d614de_89 20160331 ∧ check_115f71d614de_89 20160401 := by
  unfold check_115f71d614de_89 reached
  decide

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第三十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c400b3f14503_39 (published day : Nat) := reached published day
theorem rule_c400b3f14503_39 (published d later : Nat) (h : check_c400b3f14503_39 published d) (le : d ≤ later) :
    check_c400b3f14503_39 published later := reached_later h le
example : ¬ check_c400b3f14503_39 20240229 20240228 := by
  unfold check_c400b3f14503_39 reached
  decide
example : check_c400b3f14503_39 20240229 20240229 ∧ check_c400b3f14503_39 20240229 20240301 := by
  unfold check_c400b3f14503_39 reached
  decide

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第五十七条（节选）　本条例自2014年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0d0a0fc89a5_57 := reached 20140501
theorem rule_b0d0a0fc89a5_57 (d : Nat) (h : check_b0d0a0fc89a5_57 d) (later : Nat) (le : d ≤ later) :
    check_b0d0a0fc89a5_57 later := reached_later h le
example : ¬ check_b0d0a0fc89a5_57 20140430 ∧ check_b0d0a0fc89a5_57 20140501 := by
  unfold check_b0d0a0fc89a5_57 reached
  decide

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第四十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_39788490fa08_40 (published day : Nat) := reached published day
theorem rule_39788490fa08_40 (published d later : Nat) (h : check_39788490fa08_40 published d) (le : d ≤ later) :
    check_39788490fa08_40 published later := reached_later h le
example : ¬ check_39788490fa08_40 20240229 20240228 := by
  unfold check_39788490fa08_40 reached
  decide
example : check_39788490fa08_40 20240229 20240229 ∧ check_39788490fa08_40 20240229 20240301 := by
  unfold check_39788490fa08_40 reached
  decide

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第四十九条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47c4715ba7f8_49 := reached 20121001
theorem rule_47c4715ba7f8_49 (d : Nat) (h : check_47c4715ba7f8_49 d) (later : Nat) (le : d ≤ later) :
    check_47c4715ba7f8_49 later := reached_later h le
example : ¬ check_47c4715ba7f8_49 20120930 ∧ check_47c4715ba7f8_49 20121001 := by
  unfold check_47c4715ba7f8_49 reached
  decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第四十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_44d0d7093bf8_48 (published day : Nat) := reached published day
theorem rule_44d0d7093bf8_48 (published d later : Nat) (h : check_44d0d7093bf8_48 published d) (le : d ≤ later) :
    check_44d0d7093bf8_48 published later := reached_later h le
example : ¬ check_44d0d7093bf8_48 20240229 20240228 := by
  unfold check_44d0d7093bf8_48 reached
  decide
example : check_44d0d7093bf8_48 20240229 20240229 ∧ check_44d0d7093bf8_48 20240229 20240301 := by
  unfold check_44d0d7093bf8_48 reached
  decide

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第二十八条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87562f6119c7_28 := reached 20050101
theorem rule_87562f6119c7_28 (d : Nat) (h : check_87562f6119c7_28 d) (later : Nat) (le : d ≤ later) :
    check_87562f6119c7_28 later := reached_later h le
example : ¬ check_87562f6119c7_28 20041231 ∧ check_87562f6119c7_28 20050101 := by
  unfold check_87562f6119c7_28 reached
  decide

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第二十四条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5eb254539494_24 (published day : Nat) := reached published day
theorem rule_5eb254539494_24 (published d later : Nat) (h : check_5eb254539494_24 published d) (le : d ≤ later) :
    check_5eb254539494_24 published later := reached_later h le
example : ¬ check_5eb254539494_24 20240229 20240228 := by
  unfold check_5eb254539494_24 reached
  decide
example : check_5eb254539494_24 20240229 20240229 ∧ check_5eb254539494_24 20240229 20240301 := by
  unfold check_5eb254539494_24 reached
  decide

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第五十六条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60dc079f50f2_56 := reached 20250101
theorem rule_60dc079f50f2_56 (d : Nat) (h : check_60dc079f50f2_56 d) (later : Nat) (le : d ≤ later) :
    check_60dc079f50f2_56 later := reached_later h le
example : ¬ check_60dc079f50f2_56 20241231 ∧ check_60dc079f50f2_56 20250101 := by
  unfold check_60dc079f50f2_56 reached
  decide

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第四十一条（节选）　本条例自2001年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8f78d49542e_41 := reached 20010901
theorem rule_b8f78d49542e_41 (d : Nat) (h : check_b8f78d49542e_41 d) (later : Nat) (le : d ≤ later) :
    check_b8f78d49542e_41 later := reached_later h le
example : ¬ check_b8f78d49542e_41 20010831 ∧ check_b8f78d49542e_41 20010901 := by
  unfold check_b8f78d49542e_41 reached
  decide

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第五十六条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_882d21ad74e2_56 := reached 20131001
theorem rule_882d21ad74e2_56 (d : Nat) (h : check_882d21ad74e2_56 d) (later : Nat) (le : d ≤ later) :
    check_882d21ad74e2_56 later := reached_later h le
example : ¬ check_882d21ad74e2_56 20130930 ∧ check_882d21ad74e2_56 20131001 := by
  unfold check_882d21ad74e2_56 reached
  decide

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第三十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7b5cea3799a4_32 (published day : Nat) := reached published day
theorem rule_7b5cea3799a4_32 (published d later : Nat) (h : check_7b5cea3799a4_32 published d) (le : d ≤ later) :
    check_7b5cea3799a4_32 published later := reached_later h le
example : ¬ check_7b5cea3799a4_32 20240229 20240228 := by
  unfold check_7b5cea3799a4_32 reached
  decide
example : check_7b5cea3799a4_32 20240229 20240229 ∧ check_7b5cea3799a4_32 20240229 20240301 := by
  unfold check_7b5cea3799a4_32 reached
  decide

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第五十三条（节选）　本条例自2008年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a6d80b280cc_53 := reached 20081201
theorem rule_6a6d80b280cc_53 (d : Nat) (h : check_6a6d80b280cc_53 d) (later : Nat) (le : d ≤ later) :
    check_6a6d80b280cc_53 later := reached_later h le
example : ¬ check_6a6d80b280cc_53 20081130 ∧ check_6a6d80b280cc_53 20081201 := by
  unfold check_6a6d80b280cc_53 reached
  decide

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第二十七条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_57107dad1d56_27 := reached 20060301
theorem rule_57107dad1d56_27 (d : Nat) (h : check_57107dad1d56_27 d) (later : Nat) (le : d ≤ later) :
    check_57107dad1d56_27 later := reached_later h le
example : ¬ check_57107dad1d56_27 20060228 ∧ check_57107dad1d56_27 20060301 := by
  unfold check_57107dad1d56_27 reached
  decide

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第三十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ad3c0fecc48_35 (published day : Nat) := reached published day
theorem rule_5ad3c0fecc48_35 (published d later : Nat) (h : check_5ad3c0fecc48_35 published d) (le : d ≤ later) :
    check_5ad3c0fecc48_35 published later := reached_later h le
example : ¬ check_5ad3c0fecc48_35 20240229 20240228 := by
  unfold check_5ad3c0fecc48_35 reached
  decide
example : check_5ad3c0fecc48_35 20240229 20240229 ∧ check_5ad3c0fecc48_35 20240229 20240301 := by
  unfold check_5ad3c0fecc48_35 reached
  decide

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第四十四条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11747e6df200_44 := reached 20210101
theorem rule_11747e6df200_44 (d : Nat) (h : check_11747e6df200_44 d) (later : Nat) (le : d ≤ later) :
    check_11747e6df200_44 later := reached_later h le
example : ¬ check_11747e6df200_44 20201231 ∧ check_11747e6df200_44 20210101 := by
  unfold check_11747e6df200_44 reached
  decide

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第二十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c5a4f7aee71e_24 (published day : Nat) := reached published day
theorem rule_c5a4f7aee71e_24 (published d later : Nat) (h : check_c5a4f7aee71e_24 published d) (le : d ≤ later) :
    check_c5a4f7aee71e_24 published later := reached_later h le
example : ¬ check_c5a4f7aee71e_24 20240229 20240228 := by
  unfold check_c5a4f7aee71e_24 reached
  decide
example : check_c5a4f7aee71e_24 20240229 20240229 ∧ check_c5a4f7aee71e_24 20240229 20240301 := by
  unfold check_c5a4f7aee71e_24 reached
  decide

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第四十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2567c2f6331b_44 (published day : Nat) := reached published day
theorem rule_2567c2f6331b_44 (published d later : Nat) (h : check_2567c2f6331b_44 published d) (le : d ≤ later) :
    check_2567c2f6331b_44 published later := reached_later h le
example : ¬ check_2567c2f6331b_44 20240229 20240228 := by
  unfold check_2567c2f6331b_44 reached
  decide
example : check_2567c2f6331b_44 20240229 20240229 ∧ check_2567c2f6331b_44 20240229 20240301 := by
  unfold check_2567c2f6331b_44 reached
  decide

end LocalLaw.Supplement
