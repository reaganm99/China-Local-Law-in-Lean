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

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第六十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_735b9808b856_68 (published day : Nat) := reached published day
theorem rule_735b9808b856_68 (published d later : Nat) (h : check_735b9808b856_68 published d) (le : d ≤ later) :
    check_735b9808b856_68 published later := reached_later h le
example : ¬ check_735b9808b856_68 20240229 20240228 := by
  unfold check_735b9808b856_68 reached
  decide
example : check_735b9808b856_68 20240229 20240229 ∧ check_735b9808b856_68 20240229 20240301 := by
  unfold check_735b9808b856_68 reached
  decide

/- 《关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8028d16fc
原文节选
第七条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dc80effd8c9b_7 (published day : Nat) := reached published day
theorem rule_dc80effd8c9b_7 (published d later : Nat) (h : check_dc80effd8c9b_7 published d) (le : d ≤ later) :
    check_dc80effd8c9b_7 published later := reached_later h le
example : ¬ check_dc80effd8c9b_7 20240229 20240228 := by
  unfold check_dc80effd8c9b_7 reached
  decide
example : check_dc80effd8c9b_7 20240229 20240229 ∧ check_dc80effd8c9b_7 20240229 20240301 := by
  unfold check_dc80effd8c9b_7 reached
  decide

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第三十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b7cac74d8305_33 (published day : Nat) := reached published day
theorem rule_b7cac74d8305_33 (published d later : Nat) (h : check_b7cac74d8305_33 published d) (le : d ≤ later) :
    check_b7cac74d8305_33 published later := reached_later h le
example : ¬ check_b7cac74d8305_33 20240229 20240228 := by
  unfold check_b7cac74d8305_33 reached
  decide
example : check_b7cac74d8305_33 20240229 20240229 ∧ check_b7cac74d8305_33 20240229 20240301 := by
  unfold check_b7cac74d8305_33 reached
  decide

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第七十七条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dfbd274d6aa0_77 := reached 20210301
theorem rule_dfbd274d6aa0_77 (d : Nat) (h : check_dfbd274d6aa0_77 d) (later : Nat) (le : d ≤ later) :
    check_dfbd274d6aa0_77 later := reached_later h le
example : ¬ check_dfbd274d6aa0_77 20210228 ∧ check_dfbd274d6aa0_77 20210301 := by
  unfold check_dfbd274d6aa0_77 reached
  decide

/- 《北京市专业技术人员继续教育规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77
原文节选
第十九条（节选）　本规定自1995年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fb856ee4d24c_19 := reached 19951001
theorem rule_fb856ee4d24c_19 (d : Nat) (h : check_fb856ee4d24c_19 d) (later : Nat) (le : d ≤ later) :
    check_fb856ee4d24c_19 later := reached_later h le
example : ¬ check_fb856ee4d24c_19 19950930 ∧ check_fb856ee4d24c_19 19951001 := by
  unfold check_fb856ee4d24c_19 reached
  decide

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第五十一条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a8bf81800eda_51 := reached 20140301
theorem rule_a8bf81800eda_51 (d : Nat) (h : check_a8bf81800eda_51 d) (later : Nat) (le : d ≤ later) :
    check_a8bf81800eda_51 later := reached_later h le
example : ¬ check_a8bf81800eda_51 20140228 ∧ check_a8bf81800eda_51 20140301 := by
  unfold check_a8bf81800eda_51 reached
  decide

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第五十三条（节选）　本条例自2026年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e99c62bae113_53 := reached 20260901
theorem rule_e99c62bae113_53 (d : Nat) (h : check_e99c62bae113_53 d) (later : Nat) (le : d ≤ later) :
    check_e99c62bae113_53 later := reached_later h le
example : ¬ check_e99c62bae113_53 20260831 ∧ check_e99c62bae113_53 20260901 := by
  unfold check_e99c62bae113_53 reached
  decide

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第四十二条（节选）　本条例自2003年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5640cfd8d364_42 := reached 20030901
theorem rule_5640cfd8d364_42 (d : Nat) (h : check_5640cfd8d364_42 d) (later : Nat) (le : d ≤ later) :
    check_5640cfd8d364_42 later := reached_later h le
example : ¬ check_5640cfd8d364_42 20030831 ∧ check_5640cfd8d364_42 20030901 := by
  unfold check_5640cfd8d364_42 reached
  decide

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c744bcdb48a6_37 (published day : Nat) := reached published day
theorem rule_c744bcdb48a6_37 (published d later : Nat) (h : check_c744bcdb48a6_37 published d) (le : d ≤ later) :
    check_c744bcdb48a6_37 published later := reached_later h le
example : ¬ check_c744bcdb48a6_37 20240229 20240228 := by
  unfold check_c744bcdb48a6_37 reached
  decide
example : check_c744bcdb48a6_37 20240229 20240229 ∧ check_c744bcdb48a6_37 20240229 20240301 := by
  unfold check_c744bcdb48a6_37 reached
  decide

/- 《北京市人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30
原文节选
第十七条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_18a44c7ae0a5_17 (published day : Nat) := reached published day
theorem rule_18a44c7ae0a5_17 (published d later : Nat) (h : check_18a44c7ae0a5_17 published d) (le : d ≤ later) :
    check_18a44c7ae0a5_17 published later := reached_later h le
example : ¬ check_18a44c7ae0a5_17 20240229 20240228 := by
  unfold check_18a44c7ae0a5_17 reached
  decide
example : check_18a44c7ae0a5_17 20240229 20240229 ∧ check_18a44c7ae0a5_17 20240229 20240301 := by
  unfold check_18a44c7ae0a5_17 reached
  decide

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第三十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_95b0e28bf0f0_30 (published day : Nat) := reached published day
theorem rule_95b0e28bf0f0_30 (published d later : Nat) (h : check_95b0e28bf0f0_30 published d) (le : d ≤ later) :
    check_95b0e28bf0f0_30 published later := reached_later h le
example : ¬ check_95b0e28bf0f0_30 20240229 20240228 := by
  unfold check_95b0e28bf0f0_30 reached
  decide
