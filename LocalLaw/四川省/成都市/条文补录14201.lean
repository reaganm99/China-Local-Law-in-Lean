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

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第二十九条（节选）　本实施办法自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69225fb6b000_29 := reached 20211101
theorem rule_69225fb6b000_29 (d : Nat) (h : check_69225fb6b000_29 d) (later : Nat) (le : d ≤ later) :
    check_69225fb6b000_29 later := reached_later h le
example : ¬ check_69225fb6b000_29 20211031 ∧ check_69225fb6b000_29 20211101 := by
  unfold check_69225fb6b000_29 reached
  decide

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第三十九条（节选）　本条例自2020年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd93cda3a578_39 := reached 20201201
theorem rule_fd93cda3a578_39 (d : Nat) (h : check_fd93cda3a578_39 d) (later : Nat) (le : d ≤ later) :
    check_fd93cda3a578_39 later := reached_later h le
example : ¬ check_fd93cda3a578_39 20201130 ∧ check_fd93cda3a578_39 20201201 := by
  unfold check_fd93cda3a578_39 reached
  decide

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第三十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd803b1c39d5_37 (published day : Nat) := reached published day
theorem rule_fd803b1c39d5_37 (published d later : Nat) (h : check_fd803b1c39d5_37 published d) (le : d ≤ later) :
    check_fd803b1c39d5_37 published later := reached_later h le
example : ¬ check_fd803b1c39d5_37 20240229 20240228 := by
  unfold check_fd803b1c39d5_37 reached
  decide
example : check_fd803b1c39d5_37 20240229 20240229 ∧ check_fd803b1c39d5_37 20240229 20240301 := by
  unfold check_fd803b1c39d5_37 reached
  decide

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第七十二条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aafa900937ca_72 := reached 20230101
theorem rule_aafa900937ca_72 (d : Nat) (h : check_aafa900937ca_72 d) (later : Nat) (le : d ≤ later) :
    check_aafa900937ca_72 later := reached_later h le
example : ¬ check_aafa900937ca_72 20221231 ∧ check_aafa900937ca_72 20230101 := by
  unfold check_aafa900937ca_72 reached
  decide

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第五十五条（节选）　本条例自2025年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_96e70077625b_55 := reached 20250601
theorem rule_96e70077625b_55 (d : Nat) (h : check_96e70077625b_55 d) (later : Nat) (le : d ≤ later) :
    check_96e70077625b_55 later := reached_later h le
example : ¬ check_96e70077625b_55 20250531 ∧ check_96e70077625b_55 20250601 := by
  unfold check_96e70077625b_55 reached
  decide

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第四十一条（节选）　本条例自2025年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b41c3236617_41 := reached 20250801
theorem rule_2b41c3236617_41 (d : Nat) (h : check_2b41c3236617_41 d) (later : Nat) (le : d ≤ later) :
    check_2b41c3236617_41 later := reached_later h le
example : ¬ check_2b41c3236617_41 20250731 ∧ check_2b41c3236617_41 20250801 := by
  unfold check_2b41c3236617_41 reached
  decide

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第三十二条（节选）　本条例自2026年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81eb5e09953f_32 := reached 20260601
theorem rule_81eb5e09953f_32 (d : Nat) (h : check_81eb5e09953f_32 d) (later : Nat) (le : d ≤ later) :
    check_81eb5e09953f_32 later := reached_later h le
example : ¬ check_81eb5e09953f_32 20260531 ∧ check_81eb5e09953f_32 20260601 := by
  unfold check_81eb5e09953f_32 reached
  decide

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第三十六条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a88d2e34a41d_36 := reached 20221201
theorem rule_a88d2e34a41d_36 (d : Nat) (h : check_a88d2e34a41d_36 d) (later : Nat) (le : d ≤ later) :
    check_a88d2e34a41d_36 later := reached_later h le
example : ¬ check_a88d2e34a41d_36 20221130 ∧ check_a88d2e34a41d_36 20221201 := by
  unfold check_a88d2e34a41d_36 reached
  decide

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文节选
第二十五条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c70095156d47_25 := reached 20230101
theorem rule_c70095156d47_25 (d : Nat) (h : check_c70095156d47_25 d) (later : Nat) (le : d ≤ later) :
    check_c70095156d47_25 later := reached_later h le
