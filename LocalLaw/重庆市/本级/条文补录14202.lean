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

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第二十条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a0da3fb73045_20 := reached 20040101
theorem rule_a0da3fb73045_20 (d : Nat) (h : check_a0da3fb73045_20 d) (later : Nat) (le : d ≤ later) :
    check_a0da3fb73045_20 later := reached_later h le
example : ¬ check_a0da3fb73045_20 20031231 ∧ check_a0da3fb73045_20 20040101 := by
  unfold check_a0da3fb73045_20 reached
  decide

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第六十六条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_309203bf7c3a_66 := reached 20110501
theorem rule_309203bf7c3a_66 (d : Nat) (h : check_309203bf7c3a_66 d) (later : Nat) (le : d ≤ later) :
    check_309203bf7c3a_66 later := reached_later h le
example : ¬ check_309203bf7c3a_66 20110430 ∧ check_309203bf7c3a_66 20110501 := by
  unfold check_309203bf7c3a_66 reached
  decide

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第七十条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_50f12768379e_70 := reached 20220901
theorem rule_50f12768379e_70 (d : Nat) (h : check_50f12768379e_70 d) (later : Nat) (le : d ≤ later) :
    check_50f12768379e_70 later := reached_later h le
example : ¬ check_50f12768379e_70 20220831 ∧ check_50f12768379e_70 20220901 := by
  unfold check_50f12768379e_70 reached
  decide

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第五十二条（节选）　本条例自1998年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2469a33f4d6e_52 := reached 19980701
theorem rule_2469a33f4d6e_52 (d : Nat) (h : check_2469a33f4d6e_52 d) (later : Nat) (le : d ≤ later) :
    check_2469a33f4d6e_52 later := reached_later h le
example : ¬ check_2469a33f4d6e_52 19980630 ∧ check_2469a33f4d6e_52 19980701 := by
  unfold check_2469a33f4d6e_52 reached
  decide

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第五十三条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0dd2d8b7571c_53 := reached 20150101
theorem rule_0dd2d8b7571c_53 (d : Nat) (h : check_0dd2d8b7571c_53 d) (later : Nat) (le : d ≤ later) :
    check_0dd2d8b7571c_53 later := reached_later h le
example : ¬ check_0dd2d8b7571c_53 20141231 ∧ check_0dd2d8b7571c_53 20150101 := by
  unfold check_0dd2d8b7571c_53 reached
  decide

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第五十条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36aa6ed1d30c_50 := reached 20210101
theorem rule_36aa6ed1d30c_50 (d : Nat) (h : check_36aa6ed1d30c_50 d) (later : Nat) (le : d ≤ later) :
    check_36aa6ed1d30c_50 later := reached_later h le
example : ¬ check_36aa6ed1d30c_50 20201231 ∧ check_36aa6ed1d30c_50 20210101 := by
  unfold check_36aa6ed1d30c_50 reached
  decide

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第四十四条（节选）　本条例自2016年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_300e74380f35_44 := reached 20160401
theorem rule_300e74380f35_44 (d : Nat) (h : check_300e74380f35_44 d) (later : Nat) (le : d ≤ later) :
    check_300e74380f35_44 later := reached_later h le
example : ¬ check_300e74380f35_44 20160331 ∧ check_300e74380f35_44 20160401 := by
  unfold check_300e74380f35_44 reached
  decide

/- 《重庆市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670
原文节选
第十七条（节选）　本规定自2018年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2fd623423ffc_17 := reached 20181001
theorem rule_2fd623423ffc_17 (d : Nat) (h : check_2fd623423ffc_17 d) (later : Nat) (le : d ≤ later) :
    check_2fd623423ffc_17 later := reached_later h le
example : ¬ check_2fd623423ffc_17 20180930 ∧ check_2fd623423ffc_17 20181001 := by
  unfold check_2fd623423ffc_17 reached
  decide

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第四十九条（节选）　本规则自2006年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4757f3902c2_49 := reached 20060101
theorem rule_e4757f3902c2_49 (d : Nat) (h : check_e4757f3902c2_49 d) (later : Nat) (le : d ≤ later) :
    check_e4757f3902c2_49 later := reached_later h le
example : ¬ check_e4757f3902c2_49 20051231 ∧ check_e4757f3902c2_49 20060101 := by
  unfold check_e4757f3902c2_49 reached
  decide

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第七十九条（节选）　本规则自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d51fe30272d4_79 := reached 20220301
theorem rule_d51fe30272d4_79 (d : Nat) (h : check_d51fe30272d4_79 d) (later : Nat) (le : d ≤ later) :
    check_d51fe30272d4_79 later := reached_later h le
example : ¬ check_d51fe30272d4_79 20220228 ∧ check_d51fe30272d4_79 20220301 := by
  unfold check_d51fe30272d4_79 reached
  decide

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文节选
第四十七条（节选）　本条例自1999年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5bd3ef40f0e4_47 := reached 19990301
theorem rule_5bd3ef40f0e4_47 (d : Nat) (h : check_5bd3ef40f0e4_47 d) (later : Nat) (le : d ≤ later) :
    check_5bd3ef40f0e4_47 later := reached_later h le
example : ¬ check_5bd3ef40f0e4_47 19990228 ∧ check_5bd3ef40f0e4_47 19990301 := by
  unfold check_5bd3ef40f0e4_47 reached
  decide

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第二十五条（节选）　本条例自1999年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a891e7501187_25 := reached 19990901
theorem rule_a891e7501187_25 (d : Nat) (h : check_a891e7501187_25 d) (later : Nat) (le : d ≤ later) :
    check_a891e7501187_25 later := reached_later h le
example : ¬ check_a891e7501187_25 19990831 ∧ check_a891e7501187_25 19990901 := by
  unfold check_a891e7501187_25 reached
  decide

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第六十三条（节选）　本条例自2020年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1c2cf33144fc_63 := reached 20200801
theorem rule_1c2cf33144fc_63 (d : Nat) (h : check_1c2cf33144fc_63 d) (later : Nat) (le : d ≤ later) :
    check_1c2cf33144fc_63 later := reached_later h le
