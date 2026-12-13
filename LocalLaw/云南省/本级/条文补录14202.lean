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

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第四十四条（节选）　本条例自2010年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_728fa0ad8392_44 := reached 20101001
theorem rule_728fa0ad8392_44 (d : Nat) (h : check_728fa0ad8392_44 d) (later : Nat) (le : d ≤ later) :
    check_728fa0ad8392_44 later := reached_later h le
example : ¬ check_728fa0ad8392_44 20100930 ∧ check_728fa0ad8392_44 20101001 := by
  unfold check_728fa0ad8392_44 reached
  decide

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第四十条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b940776861cd_40 := reached 20170101
theorem rule_b940776861cd_40 (d : Nat) (h : check_b940776861cd_40 d) (later : Nat) (le : d ≤ later) :
    check_b940776861cd_40 later := reached_later h le
example : ¬ check_b940776861cd_40 20161231 ∧ check_b940776861cd_40 20170101 := by
  unfold check_b940776861cd_40 reached
  decide

/- 《云南省查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce53ec0e4c
原文节选
第十九条（节选）　本条例自2001年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_14a00067ac08_19 := reached 20010101
theorem rule_14a00067ac08_19 (d : Nat) (h : check_14a00067ac08_19 d) (later : Nat) (le : d ≤ later) :
    check_14a00067ac08_19 later := reached_later h le
example : ¬ check_14a00067ac08_19 20001231 ∧ check_14a00067ac08_19 20010101 := by
  unfold check_14a00067ac08_19 reached
  decide

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第四十八条（节选）　本条例自2003年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_92400f06f3dc_48 := reached 20030201
theorem rule_92400f06f3dc_48 (d : Nat) (h : check_92400f06f3dc_48 d) (later : Nat) (le : d ≤ later) :
    check_92400f06f3dc_48 later := reached_later h le
example : ¬ check_92400f06f3dc_48 20030131 ∧ check_92400f06f3dc_48 20030201 := by
  unfold check_92400f06f3dc_48 reached
  decide

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第五十一条（节选）　本条例自2012年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_329dec0875f5_51 := reached 20120501
theorem rule_329dec0875f5_51 (d : Nat) (h : check_329dec0875f5_51 d) (later : Nat) (le : d ≤ later) :
    check_329dec0875f5_51 later := reached_later h le
example : ¬ check_329dec0875f5_51 20120430 ∧ check_329dec0875f5_51 20120501 := by
  unfold check_329dec0875f5_51 reached
  decide

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第三十六条（节选）　本条例自2003年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4491ad461c80_36 := reached 20031201
theorem rule_4491ad461c80_36 (d : Nat) (h : check_4491ad461c80_36 d) (later : Nat) (le : d ≤ later) :
    check_4491ad461c80_36 later := reached_later h le
example : ¬ check_4491ad461c80_36 20031130 ∧ check_4491ad461c80_36 20031201 := by
  unfold check_4491ad461c80_36 reached
  decide

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第三十六条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_edad8907ec2f_36 := reached 19990101
theorem rule_edad8907ec2f_36 (d : Nat) (h : check_edad8907ec2f_36 d) (later : Nat) (le : d ≤ later) :
    check_edad8907ec2f_36 later := reached_later h le
example : ¬ check_edad8907ec2f_36 19981231 ∧ check_edad8907ec2f_36 19990101 := by
  unfold check_edad8907ec2f_36 reached
  decide

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第四十条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3235798723b2_40 := reached 20121001
theorem rule_3235798723b2_40 (d : Nat) (h : check_3235798723b2_40 d) (later : Nat) (le : d ≤ later) :
    check_3235798723b2_40 later := reached_later h le
example : ¬ check_3235798723b2_40 20120930 ∧ check_3235798723b2_40 20121001 := by
  unfold check_3235798723b2_40 reached
  decide

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第三十六条（节选）　本条例自2004年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_31b103bfedbe_36 := reached 20041001
theorem rule_31b103bfedbe_36 (d : Nat) (h : check_31b103bfedbe_36 d) (later : Nat) (le : d ≤ later) :
    check_31b103bfedbe_36 later := reached_later h le
