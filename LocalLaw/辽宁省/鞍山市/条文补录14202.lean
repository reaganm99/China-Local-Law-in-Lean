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

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第七十一条（节选）　本条例自2025年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9df89fcc933_71 := reached 20250501
theorem rule_f9df89fcc933_71 (d : Nat) (h : check_f9df89fcc933_71 d) (later : Nat) (le : d ≤ later) :
    check_f9df89fcc933_71 later := reached_later h le
example : ¬ check_f9df89fcc933_71 20250430 ∧ check_f9df89fcc933_71 20250501 := by
  unfold check_f9df89fcc933_71 reached
  decide

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第二十二条（节选）　本规定自2016年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0c5f2f61d67_22 := reached 20160301
theorem rule_b0c5f2f61d67_22 (d : Nat) (h : check_b0c5f2f61d67_22 d) (later : Nat) (le : d ≤ later) :
    check_b0c5f2f61d67_22 later := reached_later h le
example : ¬ check_b0c5f2f61d67_22 20160229 ∧ check_b0c5f2f61d67_22 20160301 := by
  unfold check_b0c5f2f61d67_22 reached
  decide

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第四十五条（节选）　本条例自2005年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ed219cc9e0fa_45 := reached 20050601
theorem rule_ed219cc9e0fa_45 (d : Nat) (h : check_ed219cc9e0fa_45 d) (later : Nat) (le : d ≤ later) :
    check_ed219cc9e0fa_45 later := reached_later h le
example : ¬ check_ed219cc9e0fa_45 20050531 ∧ check_ed219cc9e0fa_45 20050601 := by
  unfold check_ed219cc9e0fa_45 reached
  decide

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第三十六条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0463d0d9bf6c_36 := reached 20120701
theorem rule_0463d0d9bf6c_36 (d : Nat) (h : check_0463d0d9bf6c_36 d) (later : Nat) (le : d ≤ later) :
    check_0463d0d9bf6c_36 later := reached_later h le
example : ¬ check_0463d0d9bf6c_36 20120630 ∧ check_0463d0d9bf6c_36 20120701 := by
  unfold check_0463d0d9bf6c_36 reached
  decide

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第六十条（节选）　本条例自2014年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_57c46b0142f8_60 := reached 20140701
theorem rule_57c46b0142f8_60 (d : Nat) (h : check_57c46b0142f8_60 d) (later : Nat) (le : d ≤ later) :
    check_57c46b0142f8_60 later := reached_later h le
example : ¬ check_57c46b0142f8_60 20140630 ∧ check_57c46b0142f8_60 20140701 := by
  unfold check_57c46b0142f8_60 reached
  decide

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第四十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_04c0d6be4552_48 (published day : Nat) := reached published day
theorem rule_04c0d6be4552_48 (published d later : Nat) (h : check_04c0d6be4552_48 published d) (le : d ≤ later) :
    check_04c0d6be4552_48 published later := reached_later h le
example : ¬ check_04c0d6be4552_48 20240229 20240228 := by
  unfold check_04c0d6be4552_48 reached
  decide
example : check_04c0d6be4552_48 20240229 20240229 ∧ check_04c0d6be4552_48 20240229 20240301 := by
  unfold check_04c0d6be4552_48 reached
  decide

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第四十五条（节选）　本条例自2001年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0b7d940cc60a_45 := reached 20010101
theorem rule_0b7d940cc60a_45 (d : Nat) (h : check_0b7d940cc60a_45 d) (later : Nat) (le : d ≤ later) :
    check_0b7d940cc60a_45 later := reached_later h le
example : ¬ check_0b7d940cc60a_45 20001231 ∧ check_0b7d940cc60a_45 20010101 := by
  unfold check_0b7d940cc60a_45 reached
  decide

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第六十一条（节选）　本条例自2021年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8474f0cee302_61 := reached 20210501
theorem rule_8474f0cee302_61 (d : Nat) (h : check_8474f0cee302_61 d) (later : Nat) (le : d ≤ later) :
    check_8474f0cee302_61 later := reached_later h le
example : ¬ check_8474f0cee302_61 20210430 ∧ check_8474f0cee302_61 20210501 := by
  unfold check_8474f0cee302_61 reached
  decide

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第四十一条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_61235a447140_41 := reached 20200101
theorem rule_61235a447140_41 (d : Nat) (h : check_61235a447140_41 d) (later : Nat) (le : d ≤ later) :
    check_61235a447140_41 later := reached_later h le
example : ¬ check_61235a447140_41 20191231 ∧ check_61235a447140_41 20200101 := by
  unfold check_61235a447140_41 reached
  decide

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第四十三条（节选）　本条例自2019年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d40a66d9fc36_43 := reached 20190601
theorem rule_d40a66d9fc36_43 (d : Nat) (h : check_d40a66d9fc36_43 d) (later : Nat) (le : d ≤ later) :
    check_d40a66d9fc36_43 later := reached_later h le