example : check_95b0e28bf0f0_30 20240229 20240229 ∧ check_95b0e28bf0f0_30 20240229 20240301 := by
  unfold check_95b0e28bf0f0_30 reached
  decide

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第二十四条（节选）　本规定自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3ac9ceea7c0_24 := reached 20171201
theorem rule_e3ac9ceea7c0_24 (d : Nat) (h : check_e3ac9ceea7c0_24 d) (later : Nat) (le : d ≤ later) :
    check_e3ac9ceea7c0_24 later := reached_later h le
example : ¬ check_e3ac9ceea7c0_24 20171130 ∧ check_e3ac9ceea7c0_24 20171201 := by
  unfold check_e3ac9ceea7c0_24 reached
  decide

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第五十七条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69b9fa6a7fff_57 (published day : Nat) := reached published day
theorem rule_69b9fa6a7fff_57 (published d later : Nat) (h : check_69b9fa6a7fff_57 published d) (le : d ≤ later) :
    check_69b9fa6a7fff_57 published later := reached_later h le
example : ¬ check_69b9fa6a7fff_57 20240229 20240228 := by
  unfold check_69b9fa6a7fff_57 reached
  decide
example : check_69b9fa6a7fff_57 20240229 20240229 ∧ check_69b9fa6a7fff_57 20240229 20240301 := by
  unfold check_69b9fa6a7fff_57 reached
  decide

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第八十条（节选）　本办法自2026年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c1a93b6a9d2c_80 := reached 20260901
theorem rule_c1a93b6a9d2c_80 (d : Nat) (h : check_c1a93b6a9d2c_80 d) (later : Nat) (le : d ≤ later) :
    check_c1a93b6a9d2c_80 later := reached_later h le
example : ¬ check_c1a93b6a9d2c_80 20260831 ∧ check_c1a93b6a9d2c_80 20260901 := by
  unfold check_c1a93b6a9d2c_80 reached
  decide

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第六十五条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c0e9e376f6f_65 (published day : Nat) := reached published day
theorem rule_0c0e9e376f6f_65 (published d later : Nat) (h : check_0c0e9e376f6f_65 published d) (le : d ≤ later) :
    check_0c0e9e376f6f_65 published later := reached_later h le
example : ¬ check_0c0e9e376f6f_65 20240229 20240228 := by
  unfold check_0c0e9e376f6f_65 reached
  decide
example : check_0c0e9e376f6f_65 20240229 20240229 ∧ check_0c0e9e376f6f_65 20240229 20240301 := by
  unfold check_0c0e9e376f6f_65 reached
  decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第五十条（节选）　本条例自2002年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_233cc09763ac_50 := reached 20020501
theorem rule_233cc09763ac_50 (d : Nat) (h : check_233cc09763ac_50 d) (later : Nat) (le : d ≤ later) :
    check_233cc09763ac_50 later := reached_later h le
example : ¬ check_233cc09763ac_50 20020430 ∧ check_233cc09763ac_50 20020501 := by
  unfold check_233cc09763ac_50 reached
  decide

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第九十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_00d0640f5c72_94 (published day : Nat) := reached published day
theorem rule_00d0640f5c72_94 (published d later : Nat) (h : check_00d0640f5c72_94 published d) (le : d ≤ later) :
    check_00d0640f5c72_94 published later := reached_later h le
example : ¬ check_00d0640f5c72_94 20240229 20240228 := by
  unfold check_00d0640f5c72_94 reached
  decide
example : check_00d0640f5c72_94 20240229 20240229 ∧ check_00d0640f5c72_94 20240229 20240301 := by
  unfold check_00d0640f5c72_94 reached
  decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第七十五条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22d355d9b812_75 := reached 20220901
theorem rule_22d355d9b812_75 (d : Nat) (h : check_22d355d9b812_75 d) (later : Nat) (le : d ≤ later) :
    check_22d355d9b812_75 later := reached_later h le
example : ¬ check_22d355d9b812_75 20220831 ∧ check_22d355d9b812_75 20220901 := by
  unfold check_22d355d9b812_75 reached
  decide

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第二十九条（节选）　本条例自2000年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4ef847ad2add_29 := reached 20000101
theorem rule_4ef847ad2add_29 (d : Nat) (h : check_4ef847ad2add_29 d) (later : Nat) (le : d ≤ later) :
    check_4ef847ad2add_29 later := reached_later h le
example : ¬ check_4ef847ad2add_29 19991231 ∧ check_4ef847ad2add_29 20000101 := by
  unfold check_4ef847ad2add_29 reached
  decide

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第四十三条（节选）　本条例自2001年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30c186e41709_43 := reached 20011001
theorem rule_30c186e41709_43 (d : Nat) (h : check_30c186e41709_43 d) (later : Nat) (le : d ≤ later) :
    check_30c186e41709_43 later := reached_later h le
example : ¬ check_30c186e41709_43 20010930 ∧ check_30c186e41709_43 20011001 := by
  unfold check_30c186e41709_43 reached
  decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第七十条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dc11849470fc_70 := reached 20070101
theorem rule_dc11849470fc_70 (d : Nat) (h : check_dc11849470fc_70 d) (later : Nat) (le : d ≤ later) :
    check_dc11849470fc_70 later := reached_later h le
example : ¬ check_dc11849470fc_70 20061231 ∧ check_dc11849470fc_70 20070101 := by
  unfold check_dc11849470fc_70 reached
  decide

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第四十三条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0ef8dd9b933_43 := reached 20170301
theorem rule_a0ef8dd9b933_43 (d : Nat) (h : check_a0ef8dd9b933_43 d) (later : Nat) (le : d ≤ later) :
    check_a0ef8dd9b933_43 later := reached_later h le
example : ¬ check_a0ef8dd9b933_43 20170228 ∧ check_a0ef8dd9b933_43 20170301 := by
  unfold check_a0ef8dd9b933_43 reached
  decide

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第六十七条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_70b7445c1a91_67 := reached 20230101
theorem rule_70b7445c1a91_67 (d : Nat) (h : check_70b7445c1a91_67 d) (later : Nat) (le : d ≤ later) :
    check_70b7445c1a91_67 later := reached_later h le
example : ¬ check_70b7445c1a91_67 20221231 ∧ check_70b7445c1a91_67 20230101 := by
  unfold check_70b7445c1a91_67 reached
  decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第六十一条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ddf273c16e37_61 := reached 20030101
