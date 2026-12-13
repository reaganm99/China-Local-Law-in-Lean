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

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第二十条（节选）　本规定自2005年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_632d27a5ca05_20 := reached 20051001
theorem rule_632d27a5ca05_20 (d : Nat) (h : check_632d27a5ca05_20 d) (later : Nat) (le : d ≤ later) :
    check_632d27a5ca05_20 later := reached_later h le
example : ¬ check_632d27a5ca05_20 20050930 ∧ check_632d27a5ca05_20 20051001 := by
  unfold check_632d27a5ca05_20 reached
  decide

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第三十三条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_619a5241e8c3_33 := reached 20100301
theorem rule_619a5241e8c3_33 (d : Nat) (h : check_619a5241e8c3_33 d) (later : Nat) (le : d ≤ later) :
    check_619a5241e8c3_33 later := reached_later h le
example : ¬ check_619a5241e8c3_33 20100228 ∧ check_619a5241e8c3_33 20100301 := by
  unfold check_619a5241e8c3_33 reached
  decide

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第三十八条（节选）　本条例自2025年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ced654bb83db_38 := reached 20250801
theorem rule_ced654bb83db_38 (d : Nat) (h : check_ced654bb83db_38 d) (later : Nat) (le : d ≤ later) :
    check_ced654bb83db_38 later := reached_later h le
example : ¬ check_ced654bb83db_38 20250731 ∧ check_ced654bb83db_38 20250801 := by
  unfold check_ced654bb83db_38 reached
  decide

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文节选
第二十条（节选）　本办法自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fbcf66140d21_20 := reached 20090101
theorem rule_fbcf66140d21_20 (d : Nat) (h : check_fbcf66140d21_20 d) (later : Nat) (le : d ≤ later) :
    check_fbcf66140d21_20 later := reached_later h le
example : ¬ check_fbcf66140d21_20 20081231 ∧ check_fbcf66140d21_20 20090101 := by
  unfold check_fbcf66140d21_20 reached
  decide

/- 《贵阳市保护中学小学教育用地规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d122e0797a
原文节选
第十三条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_787828abf0e3_13 (published day : Nat) := reached published day
theorem rule_787828abf0e3_13 (published d later : Nat) (h : check_787828abf0e3_13 published d) (le : d ≤ later) :
    check_787828abf0e3_13 published later := reached_later h le
example : ¬ check_787828abf0e3_13 20240229 20240228 := by
  unfold check_787828abf0e3_13 reached
  decide
example : check_787828abf0e3_13 20240229 20240229 ∧ check_787828abf0e3_13 20240229 20240301 := by
  unfold check_787828abf0e3_13 reached
  decide

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第二十九条（节选）　本办法自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ed1ba1ef240_29 := reached 20070101
theorem rule_6ed1ba1ef240_29 (d : Nat) (h : check_6ed1ba1ef240_29 d) (later : Nat) (le : d ≤ later) :
    check_6ed1ba1ef240_29 later := reached_later h le
example : ¬ check_6ed1ba1ef240_29 20061231 ∧ check_6ed1ba1ef240_29 20070101 := by
  unfold check_6ed1ba1ef240_29 reached
  decide

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第三十二条（节选）　本条例自2026年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a64842f22181_32 := reached 20260201
theorem rule_a64842f22181_32 (d : Nat) (h : check_a64842f22181_32 d) (later : Nat) (le : d ≤ later) :
    check_a64842f22181_32 later := reached_later h le
example : ¬ check_a64842f22181_32 20260131 ∧ check_a64842f22181_32 20260201 := by
  unfold check_a64842f22181_32 reached
  decide

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第二十六条（节选）　本条例自2024年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d5472d2cef0_26 := reached 20241201
theorem rule_5d5472d2cef0_26 (d : Nat) (h : check_5d5472d2cef0_26 d) (later : Nat) (le : d ≤ later) :
    check_5d5472d2cef0_26 later := reached_later h le