example : ¬ check_1c2cf33144fc_63 20200731 ∧ check_1c2cf33144fc_63 20200801 := by
  unfold check_1c2cf33144fc_63 reached
  decide

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第四十三条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_324ff434fc20_43 := reached 20190101
theorem rule_324ff434fc20_43 (d : Nat) (h : check_324ff434fc20_43 d) (later : Nat) (le : d ≤ later) :
    check_324ff434fc20_43 later := reached_later h le
example : ¬ check_324ff434fc20_43 20181231 ∧ check_324ff434fc20_43 20190101 := by
  unfold check_324ff434fc20_43 reached
  decide

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第六十六条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e8bbcef12b25_66 := reached 20190101
theorem rule_e8bbcef12b25_66 (d : Nat) (h : check_e8bbcef12b25_66 d) (later : Nat) (le : d ≤ later) :
    check_e8bbcef12b25_66 later := reached_later h le
example : ¬ check_e8bbcef12b25_66 20181231 ∧ check_e8bbcef12b25_66 20190101 := by
  unfold check_e8bbcef12b25_66 reached
  decide

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第三十五条（节选）　本条例自2001年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52d3e02b61e6_35 := reached 20010201
theorem rule_52d3e02b61e6_35 (d : Nat) (h : check_52d3e02b61e6_35 d) (later : Nat) (le : d ≤ later) :
    check_52d3e02b61e6_35 later := reached_later h le
example : ¬ check_52d3e02b61e6_35 20010131 ∧ check_52d3e02b61e6_35 20010201 := by
  unfold check_52d3e02b61e6_35 reached
  decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第七十四条（节选）　本条例自2015年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd6e978d743a_74 := reached 20150701
theorem rule_bd6e978d743a_74 (d : Nat) (h : check_bd6e978d743a_74 d) (later : Nat) (le : d ≤ later) :
    check_bd6e978d743a_74 later := reached_later h le
example : ¬ check_bd6e978d743a_74 20150630 ∧ check_bd6e978d743a_74 20150701 := by
  unfold check_bd6e978d743a_74 reached
  decide

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第四十九条（节选）　本条例自2023年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_94ba3c592b64_49 := reached 20230601
theorem rule_94ba3c592b64_49 (d : Nat) (h : check_94ba3c592b64_49 d) (later : Nat) (le : d ≤ later) :
    check_94ba3c592b64_49 later := reached_later h le
example : ¬ check_94ba3c592b64_49 20230531 ∧ check_94ba3c592b64_49 20230601 := by
  unfold check_94ba3c592b64_49 reached
  decide

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第四十二条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_546193f402a3_42 := reached 20200301
theorem rule_546193f402a3_42 (d : Nat) (h : check_546193f402a3_42 d) (later : Nat) (le : d ≤ later) :
    check_546193f402a3_42 later := reached_later h le
example : ¬ check_546193f402a3_42 20200229 ∧ check_546193f402a3_42 20200301 := by
  unfold check_546193f402a3_42 reached
  decide

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第二十七条（节选）　本条例自1998年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d6e6436cdffa_27 := reached 19981001
theorem rule_d6e6436cdffa_27 (d : Nat) (h : check_d6e6436cdffa_27 d) (later : Nat) (le : d ≤ later) :
    check_d6e6436cdffa_27 later := reached_later h le
example : ¬ check_d6e6436cdffa_27 19980930 ∧ check_d6e6436cdffa_27 19981001 := by
  unfold check_d6e6436cdffa_27 reached
  decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第四十七条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4a656ddb1a62_47 := reached 20150101
theorem rule_4a656ddb1a62_47 (d : Nat) (h : check_4a656ddb1a62_47 d) (later : Nat) (le : d ≤ later) :
    check_4a656ddb1a62_47 later := reached_later h le
example : ¬ check_4a656ddb1a62_47 20141231 ∧ check_4a656ddb1a62_47 20150101 := by
  unfold check_4a656ddb1a62_47 reached
  decide

/- 《重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc846d3d82
原文节选
第十二条（节选）　本条例自2016年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_678f18e02841_12 := reached 20161001
theorem rule_678f18e02841_12 (d : Nat) (h : check_678f18e02841_12 d) (later : Nat) (le : d ≤ later) :
    check_678f18e02841_12 later := reached_later h le
example : ¬ check_678f18e02841_12 20160930 ∧ check_678f18e02841_12 20161001 := by
  unfold check_678f18e02841_12 reached
  decide

/- 《重庆市厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4
原文节选
第十五条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1a19c28aa345_15 := reached 20040301
theorem rule_1a19c28aa345_15 (d : Nat) (h : check_1a19c28aa345_15 d) (later : Nat) (le : d ≤ later) :
    check_1a19c28aa345_15 later := reached_later h le
example : ¬ check_1a19c28aa345_15 20040229 ∧ check_1a19c28aa345_15 20040301 := by
  unfold check_1a19c28aa345_15 reached
  decide

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第三十一条（节选）　本条例自2025年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_da46986c004a_31 := reached 20250101
theorem rule_da46986c004a_31 (d : Nat) (h : check_da46986c004a_31 d) (later : Nat) (le : d ≤ later) :
    check_da46986c004a_31 later := reached_later h le
example : ¬ check_da46986c004a_31 20241231 ∧ check_da46986c004a_31 20250101 := by
  unfold check_da46986c004a_31 reached
  decide

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第三十七条（节选）　本条例自2004年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d247b3f1c772_37 := reached 20040701
theorem rule_d247b3f1c772_37 (d : Nat) (h : check_d247b3f1c772_37 d) (later : Nat) (le : d ≤ later) :
    check_d247b3f1c772_37 later := reached_later h le