example : ¬ check_d40a66d9fc36_43 20190531 ∧ check_d40a66d9fc36_43 20190601 := by
  unfold check_d40a66d9fc36_43 reached
  decide

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第三十条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2b88db53c693_30 := reached 20100101
theorem rule_2b88db53c693_30 (d : Nat) (h : check_2b88db53c693_30 d) (later : Nat) (le : d ≤ later) :
    check_2b88db53c693_30 later := reached_later h le
example : ¬ check_2b88db53c693_30 20091231 ∧ check_2b88db53c693_30 20100101 := by
  unfold check_2b88db53c693_30 reached
  decide

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第三十二条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_91d11344c4e4_32 := reached 20260101
theorem rule_91d11344c4e4_32 (d : Nat) (h : check_91d11344c4e4_32 d) (later : Nat) (le : d ≤ later) :
    check_91d11344c4e4_32 later := reached_later h le
example : ¬ check_91d11344c4e4_32 20251231 ∧ check_91d11344c4e4_32 20260101 := by
  unfold check_91d11344c4e4_32 reached
  decide

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第四十二条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6b4fdfd03549_42 := reached 20211001
theorem rule_6b4fdfd03549_42 (d : Nat) (h : check_6b4fdfd03549_42 d) (later : Nat) (le : d ≤ later) :
    check_6b4fdfd03549_42 later := reached_later h le
example : ¬ check_6b4fdfd03549_42 20210930 ∧ check_6b4fdfd03549_42 20211001 := by
  unfold check_6b4fdfd03549_42 reached
  decide

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第三十一条（节选）　本条例自2017年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4e0bb8463de4_31 := reached 20171001
theorem rule_4e0bb8463de4_31 (d : Nat) (h : check_4e0bb8463de4_31 d) (later : Nat) (le : d ≤ later) :
    check_4e0bb8463de4_31 later := reached_later h le
example : ¬ check_4e0bb8463de4_31 20170930 ∧ check_4e0bb8463de4_31 20171001 := by
  unfold check_4e0bb8463de4_31 reached
  decide

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第三十三条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cab53316512f_33 := reached 20200501
theorem rule_cab53316512f_33 (d : Nat) (h : check_cab53316512f_33 d) (later : Nat) (le : d ≤ later) :
    check_cab53316512f_33 later := reached_later h le
example : ¬ check_cab53316512f_33 20200430 ∧ check_cab53316512f_33 20200501 := by
  unfold check_cab53316512f_33 reached
  decide

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第五十三条（节选）　本条例自2012年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fa3276c16b72_53 := reached 20120701
theorem rule_fa3276c16b72_53 (d : Nat) (h : check_fa3276c16b72_53 d) (later : Nat) (le : d ≤ later) :
    check_fa3276c16b72_53 later := reached_later h le
example : ¬ check_fa3276c16b72_53 20120630 ∧ check_fa3276c16b72_53 20120701 := by
  unfold check_fa3276c16b72_53 reached
  decide

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第三十六条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_28f13bc2917b_36 := reached 20070101
theorem rule_28f13bc2917b_36 (d : Nat) (h : check_28f13bc2917b_36 d) (later : Nat) (le : d ≤ later) :
    check_28f13bc2917b_36 later := reached_later h le
example : ¬ check_28f13bc2917b_36 20061231 ∧ check_28f13bc2917b_36 20070101 := by
  unfold check_28f13bc2917b_36 reached
  decide

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第三十条（节选）　本条例自2002年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8849bf7d82dd_30 := reached 20021001
theorem rule_8849bf7d82dd_30 (d : Nat) (h : check_8849bf7d82dd_30 d) (later : Nat) (le : d ≤ later) :
    check_8849bf7d82dd_30 later := reached_later h le
example : ¬ check_8849bf7d82dd_30 20020930 ∧ check_8849bf7d82dd_30 20021001 := by
  unfold check_8849bf7d82dd_30 reached
  decide

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第三十一条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9b6e26766b2_31 := reached 20090101
theorem rule_f9b6e26766b2_31 (d : Nat) (h : check_f9b6e26766b2_31 d) (later : Nat) (le : d ≤ later) :
    check_f9b6e26766b2_31 later := reached_later h le
example : ¬ check_f9b6e26766b2_31 20081231 ∧ check_f9b6e26766b2_31 20090101 := by
  unfold check_f9b6e26766b2_31 reached
  decide

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d29969ce931_27 (published day : Nat) := reached published day
theorem rule_6d29969ce931_27 (published d later : Nat) (h : check_6d29969ce931_27 published d) (le : d ≤ later) :
    check_6d29969ce931_27 published later := reached_later h le
example : ¬ check_6d29969ce931_27 20240229 20240228 := by
  unfold check_6d29969ce931_27 reached
  decide
example : check_6d29969ce931_27 20240229 20240229 ∧ check_6d29969ce931_27 20240229 20240301 := by
  unfold check_6d29969ce931_27 reached
  decide

end LocalLaw.Supplement
