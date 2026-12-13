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

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第三十一条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6aed884532a2_31 := reached 20221001
theorem rule_6aed884532a2_31 (d : Nat) (h : check_6aed884532a2_31 d) (later : Nat) (le : d ≤ later) :
    check_6aed884532a2_31 later := reached_later h le
example : ¬ check_6aed884532a2_31 20220930 ∧ check_6aed884532a2_31 20221001 := by
  unfold check_6aed884532a2_31 reached
  decide

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第二十二条（节选）　本条例自2009年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9e9baa383560_22 := reached 20091001
theorem rule_9e9baa383560_22 (d : Nat) (h : check_9e9baa383560_22 d) (later : Nat) (le : d ≤ later) :
    check_9e9baa383560_22 later := reached_later h le
example : ¬ check_9e9baa383560_22 20090930 ∧ check_9e9baa383560_22 20091001 := by
  unfold check_9e9baa383560_22 reached
  decide

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第三十九条（节选）　本条例自2008年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f0a86bc985c_39 := reached 20081101
theorem rule_4f0a86bc985c_39 (d : Nat) (h : check_4f0a86bc985c_39 d) (later : Nat) (le : d ≤ later) :
    check_4f0a86bc985c_39 later := reached_later h le
example : ¬ check_4f0a86bc985c_39 20081031 ∧ check_4f0a86bc985c_39 20081101 := by
  unfold check_4f0a86bc985c_39 reached
  decide

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第三十八条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_607d4feb01b4_38 := reached 20250101
theorem rule_607d4feb01b4_38 (d : Nat) (h : check_607d4feb01b4_38 d) (later : Nat) (le : d ≤ later) :
    check_607d4feb01b4_38 later := reached_later h le
example : ¬ check_607d4feb01b4_38 20241231 ∧ check_607d4feb01b4_38 20250101 := by
  unfold check_607d4feb01b4_38 reached
  decide

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第十八条（节选）　本条例自1998年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c7120acc21f7_18 := reached 19980901
theorem rule_c7120acc21f7_18 (d : Nat) (h : check_c7120acc21f7_18 d) (later : Nat) (le : d ≤ later) :
    check_c7120acc21f7_18 later := reached_later h le
example : ¬ check_c7120acc21f7_18 19980831 ∧ check_c7120acc21f7_18 19980901 := by
  unfold check_c7120acc21f7_18 reached
  decide

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第三十五条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4abce5eb44e_35 := reached 20110101
theorem rule_d4abce5eb44e_35 (d : Nat) (h : check_d4abce5eb44e_35 d) (later : Nat) (le : d ≤ later) :
    check_d4abce5eb44e_35 later := reached_later h le
example : ¬ check_d4abce5eb44e_35 20101231 ∧ check_d4abce5eb44e_35 20110101 := by
  unfold check_d4abce5eb44e_35 reached
  decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第四十七条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2dff372d98cb_47 := reached 20130101
theorem rule_2dff372d98cb_47 (d : Nat) (h : check_2dff372d98cb_47 d) (later : Nat) (le : d ≤ later) :
    check_2dff372d98cb_47 later := reached_later h le
example : ¬ check_2dff372d98cb_47 20121231 ∧ check_2dff372d98cb_47 20130101 := by
  unfold check_2dff372d98cb_47 reached
  decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第八十七条（节选）　本条例自2010年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_61601bbe5521_87 := reached 20100201
theorem rule_61601bbe5521_87 (d : Nat) (h : check_61601bbe5521_87 d) (later : Nat) (le : d ≤ later) :
    check_61601bbe5521_87 later := reached_later h le
example : ¬ check_61601bbe5521_87 20100131 ∧ check_61601bbe5521_87 20100201 := by
  unfold check_61601bbe5521_87 reached
  decide

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第二十三条（节选）　本条例自2006年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8967444abba4_23 := reached 20060301
theorem rule_8967444abba4_23 (d : Nat) (h : check_8967444abba4_23 d) (later : Nat) (le : d ≤ later) :
    check_8967444abba4_23 later := reached_later h le
example : ¬ check_8967444abba4_23 20060228 ∧ check_8967444abba4_23 20060301 := by
  unfold check_8967444abba4_23 reached
  decide

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第六十二条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ce0e58db64b_62 := reached 20110101
theorem rule_9ce0e58db64b_62 (d : Nat) (h : check_9ce0e58db64b_62 d) (later : Nat) (le : d ≤ later) :
    check_9ce0e58db64b_62 later := reached_later h le