example : ¬ check_c70095156d47_25 20221231 ∧ check_c70095156d47_25 20230101 := by
  unfold check_c70095156d47_25 reached
  decide

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第三十三条（节选）　本条例自2017年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4c9598dcd48e_33 := reached 20170201
theorem rule_4c9598dcd48e_33 (d : Nat) (h : check_4c9598dcd48e_33 d) (later : Nat) (le : d ≤ later) :
    check_4c9598dcd48e_33 later := reached_later h le
example : ¬ check_4c9598dcd48e_33 20170131 ∧ check_4c9598dcd48e_33 20170201 := by
  unfold check_4c9598dcd48e_33 reached
  decide

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第六十四条（节选）　本条例自2016年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f429f881d0e9_64 := reached 20160801
theorem rule_f429f881d0e9_64 (d : Nat) (h : check_f429f881d0e9_64 d) (later : Nat) (le : d ≤ later) :
    check_f429f881d0e9_64 later := reached_later h le
example : ¬ check_f429f881d0e9_64 20160731 ∧ check_f429f881d0e9_64 20160801 := by
  unfold check_f429f881d0e9_64 reached
  decide

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第四十条（节选）　本条例自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b453f2f8185_40 := reached 20220601
theorem rule_0b453f2f8185_40 (d : Nat) (h : check_0b453f2f8185_40 d) (later : Nat) (le : d ≤ later) :
    check_0b453f2f8185_40 later := reached_later h le
example : ¬ check_0b453f2f8185_40 20220531 ∧ check_0b453f2f8185_40 20220601 := by
  unfold check_0b453f2f8185_40 reached
  decide

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第三十六条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9d4a7a2729ee_36 := reached 20141001
theorem rule_9d4a7a2729ee_36 (d : Nat) (h : check_9d4a7a2729ee_36 d) (later : Nat) (le : d ≤ later) :
    check_9d4a7a2729ee_36 later := reached_later h le
example : ¬ check_9d4a7a2729ee_36 20140930 ∧ check_9d4a7a2729ee_36 20141001 := by
  unfold check_9d4a7a2729ee_36 reached
  decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第七十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13842227fe27_77 (published day : Nat) := reached published day
theorem rule_13842227fe27_77 (published d later : Nat) (h : check_13842227fe27_77 published d) (le : d ≤ later) :
    check_13842227fe27_77 published later := reached_later h le
example : ¬ check_13842227fe27_77 20240229 20240228 := by
  unfold check_13842227fe27_77 reached
  decide
example : check_13842227fe27_77 20240229 20240229 ∧ check_13842227fe27_77 20240229 20240301 := by
  unfold check_13842227fe27_77 reached
  decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第八十三条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e8fa2328d344_83 := reached 20170801
theorem rule_e8fa2328d344_83 (d : Nat) (h : check_e8fa2328d344_83 d) (later : Nat) (le : d ≤ later) :
    check_e8fa2328d344_83 later := reached_later h le
example : ¬ check_e8fa2328d344_83 20170731 ∧ check_e8fa2328d344_83 20170801 := by
  unfold check_e8fa2328d344_83 reached
  decide

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第三十四条（节选）　本条例自2023年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3c7f56a488ab_34 := reached 20231001
theorem rule_3c7f56a488ab_34 (d : Nat) (h : check_3c7f56a488ab_34 d) (later : Nat) (le : d ≤ later) :
    check_3c7f56a488ab_34 later := reached_later h le
example : ¬ check_3c7f56a488ab_34 20230930 ∧ check_3c7f56a488ab_34 20231001 := by
  unfold check_3c7f56a488ab_34 reached
  decide

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第四十八条（节选）　本条例自2017年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0828bd8d83dc_48 := reached 20171201
theorem rule_0828bd8d83dc_48 (d : Nat) (h : check_0828bd8d83dc_48 d) (later : Nat) (le : d ≤ later) :
    check_0828bd8d83dc_48 later := reached_later h le
example : ¬ check_0828bd8d83dc_48 20171130 ∧ check_0828bd8d83dc_48 20171201 := by
  unfold check_0828bd8d83dc_48 reached
  decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第七十四条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_41d7b33bcc53_74 := reached 20170601