example : ¬ check_d247b3f1c772_37 20040630 ∧ check_d247b3f1c772_37 20040701 := by
  unfold check_d247b3f1c772_37 reached
  decide

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第四十三条（节选）　本条例自2007年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dcc49163d979_43 := reached 20070901
theorem rule_dcc49163d979_43 (d : Nat) (h : check_dcc49163d979_43 d) (later : Nat) (le : d ≤ later) :
    check_dcc49163d979_43 later := reached_later h le
example : ¬ check_dcc49163d979_43 20070831 ∧ check_dcc49163d979_43 20070901 := by
  unfold check_dcc49163d979_43 reached
  decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第五十四条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ece454ddfa6_54 := reached 20220301
theorem rule_5ece454ddfa6_54 (d : Nat) (h : check_5ece454ddfa6_54 d) (later : Nat) (le : d ≤ later) :
    check_5ece454ddfa6_54 later := reached_later h le
example : ¬ check_5ece454ddfa6_54 20220228 ∧ check_5ece454ddfa6_54 20220301 := by
  unfold check_5ece454ddfa6_54 reached
  decide

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第三十四条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_57ba35863e8a_34 := reached 20220901
theorem rule_57ba35863e8a_34 (d : Nat) (h : check_57ba35863e8a_34 d) (later : Nat) (le : d ≤ later) :
    check_57ba35863e8a_34 later := reached_later h le
example : ¬ check_57ba35863e8a_34 20220831 ∧ check_57ba35863e8a_34 20220901 := by
  unfold check_57ba35863e8a_34 reached
  decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第九十八条（节选）　本条例自2017年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_be7bfb6ca5d0_98 := reached 20170301
theorem rule_be7bfb6ca5d0_98 (d : Nat) (h : check_be7bfb6ca5d0_98 d) (later : Nat) (le : d ≤ later) :
    check_be7bfb6ca5d0_98 later := reached_later h le
example : ¬ check_be7bfb6ca5d0_98 20170228 ∧ check_be7bfb6ca5d0_98 20170301 := by
  unfold check_be7bfb6ca5d0_98 reached
  decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第五十八条（节选）　本条例自2022年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53c41b5a7915_58 := reached 20221201
theorem rule_53c41b5a7915_58 (d : Nat) (h : check_53c41b5a7915_58 d) (later : Nat) (le : d ≤ later) :
    check_53c41b5a7915_58 later := reached_later h le
example : ¬ check_53c41b5a7915_58 20221130 ∧ check_53c41b5a7915_58 20221201 := by
  unfold check_53c41b5a7915_58 reached
  decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第五十八条（节选）　本条例自2020年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_11d468cecb90_58 := reached 20200301
theorem rule_11d468cecb90_58 (d : Nat) (h : check_11d468cecb90_58 d) (later : Nat) (le : d ≤ later) :
    check_11d468cecb90_58 later := reached_later h le
example : ¬ check_11d468cecb90_58 20200229 ∧ check_11d468cecb90_58 20200301 := by
  unfold check_11d468cecb90_58 reached
  decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第四十五条（节选）　本条例自2014年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3f74a22250d8_45 := reached 20140301
theorem rule_3f74a22250d8_45 (d : Nat) (h : check_3f74a22250d8_45 d) (later : Nat) (le : d ≤ later) :
    check_3f74a22250d8_45 later := reached_later h le
example : ¬ check_3f74a22250d8_45 20140228 ∧ check_3f74a22250d8_45 20140301 := by
  unfold check_3f74a22250d8_45 reached
  decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第七十三条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5ac1555f3637_73 := reached 20120101
theorem rule_5ac1555f3637_73 (d : Nat) (h : check_5ac1555f3637_73 d) (later : Nat) (le : d ≤ later) :
    check_5ac1555f3637_73 later := reached_later h le
example : ¬ check_5ac1555f3637_73 20111231 ∧ check_5ac1555f3637_73 20120101 := by
  unfold check_5ac1555f3637_73 reached
  decide

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第五十一条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6ddbca4bca15_51 := reached 20120101
theorem rule_6ddbca4bca15_51 (d : Nat) (h : check_6ddbca4bca15_51 d) (later : Nat) (le : d ≤ later) :
    check_6ddbca4bca15_51 later := reached_later h le
example : ¬ check_6ddbca4bca15_51 20111231 ∧ check_6ddbca4bca15_51 20120101 := by
  unfold check_6ddbca4bca15_51 reached
  decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第八十八条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_01c5111672d9_88 := reached 20170601
theorem rule_01c5111672d9_88 (d : Nat) (h : check_01c5111672d9_88 d) (later : Nat) (le : d ≤ later) :
    check_01c5111672d9_88 later := reached_later h le
example : ¬ check_01c5111672d9_88 20170531 ∧ check_01c5111672d9_88 20170601 := by
  unfold check_01c5111672d9_88 reached
  decide

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第三十八条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b84bd87824c1_38 := reached 20170601
theorem rule_b84bd87824c1_38 (d : Nat) (h : check_b84bd87824c1_38 d) (later : Nat) (le : d ≤ later) :
    check_b84bd87824c1_38 later := reached_later h le
example : ¬ check_b84bd87824c1_38 20170531 ∧ check_b84bd87824c1_38 20170601 := by
  unfold check_b84bd87824c1_38 reached
  decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第六十五条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bb459f0b56b4_65 := reached 20200101
theorem rule_bb459f0b56b4_65 (d : Nat) (h : check_bb459f0b56b4_65 d) (later : Nat) (le : d ≤ later) :
    check_bb459f0b56b4_65 later := reached_later h le
example : ¬ check_bb459f0b56b4_65 20191231 ∧ check_bb459f0b56b4_65 20200101 := by
  unfold check_bb459f0b56b4_65 reached
  decide

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第四十六条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e06597f54209_46 := reached 20040101
theorem rule_e06597f54209_46 (d : Nat) (h : check_e06597f54209_46 d) (later : Nat) (le : d ≤ later) :
    check_e06597f54209_46 later := reached_later h le
