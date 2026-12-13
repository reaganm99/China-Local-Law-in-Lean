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

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第三十一条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_762eb46939fe_31 := reached 20120301
theorem rule_762eb46939fe_31 (d : Nat) (h : check_762eb46939fe_31 d) (later : Nat) (le : d ≤ later) :
    check_762eb46939fe_31 later := reached_later h le
example : ¬ check_762eb46939fe_31 20120229 ∧ check_762eb46939fe_31 20120301 := by
  unfold check_762eb46939fe_31 reached
  decide

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第四十二条（节选）　本规定自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf55877ae53a_42 := reached 20210301
theorem rule_bf55877ae53a_42 (d : Nat) (h : check_bf55877ae53a_42 d) (later : Nat) (le : d ≤ later) :
    check_bf55877ae53a_42 later := reached_later h le
example : ¬ check_bf55877ae53a_42 20210228 ∧ check_bf55877ae53a_42 20210301 := by
  unfold check_bf55877ae53a_42 reached
  decide

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第三十四条（节选）　本条例自2002年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2bfa62861a85_34 := reached 20020701
theorem rule_2bfa62861a85_34 (d : Nat) (h : check_2bfa62861a85_34 d) (later : Nat) (le : d ≤ later) :
    check_2bfa62861a85_34 later := reached_later h le
example : ¬ check_2bfa62861a85_34 20020630 ∧ check_2bfa62861a85_34 20020701 := by
  unfold check_2bfa62861a85_34 reached
  decide

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第四十条（节选）　本条例自2020年6月6日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_33c7f98e845e_40 := reached 20200606
theorem rule_33c7f98e845e_40 (d : Nat) (h : check_33c7f98e845e_40 d) (later : Nat) (le : d ≤ later) :
    check_33c7f98e845e_40 later := reached_later h le
example : ¬ check_33c7f98e845e_40 20200605 ∧ check_33c7f98e845e_40 20200606 := by
  unfold check_33c7f98e845e_40 reached
  decide

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第二十五条（节选）　本规定自2024年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_528fa7c693c3_25 := reached 20240901
theorem rule_528fa7c693c3_25 (d : Nat) (h : check_528fa7c693c3_25 d) (later : Nat) (le : d ≤ later) :
    check_528fa7c693c3_25 later := reached_later h le
example : ¬ check_528fa7c693c3_25 20240831 ∧ check_528fa7c693c3_25 20240901 := by
  unfold check_528fa7c693c3_25 reached
  decide

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第七十五条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94f4eb59eabd_75 := reached 20220901
theorem rule_94f4eb59eabd_75 (d : Nat) (h : check_94f4eb59eabd_75 d) (later : Nat) (le : d ≤ later) :
    check_94f4eb59eabd_75 later := reached_later h le
example : ¬ check_94f4eb59eabd_75 20220831 ∧ check_94f4eb59eabd_75 20220901 := by
  unfold check_94f4eb59eabd_75 reached
  decide

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第五十条（节选）　本条例自2012年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2515c7d45b79_50 := reached 20120901
theorem rule_2515c7d45b79_50 (d : Nat) (h : check_2515c7d45b79_50 d) (later : Nat) (le : d ≤ later) :
    check_2515c7d45b79_50 later := reached_later h le
example : ¬ check_2515c7d45b79_50 20120831 ∧ check_2515c7d45b79_50 20120901 := by
  unfold check_2515c7d45b79_50 reached
  decide

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第三十二条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_67e45eb19923_32 := reached 20201001
theorem rule_67e45eb19923_32 (d : Nat) (h : check_67e45eb19923_32 d) (later : Nat) (le : d ≤ later) :
    check_67e45eb19923_32 later := reached_later h le
example : ¬ check_67e45eb19923_32 20200930 ∧ check_67e45eb19923_32 20201001 := by
  unfold check_67e45eb19923_32 reached
  decide

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第三十条（节选）　本规定自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_51bcb0cf8e0a_30 := reached 20150301
theorem rule_51bcb0cf8e0a_30 (d : Nat) (h : check_51bcb0cf8e0a_30 d) (later : Nat) (le : d ≤ later) :
    check_51bcb0cf8e0a_30 later := reached_later h le
example : ¬ check_51bcb0cf8e0a_30 20150228 ∧ check_51bcb0cf8e0a_30 20150301 := by
  unfold check_51bcb0cf8e0a_30 reached
  decide

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第二十六条（节选）　本规定自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b14ba6289a5_26 := reached 20150301
theorem rule_8b14ba6289a5_26 (d : Nat) (h : check_8b14ba6289a5_26 d) (later : Nat) (le : d ≤ later) :
    check_8b14ba6289a5_26 later := reached_later h le
example : ¬ check_8b14ba6289a5_26 20150228 ∧ check_8b14ba6289a5_26 20150301 := by
  unfold check_8b14ba6289a5_26 reached
  decide

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第二十一条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b6d160302ee2_21 (published day : Nat) := reached published day
theorem rule_b6d160302ee2_21 (published d later : Nat) (h : check_b6d160302ee2_21 published d) (le : d ≤ later) :
    check_b6d160302ee2_21 published later := reached_later h le
example : ¬ check_b6d160302ee2_21 20240229 20240228 := by
  unfold check_b6d160302ee2_21 reached
  decide
example : check_b6d160302ee2_21 20240229 20240229 ∧ check_b6d160302ee2_21 20240229 20240301 := by
  unfold check_b6d160302ee2_21 reached
  decide

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文节选
第二十五条（节选）　本规定自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e21a86e8a194_25 := reached 20160501
theorem rule_e21a86e8a194_25 (d : Nat) (h : check_e21a86e8a194_25 d) (later : Nat) (le : d ≤ later) :
    check_e21a86e8a194_25 later := reached_later h le
