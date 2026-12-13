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

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第二十二条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f565fc4ebdf5_22 := reached 20080101
theorem rule_f565fc4ebdf5_22 (d : Nat) (h : check_f565fc4ebdf5_22 d) (later : Nat) (le : d ≤ later) :
    check_f565fc4ebdf5_22 later := reached_later h le
example : ¬ check_f565fc4ebdf5_22 20071231 ∧ check_f565fc4ebdf5_22 20080101 := by
  unfold check_f565fc4ebdf5_22 reached
  decide

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第三十四条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_58d2dc9e7847_34 := reached 20211001
theorem rule_58d2dc9e7847_34 (d : Nat) (h : check_58d2dc9e7847_34 d) (later : Nat) (le : d ≤ later) :
    check_58d2dc9e7847_34 later := reached_later h le
example : ¬ check_58d2dc9e7847_34 20210930 ∧ check_58d2dc9e7847_34 20211001 := by
  unfold check_58d2dc9e7847_34 reached
  decide

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第三十三条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_750fb3fb3356_33 := reached 20111001
theorem rule_750fb3fb3356_33 (d : Nat) (h : check_750fb3fb3356_33 d) (later : Nat) (le : d ≤ later) :
    check_750fb3fb3356_33 later := reached_later h le
example : ¬ check_750fb3fb3356_33 20110930 ∧ check_750fb3fb3356_33 20111001 := by
  unfold check_750fb3fb3356_33 reached
  decide

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第五十一条（节选）　本条例自2021年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d5d34d1941fb_51 := reached 20210901
theorem rule_d5d34d1941fb_51 (d : Nat) (h : check_d5d34d1941fb_51 d) (later : Nat) (le : d ≤ later) :
    check_d5d34d1941fb_51 later := reached_later h le
example : ¬ check_d5d34d1941fb_51 20210831 ∧ check_d5d34d1941fb_51 20210901 := by
  unfold check_d5d34d1941fb_51 reached
  decide

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第三十五条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ef5783cf724e_35 := reached 20100101
theorem rule_ef5783cf724e_35 (d : Nat) (h : check_ef5783cf724e_35 d) (later : Nat) (le : d ≤ later) :
    check_ef5783cf724e_35 later := reached_later h le
example : ¬ check_ef5783cf724e_35 20091231 ∧ check_ef5783cf724e_35 20100101 := by
  unfold check_ef5783cf724e_35 reached
  decide

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第三十二条（节选）　本条例自2024年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9f50402cc913_32 := reached 20240101
theorem rule_9f50402cc913_32 (d : Nat) (h : check_9f50402cc913_32 d) (later : Nat) (le : d ≤ later) :
    check_9f50402cc913_32 later := reached_later h le
example : ¬ check_9f50402cc913_32 20231231 ∧ check_9f50402cc913_32 20240101 := by
  unfold check_9f50402cc913_32 reached
  decide

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第六十九条（节选）　本条例自2005年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_9719d3949c56_69 := reached 20051001
theorem rule_9719d3949c56_69 (d : Nat) (h : check_9719d3949c56_69 d) (later : Nat) (le : d ≤ later) :
    check_9719d3949c56_69 later := reached_later h le
example : ¬ check_9719d3949c56_69 20050930 ∧ check_9719d3949c56_69 20051001 := by
  unfold check_9719d3949c56_69 reached
  decide

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第二十八条（节选）　本条例自2004年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1e5077812212_28 := reached 20040301
theorem rule_1e5077812212_28 (d : Nat) (h : check_1e5077812212_28 d) (later : Nat) (le : d ≤ later) :
    check_1e5077812212_28 later := reached_later h le
example : ¬ check_1e5077812212_28 20040229 ∧ check_1e5077812212_28 20040301 := by
  unfold check_1e5077812212_28 reached
  decide

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第七十七条（节选）　本条例自2013年4月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e44140fc931c_77 := reached 20130401
theorem rule_e44140fc931c_77 (d : Nat) (h : check_e44140fc931c_77 d) (later : Nat) (le : d ≤ later) :
    check_e44140fc931c_77 later := reached_later h le
