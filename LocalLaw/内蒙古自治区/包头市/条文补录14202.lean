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

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第三十九条（节选）　本条例自2009年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_511dfeb2afa4_39 := reached 20090801
theorem rule_511dfeb2afa4_39 (d : Nat) (h : check_511dfeb2afa4_39 d) (later : Nat) (le : d ≤ later) :
    check_511dfeb2afa4_39 later := reached_later h le
example : ¬ check_511dfeb2afa4_39 20090731 ∧ check_511dfeb2afa4_39 20090801 := by
  unfold check_511dfeb2afa4_39 reached
  decide

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
原文节选
第二十三条（节选）　本条例自2009年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f22c9cd98c73_23 := reached 20090701
theorem rule_f22c9cd98c73_23 (d : Nat) (h : check_f22c9cd98c73_23 d) (later : Nat) (le : d ≤ later) :
    check_f22c9cd98c73_23 later := reached_later h le
example : ¬ check_f22c9cd98c73_23 20090630 ∧ check_f22c9cd98c73_23 20090701 := by
  unfold check_f22c9cd98c73_23 reached
  decide

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第二十九条（节选）　本条例自2009年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4028106d266e_29 := reached 20090801
theorem rule_4028106d266e_29 (d : Nat) (h : check_4028106d266e_29 d) (later : Nat) (le : d ≤ later) :
    check_4028106d266e_29 later := reached_later h le
example : ¬ check_4028106d266e_29 20090731 ∧ check_4028106d266e_29 20090801 := by
  unfold check_4028106d266e_29 reached
  decide

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第二十八条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_114b03176ccc_28 := reached 20040301
theorem rule_114b03176ccc_28 (d : Nat) (h : check_114b03176ccc_28 d) (later : Nat) (le : d ≤ later) :
    check_114b03176ccc_28 later := reached_later h le
example : ¬ check_114b03176ccc_28 20040229 ∧ check_114b03176ccc_28 20040301 := by
  unfold check_114b03176ccc_28 reached
  decide

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第七十二条（节选）　本条例自2001年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3cb1c0258161_72 := reached 20010801
theorem rule_3cb1c0258161_72 (d : Nat) (h : check_3cb1c0258161_72 d) (later : Nat) (le : d ≤ later) :
    check_3cb1c0258161_72 later := reached_later h le
example : ¬ check_3cb1c0258161_72 20010731 ∧ check_3cb1c0258161_72 20010801 := by
  unfold check_3cb1c0258161_72 reached
  decide

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第八十二条（节选）　本规则自2022年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d46332588422_82 := reached 20220701
theorem rule_d46332588422_82 (d : Nat) (h : check_d46332588422_82 d) (later : Nat) (le : d ≤ later) :
    check_d46332588422_82 later := reached_later h le
example : ¬ check_d46332588422_82 20220630 ∧ check_d46332588422_82 20220701 := by
  unfold check_d46332588422_82 reached
  decide

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第七十条（节选）　本条例自2011年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dd076b7da067_70 := reached 20110201
theorem rule_dd076b7da067_70 (d : Nat) (h : check_dd076b7da067_70 d) (later : Nat) (le : d ≤ later) :
    check_dd076b7da067_70 later := reached_later h le
example : ¬ check_dd076b7da067_70 20110131 ∧ check_dd076b7da067_70 20110201 := by
  unfold check_dd076b7da067_70 reached
  decide

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第三十九条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_62d4cfe243e5_39 := reached 20220501
theorem rule_62d4cfe243e5_39 (d : Nat) (h : check_62d4cfe243e5_39 d) (later : Nat) (le : d ≤ later) :
    check_62d4cfe243e5_39 later := reached_later h le
example : ¬ check_62d4cfe243e5_39 20220430 ∧ check_62d4cfe243e5_39 20220501 := by
  unfold check_62d4cfe243e5_39 reached
  decide

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第三十二条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b1f6bf4449de_32 := reached 20220501
theorem rule_b1f6bf4449de_32 (d : Nat) (h : check_b1f6bf4449de_32 d) (later : Nat) (le : d ≤ later) :
    check_b1f6bf4449de_32 later := reached_later h le