example : ¬ check_5d5472d2cef0_26 20241130 ∧ check_5d5472d2cef0_26 20241201 := by
  unfold check_5d5472d2cef0_26 reached
  decide

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第三十九条（节选）　本条例自2010年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5978dd261ea6_39 := reached 20100301
theorem rule_5978dd261ea6_39 (d : Nat) (h : check_5978dd261ea6_39 d) (later : Nat) (le : d ≤ later) :
    check_5978dd261ea6_39 later := reached_later h le
example : ¬ check_5978dd261ea6_39 20100228 ∧ check_5978dd261ea6_39 20100301 := by
  unfold check_5978dd261ea6_39 reached
  decide

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第三十五条（节选）　本规定自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ff558437581_35 := reached 20231201
theorem rule_2ff558437581_35 (d : Nat) (h : check_2ff558437581_35 d) (later : Nat) (le : d ≤ later) :
    check_2ff558437581_35 later := reached_later h le
example : ¬ check_2ff558437581_35 20231130 ∧ check_2ff558437581_35 20231201 := by
  unfold check_2ff558437581_35 reached
  decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第六十一条（节选）　本条例自2008年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01f462d4213f_61 := reached 20080801
theorem rule_01f462d4213f_61 (d : Nat) (h : check_01f462d4213f_61 d) (later : Nat) (le : d ≤ later) :
    check_01f462d4213f_61 later := reached_later h le
example : ¬ check_01f462d4213f_61 20080731 ∧ check_01f462d4213f_61 20080801 := by
  unfold check_01f462d4213f_61 reached
  decide

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第四十六条（节选）　本条例自2011年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_134f0ac6503e_46 := reached 20110301
theorem rule_134f0ac6503e_46 (d : Nat) (h : check_134f0ac6503e_46 d) (later : Nat) (le : d ≤ later) :
    check_134f0ac6503e_46 later := reached_later h le
example : ¬ check_134f0ac6503e_46 20110228 ∧ check_134f0ac6503e_46 20110301 := by
  unfold check_134f0ac6503e_46 reached
  decide

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第二十八条（节选）　本规定自2012年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_22bbf3183a68_28 := reached 20121101
theorem rule_22bbf3183a68_28 (d : Nat) (h : check_22bbf3183a68_28 d) (later : Nat) (le : d ≤ later) :
    check_22bbf3183a68_28 later := reached_later h le
example : ¬ check_22bbf3183a68_28 20121031 ∧ check_22bbf3183a68_28 20121101 := by
  unfold check_22bbf3183a68_28 reached
  decide

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第三十五条（节选）　本条例自2007年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_77ce5fab741e_35 := reached 20070601
theorem rule_77ce5fab741e_35 (d : Nat) (h : check_77ce5fab741e_35 d) (later : Nat) (le : d ≤ later) :
    check_77ce5fab741e_35 later := reached_later h le
example : ¬ check_77ce5fab741e_35 20070531 ∧ check_77ce5fab741e_35 20070601 := by
  unfold check_77ce5fab741e_35 reached
  decide

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文节选
第三十四条（节选）　本办法自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b2af3438952_34 := reached 20060101
theorem rule_6b2af3438952_34 (d : Nat) (h : check_6b2af3438952_34 d) (later : Nat) (le : d ≤ later) :
    check_6b2af3438952_34 later := reached_later h le
example : ¬ check_6b2af3438952_34 20051231 ∧ check_6b2af3438952_34 20060101 := by
  unfold check_6b2af3438952_34 reached
  decide

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第三十条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_09ed195d39de_30 (published day : Nat) := reached published day
theorem rule_09ed195d39de_30 (published d later : Nat) (h : check_09ed195d39de_30 published d) (le : d ≤ later) :
    check_09ed195d39de_30 published later := reached_later h le
example : ¬ check_09ed195d39de_30 20240229 20240228 := by
  unfold check_09ed195d39de_30 reached
  decide