example : ¬ check_31b103bfedbe_36 20040930 ∧ check_31b103bfedbe_36 20041001 := by
  unfold check_31b103bfedbe_36 reached
  decide

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第五十五条（节选）　本条例自2011年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bbc689f75d0d_55 := reached 20110701
theorem rule_bbc689f75d0d_55 (d : Nat) (h : check_bbc689f75d0d_55 d) (later : Nat) (le : d ≤ later) :
    check_bbc689f75d0d_55 later := reached_later h le
example : ¬ check_bbc689f75d0d_55 20110630 ∧ check_bbc689f75d0d_55 20110701 := by
  unfold check_bbc689f75d0d_55 reached
  decide

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第三十五条（节选）　本条例自1998年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c062fce615cc_35 := reached 19981001
theorem rule_c062fce615cc_35 (d : Nat) (h : check_c062fce615cc_35 d) (later : Nat) (le : d ≤ later) :
    check_c062fce615cc_35 later := reached_later h le
example : ¬ check_c062fce615cc_35 19980930 ∧ check_c062fce615cc_35 19981001 := by
  unfold check_c062fce615cc_35 reached
  decide

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第四十四条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f9edccf1ee61_44 := reached 20121001
theorem rule_f9edccf1ee61_44 (d : Nat) (h : check_f9edccf1ee61_44 d) (later : Nat) (le : d ≤ later) :
    check_f9edccf1ee61_44 later := reached_later h le
example : ¬ check_f9edccf1ee61_44 20120930 ∧ check_f9edccf1ee61_44 20121001 := by
  unfold check_f9edccf1ee61_44 reached
  decide

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第四十条（节选）　本条例自2014年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_abd02babb14d_40 := reached 20141001
theorem rule_abd02babb14d_40 (d : Nat) (h : check_abd02babb14d_40 d) (later : Nat) (le : d ≤ later) :
    check_abd02babb14d_40 later := reached_later h le
example : ¬ check_abd02babb14d_40 20140930 ∧ check_abd02babb14d_40 20141001 := by
  unfold check_abd02babb14d_40 reached
  decide

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第二十七条（节选）　本条例自2010年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_233b9ca539c8_27 := reached 20100601
theorem rule_233b9ca539c8_27 (d : Nat) (h : check_233b9ca539c8_27 d) (later : Nat) (le : d ≤ later) :
    check_233b9ca539c8_27 later := reached_later h le
example : ¬ check_233b9ca539c8_27 20100531 ∧ check_233b9ca539c8_27 20100601 := by
  unfold check_233b9ca539c8_27 reached
  decide

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第二十七条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1b19e59470e3_27 (published day : Nat) := reached published day
theorem rule_1b19e59470e3_27 (published d later : Nat) (h : check_1b19e59470e3_27 published d) (le : d ≤ later) :
    check_1b19e59470e3_27 published later := reached_later h le
example : ¬ check_1b19e59470e3_27 20240229 20240228 := by
  unfold check_1b19e59470e3_27 reached
  decide
example : check_1b19e59470e3_27 20240229 20240229 ∧ check_1b19e59470e3_27 20240229 20240301 := by
  unfold check_1b19e59470e3_27 reached
  decide

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第七十七条（节选）　本条例自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73344a18beca_77 := reached 20231201
theorem rule_73344a18beca_77 (d : Nat) (h : check_73344a18beca_77 d) (later : Nat) (le : d ≤ later) :
    check_73344a18beca_77 later := reached_later h le
example : ¬ check_73344a18beca_77 20231130 ∧ check_73344a18beca_77 20231201 := by
  unfold check_73344a18beca_77 reached
  decide

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第三十三条（节选）　本条例自2013年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9b5ad3b45515_33 := reached 20130101
theorem rule_9b5ad3b45515_33 (d : Nat) (h : check_9b5ad3b45515_33 d) (later : Nat) (le : d ≤ later) :
    check_9b5ad3b45515_33 later := reached_later h le
example : ¬ check_9b5ad3b45515_33 20121231 ∧ check_9b5ad3b45515_33 20130101 := by
  unfold check_9b5ad3b45515_33 reached
  decide

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第五十三条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b472300564e1_53 := reached 20200501
theorem rule_b472300564e1_53 (d : Nat) (h : check_b472300564e1_53 d) (later : Nat) (le : d ≤ later) :
    check_b472300564e1_53 later := reached_later h le