theorem rule_ddf273c16e37_61 (d : Nat) (h : check_ddf273c16e37_61 d) (later : Nat) (le : d ≤ later) :
    check_ddf273c16e37_61 later := reached_later h le
example : ¬ check_ddf273c16e37_61 20021231 ∧ check_ddf273c16e37_61 20030101 := by
  unfold check_ddf273c16e37_61 reached
  decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第六十二条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_45c91a7b44e6_62 := reached 20071001
theorem rule_45c91a7b44e6_62 (d : Nat) (h : check_45c91a7b44e6_62 d) (later : Nat) (le : d ≤ later) :
    check_45c91a7b44e6_62 later := reached_later h le
example : ¬ check_45c91a7b44e6_62 20070930 ∧ check_45c91a7b44e6_62 20071001 := by
  unfold check_45c91a7b44e6_62 reached
  decide

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第三十五条（节选）　本规定自2003年10月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6ae6edc5ea8_35 := reached 20031015
theorem rule_c6ae6edc5ea8_35 (d : Nat) (h : check_c6ae6edc5ea8_35 d) (later : Nat) (le : d ≤ later) :
    check_c6ae6edc5ea8_35 later := reached_later h le
example : ¬ check_c6ae6edc5ea8_35 20031014 ∧ check_c6ae6edc5ea8_35 20031015 := by
  unfold check_c6ae6edc5ea8_35 reached
  decide

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第七十七条（节选）　本条例自2026年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a5d1e412c3da_77 := reached 20260701
theorem rule_a5d1e412c3da_77 (d : Nat) (h : check_a5d1e412c3da_77 d) (later : Nat) (le : d ≤ later) :
    check_a5d1e412c3da_77 later := reached_later h le
example : ¬ check_a5d1e412c3da_77 20260630 ∧ check_a5d1e412c3da_77 20260701 := by
  unfold check_a5d1e412c3da_77 reached
  decide

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第四十七条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a1870422274_47 := reached 20110301
theorem rule_7a1870422274_47 (d : Nat) (h : check_7a1870422274_47 d) (later : Nat) (le : d ≤ later) :
    check_7a1870422274_47 later := reached_later h le
example : ¬ check_7a1870422274_47 20110228 ∧ check_7a1870422274_47 20110301 := by
  unfold check_7a1870422274_47 reached
  decide

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第六十二条（节选）　本条例自1997年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60370634f57d_62 := reached 19970101
theorem rule_60370634f57d_62 (d : Nat) (h : check_60370634f57d_62 d) (later : Nat) (le : d ≤ later) :
    check_60370634f57d_62 later := reached_later h le
example : ¬ check_60370634f57d_62 19961231 ∧ check_60370634f57d_62 19970101 := by
  unfold check_60370634f57d_62 reached
  decide

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第四十条（节选）　本条例自1993年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e89f1cef2b5d_40 := reached 19930701
theorem rule_e89f1cef2b5d_40 (d : Nat) (h : check_e89f1cef2b5d_40 d) (later : Nat) (le : d ≤ later) :
    check_e89f1cef2b5d_40 later := reached_later h le
example : ¬ check_e89f1cef2b5d_40 19930630 ∧ check_e89f1cef2b5d_40 19930701 := by
  unfold check_e89f1cef2b5d_40 reached
  decide

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第三十八条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c78ade3f8e20_38 := reached 19980101
theorem rule_c78ade3f8e20_38 (d : Nat) (h : check_c78ade3f8e20_38 d) (later : Nat) (le : d ≤ later) :
    check_c78ade3f8e20_38 later := reached_later h le
example : ¬ check_c78ade3f8e20_38 19971231 ∧ check_c78ade3f8e20_38 19980101 := by
  unfold check_c78ade3f8e20_38 reached
  decide

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第七十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d2ac0144783_76 (published day : Nat) := reached published day
theorem rule_8d2ac0144783_76 (published d later : Nat) (h : check_8d2ac0144783_76 published d) (le : d ≤ later) :
    check_8d2ac0144783_76 published later := reached_later h le
example : ¬ check_8d2ac0144783_76 20240229 20240228 := by
  unfold check_8d2ac0144783_76 reached
  decide
example : check_8d2ac0144783_76 20240229 20240229 ∧ check_8d2ac0144783_76 20240229 20240301 := by
  unfold check_8d2ac0144783_76 reached
  decide

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第三十五条（节选）　本条例自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_490acade2619_35 := reached 20220601
theorem rule_490acade2619_35 (d : Nat) (h : check_490acade2619_35 d) (later : Nat) (le : d ≤ later) :
    check_490acade2619_35 later := reached_later h le
example : ¬ check_490acade2619_35 20220531 ∧ check_490acade2619_35 20220601 := by
  unfold check_490acade2619_35 reached
  decide

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第二十六条（节选）　本条例自1998年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f821c3e47422_26 := reached 19980801
theorem rule_f821c3e47422_26 (d : Nat) (h : check_f821c3e47422_26 d) (later : Nat) (le : d ≤ later) :
    check_f821c3e47422_26 later := reached_later h le
example : ¬ check_f821c3e47422_26 19980731 ∧ check_f821c3e47422_26 19980801 := by
  unfold check_f821c3e47422_26 reached
  decide

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第九十一条（节选）　本条例自2026年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_40a96db71e92_91 := reached 20260901
theorem rule_40a96db71e92_91 (d : Nat) (h : check_40a96db71e92_91 d) (later : Nat) (le : d ≤ later) :
    check_40a96db71e92_91 later := reached_later h le
example : ¬ check_40a96db71e92_91 20260831 ∧ check_40a96db71e92_91 20260901 := by
  unfold check_40a96db71e92_91 reached
  decide

/- 《北京市国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9
原文节选
第十四条（节选）　本办法自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8019fab44716_14 := reached 20160101
theorem rule_8019fab44716_14 (d : Nat) (h : check_8019fab44716_14 d) (later : Nat) (le : d ≤ later) :
    check_8019fab44716_14 later := reached_later h le
example : ¬ check_8019fab44716_14 20151231 ∧ check_8019fab44716_14 20160101 := by
  unfold check_8019fab44716_14 reached
  decide

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第三十五条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e7e0c051a5c6_35 := reached 20220101
theorem rule_e7e0c051a5c6_35 (d : Nat) (h : check_e7e0c051a5c6_35 d) (later : Nat) (le : d ≤ later) :
    check_e7e0c051a5c6_35 later := reached_later h le