example : ¬ check_9ce0e58db64b_62 20101231 ∧ check_9ce0e58db64b_62 20110101 := by
  unfold check_9ce0e58db64b_62 reached
  decide

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第五十七条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_30f08d120002_57 := reached 20201001
theorem rule_30f08d120002_57 (d : Nat) (h : check_30f08d120002_57 d) (later : Nat) (le : d ≤ later) :
    check_30f08d120002_57 later := reached_later h le
example : ¬ check_30f08d120002_57 20200930 ∧ check_30f08d120002_57 20201001 := by
  unfold check_30f08d120002_57 reached
  decide

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第五十三条（节选）　本条例自1993年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_412aa4014a8c_53 := reached 19930101
theorem rule_412aa4014a8c_53 (d : Nat) (h : check_412aa4014a8c_53 d) (later : Nat) (le : d ≤ later) :
    check_412aa4014a8c_53 later := reached_later h le
example : ¬ check_412aa4014a8c_53 19921231 ∧ check_412aa4014a8c_53 19930101 := by
  unfold check_412aa4014a8c_53 reached
  decide

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第三十三条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_09c82f26625d_33 := reached 20071001
theorem rule_09c82f26625d_33 (d : Nat) (h : check_09c82f26625d_33 d) (later : Nat) (le : d ≤ later) :
    check_09c82f26625d_33 later := reached_later h le
example : ¬ check_09c82f26625d_33 20070930 ∧ check_09c82f26625d_33 20071001 := by
  unfold check_09c82f26625d_33 reached
  decide

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第五十一条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_69f5f8104f3f_51 := reached 20121001
theorem rule_69f5f8104f3f_51 (d : Nat) (h : check_69f5f8104f3f_51 d) (later : Nat) (le : d ≤ later) :
    check_69f5f8104f3f_51 later := reached_later h le
example : ¬ check_69f5f8104f3f_51 20120930 ∧ check_69f5f8104f3f_51 20121001 := by
  unfold check_69f5f8104f3f_51 reached
  decide

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第五十六条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6c397e3ba8c3_56 := reached 20120101
theorem rule_6c397e3ba8c3_56 (d : Nat) (h : check_6c397e3ba8c3_56 d) (later : Nat) (le : d ≤ later) :
    check_6c397e3ba8c3_56 later := reached_later h le
example : ¬ check_6c397e3ba8c3_56 20111231 ∧ check_6c397e3ba8c3_56 20120101 := by
  unfold check_6c397e3ba8c3_56 reached
  decide

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第五十四条（节选）　本条例自1995年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1f60d6f30c91_54 := reached 19950701
theorem rule_1f60d6f30c91_54 (d : Nat) (h : check_1f60d6f30c91_54 d) (later : Nat) (le : d ≤ later) :
    check_1f60d6f30c91_54 later := reached_later h le
example : ¬ check_1f60d6f30c91_54 19950630 ∧ check_1f60d6f30c91_54 19950701 := by
  unfold check_1f60d6f30c91_54 reached
  decide

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第四十六条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ff23682b654_46 := reached 20100101
theorem rule_5ff23682b654_46 (d : Nat) (h : check_5ff23682b654_46 d) (later : Nat) (le : d ≤ later) :
    check_5ff23682b654_46 later := reached_later h le
example : ¬ check_5ff23682b654_46 20091231 ∧ check_5ff23682b654_46 20100101 := by
  unfold check_5ff23682b654_46 reached
  decide

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第四十四条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa2dbb1b1725_44 := reached 20090101
theorem rule_aa2dbb1b1725_44 (d : Nat) (h : check_aa2dbb1b1725_44 d) (later : Nat) (le : d ≤ later) :
    check_aa2dbb1b1725_44 later := reached_later h le
example : ¬ check_aa2dbb1b1725_44 20081231 ∧ check_aa2dbb1b1725_44 20090101 := by
  unfold check_aa2dbb1b1725_44 reached
  decide

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第五十八条（节选）　本条例自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9879d3c21ec6_58 := reached 20150301
theorem rule_9879d3c21ec6_58 (d : Nat) (h : check_9879d3c21ec6_58 d) (later : Nat) (le : d ≤ later) :
    check_9879d3c21ec6_58 later := reached_later h le
example : ¬ check_9879d3c21ec6_58 20150228 ∧ check_9879d3c21ec6_58 20150301 := by
  unfold check_9879d3c21ec6_58 reached
  decide

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第四十六条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f4fa7755f77a_46 (published day : Nat) := reached published day
theorem rule_f4fa7755f77a_46 (published d later : Nat) (h : check_f4fa7755f77a_46 published d) (le : d ≤ later) :
    check_f4fa7755f77a_46 published later := reached_later h le