example : ¬ check_b472300564e1_53 20200430 ∧ check_b472300564e1_53 20200501 := by
  unfold check_b472300564e1_53 reached
  decide

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第五十三条（节选）　本条例自2003年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_213c6e873c81_53 := reached 20030201
theorem rule_213c6e873c81_53 (d : Nat) (h : check_213c6e873c81_53 d) (later : Nat) (le : d ≤ later) :
    check_213c6e873c81_53 later := reached_later h le
example : ¬ check_213c6e873c81_53 20030131 ∧ check_213c6e873c81_53 20030201 := by
  unfold check_213c6e873c81_53 reached
  decide

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第二十四条（节选）　本条例自2006年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a63e96a1814e_24 := reached 20060901
theorem rule_a63e96a1814e_24 (d : Nat) (h : check_a63e96a1814e_24 d) (later : Nat) (le : d ≤ later) :
    check_a63e96a1814e_24 later := reached_later h le
example : ¬ check_a63e96a1814e_24 20060831 ∧ check_a63e96a1814e_24 20060901 := by
  unfold check_a63e96a1814e_24 reached
  decide

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第五十三条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2d2efe5c1d31_53 := reached 20111001
theorem rule_2d2efe5c1d31_53 (d : Nat) (h : check_2d2efe5c1d31_53 d) (later : Nat) (le : d ≤ later) :
    check_2d2efe5c1d31_53 later := reached_later h le
example : ¬ check_2d2efe5c1d31_53 20110930 ∧ check_2d2efe5c1d31_53 20111001 := by
  unfold check_2d2efe5c1d31_53 reached
  decide

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第八十八条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d6c95ee6fdca_88 := reached 20240101
theorem rule_d6c95ee6fdca_88 (d : Nat) (h : check_d6c95ee6fdca_88 d) (later : Nat) (le : d ≤ later) :
    check_d6c95ee6fdca_88 later := reached_later h le
example : ¬ check_d6c95ee6fdca_88 20231231 ∧ check_d6c95ee6fdca_88 20240101 := by
  unfold check_d6c95ee6fdca_88 reached
  decide

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第四十六条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2acda9c27ecf_46 := reached 20121201
theorem rule_2acda9c27ecf_46 (d : Nat) (h : check_2acda9c27ecf_46 d) (later : Nat) (le : d ≤ later) :
    check_2acda9c27ecf_46 later := reached_later h le
example : ¬ check_2acda9c27ecf_46 20121130 ∧ check_2acda9c27ecf_46 20121201 := by
  unfold check_2acda9c27ecf_46 reached
  decide

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第五十三条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b9e686adc1df_53 := reached 20120101
theorem rule_b9e686adc1df_53 (d : Nat) (h : check_b9e686adc1df_53 d) (later : Nat) (le : d ≤ later) :
    check_b9e686adc1df_53 later := reached_later h le
example : ¬ check_b9e686adc1df_53 20111231 ∧ check_b9e686adc1df_53 20120101 := by
  unfold check_b9e686adc1df_53 reached
  decide

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文节选
第十九条（节选）　本条例自1995年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f346e22ed29_19 := reached 19951201
theorem rule_6f346e22ed29_19 (d : Nat) (h : check_6f346e22ed29_19 d) (later : Nat) (le : d ≤ later) :
    check_6f346e22ed29_19 later := reached_later h le
example : ¬ check_6f346e22ed29_19 19951130 ∧ check_6f346e22ed29_19 19951201 := by
  unfold check_6f346e22ed29_19 reached
  decide

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第七十四条（节选）　本条例自2024年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c44ac69deaa_74 := reached 20241101
theorem rule_7c44ac69deaa_74 (d : Nat) (h : check_7c44ac69deaa_74 d) (later : Nat) (le : d ≤ later) :
    check_7c44ac69deaa_74 later := reached_later h le
example : ¬ check_7c44ac69deaa_74 20241031 ∧ check_7c44ac69deaa_74 20241101 := by
  unfold check_7c44ac69deaa_74 reached
  decide

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第五十三条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b5cedd6ce132_53 := reached 20080101
theorem rule_b5cedd6ce132_53 (d : Nat) (h : check_b5cedd6ce132_53 d) (later : Nat) (le : d ≤ later) :
    check_b5cedd6ce132_53 later := reached_later h le