example : ¬ check_e7e0c051a5c6_35 20211231 ∧ check_e7e0c051a5c6_35 20220101 := by
  unfold check_e7e0c051a5c6_35 reached
  decide

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第五十七条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d51425112e1d_57 := reached 20230101
theorem rule_d51425112e1d_57 (d : Nat) (h : check_d51425112e1d_57 d) (later : Nat) (le : d ≤ later) :
    check_d51425112e1d_57 later := reached_later h le
example : ¬ check_d51425112e1d_57 20221231 ∧ check_d51425112e1d_57 20230101 := by
  unfold check_d51425112e1d_57 reached
  decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第九十三条（节选）　本条例自2019年4月28日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6265f046b122_93 := reached 20190428
theorem rule_6265f046b122_93 (d : Nat) (h : check_6265f046b122_93 d) (later : Nat) (le : d ≤ later) :
    check_6265f046b122_93 later := reached_later h le
example : ¬ check_6265f046b122_93 20190427 ∧ check_6265f046b122_93 20190428 := by
  unfold check_6265f046b122_93 reached
  decide

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第四十三条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa34ceb6e8d4_43 := reached 20060301
theorem rule_fa34ceb6e8d4_43 (d : Nat) (h : check_fa34ceb6e8d4_43 d) (later : Nat) (le : d ≤ later) :
    check_fa34ceb6e8d4_43 later := reached_later h le
example : ¬ check_fa34ceb6e8d4_43 20060228 ∧ check_fa34ceb6e8d4_43 20060301 := by
  unfold check_fa34ceb6e8d4_43 reached
  decide

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第五十九条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_491eeed24ef3_59 := reached 20230301
theorem rule_491eeed24ef3_59 (d : Nat) (h : check_491eeed24ef3_59 d) (later : Nat) (le : d ≤ later) :
    check_491eeed24ef3_59 later := reached_later h le
example : ¬ check_491eeed24ef3_59 20230228 ∧ check_491eeed24ef3_59 20230301 := by
  unfold check_491eeed24ef3_59 reached
  decide

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_afff081e271e_29 (published day : Nat) := reached published day
theorem rule_afff081e271e_29 (published d later : Nat) (h : check_afff081e271e_29 published d) (le : d ≤ later) :
    check_afff081e271e_29 published later := reached_later h le
example : ¬ check_afff081e271e_29 20240229 20240228 := by
  unfold check_afff081e271e_29 reached
  decide
example : check_afff081e271e_29 20240229 20240229 ∧ check_afff081e271e_29 20240229 20240301 := by
  unfold check_afff081e271e_29 reached
  decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第四十三条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6975d7e377d9_43 := reached 20101201
theorem rule_6975d7e377d9_43 (d : Nat) (h : check_6975d7e377d9_43 d) (later : Nat) (le : d ≤ later) :
    check_6975d7e377d9_43 later := reached_later h le
example : ¬ check_6975d7e377d9_43 20101130 ∧ check_6975d7e377d9_43 20101201 := by
  unfold check_6975d7e377d9_43 reached
  decide

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第一百二十六条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_070b03337fb1_126 := reached 20140301
theorem rule_070b03337fb1_126 (d : Nat) (h : check_070b03337fb1_126 d) (later : Nat) (le : d ≤ later) :
    check_070b03337fb1_126 later := reached_later h le
example : ¬ check_070b03337fb1_126 20140228 ∧ check_070b03337fb1_126 20140301 := by
  unfold check_070b03337fb1_126 reached
  decide

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第二十九条（节选）　本条例自2001年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d5ae69b36cc_29 := reached 20010901
theorem rule_6d5ae69b36cc_29 (d : Nat) (h : check_6d5ae69b36cc_29 d) (later : Nat) (le : d ≤ later) :
    check_6d5ae69b36cc_29 later := reached_later h le
example : ¬ check_6d5ae69b36cc_29 20010831 ∧ check_6d5ae69b36cc_29 20010901 := by
  unfold check_6d5ae69b36cc_29 reached
  decide

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第六十条（节选）　本办法自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92bcc0147d61_60 := reached 20090301
theorem rule_92bcc0147d61_60 (d : Nat) (h : check_92bcc0147d61_60 d) (later : Nat) (le : d ≤ later) :
    check_92bcc0147d61_60 later := reached_later h le
example : ¬ check_92bcc0147d61_60 20090228 ∧ check_92bcc0147d61_60 20090301 := by
  unfold check_92bcc0147d61_60 reached
  decide

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第五十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2c574d595ee_56 (published day : Nat) := reached published day
theorem rule_c2c574d595ee_56 (published d later : Nat) (h : check_c2c574d595ee_56 published d) (le : d ≤ later) :
    check_c2c574d595ee_56 published later := reached_later h le
example : ¬ check_c2c574d595ee_56 20240229 20240228 := by
  unfold check_c2c574d595ee_56 reached
  decide
example : check_c2c574d595ee_56 20240229 20240229 ∧ check_c2c574d595ee_56 20240229 20240301 := by
  unfold check_c2c574d595ee_56 reached
  decide

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第五十一条（节选）　本办法自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_964a54902e2e_51 := reached 20100301
theorem rule_964a54902e2e_51 (d : Nat) (h : check_964a54902e2e_51 d) (later : Nat) (le : d ≤ later) :
    check_964a54902e2e_51 later := reached_later h le
example : ¬ check_964a54902e2e_51 20100228 ∧ check_964a54902e2e_51 20100301 := by
  unfold check_964a54902e2e_51 reached
  decide

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第四十九条（节选）　本办法自2009年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_608c67bfe4b5_49 := reached 20091101
theorem rule_608c67bfe4b5_49 (d : Nat) (h : check_608c67bfe4b5_49 d) (later : Nat) (le : d ≤ later) :
    check_608c67bfe4b5_49 later := reached_later h le
example : ¬ check_608c67bfe4b5_49 20091031 ∧ check_608c67bfe4b5_49 20091101 := by
  unfold check_608c67bfe4b5_49 reached
  decide

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第二十五条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a30ec14cc75_25 (published day : Nat) := reached published day
theorem rule_5a30ec14cc75_25 (published d later : Nat) (h : check_5a30ec14cc75_25 published d) (le : d ≤ later) :
    check_5a30ec14cc75_25 published later := reached_later h le
