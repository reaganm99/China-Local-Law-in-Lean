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

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第五十条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f52c375c26f_50 := reached 20141001
theorem rule_4f52c375c26f_50 (d : Nat) (h : check_4f52c375c26f_50 d) (later : Nat) (le : d ≤ later) :
    check_4f52c375c26f_50 later := reached_later h le
example : ¬ check_4f52c375c26f_50 20140930 ∧ check_4f52c375c26f_50 20141001 := by
  unfold check_4f52c375c26f_50 reached
  decide

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第三十五条（节选）　本条例自2001年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62eec632d8a4_35 := reached 20010701
theorem rule_62eec632d8a4_35 (d : Nat) (h : check_62eec632d8a4_35 d) (later : Nat) (le : d ≤ later) :
    check_62eec632d8a4_35 later := reached_later h le
example : ¬ check_62eec632d8a4_35 20010630 ∧ check_62eec632d8a4_35 20010701 := by
  unfold check_62eec632d8a4_35 reached
  decide

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第三十九条（节选）　本条例自2009年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c040931188e8_39 := reached 20090701
theorem rule_c040931188e8_39 (d : Nat) (h : check_c040931188e8_39 d) (later : Nat) (le : d ≤ later) :
    check_c040931188e8_39 later := reached_later h le
example : ¬ check_c040931188e8_39 20090630 ∧ check_c040931188e8_39 20090701 := by
  unfold check_c040931188e8_39 reached
  decide

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第四十三条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f39e607db339_43 := reached 20240101
theorem rule_f39e607db339_43 (d : Nat) (h : check_f39e607db339_43 d) (later : Nat) (le : d ≤ later) :
    check_f39e607db339_43 later := reached_later h le
example : ¬ check_f39e607db339_43 20231231 ∧ check_f39e607db339_43 20240101 := by
  unfold check_f39e607db339_43 reached
  decide

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第三十二条（节选）　本条例自2005年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_458597ad7836_32 := reached 20051001
theorem rule_458597ad7836_32 (d : Nat) (h : check_458597ad7836_32 d) (later : Nat) (le : d ≤ later) :
    check_458597ad7836_32 later := reached_later h le
example : ¬ check_458597ad7836_32 20050930 ∧ check_458597ad7836_32 20051001 := by
  unfold check_458597ad7836_32 reached
  decide

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第四十六条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_72ee10df47e5_46 := reached 20260101
theorem rule_72ee10df47e5_46 (d : Nat) (h : check_72ee10df47e5_46 d) (later : Nat) (le : d ≤ later) :
    check_72ee10df47e5_46 later := reached_later h le
example : ¬ check_72ee10df47e5_46 20251231 ∧ check_72ee10df47e5_46 20260101 := by
  unfold check_72ee10df47e5_46 reached
  decide

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第六十条（节选）　本条例自2025年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d56befcd458_60 := reached 20251201
theorem rule_8d56befcd458_60 (d : Nat) (h : check_8d56befcd458_60 d) (later : Nat) (le : d ≤ later) :
    check_8d56befcd458_60 later := reached_later h le
example : ¬ check_8d56befcd458_60 20251130 ∧ check_8d56befcd458_60 20251201 := by
  unfold check_8d56befcd458_60 reached
  decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第六十一条（节选）　本条例自2009年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c45a9b0f604d_61 := reached 20090801
theorem rule_c45a9b0f604d_61 (d : Nat) (h : check_c45a9b0f604d_61 d) (later : Nat) (le : d ≤ later) :
    check_c45a9b0f604d_61 later := reached_later h le
example : ¬ check_c45a9b0f604d_61 20090731 ∧ check_c45a9b0f604d_61 20090801 := by
  unfold check_c45a9b0f604d_61 reached
  decide

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第四十七条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7a7a9e3bc31f_47 := reached 20251001
theorem rule_7a7a9e3bc31f_47 (d : Nat) (h : check_7a7a9e3bc31f_47 d) (later : Nat) (le : d ≤ later) :
    check_7a7a9e3bc31f_47 later := reached_later h le
example : ¬ check_7a7a9e3bc31f_47 20250930 ∧ check_7a7a9e3bc31f_47 20251001 := by
  unfold check_7a7a9e3bc31f_47 reached
  decide

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第四十四条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_759913f3cad4_44 := reached 20151001
theorem rule_759913f3cad4_44 (d : Nat) (h : check_759913f3cad4_44 d) (later : Nat) (le : d ≤ later) :
    check_759913f3cad4_44 later := reached_later h le