example : check_09ed195d39de_30 20240229 20240229 ∧ check_09ed195d39de_30 20240229 20240301 := by
  unfold check_09ed195d39de_30 reached
  decide

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第五十七条（节选）　本条例自2018年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eb030e4753ed_57 := reached 20180601
theorem rule_eb030e4753ed_57 (d : Nat) (h : check_eb030e4753ed_57 d) (later : Nat) (le : d ≤ later) :
    check_eb030e4753ed_57 later := reached_later h le
example : ¬ check_eb030e4753ed_57 20180531 ∧ check_eb030e4753ed_57 20180601 := by
  unfold check_eb030e4753ed_57 reached
  decide

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第四十九条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36189ff49cb2_49 := reached 20250101
theorem rule_36189ff49cb2_49 (d : Nat) (h : check_36189ff49cb2_49 d) (later : Nat) (le : d ≤ later) :
    check_36189ff49cb2_49 later := reached_later h le
example : ¬ check_36189ff49cb2_49 20241231 ∧ check_36189ff49cb2_49 20250101 := by
  unfold check_36189ff49cb2_49 reached
  decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第五十一条（节选）　本条例自2022年9月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e9920133357_51 := reached 20220915
theorem rule_2e9920133357_51 (d : Nat) (h : check_2e9920133357_51 d) (later : Nat) (le : d ≤ later) :
    check_2e9920133357_51 later := reached_later h le
example : ¬ check_2e9920133357_51 20220914 ∧ check_2e9920133357_51 20220915 := by
  unfold check_2e9920133357_51 reached
  decide

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第三十七条（节选）　本条例自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff4c707c008f_37 := reached 20181001
theorem rule_ff4c707c008f_37 (d : Nat) (h : check_ff4c707c008f_37 d) (later : Nat) (le : d ≤ later) :
    check_ff4c707c008f_37 later := reached_later h le
example : ¬ check_ff4c707c008f_37 20180930 ∧ check_ff4c707c008f_37 20181001 := by
  unfold check_ff4c707c008f_37 reached
  decide

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第四十六条（节选）　本办法自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_660c78b131a2_46 := reached 20180101
theorem rule_660c78b131a2_46 (d : Nat) (h : check_660c78b131a2_46 d) (later : Nat) (le : d ≤ later) :
    check_660c78b131a2_46 later := reached_later h le
example : ¬ check_660c78b131a2_46 20171231 ∧ check_660c78b131a2_46 20180101 := by
  unfold check_660c78b131a2_46 reached
  decide

/- 《贵阳市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b
原文节选
第十七条（节选）　本办法自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_85adbc4b9672_17 := reached 20060101
theorem rule_85adbc4b9672_17 (d : Nat) (h : check_85adbc4b9672_17 d) (later : Nat) (le : d ≤ later) :
    check_85adbc4b9672_17 later := reached_later h le
example : ¬ check_85adbc4b9672_17 20051231 ∧ check_85adbc4b9672_17 20060101 := by
  unfold check_85adbc4b9672_17 reached
  decide

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文节选
第三十一条（节选）　本规定自2009年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_922c6e07c633_31 := reached 20090701
theorem rule_922c6e07c633_31 (d : Nat) (h : check_922c6e07c633_31 d) (later : Nat) (le : d ≤ later) :
    check_922c6e07c633_31 later := reached_later h le
example : ¬ check_922c6e07c633_31 20090630 ∧ check_922c6e07c633_31 20090701 := by
  unfold check_922c6e07c633_31 reached
  decide

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第三十一条（节选）　本办法自2014年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d8e6ea65a6e3_31 := reached 20141101
theorem rule_d8e6ea65a6e3_31 (d : Nat) (h : check_d8e6ea65a6e3_31 d) (later : Nat) (le : d ≤ later) :
    check_d8e6ea65a6e3_31 later := reached_later h le
example : ¬ check_d8e6ea65a6e3_31 20141031 ∧ check_d8e6ea65a6e3_31 20141101 := by
  unfold check_d8e6ea65a6e3_31 reached
  decide

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第四十八条（节选）　本条例自2013年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_870b444ca203_48 := reached 20130501
theorem rule_870b444ca203_48 (d : Nat) (h : check_870b444ca203_48 d) (later : Nat) (le : d ≤ later) :
    check_870b444ca203_48 later := reached_later h le