example : ¬ check_5a30ec14cc75_25 20240229 20240228 := by
  unfold check_5a30ec14cc75_25 reached
  decide
example : check_5a30ec14cc75_25 20240229 20240229 ∧ check_5a30ec14cc75_25 20240229 20240301 := by
  unfold check_5a30ec14cc75_25 reached
  decide

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第三十条（节选）　本办法自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7fd767c9e16_30 := reached 20041001
theorem rule_d7fd767c9e16_30 (d : Nat) (h : check_d7fd767c9e16_30 d) (later : Nat) (le : d ≤ later) :
    check_d7fd767c9e16_30 later := reached_later h le
example : ¬ check_d7fd767c9e16_30 20040930 ∧ check_d7fd767c9e16_30 20041001 := by
  unfold check_d7fd767c9e16_30 reached
  decide

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第四十二条（节选）　本办法自2026年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a1c3c943ebe_42 := reached 20261201
theorem rule_7a1c3c943ebe_42 (d : Nat) (h : check_7a1c3c943ebe_42 d) (later : Nat) (le : d ≤ later) :
    check_7a1c3c943ebe_42 later := reached_later h le
example : ¬ check_7a1c3c943ebe_42 20261130 ∧ check_7a1c3c943ebe_42 20261201 := by
  unfold check_7a1c3c943ebe_42 reached
  decide

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第三十九条（节选）　本办法自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a6927abf77a_39 := reached 19980101
theorem rule_0a6927abf77a_39 (d : Nat) (h : check_0a6927abf77a_39 d) (later : Nat) (le : d ≤ later) :
    check_0a6927abf77a_39 later := reached_later h le
example : ¬ check_0a6927abf77a_39 19971231 ∧ check_0a6927abf77a_39 19980101 := by
  unfold check_0a6927abf77a_39 reached
  decide

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第三十八条（节选）　本办法自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_663cc1b16af1_38 := reached 20260101
theorem rule_663cc1b16af1_38 (d : Nat) (h : check_663cc1b16af1_38 d) (later : Nat) (le : d ≤ later) :
    check_663cc1b16af1_38 later := reached_later h le
example : ¬ check_663cc1b16af1_38 20251231 ∧ check_663cc1b16af1_38 20260101 := by
  unfold check_663cc1b16af1_38 reached
  decide

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第六十五条（节选）　本办法自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4c0b22ca88a_65 := reached 20120301
theorem rule_d4c0b22ca88a_65 (d : Nat) (h : check_d4c0b22ca88a_65 d) (later : Nat) (le : d ≤ later) :
    check_d4c0b22ca88a_65 later := reached_later h le
example : ¬ check_d4c0b22ca88a_65 20120229 ∧ check_d4c0b22ca88a_65 20120301 := by
  unfold check_d4c0b22ca88a_65 reached
  decide

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第三十九条（节选）　本办法自1995年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d953da17fac_39 := reached 19950601
theorem rule_2d953da17fac_39 (d : Nat) (h : check_2d953da17fac_39 d) (later : Nat) (le : d ≤ later) :
    check_2d953da17fac_39 later := reached_later h le
example : ¬ check_2d953da17fac_39 19950531 ∧ check_2d953da17fac_39 19950601 := by
  unfold check_2d953da17fac_39 reached
  decide

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第四十二条（节选）　本办法自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_637859406bb9_42 := reached 20070301
theorem rule_637859406bb9_42 (d : Nat) (h : check_637859406bb9_42 d) (later : Nat) (le : d ≤ later) :
    check_637859406bb9_42 later := reached_later h le
example : ¬ check_637859406bb9_42 20070228 ∧ check_637859406bb9_42 20070301 := by
  unfold check_637859406bb9_42 reached
  decide

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第四十四条（节选）　本办法自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de0bb4aa3ade_44 := reached 20060301
theorem rule_de0bb4aa3ade_44 (d : Nat) (h : check_de0bb4aa3ade_44 d) (later : Nat) (le : d ≤ later) :
    check_de0bb4aa3ade_44 later := reached_later h le
example : ¬ check_de0bb4aa3ade_44 20060228 ∧ check_de0bb4aa3ade_44 20060301 := by
  unfold check_de0bb4aa3ade_44 reached
  decide

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第四十八条（节选）　本办法自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2799126a165f_48 := reached 20041001
theorem rule_2799126a165f_48 (d : Nat) (h : check_2799126a165f_48 d) (later : Nat) (le : d ≤ later) :
    check_2799126a165f_48 later := reached_later h le
example : ¬ check_2799126a165f_48 20040930 ∧ check_2799126a165f_48 20041001 := by
  unfold check_2799126a165f_48 reached
  decide

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第二十六条（节选）　本办法自1995年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a7f1ac0321c_26 := reached 19950901
theorem rule_6a7f1ac0321c_26 (d : Nat) (h : check_6a7f1ac0321c_26 d) (later : Nat) (le : d ≤ later) :
    check_6a7f1ac0321c_26 later := reached_later h le
example : ¬ check_6a7f1ac0321c_26 19950831 ∧ check_6a7f1ac0321c_26 19950901 := by
  unfold check_6a7f1ac0321c_26 reached
  decide

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第二十九条（节选）　本办法自2007年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a9d6f84a4a88_29 := reached 20070901
theorem rule_a9d6f84a4a88_29 (d : Nat) (h : check_a9d6f84a4a88_29 d) (later : Nat) (le : d ≤ later) :
    check_a9d6f84a4a88_29 later := reached_later h le
example : ¬ check_a9d6f84a4a88_29 20070831 ∧ check_a9d6f84a4a88_29 20070901 := by
  unfold check_a9d6f84a4a88_29 reached
  decide

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第二十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_290ebfbcc630_22 (published day : Nat) := reached published day
theorem rule_290ebfbcc630_22 (published d later : Nat) (h : check_290ebfbcc630_22 published d) (le : d ≤ later) :
    check_290ebfbcc630_22 published later := reached_later h le
example : ¬ check_290ebfbcc630_22 20240229 20240228 := by
  unfold check_290ebfbcc630_22 reached
  decide