example : ¬ check_e06597f54209_46 20031231 ∧ check_e06597f54209_46 20040101 := by
  unfold check_e06597f54209_46 reached
  decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第六十五条（节选）　本细则自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2a1150c521ab_65 := reached 20110501
theorem rule_2a1150c521ab_65 (d : Nat) (h : check_2a1150c521ab_65 d) (later : Nat) (le : d ≤ later) :
    check_2a1150c521ab_65 later := reached_later h le
example : ¬ check_2a1150c521ab_65 20110430 ∧ check_2a1150c521ab_65 20110501 := by
  unfold check_2a1150c521ab_65 reached
  decide

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第四十条（节选）　本办法自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_103868b70616_40 := reached 19980101
theorem rule_103868b70616_40 (d : Nat) (h : check_103868b70616_40 d) (later : Nat) (le : d ≤ later) :
    check_103868b70616_40 later := reached_later h le
example : ¬ check_103868b70616_40 19971231 ∧ check_103868b70616_40 19980101 := by
  unfold check_103868b70616_40 reached
  decide

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第三十六条（节选）　本办法自2021年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_209bd84f4ce5_36 := reached 20211201
theorem rule_209bd84f4ce5_36 (d : Nat) (h : check_209bd84f4ce5_36 d) (later : Nat) (le : d ≤ later) :
    check_209bd84f4ce5_36 later := reached_later h le
example : ¬ check_209bd84f4ce5_36 20211130 ∧ check_209bd84f4ce5_36 20211201 := by
  unfold check_209bd84f4ce5_36 reached
  decide

/- 《重庆市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a
原文节选
第十六条（节选）　本办法自2004年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1bd6413f0e4d_16 := reached 20040601
theorem rule_1bd6413f0e4d_16 (d : Nat) (h : check_1bd6413f0e4d_16 d) (later : Nat) (le : d ≤ later) :
    check_1bd6413f0e4d_16 later := reached_later h le
example : ¬ check_1bd6413f0e4d_16 20040531 ∧ check_1bd6413f0e4d_16 20040601 := by
  unfold check_1bd6413f0e4d_16 reached
  decide

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第二十六条（节选）　本办法自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_493407d72339_26 := reached 20210101
theorem rule_493407d72339_26 (d : Nat) (h : check_493407d72339_26 d) (later : Nat) (le : d ≤ later) :
    check_493407d72339_26 later := reached_later h le
example : ¬ check_493407d72339_26 20201231 ∧ check_493407d72339_26 20210101 := by
  unfold check_493407d72339_26 reached
  decide

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第二十四条（节选）　本办法自2000年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_24fccb016346_24 := reached 20000901
theorem rule_24fccb016346_24 (d : Nat) (h : check_24fccb016346_24 d) (later : Nat) (le : d ≤ later) :
    check_24fccb016346_24 later := reached_later h le
example : ¬ check_24fccb016346_24 20000831 ∧ check_24fccb016346_24 20000901 := by
  unfold check_24fccb016346_24 reached
  decide

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第三十一条（节选）　本办法自2005年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_03ddb6e88d9a_31 := reached 20051101
theorem rule_03ddb6e88d9a_31 (d : Nat) (h : check_03ddb6e88d9a_31 d) (later : Nat) (le : d ≤ later) :
    check_03ddb6e88d9a_31 later := reached_later h le
example : ¬ check_03ddb6e88d9a_31 20051031 ∧ check_03ddb6e88d9a_31 20051101 := by
  unfold check_03ddb6e88d9a_31 reached
  decide

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第四十七条（节选）　本办法自1998年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e957d3c4857e_47 := reached 19980901
theorem rule_e957d3c4857e_47 (d : Nat) (h : check_e957d3c4857e_47 d) (later : Nat) (le : d ≤ later) :
    check_e957d3c4857e_47 later := reached_later h le
example : ¬ check_e957d3c4857e_47 19980831 ∧ check_e957d3c4857e_47 19980901 := by
  unfold check_e957d3c4857e_47 reached
  decide

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第四十三条（节选）　本办法自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8216a44c56b8_43 := reached 20130101
theorem rule_8216a44c56b8_43 (d : Nat) (h : check_8216a44c56b8_43 d) (later : Nat) (le : d ≤ later) :
    check_8216a44c56b8_43 later := reached_later h le
example : ¬ check_8216a44c56b8_43 20121231 ∧ check_8216a44c56b8_43 20130101 := by
  unfold check_8216a44c56b8_43 reached
  decide

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第四十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d8770e9b5b00_43 (published day : Nat) := reached published day
theorem rule_d8770e9b5b00_43 (published d later : Nat) (h : check_d8770e9b5b00_43 published d) (le : d ≤ later) :
    check_d8770e9b5b00_43 published later := reached_later h le
example : ¬ check_d8770e9b5b00_43 20240229 20240228 := by
  unfold check_d8770e9b5b00_43 reached
  decide
example : check_d8770e9b5b00_43 20240229 20240229 ∧ check_d8770e9b5b00_43 20240229 20240301 := by
  unfold check_d8770e9b5b00_43 reached
  decide

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第三十三条（节选）　本办法自2026年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7886f47ea6fe_33 := reached 20260501
theorem rule_7886f47ea6fe_33 (d : Nat) (h : check_7886f47ea6fe_33 d) (later : Nat) (le : d ≤ later) :
    check_7886f47ea6fe_33 later := reached_later h le
example : ¬ check_7886f47ea6fe_33 20260430 ∧ check_7886f47ea6fe_33 20260501 := by
  unfold check_7886f47ea6fe_33 reached
  decide

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第二十四条（节选）　本办法自1997年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bdcd4dad9c90_24 := reached 19971001
theorem rule_bdcd4dad9c90_24 (d : Nat) (h : check_bdcd4dad9c90_24 d) (later : Nat) (le : d ≤ later) :
    check_bdcd4dad9c90_24 later := reached_later h le