example : ¬ check_b5cedd6ce132_53 20071231 ∧ check_b5cedd6ce132_53 20080101 := by
  unfold check_b5cedd6ce132_53 reached
  decide

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第四十六条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6f9021159113_46 := reached 19980101
theorem rule_6f9021159113_46 (d : Nat) (h : check_6f9021159113_46 d) (later : Nat) (le : d ≤ later) :
    check_6f9021159113_46 later := reached_later h le
example : ¬ check_6f9021159113_46 19971231 ∧ check_6f9021159113_46 19980101 := by
  unfold check_6f9021159113_46 reached
  decide

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第三十七条（节选）　本条例自2007年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_86cf78450574_37 := reached 20070101
theorem rule_86cf78450574_37 (d : Nat) (h : check_86cf78450574_37 d) (later : Nat) (le : d ≤ later) :
    check_86cf78450574_37 later := reached_later h le
example : ¬ check_86cf78450574_37 20061231 ∧ check_86cf78450574_37 20070101 := by
  unfold check_86cf78450574_37 reached
  decide

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第六十五条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_646339c1cae0_65 := reached 20230101
theorem rule_646339c1cae0_65 (d : Nat) (h : check_646339c1cae0_65 d) (later : Nat) (le : d ≤ later) :
    check_646339c1cae0_65 later := reached_later h le
example : ¬ check_646339c1cae0_65 20221231 ∧ check_646339c1cae0_65 20230101 := by
  unfold check_646339c1cae0_65 reached
  decide

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第二十四条（节选）　本条例自2003年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_38bcbcf0f3e8_24 := reached 20030701
theorem rule_38bcbcf0f3e8_24 (d : Nat) (h : check_38bcbcf0f3e8_24 d) (later : Nat) (le : d ≤ later) :
    check_38bcbcf0f3e8_24 later := reached_later h le
example : ¬ check_38bcbcf0f3e8_24 20030630 ∧ check_38bcbcf0f3e8_24 20030701 := by
  unfold check_38bcbcf0f3e8_24 reached
  decide

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第四十四条（节选）　本条例自2011年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_44be6c3b5df0_44 := reached 20110701
theorem rule_44be6c3b5df0_44 (d : Nat) (h : check_44be6c3b5df0_44 d) (later : Nat) (le : d ≤ later) :
    check_44be6c3b5df0_44 later := reached_later h le
example : ¬ check_44be6c3b5df0_44 20110630 ∧ check_44be6c3b5df0_44 20110701 := by
  unfold check_44be6c3b5df0_44 reached
  decide

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第七十二条（节选）　本条例自2023年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_aa0082819e1f_72 := reached 20231201
theorem rule_aa0082819e1f_72 (d : Nat) (h : check_aa0082819e1f_72 d) (later : Nat) (le : d ≤ later) :
    check_aa0082819e1f_72 later := reached_later h le
example : ¬ check_aa0082819e1f_72 20231130 ∧ check_aa0082819e1f_72 20231201 := by
  unfold check_aa0082819e1f_72 reached
  decide

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第四十一条（节选）　本条例自2014年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_52075afc5d6d_41 := reached 20141201
theorem rule_52075afc5d6d_41 (d : Nat) (h : check_52075afc5d6d_41 d) (later : Nat) (le : d ≤ later) :
    check_52075afc5d6d_41 later := reached_later h le
example : ¬ check_52075afc5d6d_41 20141130 ∧ check_52075afc5d6d_41 20141201 := by
  unfold check_52075afc5d6d_41 reached
  decide

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第四十五条（节选）　本条例自2024年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_73c3d006b287_45 := reached 20240501
theorem rule_73c3d006b287_45 (d : Nat) (h : check_73c3d006b287_45 d) (later : Nat) (le : d ≤ later) :
    check_73c3d006b287_45 later := reached_later h le
example : ¬ check_73c3d006b287_45 20240430 ∧ check_73c3d006b287_45 20240501 := by
  unfold check_73c3d006b287_45 reached
  decide

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第二十七条（节选）　本条例自2020年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_74fbb3b67dc7_27 := reached 20200501
theorem rule_74fbb3b67dc7_27 (d : Nat) (h : check_74fbb3b67dc7_27 d) (later : Nat) (le : d ≤ later) :
    check_74fbb3b67dc7_27 later := reached_later h le