example : check_290ebfbcc630_22 20240229 20240229 ∧ check_290ebfbcc630_22 20240229 20240301 := by
  unfold check_290ebfbcc630_22 reached
  decide

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第六十八条（节选）　本办法自2008年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c747a087ce4a_68 := reached 20080701
theorem rule_c747a087ce4a_68 (d : Nat) (h : check_c747a087ce4a_68 d) (later : Nat) (le : d ≤ later) :
    check_c747a087ce4a_68 later := reached_later h le
example : ¬ check_c747a087ce4a_68 20080630 ∧ check_c747a087ce4a_68 20080701 := by
  unfold check_c747a087ce4a_68 reached
  decide

/- 《北京市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
原文节选
第十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_660db7bdec4b_16 (published day : Nat) := reached published day
theorem rule_660db7bdec4b_16 (published d later : Nat) (h : check_660db7bdec4b_16 published d) (le : d ≤ later) :
    check_660db7bdec4b_16 published later := reached_later h le
example : ¬ check_660db7bdec4b_16 20240229 20240228 := by
  unfold check_660db7bdec4b_16 reached
  decide
example : check_660db7bdec4b_16 20240229 20240229 ∧ check_660db7bdec4b_16 20240229 20240301 := by
  unfold check_660db7bdec4b_16 reached
  decide

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第三十二条（节选）　本办法自1997年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27499f068498_32 := reached 19971001
theorem rule_27499f068498_32 (d : Nat) (h : check_27499f068498_32 d) (later : Nat) (le : d ≤ later) :
    check_27499f068498_32 later := reached_later h le
example : ¬ check_27499f068498_32 19970930 ∧ check_27499f068498_32 19971001 := by
  unfold check_27499f068498_32 reached
  decide

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第七十条（节选）　本办法自2010年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f0023bddd78_70 := reached 20100701
theorem rule_5f0023bddd78_70 (d : Nat) (h : check_5f0023bddd78_70 d) (later : Nat) (le : d ≤ later) :
    check_5f0023bddd78_70 later := reached_later h le
example : ¬ check_5f0023bddd78_70 20100630 ∧ check_5f0023bddd78_70 20100701 := by
  unfold check_5f0023bddd78_70 reached
  decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第一百一十一条（节选）　本办法自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b63be49b9f98_111 := reached 20050101
theorem rule_b63be49b9f98_111 (d : Nat) (h : check_b63be49b9f98_111 d) (later : Nat) (le : d ≤ later) :
    check_b63be49b9f98_111 later := reached_later h le
example : ¬ check_b63be49b9f98_111 20041231 ∧ check_b63be49b9f98_111 20050101 := by
  unfold check_b63be49b9f98_111 reached
  decide

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第二十条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b2965b41970_20 (published day : Nat) := reached published day
theorem rule_9b2965b41970_20 (published d later : Nat) (h : check_9b2965b41970_20 published d) (le : d ≤ later) :
    check_9b2965b41970_20 published later := reached_later h le
example : ¬ check_9b2965b41970_20 20240229 20240228 := by
  unfold check_9b2965b41970_20 reached
  decide
example : check_9b2965b41970_20 20240229 20240229 ∧ check_9b2965b41970_20 20240229 20240301 := by
  unfold check_9b2965b41970_20 reached
  decide

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第三十七条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_acffbde165ae_37 := reached 20121001
theorem rule_acffbde165ae_37 (d : Nat) (h : check_acffbde165ae_37 d) (later : Nat) (le : d ≤ later) :
    check_acffbde165ae_37 later := reached_later h le
example : ¬ check_acffbde165ae_37 20120930 ∧ check_acffbde165ae_37 20121001 := by
  unfold check_acffbde165ae_37 reached
  decide

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第四十一条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a418b23f3a3_41 := reached 19990101
theorem rule_3a418b23f3a3_41 (d : Nat) (h : check_3a418b23f3a3_41 d) (later : Nat) (le : d ≤ later) :
    check_3a418b23f3a3_41 later := reached_later h le
example : ¬ check_3a418b23f3a3_41 19981231 ∧ check_3a418b23f3a3_41 19990101 := by
  unfold check_3a418b23f3a3_41 reached
  decide

/- 《北京市就业援助规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
原文节选
第二十二条（节选）　本规定自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41920b4784ac_22 := reached 20120501
theorem rule_41920b4784ac_22 (d : Nat) (h : check_41920b4784ac_22 d) (later : Nat) (le : d ≤ later) :
    check_41920b4784ac_22 later := reached_later h le
example : ¬ check_41920b4784ac_22 20120430 ∧ check_41920b4784ac_22 20120501 := by
  unfold check_41920b4784ac_22 reached
  decide

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第六十七条（节选）　本条例自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eece1816ecf7_67 := reached 20021001
theorem rule_eece1816ecf7_67 (d : Nat) (h : check_eece1816ecf7_67 d) (later : Nat) (le : d ≤ later) :
    check_eece1816ecf7_67 later := reached_later h le
example : ¬ check_eece1816ecf7_67 20020930 ∧ check_eece1816ecf7_67 20021001 := by
  unfold check_eece1816ecf7_67 reached
  decide

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第一百零六条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_635dcb8af2d1_106 := reached 20160101
theorem rule_635dcb8af2d1_106 (d : Nat) (h : check_635dcb8af2d1_106 d) (later : Nat) (le : d ≤ later) :
    check_635dcb8af2d1_106 later := reached_later h le
example : ¬ check_635dcb8af2d1_106 20151231 ∧ check_635dcb8af2d1_106 20160101 := by
  unfold check_635dcb8af2d1_106 reached
  decide

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第四十五条（节选）　本条例自2003年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c8e0383d6045_45 := reached 20030701
theorem rule_c8e0383d6045_45 (d : Nat) (h : check_c8e0383d6045_45 d) (later : Nat) (le : d ≤ later) :
    check_c8e0383d6045_45 later := reached_later h le
example : ¬ check_c8e0383d6045_45 20030630 ∧ check_c8e0383d6045_45 20030701 := by
  unfold check_c8e0383d6045_45 reached
  decide

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第三十九条（节选）　本条例自2002年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c045ca4c6261_39 := reached 20021101
theorem rule_c045ca4c6261_39 (d : Nat) (h : check_c045ca4c6261_39 d) (later : Nat) (le : d ≤ later) :
    check_c045ca4c6261_39 later := reached_later h le
