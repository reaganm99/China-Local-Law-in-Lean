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

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第二十五条（节选）　本条例自2004年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb23beb2c0ac_25 := reached 20040401
theorem rule_cb23beb2c0ac_25 (d : Nat) (h : check_cb23beb2c0ac_25 d) (later : Nat) (le : d ≤ later) :
    check_cb23beb2c0ac_25 later := reached_later h le
example : ¬ check_cb23beb2c0ac_25 20040331 ∧ check_cb23beb2c0ac_25 20040401 := by
  unfold check_cb23beb2c0ac_25 reached
  decide

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第三十条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81282ad65c31_30 := reached 20100101
theorem rule_81282ad65c31_30 (d : Nat) (h : check_81282ad65c31_30 d) (later : Nat) (le : d ≤ later) :
    check_81282ad65c31_30 later := reached_later h le
example : ¬ check_81282ad65c31_30 20091231 ∧ check_81282ad65c31_30 20100101 := by
  unfold check_81282ad65c31_30 reached
  decide

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第三十九条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80aaaaa7d9dc_39 := reached 20200101
theorem rule_80aaaaa7d9dc_39 (d : Nat) (h : check_80aaaaa7d9dc_39 d) (later : Nat) (le : d ≤ later) :
    check_80aaaaa7d9dc_39 later := reached_later h le
example : ¬ check_80aaaaa7d9dc_39 20191231 ∧ check_80aaaaa7d9dc_39 20200101 := by
  unfold check_80aaaaa7d9dc_39 reached
  decide

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第三十九条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eddb072bf372_39 := reached 20250301
theorem rule_eddb072bf372_39 (d : Nat) (h : check_eddb072bf372_39 d) (later : Nat) (le : d ≤ later) :
    check_eddb072bf372_39 later := reached_later h le
example : ¬ check_eddb072bf372_39 20250228 ∧ check_eddb072bf372_39 20250301 := by
  unfold check_eddb072bf372_39 reached
  decide

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第二十八条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_970e82d344b8_28 := reached 20071001
theorem rule_970e82d344b8_28 (d : Nat) (h : check_970e82d344b8_28 d) (later : Nat) (le : d ≤ later) :
    check_970e82d344b8_28 later := reached_later h le
example : ¬ check_970e82d344b8_28 20070930 ∧ check_970e82d344b8_28 20071001 := by
  unfold check_970e82d344b8_28 reached
  decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第五十八条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65f26fa73389_58 := reached 20130501
theorem rule_65f26fa73389_58 (d : Nat) (h : check_65f26fa73389_58 d) (later : Nat) (le : d ≤ later) :
    check_65f26fa73389_58 later := reached_later h le
example : ¬ check_65f26fa73389_58 20130430 ∧ check_65f26fa73389_58 20130501 := by
  unfold check_65f26fa73389_58 reached
  decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第五十一条（节选）　本条例自2016年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_80292d0d0b18_51 := reached 20160701
theorem rule_80292d0d0b18_51 (d : Nat) (h : check_80292d0d0b18_51 d) (later : Nat) (le : d ≤ later) :
    check_80292d0d0b18_51 later := reached_later h le
example : ¬ check_80292d0d0b18_51 20160630 ∧ check_80292d0d0b18_51 20160701 := by
  unfold check_80292d0d0b18_51 reached
  decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第四十七条（节选）　本条例自2014年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8169b94bbb00_47 := reached 20141101
theorem rule_8169b94bbb00_47 (d : Nat) (h : check_8169b94bbb00_47 d) (later : Nat) (le : d ≤ later) :
    check_8169b94bbb00_47 later := reached_later h le
example : ¬ check_8169b94bbb00_47 20141031 ∧ check_8169b94bbb00_47 20141101 := by
  unfold check_8169b94bbb00_47 reached
  decide

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第三十九条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f03b27fc5762_39 := reached 20120101
theorem rule_f03b27fc5762_39 (d : Nat) (h : check_f03b27fc5762_39 d) (later : Nat) (le : d ≤ later) :
    check_f03b27fc5762_39 later := reached_later h le