example : ¬ check_e44140fc931c_77 20130331 ∧ check_e44140fc931c_77 20130401 := by
  unfold check_e44140fc931c_77 reached
  decide

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第三十七条（节选）　本条例自2004年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f34796336f02_37 := reached 20040101
theorem rule_f34796336f02_37 (d : Nat) (h : check_f34796336f02_37 d) (later : Nat) (le : d ≤ later) :
    check_f34796336f02_37 later := reached_later h le
example : ¬ check_f34796336f02_37 20031231 ∧ check_f34796336f02_37 20040101 := by
  unfold check_f34796336f02_37 reached
  decide

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第二十五条（节选）　本条例自1997年12月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e37cac71110d_25 := reached 19971201
theorem rule_e37cac71110d_25 (d : Nat) (h : check_e37cac71110d_25 d) (later : Nat) (le : d ≤ later) :
    check_e37cac71110d_25 later := reached_later h le
example : ¬ check_e37cac71110d_25 19971130 ∧ check_e37cac71110d_25 19971201 := by
  unfold check_e37cac71110d_25 reached
  decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第七十四条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f6cb45b649f8_74 := reached 20190101
theorem rule_f6cb45b649f8_74 (d : Nat) (h : check_f6cb45b649f8_74 d) (later : Nat) (le : d ≤ later) :
    check_f6cb45b649f8_74 later := reached_later h le
example : ¬ check_f6cb45b649f8_74 20181231 ∧ check_f6cb45b649f8_74 20190101 := by
  unfold check_f6cb45b649f8_74 reached
  decide

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第四十六条（节选）　本条例自2020年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_42e9a6b7bb1e_46 := reached 20200101
theorem rule_42e9a6b7bb1e_46 (d : Nat) (h : check_42e9a6b7bb1e_46 d) (later : Nat) (le : d ≤ later) :
    check_42e9a6b7bb1e_46 later := reached_later h le
example : ¬ check_42e9a6b7bb1e_46 20191231 ∧ check_42e9a6b7bb1e_46 20200101 := by
  unfold check_42e9a6b7bb1e_46 reached
  decide

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第四十八条（节选）　本条例自2009年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_bde946273f03_48 := reached 20090101
theorem rule_bde946273f03_48 (d : Nat) (h : check_bde946273f03_48 d) (later : Nat) (le : d ≤ later) :
    check_bde946273f03_48 later := reached_later h le
example : ¬ check_bde946273f03_48 20081231 ∧ check_bde946273f03_48 20090101 := by
  unfold check_bde946273f03_48 reached
  decide

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第四十七条（节选）　本条例自1999年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f909db27834b_47 := reached 19991001
theorem rule_f909db27834b_47 (d : Nat) (h : check_f909db27834b_47 d) (later : Nat) (le : d ≤ later) :
    check_f909db27834b_47 later := reached_later h le
example : ¬ check_f909db27834b_47 19990930 ∧ check_f909db27834b_47 19991001 := by
  unfold check_f909db27834b_47 reached
  decide

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第二十一条（节选）　本条例自2016年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2944a0f4e6bb_21 := reached 20160101
theorem rule_2944a0f4e6bb_21 (d : Nat) (h : check_2944a0f4e6bb_21 d) (later : Nat) (le : d ≤ later) :
    check_2944a0f4e6bb_21 later := reached_later h le
example : ¬ check_2944a0f4e6bb_21 20151231 ∧ check_2944a0f4e6bb_21 20160101 := by
  unfold check_2944a0f4e6bb_21 reached
  decide

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第二十三条（节选）　本条例自1998年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fd3023166bb4_23 := reached 19980101
theorem rule_fd3023166bb4_23 (d : Nat) (h : check_fd3023166bb4_23 d) (later : Nat) (le : d ≤ later) :
    check_fd3023166bb4_23 later := reached_later h le
example : ¬ check_fd3023166bb4_23 19971231 ∧ check_fd3023166bb4_23 19980101 := by
  unfold check_fd3023166bb4_23 reached
  decide

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第二十六条（节选）　本条例自1999年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b78ca03ad620_26 := reached 19990101
theorem rule_b78ca03ad620_26 (d : Nat) (h : check_b78ca03ad620_26 d) (later : Nat) (le : d ≤ later) :
    check_b78ca03ad620_26 later := reached_later h le