example : ¬ check_870b444ca203_48 20130430 ∧ check_870b444ca203_48 20130501 := by
  unfold check_870b444ca203_48 reached
  decide

/- 《贵阳市捐献遗体和角膜办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
原文节选
第十七条（节选）　本办法自2002年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ac3a00d9317_17 := reached 20020701
theorem rule_9ac3a00d9317_17 (d : Nat) (h : check_9ac3a00d9317_17 d) (later : Nat) (le : d ≤ later) :
    check_9ac3a00d9317_17 later := reached_later h le
example : ¬ check_9ac3a00d9317_17 20020630 ∧ check_9ac3a00d9317_17 20020701 := by
  unfold check_9ac3a00d9317_17 reached
  decide

/- 《贵阳市推进全民健身规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777
原文节选
第十七条（节选）　本规定自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1ff56ce39906_17 := reached 20220501
theorem rule_1ff56ce39906_17 (d : Nat) (h : check_1ff56ce39906_17 d) (later : Nat) (le : d ≤ later) :
    check_1ff56ce39906_17 later := reached_later h le
example : ¬ check_1ff56ce39906_17 20220430 ∧ check_1ff56ce39906_17 20220501 := by
  unfold check_1ff56ce39906_17 reached
  decide

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第二十三条（节选）　本规定自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_25bb6aea62f4_23 := reached 20211001
theorem rule_25bb6aea62f4_23 (d : Nat) (h : check_25bb6aea62f4_23 d) (later : Nat) (le : d ≤ later) :
    check_25bb6aea62f4_23 later := reached_later h le
example : ¬ check_25bb6aea62f4_23 20210930 ∧ check_25bb6aea62f4_23 20211001 := by
  unfold check_25bb6aea62f4_23 reached
  decide

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第三十三条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_de214a59729b_33 := reached 20061201
theorem rule_de214a59729b_33 (d : Nat) (h : check_de214a59729b_33 d) (later : Nat) (le : d ≤ later) :
    check_de214a59729b_33 later := reached_later h le
example : ¬ check_de214a59729b_33 20061130 ∧ check_de214a59729b_33 20061201 := by
  unfold check_de214a59729b_33 reached
  decide

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第三十三条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d1a988b059d1_33 := reached 20170501
theorem rule_d1a988b059d1_33 (d : Nat) (h : check_d1a988b059d1_33 d) (later : Nat) (le : d ≤ later) :
    check_d1a988b059d1_33 later := reached_later h le
example : ¬ check_d1a988b059d1_33 20170430 ∧ check_d1a988b059d1_33 20170501 := by
  unfold check_d1a988b059d1_33 reached
  decide

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文节选
第十八条（节选）　本规定自2002年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aeb66d2ed47f_18 := reached 20021101
theorem rule_aeb66d2ed47f_18 (d : Nat) (h : check_aeb66d2ed47f_18 d) (later : Nat) (le : d ≤ later) :
    check_aeb66d2ed47f_18 later := reached_later h le
example : ¬ check_aeb66d2ed47f_18 20021031 ∧ check_aeb66d2ed47f_18 20021101 := by
  unfold check_aeb66d2ed47f_18 reached
  decide

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第二十四条（节选）　本规定自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_064d3b7bbd89_24 := reached 20150101
theorem rule_064d3b7bbd89_24 (d : Nat) (h : check_064d3b7bbd89_24 d) (later : Nat) (le : d ≤ later) :
    check_064d3b7bbd89_24 later := reached_later h le
example : ¬ check_064d3b7bbd89_24 20141231 ∧ check_064d3b7bbd89_24 20150101 := by
  unfold check_064d3b7bbd89_24 reached
  decide

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第三十九条（节选）　本办法自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db227fe0cec8_39 := reached 20161001
theorem rule_db227fe0cec8_39 (d : Nat) (h : check_db227fe0cec8_39 d) (later : Nat) (le : d ≤ later) :
    check_db227fe0cec8_39 later := reached_later h le