example : ¬ check_bdcd4dad9c90_24 19970930 ∧ check_bdcd4dad9c90_24 19971001 := by
  unfold check_bdcd4dad9c90_24 reached
  decide

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第七十一条（节选）　本办法自2002年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_540e00300e52_71 := reached 20020701
theorem rule_540e00300e52_71 (d : Nat) (h : check_540e00300e52_71 d) (later : Nat) (le : d ≤ later) :
    check_540e00300e52_71 later := reached_later h le
example : ¬ check_540e00300e52_71 20020630 ∧ check_540e00300e52_71 20020701 := by
  unfold check_540e00300e52_71 reached
  decide

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第五十一条（节选）　本条例自2023年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_81c1be8200d1_51 := reached 20231101
theorem rule_81c1be8200d1_51 (d : Nat) (h : check_81c1be8200d1_51 d) (later : Nat) (le : d ≤ later) :
    check_81c1be8200d1_51 later := reached_later h le
example : ¬ check_81c1be8200d1_51 20231031 ∧ check_81c1be8200d1_51 20231101 := by
  unfold check_81c1be8200d1_51 reached
  decide

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第四十四条（节选）　本条例自2016年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c88e19429304_44 := reached 20160901
theorem rule_c88e19429304_44 (d : Nat) (h : check_c88e19429304_44 d) (later : Nat) (le : d ≤ later) :
    check_c88e19429304_44 later := reached_later h le
example : ¬ check_c88e19429304_44 20160831 ∧ check_c88e19429304_44 20160901 := by
  unfold check_c88e19429304_44 reached
  decide

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第五十二条（节选）　本条例自2010年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e3ea40d64a96_52 := reached 20100501
theorem rule_e3ea40d64a96_52 (d : Nat) (h : check_e3ea40d64a96_52 d) (later : Nat) (le : d ≤ later) :
    check_e3ea40d64a96_52 later := reached_later h le
example : ¬ check_e3ea40d64a96_52 20100430 ∧ check_e3ea40d64a96_52 20100501 := by
  unfold check_e3ea40d64a96_52 reached
  decide

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第四十九条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bbaa37f8d789_49 := reached 20061201
theorem rule_bbaa37f8d789_49 (d : Nat) (h : check_bbaa37f8d789_49 d) (later : Nat) (le : d ≤ later) :
    check_bbaa37f8d789_49 later := reached_later h le
example : ¬ check_bbaa37f8d789_49 20061130 ∧ check_bbaa37f8d789_49 20061201 := by
  unfold check_bbaa37f8d789_49 reached
  decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第七十六条（节选）　本条例自2005年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d3be3925d68_76 := reached 20050501
theorem rule_2d3be3925d68_76 (d : Nat) (h : check_2d3be3925d68_76 d) (later : Nat) (le : d ≤ later) :
    check_2d3be3925d68_76 later := reached_later h le
example : ¬ check_2d3be3925d68_76 20050430 ∧ check_2d3be3925d68_76 20050501 := by
  unfold check_2d3be3925d68_76 reached
  decide

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第六十二条（节选）　本条例自2010年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c13323a40263_62 := reached 20101201
theorem rule_c13323a40263_62 (d : Nat) (h : check_c13323a40263_62 d) (later : Nat) (le : d ≤ later) :
    check_c13323a40263_62 later := reached_later h le
example : ¬ check_c13323a40263_62 20101130 ∧ check_c13323a40263_62 20101201 := by
  unfold check_c13323a40263_62 reached
  decide

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第五十四条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0efdf1de99bd_54 := reached 20260101
theorem rule_0efdf1de99bd_54 (d : Nat) (h : check_0efdf1de99bd_54 d) (later : Nat) (le : d ≤ later) :
    check_0efdf1de99bd_54 later := reached_later h le
example : ¬ check_0efdf1de99bd_54 20251231 ∧ check_0efdf1de99bd_54 20260101 := by
  unfold check_0efdf1de99bd_54 reached
  decide

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第六十四条（节选）　本条例自1998年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9502480e74c6_64 := reached 19980401
theorem rule_9502480e74c6_64 (d : Nat) (h : check_9502480e74c6_64 d) (later : Nat) (le : d ≤ later) :
    check_9502480e74c6_64 later := reached_later h le
example : ¬ check_9502480e74c6_64 19980331 ∧ check_9502480e74c6_64 19980401 := by
  unfold check_9502480e74c6_64 reached
  decide

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第四十二条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_16d9b2888cc0_42 := reached 20080101
theorem rule_16d9b2888cc0_42 (d : Nat) (h : check_16d9b2888cc0_42 d) (later : Nat) (le : d ≤ later) :
    check_16d9b2888cc0_42 later := reached_later h le
example : ¬ check_16d9b2888cc0_42 20071231 ∧ check_16d9b2888cc0_42 20080101 := by
  unfold check_16d9b2888cc0_42 reached
  decide

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第四十九条（节选）　本条例自2005年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5bd4a108cdc1_49 := reached 20051201
theorem rule_5bd4a108cdc1_49 (d : Nat) (h : check_5bd4a108cdc1_49 d) (later : Nat) (le : d ≤ later) :
    check_5bd4a108cdc1_49 later := reached_later h le
example : ¬ check_5bd4a108cdc1_49 20051130 ∧ check_5bd4a108cdc1_49 20051201 := by
  unfold check_5bd4a108cdc1_49 reached
  decide

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第四十一条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b0e86174e2ee_41 := reached 20151001
theorem rule_b0e86174e2ee_41 (d : Nat) (h : check_b0e86174e2ee_41 d) (later : Nat) (le : d ≤ later) :
    check_b0e86174e2ee_41 later := reached_later h le
example : ¬ check_b0e86174e2ee_41 20150930 ∧ check_b0e86174e2ee_41 20151001 := by
  unfold check_b0e86174e2ee_41 reached
  decide

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第二十四条（节选）　本条例自1998年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bf225a005086_24 := reached 19981101
theorem rule_bf225a005086_24 (d : Nat) (h : check_bf225a005086_24 d) (later : Nat) (le : d ≤ later) :
    check_bf225a005086_24 later := reached_later h le