example : ¬ check_f4fa7755f77a_46 20240229 20240228 := by
  unfold check_f4fa7755f77a_46 reached
  decide
example : check_f4fa7755f77a_46 20240229 20240229 ∧ check_f4fa7755f77a_46 20240229 20240301 := by
  unfold check_f4fa7755f77a_46 reached
  decide

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第五十三条（节选）　本条例自1998年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ab3eb89e0c19_53 := reached 19980801
theorem rule_ab3eb89e0c19_53 (d : Nat) (h : check_ab3eb89e0c19_53 d) (later : Nat) (le : d ≤ later) :
    check_ab3eb89e0c19_53 later := reached_later h le
example : ¬ check_ab3eb89e0c19_53 19980731 ∧ check_ab3eb89e0c19_53 19980801 := by
  unfold check_ab3eb89e0c19_53 reached
  decide

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第三十二条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77057484193a_32 := reached 20080101
theorem rule_77057484193a_32 (d : Nat) (h : check_77057484193a_32 d) (later : Nat) (le : d ≤ later) :
    check_77057484193a_32 later := reached_later h le
example : ¬ check_77057484193a_32 20071231 ∧ check_77057484193a_32 20080101 := by
  unfold check_77057484193a_32 reached
  decide

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第四十条（节选）　本条例自2005年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e5743afd033_40 := reached 20051101
theorem rule_2e5743afd033_40 (d : Nat) (h : check_2e5743afd033_40 d) (later : Nat) (le : d ≤ later) :
    check_2e5743afd033_40 later := reached_later h le
example : ¬ check_2e5743afd033_40 20051031 ∧ check_2e5743afd033_40 20051101 := by
  unfold check_2e5743afd033_40 reached
  decide

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第六十二条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dacd27a390c5_62 (published day : Nat) := reached published day
theorem rule_dacd27a390c5_62 (published d later : Nat) (h : check_dacd27a390c5_62 published d) (le : d ≤ later) :
    check_dacd27a390c5_62 published later := reached_later h le
example : ¬ check_dacd27a390c5_62 20240229 20240228 := by
  unfold check_dacd27a390c5_62 reached
  decide
example : check_dacd27a390c5_62 20240229 20240229 ∧ check_dacd27a390c5_62 20240229 20240301 := by
  unfold check_dacd27a390c5_62 reached
  decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第五十一条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3cff60a6dfe5_51 := reached 20161001
theorem rule_3cff60a6dfe5_51 (d : Nat) (h : check_3cff60a6dfe5_51 d) (later : Nat) (le : d ≤ later) :
    check_3cff60a6dfe5_51 later := reached_later h le
example : ¬ check_3cff60a6dfe5_51 20160930 ∧ check_3cff60a6dfe5_51 20161001 := by
  unfold check_3cff60a6dfe5_51 reached
  decide

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第四十九条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_679eae8673c3_49 := reached 20160101
theorem rule_679eae8673c3_49 (d : Nat) (h : check_679eae8673c3_49 d) (later : Nat) (le : d ≤ later) :
    check_679eae8673c3_49 later := reached_later h le
example : ¬ check_679eae8673c3_49 20151231 ∧ check_679eae8673c3_49 20160101 := by
  unfold check_679eae8673c3_49 reached
  decide

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第四十二条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f317c6cba3f7_42 := reached 20171001
theorem rule_f317c6cba3f7_42 (d : Nat) (h : check_f317c6cba3f7_42 d) (later : Nat) (le : d ≤ later) :
    check_f317c6cba3f7_42 later := reached_later h le
example : ¬ check_f317c6cba3f7_42 20170930 ∧ check_f317c6cba3f7_42 20171001 := by
  unfold check_f317c6cba3f7_42 reached
  decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第五十二条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_46296775661d_52 := reached 20210101
theorem rule_46296775661d_52 (d : Nat) (h : check_46296775661d_52 d) (later : Nat) (le : d ≤ later) :
    check_46296775661d_52 later := reached_later h le
example : ¬ check_46296775661d_52 20201231 ∧ check_46296775661d_52 20210101 := by
  unfold check_46296775661d_52 reached
  decide

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第四十一条（节选）　本条例自2003年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e6eb2030c465_41 := reached 20030501
theorem rule_e6eb2030c465_41 (d : Nat) (h : check_e6eb2030c465_41 d) (later : Nat) (le : d ≤ later) :
    check_e6eb2030c465_41 later := reached_later h le