example : ¬ check_e21a86e8a194_25 20160430 ∧ check_e21a86e8a194_25 20160501 := by
  unfold check_e21a86e8a194_25 reached
  decide

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第四十二条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5b5b877011dc_42 := reached 20210701
theorem rule_5b5b877011dc_42 (d : Nat) (h : check_5b5b877011dc_42 d) (later : Nat) (le : d ≤ later) :
    check_5b5b877011dc_42 later := reached_later h le
example : ¬ check_5b5b877011dc_42 20210630 ∧ check_5b5b877011dc_42 20210701 := by
  unfold check_5b5b877011dc_42 reached
  decide

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
原文节选
第十六条（节选）　本规定自2002年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5224918ca12_16 := reached 20020601
theorem rule_d5224918ca12_16 (d : Nat) (h : check_d5224918ca12_16 d) (later : Nat) (le : d ≤ later) :
    check_d5224918ca12_16 later := reached_later h le
example : ¬ check_d5224918ca12_16 20020531 ∧ check_d5224918ca12_16 20020601 := by
  unfold check_d5224918ca12_16 reached
  decide

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第八十一条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7de648ef3620_81 (published day : Nat) := reached published day
theorem rule_7de648ef3620_81 (published d later : Nat) (h : check_7de648ef3620_81 published d) (le : d ≤ later) :
    check_7de648ef3620_81 published later := reached_later h le
example : ¬ check_7de648ef3620_81 20240229 20240228 := by
  unfold check_7de648ef3620_81 reached
  decide
example : check_7de648ef3620_81 20240229 20240229 ∧ check_7de648ef3620_81 20240229 20240301 := by
  unfold check_7de648ef3620_81 reached
  decide

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第四十条（节选）　本条例自1996年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af5ba4684db7_40 := reached 19961001
theorem rule_af5ba4684db7_40 (d : Nat) (h : check_af5ba4684db7_40 d) (later : Nat) (le : d ≤ later) :
    check_af5ba4684db7_40 later := reached_later h le
example : ¬ check_af5ba4684db7_40 19960930 ∧ check_af5ba4684db7_40 19961001 := by
  unfold check_af5ba4684db7_40 reached
  decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第九十九条（节选）　本条例自2020年4月10日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f983cac7d49_99 := reached 20200410
theorem rule_9f983cac7d49_99 (d : Nat) (h : check_9f983cac7d49_99 d) (later : Nat) (le : d ≤ later) :
    check_9f983cac7d49_99 later := reached_later h le
example : ¬ check_9f983cac7d49_99 20200409 ∧ check_9f983cac7d49_99 20200410 := by
  unfold check_9f983cac7d49_99 reached
  decide

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第五十五条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56181f5cf451_55 := reached 20200501
theorem rule_56181f5cf451_55 (d : Nat) (h : check_56181f5cf451_55 d) (later : Nat) (le : d ≤ later) :
    check_56181f5cf451_55 later := reached_later h le
example : ¬ check_56181f5cf451_55 20200430 ∧ check_56181f5cf451_55 20200501 := by
  unfold check_56181f5cf451_55 reached
  decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第九十五条（节选）　本规定自2011年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8951bc663b8b_95 := reached 20110401
theorem rule_8951bc663b8b_95 (d : Nat) (h : check_8951bc663b8b_95 d) (later : Nat) (le : d ≤ later) :
    check_8951bc663b8b_95 later := reached_later h le
example : ¬ check_8951bc663b8b_95 20110331 ∧ check_8951bc663b8b_95 20110401 := by
  unfold check_8951bc663b8b_95 reached
  decide

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第二十三条（节选）　本规定自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ef1299d72aa_23 := reached 20060101
theorem rule_0ef1299d72aa_23 (d : Nat) (h : check_0ef1299d72aa_23 d) (later : Nat) (le : d ≤ later) :
    check_0ef1299d72aa_23 later := reached_later h le
example : ¬ check_0ef1299d72aa_23 20051231 ∧ check_0ef1299d72aa_23 20060101 := by
  unfold check_0ef1299d72aa_23 reached
  decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第六十五条（节选）　本条例自2023年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c9246deba8e8_65 := reached 20230201
theorem rule_c9246deba8e8_65 (d : Nat) (h : check_c9246deba8e8_65 d) (later : Nat) (le : d ≤ later) :
    check_c9246deba8e8_65 later := reached_later h le
example : ¬ check_c9246deba8e8_65 20230131 ∧ check_c9246deba8e8_65 20230201 := by
  unfold check_c9246deba8e8_65 reached
  decide

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第四十八条（节选）　本条例自1996年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_40a5d7374c2c_48 := reached 19961001
theorem rule_40a5d7374c2c_48 (d : Nat) (h : check_40a5d7374c2c_48 d) (later : Nat) (le : d ≤ later) :
    check_40a5d7374c2c_48 later := reached_later h le
example : ¬ check_40a5d7374c2c_48 19960930 ∧ check_40a5d7374c2c_48 19961001 := by
  unfold check_40a5d7374c2c_48 reached
  decide

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第四十三条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bcdf40d25b74_43 := reached 20160601
theorem rule_bcdf40d25b74_43 (d : Nat) (h : check_bcdf40d25b74_43 d) (later : Nat) (le : d ≤ later) :
    check_bcdf40d25b74_43 later := reached_later h le
example : ¬ check_bcdf40d25b74_43 20160531 ∧ check_bcdf40d25b74_43 20160601 := by
  unfold check_bcdf40d25b74_43 reached
  decide

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第四十七条（节选）　本条例自2011年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_475433db1909_47 := reached 20110601
theorem rule_475433db1909_47 (d : Nat) (h : check_475433db1909_47 d) (later : Nat) (le : d ≤ later) :
    check_475433db1909_47 later := reached_later h le
example : ¬ check_475433db1909_47 20110531 ∧ check_475433db1909_47 20110601 := by
  unfold check_475433db1909_47 reached
  decide

/- 《上海市促进农业科技进步若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037
原文节选
第二十一条（节选）　本规定自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c694a87be53_21 := reached 20250101
theorem rule_1c694a87be53_21 (d : Nat) (h : check_1c694a87be53_21 d) (later : Nat) (le : d ≤ later) :
    check_1c694a87be53_21 later := reached_later h le