example : ¬ check_74fbb3b67dc7_27 20200430 ∧ check_74fbb3b67dc7_27 20200501 := by
  unfold check_74fbb3b67dc7_27 reached
  decide

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第二十四条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_db7f0d5d78cf_24 (published day : Nat) := reached published day
theorem rule_db7f0d5d78cf_24 (published d later : Nat) (h : check_db7f0d5d78cf_24 published d) (le : d ≤ later) :
    check_db7f0d5d78cf_24 published later := reached_later h le
example : ¬ check_db7f0d5d78cf_24 20240229 20240228 := by
  unfold check_db7f0d5d78cf_24 reached
  decide
example : check_db7f0d5d78cf_24 20240229 20240229 ∧ check_db7f0d5d78cf_24 20240229 20240301 := by
  unfold check_db7f0d5d78cf_24 reached
  decide

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第二十八条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7b28f62dd237_28 := reached 19990101
theorem rule_7b28f62dd237_28 (d : Nat) (h : check_7b28f62dd237_28 d) (later : Nat) (le : d ≤ later) :
    check_7b28f62dd237_28 later := reached_later h le
example : ¬ check_7b28f62dd237_28 19981231 ∧ check_7b28f62dd237_28 19990101 := by
  unfold check_7b28f62dd237_28 reached
  decide

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第五十八条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7f478852bd49_58 := reached 20191001
theorem rule_7f478852bd49_58 (d : Nat) (h : check_7f478852bd49_58 d) (later : Nat) (le : d ≤ later) :
    check_7f478852bd49_58 later := reached_later h le
example : ¬ check_7f478852bd49_58 20190930 ∧ check_7f478852bd49_58 20191001 := by
  unfold check_7f478852bd49_58 reached
  decide

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第二十五条（节选）　本条例自2003年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e4a7f96d9fec_25 := reached 20030201
theorem rule_e4a7f96d9fec_25 (d : Nat) (h : check_e4a7f96d9fec_25 d) (later : Nat) (le : d ≤ later) :
    check_e4a7f96d9fec_25 later := reached_later h le
example : ¬ check_e4a7f96d9fec_25 20030131 ∧ check_e4a7f96d9fec_25 20030201 := by
  unfold check_e4a7f96d9fec_25 reached
  decide

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第二十九条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_89cfef37425b_29 (published day : Nat) := reached published day
theorem rule_89cfef37425b_29 (published d later : Nat) (h : check_89cfef37425b_29 published d) (le : d ≤ later) :
    check_89cfef37425b_29 published later := reached_later h le
example : ¬ check_89cfef37425b_29 20240229 20240228 := by
  unfold check_89cfef37425b_29 reached
  decide
example : check_89cfef37425b_29 20240229 20240229 ∧ check_89cfef37425b_29 20240229 20240301 := by
  unfold check_89cfef37425b_29 reached
  decide

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第三十五条（节选）　本条例自2007年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_70e25de10976_35 := reached 20070501
theorem rule_70e25de10976_35 (d : Nat) (h : check_70e25de10976_35 d) (later : Nat) (le : d ≤ later) :
    check_70e25de10976_35 later := reached_later h le
example : ¬ check_70e25de10976_35 20070430 ∧ check_70e25de10976_35 20070501 := by
  unfold check_70e25de10976_35 reached
  decide

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第四十八条（节选）　本条例自2005年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64f566872831_48 := reached 20050501
theorem rule_64f566872831_48 (d : Nat) (h : check_64f566872831_48 d) (later : Nat) (le : d ≤ later) :
    check_64f566872831_48 later := reached_later h le
example : ¬ check_64f566872831_48 20050430 ∧ check_64f566872831_48 20050501 := by
  unfold check_64f566872831_48 reached
  decide

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第二十六条（节选）　本条例自1998年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8c9a3280ebba_26 := reached 19980301
theorem rule_8c9a3280ebba_26 (d : Nat) (h : check_8c9a3280ebba_26 d) (later : Nat) (le : d ≤ later) :
    check_8c9a3280ebba_26 later := reached_later h le
example : ¬ check_8c9a3280ebba_26 19980228 ∧ check_8c9a3280ebba_26 19980301 := by
  unfold check_8c9a3280ebba_26 reached
  decide

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第六十条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e18947a3f914_60 := reached 20210301
theorem rule_e18947a3f914_60 (d : Nat) (h : check_e18947a3f914_60 d) (later : Nat) (le : d ≤ later) :
    check_e18947a3f914_60 later := reached_later h le