example : ¬ check_c045ca4c6261_39 20021031 ∧ check_c045ca4c6261_39 20021101 := by
  unfold check_c045ca4c6261_39 reached
  decide

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第五十一条（节选）　本条例自2002年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2acedd4bc502_51 := reached 20021101
theorem rule_2acedd4bc502_51 (d : Nat) (h : check_2acedd4bc502_51 d) (later : Nat) (le : d ≤ later) :
    check_2acedd4bc502_51 later := reached_later h le
example : ¬ check_2acedd4bc502_51 20021031 ∧ check_2acedd4bc502_51 20021101 := by
  unfold check_2acedd4bc502_51 reached
  decide

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第三十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d0b8878945dc_38 (published day : Nat) := reached published day
theorem rule_d0b8878945dc_38 (published d later : Nat) (h : check_d0b8878945dc_38 published d) (le : d ≤ later) :
    check_d0b8878945dc_38 published later := reached_later h le
example : ¬ check_d0b8878945dc_38 20240229 20240228 := by
  unfold check_d0b8878945dc_38 reached
  decide
example : check_d0b8878945dc_38 20240229 20240229 ∧ check_d0b8878945dc_38 20240229 20240301 := by
  unfold check_d0b8878945dc_38 reached
  decide

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第二十六条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_45d8995b8dcc_26 (published day : Nat) := reached published day
theorem rule_45d8995b8dcc_26 (published d later : Nat) (h : check_45d8995b8dcc_26 published d) (le : d ≤ later) :
    check_45d8995b8dcc_26 published later := reached_later h le
example : ¬ check_45d8995b8dcc_26 20240229 20240228 := by
  unfold check_45d8995b8dcc_26 reached
  decide
example : check_45d8995b8dcc_26 20240229 20240229 ∧ check_45d8995b8dcc_26 20240229 20240301 := by
  unfold check_45d8995b8dcc_26 reached
  decide

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第八十四条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c578a87a59e_84 := reached 20170801
theorem rule_4c578a87a59e_84 (d : Nat) (h : check_4c578a87a59e_84 d) (later : Nat) (le : d ≤ later) :
    check_4c578a87a59e_84 later := reached_later h le
example : ¬ check_4c578a87a59e_84 20170731 ∧ check_4c578a87a59e_84 20170801 := by
  unfold check_4c578a87a59e_84 reached
  decide

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第四十三条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_79c697495497_43 := reached 20211101
theorem rule_79c697495497_43 (d : Nat) (h : check_79c697495497_43 d) (later : Nat) (le : d ≤ later) :
    check_79c697495497_43 later := reached_later h le
example : ¬ check_79c697495497_43 20211031 ∧ check_79c697495497_43 20211101 := by
  unfold check_79c697495497_43 reached
  decide

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第四十三条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_68a446d89fc1_43 := reached 20180501
theorem rule_68a446d89fc1_43 (d : Nat) (h : check_68a446d89fc1_43 d) (later : Nat) (le : d ≤ later) :
    check_68a446d89fc1_43 later := reached_later h le
example : ¬ check_68a446d89fc1_43 20180430 ∧ check_68a446d89fc1_43 20180501 := by
  unfold check_68a446d89fc1_43 reached
  decide

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第五十一条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bb673a918136_51 := reached 20200501
theorem rule_bb673a918136_51 (d : Nat) (h : check_bb673a918136_51 d) (later : Nat) (le : d ≤ later) :
    check_bb673a918136_51 later := reached_later h le
example : ¬ check_bb673a918136_51 20200430 ∧ check_bb673a918136_51 20200501 := by
  unfold check_bb673a918136_51 reached
  decide

/- 《北京市查处非法客运若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0
原文节选
第十六条（节选）　本规定自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_55e51e2ce587_16 := reached 20180701
theorem rule_55e51e2ce587_16 (d : Nat) (h : check_55e51e2ce587_16 d) (later : Nat) (le : d ≤ later) :
    check_55e51e2ce587_16 later := reached_later h le
example : ¬ check_55e51e2ce587_16 20180630 ∧ check_55e51e2ce587_16 20180701 := by
  unfold check_55e51e2ce587_16 reached
  decide

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第四十一条（节选）　本条例自1996年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fcc798a40ffb_41 := reached 19961001
theorem rule_fcc798a40ffb_41 (d : Nat) (h : check_fcc798a40ffb_41 d) (later : Nat) (le : d ≤ later) :
    check_fcc798a40ffb_41 later := reached_later h le
example : ¬ check_fcc798a40ffb_41 19960930 ∧ check_fcc798a40ffb_41 19961001 := by
  unfold check_fcc798a40ffb_41 reached
  decide

/- 《北京市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
原文节选
第二十二条（节选）　本条例自1994年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c5e5fcb31220_22 := reached 19941201
theorem rule_c5e5fcb31220_22 (d : Nat) (h : check_c5e5fcb31220_22 d) (later : Nat) (le : d ≤ later) :
    check_c5e5fcb31220_22 later := reached_later h le
example : ¬ check_c5e5fcb31220_22 19941130 ∧ check_c5e5fcb31220_22 19941201 := by
  unfold check_c5e5fcb31220_22 reached
  decide

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第四十一条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_59c897e1fced_41 := reached 20160101
theorem rule_59c897e1fced_41 (d : Nat) (h : check_59c897e1fced_41 d) (later : Nat) (le : d ≤ later) :
    check_59c897e1fced_41 later := reached_later h le
example : ¬ check_59c897e1fced_41 20151231 ∧ check_59c897e1fced_41 20160101 := by
  unfold check_59c897e1fced_41 reached
  decide

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第九十五条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c07088b7d566_95 := reached 20110301
theorem rule_c07088b7d566_95 (d : Nat) (h : check_c07088b7d566_95 d) (later : Nat) (le : d ≤ later) :
    check_c07088b7d566_95 later := reached_later h le