example : ¬ check_bf225a005086_24 19981031 ∧ check_bf225a005086_24 19981101 := by
  unfold check_bf225a005086_24 reached
  decide

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第三十三条（节选）　本条例自2022年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ebebb7db639a_33 := reached 20220901
theorem rule_ebebb7db639a_33 (d : Nat) (h : check_ebebb7db639a_33 d) (later : Nat) (le : d ≤ later) :
    check_ebebb7db639a_33 later := reached_later h le
example : ¬ check_ebebb7db639a_33 20220831 ∧ check_ebebb7db639a_33 20220901 := by
  unfold check_ebebb7db639a_33 reached
  decide

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第三十八条（节选）　本条例自2014年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_48c03fe9e630_38 := reached 20140101
theorem rule_48c03fe9e630_38 (d : Nat) (h : check_48c03fe9e630_38 d) (later : Nat) (le : d ≤ later) :
    check_48c03fe9e630_38 later := reached_later h le
example : ¬ check_48c03fe9e630_38 20131231 ∧ check_48c03fe9e630_38 20140101 := by
  unfold check_48c03fe9e630_38 reached
  decide

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第三十六条（节选）　本条例自1997年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3e27370ee86_36 := reached 19971201
theorem rule_a3e27370ee86_36 (d : Nat) (h : check_a3e27370ee86_36 d) (later : Nat) (le : d ≤ later) :
    check_a3e27370ee86_36 later := reached_later h le
example : ¬ check_a3e27370ee86_36 19971130 ∧ check_a3e27370ee86_36 19971201 := by
  unfold check_a3e27370ee86_36 reached
  decide

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第三十九条（节选）　本条例自2000年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e64bb3ae9cd4_39 := reached 20000901
theorem rule_e64bb3ae9cd4_39 (d : Nat) (h : check_e64bb3ae9cd4_39 d) (later : Nat) (le : d ≤ later) :
    check_e64bb3ae9cd4_39 later := reached_later h le
example : ¬ check_e64bb3ae9cd4_39 20000831 ∧ check_e64bb3ae9cd4_39 20000901 := by
  unfold check_e64bb3ae9cd4_39 reached
  decide

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第六十一条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5d1e7e210deb_61 := reached 20210301
theorem rule_5d1e7e210deb_61 (d : Nat) (h : check_5d1e7e210deb_61 d) (later : Nat) (le : d ≤ later) :
    check_5d1e7e210deb_61 later := reached_later h le
example : ¬ check_5d1e7e210deb_61 20210228 ∧ check_5d1e7e210deb_61 20210301 := by
  unfold check_5d1e7e210deb_61 reached
  decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第七十六条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9de6045d20c_76 := reached 20170101
theorem rule_f9de6045d20c_76 (d : Nat) (h : check_f9de6045d20c_76 d) (later : Nat) (le : d ≤ later) :
    check_f9de6045d20c_76 later := reached_later h le
example : ¬ check_f9de6045d20c_76 20161231 ∧ check_f9de6045d20c_76 20170101 := by
  unfold check_f9de6045d20c_76 reached
  decide

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第六十六条（节选）　本条例自2010年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3319b6f498f7_66 := reached 20100901
theorem rule_3319b6f498f7_66 (d : Nat) (h : check_3319b6f498f7_66 d) (later : Nat) (le : d ≤ later) :
    check_3319b6f498f7_66 later := reached_later h le
example : ¬ check_3319b6f498f7_66 20100831 ∧ check_3319b6f498f7_66 20100901 := by
  unfold check_3319b6f498f7_66 reached
  decide

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第五十七条（节选）　本条例自2017年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c4c5ea623b58_57 := reached 20170501
theorem rule_c4c5ea623b58_57 (d : Nat) (h : check_c4c5ea623b58_57 d) (later : Nat) (le : d ≤ later) :
    check_c4c5ea623b58_57 later := reached_later h le
example : ¬ check_c4c5ea623b58_57 20170430 ∧ check_c4c5ea623b58_57 20170501 := by
  unfold check_c4c5ea623b58_57 reached
  decide

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第五十四条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1130839cb8ba_54 := reached 20151001
theorem rule_1130839cb8ba_54 (d : Nat) (h : check_1130839cb8ba_54 d) (later : Nat) (le : d ≤ later) :
    check_1130839cb8ba_54 later := reached_later h le
example : ¬ check_1130839cb8ba_54 20150930 ∧ check_1130839cb8ba_54 20151001 := by
  unfold check_1130839cb8ba_54 reached
  decide

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第二十九条（节选）　本条例自1998年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2e959ad86fb5_29 := reached 19980901
theorem rule_2e959ad86fb5_29 (d : Nat) (h : check_2e959ad86fb5_29 d) (later : Nat) (le : d ≤ later) :
    check_2e959ad86fb5_29 later := reached_later h le
example : ¬ check_2e959ad86fb5_29 19980831 ∧ check_2e959ad86fb5_29 19980901 := by
  unfold check_2e959ad86fb5_29 reached
  decide

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文节选
第二十一条（节选）　本条例自2006年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e75967f0f818_21 := reached 20061201
theorem rule_e75967f0f818_21 (d : Nat) (h : check_e75967f0f818_21 d) (later : Nat) (le : d ≤ later) :
    check_e75967f0f818_21 later := reached_later h le
example : ¬ check_e75967f0f818_21 20061130 ∧ check_e75967f0f818_21 20061201 := by
  unfold check_e75967f0f818_21 reached
  decide

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第四十四条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3439c55e06f6_44 := reached 20220301
theorem rule_3439c55e06f6_44 (d : Nat) (h : check_3439c55e06f6_44 d) (later : Nat) (le : d ≤ later) :
    check_3439c55e06f6_44 later := reached_later h le
example : ¬ check_3439c55e06f6_44 20220228 ∧ check_3439c55e06f6_44 20220301 := by
  unfold check_3439c55e06f6_44 reached
  decide

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第五十条（节选）　本条例自2025年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c2fc4ef72123_50 := reached 20250701
theorem rule_c2fc4ef72123_50 (d : Nat) (h : check_c2fc4ef72123_50 d) (later : Nat) (le : d ≤ later) :
    check_c2fc4ef72123_50 later := reached_later h le