example : ¬ check_1c694a87be53_21 20241231 ∧ check_1c694a87be53_21 20250101 := by
  unfold check_1c694a87be53_21 reached
  decide

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第七十二条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6fc2556db1f8_72 := reached 20210501
theorem rule_6fc2556db1f8_72 (d : Nat) (h : check_6fc2556db1f8_72 d) (later : Nat) (le : d ≤ later) :
    check_6fc2556db1f8_72 later := reached_later h le
example : ¬ check_6fc2556db1f8_72 20210430 ∧ check_6fc2556db1f8_72 20210501 := by
  unfold check_6fc2556db1f8_72 reached
  decide

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第二十五条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b4a32d80851a_25 := reached 20210101
theorem rule_b4a32d80851a_25 (d : Nat) (h : check_b4a32d80851a_25 d) (later : Nat) (le : d ≤ later) :
    check_b4a32d80851a_25 later := reached_later h le
example : ¬ check_b4a32d80851a_25 20201231 ∧ check_b4a32d80851a_25 20210101 := by
  unfold check_b4a32d80851a_25 reached
  decide

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第二十二条（节选）　本规定自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22cbefb63cac_22 := reached 20090301
theorem rule_22cbefb63cac_22 (d : Nat) (h : check_22cbefb63cac_22 d) (later : Nat) (le : d ≤ later) :
    check_22cbefb63cac_22 later := reached_later h le
example : ¬ check_22cbefb63cac_22 20090228 ∧ check_22cbefb63cac_22 20090301 := by
  unfold check_22cbefb63cac_22 reached
  decide

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第四十三条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b064a02fb8d5_43 := reached 20170601
theorem rule_b064a02fb8d5_43 (d : Nat) (h : check_b064a02fb8d5_43 d) (later : Nat) (le : d ≤ later) :
    check_b064a02fb8d5_43 later := reached_later h le
example : ¬ check_b064a02fb8d5_43 20170531 ∧ check_b064a02fb8d5_43 20170601 := by
  unfold check_b064a02fb8d5_43 reached
  decide

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第六十九条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_303415c401bf_69 := reached 20221101
theorem rule_303415c401bf_69 (d : Nat) (h : check_303415c401bf_69 d) (later : Nat) (le : d ≤ later) :
    check_303415c401bf_69 later := reached_later h le
example : ¬ check_303415c401bf_69 20221031 ∧ check_303415c401bf_69 20221101 := by
  unfold check_303415c401bf_69 reached
  decide

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第二十七条（节选）　本规定自2026年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_233745c2c5d5_27 := reached 20260301
theorem rule_233745c2c5d5_27 (d : Nat) (h : check_233745c2c5d5_27 d) (later : Nat) (le : d ≤ later) :
    check_233745c2c5d5_27 later := reached_later h le
example : ¬ check_233745c2c5d5_27 20260228 ∧ check_233745c2c5d5_27 20260301 := by
  unfold check_233745c2c5d5_27 reached
  decide

/- 《上海市促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca
原文节选
第十五条（节选）　本规定自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a03b36f81274_15 := reached 20260501
theorem rule_a03b36f81274_15 (d : Nat) (h : check_a03b36f81274_15 d) (later : Nat) (le : d ≤ later) :
    check_a03b36f81274_15 later := reached_later h le
example : ¬ check_a03b36f81274_15 20260430 ∧ check_a03b36f81274_15 20260501 := by
  unfold check_a03b36f81274_15 reached
  decide

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第六十六条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5179785fa92b_66 := reached 20240501
theorem rule_5179785fa92b_66 (d : Nat) (h : check_5179785fa92b_66 d) (later : Nat) (le : d ≤ later) :
    check_5179785fa92b_66 later := reached_later h le
example : ¬ check_5179785fa92b_66 20240430 ∧ check_5179785fa92b_66 20240501 := by
  unfold check_5179785fa92b_66 reached
  decide

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文节选
第二十二条（节选）　本规定自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6db54d7417f6_22 := reached 20090101
theorem rule_6db54d7417f6_22 (d : Nat) (h : check_6db54d7417f6_22 d) (later : Nat) (le : d ≤ later) :
    check_6db54d7417f6_22 later := reached_later h le
example : ¬ check_6db54d7417f6_22 20081231 ∧ check_6db54d7417f6_22 20090101 := by
  unfold check_6db54d7417f6_22 reached
  decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第五十三条（节选）　本条例自2013年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aed97cad5d74_53 := reached 20130401
theorem rule_aed97cad5d74_53 (d : Nat) (h : check_aed97cad5d74_53 d) (later : Nat) (le : d ≤ later) :
    check_aed97cad5d74_53 later := reached_later h le
example : ¬ check_aed97cad5d74_53 20130331 ∧ check_aed97cad5d74_53 20130401 := by
  unfold check_aed97cad5d74_53 reached
  decide

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文节选
第二十三条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3130a318148_23 := reached 20100301
theorem rule_e3130a318148_23 (d : Nat) (h : check_e3130a318148_23 d) (later : Nat) (le : d ≤ later) :
    check_e3130a318148_23 later := reached_later h le
example : ¬ check_e3130a318148_23 20100228 ∧ check_e3130a318148_23 20100301 := by
  unfold check_e3130a318148_23 reached
  decide

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第六十九条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_59b5edb871ff_69 := reached 20210101
theorem rule_59b5edb871ff_69 (d : Nat) (h : check_59b5edb871ff_69 d) (later : Nat) (le : d ≤ later) :
    check_59b5edb871ff_69 later := reached_later h le
example : ¬ check_59b5edb871ff_69 20201231 ∧ check_59b5edb871ff_69 20210101 := by
  unfold check_59b5edb871ff_69 reached
  decide

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第五十五条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_af824487afce_55 := reached 20010101
theorem rule_af824487afce_55 (d : Nat) (h : check_af824487afce_55 d) (later : Nat) (le : d ≤ later) :
    check_af824487afce_55 later := reached_later h le