example : ¬ check_759913f3cad4_44 20150930 ∧ check_759913f3cad4_44 20151001 := by
  unfold check_759913f3cad4_44 reached
  decide

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第四十四条（节选）　本条例自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c80d7d012819_44 := reached 20260501
theorem rule_c80d7d012819_44 (d : Nat) (h : check_c80d7d012819_44 d) (later : Nat) (le : d ≤ later) :
    check_c80d7d012819_44 later := reached_later h le
example : ¬ check_c80d7d012819_44 20260430 ∧ check_c80d7d012819_44 20260501 := by
  unfold check_c80d7d012819_44 reached
  decide

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第四十条（节选）　本条例自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ea8d7d183af_40 := reached 20060101
theorem rule_8ea8d7d183af_40 (d : Nat) (h : check_8ea8d7d183af_40 d) (later : Nat) (le : d ≤ later) :
    check_8ea8d7d183af_40 later := reached_later h le
example : ¬ check_8ea8d7d183af_40 20051231 ∧ check_8ea8d7d183af_40 20060101 := by
  unfold check_8ea8d7d183af_40 reached
  decide

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第二十八条（节选）　本条例自1996年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c426a115fcb_28 := reached 19961001
theorem rule_7c426a115fcb_28 (d : Nat) (h : check_7c426a115fcb_28 d) (later : Nat) (le : d ≤ later) :
    check_7c426a115fcb_28 later := reached_later h le
example : ¬ check_7c426a115fcb_28 19960930 ∧ check_7c426a115fcb_28 19961001 := by
  unfold check_7c426a115fcb_28 reached
  decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第九十九条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f97e84ca3def_99 := reached 20180101
theorem rule_f97e84ca3def_99 (d : Nat) (h : check_f97e84ca3def_99 d) (later : Nat) (le : d ≤ later) :
    check_f97e84ca3def_99 later := reached_later h le
example : ¬ check_f97e84ca3def_99 20171231 ∧ check_f97e84ca3def_99 20180101 := by
  unfold check_f97e84ca3def_99 reached
  decide

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第四十四条（节选）　本条例自2026年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b11df94ac09_44 := reached 20260601
theorem rule_0b11df94ac09_44 (d : Nat) (h : check_0b11df94ac09_44 d) (later : Nat) (le : d ≤ later) :
    check_0b11df94ac09_44 later := reached_later h le
example : ¬ check_0b11df94ac09_44 20260531 ∧ check_0b11df94ac09_44 20260601 := by
  unfold check_0b11df94ac09_44 reached
  decide

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第五十八条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f4d2cdaac189_58 := reached 20250101
theorem rule_f4d2cdaac189_58 (d : Nat) (h : check_f4d2cdaac189_58 d) (later : Nat) (le : d ≤ later) :
    check_f4d2cdaac189_58 later := reached_later h le
example : ¬ check_f4d2cdaac189_58 20241231 ∧ check_f4d2cdaac189_58 20250101 := by
  unfold check_f4d2cdaac189_58 reached
  decide

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第三十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8dffd0848354_35 (published day : Nat) := reached published day
theorem rule_8dffd0848354_35 (published d later : Nat) (h : check_8dffd0848354_35 published d) (le : d ≤ later) :
    check_8dffd0848354_35 published later := reached_later h le
example : ¬ check_8dffd0848354_35 20240229 20240228 := by
  unfold check_8dffd0848354_35 reached
  decide
example : check_8dffd0848354_35 20240229 20240229 ∧ check_8dffd0848354_35 20240229 20240301 := by
  unfold check_8dffd0848354_35 reached
  decide

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第四十一条（节选）　本条例自2016年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6dc7fcfb8e83_41 := reached 20161201
theorem rule_6dc7fcfb8e83_41 (d : Nat) (h : check_6dc7fcfb8e83_41 d) (later : Nat) (le : d ≤ later) :
    check_6dc7fcfb8e83_41 later := reached_later h le
example : ¬ check_6dc7fcfb8e83_41 20161130 ∧ check_6dc7fcfb8e83_41 20161201 := by
  unfold check_6dc7fcfb8e83_41 reached
  decide

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
原文节选
第十七条（节选）　本规定自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ac3f254e8c13_17 := reached 20240101
theorem rule_ac3f254e8c13_17 (d : Nat) (h : check_ac3f254e8c13_17 d) (later : Nat) (le : d ≤ later) :
    check_ac3f254e8c13_17 later := reached_later h le