example : ¬ check_e6eb2030c465_41 20030430 ∧ check_e6eb2030c465_41 20030501 := by
  unfold check_e6eb2030c465_41 reached
  decide

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第二十八条（节选）　本条例自2001年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4da6c259e93_28 := reached 20011201
theorem rule_e4da6c259e93_28 (d : Nat) (h : check_e4da6c259e93_28 d) (later : Nat) (le : d ≤ later) :
    check_e4da6c259e93_28 later := reached_later h le
example : ¬ check_e4da6c259e93_28 20011130 ∧ check_e4da6c259e93_28 20011201 := by
  unfold check_e4da6c259e93_28 reached
  decide

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第四十九条（节选）　本条例自2018年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e743afd45c70_49 := reached 20180701
theorem rule_e743afd45c70_49 (d : Nat) (h : check_e743afd45c70_49 d) (later : Nat) (le : d ≤ later) :
    check_e743afd45c70_49 later := reached_later h le
example : ¬ check_e743afd45c70_49 20180630 ∧ check_e743afd45c70_49 20180701 := by
  unfold check_e743afd45c70_49 reached
  decide

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第四十五条（节选）　本条例自2004年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cb80a7714523_45 := reached 20040901
theorem rule_cb80a7714523_45 (d : Nat) (h : check_cb80a7714523_45 d) (later : Nat) (le : d ≤ later) :
    check_cb80a7714523_45 later := reached_later h le
example : ¬ check_cb80a7714523_45 20040831 ∧ check_cb80a7714523_45 20040901 := by
  unfold check_cb80a7714523_45 reached
  decide

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第三十七条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4793a41b5594_37 := reached 20040101
theorem rule_4793a41b5594_37 (d : Nat) (h : check_4793a41b5594_37 d) (later : Nat) (le : d ≤ later) :
    check_4793a41b5594_37 later := reached_later h le
example : ¬ check_4793a41b5594_37 20031231 ∧ check_4793a41b5594_37 20040101 := by
  unfold check_4793a41b5594_37 reached
  decide

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第二十五条（节选）　本条例自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0db41c3d6b38_25 := reached 20021001
theorem rule_0db41c3d6b38_25 (d : Nat) (h : check_0db41c3d6b38_25 d) (later : Nat) (le : d ≤ later) :
    check_0db41c3d6b38_25 later := reached_later h le
example : ¬ check_0db41c3d6b38_25 20020930 ∧ check_0db41c3d6b38_25 20021001 := by
  unfold check_0db41c3d6b38_25 reached
  decide

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第四十六条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2f7b9219ebfa_46 := reached 20171001
theorem rule_2f7b9219ebfa_46 (d : Nat) (h : check_2f7b9219ebfa_46 d) (later : Nat) (le : d ≤ later) :
    check_2f7b9219ebfa_46 later := reached_later h le
example : ¬ check_2f7b9219ebfa_46 20170930 ∧ check_2f7b9219ebfa_46 20171001 := by
  unfold check_2f7b9219ebfa_46 reached
  decide

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第五十三条（节选）　本条例自2000年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c436ee3d9097_53 := reached 20001001
theorem rule_c436ee3d9097_53 (d : Nat) (h : check_c436ee3d9097_53 d) (later : Nat) (le : d ≤ later) :
    check_c436ee3d9097_53 later := reached_later h le
example : ¬ check_c436ee3d9097_53 20000930 ∧ check_c436ee3d9097_53 20001001 := by
  unfold check_c436ee3d9097_53 reached
  decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第七十二条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b41c2e8766ba_72 := reached 20211001
theorem rule_b41c2e8766ba_72 (d : Nat) (h : check_b41c2e8766ba_72 d) (later : Nat) (le : d ≤ later) :
    check_b41c2e8766ba_72 later := reached_later h le
example : ¬ check_b41c2e8766ba_72 20210930 ∧ check_b41c2e8766ba_72 20211001 := by
  unfold check_b41c2e8766ba_72 reached
  decide

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第四十三条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ffd240a1b87f_43 := reached 20080101
theorem rule_ffd240a1b87f_43 (d : Nat) (h : check_ffd240a1b87f_43 d) (later : Nat) (le : d ≤ later) :
    check_ffd240a1b87f_43 later := reached_later h le
example : ¬ check_ffd240a1b87f_43 20071231 ∧ check_ffd240a1b87f_43 20080101 := by
  unfold check_ffd240a1b87f_43 reached
  decide

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第四十三条（节选）　本条例自2000年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6360480652f7_43 := reached 20000701
theorem rule_6360480652f7_43 (d : Nat) (h : check_6360480652f7_43 d) (later : Nat) (le : d ≤ later) :
    check_6360480652f7_43 later := reached_later h le