example : ¬ check_b1f6bf4449de_32 20220430 ∧ check_b1f6bf4449de_32 20220501 := by
  unfold check_b1f6bf4449de_32 reached
  decide

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第四十六条（节选）　本条例自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14d503fd401a_46 := reached 20050101
theorem rule_14d503fd401a_46 (d : Nat) (h : check_14d503fd401a_46 d) (later : Nat) (le : d ≤ later) :
    check_14d503fd401a_46 later := reached_later h le
example : ¬ check_14d503fd401a_46 20041231 ∧ check_14d503fd401a_46 20050101 := by
  unfold check_14d503fd401a_46 reached
  decide

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第二十三条（节选）　本条例自2008年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f60b14a063bb_23 := reached 20080601
theorem rule_f60b14a063bb_23 (d : Nat) (h : check_f60b14a063bb_23 d) (later : Nat) (le : d ≤ later) :
    check_f60b14a063bb_23 later := reached_later h le
example : ¬ check_f60b14a063bb_23 20080531 ∧ check_f60b14a063bb_23 20080601 := by
  unfold check_f60b14a063bb_23 reached
  decide

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第二十九条（节选）　本条例自2006年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be39493878b4_29 := reached 20060601
theorem rule_be39493878b4_29 (d : Nat) (h : check_be39493878b4_29 d) (later : Nat) (le : d ≤ later) :
    check_be39493878b4_29 later := reached_later h le
example : ¬ check_be39493878b4_29 20060531 ∧ check_be39493878b4_29 20060601 := by
  unfold check_be39493878b4_29 reached
  decide

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第八十五条（节选）　本条例自2010年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4bcc27febdad_85 := reached 20100601
theorem rule_4bcc27febdad_85 (d : Nat) (h : check_4bcc27febdad_85 d) (later : Nat) (le : d ≤ later) :
    check_4bcc27febdad_85 later := reached_later h le
example : ¬ check_4bcc27febdad_85 20100531 ∧ check_4bcc27febdad_85 20100601 := by
  unfold check_4bcc27febdad_85 reached
  decide

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第四十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8b7e46a3ca14_45 (published day : Nat) := reached published day
theorem rule_8b7e46a3ca14_45 (published d later : Nat) (h : check_8b7e46a3ca14_45 published d) (le : d ≤ later) :
    check_8b7e46a3ca14_45 published later := reached_later h le
example : ¬ check_8b7e46a3ca14_45 20240229 20240228 := by
  unfold check_8b7e46a3ca14_45 reached
  decide
example : check_8b7e46a3ca14_45 20240229 20240229 ∧ check_8b7e46a3ca14_45 20240229 20240301 := by
  unfold check_8b7e46a3ca14_45 reached
  decide

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
原文节选
第十九条（节选）　本条例自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b6085fcc2d8_19 := reached 20191201
theorem rule_6b6085fcc2d8_19 (d : Nat) (h : check_6b6085fcc2d8_19 d) (later : Nat) (le : d ≤ later) :
    check_6b6085fcc2d8_19 later := reached_later h le
example : ¬ check_6b6085fcc2d8_19 20191130 ∧ check_6b6085fcc2d8_19 20191201 := by
  unfold check_6b6085fcc2d8_19 reached
  decide

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第四十四条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c5a1cc5473a8_44 := reached 20250101
theorem rule_c5a1cc5473a8_44 (d : Nat) (h : check_c5a1cc5473a8_44 d) (later : Nat) (le : d ≤ later) :
    check_c5a1cc5473a8_44 later := reached_later h le
example : ¬ check_c5a1cc5473a8_44 20241231 ∧ check_c5a1cc5473a8_44 20250101 := by
  unfold check_c5a1cc5473a8_44 reached
  decide

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第五十九条（节选）　本条例自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0e9d924ed5c_59 := reached 20120601
theorem rule_a0e9d924ed5c_59 (d : Nat) (h : check_a0e9d924ed5c_59 d) (later : Nat) (le : d ≤ later) :
    check_a0e9d924ed5c_59 later := reached_later h le