example : ¬ check_c07088b7d566_95 20110228 ∧ check_c07088b7d566_95 20110301 := by
  unfold check_c07088b7d566_95 reached
  decide

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第四十八条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67ba9cb96090_48 := reached 20121001
theorem rule_67ba9cb96090_48 (d : Nat) (h : check_67ba9cb96090_48 d) (later : Nat) (le : d ≤ later) :
    check_67ba9cb96090_48 later := reached_later h le
example : ¬ check_67ba9cb96090_48 20120930 ∧ check_67ba9cb96090_48 20121001 := by
  unfold check_67ba9cb96090_48 reached
  decide

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第三十九条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6e07009da71d_39 := reached 20090301
theorem rule_6e07009da71d_39 (d : Nat) (h : check_6e07009da71d_39 d) (later : Nat) (le : d ≤ later) :
    check_6e07009da71d_39 later := reached_later h le
example : ¬ check_6e07009da71d_39 20090228 ∧ check_6e07009da71d_39 20090301 := by
  unfold check_6e07009da71d_39 reached
  decide

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第五十五条（节选）　本条例自2003年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c48ba73bd3a9_55 := reached 20031201
theorem rule_c48ba73bd3a9_55 (d : Nat) (h : check_c48ba73bd3a9_55 d) (later : Nat) (le : d ≤ later) :
    check_c48ba73bd3a9_55 later := reached_later h le
example : ¬ check_c48ba73bd3a9_55 20031130 ∧ check_c48ba73bd3a9_55 20031201 := by
  unfold check_c48ba73bd3a9_55 reached
  decide

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第四十六条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89753a224609_46 := reached 20130501
theorem rule_89753a224609_46 (d : Nat) (h : check_89753a224609_46 d) (later : Nat) (le : d ≤ later) :
    check_89753a224609_46 later := reached_later h le
example : ¬ check_89753a224609_46 20130430 ∧ check_89753a224609_46 20130501 := by
  unfold check_89753a224609_46 reached
  decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第一百零四条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f6387d871123_104 := reached 20200501
theorem rule_f6387d871123_104 (d : Nat) (h : check_f6387d871123_104 d) (later : Nat) (le : d ≤ later) :
    check_f6387d871123_104 later := reached_later h le
example : ¬ check_f6387d871123_104 20200430 ∧ check_f6387d871123_104 20200501 := by
  unfold check_f6387d871123_104 reached
  decide

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第七十九条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1cbc7a1b3f49_79 := reached 20120301
theorem rule_1cbc7a1b3f49_79 (d : Nat) (h : check_1cbc7a1b3f49_79 d) (later : Nat) (le : d ≤ later) :
    check_1cbc7a1b3f49_79 later := reached_later h le
example : ¬ check_1cbc7a1b3f49_79 20120229 ∧ check_1cbc7a1b3f49_79 20120301 := by
  unfold check_1cbc7a1b3f49_79 reached
  decide

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第二十八条（节选）　本条例自1997年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9760137ced04_28 := reached 19970701
theorem rule_9760137ced04_28 (d : Nat) (h : check_9760137ced04_28 d) (later : Nat) (le : d ≤ later) :
    check_9760137ced04_28 later := reached_later h le
example : ¬ check_9760137ced04_28 19970630 ∧ check_9760137ced04_28 19970701 := by
  unfold check_9760137ced04_28 reached
  decide

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第五十七条（节选）　本条例自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_37cf4ece56e5_57 := reached 20220701
theorem rule_37cf4ece56e5_57 (d : Nat) (h : check_37cf4ece56e5_57 d) (later : Nat) (le : d ≤ later) :
    check_37cf4ece56e5_57 later := reached_later h le
example : ¬ check_37cf4ece56e5_57 20220630 ∧ check_37cf4ece56e5_57 20220701 := by
  unfold check_37cf4ece56e5_57 reached
  decide

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第三十七条（节选）　本条例自1998年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d3a0e77d33e0_37 := reached 19980601
theorem rule_d3a0e77d33e0_37 (d : Nat) (h : check_d3a0e77d33e0_37 d) (later : Nat) (le : d ≤ later) :
    check_d3a0e77d33e0_37 later := reached_later h le
example : ¬ check_d3a0e77d33e0_37 19980531 ∧ check_d3a0e77d33e0_37 19980601 := by
  unfold check_d3a0e77d33e0_37 reached
  decide

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文节选
第十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b21dabd7d8d_19 (published day : Nat) := reached published day
theorem rule_2b21dabd7d8d_19 (published d later : Nat) (h : check_2b21dabd7d8d_19 published d) (le : d ≤ later) :
    check_2b21dabd7d8d_19 published later := reached_later h le
example : ¬ check_2b21dabd7d8d_19 20240229 20240228 := by
  unfold check_2b21dabd7d8d_19 reached
  decide
example : check_2b21dabd7d8d_19 20240229 20240229 ∧ check_2b21dabd7d8d_19 20240229 20240301 := by
  unfold check_2b21dabd7d8d_19 reached
  decide

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第五十六条（节选）　本条例自2022年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea7d5f1b9db0_56 := reached 20220401
theorem rule_ea7d5f1b9db0_56 (d : Nat) (h : check_ea7d5f1b9db0_56 d) (later : Nat) (le : d ≤ later) :
    check_ea7d5f1b9db0_56 later := reached_later h le
example : ¬ check_ea7d5f1b9db0_56 20220331 ∧ check_ea7d5f1b9db0_56 20220401 := by
  unfold check_ea7d5f1b9db0_56 reached
  decide

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第四十三条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d02355c26278_43 := reached 19990101
theorem rule_d02355c26278_43 (d : Nat) (h : check_d02355c26278_43 d) (later : Nat) (le : d ≤ later) :
    check_d02355c26278_43 later := reached_later h le
example : ¬ check_d02355c26278_43 19981231 ∧ check_d02355c26278_43 19990101 := by
  unfold check_d02355c26278_43 reached
  decide

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第五十五条（节选）　本条例自2007年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_20a816d10e6c_55 := reached 20070301
theorem rule_20a816d10e6c_55 (d : Nat) (h : check_20a816d10e6c_55 d) (later : Nat) (le : d ≤ later) :
    check_20a816d10e6c_55 later := reached_later h le
example : ¬ check_20a816d10e6c_55 20070228 ∧ check_20a816d10e6c_55 20070301 := by
  unfold check_20a816d10e6c_55 reached
  decide

end LocalLaw.Supplement