example : ¬ check_e18947a3f914_60 20210228 ∧ check_e18947a3f914_60 20210301 := by
  unfold check_e18947a3f914_60 reached
  decide

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第三十一条（节选）　本条例自2013年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_61bb90e5f8bb_31 := reached 20130301
theorem rule_61bb90e5f8bb_31 (d : Nat) (h : check_61bb90e5f8bb_31 d) (later : Nat) (le : d ≤ later) :
    check_61bb90e5f8bb_31 later := reached_later h le
example : ¬ check_61bb90e5f8bb_31 20130228 ∧ check_61bb90e5f8bb_31 20130301 := by
  unfold check_61bb90e5f8bb_31 reached
  decide

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_cd5dce7ffe4d_23 (published day : Nat) := reached published day
theorem rule_cd5dce7ffe4d_23 (published d later : Nat) (h : check_cd5dce7ffe4d_23 published d) (le : d ≤ later) :
    check_cd5dce7ffe4d_23 published later := reached_later h le
example : ¬ check_cd5dce7ffe4d_23 20240229 20240228 := by
  unfold check_cd5dce7ffe4d_23 reached
  decide
example : check_cd5dce7ffe4d_23 20240229 20240229 ∧ check_cd5dce7ffe4d_23 20240229 20240301 := by
  unfold check_cd5dce7ffe4d_23 reached
  decide

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第四十四条（节选）　本条例自2009年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a9c82b6ba4c4_44 := reached 20090901
theorem rule_a9c82b6ba4c4_44 (d : Nat) (h : check_a9c82b6ba4c4_44 d) (later : Nat) (le : d ≤ later) :
    check_a9c82b6ba4c4_44 later := reached_later h le
example : ¬ check_a9c82b6ba4c4_44 20090831 ∧ check_a9c82b6ba4c4_44 20090901 := by
  unfold check_a9c82b6ba4c4_44 reached
  decide

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第四十七条（节选）　本条例自2012年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a92ef30ec1ab_47 := reached 20121201
theorem rule_a92ef30ec1ab_47 (d : Nat) (h : check_a92ef30ec1ab_47 d) (later : Nat) (le : d ≤ later) :
    check_a92ef30ec1ab_47 later := reached_later h le
example : ¬ check_a92ef30ec1ab_47 20121130 ∧ check_a92ef30ec1ab_47 20121201 := by
  unfold check_a92ef30ec1ab_47 reached
  decide

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第二十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fc47210bdaa4_23 (published day : Nat) := reached published day
theorem rule_fc47210bdaa4_23 (published d later : Nat) (h : check_fc47210bdaa4_23 published d) (le : d ≤ later) :
    check_fc47210bdaa4_23 published later := reached_later h le
example : ¬ check_fc47210bdaa4_23 20240229 20240228 := by
  unfold check_fc47210bdaa4_23 reached
  decide
example : check_fc47210bdaa4_23 20240229 20240229 ∧ check_fc47210bdaa4_23 20240229 20240301 := by
  unfold check_fc47210bdaa4_23 reached
  decide

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文节选
第十八条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c082dad216e7_18 (published day : Nat) := reached published day
theorem rule_c082dad216e7_18 (published d later : Nat) (h : check_c082dad216e7_18 published d) (le : d ≤ later) :
    check_c082dad216e7_18 published later := reached_later h le
example : ¬ check_c082dad216e7_18 20240229 20240228 := by
  unfold check_c082dad216e7_18 reached
  decide
example : check_c082dad216e7_18 20240229 20240229 ∧ check_c082dad216e7_18 20240229 20240301 := by
  unfold check_c082dad216e7_18 reached
  decide

/- 《云南省补选省、自治州、设区的市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761ecdb187afa
原文节选
第十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e154f41831cd_12 (published day : Nat) := reached published day
theorem rule_e154f41831cd_12 (published d later : Nat) (h : check_e154f41831cd_12 published d) (le : d ≤ later) :
    check_e154f41831cd_12 published later := reached_later h le
example : ¬ check_e154f41831cd_12 20240229 20240228 := by
  unfold check_e154f41831cd_12 reached
  decide