example : ¬ check_c2fc4ef72123_50 20250630 ∧ check_c2fc4ef72123_50 20250701 := by
  unfold check_c2fc4ef72123_50 reached
  decide

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第五十条（节选）　本条例自2011年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4537728a74d_50 := reached 20111101
theorem rule_d4537728a74d_50 (d : Nat) (h : check_d4537728a74d_50 d) (later : Nat) (le : d ≤ later) :
    check_d4537728a74d_50 later := reached_later h le
example : ¬ check_d4537728a74d_50 20111031 ∧ check_d4537728a74d_50 20111101 := by
  unfold check_d4537728a74d_50 reached
  decide

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第五十二条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f2bf49c1e2d0_52 := reached 20120101
theorem rule_f2bf49c1e2d0_52 (d : Nat) (h : check_f2bf49c1e2d0_52 d) (later : Nat) (le : d ≤ later) :
    check_f2bf49c1e2d0_52 later := reached_later h le
example : ¬ check_f2bf49c1e2d0_52 20111231 ∧ check_f2bf49c1e2d0_52 20120101 := by
  unfold check_f2bf49c1e2d0_52 reached
  decide

/- 《重庆市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
原文节选
第三十九条（节选）　本条例自2001年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_dd5608711513_39 := reached 20010801
theorem rule_dd5608711513_39 (d : Nat) (h : check_dd5608711513_39 d) (later : Nat) (le : d ≤ later) :
    check_dd5608711513_39 later := reached_later h le
example : ¬ check_dd5608711513_39 20010731 ∧ check_dd5608711513_39 20010801 := by
  unfold check_dd5608711513_39 reached
  decide

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第六十条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aeaff8dfa986_60 := reached 20190101
theorem rule_aeaff8dfa986_60 (d : Nat) (h : check_aeaff8dfa986_60 d) (later : Nat) (le : d ≤ later) :
    check_aeaff8dfa986_60 later := reached_later h le
example : ¬ check_aeaff8dfa986_60 20181231 ∧ check_aeaff8dfa986_60 20190101 := by
  unfold check_aeaff8dfa986_60 reached
  decide

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第二十四条（节选）　本条例自1999年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bedca01ab4e9_24 := reached 19990901
theorem rule_bedca01ab4e9_24 (d : Nat) (h : check_bedca01ab4e9_24 d) (later : Nat) (le : d ≤ later) :
    check_bedca01ab4e9_24 later := reached_later h le
example : ¬ check_bedca01ab4e9_24 19990831 ∧ check_bedca01ab4e9_24 19990901 := by
  unfold check_bedca01ab4e9_24 reached
  decide

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第四十九条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9ab1719119f5_49 := reached 20120101
theorem rule_9ab1719119f5_49 (d : Nat) (h : check_9ab1719119f5_49 d) (later : Nat) (le : d ≤ later) :
    check_9ab1719119f5_49 later := reached_later h le
example : ¬ check_9ab1719119f5_49 20111231 ∧ check_9ab1719119f5_49 20120101 := by
  unfold check_9ab1719119f5_49 reached
  decide

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第四十条（节选）　本条例自2009年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0a720ed8e961_40 := reached 20091201
theorem rule_0a720ed8e961_40 (d : Nat) (h : check_0a720ed8e961_40 d) (later : Nat) (le : d ≤ later) :
    check_0a720ed8e961_40 later := reached_later h le
example : ¬ check_0a720ed8e961_40 20091130 ∧ check_0a720ed8e961_40 20091201 := by
  unfold check_0a720ed8e961_40 reached
  decide

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第七十条（节选）　本条例自2020年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a2ce1adef102_70 := reached 20201001
theorem rule_a2ce1adef102_70 (d : Nat) (h : check_a2ce1adef102_70 d) (later : Nat) (le : d ≤ later) :
    check_a2ce1adef102_70 later := reached_later h le
example : ¬ check_a2ce1adef102_70 20200930 ∧ check_a2ce1adef102_70 20201001 := by
  unfold check_a2ce1adef102_70 reached
  decide

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第四十五条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53a67d8c3adb_45 := reached 20151001
theorem rule_53a67d8c3adb_45 (d : Nat) (h : check_53a67d8c3adb_45 d) (later : Nat) (le : d ≤ later) :
    check_53a67d8c3adb_45 later := reached_later h le
example : ¬ check_53a67d8c3adb_45 20150930 ∧ check_53a67d8c3adb_45 20151001 := by
  unfold check_53a67d8c3adb_45 reached
  decide

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第四十二条（节选）　本条例自2015年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d67616795869_42 := reached 20151001
theorem rule_d67616795869_42 (d : Nat) (h : check_d67616795869_42 d) (later : Nat) (le : d ≤ later) :
    check_d67616795869_42 later := reached_later h le
example : ¬ check_d67616795869_42 20150930 ∧ check_d67616795869_42 20151001 := by
  unfold check_d67616795869_42 reached
  decide

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第六十条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_df27ece25c7e_60 := reached 20230101
theorem rule_df27ece25c7e_60 (d : Nat) (h : check_df27ece25c7e_60 d) (later : Nat) (le : d ≤ later) :
    check_df27ece25c7e_60 later := reached_later h le
example : ¬ check_df27ece25c7e_60 20221231 ∧ check_df27ece25c7e_60 20230101 := by
  unfold check_df27ece25c7e_60 reached
  decide

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第三十四条（节选）　本条例自2011年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8bf2674a0b5d_34 := reached 20110801
theorem rule_8bf2674a0b5d_34 (d : Nat) (h : check_8bf2674a0b5d_34 d) (later : Nat) (le : d ≤ later) :
    check_8bf2674a0b5d_34 later := reached_later h le