example : ¬ check_ac3f254e8c13_17 20231231 ∧ check_ac3f254e8c13_17 20240101 := by
  unfold check_ac3f254e8c13_17 reached
  decide

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第二十六条（节选）　本条例自1997年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0c0869e07a9b_26 := reached 19970101
theorem rule_0c0869e07a9b_26 (d : Nat) (h : check_0c0869e07a9b_26 d) (later : Nat) (le : d ≤ later) :
    check_0c0869e07a9b_26 later := reached_later h le
example : ¬ check_0c0869e07a9b_26 19961231 ∧ check_0c0869e07a9b_26 19970101 := by
  unfold check_0c0869e07a9b_26 reached
  decide

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第二十二条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_009fc2d4fca4_22 := reached 20070101
theorem rule_009fc2d4fca4_22 (d : Nat) (h : check_009fc2d4fca4_22 d) (later : Nat) (le : d ≤ later) :
    check_009fc2d4fca4_22 later := reached_later h le
example : ¬ check_009fc2d4fca4_22 20061231 ∧ check_009fc2d4fca4_22 20070101 := by
  unfold check_009fc2d4fca4_22 reached
  decide

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第三十六条（节选）　本条例自2022年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4fce27b38f0f_36 := reached 20221101
theorem rule_4fce27b38f0f_36 (d : Nat) (h : check_4fce27b38f0f_36 d) (later : Nat) (le : d ≤ later) :
    check_4fce27b38f0f_36 later := reached_later h le
example : ¬ check_4fce27b38f0f_36 20221031 ∧ check_4fce27b38f0f_36 20221101 := by
  unfold check_4fce27b38f0f_36 reached
  decide

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第三十一条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f80bf35f19a_31 := reached 20040101
theorem rule_0f80bf35f19a_31 (d : Nat) (h : check_0f80bf35f19a_31 d) (later : Nat) (le : d ≤ later) :
    check_0f80bf35f19a_31 later := reached_later h le
example : ¬ check_0f80bf35f19a_31 20031231 ∧ check_0f80bf35f19a_31 20040101 := by
  unfold check_0f80bf35f19a_31 reached
  decide

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第五十六条（节选）　本条例自1995年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5f8c0b41b568_56 := reached 19951001
theorem rule_5f8c0b41b568_56 (d : Nat) (h : check_5f8c0b41b568_56 d) (later : Nat) (le : d ≤ later) :
    check_5f8c0b41b568_56 later := reached_later h le
example : ¬ check_5f8c0b41b568_56 19950930 ∧ check_5f8c0b41b568_56 19951001 := by
  unfold check_5f8c0b41b568_56 reached
  decide

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第四十七条（节选）　本条例自2015年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_13b32714f667_47 := reached 20150401
theorem rule_13b32714f667_47 (d : Nat) (h : check_13b32714f667_47 d) (later : Nat) (le : d ≤ later) :
    check_13b32714f667_47 later := reached_later h le
example : ¬ check_13b32714f667_47 20150331 ∧ check_13b32714f667_47 20150401 := by
  unfold check_13b32714f667_47 reached
  decide

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第六十条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_74d5716a033c_60 := reached 20190101
theorem rule_74d5716a033c_60 (d : Nat) (h : check_74d5716a033c_60 d) (later : Nat) (le : d ≤ later) :
    check_74d5716a033c_60 later := reached_later h le
example : ¬ check_74d5716a033c_60 20181231 ∧ check_74d5716a033c_60 20190101 := by
  unfold check_74d5716a033c_60 reached
  decide

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第五十一条（节选）　本条例自2025年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c0c90a627d25_51 := reached 20250901
theorem rule_c0c90a627d25_51 (d : Nat) (h : check_c0c90a627d25_51 d) (later : Nat) (le : d ≤ later) :
    check_c0c90a627d25_51 later := reached_later h le
example : ¬ check_c0c90a627d25_51 20250831 ∧ check_c0c90a627d25_51 20250901 := by
  unfold check_c0c90a627d25_51 reached
  decide

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第三十六条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b98b7353f48_36 := reached 19990101
theorem rule_4b98b7353f48_36 (d : Nat) (h : check_4b98b7353f48_36 d) (later : Nat) (le : d ≤ later) :
    check_4b98b7353f48_36 later := reached_later h le
example : ¬ check_4b98b7353f48_36 19981231 ∧ check_4b98b7353f48_36 19990101 := by
  unfold check_4b98b7353f48_36 reached
  decide

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第五十三条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4e4c26197269_53 := reached 20220301
theorem rule_4e4c26197269_53 (d : Nat) (h : check_4e4c26197269_53 d) (later : Nat) (le : d ≤ later) :
    check_4e4c26197269_53 later := reached_later h le