example : check_e154f41831cd_12 20240229 20240229 ∧ check_e154f41831cd_12 20240229 20240301 := by
  unfold check_e154f41831cd_12 reached
  decide

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第六十八条（节选）　本条例自2021年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b8ffb56a6d1d_68 := reached 20210701
theorem rule_b8ffb56a6d1d_68 (d : Nat) (h : check_b8ffb56a6d1d_68 d) (later : Nat) (le : d ≤ later) :
    check_b8ffb56a6d1d_68 later := reached_later h le
example : ¬ check_b8ffb56a6d1d_68 20210630 ∧ check_b8ffb56a6d1d_68 20210701 := by
  unfold check_b8ffb56a6d1d_68 reached
  decide

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第三十九条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7c834a18e29e_39 := reached 20170101
theorem rule_7c834a18e29e_39 (d : Nat) (h : check_7c834a18e29e_39 d) (later : Nat) (le : d ≤ later) :
    check_7c834a18e29e_39 later := reached_later h le
example : ¬ check_7c834a18e29e_39 20161231 ∧ check_7c834a18e29e_39 20170101 := by
  unfold check_7c834a18e29e_39 reached
  decide

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第三十二条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4ed51133e6c5_32 (published day : Nat) := reached published day
theorem rule_4ed51133e6c5_32 (published d later : Nat) (h : check_4ed51133e6c5_32 published d) (le : d ≤ later) :
    check_4ed51133e6c5_32 published later := reached_later h le
example : ¬ check_4ed51133e6c5_32 20240229 20240228 := by
  unfold check_4ed51133e6c5_32 reached
  decide
example : check_4ed51133e6c5_32 20240229 20240229 ∧ check_4ed51133e6c5_32 20240229 20240301 := by
  unfold check_4ed51133e6c5_32 reached
  decide

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第一百零一条（节选）　本条例自2008年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_3448b42a8954_101 := reached 20080701
theorem rule_3448b42a8954_101 (d : Nat) (h : check_3448b42a8954_101 d) (later : Nat) (le : d ≤ later) :
    check_3448b42a8954_101 later := reached_later h le
example : ¬ check_3448b42a8954_101 20080630 ∧ check_3448b42a8954_101 20080701 := by
  unfold check_3448b42a8954_101 reached
  decide

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第五十四条（节选）　本条例自2009年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6110da471c08_54 := reached 20090701
theorem rule_6110da471c08_54 (d : Nat) (h : check_6110da471c08_54 d) (later : Nat) (le : d ≤ later) :
    check_6110da471c08_54 later := reached_later h le
example : ¬ check_6110da471c08_54 20090630 ∧ check_6110da471c08_54 20090701 := by
  unfold check_6110da471c08_54 reached
  decide

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第五十一条（节选）　本条例自2012年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5332dcce0624_51 := reached 20121001
theorem rule_5332dcce0624_51 (d : Nat) (h : check_5332dcce0624_51 d) (later : Nat) (le : d ≤ later) :
    check_5332dcce0624_51 later := reached_later h le
example : ¬ check_5332dcce0624_51 20120930 ∧ check_5332dcce0624_51 20121001 := by
  unfold check_5332dcce0624_51 reached
  decide

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第三十七条（节选）　本条例自2025年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4579c6346962_37 := reached 20250901
theorem rule_4579c6346962_37 (d : Nat) (h : check_4579c6346962_37 d) (later : Nat) (le : d ≤ later) :
    check_4579c6346962_37 later := reached_later h le
example : ¬ check_4579c6346962_37 20250831 ∧ check_4579c6346962_37 20250901 := by
  unfold check_4579c6346962_37 reached
  decide

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第三十一条（节选）　本条例自2000年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2ad8874db37a_31 := reached 20000701
theorem rule_2ad8874db37a_31 (d : Nat) (h : check_2ad8874db37a_31 d) (later : Nat) (le : d ≤ later) :
    check_2ad8874db37a_31 later := reached_later h le
example : ¬ check_2ad8874db37a_31 20000630 ∧ check_2ad8874db37a_31 20000701 := by
  unfold check_2ad8874db37a_31 reached
  decide

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第五十九条（节选）　本条例自2011年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d4cbab675a47_59 := reached 20110901
theorem rule_d4cbab675a47_59 (d : Nat) (h : check_d4cbab675a47_59 d) (later : Nat) (le : d ≤ later) :
    check_d4cbab675a47_59 later := reached_later h le