example : ¬ check_b78ca03ad620_26 19981231 ∧ check_b78ca03ad620_26 19990101 := by
  unfold check_b78ca03ad620_26 reached
  decide

/- 《湖南省秸秆综合利用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0571e86607c76
原文节选
第十条（节选）　本规定自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_021985285fb8_10 := reached 20250301
theorem rule_021985285fb8_10 (d : Nat) (h : check_021985285fb8_10 d) (later : Nat) (le : d ≤ later) :
    check_021985285fb8_10 later := reached_later h le
example : ¬ check_021985285fb8_10 20250228 ∧ check_021985285fb8_10 20250301 := by
  unfold check_021985285fb8_10 reached
  decide

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第二十八条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_702541819ee8_28 := reached 20100101
theorem rule_702541819ee8_28 (d : Nat) (h : check_702541819ee8_28 d) (later : Nat) (le : d ≤ later) :
    check_702541819ee8_28 later := reached_later h le
example : ¬ check_702541819ee8_28 20091231 ∧ check_702541819ee8_28 20100101 := by
  unfold check_702541819ee8_28 reached
  decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第四十八条（节选）　本条例自2025年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_872ae7fb70a9_48 := reached 20251001
theorem rule_872ae7fb70a9_48 (d : Nat) (h : check_872ae7fb70a9_48 d) (later : Nat) (le : d ≤ later) :
    check_872ae7fb70a9_48 later := reached_later h le
example : ¬ check_872ae7fb70a9_48 20250930 ∧ check_872ae7fb70a9_48 20251001 := by
  unfold check_872ae7fb70a9_48 reached
  decide

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第二十四条（节选）　本条例自2026年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e7735d7e2f8d_24 := reached 20260101
theorem rule_e7735d7e2f8d_24 (d : Nat) (h : check_e7735d7e2f8d_24 d) (later : Nat) (le : d ≤ later) :
    check_e7735d7e2f8d_24 later := reached_later h le
example : ¬ check_e7735d7e2f8d_24 20251231 ∧ check_e7735d7e2f8d_24 20260101 := by
  unfold check_e7735d7e2f8d_24 reached
  decide

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第四十五条（节选）　本条例自2021年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_373c4c22b665_45 := reached 20211001
theorem rule_373c4c22b665_45 (d : Nat) (h : check_373c4c22b665_45 d) (later : Nat) (le : d ≤ later) :
    check_373c4c22b665_45 later := reached_later h le
example : ¬ check_373c4c22b665_45 20210930 ∧ check_373c4c22b665_45 20211001 := by
  unfold check_373c4c22b665_45 reached
  decide

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第三十五条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_76716ab7445e_35 := reached 20080101
theorem rule_76716ab7445e_35 (d : Nat) (h : check_76716ab7445e_35 d) (later : Nat) (le : d ≤ later) :
    check_76716ab7445e_35 later := reached_later h le
example : ¬ check_76716ab7445e_35 20071231 ∧ check_76716ab7445e_35 20080101 := by
  unfold check_76716ab7445e_35 reached
  decide

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第三十七条（节选）　本条例自2008年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ea90f1dccf19_37 := reached 20080101
theorem rule_ea90f1dccf19_37 (d : Nat) (h : check_ea90f1dccf19_37 d) (later : Nat) (le : d ≤ later) :
    check_ea90f1dccf19_37 later := reached_later h le
example : ¬ check_ea90f1dccf19_37 20071231 ∧ check_ea90f1dccf19_37 20080101 := by
  unfold check_ea90f1dccf19_37 reached
  decide

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第二十八条（节选）　本条例自2008年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1d70a33be870_28 := reached 20080201
theorem rule_1d70a33be870_28 (d : Nat) (h : check_1d70a33be870_28 d) (later : Nat) (le : d ≤ later) :
    check_1d70a33be870_28 later := reached_later h le
example : ¬ check_1d70a33be870_28 20080131 ∧ check_1d70a33be870_28 20080201 := by
  unfold check_1d70a33be870_28 reached
  decide

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第三十五条（节选）　本条例自1993年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0e36a742b807_35 := reached 19931001
theorem rule_0e36a742b807_35 (d : Nat) (h : check_0e36a742b807_35 d) (later : Nat) (le : d ≤ later) :
    check_0e36a742b807_35 later := reached_later h le