example : ¬ check_af824487afce_55 20001231 ∧ check_af824487afce_55 20010101 := by
  unfold check_af824487afce_55 reached
  decide

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第三十五条（节选）　本条例自1994年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_90f9289fdf52_35 := reached 19941001
theorem rule_90f9289fdf52_35 (d : Nat) (h : check_90f9289fdf52_35 d) (later : Nat) (le : d ≤ later) :
    check_90f9289fdf52_35 later := reached_later h le
example : ¬ check_90f9289fdf52_35 19940930 ∧ check_90f9289fdf52_35 19941001 := by
  unfold check_90f9289fdf52_35 reached
  decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第七十七条（节选）　本条例自2000年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a738fb39af4d_77 := reached 20000501
theorem rule_a738fb39af4d_77 (d : Nat) (h : check_a738fb39af4d_77 d) (later : Nat) (le : d ≤ later) :
    check_a738fb39af4d_77 later := reached_later h le
example : ¬ check_a738fb39af4d_77 20000430 ∧ check_a738fb39af4d_77 20000501 := by
  unfold check_a738fb39af4d_77 reached
  decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第六十一条（节选）　本条例自2011年5月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd4abe27c286_61 := reached 20110515
theorem rule_bd4abe27c286_61 (d : Nat) (h : check_bd4abe27c286_61 d) (later : Nat) (le : d ≤ later) :
    check_bd4abe27c286_61 later := reached_later h le
example : ¬ check_bd4abe27c286_61 20110514 ∧ check_bd4abe27c286_61 20110515 := by
  unfold check_bd4abe27c286_61 reached
  decide

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第一百一十条（节选）　本条例自2021年3月20日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_47edc0560861_110 := reached 20210320
theorem rule_47edc0560861_110 (d : Nat) (h : check_47edc0560861_110 d) (later : Nat) (le : d ≤ later) :
    check_47edc0560861_110 later := reached_later h le
example : ¬ check_47edc0560861_110 20210319 ∧ check_47edc0560861_110 20210320 := by
  unfold check_47edc0560861_110 reached
  decide

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第四十二条（节选）　本条例自2018年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9bb66f7a66d1_42 := reached 20180401
theorem rule_9bb66f7a66d1_42 (d : Nat) (h : check_9bb66f7a66d1_42 d) (later : Nat) (le : d ≤ later) :
    check_9bb66f7a66d1_42 later := reached_later h le
example : ¬ check_9bb66f7a66d1_42 20180331 ∧ check_9bb66f7a66d1_42 20180401 := by
  unfold check_9bb66f7a66d1_42 reached
  decide

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第二十八条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d51453dc2516_28 := reached 20030101
theorem rule_d51453dc2516_28 (d : Nat) (h : check_d51453dc2516_28 d) (later : Nat) (le : d ≤ later) :
    check_d51453dc2516_28 later := reached_later h le
example : ¬ check_d51453dc2516_28 20021231 ∧ check_d51453dc2516_28 20030101 := by
  unfold check_d51453dc2516_28 reached
  decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第五十三条（节选）　本条例自1995年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b73823c17155_53 := reached 19950901
theorem rule_b73823c17155_53 (d : Nat) (h : check_b73823c17155_53 d) (later : Nat) (le : d ≤ later) :
    check_b73823c17155_53 later := reached_later h le
example : ¬ check_b73823c17155_53 19950831 ∧ check_b73823c17155_53 19950901 := by
  unfold check_b73823c17155_53 reached
  decide

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第八十九条（节选）　本条例自2001年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_46784262d050_89 := reached 20010301
theorem rule_46784262d050_89 (d : Nat) (h : check_46784262d050_89 d) (later : Nat) (le : d ≤ later) :
    check_46784262d050_89 later := reached_later h le
example : ¬ check_46784262d050_89 20010228 ∧ check_46784262d050_89 20010301 := by
  unfold check_46784262d050_89 reached
  decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第六十二条（节选）　本条例自2002年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c5515efa38c_62 := reached 20020501
theorem rule_0c5515efa38c_62 (d : Nat) (h : check_0c5515efa38c_62 d) (later : Nat) (le : d ≤ later) :
    check_0c5515efa38c_62 later := reached_later h le
example : ¬ check_0c5515efa38c_62 20020430 ∧ check_0c5515efa38c_62 20020501 := by
  unfold check_0c5515efa38c_62 reached
  decide

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第二十三条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6922a75821e5_23 := reached 20220101
theorem rule_6922a75821e5_23 (d : Nat) (h : check_6922a75821e5_23 d) (later : Nat) (le : d ≤ later) :
    check_6922a75821e5_23 later := reached_later h le
example : ¬ check_6922a75821e5_23 20211231 ∧ check_6922a75821e5_23 20220101 := by
  unfold check_6922a75821e5_23 reached
  decide

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第三十二条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16b1c498444e_32 := reached 20161201
theorem rule_16b1c498444e_32 (d : Nat) (h : check_16b1c498444e_32 d) (later : Nat) (le : d ≤ later) :
    check_16b1c498444e_32 later := reached_later h le
example : ¬ check_16b1c498444e_32 20161130 ∧ check_16b1c498444e_32 20161201 := by
  unfold check_16b1c498444e_32 reached
  decide

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第四十二条（节选）　本条例自2026年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7bb476508a3b_42 := reached 20260301
theorem rule_7bb476508a3b_42 (d : Nat) (h : check_7bb476508a3b_42 d) (later : Nat) (le : d ≤ later) :
    check_7bb476508a3b_42 later := reached_later h le
example : ¬ check_7bb476508a3b_42 20260228 ∧ check_7bb476508a3b_42 20260301 := by
  unfold check_7bb476508a3b_42 reached
  decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第五十五条（节选）　本条例自2003年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2fb566997ab1_55 := reached 20030101