example : ¬ check_a0e9d924ed5c_59 20120531 ∧ check_a0e9d924ed5c_59 20120601 := by
  unfold check_a0e9d924ed5c_59 reached
  decide

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第三十一条（节选）　本条例自2024年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_93474a5f59a9_31 := reached 20240601
theorem rule_93474a5f59a9_31 (d : Nat) (h : check_93474a5f59a9_31 d) (later : Nat) (le : d ≤ later) :
    check_93474a5f59a9_31 later := reached_later h le
example : ¬ check_93474a5f59a9_31 20240531 ∧ check_93474a5f59a9_31 20240601 := by
  unfold check_93474a5f59a9_31 reached
  decide

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第四十条（节选）　本条例自2014年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_194f17f0e88d_40 := reached 20141101
theorem rule_194f17f0e88d_40 (d : Nat) (h : check_194f17f0e88d_40 d) (later : Nat) (le : d ≤ later) :
    check_194f17f0e88d_40 later := reached_later h le
example : ¬ check_194f17f0e88d_40 20141031 ∧ check_194f17f0e88d_40 20141101 := by
  unfold check_194f17f0e88d_40 reached
  decide

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第六十条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_99d6c6655cee_60 := reached 20140601
theorem rule_99d6c6655cee_60 (d : Nat) (h : check_99d6c6655cee_60 d) (later : Nat) (le : d ≤ later) :
    check_99d6c6655cee_60 later := reached_later h le
example : ¬ check_99d6c6655cee_60 20140531 ∧ check_99d6c6655cee_60 20140601 := by
  unfold check_99d6c6655cee_60 reached
  decide

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第三十条（节选）　本条例自2010年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b020486b7c59_30 := reached 20100601
theorem rule_b020486b7c59_30 (d : Nat) (h : check_b020486b7c59_30 d) (later : Nat) (le : d ≤ later) :
    check_b020486b7c59_30 later := reached_later h le
example : ¬ check_b020486b7c59_30 20100531 ∧ check_b020486b7c59_30 20100601 := by
  unfold check_b020486b7c59_30 reached
  decide

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第三十七条（节选）　本条例自2006年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c36a0377ffda_37 := reached 20060601
theorem rule_c36a0377ffda_37 (d : Nat) (h : check_c36a0377ffda_37 d) (later : Nat) (le : d ≤ later) :
    check_c36a0377ffda_37 later := reached_later h le
example : ¬ check_c36a0377ffda_37 20060531 ∧ check_c36a0377ffda_37 20060601 := by
  unfold check_c36a0377ffda_37 reached
  decide

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第三十二条（节选）　本条例自2024年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_58721e56d333_32 := reached 20240601
theorem rule_58721e56d333_32 (d : Nat) (h : check_58721e56d333_32 d) (later : Nat) (le : d ≤ later) :
    check_58721e56d333_32 later := reached_later h le
example : ¬ check_58721e56d333_32 20240531 ∧ check_58721e56d333_32 20240601 := by
  unfold check_58721e56d333_32 reached
  decide

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第二十五条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e86f86c458f6_25 := reached 20191001
theorem rule_e86f86c458f6_25 (d : Nat) (h : check_e86f86c458f6_25 d) (later : Nat) (le : d ≤ later) :
    check_e86f86c458f6_25 later := reached_later h le
example : ¬ check_e86f86c458f6_25 20190930 ∧ check_e86f86c458f6_25 20191001 := by
  unfold check_e86f86c458f6_25 reached
  decide

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第三十九条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_882f73f9d970_39 := reached 20130301
theorem rule_882f73f9d970_39 (d : Nat) (h : check_882f73f9d970_39 d) (later : Nat) (le : d ≤ later) :
    check_882f73f9d970_39 later := reached_later h le
example : ¬ check_882f73f9d970_39 20130228 ∧ check_882f73f9d970_39 20130301 := by
  unfold check_882f73f9d970_39 reached
  decide

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第三十四条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3a11f916d54c_34 := reached 20101201
theorem rule_3a11f916d54c_34 (d : Nat) (h : check_3a11f916d54c_34 d) (later : Nat) (le : d ≤ later) :
    check_3a11f916d54c_34 later := reached_later h le