example : ¬ check_f03b27fc5762_39 20111231 ∧ check_f03b27fc5762_39 20120101 := by
  unfold check_f03b27fc5762_39 reached
  decide

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第三十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06e405dce61d_36 (published day : Nat) := reached published day
theorem rule_06e405dce61d_36 (published d later : Nat) (h : check_06e405dce61d_36 published d) (le : d ≤ later) :
    check_06e405dce61d_36 published later := reached_later h le
example : ¬ check_06e405dce61d_36 20240229 20240228 := by
  unfold check_06e405dce61d_36 reached
  decide
example : check_06e405dce61d_36 20240229 20240229 ∧ check_06e405dce61d_36 20240229 20240301 := by
  unfold check_06e405dce61d_36 reached
  decide

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第三十二条（节选）　本条例自2001年3月12日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f6ee7d367eff_32 := reached 20010312
theorem rule_f6ee7d367eff_32 (d : Nat) (h : check_f6ee7d367eff_32 d) (later : Nat) (le : d ≤ later) :
    check_f6ee7d367eff_32 later := reached_later h le
example : ¬ check_f6ee7d367eff_32 20010311 ∧ check_f6ee7d367eff_32 20010312 := by
  unfold check_f6ee7d367eff_32 reached
  decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第四十五条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a502540e6cd_45 := reached 20090301
theorem rule_2a502540e6cd_45 (d : Nat) (h : check_2a502540e6cd_45 d) (later : Nat) (le : d ≤ later) :
    check_2a502540e6cd_45 later := reached_later h le
example : ¬ check_2a502540e6cd_45 20090228 ∧ check_2a502540e6cd_45 20090301 := by
  unfold check_2a502540e6cd_45 reached
  decide

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第四十五条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b84f5c8a54a7_45 := reached 20140301
theorem rule_b84f5c8a54a7_45 (d : Nat) (h : check_b84f5c8a54a7_45 d) (later : Nat) (le : d ≤ later) :
    check_b84f5c8a54a7_45 later := reached_later h le
example : ¬ check_b84f5c8a54a7_45 20140228 ∧ check_b84f5c8a54a7_45 20140301 := by
  unfold check_b84f5c8a54a7_45 reached
  decide

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第二十六条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50f6d1ab0b4c_26 := reached 20160601
theorem rule_50f6d1ab0b4c_26 (d : Nat) (h : check_50f6d1ab0b4c_26 d) (later : Nat) (le : d ≤ later) :
    check_50f6d1ab0b4c_26 later := reached_later h le
example : ¬ check_50f6d1ab0b4c_26 20160531 ∧ check_50f6d1ab0b4c_26 20160601 := by
  unfold check_50f6d1ab0b4c_26 reached
  decide

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第二十二条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c890c1d4b3fe_22 := reached 20060101
theorem rule_c890c1d4b3fe_22 (d : Nat) (h : check_c890c1d4b3fe_22 d) (later : Nat) (le : d ≤ later) :
    check_c890c1d4b3fe_22 later := reached_later h le
example : ¬ check_c890c1d4b3fe_22 20051231 ∧ check_c890c1d4b3fe_22 20060101 := by
  unfold check_c890c1d4b3fe_22 reached
  decide

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第三十九条（节选）　本条例自2021年3月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dab99ad0a425_39 := reached 20210301
theorem rule_dab99ad0a425_39 (d : Nat) (h : check_dab99ad0a425_39 d) (later : Nat) (le : d ≤ later) :
    check_dab99ad0a425_39 later := reached_later h le