theorem rule_2fb566997ab1_55 (d : Nat) (h : check_2fb566997ab1_55 d) (later : Nat) (le : d ≤ later) :
    check_2fb566997ab1_55 later := reached_later h le
example : ¬ check_2fb566997ab1_55 20021231 ∧ check_2fb566997ab1_55 20030101 := by
  unfold check_2fb566997ab1_55 reached
  decide

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第三十二条（节选）　本条例自1995年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e8af45c92c0a_32 := reached 19951201
theorem rule_e8af45c92c0a_32 (d : Nat) (h : check_e8af45c92c0a_32 d) (later : Nat) (le : d ≤ later) :
    check_e8af45c92c0a_32 later := reached_later h le
example : ¬ check_e8af45c92c0a_32 19951130 ∧ check_e8af45c92c0a_32 19951201 := by
  unfold check_e8af45c92c0a_32 reached
  decide

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第五十七条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0805a830aefd_57 := reached 20240101
theorem rule_0805a830aefd_57 (d : Nat) (h : check_0805a830aefd_57 d) (later : Nat) (le : d ≤ later) :
    check_0805a830aefd_57 later := reached_later h le
example : ¬ check_0805a830aefd_57 20231231 ∧ check_0805a830aefd_57 20240101 := by
  unfold check_0805a830aefd_57 reached
  decide

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第二十九条（节选）　本条例自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_494cf19965a3_29 := reached 20021001
theorem rule_494cf19965a3_29 (d : Nat) (h : check_494cf19965a3_29 d) (later : Nat) (le : d ≤ later) :
    check_494cf19965a3_29 later := reached_later h le
example : ¬ check_494cf19965a3_29 20020930 ∧ check_494cf19965a3_29 20021001 := by
  unfold check_494cf19965a3_29 reached
  decide

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第二十六条（节选）　本规定自2015年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be7c0a20b66a_26 := reached 20151101
theorem rule_be7c0a20b66a_26 (d : Nat) (h : check_be7c0a20b66a_26 d) (later : Nat) (le : d ≤ later) :
    check_be7c0a20b66a_26 later := reached_later h le
example : ¬ check_be7c0a20b66a_26 20151031 ∧ check_be7c0a20b66a_26 20151101 := by
  unfold check_be7c0a20b66a_26 reached
  decide

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第六十八条（节选）　本条例自2025年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c63def2813fc_68 := reached 20251201
theorem rule_c63def2813fc_68 (d : Nat) (h : check_c63def2813fc_68 d) (later : Nat) (le : d ≤ later) :
    check_c63def2813fc_68 later := reached_later h le
example : ¬ check_c63def2813fc_68 20251130 ∧ check_c63def2813fc_68 20251201 := by
  unfold check_c63def2813fc_68 reached
  decide

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第二十一条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c6cf1b4271b6_21 := reached 20010101
theorem rule_c6cf1b4271b6_21 (d : Nat) (h : check_c6cf1b4271b6_21 d) (later : Nat) (le : d ≤ later) :
    check_c6cf1b4271b6_21 later := reached_later h le
example : ¬ check_c6cf1b4271b6_21 20001231 ∧ check_c6cf1b4271b6_21 20010101 := by
  unfold check_c6cf1b4271b6_21 reached
  decide

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第三十五条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f1af66b8aff_35 := reached 20060301
theorem rule_4f1af66b8aff_35 (d : Nat) (h : check_4f1af66b8aff_35 d) (later : Nat) (le : d ≤ later) :
    check_4f1af66b8aff_35 later := reached_later h le
example : ¬ check_4f1af66b8aff_35 20060228 ∧ check_4f1af66b8aff_35 20060301 := by
  unfold check_4f1af66b8aff_35 reached
  decide

/- 《上海市商品包装物减量若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d786bd28914b5
原文节选
第十二条（节选）　本规定自2013年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53a8a738416f_12 := reached 20130201
theorem rule_53a8a738416f_12 (d : Nat) (h : check_53a8a738416f_12 d) (later : Nat) (le : d ≤ later) :
    check_53a8a738416f_12 later := reached_later h le
example : ¬ check_53a8a738416f_12 20130131 ∧ check_53a8a738416f_12 20130201 := by
  unfold check_53a8a738416f_12 reached
  decide

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第三十五条（节选）　本条例自2014年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4e0a855a74b7_35 := reached 20140401
theorem rule_4e0a855a74b7_35 (d : Nat) (h : check_4e0a855a74b7_35 d) (later : Nat) (le : d ≤ later) :
    check_4e0a855a74b7_35 later := reached_later h le
example : ¬ check_4e0a855a74b7_35 20140331 ∧ check_4e0a855a74b7_35 20140401 := by
  unfold check_4e0a855a74b7_35 reached
  decide

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第四十三条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ca0bdcdcb82c_43 := reached 19990101
theorem rule_ca0bdcdcb82c_43 (d : Nat) (h : check_ca0bdcdcb82c_43 d) (later : Nat) (le : d ≤ later) :
    check_ca0bdcdcb82c_43 later := reached_later h le
example : ¬ check_ca0bdcdcb82c_43 19981231 ∧ check_ca0bdcdcb82c_43 19990101 := by
  unfold check_ca0bdcdcb82c_43 reached
  decide

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第三十八条（节选）　本条例自2013年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_655bb45f217c_38 := reached 20130701
theorem rule_655bb45f217c_38 (d : Nat) (h : check_655bb45f217c_38 d) (later : Nat) (le : d ≤ later) :
    check_655bb45f217c_38 later := reached_later h le
example : ¬ check_655bb45f217c_38 20130630 ∧ check_655bb45f217c_38 20130701 := by
  unfold check_655bb45f217c_38 reached
  decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第六十三条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9563f9fdfd6_63 := reached 20110101
theorem rule_f9563f9fdfd6_63 (d : Nat) (h : check_f9563f9fdfd6_63 d) (later : Nat) (le : d ≤ later) :
    check_f9563f9fdfd6_63 later := reached_later h le