example : ¬ check_3a11f916d54c_34 20101130 ∧ check_3a11f916d54c_34 20101201 := by
  unfold check_3a11f916d54c_34 reached
  decide

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第五十四条（节选）　本条例自2008年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7ab5320e6888_54 := reached 20080901
theorem rule_7ab5320e6888_54 (d : Nat) (h : check_7ab5320e6888_54 d) (later : Nat) (le : d ≤ later) :
    check_7ab5320e6888_54 later := reached_later h le
example : ¬ check_7ab5320e6888_54 20080831 ∧ check_7ab5320e6888_54 20080901 := by
  unfold check_7ab5320e6888_54 reached
  decide

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第三十七条（节选）　本条例自2014年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a9f5e7c9cad1_37 := reached 20140601
theorem rule_a9f5e7c9cad1_37 (d : Nat) (h : check_a9f5e7c9cad1_37 d) (later : Nat) (le : d ≤ later) :
    check_a9f5e7c9cad1_37 later := reached_later h le
example : ¬ check_a9f5e7c9cad1_37 20140531 ∧ check_a9f5e7c9cad1_37 20140601 := by
  unfold check_a9f5e7c9cad1_37 reached
  decide

/- 《包头市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1
原文节选
第十九条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c10702ffd8f8_19 := reached 20191001
theorem rule_c10702ffd8f8_19 (d : Nat) (h : check_c10702ffd8f8_19 d) (later : Nat) (le : d ≤ later) :
    check_c10702ffd8f8_19 later := reached_later h le
example : ¬ check_c10702ffd8f8_19 20190930 ∧ check_c10702ffd8f8_19 20191001 := by
  unfold check_c10702ffd8f8_19 reached
  decide

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第三十一条（节选）　本条例自2005年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db1eac3e8e24_31 := reached 20050501
theorem rule_db1eac3e8e24_31 (d : Nat) (h : check_db1eac3e8e24_31 d) (later : Nat) (le : d ≤ later) :
    check_db1eac3e8e24_31 later := reached_later h le
example : ¬ check_db1eac3e8e24_31 20050430 ∧ check_db1eac3e8e24_31 20050501 := by
  unfold check_db1eac3e8e24_31 reached
  decide

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第五十二条（节选）　本条例自2014年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a54a85d9a01c_52 := reached 20140901
theorem rule_a54a85d9a01c_52 (d : Nat) (h : check_a54a85d9a01c_52 d) (later : Nat) (le : d ≤ later) :
    check_a54a85d9a01c_52 later := reached_later h le
example : ¬ check_a54a85d9a01c_52 20140831 ∧ check_a54a85d9a01c_52 20140901 := by
  unfold check_a54a85d9a01c_52 reached
  decide

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第四十八条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36e36358ffd1_48 := reached 20140301
theorem rule_36e36358ffd1_48 (d : Nat) (h : check_36e36358ffd1_48 d) (later : Nat) (le : d ≤ later) :
    check_36e36358ffd1_48 later := reached_later h le
example : ¬ check_36e36358ffd1_48 20140228 ∧ check_36e36358ffd1_48 20140301 := by
  unfold check_36e36358ffd1_48 reached
  decide

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第二十八条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ba4ec63e8bdc_28 := reached 20171001
theorem rule_ba4ec63e8bdc_28 (d : Nat) (h : check_ba4ec63e8bdc_28 d) (later : Nat) (le : d ≤ later) :
    check_ba4ec63e8bdc_28 later := reached_later h le
example : ¬ check_ba4ec63e8bdc_28 20170930 ∧ check_ba4ec63e8bdc_28 20171001 := by
  unfold check_ba4ec63e8bdc_28 reached
  decide

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第三十条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf934df222ff_30 := reached 20120301
theorem rule_bf934df222ff_30 (d : Nat) (h : check_bf934df222ff_30 d) (later : Nat) (le : d ≤ later) :
    check_bf934df222ff_30 later := reached_later h le
example : ¬ check_bf934df222ff_30 20120229 ∧ check_bf934df222ff_30 20120301 := by
  unfold check_bf934df222ff_30 reached
  decide

end LocalLaw.Supplement