example : ¬ check_db227fe0cec8_39 20160930 ∧ check_db227fe0cec8_39 20161001 := by
  unfold check_db227fe0cec8_39 reached
  decide

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第四十四条（节选）　本条例自2012年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_83ead596ad44_44 := reached 20120601
theorem rule_83ead596ad44_44 (d : Nat) (h : check_83ead596ad44_44 d) (later : Nat) (le : d ≤ later) :
    check_83ead596ad44_44 later := reached_later h le
example : ¬ check_83ead596ad44_44 20120531 ∧ check_83ead596ad44_44 20120601 := by
  unfold check_83ead596ad44_44 reached
  decide

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第三十五条（节选）　本规定自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c73f9a51d1e1_35 := reached 20131201
theorem rule_c73f9a51d1e1_35 (d : Nat) (h : check_c73f9a51d1e1_35 d) (later : Nat) (le : d ≤ later) :
    check_c73f9a51d1e1_35 later := reached_later h le
example : ¬ check_c73f9a51d1e1_35 20131130 ∧ check_c73f9a51d1e1_35 20131201 := by
  unfold check_c73f9a51d1e1_35 reached
  decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第四十九条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2daf069caf0e_49 := reached 20101001
theorem rule_2daf069caf0e_49 (d : Nat) (h : check_2daf069caf0e_49 d) (later : Nat) (le : d ≤ later) :
    check_2daf069caf0e_49 later := reached_later h le
example : ¬ check_2daf069caf0e_49 20100930 ∧ check_2daf069caf0e_49 20101001 := by
  unfold check_2daf069caf0e_49 reached
  decide

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第十九条（节选）　本规定自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_749d199b07f2_19 := reached 20040101
theorem rule_749d199b07f2_19 (d : Nat) (h : check_749d199b07f2_19 d) (later : Nat) (le : d ≤ later) :
    check_749d199b07f2_19 later := reached_later h le
example : ¬ check_749d199b07f2_19 20031231 ∧ check_749d199b07f2_19 20040101 := by
  unfold check_749d199b07f2_19 reached
  decide

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文节选
第十九条（节选）　本办法自2002年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3fda07564dcd_19 := reached 20021101
theorem rule_3fda07564dcd_19 (d : Nat) (h : check_3fda07564dcd_19 d) (later : Nat) (le : d ≤ later) :
    check_3fda07564dcd_19 later := reached_later h le
example : ¬ check_3fda07564dcd_19 20021031 ∧ check_3fda07564dcd_19 20021101 := by
  unfold check_3fda07564dcd_19 reached
  decide

/- 《贵阳市生态公益林补偿办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659
原文节选
第十七条（节选）　本办法自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_171765caf3f5_17 := reached 20080101
theorem rule_171765caf3f5_17 (d : Nat) (h : check_171765caf3f5_17 d) (later : Nat) (le : d ≤ later) :
    check_171765caf3f5_17 later := reached_later h le
example : ¬ check_171765caf3f5_17 20071231 ∧ check_171765caf3f5_17 20080101 := by
  unfold check_171765caf3f5_17 reached
  decide

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第四十七条（节选）　本条例自2013年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9eca3a134421_47 := reached 20131201
theorem rule_9eca3a134421_47 (d : Nat) (h : check_9eca3a134421_47 d) (later : Nat) (le : d ≤ later) :
    check_9eca3a134421_47 later := reached_later h le
example : ¬ check_9eca3a134421_47 20131130 ∧ check_9eca3a134421_47 20131201 := by
  unfold check_9eca3a134421_47 reached
  decide

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文节选
第十八条（节选）　本规定自2005年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4eca6855f486_18 := reached 20050101
theorem rule_4eca6855f486_18 (d : Nat) (h : check_4eca6855f486_18 d) (later : Nat) (le : d ≤ later) :
    check_4eca6855f486_18 later := reached_later h le