example : ¬ check_0e36a742b807_35 19930930 ∧ check_0e36a742b807_35 19931001 := by
  unfold check_0e36a742b807_35 reached
  decide

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第三十五条（节选）　本条例自1997年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_012111d661a3_35 := reached 19970101
theorem rule_012111d661a3_35 (d : Nat) (h : check_012111d661a3_35 d) (later : Nat) (le : d ≤ later) :
    check_012111d661a3_35 later := reached_later h le
example : ¬ check_012111d661a3_35 19961231 ∧ check_012111d661a3_35 19970101 := by
  unfold check_012111d661a3_35 reached
  decide

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第二十六条（节选）　本条例自2025年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2212b37bff8f_26 := reached 20250301
theorem rule_2212b37bff8f_26 (d : Nat) (h : check_2212b37bff8f_26 d) (later : Nat) (le : d ≤ later) :
    check_2212b37bff8f_26 later := reached_later h le
example : ¬ check_2212b37bff8f_26 20250228 ∧ check_2212b37bff8f_26 20250301 := by
  unfold check_2212b37bff8f_26 reached
  decide

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第二十九条（节选）　本条例自2009年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8e02ce192b2c_29 := reached 20090601
theorem rule_8e02ce192b2c_29 (d : Nat) (h : check_8e02ce192b2c_29 d) (later : Nat) (le : d ≤ later) :
    check_8e02ce192b2c_29 later := reached_later h le
example : ¬ check_8e02ce192b2c_29 20090531 ∧ check_8e02ce192b2c_29 20090601 := by
  unfold check_8e02ce192b2c_29 reached
  decide

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第三十二条（节选）　本条例自2008年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2c926628545b_32 := reached 20080301
theorem rule_2c926628545b_32 (d : Nat) (h : check_2c926628545b_32 d) (later : Nat) (le : d ≤ later) :
    check_2c926628545b_32 later := reached_later h le
example : ¬ check_2c926628545b_32 20080229 ∧ check_2c926628545b_32 20080301 := by
  unfold check_2c926628545b_32 reached
  decide

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第二十四条（节选）　本条例自2017年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_08176057a61a_24 := reached 20170201
theorem rule_08176057a61a_24 (d : Nat) (h : check_08176057a61a_24 d) (later : Nat) (le : d ≤ later) :
    check_08176057a61a_24 later := reached_later h le
example : ¬ check_08176057a61a_24 20170131 ∧ check_08176057a61a_24 20170201 := by
  unfold check_08176057a61a_24 reached
  decide

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第五十八条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7fc5fe70fe96_58 := reached 20170801
theorem rule_7fc5fe70fe96_58 (d : Nat) (h : check_7fc5fe70fe96_58 d) (later : Nat) (le : d ≤ later) :
    check_7fc5fe70fe96_58 later := reached_later h le
example : ¬ check_7fc5fe70fe96_58 20170731 ∧ check_7fc5fe70fe96_58 20170801 := by
  unfold check_7fc5fe70fe96_58 reached
  decide

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第四十八条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_32d2c9be3bea_48 := reached 20221001
theorem rule_32d2c9be3bea_48 (d : Nat) (h : check_32d2c9be3bea_48 d) (later : Nat) (le : d ≤ later) :
    check_32d2c9be3bea_48 later := reached_later h le
example : ¬ check_32d2c9be3bea_48 20220930 ∧ check_32d2c9be3bea_48 20221001 := by
  unfold check_32d2c9be3bea_48 reached
  decide

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第五十五条（节选）　本条例自2011年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_02f218506635_55 := reached 20110101
theorem rule_02f218506635_55 (d : Nat) (h : check_02f218506635_55 d) (later : Nat) (le : d ≤ later) :
    check_02f218506635_55 later := reached_later h le
example : ¬ check_02f218506635_55 20101231 ∧ check_02f218506635_55 20110101 := by
  unfold check_02f218506635_55 reached
  decide

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第三十七条（节选）　本条例自2021年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ae299a7a036a_37 := reached 20210101
theorem rule_ae299a7a036a_37 (d : Nat) (h : check_ae299a7a036a_37 d) (later : Nat) (le : d ≤ later) :
    check_ae299a7a036a_37 later := reached_later h le