example : ¬ check_dab99ad0a425_39 20210228 ∧ check_dab99ad0a425_39 20210301 := by
  unfold check_dab99ad0a425_39 reached
  decide

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第三十一条（节选）　本条例自2023年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ba5de0378f8_31 := reached 20230301
theorem rule_8ba5de0378f8_31 (d : Nat) (h : check_8ba5de0378f8_31 d) (later : Nat) (le : d ≤ later) :
    check_8ba5de0378f8_31 later := reached_later h le
example : ¬ check_8ba5de0378f8_31 20230228 ∧ check_8ba5de0378f8_31 20230301 := by
  unfold check_8ba5de0378f8_31 reached
  decide

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第三十一条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_87b01219eacf_31 := reached 20220101
theorem rule_87b01219eacf_31 (d : Nat) (h : check_87b01219eacf_31 d) (later : Nat) (le : d ≤ later) :
    check_87b01219eacf_31 later := reached_later h le
example : ¬ check_87b01219eacf_31 20211231 ∧ check_87b01219eacf_31 20220101 := by
  unfold check_87b01219eacf_31 reached
  decide

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第二十八条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_010531181eae_28 := reached 20140601
theorem rule_010531181eae_28 (d : Nat) (h : check_010531181eae_28 d) (later : Nat) (le : d ≤ later) :
    check_010531181eae_28 later := reached_later h le
example : ¬ check_010531181eae_28 20140531 ∧ check_010531181eae_28 20140601 := by
  unfold check_010531181eae_28 reached
  decide

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第三十四条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ed75a1ca7b4_34 := reached 20221001
theorem rule_6ed75a1ca7b4_34 (d : Nat) (h : check_6ed75a1ca7b4_34 d) (later : Nat) (le : d ≤ later) :
    check_6ed75a1ca7b4_34 later := reached_later h le
example : ¬ check_6ed75a1ca7b4_34 20220930 ∧ check_6ed75a1ca7b4_34 20221001 := by
  unfold check_6ed75a1ca7b4_34 reached
  decide

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第三十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7540a8dd8169_39 (published day : Nat) := reached published day
theorem rule_7540a8dd8169_39 (published d later : Nat) (h : check_7540a8dd8169_39 published d) (le : d ≤ later) :
    check_7540a8dd8169_39 published later := reached_later h le
example : ¬ check_7540a8dd8169_39 20240229 20240228 := by
  unfold check_7540a8dd8169_39 reached
  decide
example : check_7540a8dd8169_39 20240229 20240229 ∧ check_7540a8dd8169_39 20240229 20240301 := by
  unfold check_7540a8dd8169_39 reached
  decide

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第二十九条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6a6006ead327_29 := reached 20170101
theorem rule_6a6006ead327_29 (d : Nat) (h : check_6a6006ead327_29 d) (later : Nat) (le : d ≤ later) :
    check_6a6006ead327_29 later := reached_later h le
example : ¬ check_6a6006ead327_29 20161231 ∧ check_6a6006ead327_29 20170101 := by
  unfold check_6a6006ead327_29 reached
  decide

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第三十三条（节选）　本条例自2000年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7bc2d5dfc859_33 := reached 20000901
theorem rule_7bc2d5dfc859_33 (d : Nat) (h : check_7bc2d5dfc859_33 d) (later : Nat) (le : d ≤ later) :
    check_7bc2d5dfc859_33 later := reached_later h le
example : ¬ check_7bc2d5dfc859_33 20000831 ∧ check_7bc2d5dfc859_33 20000901 := by
  unfold check_7bc2d5dfc859_33 reached
  decide

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第二十一条（节选）　本条例自2017年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7b888c6c7c2_21 := reached 20170701
theorem rule_f7b888c6c7c2_21 (d : Nat) (h : check_f7b888c6c7c2_21 d) (later : Nat) (le : d ≤ later) :
    check_f7b888c6c7c2_21 later := reached_later h le
example : ¬ check_f7b888c6c7c2_21 20170630 ∧ check_f7b888c6c7c2_21 20170701 := by
  unfold check_f7b888c6c7c2_21 reached
  decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第七十二条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_59f22f234ef8_72 := reached 20130501