example : ¬ check_f9563f9fdfd6_63 20101231 ∧ check_f9563f9fdfd6_63 20110101 := by
  unfold check_f9563f9fdfd6_63 reached
  decide

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第六十四条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b4826a0ef79_64 := reached 20210901
theorem rule_6b4826a0ef79_64 (d : Nat) (h : check_6b4826a0ef79_64 d) (later : Nat) (le : d ≤ later) :
    check_6b4826a0ef79_64 later := reached_later h le
example : ¬ check_6b4826a0ef79_64 20210831 ∧ check_6b4826a0ef79_64 20210901 := by
  unfold check_6b4826a0ef79_64 reached
  decide

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第四十三条（节选）　本条例自2012年7月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36f69333fd7f_43 := reached 20120715
theorem rule_36f69333fd7f_43 (d : Nat) (h : check_36f69333fd7f_43 d) (later : Nat) (le : d ≤ later) :
    check_36f69333fd7f_43 later := reached_later h le
example : ¬ check_36f69333fd7f_43 20120714 ∧ check_36f69333fd7f_43 20120715 := by
  unfold check_36f69333fd7f_43 reached
  decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第四十六条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_228b198d9dc6_46 := reached 20070101
theorem rule_228b198d9dc6_46 (d : Nat) (h : check_228b198d9dc6_46 d) (later : Nat) (le : d ≤ later) :
    check_228b198d9dc6_46 later := reached_later h le
example : ¬ check_228b198d9dc6_46 20061231 ∧ check_228b198d9dc6_46 20070101 := by
  unfold check_228b198d9dc6_46 reached
  decide

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第七十条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_60170d42a2fb_70 := reached 20230101
theorem rule_60170d42a2fb_70 (d : Nat) (h : check_60170d42a2fb_70 d) (later : Nat) (le : d ≤ later) :
    check_60170d42a2fb_70 later := reached_later h le
example : ¬ check_60170d42a2fb_70 20221231 ∧ check_60170d42a2fb_70 20230101 := by
  unfold check_60170d42a2fb_70 reached
  decide

/- 《上海市安置帮教工作规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666
原文节选
第十六条（节选）　本规定自2013年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_892a2dba3afb_16 := reached 20130401
theorem rule_892a2dba3afb_16 (d : Nat) (h : check_892a2dba3afb_16 d) (later : Nat) (le : d ≤ later) :
    check_892a2dba3afb_16 later := reached_later h le
example : ¬ check_892a2dba3afb_16 20130331 ∧ check_892a2dba3afb_16 20130401 := by
  unfold check_892a2dba3afb_16 reached
  decide

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第五十二条（节选）　本办法自2009年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3cfef4b3db1f_52 := reached 20090601
theorem rule_3cfef4b3db1f_52 (d : Nat) (h : check_3cfef4b3db1f_52 d) (later : Nat) (le : d ≤ later) :
    check_3cfef4b3db1f_52 later := reached_later h le
example : ¬ check_3cfef4b3db1f_52 20090531 ∧ check_3cfef4b3db1f_52 20090601 := by
  unfold check_3cfef4b3db1f_52 reached
  decide

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第六十八条（节选）　本办法自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_862463fa6200_68 := reached 20150301
theorem rule_862463fa6200_68 (d : Nat) (h : check_862463fa6200_68 d) (later : Nat) (le : d ≤ later) :
    check_862463fa6200_68 later := reached_later h le
example : ¬ check_862463fa6200_68 20150228 ∧ check_862463fa6200_68 20150301 := by
  unfold check_862463fa6200_68 reached
  decide

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第三十六条（节选）　本办法自1996年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ddc7d9b8d56c_36 := reached 19960401
theorem rule_ddc7d9b8d56c_36 (d : Nat) (h : check_ddc7d9b8d56c_36 d) (later : Nat) (le : d ≤ later) :
    check_ddc7d9b8d56c_36 later := reached_later h le
example : ¬ check_ddc7d9b8d56c_36 19960331 ∧ check_ddc7d9b8d56c_36 19960401 := by
  unfold check_ddc7d9b8d56c_36 reached
  decide

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第二十二条（节选）　本办法自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_073535fbf1cb_22 := reached 20060301
theorem rule_073535fbf1cb_22 (d : Nat) (h : check_073535fbf1cb_22 d) (later : Nat) (le : d ≤ later) :
    check_073535fbf1cb_22 later := reached_later h le
example : ¬ check_073535fbf1cb_22 20060228 ∧ check_073535fbf1cb_22 20060301 := by
  unfold check_073535fbf1cb_22 reached
  decide

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第三十六条（节选）　本办法自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ddbce27c6e02_36 := reached 20110301
theorem rule_ddbce27c6e02_36 (d : Nat) (h : check_ddbce27c6e02_36 d) (later : Nat) (le : d ≤ later) :
    check_ddbce27c6e02_36 later := reached_later h le
example : ¬ check_ddbce27c6e02_36 20110228 ∧ check_ddbce27c6e02_36 20110301 := by
  unfold check_ddbce27c6e02_36 reached
  decide

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第二十四条（节选）　本办法自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_338df1f281c2_24 := reached 19980101
theorem rule_338df1f281c2_24 (d : Nat) (h : check_338df1f281c2_24 d) (later : Nat) (le : d ≤ later) :
    check_338df1f281c2_24 later := reached_later h le
example : ¬ check_338df1f281c2_24 19971231 ∧ check_338df1f281c2_24 19980101 := by
  unfold check_338df1f281c2_24 reached
  decide

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第四十六条（节选）　本办法自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0fb7a48fcc14_46 := reached 20170501
theorem rule_0fb7a48fcc14_46 (d : Nat) (h : check_0fb7a48fcc14_46 d) (later : Nat) (le : d ≤ later) :
    check_0fb7a48fcc14_46 later := reached_later h le