theorem rule_41d7b33bcc53_74 (d : Nat) (h : check_41d7b33bcc53_74 d) (later : Nat) (le : d ≤ later) :
    check_41d7b33bcc53_74 later := reached_later h le
example : ¬ check_41d7b33bcc53_74 20170531 ∧ check_41d7b33bcc53_74 20170601 := by
  unfold check_41d7b33bcc53_74 reached
  decide

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第四十七条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c61c57343173_47 := reached 20221201
theorem rule_c61c57343173_47 (d : Nat) (h : check_c61c57343173_47 d) (later : Nat) (le : d ≤ later) :
    check_c61c57343173_47 later := reached_later h le
example : ¬ check_c61c57343173_47 20221130 ∧ check_c61c57343173_47 20221201 := by
  unfold check_c61c57343173_47 reached
  decide

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第六十五条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e5d34c41c2db_65 := reached 20211001
theorem rule_e5d34c41c2db_65 (d : Nat) (h : check_e5d34c41c2db_65 d) (later : Nat) (le : d ≤ later) :
    check_e5d34c41c2db_65 later := reached_later h le
example : ¬ check_e5d34c41c2db_65 20210930 ∧ check_e5d34c41c2db_65 20211001 := by
  unfold check_e5d34c41c2db_65 reached
  decide

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第三十条（节选）　本条例自2023年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0dc2fec6ae05_30 := reached 20230201
theorem rule_0dc2fec6ae05_30 (d : Nat) (h : check_0dc2fec6ae05_30 d) (later : Nat) (le : d ≤ later) :
    check_0dc2fec6ae05_30 later := reached_later h le
example : ¬ check_0dc2fec6ae05_30 20230131 ∧ check_0dc2fec6ae05_30 20230201 := by
  unfold check_0dc2fec6ae05_30 reached
  decide

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第四十三条（节选）　本条例自2012年3月8日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_02a158a1f9fd_43 := reached 20120308
theorem rule_02a158a1f9fd_43 (d : Nat) (h : check_02a158a1f9fd_43 d) (later : Nat) (le : d ≤ later) :
    check_02a158a1f9fd_43 later := reached_later h le
example : ¬ check_02a158a1f9fd_43 20120307 ∧ check_02a158a1f9fd_43 20120308 := by
  unfold check_02a158a1f9fd_43 reached
  decide

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第二十八条（节选）　本规定自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6703b884312d_28 := reached 20070101
theorem rule_6703b884312d_28 (d : Nat) (h : check_6703b884312d_28 d) (later : Nat) (le : d ≤ later) :
    check_6703b884312d_28 later := reached_later h le
example : ¬ check_6703b884312d_28 20061231 ∧ check_6703b884312d_28 20070101 := by
  unfold check_6703b884312d_28 reached
  decide

/- 《成都市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128838f063bfd
原文节选
第十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d86a13c6cdcb_16 (published day : Nat) := reached published day
theorem rule_d86a13c6cdcb_16 (published d later : Nat) (h : check_d86a13c6cdcb_16 published d) (le : d ≤ later) :
    check_d86a13c6cdcb_16 published later := reached_later h le
example : ¬ check_d86a13c6cdcb_16 20240229 20240228 := by
  unfold check_d86a13c6cdcb_16 reached
  decide
example : check_d86a13c6cdcb_16 20240229 20240229 ∧ check_d86a13c6cdcb_16 20240229 20240301 := by
  unfold check_d86a13c6cdcb_16 reached
  decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第七十六条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_113683b3c590_76 := reached 20221201
theorem rule_113683b3c590_76 (d : Nat) (h : check_113683b3c590_76 d) (later : Nat) (le : d ≤ later) :
    check_113683b3c590_76 later := reached_later h le
example : ¬ check_113683b3c590_76 20221130 ∧ check_113683b3c590_76 20221201 := by
  unfold check_113683b3c590_76 reached
  decide

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第六十条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b038cac912cf_60 := reached 20130101
theorem rule_b038cac912cf_60 (d : Nat) (h : check_b038cac912cf_60 d) (later : Nat) (le : d ≤ later) :
    check_b038cac912cf_60 later := reached_later h le