example : ¬ check_4eca6855f486_18 20041231 ∧ check_4eca6855f486_18 20050101 := by
  unfold check_4eca6855f486_18 reached
  decide

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第三十三条（节选）　本条例自2012年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c61c8de13d92_33 := reached 20120301
theorem rule_c61c8de13d92_33 (d : Nat) (h : check_c61c8de13d92_33 d) (later : Nat) (le : d ≤ later) :
    check_c61c8de13d92_33 later := reached_later h le
example : ¬ check_c61c8de13d92_33 20120229 ∧ check_c61c8de13d92_33 20120301 := by
  unfold check_c61c8de13d92_33 reached
  decide

/- 《贵阳市统计监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3ae6d7692
原文节选
第十七条（节选）　本规定自2015年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92c84456dc13_17 := reached 20150301
theorem rule_92c84456dc13_17 (d : Nat) (h : check_92c84456dc13_17 d) (later : Nat) (le : d ≤ later) :
    check_92c84456dc13_17 later := reached_later h le
example : ¬ check_92c84456dc13_17 20150228 ∧ check_92c84456dc13_17 20150301 := by
  unfold check_92c84456dc13_17 reached
  decide

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第三十八条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_43158a6b936e_38 := reached 20200301
theorem rule_43158a6b936e_38 (d : Nat) (h : check_43158a6b936e_38 d) (later : Nat) (le : d ≤ later) :
    check_43158a6b936e_38 later := reached_later h le
example : ¬ check_43158a6b936e_38 20200229 ∧ check_43158a6b936e_38 20200301 := by
  unfold check_43158a6b936e_38 reached
  decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第六十三条（节选）　本条例自2022年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff29260a9f8b_63 := reached 20220101
theorem rule_ff29260a9f8b_63 (d : Nat) (h : check_ff29260a9f8b_63 d) (later : Nat) (le : d ≤ later) :
    check_ff29260a9f8b_63 later := reached_later h le
example : ¬ check_ff29260a9f8b_63 20211231 ∧ check_ff29260a9f8b_63 20220101 := by
  unfold check_ff29260a9f8b_63 reached
  decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第四十五条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d95d3177fdf7_45 := reached 20191001
theorem rule_d95d3177fdf7_45 (d : Nat) (h : check_d95d3177fdf7_45 d) (later : Nat) (le : d ≤ later) :
    check_d95d3177fdf7_45 later := reached_later h le
example : ¬ check_d95d3177fdf7_45 20190930 ∧ check_d95d3177fdf7_45 20191001 := by
  unfold check_d95d3177fdf7_45 reached
  decide

/- 《贵阳市非公有制经济组织工会规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a
原文节选
第十五条（节选）　本规定自2002年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ff41234132fb_15 := reached 20020901
theorem rule_ff41234132fb_15 (d : Nat) (h : check_ff41234132fb_15 d) (later : Nat) (le : d ≤ later) :
    check_ff41234132fb_15 later := reached_later h le
example : ¬ check_ff41234132fb_15 20020831 ∧ check_ff41234132fb_15 20020901 := by
  unfold check_ff41234132fb_15 reached
  decide

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第三十三条（节选）　本条例自2015年9月14日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_61a23c41406f_33 := reached 20150914
theorem rule_61a23c41406f_33 (d : Nat) (h : check_61a23c41406f_33 d) (later : Nat) (le : d ≤ later) :
    check_61a23c41406f_33 later := reached_later h le
example : ¬ check_61a23c41406f_33 20150913 ∧ check_61a23c41406f_33 20150914 := by
  unfold check_61a23c41406f_33 reached
  decide

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第二十八条（节选）　本条例自2011年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fbb5fd33cf3d_28 := reached 20110601
theorem rule_fbb5fd33cf3d_28 (d : Nat) (h : check_fbb5fd33cf3d_28 d) (later : Nat) (le : d ≤ later) :
    check_fbb5fd33cf3d_28 later := reached_later h le
example : ¬ check_fbb5fd33cf3d_28 20110531 ∧ check_fbb5fd33cf3d_28 20110601 := by
  unfold check_fbb5fd33cf3d_28 reached
  decide

end LocalLaw.Supplement