example : ¬ check_0fb7a48fcc14_46 20170430 ∧ check_0fb7a48fcc14_46 20170501 := by
  unfold check_0fb7a48fcc14_46 reached
  decide

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第六十条（节选）　本办法自2014年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_017a46b6a220_60 := reached 20140401
theorem rule_017a46b6a220_60 (d : Nat) (h : check_017a46b6a220_60 d) (later : Nat) (le : d ≤ later) :
    check_017a46b6a220_60 later := reached_later h le
example : ¬ check_017a46b6a220_60 20140331 ∧ check_017a46b6a220_60 20140401 := by
  unfold check_017a46b6a220_60 reached
  decide

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第四十六条（节选）　本办法自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65cd11a7a5ee_46 := reached 20130501
theorem rule_65cd11a7a5ee_46 (d : Nat) (h : check_65cd11a7a5ee_46 d) (later : Nat) (le : d ≤ later) :
    check_65cd11a7a5ee_46 later := reached_later h le
example : ¬ check_65cd11a7a5ee_46 20130430 ∧ check_65cd11a7a5ee_46 20130501 := by
  unfold check_65cd11a7a5ee_46 reached
  decide

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第三十六条（节选）　本办法自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_363926a23f66_36 := reached 20121201
theorem rule_363926a23f66_36 (d : Nat) (h : check_363926a23f66_36 d) (later : Nat) (le : d ≤ later) :
    check_363926a23f66_36 later := reached_later h le
example : ¬ check_363926a23f66_36 20121130 ∧ check_363926a23f66_36 20121201 := by
  unfold check_363926a23f66_36 reached
  decide

/- 《上海市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01662b011fe80272
原文节选
第十一条（节选）　本办法自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4984a0d410fb_11 := reached 20160101
theorem rule_4984a0d410fb_11 (d : Nat) (h : check_4984a0d410fb_11 d) (later : Nat) (le : d ≤ later) :
    check_4984a0d410fb_11 later := reached_later h le
example : ¬ check_4984a0d410fb_11 20151231 ∧ check_4984a0d410fb_11 20160101 := by
  unfold check_4984a0d410fb_11 reached
  decide

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第四十四条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6bc15019d46f_44 := reached 20130101
theorem rule_6bc15019d46f_44 (d : Nat) (h : check_6bc15019d46f_44 d) (later : Nat) (le : d ≤ later) :
    check_6bc15019d46f_44 later := reached_later h le
example : ¬ check_6bc15019d46f_44 20121231 ∧ check_6bc15019d46f_44 20130101 := by
  unfold check_6bc15019d46f_44 reached
  decide

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第三十三条（节选）　本条例自1995年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ff44c957235_33 := reached 19950301
theorem rule_6ff44c957235_33 (d : Nat) (h : check_6ff44c957235_33 d) (later : Nat) (le : d ≤ later) :
    check_6ff44c957235_33 later := reached_later h le
example : ¬ check_6ff44c957235_33 19950228 ∧ check_6ff44c957235_33 19950301 := by
  unfold check_6ff44c957235_33 reached
  decide

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第三十九条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_142b5a1330fc_39 := reached 20170701
theorem rule_142b5a1330fc_39 (d : Nat) (h : check_142b5a1330fc_39 d) (later : Nat) (le : d ≤ later) :
    check_142b5a1330fc_39 later := reached_later h le
example : ¬ check_142b5a1330fc_39 20170630 ∧ check_142b5a1330fc_39 20170701 := by
  unfold check_142b5a1330fc_39 reached
  decide

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第五十五条（节选）　本条例自1995年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_104aa92e6ec7_55 := reached 19950501
theorem rule_104aa92e6ec7_55 (d : Nat) (h : check_104aa92e6ec7_55 d) (later : Nat) (le : d ≤ later) :
    check_104aa92e6ec7_55 later := reached_later h le
example : ¬ check_104aa92e6ec7_55 19950430 ∧ check_104aa92e6ec7_55 19950501 := by
  unfold check_104aa92e6ec7_55 reached
  decide

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第四十五条（节选）　本条例自2012年6月10日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35b03af98b37_45 := reached 20120610
theorem rule_35b03af98b37_45 (d : Nat) (h : check_35b03af98b37_45 d) (later : Nat) (le : d ≤ later) :
    check_35b03af98b37_45 later := reached_later h le
example : ¬ check_35b03af98b37_45 20120609 ∧ check_35b03af98b37_45 20120610 := by
  unfold check_35b03af98b37_45 reached
  decide

/- 《上海市市级预算审查监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4ee163511
原文节选
第十七条（节选）　本规定自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ac82bcee2ac5_17 := reached 20020101
theorem rule_ac82bcee2ac5_17 (d : Nat) (h : check_ac82bcee2ac5_17 d) (later : Nat) (le : d ≤ later) :
    check_ac82bcee2ac5_17 later := reached_later h le
example : ¬ check_ac82bcee2ac5_17 20011231 ∧ check_ac82bcee2ac5_17 20020101 := by
  unfold check_ac82bcee2ac5_17 reached
  decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第六十三条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0520e5e1d2ae_63 := reached 20141001
theorem rule_0520e5e1d2ae_63 (d : Nat) (h : check_0520e5e1d2ae_63 d) (later : Nat) (le : d ≤ later) :
    check_0520e5e1d2ae_63 later := reached_later h le
example : ¬ check_0520e5e1d2ae_63 20140930 ∧ check_0520e5e1d2ae_63 20141001 := by
  unfold check_0520e5e1d2ae_63 reached
  decide

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文节选
第二十条（节选）　本条例自2000年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c911e051243c_20 := reached 20000101
theorem rule_c911e051243c_20 (d : Nat) (h : check_c911e051243c_20 d) (later : Nat) (le : d ≤ later) :
    check_c911e051243c_20 later := reached_later h le
example : ¬ check_c911e051243c_20 19991231 ∧ check_c911e051243c_20 20000101 := by
  unfold check_c911e051243c_20 reached
  decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第七十条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d7062fcb715b_70 := reached 20120301
theorem rule_d7062fcb715b_70 (d : Nat) (h : check_d7062fcb715b_70 d) (later : Nat) (le : d ≤ later) :
    check_d7062fcb715b_70 later := reached_later h le