example : ¬ check_b038cac912cf_60 20121231 ∧ check_b038cac912cf_60 20130101 := by
  unfold check_b038cac912cf_60 reached
  decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第五十六条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_56daf865b7ca_56 := reached 20140101
theorem rule_56daf865b7ca_56 (d : Nat) (h : check_56daf865b7ca_56 d) (later : Nat) (le : d ≤ later) :
    check_56daf865b7ca_56 later := reached_later h le
example : ¬ check_56daf865b7ca_56 20131231 ∧ check_56daf865b7ca_56 20140101 := by
  unfold check_56daf865b7ca_56 reached
  decide

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第五十一条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d299359a93b4_51 := reached 20161201
theorem rule_d299359a93b4_51 (d : Nat) (h : check_d299359a93b4_51 d) (later : Nat) (le : d ≤ later) :
    check_d299359a93b4_51 later := reached_later h le
example : ¬ check_d299359a93b4_51 20161130 ∧ check_d299359a93b4_51 20161201 := by
  unfold check_d299359a93b4_51 reached
  decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第六十条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fdf4e9e1e583_60 := reached 20111001
theorem rule_fdf4e9e1e583_60 (d : Nat) (h : check_fdf4e9e1e583_60 d) (later : Nat) (le : d ≤ later) :
    check_fdf4e9e1e583_60 later := reached_later h le
example : ¬ check_fdf4e9e1e583_60 20110930 ∧ check_fdf4e9e1e583_60 20111001 := by
  unfold check_fdf4e9e1e583_60 reached
  decide

/- 《成都市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2762394002
原文节选
第十三条（节选）　本规定自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4e65d7c4a9f_13 := reached 20120601
theorem rule_e4e65d7c4a9f_13 (d : Nat) (h : check_e4e65d7c4a9f_13 d) (later : Nat) (le : d ≤ later) :
    check_e4e65d7c4a9f_13 later := reached_later h le
example : ¬ check_e4e65d7c4a9f_13 20120531 ∧ check_e4e65d7c4a9f_13 20120601 := by
  unfold check_e4e65d7c4a9f_13 reached
  decide

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第五十四条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_709a0cf85ff7_54 := reached 20250101
theorem rule_709a0cf85ff7_54 (d : Nat) (h : check_709a0cf85ff7_54 d) (later : Nat) (le : d ≤ later) :
    check_709a0cf85ff7_54 later := reached_later h le
example : ¬ check_709a0cf85ff7_54 20241231 ∧ check_709a0cf85ff7_54 20250101 := by
  unfold check_709a0cf85ff7_54 reached
  decide

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第三十七条（节选）　本条例自2013年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0564e1806c3_37 := reached 20131001
theorem rule_a0564e1806c3_37 (d : Nat) (h : check_a0564e1806c3_37 d) (later : Nat) (le : d ≤ later) :
    check_a0564e1806c3_37 later := reached_later h le
example : ¬ check_a0564e1806c3_37 20130930 ∧ check_a0564e1806c3_37 20131001 := by
  unfold check_a0564e1806c3_37 reached
  decide

/- 《成都市爱国卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823c8cc65ed
原文节选
第十六条（节选）　本规定自2015年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5860e7b2867_16 := reached 20151201
theorem rule_d5860e7b2867_16 (d : Nat) (h : check_d5860e7b2867_16 d) (later : Nat) (le : d ≤ later) :
    check_d5860e7b2867_16 later := reached_later h le
example : ¬ check_d5860e7b2867_16 20151130 ∧ check_d5860e7b2867_16 20151201 := by
  unfold check_d5860e7b2867_16 reached
  decide

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第五十三条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab30fc61aa5b_53 := reached 20130101
theorem rule_ab30fc61aa5b_53 (d : Nat) (h : check_ab30fc61aa5b_53 d) (later : Nat) (le : d ≤ later) :
    check_ab30fc61aa5b_53 later := reached_later h le