example : ¬ check_ae299a7a036a_37 20201231 ∧ check_ae299a7a036a_37 20210101 := by
  unfold check_ae299a7a036a_37 reached
  decide

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第二十五条（节选）　本条例自2010年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e14b7212c4f1_25 := reached 20100101
theorem rule_e14b7212c4f1_25 (d : Nat) (h : check_e14b7212c4f1_25 d) (later : Nat) (le : d ≤ later) :
    check_e14b7212c4f1_25 later := reached_later h le
example : ¬ check_e14b7212c4f1_25 20091231 ∧ check_e14b7212c4f1_25 20100101 := by
  unfold check_e14b7212c4f1_25 reached
  decide

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第二十七条（节选）　本条例自2024年9月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a82c2c0dc2e1_27 := reached 20240901
theorem rule_a82c2c0dc2e1_27 (d : Nat) (h : check_a82c2c0dc2e1_27 d) (later : Nat) (le : d ≤ later) :
    check_a82c2c0dc2e1_27 later := reached_later h le
example : ¬ check_a82c2c0dc2e1_27 20240831 ∧ check_a82c2c0dc2e1_27 20240901 := by
  unfold check_a82c2c0dc2e1_27 reached
  decide

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第二十八条（节选）　本条例自2009年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b42ffe59787e_28 := reached 20090301
theorem rule_b42ffe59787e_28 (d : Nat) (h : check_b42ffe59787e_28 d) (later : Nat) (le : d ≤ later) :
    check_b42ffe59787e_28 later := reached_later h le
example : ¬ check_b42ffe59787e_28 20090228 ∧ check_b42ffe59787e_28 20090301 := by
  unfold check_b42ffe59787e_28 reached
  decide

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第四十二条（节选）　本条例自2012年12月26日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_0810c7e216df_42 := reached 20121226
theorem rule_0810c7e216df_42 (d : Nat) (h : check_0810c7e216df_42 d) (later : Nat) (le : d ≤ later) :
    check_0810c7e216df_42 later := reached_later h le
example : ¬ check_0810c7e216df_42 20121225 ∧ check_0810c7e216df_42 20121226 := by
  unfold check_0810c7e216df_42 reached
  decide

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第四十五条（节选）　本条例自2022年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_7f6c61f49d03_45 := reached 20221001
theorem rule_7f6c61f49d03_45 (d : Nat) (h : check_7f6c61f49d03_45 d) (later : Nat) (le : d ≤ later) :
    check_7f6c61f49d03_45 later := reached_later h le
example : ¬ check_7f6c61f49d03_45 20220930 ∧ check_7f6c61f49d03_45 20221001 := by
  unfold check_7f6c61f49d03_45 reached
  decide

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第四十六条（节选）　本条例自2011年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5c502569772d_46 := reached 20111001
theorem rule_5c502569772d_46 (d : Nat) (h : check_5c502569772d_46 d) (later : Nat) (le : d ≤ later) :
    check_5c502569772d_46 later := reached_later h le
example : ¬ check_5c502569772d_46 20110930 ∧ check_5c502569772d_46 20111001 := by
  unfold check_5c502569772d_46 reached
  decide

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第三十九条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f37370784f9c_39 := reached 20180101
theorem rule_f37370784f9c_39 (d : Nat) (h : check_f37370784f9c_39 d) (later : Nat) (le : d ≤ later) :
    check_f37370784f9c_39 later := reached_later h le
example : ¬ check_f37370784f9c_39 20171231 ∧ check_f37370784f9c_39 20180101 := by
  unfold check_f37370784f9c_39 reached
  decide

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第三十九条（节选）　本条例自2007年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_416b856e0530_39 := reached 20071001
theorem rule_416b856e0530_39 (d : Nat) (h : check_416b856e0530_39 d) (later : Nat) (le : d ≤ later) :
    check_416b856e0530_39 later := reached_later h le
example : ¬ check_416b856e0530_39 20070930 ∧ check_416b856e0530_39 20071001 := by
  unfold check_416b856e0530_39 reached
  decide

end LocalLaw.Supplement