example : ¬ check_4e4c26197269_53 20220228 ∧ check_4e4c26197269_53 20220301 := by
  unfold check_4e4c26197269_53 reached
  decide

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第四十八条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2c3736ee30c7_48 := reached 20180501
theorem rule_2c3736ee30c7_48 (d : Nat) (h : check_2c3736ee30c7_48 d) (later : Nat) (le : d ≤ later) :
    check_2c3736ee30c7_48 later := reached_later h le
example : ¬ check_2c3736ee30c7_48 20180430 ∧ check_2c3736ee30c7_48 20180501 := by
  unfold check_2c3736ee30c7_48 reached
  decide

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第四十八条（节选）　本条例自2016年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65b80b004d44_48 := reached 20160601
theorem rule_65b80b004d44_48 (d : Nat) (h : check_65b80b004d44_48 d) (later : Nat) (le : d ≤ later) :
    check_65b80b004d44_48 later := reached_later h le
example : ¬ check_65b80b004d44_48 20160531 ∧ check_65b80b004d44_48 20160601 := by
  unfold check_65b80b004d44_48 reached
  decide

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第三十五条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ddc3bb664dd_35 := reached 20180101
theorem rule_2ddc3bb664dd_35 (d : Nat) (h : check_2ddc3bb664dd_35 d) (later : Nat) (le : d ≤ later) :
    check_2ddc3bb664dd_35 later := reached_later h le
example : ¬ check_2ddc3bb664dd_35 20171231 ∧ check_2ddc3bb664dd_35 20180101 := by
  unfold check_2ddc3bb664dd_35 reached
  decide

/- 《河南省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec13092bc6
原文节选
第五条（节选）　本规定自2016年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_18ccb12271f1_5 := reached 20160501
theorem rule_18ccb12271f1_5 (d : Nat) (h : check_18ccb12271f1_5 d) (later : Nat) (le : d ≤ later) :
    check_18ccb12271f1_5 later := reached_later h le
example : ¬ check_18ccb12271f1_5 20160430 ∧ check_18ccb12271f1_5 20160501 := by
  unfold check_18ccb12271f1_5 reached
  decide

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第四十八条（节选）　本条例自2000年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_12406aee531a_48 := reached 20000801
theorem rule_12406aee531a_48 (d : Nat) (h : check_12406aee531a_48 d) (later : Nat) (le : d ≤ later) :
    check_12406aee531a_48 later := reached_later h le
example : ¬ check_12406aee531a_48 20000731 ∧ check_12406aee531a_48 20000801 := by
  unfold check_12406aee531a_48 reached
  decide

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第五十三条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22cf6d0080c0_53 := reached 20080101
theorem rule_22cf6d0080c0_53 (d : Nat) (h : check_22cf6d0080c0_53 d) (later : Nat) (le : d ≤ later) :
    check_22cf6d0080c0_53 later := reached_later h le
example : ¬ check_22cf6d0080c0_53 20071231 ∧ check_22cf6d0080c0_53 20080101 := by
  unfold check_22cf6d0080c0_53 reached
  decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第七十条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3964195a0ce9_70 := reached 20061201
theorem rule_3964195a0ce9_70 (d : Nat) (h : check_3964195a0ce9_70 d) (later : Nat) (le : d ≤ later) :
    check_3964195a0ce9_70 later := reached_later h le
example : ¬ check_3964195a0ce9_70 20061130 ∧ check_3964195a0ce9_70 20061201 := by
  unfold check_3964195a0ce9_70 reached
  decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第七十条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aaf8dcfed04b_70 := reached 20250701
theorem rule_aaf8dcfed04b_70 (d : Nat) (h : check_aaf8dcfed04b_70 d) (later : Nat) (le : d ≤ later) :
    check_aaf8dcfed04b_70 later := reached_later h le
example : ¬ check_aaf8dcfed04b_70 20250630 ∧ check_aaf8dcfed04b_70 20250701 := by
  unfold check_aaf8dcfed04b_70 reached
  decide

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第五十七条（节选）　本条例自2026年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4bce119aadf3_57 := reached 20260301
theorem rule_4bce119aadf3_57 (d : Nat) (h : check_4bce119aadf3_57 d) (later : Nat) (le : d ≤ later) :
    check_4bce119aadf3_57 later := reached_later h le
example : ¬ check_4bce119aadf3_57 20260228 ∧ check_4bce119aadf3_57 20260301 := by
  unfold check_4bce119aadf3_57 reached
  decide

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第二十七条（节选）　本条例自2007年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_172c9066cf00_27 := reached 20070701
theorem rule_172c9066cf00_27 (d : Nat) (h : check_172c9066cf00_27 d) (later : Nat) (le : d ≤ later) :
    check_172c9066cf00_27 later := reached_later h le