theorem rule_59f22f234ef8_72 (d : Nat) (h : check_59f22f234ef8_72 d) (later : Nat) (le : d ≤ later) :
    check_59f22f234ef8_72 later := reached_later h le
example : ¬ check_59f22f234ef8_72 20130430 ∧ check_59f22f234ef8_72 20130501 := by
  unfold check_59f22f234ef8_72 reached
  decide

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第四十四条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5bd3e7a2b4f3_44 := reached 20220501
theorem rule_5bd3e7a2b4f3_44 (d : Nat) (h : check_5bd3e7a2b4f3_44 d) (later : Nat) (le : d ≤ later) :
    check_5bd3e7a2b4f3_44 later := reached_later h le
example : ¬ check_5bd3e7a2b4f3_44 20220430 ∧ check_5bd3e7a2b4f3_44 20220501 := by
  unfold check_5bd3e7a2b4f3_44 reached
  decide

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第二十七条（节选）　本条例自2009年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c77d50ab62f6_27 := reached 20090501
theorem rule_c77d50ab62f6_27 (d : Nat) (h : check_c77d50ab62f6_27 d) (later : Nat) (le : d ≤ later) :
    check_c77d50ab62f6_27 later := reached_later h le
example : ¬ check_c77d50ab62f6_27 20090430 ∧ check_c77d50ab62f6_27 20090501 := by
  unfold check_c77d50ab62f6_27 reached
  decide

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第三十三条（节选）　本条例自2006年10月30日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d737ae02982_33 := reached 20061030
theorem rule_1d737ae02982_33 (d : Nat) (h : check_1d737ae02982_33 d) (later : Nat) (le : d ≤ later) :
    check_1d737ae02982_33 later := reached_later h le
example : ¬ check_1d737ae02982_33 20061029 ∧ check_1d737ae02982_33 20061030 := by
  unfold check_1d737ae02982_33 reached
  decide

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文节选
第二十二条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_429bfc4bafa0_22 := reached 20070101
theorem rule_429bfc4bafa0_22 (d : Nat) (h : check_429bfc4bafa0_22 d) (later : Nat) (le : d ≤ later) :
    check_429bfc4bafa0_22 later := reached_later h le
example : ¬ check_429bfc4bafa0_22 20061231 ∧ check_429bfc4bafa0_22 20070101 := by
  unfold check_429bfc4bafa0_22 reached
  decide

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第四十条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3d245287a44_40 := reached 20161001
theorem rule_a3d245287a44_40 (d : Nat) (h : check_a3d245287a44_40 d) (later : Nat) (le : d ≤ later) :
    check_a3d245287a44_40 later := reached_later h le
example : ¬ check_a3d245287a44_40 20160930 ∧ check_a3d245287a44_40 20161001 := by
  unfold check_a3d245287a44_40 reached
  decide

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第四十一条（节选）　本条例自2004年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8cf206011961_41 := reached 20040801
theorem rule_8cf206011961_41 (d : Nat) (h : check_8cf206011961_41 d) (later : Nat) (le : d ≤ later) :
    check_8cf206011961_41 later := reached_later h le
example : ¬ check_8cf206011961_41 20040731 ∧ check_8cf206011961_41 20040801 := by
  unfold check_8cf206011961_41 reached
  decide

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第三十三条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b58b5f2d0f0_33 := reached 20141001
theorem rule_4b58b5f2d0f0_33 (d : Nat) (h : check_4b58b5f2d0f0_33 d) (later : Nat) (le : d ≤ later) :
    check_4b58b5f2d0f0_33 later := reached_later h le
example : ¬ check_4b58b5f2d0f0_33 20140930 ∧ check_4b58b5f2d0f0_33 20141001 := by
  unfold check_4b58b5f2d0f0_33 reached
  decide

end LocalLaw.Supplement