example : ¬ check_d4cbab675a47_59 20110831 ∧ check_d4cbab675a47_59 20110901 := by
  unfold check_d4cbab675a47_59 reached
  decide

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第七十七条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a6c1c93fcfac_77 := reached 20240101
theorem rule_a6c1c93fcfac_77 (d : Nat) (h : check_a6c1c93fcfac_77 d) (later : Nat) (le : d ≤ later) :
    check_a6c1c93fcfac_77 later := reached_later h le
example : ¬ check_a6c1c93fcfac_77 20231231 ∧ check_a6c1c93fcfac_77 20240101 := by
  unfold check_a6c1c93fcfac_77 reached
  decide

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第三十条（节选）　本条例自2002年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_400fe869816a_30 := reached 20020101
theorem rule_400fe869816a_30 (d : Nat) (h : check_400fe869816a_30 d) (later : Nat) (le : d ≤ later) :
    check_400fe869816a_30 later := reached_later h le
example : ¬ check_400fe869816a_30 20011231 ∧ check_400fe869816a_30 20020101 := by
  unfold check_400fe869816a_30 reached
  decide

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第四十六条（节选）　本条例自2013年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f5ea3bef7e3b_46 := reached 20130601
theorem rule_f5ea3bef7e3b_46 (d : Nat) (h : check_f5ea3bef7e3b_46 d) (later : Nat) (le : d ≤ later) :
    check_f5ea3bef7e3b_46 later := reached_later h le
example : ¬ check_f5ea3bef7e3b_46 20130531 ∧ check_f5ea3bef7e3b_46 20130601 := by
  unfold check_f5ea3bef7e3b_46 reached
  decide

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第四十一条（节选）　本条例自2011年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_177328e32259_41 := reached 20110701
theorem rule_177328e32259_41 (d : Nat) (h : check_177328e32259_41 d) (later : Nat) (le : d ≤ later) :
    check_177328e32259_41 later := reached_later h le
example : ¬ check_177328e32259_41 20110630 ∧ check_177328e32259_41 20110701 := by
  unfold check_177328e32259_41 reached
  decide

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第五十三条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e7cdf2e70fbc_53 := reached 20221001
theorem rule_e7cdf2e70fbc_53 (d : Nat) (h : check_e7cdf2e70fbc_53 d) (later : Nat) (le : d ≤ later) :
    check_e7cdf2e70fbc_53 later := reached_later h le
example : ¬ check_e7cdf2e70fbc_53 20220930 ∧ check_e7cdf2e70fbc_53 20221001 := by
  unfold check_e7cdf2e70fbc_53 reached
  decide

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第五十二条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ad2cf94bfbcd_52 := reached 20221001
theorem rule_ad2cf94bfbcd_52 (d : Nat) (h : check_ad2cf94bfbcd_52 d) (later : Nat) (le : d ≤ later) :
    check_ad2cf94bfbcd_52 later := reached_later h le
example : ¬ check_ad2cf94bfbcd_52 20220930 ∧ check_ad2cf94bfbcd_52 20221001 := by
  unfold check_ad2cf94bfbcd_52 reached
  decide

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第五十一条（节选）　本条例自2012年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4527826d65d0_51 := reached 20120101
theorem rule_4527826d65d0_51 (d : Nat) (h : check_4527826d65d0_51 d) (later : Nat) (le : d ≤ later) :
    check_4527826d65d0_51 later := reached_later h le
example : ¬ check_4527826d65d0_51 20111231 ∧ check_4527826d65d0_51 20120101 := by
  unfold check_4527826d65d0_51 reached
  decide

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文节选
第十九条（节选）　本条例自2015年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_abaa2ad4b8a0_19 := reached 20150101
theorem rule_abaa2ad4b8a0_19 (d : Nat) (h : check_abaa2ad4b8a0_19 d) (later : Nat) (le : d ≤ later) :
    check_abaa2ad4b8a0_19 later := reached_later h le
example : ¬ check_abaa2ad4b8a0_19 20141231 ∧ check_abaa2ad4b8a0_19 20150101 := by
  unfold check_abaa2ad4b8a0_19 reached
  decide

end LocalLaw.Supplement