example : ¬ check_ab30fc61aa5b_53 20121231 ∧ check_ab30fc61aa5b_53 20130101 := by
  unfold check_ab30fc61aa5b_53 reached
  decide

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第七十七条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a90d6335968_77 := reached 20210301
theorem rule_2a90d6335968_77 (d : Nat) (h : check_2a90d6335968_77 d) (later : Nat) (le : d ≤ later) :
    check_2a90d6335968_77 later := reached_later h le
example : ¬ check_2a90d6335968_77 20210228 ∧ check_2a90d6335968_77 20210301 := by
  unfold check_2a90d6335968_77 reached
  decide

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第六十二条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f0914e60044f_62 := reached 20230301
theorem rule_f0914e60044f_62 (d : Nat) (h : check_f0914e60044f_62 d) (later : Nat) (le : d ≤ later) :
    check_f0914e60044f_62 later := reached_later h le
example : ¬ check_f0914e60044f_62 20230228 ∧ check_f0914e60044f_62 20230301 := by
  unfold check_f0914e60044f_62 reached
  decide

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第七十六条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_959632bbfd68_76 := reached 20211001
theorem rule_959632bbfd68_76 (d : Nat) (h : check_959632bbfd68_76 d) (later : Nat) (le : d ≤ later) :
    check_959632bbfd68_76 later := reached_later h le
example : ¬ check_959632bbfd68_76 20210930 ∧ check_959632bbfd68_76 20211001 := by
  unfold check_959632bbfd68_76 reached
  decide

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第四十条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62f076ed3d17_40 := reached 20090101
theorem rule_62f076ed3d17_40 (d : Nat) (h : check_62f076ed3d17_40 d) (later : Nat) (le : d ≤ later) :
    check_62f076ed3d17_40 later := reached_later h le
example : ¬ check_62f076ed3d17_40 20081231 ∧ check_62f076ed3d17_40 20090101 := by
  unfold check_62f076ed3d17_40 reached
  decide

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第三十五条（节选）　本条例自2002年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_007131cf00a5_35 := reached 20020501
theorem rule_007131cf00a5_35 (d : Nat) (h : check_007131cf00a5_35 d) (later : Nat) (le : d ≤ later) :
    check_007131cf00a5_35 later := reached_later h le
example : ¬ check_007131cf00a5_35 20020430 ∧ check_007131cf00a5_35 20020501 := by
  unfold check_007131cf00a5_35 reached
  decide

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第三十一条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0cf9e7f12707_31 (published day : Nat) := reached published day
theorem rule_0cf9e7f12707_31 (published d later : Nat) (h : check_0cf9e7f12707_31 published d) (le : d ≤ later) :
    check_0cf9e7f12707_31 published later := reached_later h le
example : ¬ check_0cf9e7f12707_31 20240229 20240228 := by
  unfold check_0cf9e7f12707_31 reached
  decide
example : check_0cf9e7f12707_31 20240229 20240229 ∧ check_0cf9e7f12707_31 20240229 20240301 := by
  unfold check_0cf9e7f12707_31 reached
  decide

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第四十九条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_54ccddac04ca_49 := reached 20190601
theorem rule_54ccddac04ca_49 (d : Nat) (h : check_54ccddac04ca_49 d) (later : Nat) (le : d ≤ later) :
    check_54ccddac04ca_49 later := reached_later h le
example : ¬ check_54ccddac04ca_49 20190531 ∧ check_54ccddac04ca_49 20190601 := by
  unfold check_54ccddac04ca_49 reached
  decide

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第四十四条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_316db6803b46_44 := reached 20150101
theorem rule_316db6803b46_44 (d : Nat) (h : check_316db6803b46_44 d) (later : Nat) (le : d ≤ later) :
    check_316db6803b46_44 later := reached_later h le
example : ¬ check_316db6803b46_44 20141231 ∧ check_316db6803b46_44 20150101 := by
  unfold check_316db6803b46_44 reached
  decide

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第三十九条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e581c3678186_39 := reached 20190601
theorem rule_e581c3678186_39 (d : Nat) (h : check_e581c3678186_39 d) (later : Nat) (le : d ≤ later) :
    check_e581c3678186_39 later := reached_later h le
example : ¬ check_e581c3678186_39 20190531 ∧ check_e581c3678186_39 20190601 := by
  unfold check_e581c3678186_39 reached
  decide

end LocalLaw.Supplement