example : ¬ check_172c9066cf00_27 20070630 ∧ check_172c9066cf00_27 20070701 := by
  unfold check_172c9066cf00_27 reached
  decide

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第六十六条（节选）　本条例自2011年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8ce0bf711ffe_66 := reached 20110701
theorem rule_8ce0bf711ffe_66 (d : Nat) (h : check_8ce0bf711ffe_66 d) (later : Nat) (le : d ≤ later) :
    check_8ce0bf711ffe_66 later := reached_later h le
example : ¬ check_8ce0bf711ffe_66 20110630 ∧ check_8ce0bf711ffe_66 20110701 := by
  unfold check_8ce0bf711ffe_66 reached
  decide

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第五十条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_29e69fa4323d_50 := reached 20140101
theorem rule_29e69fa4323d_50 (d : Nat) (h : check_29e69fa4323d_50 d) (later : Nat) (le : d ≤ later) :
    check_29e69fa4323d_50 later := reached_later h le
example : ¬ check_29e69fa4323d_50 20131231 ∧ check_29e69fa4323d_50 20140101 := by
  unfold check_29e69fa4323d_50 reached
  decide

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第五十六条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cf2a0aa1c7dd_56 := reached 20191001
theorem rule_cf2a0aa1c7dd_56 (d : Nat) (h : check_cf2a0aa1c7dd_56 d) (later : Nat) (le : d ≤ later) :
    check_cf2a0aa1c7dd_56 later := reached_later h le
example : ¬ check_cf2a0aa1c7dd_56 20190930 ∧ check_cf2a0aa1c7dd_56 20191001 := by
  unfold check_cf2a0aa1c7dd_56 reached
  decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第五十五条（节选）　本条例自2018年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3d89c95c867_55 := reached 20180301
theorem rule_a3d89c95c867_55 (d : Nat) (h : check_a3d89c95c867_55 d) (later : Nat) (le : d ≤ later) :
    check_a3d89c95c867_55 later := reached_later h le
example : ¬ check_a3d89c95c867_55 20180228 ∧ check_a3d89c95c867_55 20180301 := by
  unfold check_a3d89c95c867_55 reached
  decide

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第四十三条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5a858afb2679_43 := reached 20151001
theorem rule_5a858afb2679_43 (d : Nat) (h : check_5a858afb2679_43 d) (later : Nat) (le : d ≤ later) :
    check_5a858afb2679_43 later := reached_later h le
example : ¬ check_5a858afb2679_43 20150930 ∧ check_5a858afb2679_43 20151001 := by
  unfold check_5a858afb2679_43 reached
  decide

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第五十八条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36a9e4726305_58 := reached 20230601
theorem rule_36a9e4726305_58 (d : Nat) (h : check_36a9e4726305_58 d) (later : Nat) (le : d ≤ later) :
    check_36a9e4726305_58 later := reached_later h le
example : ¬ check_36a9e4726305_58 20230531 ∧ check_36a9e4726305_58 20230601 := by
  unfold check_36a9e4726305_58 reached
  decide

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第三十三条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c05832e41427_33 := reached 20080301
theorem rule_c05832e41427_33 (d : Nat) (h : check_c05832e41427_33 d) (later : Nat) (le : d ≤ later) :
    check_c05832e41427_33 later := reached_later h le
example : ¬ check_c05832e41427_33 20080229 ∧ check_c05832e41427_33 20080301 := by
  unfold check_c05832e41427_33 reached
  decide

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第四十八条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae42efeacc0d_48 := reached 20170301
theorem rule_ae42efeacc0d_48 (d : Nat) (h : check_ae42efeacc0d_48 d) (later : Nat) (le : d ≤ later) :
    check_ae42efeacc0d_48 later := reached_later h le
example : ¬ check_ae42efeacc0d_48 20170228 ∧ check_ae42efeacc0d_48 20170301 := by
  unfold check_ae42efeacc0d_48 reached
  decide

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第六十四条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_06a9b1e47c9b_64 := reached 20210301
theorem rule_06a9b1e47c9b_64 (d : Nat) (h : check_06a9b1e47c9b_64 d) (later : Nat) (le : d ≤ later) :
    check_06a9b1e47c9b_64 later := reached_later h le
example : ¬ check_06a9b1e47c9b_64 20210228 ∧ check_06a9b1e47c9b_64 20210301 := by
  unfold check_06a9b1e47c9b_64 reached
  decide

end LocalLaw.Supplement