example : ¬ check_8bf2674a0b5d_34 20110731 ∧ check_8bf2674a0b5d_34 20110801 := by
  unfold check_8bf2674a0b5d_34 reached
  decide

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第三十五条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cc0e1a55e400_35 := reached 20170101
theorem rule_cc0e1a55e400_35 (d : Nat) (h : check_cc0e1a55e400_35 d) (later : Nat) (le : d ≤ later) :
    check_cc0e1a55e400_35 later := reached_later h le
example : ¬ check_cc0e1a55e400_35 20161231 ∧ check_cc0e1a55e400_35 20170101 := by
  unfold check_cc0e1a55e400_35 reached
  decide

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第三十五条（节选）　本条例自2019年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9640681e89ec_35 := reached 20191201
theorem rule_9640681e89ec_35 (d : Nat) (h : check_9640681e89ec_35 d) (later : Nat) (le : d ≤ later) :
    check_9640681e89ec_35 later := reached_later h le
example : ¬ check_9640681e89ec_35 20191130 ∧ check_9640681e89ec_35 20191201 := by
  unfold check_9640681e89ec_35 reached
  decide

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第四十一条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a833291cc530_41 := reached 20010101
theorem rule_a833291cc530_41 (d : Nat) (h : check_a833291cc530_41 d) (later : Nat) (le : d ≤ later) :
    check_a833291cc530_41 later := reached_later h le
example : ¬ check_a833291cc530_41 20001231 ∧ check_a833291cc530_41 20010101 := by
  unfold check_a833291cc530_41 reached
  decide

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第三十七条（节选）　本条例自2003年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bd80839530a4_37 := reached 20030701
theorem rule_bd80839530a4_37 (d : Nat) (h : check_bd80839530a4_37 d) (later : Nat) (le : d ≤ later) :
    check_bd80839530a4_37 later := reached_later h le
example : ¬ check_bd80839530a4_37 20030630 ∧ check_bd80839530a4_37 20030701 := by
  unfold check_bd80839530a4_37 reached
  decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第一百一十二条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_53b44a05d5c7_112 := reached 20200501
theorem rule_53b44a05d5c7_112 (d : Nat) (h : check_53b44a05d5c7_112 d) (later : Nat) (le : d ≤ later) :
    check_53b44a05d5c7_112 later := reached_later h le
example : ¬ check_53b44a05d5c7_112 20200430 ∧ check_53b44a05d5c7_112 20200501 := by
  unfold check_53b44a05d5c7_112 reached
  decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第七十条（节选）　本条例自2020年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_27101f8a98b3_70 := reached 20200901
theorem rule_27101f8a98b3_70 (d : Nat) (h : check_27101f8a98b3_70 d) (later : Nat) (le : d ≤ later) :
    check_27101f8a98b3_70 later := reached_later h le
example : ¬ check_27101f8a98b3_70 20200831 ∧ check_27101f8a98b3_70 20200901 := by
  unfold check_27101f8a98b3_70 reached
  decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第一百零二条（节选）　本条例自2017年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_35b3ceb95a12_102 := reached 20170601
theorem rule_35b3ceb95a12_102 (d : Nat) (h : check_35b3ceb95a12_102 d) (later : Nat) (le : d ≤ later) :
    check_35b3ceb95a12_102 later := reached_later h le
example : ¬ check_35b3ceb95a12_102 20170531 ∧ check_35b3ceb95a12_102 20170601 := by
  unfold check_35b3ceb95a12_102 reached
  decide

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第六十九条（节选）　本条例自2022年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_087a2ec4ec71_69 := reached 20220301
theorem rule_087a2ec4ec71_69 (d : Nat) (h : check_087a2ec4ec71_69 d) (later : Nat) (le : d ≤ later) :
    check_087a2ec4ec71_69 later := reached_later h le
example : ¬ check_087a2ec4ec71_69 20220228 ∧ check_087a2ec4ec71_69 20220301 := by
  unfold check_087a2ec4ec71_69 reached
  decide

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文节选
第三十三条（节选）　本条例自2002年5月17日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e02e0e62e5fa_33 := reached 20020517
theorem rule_e02e0e62e5fa_33 (d : Nat) (h : check_e02e0e62e5fa_33 d) (later : Nat) (le : d ≤ later) :
    check_e02e0e62e5fa_33 later := reached_later h le
example : ¬ check_e02e0e62e5fa_33 20020516 ∧ check_e02e0e62e5fa_33 20020517 := by
  unfold check_e02e0e62e5fa_33 reached
  decide

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第三十七条（节选）　本条例自2001年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2af3ded93f5_37 := reached 20011001
theorem rule_e2af3ded93f5_37 (d : Nat) (h : check_e2af3ded93f5_37 d) (later : Nat) (le : d ≤ later) :
    check_e2af3ded93f5_37 later := reached_later h le
example : ¬ check_e2af3ded93f5_37 20010930 ∧ check_e2af3ded93f5_37 20011001 := by
  unfold check_e2af3ded93f5_37 reached
  decide

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第二十四条（节选）　本条例自1999年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0f5af2aa51fa_24 := reached 19990301
theorem rule_0f5af2aa51fa_24 (d : Nat) (h : check_0f5af2aa51fa_24 d) (later : Nat) (le : d ≤ later) :
    check_0f5af2aa51fa_24 later := reached_later h le
example : ¬ check_0f5af2aa51fa_24 19990228 ∧ check_0f5af2aa51fa_24 19990301 := by
  unfold check_0f5af2aa51fa_24 reached
  decide

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第三十三条（节选）　本条例自2009年1月15日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d5068a3b091_33 := reached 20090115
theorem rule_2d5068a3b091_33 (d : Nat) (h : check_2d5068a3b091_33 d) (later : Nat) (le : d ≤ later) :
    check_2d5068a3b091_33 later := reached_later h le
example : ¬ check_2d5068a3b091_33 20090114 ∧ check_2d5068a3b091_33 20090115 := by
  unfold check_2d5068a3b091_33 reached
  decide

end LocalLaw.Supplement