example : ¬ check_6360480652f7_43 20000630 ∧ check_6360480652f7_43 20000701 := by
  unfold check_6360480652f7_43 reached
  decide

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第五十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a24525bf72e_58 (published day : Nat) := reached published day
theorem rule_3a24525bf72e_58 (published d later : Nat) (h : check_3a24525bf72e_58 published d) (le : d ≤ later) :
    check_3a24525bf72e_58 published later := reached_later h le
example : ¬ check_3a24525bf72e_58 20240229 20240228 := by
  unfold check_3a24525bf72e_58 reached
  decide
example : check_3a24525bf72e_58 20240229 20240229 ∧ check_3a24525bf72e_58 20240229 20240301 := by
  unfold check_3a24525bf72e_58 reached
  decide

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第四十条（节选）　本条例自1997年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f1bcee1d83e9_40 := reached 19971101
theorem rule_f1bcee1d83e9_40 (d : Nat) (h : check_f1bcee1d83e9_40 d) (later : Nat) (le : d ≤ later) :
    check_f1bcee1d83e9_40 later := reached_later h le
example : ¬ check_f1bcee1d83e9_40 19971031 ∧ check_f1bcee1d83e9_40 19971101 := by
  unfold check_f1bcee1d83e9_40 reached
  decide

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第四十四条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0ed205d25778_44 := reached 20010101
theorem rule_0ed205d25778_44 (d : Nat) (h : check_0ed205d25778_44 d) (later : Nat) (le : d ≤ later) :
    check_0ed205d25778_44 later := reached_later h le
example : ¬ check_0ed205d25778_44 20001231 ∧ check_0ed205d25778_44 20010101 := by
  unfold check_0ed205d25778_44 reached
  decide

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第四十七条（节选）　本条例自2007年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93431f97273a_47 := reached 20070201
theorem rule_93431f97273a_47 (d : Nat) (h : check_93431f97273a_47 d) (later : Nat) (le : d ≤ later) :
    check_93431f97273a_47 later := reached_later h le
example : ¬ check_93431f97273a_47 20070131 ∧ check_93431f97273a_47 20070201 := by
  unfold check_93431f97273a_47 reached
  decide

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文节选
第十六条（节选）　本规定自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_655318b15074_16 := reached 20191201
theorem rule_655318b15074_16 (d : Nat) (h : check_655318b15074_16 d) (later : Nat) (le : d ≤ later) :
    check_655318b15074_16 later := reached_later h le
example : ¬ check_655318b15074_16 20191130 ∧ check_655318b15074_16 20191201 := by
  unfold check_655318b15074_16 reached
  decide

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第五十三条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_630ed554cab9_53 := reached 20250301
theorem rule_630ed554cab9_53 (d : Nat) (h : check_630ed554cab9_53 d) (later : Nat) (le : d ≤ later) :
    check_630ed554cab9_53 later := reached_later h le
example : ¬ check_630ed554cab9_53 20250228 ∧ check_630ed554cab9_53 20250301 := by
  unfold check_630ed554cab9_53 reached
  decide

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第三十九条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bfe2488d6c84_39 := reached 20150101
theorem rule_bfe2488d6c84_39 (d : Nat) (h : check_bfe2488d6c84_39 d) (later : Nat) (le : d ≤ later) :
    check_bfe2488d6c84_39 later := reached_later h le
example : ¬ check_bfe2488d6c84_39 20141231 ∧ check_bfe2488d6c84_39 20150101 := by
  unfold check_bfe2488d6c84_39 reached
  decide

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第三十七条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7acf1d803c0b_37 (published day : Nat) := reached published day
theorem rule_7acf1d803c0b_37 (published d later : Nat) (h : check_7acf1d803c0b_37 published d) (le : d ≤ later) :
    check_7acf1d803c0b_37 published later := reached_later h le
example : ¬ check_7acf1d803c0b_37 20240229 20240228 := by
  unfold check_7acf1d803c0b_37 reached
  decide
example : check_7acf1d803c0b_37 20240229 20240229 ∧ check_7acf1d803c0b_37 20240229 20240301 := by
  unfold check_7acf1d803c0b_37 reached
  decide

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第二十八条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16219c7d61df_28 := reached 20070101
theorem rule_16219c7d61df_28 (d : Nat) (h : check_16219c7d61df_28 d) (later : Nat) (le : d ≤ later) :
    check_16219c7d61df_28 later := reached_later h le
example : ¬ check_16219c7d61df_28 20061231 ∧ check_16219c7d61df_28 20070101 := by
  unfold check_16219c7d61df_28 reached
  decide

end LocalLaw.Supplement