example : ¬ check_d7062fcb715b_70 20120229 ∧ check_d7062fcb715b_70 20120301 := by
  unfold check_d7062fcb715b_70 reached
  decide

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第四十六条（节选）　本条例自1994年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_881baf7c18cf_46 := reached 19941101
theorem rule_881baf7c18cf_46 (d : Nat) (h : check_881baf7c18cf_46 d) (later : Nat) (le : d ≤ later) :
    check_881baf7c18cf_46 later := reached_later h le
example : ¬ check_881baf7c18cf_46 19941031 ∧ check_881baf7c18cf_46 19941101 := by
  unfold check_881baf7c18cf_46 reached
  decide

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第三十六条（节选）　本条例自2009年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bfa4b7a34e12_36 := reached 20090601
theorem rule_bfa4b7a34e12_36 (d : Nat) (h : check_bfa4b7a34e12_36 d) (later : Nat) (le : d ≤ later) :
    check_bfa4b7a34e12_36 later := reached_later h le
example : ¬ check_bfa4b7a34e12_36 20090531 ∧ check_bfa4b7a34e12_36 20090601 := by
  unfold check_bfa4b7a34e12_36 reached
  decide

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第七十四条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c72788648042_74 := reached 20211101
theorem rule_c72788648042_74 (d : Nat) (h : check_c72788648042_74 d) (later : Nat) (le : d ≤ later) :
    check_c72788648042_74 later := reached_later h le
example : ¬ check_c72788648042_74 20211031 ∧ check_c72788648042_74 20211101 := by
  unfold check_c72788648042_74 reached
  decide

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第二十九条（节选）　本条例自1995年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2c0142faf49a_29 := reached 19950701
theorem rule_2c0142faf49a_29 (d : Nat) (h : check_2c0142faf49a_29 d) (later : Nat) (le : d ≤ later) :
    check_2c0142faf49a_29 later := reached_later h le
example : ¬ check_2c0142faf49a_29 19950630 ∧ check_2c0142faf49a_29 19950701 := by
  unfold check_2c0142faf49a_29 reached
  decide

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第二十四条（节选）　本规定自2009年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_074fa8033073_24 := reached 20090801
theorem rule_074fa8033073_24 (d : Nat) (h : check_074fa8033073_24 d) (later : Nat) (le : d ≤ later) :
    check_074fa8033073_24 later := reached_later h le
example : ¬ check_074fa8033073_24 20090731 ∧ check_074fa8033073_24 20090801 := by
  unfold check_074fa8033073_24 reached
  decide

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第五十三条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_efc9d9465cf8_53 := reached 20200501
theorem rule_efc9d9465cf8_53 (d : Nat) (h : check_efc9d9465cf8_53 d) (later : Nat) (le : d ≤ later) :
    check_efc9d9465cf8_53 later := reached_later h le
example : ¬ check_efc9d9465cf8_53 20200430 ∧ check_efc9d9465cf8_53 20200501 := by
  unfold check_efc9d9465cf8_53 reached
  decide

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第三十八条（节选）　本条例自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_901fbde0c448_38 := reached 20231201
theorem rule_901fbde0c448_38 (d : Nat) (h : check_901fbde0c448_38 d) (later : Nat) (le : d ≤ later) :
    check_901fbde0c448_38 later := reached_later h le
example : ¬ check_901fbde0c448_38 20231130 ∧ check_901fbde0c448_38 20231201 := by
  unfold check_901fbde0c448_38 reached
  decide

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第四十条（节选）　本条例自2025年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_508530a13f21_40 := reached 20250201
theorem rule_508530a13f21_40 (d : Nat) (h : check_508530a13f21_40 d) (later : Nat) (le : d ≤ later) :
    check_508530a13f21_40 later := reached_later h le
example : ¬ check_508530a13f21_40 20250131 ∧ check_508530a13f21_40 20250201 := by
  unfold check_508530a13f21_40 reached
  decide

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第六十条（节选）　本条例自2024年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3fad0a1087d9_60 := reached 20240201
theorem rule_3fad0a1087d9_60 (d : Nat) (h : check_3fad0a1087d9_60 d) (later : Nat) (le : d ≤ later) :
    check_3fad0a1087d9_60 later := reached_later h le
example : ¬ check_3fad0a1087d9_60 20240131 ∧ check_3fad0a1087d9_60 20240201 := by
  unfold check_3fad0a1087d9_60 reached
  decide

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第六十五条（节选）　本条例自2024年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7d11432b70f0_65 := reached 20241001
theorem rule_7d11432b70f0_65 (d : Nat) (h : check_7d11432b70f0_65 d) (later : Nat) (le : d ≤ later) :
    check_7d11432b70f0_65 later := reached_later h le
example : ¬ check_7d11432b70f0_65 20240930 ∧ check_7d11432b70f0_65 20241001 := by
  unfold check_7d11432b70f0_65 reached
  decide

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第五十九条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4201e9beaee2_59 := reached 20200501
theorem rule_4201e9beaee2_59 (d : Nat) (h : check_4201e9beaee2_59 d) (later : Nat) (le : d ≤ later) :
    check_4201e9beaee2_59 later := reached_later h le
example : ¬ check_4201e9beaee2_59 20200430 ∧ check_4201e9beaee2_59 20200501 := by
  unfold check_4201e9beaee2_59 reached
  decide

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第三十条（节选）　本条例自2015年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e1c0a8b502c2_30 := reached 20150501
theorem rule_e1c0a8b502c2_30 (d : Nat) (h : check_e1c0a8b502c2_30 d) (later : Nat) (le : d ≤ later) :
    check_e1c0a8b502c2_30 later := reached_later h le
example : ¬ check_e1c0a8b502c2_30 20150430 ∧ check_e1c0a8b502c2_30 20150501 := by
  unfold check_e1c0a8b502c2_30 reached
  decide

end LocalLaw.Supplement
